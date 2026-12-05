"""For a fixed line configuration, count the threefold class-sum vectors (and bit patterns) putting chi_{g_c} in its
window, for the single-surface involutions."""
import numpy as np, itertools, pickle, sys, time
from exact2 import classes, X, n
D2 = pickle.load(open('joint_step2.pkl', 'rb'))
li = int(sys.argv[1]) if len(sys.argv) > 1 else 0
lb = D2['bits'][li]
for g in ((2, 0, 0), (0, 2, 0), (0, 0, 2), (2, 2, 0), (2, 0, 2), (0, 2, 2)):
    S = [c for c in range(3) if g[c]]
    M = np.round(X[g].real).astype(np.int64); cls, sgn, G = classes(M)
    m = G.shape[0]
    isline = np.array([all(i >= 32 for i in range(n) if cls[i] == C) for C in range(m)])
    F = np.where(~isline)[0]; L = np.where(isline)[0]
    yL = np.array([sum(sgn[i] * (-1) ** int(sum(lb[i - 32][c] for c in S)) for i in range(n) if cls[i] == C) for C in L])
    GF = G[np.ix_(F, F)]; GB = G[np.ix_(F, L)]; GL = G[np.ix_(L, L)]
    const = yL @ GL @ yL; lin = 2 * GB @ yL
    sizes = [cls.count(C) for C in F]
    u = 12 if len(S) == 1 else -4
    rng = [np.arange(-s, s + 1, 2) for s in sizes]
    h = len(F) // 2
    A = np.array(list(itertools.product(*rng[:h]))); B = np.array(list(itertools.product(*rng[h:])))
    from math import comb
    def mult(Y, sz):  # number of +-1 patterns with these class sums
        out = np.ones(len(Y), np.float64)
        for k, s in enumerate(sz):
            out *= np.array([comb(s, (s + y) // 2) for y in Y[:, k]])
        return out
    mA = mult(A, sizes[:h]); mB = mult(B, sizes[h:])
    thB = np.einsum('ni,ij,nj->n', B, GF[h:, h:], B) + B @ lin[h:]
    cnt = 0; pat = 0.0
    for a, ma in zip(A, mA):
        v = const + a @ GF[:h, :h] @ a + a @ lin[:h] + 2 * (B @ (GF[h:, :h] @ a)) + thB
        ok = (v >= u - 94) & (v <= u + 94)
        cnt += ok.sum(); pat += (ma * mB[ok]).sum()
    print(g, 'class vectors in window', cnt, 'of', len(A) * len(B), ' bit patterns', f'{pat:.3e}', flush=True)
