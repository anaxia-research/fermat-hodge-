"""One-dimensional Zak-profile model on E0 = C/Z[i], for the product bundles of B3 that are diagonal in xi.

A section of degree d != 0 (characteristic 0) has Fourier coefficients in x
    f^_k(eta) = w_{k mod |d|}(eta + k/d)          (unitary gauge; holomorphic gauge multiplies by e^{pi d eta^2}),
so it is given by |d| profiles w_c on the real line (the unfolded Zak form of theta1d.py and model.py).
Level j of the Landau tower has profile psi_j^{(|d|)}(t) = (2|d|)^{1/4} h_j(sqrt(2 pi |d|) t) e^{-pi |d| t^2}.
dbar acts on profiles by (D w)(t) = (i/2)(w'(t) + 2 pi d t w(t)); h = D^+ (pseudo-inverse) is solved in closed form
for sources that are sums of Gaussian terms A e^{-pi r (t - t0)^2}, using log-erfc for stability.

Products of sections are Fourier convolutions in x; for sections whose profiles are Gaussians (levels 0 and 1) each
term of the convolution is a Gaussian, so products are exact lists of Gaussian terms.  Inner products of two sections
of the same degree are sum_c int_R w_c conj(w'_c) dt; the mean over the torus of a product of degree -d and d sections
is sum_c int_R w_c(s) w'_{(-c) mod d}(s) ds.  Flat (degree 0) factors are handled through their point values only."""
import numpy as np
from math import pi, sqrt, log
from scipy.special import log_ndtr

def logerfc(z):
    z = np.asarray(z, float); return log(2.0) + log_ndtr(-np.sqrt(2.0) * z)

def psi(j, r, t):
    """Landau profile of level j (0 or 1) for rate r = |d|."""
    t = np.asarray(t, float); g = (2 * r) ** 0.25 * np.exp(-pi * r * t * t)
    if j == 0: return g
    if j == 1: return g * sqrt(2.0) * sqrt(2 * pi * r) * t
    raise ValueError

# ---------------------------------------------------------------- Gaussian-term sections
class GSec:
    """Section of degree d whose class-c profile is sum over terms of (A + A1 (t - t0)) e^{-pi r (t - t0)^2}.
    terms[c] = list of arrays (A, A1, r, t0) stacked as columns."""
    def __init__(self, d, terms):
        self.d = d; self.terms = terms                  # dict c -> ndarray (n, 4) complex (r, t0 real parts)
    def classes(self): return sorted(self.terms)
    def profile(self, c, t):
        out = np.zeros(np.shape(t), complex)
        if c not in self.terms: return out
        T = self.terms[c]
        for A, A1, r, t0 in T:
            r, t0 = r.real, t0.real; u = t - t0
            out += (A + A1 * u) * np.exp(-pi * r * u * u)
        return out

def level_sec(d, coef, level=0):
    """Section with Zak coefficients coef[c] at one level (0 or 1), as Gaussian terms."""
    r = abs(d); terms = {}
    for c in range(r):
        if abs(coef[c]) == 0: continue
        if level == 0: terms[c] = np.array([[coef[c] * (2 * r) ** 0.25, 0, r, 0]], complex)
        else: terms[c] = np.array([[0, coef[c] * (2 * r) ** 0.25 * sqrt(2.0) * sqrt(2 * pi * r), r, 0]], complex)
    return GSec(d, terms)

def conj_sec(S):
    """Complex conjugate: degree -d, class c -> (-c) mod |d|, profile conjugated."""
    r = abs(S.d); terms = {}
    for c, T in S.terms.items():
        T2 = T.copy(); T2[:, 0] = np.conj(T[:, 0]); T2[:, 1] = np.conj(T[:, 1])
        terms[(-c) % r] = T2
    return GSec(-S.d, terms)

