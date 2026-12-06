"""Checks of cone.py: D^2 = 0, Leibniz, the perturbed retraction (D h' + h' D = 1 - i'p', side conditions) on Hom
complexes between Koszul cones, and the root projection p_eps as a chain map."""
import sys, os, time, json, numpy as np
_H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(_H, '..', 'entry')); sys.path.insert(0, _H)
sys.path.insert(0, os.path.join(_H, '..', 'twocurve'))
import zak1d as Z, curve1d as C, bsurf as B, cone as K, deck
rng = np.random.default_rng(11); t0 = time.time(); res = {}
grid = lambda S: {c: S.profile(c, C.T) for c in S.terms}
g4 = B.from_profiles(4, 0, grid(Z.level_sec(4, np.array(deck.cg4, complex))))
PTS = [0j, 0.5 + 0j, 0.5j, 0.5 + 0.5j]
assert np.max(np.abs(B.values(g4, PTS))) < 1e-9

def robj(d, deg):
    if d == 0:
        F = (rng.normal(size=C._DB.shape) + 1j * rng.normal(size=C._DB.shape)) * np.exp(-0.5 * (C.KS ** 2 + 0.2 * C.NS ** 2)) * ((np.abs(C.KS) <= 3) & (np.abs(C.NS) <= 8))
        return B.from_profiles(0, deg, F)
    S = Z.add_secs(Z.level_sec(d, rng.normal(size=abs(d)) + 1j * rng.normal(size=abs(d))), Z.level_sec(d, rng.normal(size=abs(d)), level=1))
    return B.from_profiles(d, deg, grid(S))

def rhom(A, Bo, total, harmonic=False):
    """random element of total degree `total`: in each component the form types (f1, f2) with j - i + f = total"""
    out = {}
    for i in A.slots:
        for j in Bo.slots:
            f = total - (j - i)
            if f < 0 or f > 2: continue
            d1, d2 = K.comp_deg(A, Bo, i, j); terms = []
            for f1 in (0, 1):
                f2 = f - f1
                if f2 not in (0, 1): continue
                terms.append((1.0, robj(d1, f1), robj(d2, f2)))
            if terms:
                X = B.BElem(d1, d2, terms); out[(i, j)] = B.ip(X) if harmonic else X
    return K.nonempty(out)

p1 = [complex(*rng.uniform(0, 1, 2)) for _ in range(3)]; p2 = [complex(*rng.uniform(0, 1, 2)) for _ in range(3)]
def dense(phi):
    out = {}
    for k, X in phi.items():
        for t, v in B.dense(X, p1, p2).items(): out[(k, t)] = out.get((k, t), 0) + v
    return out
def diff(phi, psi):
    a, b = dense(phi), dense(psi); keys = set(a) | set(b)
    num = sum(np.sum(np.abs(a.get(k, 0) - b.get(k, 0)) ** 2) for k in keys)
    den = sum(np.sum(np.abs(b.get(k, 0)) ** 2) for k in keys) + sum(np.sum(np.abs(a.get(k, 0)) ** 2) for k in keys)
    return float(np.sqrt(num / max(den, 1e-300)))
def size(phi): return float(np.sqrt(sum(np.sum(np.abs(v) ** 2) for v in dense(phi).values())))

# objects: P on Gamma(1), Q on Gamma(-1) (twists chosen so that every slot bundle has nonzero degrees), and the
# step complex Hom(Q0, P0) with equal twists (flat components)
P = K.cone(0, 0, g4, 'P'); Q = K.cone(-3, 1, g4, 'Q'); R = K.cone(2, 0, g4, 'R'); L = K.line(1)
P0 = K.cone(0, 0, g4, 'P0'); Q0 = K.cone(0, 1, g4, 'Q0')
for (A, Bo, tag) in ((Q, P, 'Hom(Q,P)'), (L, Q, 'Hom(L,Q)'), (Q0, P0, 'Hom(Q0,P0) flat')):
    for tot in (0, 1):
        phi = rhom(A, Bo, tot)
        res['%s deg %d: D^2' % (tag, tot)] = size(K.D(K.D(phi, A, Bo), A, Bo)) / size(phi)
        hp = K.hprime(phi, A, Bo)
        lhs = K.add(K.D(hp, A, Bo), K.hprime(K.D(phi, A, Bo), A, Bo))
        rhs = K.add(phi, K.scale(K.iprime(K.pprime(phi, A, Bo), A, Bo), -1))
        res['%s deg %d: D h\' + h\' D = 1 - i\'p\'' % (tag, tot)] = diff(lhs, rhs)
        c = rhom(A, Bo, tot, harmonic=True)
        res['%s deg %d: p\'i\' = 1' % (tag, tot)] = diff(K.pprime(K.iprime(c, A, Bo), A, Bo), c)
        sides = [K.hprime(K.iprime(c, A, Bo), A, Bo), K.pprime(hp, A, Bo), K.hprime(hp, A, Bo)]
        res['%s deg %d: |h\'i\'|,|p\'h\'|,|h\'h\'|' % (tag, tot)] = max(size(s) for s in sides) / size(phi)
# Leibniz for the product Hom(R,Q) x Hom(Q,P)
for (tx, ty) in ((0, 1), (1, 0), (1, 1)):
    x = rhom(R, Q, tx); y = rhom(Q, P, ty)
    lhs = K.D(K.compose(x, y), R, P)
    rhs = K.add(K.compose(K.D(x, R, Q), y), K.scale(K.compose(x, K.D(y, Q, P)), (-1) ** tx))
    res['Leibniz |x|=%d |y|=%d' % (tx, ty)] = diff(lhs, rhs)
# p_eps is a chain map: p_eps(D psi) = 0 on End(P0), and agrees with peps_product
psi = rhom(P0, P0, 0); dpsi = K.D(psi, P0, P0)
pe = K.finish(K.peps(dpsi, P0, PTS), ())
res['p_eps(D psi) / |D psi|'] = max(float(np.max(np.abs(v))) for v in pe.values()) / size(dpsi) if pe else 0.0
x = rhom(P0, Q0, 0); y = rhom(Q0, P0, 1)
a = K.finish(K.peps(K.compose(x, y), P0, PTS), ()); b = K.finish(K.peps_product(x, y, P0, PTS), ())
res['p_eps(x.y) = peps_product(x, y)'] = max(float(np.max(np.abs(a[k] - b[k])) / max(np.max(np.abs(a[k])), 1e-300)) for k in a)
worst = {}
for k, v in res.items():
    print('%-52s %.2e' % (k, v)); tag = k.split(':')[-1].strip() if ':' in k else k.split(' |')[0]
    worst[tag] = max(worst.get(tag, 0), v)
print('time %.1fs' % (time.time() - t0))
json.dump({'all': res, 'worst': worst}, open('test_cone.json', 'w'), indent=1)
