"""Stage 1 of the general surface evaluator: operations on one curve E0 = C/Z[i] for ARBITRARY profiles.
Sections of degree d != 0 are dicts c -> complex profile on the global grid T (Zak class c in Z/|d|, convention of
zak1d.py: f^_k(eta) = w_{k mod |d|}(eta + k/d), unitary gauge).  The existing zak1d.py handles Gaussian-term inputs in
closed form; nested homotopies h(A . h(B)) need the same operations on non-Gaussian profiles, which this module adds:
  mul(d1, S1, d2, S2)  product (Fourier convolution in x) by spline interpolation of the shifted profiles;
  dbar(d, S)           (D w)(t) = (i/2)(w' + 2 pi d t w);
  h(d, S)              D^+ : for d > 0 the L^2 solution of D w = F orthogonal to psi_0 (kernel); for d < 0 the solution of
                       D w = F - pF (pF = level-0 part, the cokernel), integrated by an exponential integrator in the
                       direction in which the homogeneous solution decays (outward from 0 for d > 0, inward for d < 0);
  ground(d, S)         level-0 coefficients; mean(S1, S2) torus mean of a degree d and -d product.
Checked in test_curve1d.py against zak1d (exact Gaussian products, closed-form homotopies)."""
import numpy as np
from math import pi, sqrt
from scipy.interpolate import CubicSpline

TM = 7.0
DT = 1.0 / 1024
T = np.arange(-TM, TM + 1e-12, DT)
GL_X, GL_W = np.polynomial.legendre.leggauss(6)

def psi0(r, t):
    return (2 * r) ** 0.25 * np.exp(-pi * r * t * t)

def spline(prof):
    return CubicSpline(T, prof, extrapolate=False)

def evalp(sp, x):
    y = sp(x); return np.where(np.isnan(y), 0.0, y)

def mul(d1, S1, d2, S2):
    d = d1 + d2; assert d != 0
    r1, r2, r = abs(d1), abs(d2), abs(d)
    sp1 = {c: spline(p) for c, p in S1.items()}; sp2 = {c: spline(p) for c, p in S2.items()}
    out = {}
    for C in range(r):
        K = C; acc = np.zeros(T.shape, complex)
        # w1 lives near t = -(k/d1 - K/d), w2 near t = -((K-k)/d2 - K/d); keep k where both are within the grid
        kc = K * d1 / d; span = int((2 * TM + 2) * max(r1, 1)) + 2
        for k in range(int(np.floor(kc)) - span, int(np.ceil(kc)) + span + 1):
            a = k / d1 - K / d; b = (K - k) / d2 - K / d
            if abs(a) > TM + 1 or abs(b) > TM + 1: continue
            c1, c2 = k % r1, (K - k) % r2
            if c1 not in sp1 or c2 not in sp2: continue
            acc += evalp(sp1[c1], T + a) * evalp(sp2[c2], T + b)
        out[C] = acc
    return out

def deriv(w):
    """fourth-order central differences (second order at the two ends of the grid, where profiles vanish)"""
    out = np.gradient(w, DT, edge_order=2)
    out[2:-2] = (-w[4:] + 8 * w[3:-1] - 8 * w[1:-3] + w[:-4]) / (12 * DT)
    return out

def dbar(d, S):
    return {c: 0.5j * (deriv(w) + 2 * pi * d * T * w) for c, w in S.items()}

def ground(d, S):
    r = abs(d); g = psi0(r, T)
    return np.array([np.sum(S[c] * g) * DT if c in S else 0j for c in range(r)])

def _step(d, w_a, ta, tb, Fsp):
    """w(tb) = e^{-pi d (tb^2 - ta^2)} w(ta) - 2i int_ta^tb e^{-pi d (tb^2 - s^2)} F(s) ds."""
    s = 0.5 * (ta + tb) + 0.5 * (tb - ta) * GL_X
    integ = np.sum(GL_W * np.exp(-pi * d * (tb * tb - s * s)) * evalp(Fsp, s)) * 0.5 * (tb - ta)
    return np.exp(-pi * d * (tb * tb - ta * ta)) * w_a - 2j * integ

def _solve(d, F):
    Fsp = spline(F); n = len(T); i0 = n // 2; w = np.zeros(n, complex)
    if d > 0:      # outward from 0 (homogeneous e^{-pi d t^2} decays outward)
        for k in range(i0, n - 1): w[k + 1] = _step(d, w[k], T[k], T[k + 1], Fsp)
        for k in range(i0, 0, -1): w[k - 1] = _step(d, w[k], T[k], T[k - 1], Fsp)
    else:          # inward from +-TM (homogeneous e^{+pi r t^2} decays inward)
        wr = np.zeros(n, complex); wl = np.zeros(n, complex)
        for k in range(n - 1, i0, -1): wr[k - 1] = _step(d, wr[k], T[k], T[k - 1], Fsp)
        for k in range(0, i0): wl[k + 1] = _step(d, wl[k], T[k], T[k + 1], Fsp)
        w[i0:] = wr[i0:]; w[:i0] = wl[:i0]
        w[i0] = 0.5 * (wr[i0] + wl[i0])
    return w