def mul(S1, S2, logcut=-70.0):
    """Product of two Gaussian-term sections (at most one factor with linear terms) -> Gaussian-term section of degree
    d1 + d2 (nonzero).  Target class c, k = c: f^_c(eta) = sum_{k1} f1^_{k1}(eta) f2^_{c-k1}(eta), eta = t - c/d."""
    d1, d2 = S1.d, S2.d; d = d1 + d2; assert d != 0
    r1, r2 = abs(d1), abs(d2); R = abs(d)
    out = {}
    for c1, T1 in S1.terms.items():
        for c2, T2 in S2.terms.items():
            for (A, A1, ra, ta) in T1:
                for (B, B1, rb, tb) in T2:
                    ra_, ta_, rb_, tb_ = ra.real, ta.real, rb.real, tb.real
                    # term of S1 at Fourier k1 (class c1): centre in eta  m1 = ta - k1/d1 ; S2 at k2: m2 = tb - k2/d2
                    rr = ra_ + rb_
                    for c in range(R):
                        if (c - c1 - c2) % np.gcd(r1, r2) != 0: continue
                        # k1 = c1 + r1 n1, k2 = c - k1 = c2 + r2 n2  -> solve
                        sol = _crt(c1, r1, c - c2, r2)
                        if sol is None: continue
                        k0, per = sol
                        # amplitude exponent  -pi ra rb/rr (m1 - m2)^2, m1 - m2 linear in k1
                        # m1 = ta - k1/d1, m2 = tb - (c - k1)/d2
                        a = -1.0 / d1 - 1.0 / d2; b = ta_ - tb_ + c / d2
                        # choose n with |a k + b| small: k = k0 + per n
                        if abs(a) < 1e-15: raise RuntimeError('degenerate')
                        kc = -b / a; n0 = (kc - k0) / per
                        width = sqrt(-logcut / (pi * ra_ * rb_ / rr)) / abs(a * per)
                        ns = np.arange(int(np.floor(n0 - width)) - 1, int(np.ceil(n0 + width)) + 2)
                        for n in ns:
                            k1 = k0 + per * n
                            m1 = ta_ - k1 / d1; m2 = tb_ - (c - k1) / d2
                            ex = -pi * ra_ * rb_ / rr * (m1 - m2) ** 2
                            if ex < logcut: continue
                            m = (ra_ * m1 + rb_ * m2) / rr; t0 = m + c / d
                            amp = np.exp(ex)
                            # linear factors: A + A1 (eta - m1') with eta - m1 = (t - t0) + (m - m1)
                            #   (A + A1 (u + m - m1)) (B + B1 (u + m - m2)),  at most one of A1, B1 nonzero
                            c0 = (A + A1 * (m - m1)) * (B + B1 * (m - m2)); c1_ = A1 * (B + B1 * (m - m2)) + B1 * (A + A1 * (m - m1))
                            if abs(A1 * B1) > 0: raise NotImplementedError
                            out.setdefault(c, []).append([c0 * amp, c1_ * amp, rr, t0])
    return GSec(d, {c: np.array(v, complex) for c, v in out.items()})

def _crt(a1, n1, a2, n2):
    """k = a1 mod n1, k = a2 mod n2 -> (k0, lcm) or None."""
    g = np.gcd(n1, n2)
    if (a2 - a1) % g: return None
    l = n1 // g * n2
    for k in range(a1 % n1, l + n1, n1):
        if (k - a2) % n2 == 0: return k % l, l
    return None

def add_secs(*Ss, coefs=None):
    coefs = coefs if coefs is not None else [1] * len(Ss)
    d = Ss[0].d; out = {}
    for S, w in zip(Ss, coefs):
        assert S.d == d
        for c, T in S.terms.items():
            T2 = T.copy(); T2[:, 0] *= w; T2[:, 1] *= w
            out.setdefault(c, []).append(T2)
    return GSec(d, {c: np.vstack(v) for c, v in out.items()})

def scale(S, w): return add_secs(S, coefs=[w])

def psi0_coef(S):
    """Harmonic-ground coefficients <w_c, psi_0> (exact) for Gaussian terms without linear parts... and with them."""
    r = abs(S.d); out = np.zeros(r, complex)
    for c, T in S.terms.items():
        for A, A1, rr, t0 in T:
            rr, t0 = rr.real, t0.real
            R = rr + r; s = rr * t0 / R
            base = (2 * r) ** 0.25 * np.exp(-pi * rr * r * t0 * t0 / R) / sqrt(R)
            out[c] += base * (A + A1 * (s - t0))
    return out

# ---------------------------------------------------------------- h = D^+ for Gaussian sources (no linear parts)
def _tails(r, t0, R_, cshift, t):
    """log of int_{-inf}^t and int_t^inf of e^{-pi R_ (s - cshift)^2} ds  (as arrays)."""
    z = sqrt(pi * R_) * (t - cshift); lnorm = -log(2.0 * sqrt(R_))
    return lnorm + logerfc(-z), lnorm + logerfc(z)

def h_pos(S, t, orth_grid=None):
    """h = D^+ on (0,1)-forms of degree d > 0: g with D g = F, g orthogonal to psi_0.  Returns dict c -> g(t).
    orth_grid = (tg, dt) for the orthogonalisation integral."""
    d = S.d; assert d > 0
    out = {}
    tg, dt = orth_grid
    p0 = psi(0, d, tg)
    for c, T in S.terms.items():
        def gp(tt):
            g = np.zeros(np.shape(tt), complex)
            for A, A1, rr, t0 in T:
                assert abs(A1) == 0
                rr, t0 = rr.real, t0.real; Rr = rr - d; assert Rr > 0
                sc = rr * t0 / Rr; K = pi * rr * d * t0 * t0 / Rr
                lL, lR = _tails(rr, t0, Rr, sc, tt)
                if sc >= 0: g += -2j * A * np.exp(-pi * d * tt * tt + K + lL)
                else:       g += 2j * A * np.exp(-pi * d * tt * tt + K + lR)
            return g
        C = -np.sum(gp(tg) * p0) * dt
        out[c] = gp(t) + C * psi(0, d, t)
    return out

