import sys, numpy as np, time
import os; _H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(_H, '..', 'entry')); sys.path.insert(0, _H)
import zak1d as Z, curve1d as C
from surface_pm import *
rng = np.random.default_rng(3); t0 = time.time()
grid = lambda S: {c: S.profile(c, C.T) for c in S.terms}
def rnd(d, deg, lev=(0, 1)):
    if d == 0:
        F = (rng.normal(size=C._DB.shape) + 1j * rng.normal(size=C._DB.shape)) * np.exp(-0.3 * (C.KS ** 2 + C.NS ** 2)); return Obj(0, deg, F)
    S = Z.level_sec(d, rng.normal(size=abs(d)) + 1j * rng.normal(size=abs(d)))
    if 1 in lev: S = Z.add_secs(S, Z.level_sec(d, rng.normal(size=abs(d)), level=1))
    return Obj(d, deg, grid(S))
pts1 = [complex(*rng.uniform(0, 1, 2)) for _ in range(4)]; pts2 = [complex(*rng.uniform(0, 1, 2)) for _ in range(4)]
def diff(X, Y):
    A, B = dense(X, pts1, pts2), dense(Y, pts1, pts2); keys = set(A) | set(B)
    num = sum(np.sum(np.abs(A.get(k, 0) - B.get(k, 0)) ** 2) for k in keys); den = sum(np.sum(np.abs(B.get(k, 0)) ** 2) for k in keys)
    return float(np.sqrt(num / max(den, 1e-300)))
res = {}
for (d1, d2) in ((4, -6), (-4, 6), (4, 0), (0, -6), (6, 4)):
    for t1, t2 in ((0, 0), (1, 0), (0, 1), (1, 1)):
        X = Elem(d1, d2, [(1.0, rnd(d1, t1), rnd(d2, t2))])
        lhs = D(h(X)).add(h(D(X))); rhs = X.add(ip(X).scale(-1))
        res['(%d,%d) type %d%d: Dh+hD = 1-ip' % (d1, d2, t1, t2)] = diff(lhs, rhs)
        hh = h(h(X)); ph = ip(h(X)); hip = h(ip(X))
        res['(%d,%d) type %d%d: |hh|,|ph|,|h ip|' % (d1, d2, t1, t2)] = max(sum(abs(c) * a.norm() * b.norm() for c, a, b in Y.terms) for Y in (hh, ph, hip)) if any(Y.terms for Y in (hh, ph, hip)) else 0.0
# Leibniz on a product of mixed degrees
X = Elem(4, -2, [(1.0, rnd(4, 0), rnd(-2, 0))]); Y = Elem(2, 6, [(1.0, rnd(2, 0), rnd(6, 1))])
lhs = D(mul(X, Y)); rhs = mul(D(X), Y).add(mul(X, D(Y)))      # |X| = 0
assert lhs.terms and rhs.terms
X1 = Elem(4, -2, [(1.0, rnd(4, 1), rnd(-2, 0))]); Y1 = Elem(2, 6, [(1.0, rnd(2, 0), rnd(6, 0))])
res['product: Leibniz, |X| = 1'] = diff(D(mul(X1, Y1)), mul(D(X1), Y1).add(mul(X1, D(Y1)).scale(-1)))
res['product: Leibniz D(XY) = DX Y + (-1)^|X| X DY'] = diff(lhs, rhs)
worst = {}
for k, v in res.items():
    tag = k.split(':')[1].strip(); worst[tag] = max(worst.get(tag, 0), v)
for k, v in worst.items(): print('%-34s worst %.2e' % (k, v))
print('time %.1fs' % (time.time() - t0))
import json; json.dump({'all': {k: float(v) for k, v in res.items()}, 'worst': worst}, open('test_surface_pm.json', 'w'), indent=1)
