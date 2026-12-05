"""Frequency test: characters of mu_4 (acting on one surface by xi -> u xi, u = i) on the classes that enter the
surviving terms.  On a classical-gauge section of the bundle with form N the pull-back is
    (T_u f)(xi) = exp((pi/2)(u^2 - 1) xi^T N xi) f(u xi),
and on the coefficient of d xi1-bar ^ d xi2-bar it carries the extra factor conj(u)^2.  T_u is isometric, commutes
with dbar and is multiplicative, so it acts on harmonic forms; the characters are the eigenvalues of T_i, written as
exponents a in i^a.  Classes of a cone are counted as (characters of the target) minus chi(s) (characters of the source)."""
import numpy as np, sys
from math import pi
from model import evaluate
from deck import CURVES, bundle, invariant_basis, theta_L, s_val
from fastmap import harmonic_map_fast

U = 1j
rng = np.random.default_rng(11)

def T_matrix(B, Ucols, top=False, npts=None):
    """Matrix of T_i on the span of the level-0 sections (columns of Ucols, cover classes)."""
    d = Ucols.shape[1]; npts = npts or max(3 * d, 8)
    pts = [rng.uniform(0, 1, 2) + 1j * rng.uniform(0, 1, 2) for _ in range(npts)]
    A = np.array([[evaluate(B, Ucols[:, a:a + 1], x) for a in range(d)] for x in pts])
    g = lambda x: np.exp((pi / 2) * (U ** 2 - 1) * (x @ B.N @ x)) * (np.conj(U) ** 2 if top else 1)
    Bm = np.array([[g(x) * evaluate(B, Ucols[:, a:a + 1], U * x) for a in range(d)] for x in pts])
    M, res, *_ = np.linalg.lstsq(A, Bm, rcond=None)
    err = np.linalg.norm(A @ M - Bm) / np.linalg.norm(Bm)
    return M, err

def chars(M):
    ev = np.linalg.eigvals(M); a = np.round(np.angle(ev) / (pi / 2)).astype(int) % 4
    assert np.allclose(ev, 1j ** a, atol=1e-6), ev
    return np.bincount(a, minlength=4)

def chi_fun(f, N):
    vals = []
    for _ in range(3):
        x = rng.uniform(0, 1, 2) + 1j * rng.uniform(0, 1, 2)
        vals.append(np.exp((pi / 2) * (U ** 2 - 1) * (x @ N @ x)) * f(U * x) / f(x))
    assert np.allclose(vals, vals[0], atol=1e-8), vals
    a = int(round(np.angle(vals[0]) / (pi / 2))) % 4; assert abs(vals[0] - 1j ** a) < 1e-8
    return a

def H0_chars(coef):
    B = bundle(coef); Ui = invariant_basis(B, coef)[0]
    M, err = T_matrix(B, Ui); return chars(M), err

def show(name, c): return f'{name}: multiplicities of i^0, i^1, i^2, i^3 = {tuple(int(x) for x in c)}'

if __name__ == '__main__':
    print('theta_L:', chi_fun(theta_L, np.diag([2., 2.])), '  s_Gamma(zeta):', {str(z): chi_fun(lambda x, zz=z: s_val(zz, x), CURVES[z].N) for z in CURVES})
    for n in (1, 2, 3, 4):
        c, e = H0_chars({'L': n}); print(show(f'H0(L^{n})', c), f' (fit {e:.0e})')
    print('-- exits: H0(L^3) minus chi(s_R) H0(L^3(-G_R)), one surface')
    for z in CURVES:
        cs = chi_fun(lambda x, zz=z: s_val(zz, x), CURVES[z].N)
        a, _ = H0_chars({'L': 3}); b, _ = H0_chars({'L': 3, z: -1})
        ex = a - np.roll(b, cs)
        print(show(f'  exits into Gamma({z})', ex))
    print('-- entries: H0(L^n(G_P)) minus chi(s_P) H0(L^n), n = l - k')
    for z in (1, -1):
        cs = chi_fun(lambda x, zz=z: s_val(zz, x), CURVES[z].N)
        for n in (1, 2, 3):
            a, _ = H0_chars({'L': n, z: 1}); b, _ = H0_chars({'L': n})
            print(show(f'  entries from Gamma({z}), n = {n}', a - np.roll(b, cs)))
