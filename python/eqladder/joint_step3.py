"""Step 3: the key contribution of each family of eight threefolds, over all 8^8 twist choices of its pieces."""
import numpy as np, itertools, pickle, time
from exact2 import classes, X, n
tw = [g for g in itertools.product((0, 2), repeat=3) if g != (0, 0, 0)]
info = {}
for g in tw:
    M = np.round(X[g].real).astype(np.int64); cls, sgn, G = classes(M)
    m = G.shape[0]
    isline = np.array([all(i >= 32 for i in range(n) if cls[i] == C) for C in range(m)])
    F = np.where(~isline)[0]; Lc = np.where(isline)[0]
    GB = G[np.ix_(F, Lc)]; r = np.linalg.matrix_rank(GB.astype(float))
    cols = next(c for c in itertools.combinations(range(len(Lc)), r) if np.linalg.matrix_rank(GB[:, list(c)].astype(float)) == r)
    P = GB[:, list(cols)]
    rowof = {C: k for k, C in enumerate(F)}
    # per piece i < 32: its class row of P times sgn: key contribution sgn_i * (-1)^{S.k_i} * P[row(cls_i)]
    contrib = np.zeros((32, r), np.int64)
    for i in range(32): contrib[i] = sgn[i] * P[rowof[cls[i]]]
    info[g] = contrib
# families: pieces 0..7 = T0, then G \ T0 in the order of target_sectors (24 pieces); group them by A-position
from target_sectors import pieces
fam = {}
for i in range(32):
    z = pieces[i][2][1]
    key = 'T0' if pieces[i][2][0] == 'T0' else 'A@' + str([c for c in range(3) if z[c] % 2 == 0][0])
    fam.setdefault(key, []).append(i)
print({k: len(v) for k, v in fam.items()})
cfg = np.zeros((8 ** 8, 8), np.int8)
ar = np.arange(8 ** 8, dtype=np.int64)
for j in range(8): cfg[:, j] = (ar >> (3 * (7 - j))) & 7
del ar
out = {}
for name, mem in fam.items():
    t0 = time.time(); vecs = []
    for g in tw:
        S = [c for c in range(3) if g[c]]
        mask = sum(1 << c for c in S)
        # parity of S.k for k in 0..7 (bit c of k is k_c)
        par = np.array([(-1) ** bin(k & mask).count('1') for k in range(8)])
        C = info[g][mem].astype(np.int16)
        acc = np.zeros((len(cfg), C.shape[1]), np.int16)
        for j in range(8): acc += par.astype(np.int16)[cfg[:, j]][:, None] * C[j][None, :]
        vecs.append(acc)
    V = np.concatenate(vecs, 1).astype(np.int16)
    del vecs
    # unique rows via a void view
    Vc = np.ascontiguousarray(V); vv = Vc.view(np.dtype((np.void, Vc.dtype.itemsize * Vc.shape[1]))).ravel()
    _, first = np.unique(vv, return_index=True); U_ = V[first]; del V, Vc, vv
    out[name] = (U_, None)
    print(name, 'distinct key vectors', len(U_), f'{time.time() - t0:.0f}s', flush=True)
pickle.dump({'fam': fam, 'vecs': {k: v[0] for k, v in out.items()}}, open('joint_step3.pkl', 'wb'))
