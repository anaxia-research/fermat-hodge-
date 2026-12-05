"""Surface 3 of the decisive trees on the path P -> L^0 -> L^1 -> L^4 -> L^12 -> L^15 -> R -> Q -> P
(R = Gamma(i), Q = Gamma(-1) on this surface, k = -1, k' = 18).  Both trees begin  h3(x5 * h3(x6 * x7)):
s1 = h'(F . e) in Hom(L^15, K_Q (x) L^-1) (fall.py), then the product with a section x5 of L^3 (L^12 -> L^15) and
the second homotopy.  On the cone [L^m(-G_Q) -> L^m] the homotopy is h'(y) = (h y_-1, h y_0 + h(s_Q h y_-1)); for
s1 = (a, b) of form degrees (1, 0) it gives h'(x5 s1) = (h(x5 a), 0), since h vanishes on forms of degree 0.
Checks: dbar h u + h dbar u = u - i p u on u = x5 a (no harmonic part, the bundle being negative), and that the
second layer is independent of the Landau truncation in its low levels."""
import sys, time, numpy as np
sys.path.insert(0, __import__('os').path.join(__import__('os').path.dirname(__import__('os').path.abspath(__file__)), '..', 'twocurve'))
from model import Bundle
from deck import CURVES, bundle, invariant_basis
from fastmap import harmonic_map_fast
from dolbeault import *
from fall import mulform2d, inv_kernel
def first_layer(GR, GQ, k, kp, J):
    n, l = k - kp, kp - 3; m = k - l
    sR, sQ = CURVES[GR], CURVES[GQ]
    cm1, c0a, c0b, c1 = {'L': n, GQ: -1}, {'L': n}, {'L': n, GR: 1, GQ: -1}, {'L': n, GR: 1}
    Em1, E0a, E0b, E1 = (bundle(c) for c in (cm1, c0a, c0b, c1))
    D0 = np.vstack([harmonic_map_fast(sQ, Em1, E0a), harmonic_map_fast(sR, Em1, E0b)])
    K = inv_kernel(D0, invariant_basis(Em1, cm1)[0])
    Be, Bem = bundle({'L': 3}), bundle({'L': 3, GR: -1})
    Ue = invariant_basis(Be, {'L': 3})[0]; Uem = invariant_basis(Bem, {'L': 3, GR: -1})[0]
    img = harmonic_map_fast(sR, Bem, Be) @ Uem; X = Ue - img @ np.linalg.pinv(img) @ Ue
    u, s, _ = np.linalg.svd(X); ex = u[:, :int(np.sum(s > 1e-8))]
    Fm1, F0 = bundle({'L': m, GQ: -1}), bundle({'L': m})
    eta = zform(Em1, 1, 2); eta['11'][:, 0, 0] = K[:, 0]
    B0a_, d0a = mul_s(sQ, Em1, eta, 2, J)
    y1a = {c: -v for c, v in hom(E0a, d0a, 2).items()}
    e = ex[:, 0]
    _, xm1 = mulform2d(Em1, eta, 2, Be, e, J)
    _, x0 = mulform2d(E0a, y1a, 1, Be, e, J)
    a = hom(Fm1, xm1, 2)
    _, sa = mul_s(sQ, Fm1, a, 1, J)
    b = add(hom(F0, x0, 1), hom(F0, sa, 1))
    return dict(a=a, b=b, Fm1=Fm1, F0=F0, m=m, sQ=sQ, GQ=GQ)
def second_layer(L1, J):
    m, GQ = L1['m'], L1['GQ']
    B3 = bundle({'L': 3}); U3 = invariant_basis(B3, {'L': 3})[0]
    out = []; res = []
    for j in range(U3.shape[1]):
        Bo, u = mulform2d(L1['Fm1'], L1['a'], 1, B3, U3[:, j], J)        # x5 * a, in L^{m+3}(-G_Q), degree 1
        hu = hom(Bo, u, 1)                                               # degree 0
        cut = J - 3
        # dbar h u + h dbar u - u (no harmonic part for a negative bundle in degree 1)
        R = add(dbar(Bo, hu, 0), hom(Bo, dbar(Bo, u, 1), 2), u, coef=[1, 1, -1])
        res.append(norm(low(R, cut)) / max(norm(low(u, cut)), 1e-300))
        out.append((Bo, low(hu, 6)))
    return out, res, U3.shape[1]
if __name__ == '__main__':
    GR, GQ = 1j, -1
    for J in (int(a) for a in sys.argv[1:]):
        t0 = time.time()
        L1 = first_layer(GR, GQ, -1, 18, J)
        out, res, n3 = second_layer(L1, J)
        lv = np.concatenate([np.concatenate([v.ravel() for v in hu.values()]) for _, hu in out])
        np.save(f'second_layer_J{J}.npy', lv)
        print(f'J={J}: sections of L^3 on B: {n3}; homotopy identity residual max {max(res):.2e}; |h(x5 a)| low levels norm {np.linalg.norm(lv):.4e}; {time.time() - t0:.0f}s', flush=True)