def h(d, S):
    r = abs(d); g = psi0(r, T); out = {}
    for c, F in S.items():
        if d > 0:
            w = _solve(d, F); w = w - (np.sum(w * g) * DT) * g
        else:
            F2 = F - (np.sum(F * g) * DT) * g; w = _solve(d, F2)
        out[c] = w
    return out

def mean(S1, S2, r):
    """torus mean of the product of a degree d section (S1) and a degree -d one (S2): sum_c int w_c(s) w'_{-c}(s) ds."""
    return sum(np.sum(S1[c] * S2[(-c) % r]) * DT for c in S1 if (-c) % r in S2)

# ---------------------------------------------------------------- degree 0 (flat factors)
# A function on E0 is stored by its Fourier coefficients F[K, n] (array, K in -KM..KM, n in -NM..NM):
#   f(x + i eta) = sum F[K, n] e^{2 pi i (K x + n eta)}.
# dbar multiplies the (K, n) mode by pi (i K - n); harmonic part = the (0, 0) mode (constants, or constants
# times d xi-bar); h = D^+ divides the other modes by pi (i K - n).
KM, NM = 24, 96
KS = np.arange(-KM, KM + 1)[:, None]; NS = np.arange(-NM, NM + 1)[None, :]
_DB = np.pi * (1j * KS - NS)

def flat_dbar(F): return _DB * F

def flat_h(F):
    W = np.zeros_like(F); m = np.abs(_DB) > 0; W[m] = F[m] / _DB[m]; return W

def flat_p(F):
    P = np.zeros_like(F); P[KM, NM] = F[KM, NM]; return P

def flat_profile(F, K, eta):
    """f_K(eta) = sum_n F[K, n] e^{2 pi i n eta}"""
    return np.exp(2j * np.pi * np.outer(np.atleast_1d(eta), np.arange(-NM, NM + 1))) @ F[K + KM]

def mul_flat_sec(F, d, S):
    """(flat) x (degree d section) -> degree d section: W_C(s) = sum_K f_K(s - C/d) w_{(C-K) mod |d|}(s - K/d)."""
    r = abs(d); sp = {c: spline(p) for c, p in S.items()}; out = {}
    for C in range(r):
        acc = np.zeros(T.shape, complex)
        for K in range(-KM, KM + 1):
            if not np.any(F[K + KM]): continue
            c2 = (C - K) % r
            if c2 not in sp: continue
            acc += flat_profile(F, K, T - C / d) * evalp(sp[c2], T - K / d)
        out[C] = acc
    return out

def mul_sec_sec_flat(d, S1, S2):
    """(degree d) x (degree -d) -> flat: f_K(eta) = sum_k w1_{k mod r}(eta + k/d) w2_{(K-k) mod r}(eta - (K-k)/d)."""
    r = abs(d); sp1 = {c: spline(p) for c, p in S1.items()}; sp2 = {c: spline(p) for c, p in S2.items()}
    M = 2 * NM + 1; eta = np.arange(M) / M; F = np.zeros((2 * KM + 1, M), complex)
    for K in range(-KM, KM + 1):
        acc = np.zeros(M, complex)
        for k in range(-int(r * (TM + 2)) - abs(K), int(r * (TM + 2)) + abs(K) + 1):
            a, b = k / d, -(K - k) / d
            if abs(a) > TM + 1.5 or abs(b) > TM + 1.5: continue
            c1, c2 = k % r, (K - k) % r
            if c1 not in sp1 or c2 not in sp2: continue
            acc += evalp(sp1[c1], eta + a) * evalp(sp2[c2], eta + b)
        F[K + KM] = np.fft.fftshift(np.fft.fft(acc)) / M      # coefficients n = -NM..NM
    return F

def eval_sec(d, S, z):
    """holomorphic-gauge value at z of a degree-d section given by grid profiles"""
    x, eta = z.real, z.imag; r = abs(d); val = 0j
    for c, prof in S.items():
        sp = spline(prof)
        for m in range(-int(TM * r) - 3, int(TM * r) + 4):
            k = c + r * m; tt = eta + k / d
            if abs(tt) > TM: continue
            val += evalp(sp, np.array([tt]))[0] * np.exp(2j * np.pi * k * x)
    return np.exp(np.pi * d * eta * eta) * val

def eval_flat(F, z):
    return np.sum(F * np.exp(2j * np.pi * (KS * z.real + NS * z.imag)))
