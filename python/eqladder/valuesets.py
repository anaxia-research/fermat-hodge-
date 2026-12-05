"""Achievable values of chi_g(E,E) for the order-two elements g, each separately and exactly, over all twists modulo 2.
Classes as in exact2: chi_g = y^T G y, class sums y_C independent (disjoint pieces).  Threefold classes and line classes
are separated: chi_g = Th(yF) + 2 yF^T B yL + LL(yL)."""
import numpy as np, itertools, sys, json
from exact2 import classes, X, n
def split(g):
    M = np.round(X[g].real).astype(np.int64)
    cls, sgn, G = classes(M)
    m = G.shape[0]; sizes = np.array([cls.count(C) for C in range(m)])
    isline = np.array([all(i >= 32 for i in range(n) if cls[i] == C) for C in range(m)])
    assert all(all(i < 32 for i in range(n) if cls[i] == C) for C in range(m) if not isline[C])
    return G, sizes, isline
def values(g, lo, hi):
    G, sizes, isline = split(g)
    F = np.where(~isline)[0]; Lc = np.where(isline)[0]
    GF = G[np.ix_(F, F)]; GB = G[np.ix_(F, Lc)]; GL = G[np.ix_(Lc, Lc)]
    # line configurations: class sums in range(-s, s+1, 2); fix nothing (sign symmetry harmless)
    Lr = [np.arange(-s, s + 1, 2) for s in sizes[Lc]]
    YL = np.array(list(itertools.product(*Lr)))
    LL = np.einsum('ni,ij,nj->n', YL, GL, YL); CB = YL @ GB.T          # (nL,), (nL, nF): coupling vector
    # reduce coupling: the space spanned by rows of GB
    U_, sv, Vt = np.linalg.svd(GB.astype(float)); r = int((sv > 1e-9).sum())
    print(f'  g={g}: {len(F)} threefold classes, {len(Lc)} line classes, coupling rank {r}', flush=True)
    # coupling functionals: integer basis of the row space of GB^T: use distinct rows of GB^T up to scaling
    Fr = [np.arange(-s, s + 1, 2) for s in sizes[F]]
    nconf = np.prod([len(a) for a in Fr]); print(f'  threefold configurations: {nconf}', flush=True)
    # enumerate threefold configs in chunks; key: the coupling vector yF^T GB (length nL classes) projected:
    # store, for each distinct coupling vector c = GB^T yF, the set of Th values.
    from collections import defaultdict
    table = defaultdict(set)
    grids = np.meshgrid(*Fr, indexing='ij')
    YF = np.stack([gr.ravel() for gr in grids], 1).astype(np.int64)
    for a in range(0, len(YF), 2_000_000):
        Y = YF[a:a + 2_000_000]
        Th = np.einsum('ni,ij,nj->n', Y, GF, Y); Cv = Y @ GB
        keys, inv = np.unique(Cv, axis=0, return_inverse=True)
        for k_i in range(len(keys)):
            table[tuple(keys[k_i])].update(np.unique(Th[inv.ravel() == k_i]).tolist())
    print(f'  distinct coupling vectors: {len(table)}', flush=True)
    vals = set()
    for key, ths in table.items():
        ths = np.array(sorted(ths)); kv = np.array(key)
        base = LL + 2 * (YL @ kv)                                   # per line config
        for b in np.unique(base):
            lo_t, hi_t = lo - b, hi - b
            sel = ths[(ths >= lo_t) & (ths <= hi_t)]
            vals.update((sel + b).tolist())
    return sorted(vals)
if __name__ == '__main__':
    U_g = {'single': 12, 'pair': -4}
    out = {}
    for g, kind in (((2, 2, 0), 'pair'), ((2, 0, 0), 'single')):
        v = values(g, U_g[kind] - 94, U_g[kind] + 94)
        print(kind, g, 'achievable chi_g in the window:', v, flush=True); out[kind] = v
    json.dump(out, open('valuesets.json', 'w'))
