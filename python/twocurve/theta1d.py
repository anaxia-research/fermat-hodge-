"""One-dimensional theta functions on E0 = C/Z[i] with characteristics.
Degree d, characteristic (g1, g2): f(v+1) = e^{2 pi i g1} f(v), f(v+i) = e^{2 pi i g2} e^{pi d - 2 pi i d v} f(v).
Zak form: f = sum_{k in Z+g1} e^{pi d eta^2} e^{-2 pi i g2 k/d} w_[k](eta + k/d) e^{2 pi i k Re v}, eta = Im v;
holomorphic sections have w_b = c_b psi_0^{(d)}, b = class of k in (Z+g1)/dZ, listed as b = 0..d-1 (k = g1 + b + d m)."""
import numpy as np
from math import pi

def theta(v, nmax=30):
    """Classical theta of degree one, characteristic 0: sum_m e^{-pi m^2 + 2 pi i m v}; zero at (1+i)/2."""
    m = np.arange(-nmax, nmax + 1)
    return np.sum(np.exp(-pi * m * m + 2j * pi * m * v))

def eval_hol(d, g1, g2, c, v, mmax=40):
    """Value at v of the holomorphic section with Zak coefficients c[b], b = 0..d-1."""
    x, eta = v.real, v.imag
    val = 0j
    for b in range(d):
        for m in range(-mmax, mmax + 1):
            k = g1 + b + d * m
            t = eta + k / d
            if pi * d * t * t > 80: continue
            psi0 = (2 * d) ** 0.25 * np.exp(-pi * d * t * t)
            val += np.exp(pi * d * eta * eta) * np.exp(-2j * pi * g2 * k / d) * c[b] * psi0 * np.exp(2j * pi * k * x)
    return val

def fit(d, g1, g2, func, npts=40, seed=1):
    """Zak coefficients of a holomorphic section given as a function, by least squares at random points."""
    rng = np.random.default_rng(seed)
    pts = rng.uniform(0, 1, npts) + 1j * rng.uniform(0, 1, npts)
    A = np.array([[eval_hol(d, g1, g2, np.eye(d)[b], p) for b in range(d)] for p in pts])
    y = np.array([func(p) for p in pts])
    c, res, *_ = np.linalg.lstsq(A, y, rcond=None)
    return c, np.linalg.norm(A @ c - y) / np.linalg.norm(y)

P = (1 + 1j) / 2
def g4(v):
    """s_Gamma for Gamma(+-1) in its coordinate: e^{-2 pi i v} theta(2v - p), degree 4, characteristic 0, zeros (1/2)Z[i]."""
    return np.exp(-2j * pi * v) * theta(2 * v - P)
def h2(v):
    """s_Gamma for Gamma(+-i) in nu = xi1 +- xi2: e^{pi i v} theta(v) theta(v + p), degree 2, characteristic (1/2, 1/2),
    zeros 0 and (1+i)/2."""
    return np.exp(1j * pi * v) * theta(v) * theta(v + P)

if __name__ == '__main__':
    rng = np.random.default_rng(0)
    for name, f, d, g in (('g4', g4, 4, (0.0, 0.0)), ('h2', h2, 2, (0.5, 0.5))):
        v = complex(rng.uniform(), rng.uniform())
        r1 = f(v + 1) / f(v); r2 = f(v + 1j) / (np.exp(pi * d - 2j * pi * d * v) * f(v))
        print(name, 'f(v+1)/f(v) =', np.round(r1, 12), ' f(v+i)/(e^{pi d - 2 pi i d v} f(v)) =', np.round(r2, 12),
              ' expected', np.round(np.exp(2j * pi * g[0]), 12), np.round(np.exp(2j * pi * g[1]), 12))
        c, res = fit(d, g[0], g[1], f); print('   Zak coefficients', np.round(c, 12), ' fit residual', f'{res:.1e}')
    print('zeros of h2:', abs(h2(0)), abs(h2(P)), ' zeros of g4:', [round(abs(g4(z)), 14) for z in (0, 0.5, 0.5j, P)])
    # no characteristic-0 section of degree 2 vanishes at both 0 and (1+i)/2
    A = np.array([[eval_hol(2, 0, 0, np.eye(2)[b], z) for b in range(2)] for z in (0, P)])
    print('characteristic 0, degree 2: singular values of the evaluation at {0, p}:', np.round(np.linalg.svd(A, compute_uv=False), 6))
