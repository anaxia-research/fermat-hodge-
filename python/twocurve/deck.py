"""Descent from the cover A' = C^2/Z[i]^2 to B = E0 x E0 (lattice {((a+b)/2, (a-b)/2i)}, index 4).
For lambda = mu + i nu the factor of automorphy extending the classical gauge is
   e_lambda(xi) = alpha(lambda) exp(-2 pi i nu^T N xi - pi i nu^T N mu + pi nu^T N nu),
and a section on B is a section on A' fixed by (T_lambda f)(xi) = e_lambda(xi)^{-1} f(xi + lambda), lambda = l1, l2.
alpha(l1), alpha(l2) are fixed for L and the four curves by the invariance of theta_L and s_zeta, and are multiplicative."""
import numpy as np
from math import pi
import theta1d as T1
from model import Bundle, Rank1, cbundle

L1 = np.array([0.5, -0.5j]); L2 = np.array([0.5j, 0.5])           # (a, b) = (1, 0), (i, 0)

def expo(N, c1, c2, lam, xi):
    mu, nu = lam.real, lam.imag
    return np.exp(-2j * pi * nu @ N @ xi - 1j * pi * nu @ N @ mu + pi * nu @ N @ nu)

def theta_L(xi):
    z, w = xi[0] + 1j * xi[1], xi[0] - 1j * xi[1]
    return np.exp(-2 * pi * xi[1] ** 2) * T1.theta(z) * T1.theta(w)

cg4, _ = T1.fit(4, 0, 0, T1.g4); ch2, _ = T1.fit(2, .5, .5, T1.h2)
CURVES = {1: Rank1(4, (1, 0), 0, 0, cg4), -1: Rank1(4, (0, 1), 0, 0, cg4),
          1j: Rank1(2, (1, 1), .5, .5, ch2), -1j: Rank1(2, (1, -1), .5, .5, ch2)}
def s_val(z, xi):
    s = CURVES[z]; return T1.eval_hol(s.d, s.g1, s.g2, s.c, s.v @ xi)

def alpha_of(func, N, lam, npts=4, seed=2):
    rng = np.random.default_rng(seed); vals = []
    for _ in range(npts):
        xi = rng.uniform(0, 1, 2) + 1j * rng.uniform(0, 1, 2)
        vals.append(func(xi + lam) / (expo(N, None, None, lam, xi) * func(xi)))
    vals = np.array(vals); assert np.allclose(vals, vals[0], atol=1e-9), vals
    return vals[0]

GEN = {'L': (np.diag([2., 2.]), theta_L)}
for z, s in CURVES.items():
    GEN[z] = (s.N, (lambda zz: (lambda xi: s_val(zz, xi)))(z))
ALPHA = {g: (alpha_of(f, N, L1), alpha_of(f, N, L2)) for g, (N, f) in GEN.items()}

def alpha(coef):
    """alpha(l1), alpha(l2) for L^n (sum a_zeta Gamma(zeta)), coef = {'L': n, 1: a1, ...}."""
    a1 = a2 = 1.0 + 0j
    for g, e in coef.items():
        a1 *= ALPHA[g][0] ** e; a2 *= ALPHA[g][1] ** e
    return a1, a2

def bundle(coef):
    N = sum(e * GEN[g][0] for g, e in coef.items())
    c1 = sum(e * CURVES[g].c1 for g, e in coef.items() if g != 'L') if any(g != 'L' for g in coef) else np.zeros(2)
    c2 = sum(e * CURVES[g].c2 for g, e in coef.items() if g != 'L') if any(g != 'L' for g in coef) else np.zeros(2)
    return cbundle(N, c1, c2)

def deck_matrix(B, al, lam):
    """Matrix of T_lambda on Zak classes (levels untouched): (T u)_[K] = al^{-1} e^{pi i nu N mu + 2 pi i (K - N nu).mu + 2 pi i c2.nu} u_[K - N nu]."""
    mu, nu = lam.real, lam.imag
    M = np.zeros((B.det, B.det), complex)
    for A, K in enumerate(B.reps):
        Kp = K - B.N @ nu
        M[A, B.cls(Kp)] = (1 / al) * np.exp(1j * pi * nu @ B.N @ mu + 2j * pi * (Kp @ mu) + 2j * pi * B.c2 @ nu)
    return M

def invariant_basis(B, coef):
    a1, a2 = alpha(coef)
    M1, M2 = deck_matrix(B, a1, L1), deck_matrix(B, a2, L2)
    P = (np.eye(B.det) + M1) @ (np.eye(B.det) + M2) / 4
    U, S, _ = np.linalg.svd(P)
    return U[:, S > 0.5], M1, M2

if __name__ == '__main__':
    from model import evaluate
    print('alpha(l1), alpha(l2) for L, Gamma(1), Gamma(-1), Gamma(i), Gamma(-i):')
    for g in ALPHA: print('  ', g, np.round(ALPHA[g], 10))
    rng = np.random.default_rng(7)
    # the deck formula against pointwise translation, on a random section of L^3(Gamma(i)) (levels 2)
    coef = {'L': 3, 1j: 1}; B = bundle(coef); a1, a2 = alpha(coef)
    J = 2; F = rng.normal(size=(B.det, J * J)) + 1j * rng.normal(size=(B.det, J * J))
    for lam, a in ((L1, a1), (L2, a2)):
        TF = deck_matrix(B, a, lam) @ F
        xi = rng.uniform(0, 1, 2) + 1j * rng.uniform(0, 1, 2)
        lhs = evaluate(B, TF, xi); rhs = evaluate(B, F, xi + lam) / (a * expo(B.N, None, None, lam, xi))
        print('deck formula vs translation (L^3(Gamma(i))): relative error %.1e' % (abs(lhs - rhs) / abs(rhs)))
    # invariant dimensions = chi_B = det/4 for positive bundles; theta_L spans the invariant line of H^0(L)
    for coef in ({'L': 1}, {'L': 2}, {'L': 3, 1: 1}, {'L': 3, 1j: 1}, {'L': 3, -1j: -1}, {'L': 4, 1: 1, 1j: -1}, {'L': 5, -1: 1, -1j: 1}):
        B = bundle(coef); U, M1, M2 = invariant_basis(B, coef)
        comm = np.linalg.norm(M1 @ M2 - M2 @ M1); sq = np.linalg.norm(M1 @ M1 - np.eye(B.det)), np.linalg.norm(M2 @ M2 - np.eye(B.det))
        print('  %-28s det %4d  invariant %3d  (det/4 = %g)   |[T1,T2]| %.0e  |T^2-1| %.0e %.0e' % (coef, B.det, U.shape[1], B.det / 4, comm, *sq))
    B = bundle({'L': 1}); U, _, _ = invariant_basis(B, {'L': 1})
    xi = rng.uniform(0, 1, 2) + 1j * rng.uniform(0, 1, 2); xi2 = rng.uniform(0, 1, 2) + 1j * rng.uniform(0, 1, 2)
    r = [evaluate(B, U[:, :1], x) / theta_L(x) for x in (xi, xi2)]
    print('invariant section of L / theta_L at two points:', np.round(r, 10))