def h_neg(S, t):
    """h = D^+ on (0,1)-forms of degree d < 0: g with D g = F - p F (unique).  Returns dict c -> g(t).
    g = -2i e^{pi r t^2} (L_F R_0 - R_F L_0) / I_0 with L, R the left/right tails of e^{-pi r s^2} F, e^{-pi r s^2} psi_0."""
    d = S.d; assert d < 0; r = -d
    out = {}
    # psi_0 tails: e^{-pi r s^2} psi_0 = (2r)^{1/4} e^{-2 pi r s^2}
    lp = 0.25 * log(2 * r)
    L0, R0 = _tails(None, 0, 2 * r, 0.0, t); L0 += lp; R0 += lp
    I0 = np.exp(lp) / sqrt(2 * r)
    for c, T in S.terms.items():
        g = np.zeros(np.shape(t), complex)
        for A, A1, rr, t0 in T:
            assert abs(A1) == 0
            rr, t0 = rr.real, t0.real; Rr = rr + r
            sc = rr * t0 / Rr; K = -pi * rr * r * t0 * t0 / Rr
            lL, lR = _tails(rr, t0, Rr, sc, t); lL += K; lR += K
            g += -2j * A * (np.exp(pi * r * t * t + lL + R0) - np.exp(pi * r * t * t + lR + L0)) / I0
        out[c] = g
    return out

# ---------------------------------------------------------------- holomorphic multiplication tables (exact)
def hol_table(d1, d2, logcut=-80.0):
    """phi_a^{(d1)} phi_b^{(d2)} = sum_c M[a, b, c] phi_c^{(d1+d2)}, all degrees positive, level 0."""
    d = d1 + d2; M = np.zeros((d1, d2, d), complex)
    pref = (4.0 * d1 * d2 / (2.0 * d)) ** 0.25
    for a in range(d1):
        for b in range(d2):
            for c in range(d):
                sol = _crt(a, d1, c - b, d2)
                if sol is None: continue
                k0, per = sol
                for n in range(-6, 7):
                    k1 = k0 + per * n
                    ex = -pi * d1 * d2 / d * (k1 / d1 - (c - k1) / d2) ** 2
                    if ex > logcut: M[a, b, c] += pref * np.exp(ex)
    return M

def hol_from_values(d, func, npts=60, seed=3):
    """Zak level-0 coefficients of a holomorphic section from its values (holomorphic gauge)."""
    rng = np.random.default_rng(seed)
    pts = rng.uniform(0, 1, npts) + 1j * rng.uniform(0, 1, npts)
    A = np.array([[eval_level(d, np.eye(d)[c], p) for c in range(d)] for p in pts])
    y = np.array([func(p) for p in pts]); co, *_ = np.linalg.lstsq(A, y, rcond=None)
    return co, np.linalg.norm(A @ co - y) / np.linalg.norm(y)

def eval_level(d, coef, v, level=0, mmax=40):
    """Holomorphic-gauge value at v of the level-0 (or 1) section with Zak coefficients coef."""
    x, eta = v.real, v.imag; r = abs(d); val = 0j
    for c in range(r):
        if coef[c] == 0: continue
        for m in range(-mmax, mmax + 1):
            k = c + r * m; tt = eta + k / d
            if pi * r * tt * tt > 90: continue
            val += coef[c] * psi(level, r, tt) * np.exp(2j * pi * k * x)
    return np.exp(pi * d * eta * eta) * val

def eval_profiles(d, prof_fn, v, mmax=40):
    """Holomorphic-gauge value at v of a section given by prof_fn(c, t_array)."""
    x, eta = v.real, v.imag; r = abs(d); val = 0j
    for c in range(r):
        ms = np.arange(-mmax, mmax + 1); k = c + r * ms; tt = eta + k / d
        val += np.sum(prof_fn(c, tt) * np.exp(2j * pi * k * x))
    return np.exp(pi * d * eta * eta) * val

# ---------------------------------------------------------------- deck translations (levels untouched)
def trans1(d, mu, nu):
    """Matrix of f -> f(. + mu + i nu) e^{(factor of automorphy)}^{-1} on Zak classes of degree d (1D part of
    deck.deck_matrix, without alpha): (T u)_K = e^{pi i nu d mu + 2 pi i (K - d nu) mu} u_{K - d nu}."""
    r = abs(d); M = np.zeros((r, r), complex)
    for K in range(r):
        Kp = K - d * nu; assert abs(Kp - round(Kp)) < 1e-12; Kp = int(round(Kp))
        M[K, Kp % r] = np.exp(1j * pi * nu * d * mu + 2j * pi * Kp * mu)
    return M
