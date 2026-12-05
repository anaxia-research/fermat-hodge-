"""Step 2: for each line twist configuration (k_lambda in (Z/2)^3, k_0 = 0) and each involution g, the set K_g of
threefold keys compatible with the window of chi_g.  Saves the configurations for which every K_g is nonempty."""
import numpy as np, itertools, pickle, time
T = pickle.load(open('joint_tables.pkl', 'rb'))
tw = sorted(T)
K7 = np.array(list(itertools.product(range(8), repeat=7)), dtype=np.int64)
bits = np.zeros((len(K7), 8, 3), np.int64)
for j in range(7):
    for c in range(3): bits[:, j + 1, c] = (K7[:, j] >> c) & 1
alive = np.ones(len(K7), bool); allowed = {}
for g in tw:
    t = T[g]; S = [c for c in range(3) if g[c]]
    w = (-1) ** bits[:, :, S].sum(2)                                     # (N, 8)
    YL = np.stack([sum(s * w[:, i] for i, s in mem) for mem in t['members']], 1)
    LL = np.einsum('ni,ij,nj->n', YL, t['GL'], YL)
    lo, hi = t['U'] - 94, t['U'] + 94
    cv = t['keys'] @ t['coef']                                           # (K, nL)
    ok_any = np.zeros(len(K7), bool); A = np.zeros((len(K7), len(t['keys'])), bool)
    for kk in range(len(t['keys'])):
        base = np.round(LL + 2 * (YL @ cv[kk])).astype(np.int64)
        th = t['ths'][kk]
        i1 = np.searchsorted(th, lo - base, 'left'); i2 = np.searchsorted(th, hi - base, 'right')
        A[:, kk] = i2 > i1
    allowed[g] = A
    alive &= A.any(1)
    print(g, 'line configs with some compatible key:', A.any(1).sum(), ' alive so far:', alive.sum(), flush=True)
idx = np.where(alive)[0]
pickle.dump({'idx': idx, 'bits': bits[idx], 'allowed': {g: allowed[g][idx] for g in tw}}, open('joint_step2.pkl', 'wb'))
print('alive line configurations:', len(idx))
