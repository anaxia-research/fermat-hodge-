"""Joint 2-torsion test, step 1.  For each order-two g, chi_g = Th_g(yF) + 2 yF.GB_g.yL + LL_g(yL), and the coupling
yF.GB_g factors through r_g <= 2 integers (the key).  For every one of the 8^7 line twists (k_0 = 0) and every g we find
the keys for which some threefold configuration puts chi_g in its window [U_g - 94, U_g + 94]."""
import numpy as np, itertools, pickle, sys, time
from valuesets import split
from exact2 import classes, X, n
Ug = {1: 12, 2: -4, 3: 252}
def table_for(g):
    M = np.round(X[g].real).astype(np.int64); cls, sgn, G = classes(M)
    m = G.shape[0]; sizes = np.array([cls.count(C) for C in range(m)])
    isline = np.array([all(i >= 32 for i in range(n) if cls[i] == C) for C in range(m)])
    F = np.where(~isline)[0]; Lc = np.where(isline)[0]
    GF = G[np.ix_(F, F)]; GB = G[np.ix_(F, Lc)]; GL = G[np.ix_(Lc, Lc)]
    r = np.linalg.matrix_rank(GB.astype(float))
    cols = next(c for c in itertools.combinations(range(len(Lc)), r) if np.linalg.matrix_rank(GB[:, list(c)].astype(float)) == r)
    P = GB[:, list(cols)]; coef = np.linalg.lstsq(P.astype(float), GB.astype(float), rcond=None)[0]
    assert np.allclose(P @ coef, GB)
    rng = [np.arange(-s, s + 1, 2) for s in sizes[F]]
    h = len(F) // 2
    A = np.array(list(itertools.product(*rng[:h]))); B = np.array(list(itertools.product(*rng[h:])))
    GAA, GAB, GBB = GF[:h, :h], GF[:h, h:], GF[h:, h:]
    thB = np.einsum('ni,ij,nj->n', B, GBB, B); cB = B @ P[h:]
    table = {}
    for a in A:
        th = a @ GAA @ a + 2 * (B @ (GAB.T @ a)) + thB; cu = cB + a @ P[:h]
        keys, inv = np.unique(cu, axis=0, return_inverse=True); inv = inv.ravel()
        order = np.argsort(inv, kind='stable'); bounds = np.searchsorted(inv[order], np.arange(len(keys) + 1))
        for t in range(len(keys)):
            table.setdefault(tuple(keys[t]), set()).update(np.unique(th[order[bounds[t]:bounds[t + 1]]]).tolist())
    keys = sorted(table); ths = [np.array(sorted(table[k]), dtype=np.int64) for k in keys]
    # line classes: members and signs, for building yL from line twists
    members = [[(i - 32, sgn[i]) for i in range(n) if cls[i] == C] for C in Lc]
    return dict(g=g, keys=np.array(keys), coef=coef, ths=ths, GL=GL, members=members, U=Ug[sum(1 for x in g if x)])
if __name__ == '__main__':
    tw = [g for g in itertools.product((0, 2), repeat=3) if g != (0, 0, 0)]
    T = {}
    for g in tw:
        t0 = time.time(); T[g] = table_for(g)
        print(g, 'keys', len(T[g]['keys']), f'{time.time() - t0:.0f}s', flush=True)
    pickle.dump(T, open('joint_tables.pkl', 'wb'))
