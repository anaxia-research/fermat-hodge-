"""bsurf.py (batched, support-pruned) against curve1d.py / zak1d.py on the same inputs."""
import sys, os, time, json, numpy as np
_H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(_H, '..', 'entry')); sys.path.insert(0, _H)
import zak1d as Z, curve1d as C, bsurf as B
rng = np.random.default_rng(7); t0 = time.time(); res = {}
grid = lambda S: {c: S.profile(c, C.T) for c in S.terms}
def rel(A, Bd):
    num = sum(np.sum(np.abs(A.get(c, 0) - Bd.get(c, 0)) ** 2) for c in set(A) | set(Bd))
    den = sum(np.sum(np.abs(Bd[c]) ** 2) for c in Bd); return float(np.sqrt(num / den))
def sec(d, lev=(0,)):
    S = Z.level_sec(d, rng.normal(size=abs(d)) + 1j * rng.normal(size=abs(d)))
    if 1 in lev: S = Z.add_secs(S, Z.level_sec(d, rng.normal(size=abs(d)), level=1))
    return S
# products against the exact Gaussian products, batched over two labels
for d1, d2 in ((36, -32), (6, -38), (6, -42), (32, -36), (-4, 8), (3, 5)):
    S1 = [sec(d1, (0, 1)) for _ in range(3)]; S2 = [sec(d2) for _ in range(2)]
    a = B.from_profiles(d1, 0, [grid(s) for s in S1], 'x'); b = B.from_profiles(d2, 0, [grid(s) for s in S2], 'y')
    t1 = time.time(); P = B.mul1(a, b); dt = time.time() - t1
    worst = max(rel({c: P.data[c][i, j] for c in P.data}, grid(Z.mul(S1[i], S2[j]))) for i in range(3) for j in range(2))
    res['mul %d x %d (batch 3x2, %.2fs)' % (d1, d2, dt)] = worst
# homotopies against closed forms, batched
for d1, d2 in ((36, -32), (6, -38), (6, -42), (2, -6), (32, -36)):
    S = [Z.mul(Z.level_sec(d1, rng.normal(size=abs(d1)) + 0j), Z.level_sec(d2, rng.normal(size=abs(d2)) + 0j)) for _ in range(3)]
    d = d1 + d2; a = B.from_profiles(d, 1, [grid(s) for s in S], 'x')
    t1 = time.time(); H = B.h1(a); dt = time.time() - t1
    worst = 0
    for i, s in enumerate(S):
        ex = Z.h_pos(s, C.T, (C.T, C.DT)) if d > 0 else Z.h_neg(s, C.T)
        worst = max(worst, rel({c: H.data[c][i] for c in H.data}, {c: ex[c] for c in ex}))
    res['h degree %d (batch 3, %.2fs)' % (d, dt)] = worst
# nested: D h F = F (d > 0) and F - pF (d < 0) on non-Gaussian sources
S = Z.mul(Z.level_sec(36, rng.normal(size=36) + 0j), Z.level_sec(-32, rng.normal(size=32) + 0j))
H1 = B.h1(B.from_profiles(4, 1, grid(S)))
F = B.mul1(H1, B.from_profiles(2, 1, grid(sec(2))))
W = B.h1(F); res['nested D h F - F, degree 6'] = rel(B.D1(W).data, F.data)
Fn = B.mul1(H1, B.from_profiles(-10, 1, grid(sec(-10)))); Wn = B.h1(Fn); gn = C.psi0(6, C.T)
res['nested D h F - (F - pF), degree -6'] = rel(B.D1(Wn).data, {c: w - (np.sum(w * gn) * C.DT) * gn for c, w in Fn.data.items()})
# flat factors against curve1d
F0 = (rng.normal(size=C._DB.shape) + 1j * rng.normal(size=C._DB.shape)) * np.exp(-0.3 * (C.KS ** 2 + C.NS ** 2))
s4 = grid(sec(4, (0, 1))); sm4 = grid(sec(-4))
res['flat x sec (degree 4)'] = rel(B.mul1(B.from_profiles(0, 0, F0), B.from_profiles(4, 0, s4)).data, C.mul_flat_sec(F0, 4, s4))
Fss = B.mul1(B.from_profiles(4, 0, s4), B.from_profiles(-4, 1, sm4)).data; Fex = C.mul_sec_sec_flat(4, s4, sm4)
res['sec x sec -> flat (4 x -4)'] = float(np.linalg.norm(Fss - Fex) / np.linalg.norm(Fex))
zs = [complex(*rng.uniform(0, 1, 2)) for _ in range(3)]
v = B.values(B.from_profiles(4, 0, s4), zs); vex = np.array([C.eval_sec(4, s4, z) for z in zs])
res['values (degree 4)'] = float(np.max(np.abs(v - vex)) / np.max(np.abs(vex)))
res['mean (degree 4 x -4)'] = float(abs(B.mean2(B.from_profiles(4, 0, s4), B.from_profiles(-4, 0, sm4)) - C.mean(s4, sm4, 4)) / abs(C.mean(s4, sm4, 4)))
for k, val in res.items(): print('%-46s %.2e' % (k, val))
print('time %.1fs' % (time.time() - t0))
json.dump(res, open('test_bsurf.json', 'w'), indent=1)
