"""Checks of curve1d.py against the closed forms of zak1d.py."""
import sys, numpy as np, time
import os; _H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(_H, '..', 'entry')); sys.path.insert(0, _H)
import zak1d as Z, curve1d as C
rng = np.random.default_rng(1); t0 = time.time()
def grid(S):   # GSec -> grid profiles
    return {c: S.profile(c, C.T) for c in S.terms}
def rel(A, B):
    num = sum(np.sum(np.abs(A.get(c, 0) - B.get(c, 0)) ** 2) for c in set(A) | set(B))
    den = sum(np.sum(np.abs(B[c]) ** 2) for c in B); return np.sqrt(num / den)
res = {}
# 1. products of level-0/1 sections, several degree pairs, against the exact Gaussian product
for d1, d2 in ((6, -2), (4, 2), (36, -32), (6, -38), (3, 5), (-4, 8)):
    a = rng.normal(size=abs(d1)) + 1j * rng.normal(size=abs(d1)); b = rng.normal(size=abs(d2)) + 1j * rng.normal(size=abs(d2))
    S1 = Z.add_secs(Z.level_sec(d1, a), Z.level_sec(d1, rng.normal(size=abs(d1)), level=1))
    S2 = Z.level_sec(d2, b)
    ex = grid(Z.mul(S1, S2)); ap = C.mul(d1, grid(S1), d2, grid(S2))
    res['mul %d x %d' % (d1, d2)] = rel(ap, ex)
# 2. homotopies of Gaussian sources against the closed forms (h_pos for d > 0, h_neg for d < 0)
for d1, d2 in ((36, -32), (6, -2), (6, -38), (6, -42), (2, -6)):
    S = Z.mul(Z.level_sec(d1, rng.normal(size=abs(d1)) + 0j), Z.level_sec(d2, rng.normal(size=abs(d2)) + 0j))
    d = d1 + d2; G = grid(S)
    ex = Z.h_pos(S, C.T, (C.T, C.DT)) if d > 0 else Z.h_neg(S, C.T)
    ap = C.h(d, G)
    res['h degree %d (from %d x %d)' % (d, d1, d2)] = rel(ap, {c: ex[c] for c in ex})
# 3. D h F = F - pF on a non-Gaussian source (product of an h-output with a section): the nested case
S = Z.mul(Z.level_sec(36, rng.normal(size=36) + 0j), Z.level_sec(-32, rng.normal(size=32) + 0j))
H1 = C.h(4, grid(S))                                   # degree 4, erfc-type profile
F = C.mul(4, H1, 2, grid(Z.level_sec(2, rng.normal(size=2) + 0j)))   # degree 6, non-Gaussian
W = C.h(6, F); DW = C.dbar(6, W); g = C.psi0(6, C.T)
pF = {c: (np.sum(F[c] * g) * C.DT) * g for c in F}
res['nested: D h F - F, degree 6 (D onto for d > 0)'] = rel(DW, F)

res['nested: <h F, psi0> / |h F|'] = float(np.abs(C.ground(6, W)).max() / np.sqrt(sum(np.sum(np.abs(W[c])**2) * C.DT for c in W)))
Fn = C.mul(4, H1, -10, grid(Z.level_sec(-10, rng.normal(size=10) + 0j)))   # degree -6
Wn = C.h(-6, Fn); DWn = C.dbar(-6, Wn); gn = C.psi0(6, C.T)
pFn = {c: (np.sum(Fn[c] * gn) * C.DT) * gn for c in Fn}
res['nested: D h F - (F - pF), degree -6'] = rel(DWn, {c: Fn[c] - pFn[c] for c in Fn})
for k, v in res.items(): print('%-44s %.2e' % (k, v))
print('time %.1fs' % (time.time() - t0))
import json; json.dump({k: float(v) for k, v in res.items()}, open('test_curve1d.json', 'w'), indent=1)
