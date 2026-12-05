"""The magic mirror matrix M(t; xi): the mirror matrix of the 64 threefolds Z_zeta with every Ext class labelled by its
character xi = (xi1, xi2, xi3) in (Z/4)^3 under G = mu_4^3 (Koszul linearisation: O and L canonical, theta invariant,
O(-Gamma) carrying the character u of s_Gamma).  On one surface, with [a] the character u^a:
   equal curves      [0] + 2[3] t + [2] t^2      (H^*(O_Gamma) (x) wedge N_Gamma: H^1(O_Gamma) and N_Gamma have [3])
   ratio +-i         2[3] t                       (local classes at (0,0), (p,p); computed, Proposition m:prop-frequencies)
   opposite          ([1] + 3[3]) t               (local classes at the four points; computed at n = -8)
Elements of Z[t][Z/4] are arrays [degree, character]; of Z[t][(Z/4)^3], arrays [degree, x1, x2, x3]."""
import numpy as np, itertools
D = 3
def el(terms):
    a = np.zeros((D, 4), int)
    for (deg, ch), c in terms.items(): a[deg, ch % 4] += c
    return a
DIAG = el({(0, 0): 1, (1, 3): 2, (2, 2): 1}); RAT = el({(1, 3): 2}); OPP = el({(1, 1): 1, (1, 3): 3})
def P(a, b):
    d = (b - a) % 4
    return DIAG if d == 0 else (OPP if d == 2 else RAT)
def spec(x, u):          # Z[t][Z/4] -> polynomial in t, character [a] -> u^a
    return np.array([sum(x[k, a] * u ** a for a in range(4)) for k in range(D)])
words = list(itertools.product(range(4), repeat=3))
def triple(z, w):        # Kronecker product over the surfaces: array [deg 0..6, 4, 4, 4]
    out = np.zeros((7, 4, 4, 4), int)
    A, B, C = P(z[0], w[0]), P(z[1], w[1]), P(z[2], w[2])
    for (i, a), (j, b), (k, c) in itertools.product(np.argwhere(A != 0), np.argwhere(B != 0), np.argwhere(C != 0)):
        out[i + j + k, a, b, c] += A[i, a] * B[j, b] * C[k, c]
    return out
signed = [z for z in words if sum(z) % 2 == 0]                # zeta1 zeta2 zeta3 = +-1
cval = lambda z: 0 if sum(z) % 4 == 0 else 1
if __name__ == '__main__':
    # checks against Theorem m:thm-matrix and m:thm-reciprocal: u = 1 gives P(t), u = -1 gives P(-t)
    Pt = {0: [1, 2, 1], 1: [0, 2, 0], 2: [0, 4, 0]}
    for d, x in ((0, DIAG), (1, RAT), (2, OPP)):
        assert list(spec(x, 1)) == Pt[d] and list(spec(x, -1)) == [c * (-1) ** k for k, c in enumerate(Pt[d])]
    print('u = 1 gives P(t) and u = -1 gives P(-t): ok')
    print('u = i: diagonal', spec(DIAG, 1j), ' ratio +-i', spec(RAT, 1j), ' opposite', spec(OPP, 1j))
    # spectrum of the circulant at u = i: lambda_m = d + r (i^m + i^-m) + o (-1)^m
    for m in range(4):
        lam = spec(DIAG, 1j) + spec(RAT, 1j) * (1j ** m + 1j ** (-m)) + spec(OPP, 1j) * (-1) ** m
        print(f'  eigenvalue m={m}:', np.round(lam, 10))
    # Ext^k(E_Z, E_Z) by character: F(t; x) = sum t^{c(z) - c(w)} M_{zw}(t; x) over the 32 signed threefolds
    F = np.zeros((9, 4, 4, 4), int)                         # degrees -1..7 -> index +1
    for z in signed:
        for w in signed:
            sh = cval(z) - cval(w)
            F[1 + sh: 8 + sh] += triple(z, w)
    dims = F.sum(axis=(1, 2, 3))
    par = np.array([[[(a + b + c) % 2 for c in range(4)] for b in range(4)] for a in range(4)])
    sym = (F * (par == 0)).sum(axis=(1, 2, 3)); anti = (F * (par == 1)).sum(axis=(1, 2, 3))
    print('dim Ext^k, k = -1..7:', dims.tolist())
    print('  symmetric (even characters):', sym.tolist(), '\n  antisymmetric (odd):', anti.tolist())
    E2 = F[3]
    orbits = {}
    for a, b, c in words:
        key = tuple(sorted((a, b, c)))
        orbits.setdefault(key, set()).add(int(E2[a, b, c]))
    print('Ext^2 by character, one value per orbit of S3 (sector dimension):')
    for key in sorted(orbits): print('  ', key, sorted(orbits[key]), 'even' if sum(key) % 2 == 0 else 'odd')
    np.save('magic_F.npy', F)
