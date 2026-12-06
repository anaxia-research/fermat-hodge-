"""Checks of the root projection p' (cone.root, cone.root_product; stage 3 (b)).
1. p' is a chain map: p'(D psi) = 0 on End(P) for psi of degrees -1 and 0, P on Gamma(1) and on Gamma(-1).
2. root_product(z, x) = root(z.x) for p' and p_eps, and the p_eps parts agree with peps_product of stage 2b.
3. On cohomology p' and p_eps are the same isomorphism Ext*(P, P) -> Ext*(O_Gamma, O_Gamma): on the classes c of End(P)
   (ker d_H perpendicular to im d_H) the matrices of c -> p'(i'c) and c -> p_eps(i'c) have full rank and agree up to
   one sign per part.
Output: test_root.json."""
import sys, os, time, json, numpy as np
_H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(_H, '..', 'entry')); sys.path.insert(0, _H)
sys.path.insert(0, os.path.join(_H, '..', 'twocurve'))
import zak1d as Z, curve1d as C, bsurf as B, cone as K, deck
from classes import class_space, as_hom
t0 = time.time(); res = {}
rng = np.random.default_rng(17)
grid = lambda S: {c: S.profile(c, C.T) for c in S.terms}
g4 = B.from_profiles(4, 0, grid(Z.level_sec(4, np.array(deck.cg4, complex))))
PTS = [0j, 0.5 + 0j, 0.5j, 0.5 + 0.5j]
class T:
    """random elements and sizes, as in test_cone.py"""
    @staticmethod
    def robj(d, deg):
        if d == 0:
            F = (rng.normal(size=C._DB.shape) + 1j * rng.normal(size=C._DB.shape)) * np.exp(-0.5 * (C.KS ** 2 + 0.2 * C.NS ** 2)) * ((np.abs(C.KS) <= 3) & (np.abs(C.NS) <= 8))
            return B.from_profiles(0, deg, F)
        S = Z.add_secs(Z.level_sec(d, rng.normal(size=abs(d)) + 1j * rng.normal(size=abs(d))), Z.level_sec(d, rng.normal(size=abs(d)), level=1))
        return B.from_profiles(d, deg, grid(S))
    @staticmethod
    def rhom(A, Bo, total):
        out = {}
        for i in A.slots:
            for j in Bo.slots:
                f = total - (j - i)
                if f < 0 or f > 2: continue
                d1, d2 = K.comp_deg(A, Bo, i, j)
                terms = [(1.0, T.robj(d1, f1), T.robj(d2, f - f1)) for f1 in (0, 1) if f - f1 in (0, 1)]
                if terms: out[(i, j)] = B.BElem(d1, d2, terms)
        return K.nonempty(out)
    _p1 = [complex(*rng.uniform(0, 1, 2)) for _ in range(3)]; _p2 = [complex(*rng.uniform(0, 1, 2)) for _ in range(3)]
    @staticmethod
    def size(phi):
        tot = 0.0
        for k, X in phi.items():
            for t, v in B.dense(X, T._p1, T._p2).items(): tot += float(np.sum(np.abs(v) ** 2))
        return float(np.sqrt(tot))
def flat_parts(parts):
    return {k: np.asarray(v) for k, v in K.finish(parts, ()).items()}
def rel(a, b):
    keys = set(a) | set(b); num = sum(np.sum(np.abs(a.get(k, 0) - b.get(k, 0)) ** 2) for k in keys)
    den = sum(np.sum(np.abs(b.get(k, 0)) ** 2) for k in keys) + sum(np.sum(np.abs(a.get(k, 0)) ** 2) for k in keys)
    return float(np.sqrt(num / max(den, 1e-300)))
for which in (0, 1):
    P = K.cone(0, which, g4, 'P'); Q = K.cone(0, 1 - which, g4, 'Q'); tag = 'Gamma(%s)' % ('1' if which == 0 else '-1')
    for tot in (-1, 0):
        psi = T.rhom(P, P, tot); dpsi = K.D(psi, P, P)
        for proj in ('prime', 'eps'):
            pe = flat_parts(K.root(dpsi, P, PTS, proj))
            for key, v in pe.items():
                res['%s %s(D psi) part %s, |psi| = %d' % (tag, proj, key, tot)] = float(np.max(np.abs(v))) / T.size(dpsi)
    x = T.rhom(P, Q, 0); y = T.rhom(Q, P, 1); xy = K.compose(x, y)
    for proj in ('prime', 'eps'):
        res['%s %s: root_product(x, y) = root(x.y)' % (tag, proj)] = rel(flat_parts(K.root_product(x, y, P, PTS, proj)), flat_parts(K.root(xy, P, PTS, proj)))
    a = flat_parts(K.root_product(x, y, P, PTS, 'eps')); b = flat_parts(K.peps_product(x, y, P, PTS))
    res['%s eps parts N, H1 = peps_product' % tag] = rel({k: a[k] for k in ('N', 'H1') if k in a}, b)
    # 3. classes of End(P), degrees 0 and 1
    for tot in (0, 1):
        b1, N, info = class_space(P, P, tot); nc = N.shape[1]
        cols = {'prime': {}, 'eps': {}}; z4 = np.zeros(4, complex)
        for k in range(nc):
            c = {}
            for q, e in enumerate(b1):
                if abs(N[q, k]) > 1e-14: K._add(c, e[0], B.BElem(e[4].d, e[5].d, [(complex(N[q, k]), e[4], e[5])]))
            ic = K.iprime(c, P, P)
            for proj in cols:
                fp = flat_parts(K.root(ic, P, PTS, proj))
                for key in ('O', 'N', 'H1'):
                    cols[proj].setdefault(key, []).append(np.broadcast_to(fp[key], (4,)) if key in fp else z4)
        out = dict(classes=nc)
        for key in sorted(set(cols['prime']) | set(cols['eps'])):
            Mp = np.array(cols['prime'][key]).T; Me = np.array(cols['eps'][key]).T
            if not (np.abs(Mp).max() > 1e-12 or np.abs(Me).max() > 1e-12): continue
            sp = np.real(np.vdot(Me, Mp)); sg = 1 if sp >= 0 else -1
            out[key] = dict(rank_prime=int(np.linalg.matrix_rank(Mp, 1e-8 * max(np.abs(Mp).max(), 1e-300))),
                            rank_eps=int(np.linalg.matrix_rank(Me, 1e-8 * max(np.abs(Me).max(), 1e-300))),
                            sign=sg, rel_diff_after_sign=float(np.linalg.norm(Mp - sg * Me) / max(np.linalg.norm(Me), 1e-300)))
        tot_rank = int(np.linalg.matrix_rank(np.vstack([np.array(cols['prime'][k]).T for k in cols['prime']]), 1e-8))
        out['rank_prime_all_parts'] = tot_rank
        res['%s classes of degree %d' % (tag, tot)] = out
print(json.dumps(res, indent=1))
print('time %.1fs' % (time.time() - t0))
json.dump(res, open('test_root.json', 'w'), indent=1)
