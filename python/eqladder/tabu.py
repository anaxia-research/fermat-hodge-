"""Tabu search over the twists kappa_i in (Z/4)^3 for the sector bounds chi_xi <= U_xi, evaluating all 64 values of
one twist at once.  Optional quotient: work with H-sectors (a homomorphism q on (Z/4)^3) for subgroup tests."""
import numpy as np, itertools, json, sys, time
c = np.load('c_sectors.npy'); n = c.shape[0]
L = json.load(open('ladder_sectors.json'))
U = np.zeros((4, 4, 4), np.int64)
for k, v in L['U'].items(): U[tuple(int(x) for x in k.strip('()').split(','))] = v
XI = list(itertools.product(range(4), repeat=3)); enc = lambda x: 16 * x[0] + 4 * x[1] + x[2]
SUB = np.array([[enc(tuple((a - b) % 4 for a, b in zip(XI[p], XI[q]))) for q in range(64)] for p in range(64)])  # SUB[p,q]=p-q
def build(q=None):
    """R[i,j,d,eta]: contribution of the pair (i,j) to H-sector eta when kappa_i - kappa_j = d."""
    if q is None: labels = XI
    else: labels = sorted(set(q(x) for x in XI))
    lab = {l: a for a, l in enumerate(labels)}; m = len(labels)
    proj = np.zeros((64, m))
    for p, x in enumerate(XI): proj[p, lab[x if q is None else q(x)]] = 1
    R = np.zeros((n, n, 64, m), np.int64)
    cf = c.reshape(n, n, 64)
    for d in range(64):
        idx = [enc(tuple((XI[p][t] + XI[d][t]) % 4 for t in range(3))) for p in range(64)]   # xi + d
        R[:, :, d, :] = (cf[:, :, idx] @ proj).astype(np.int64)
    UH = (U.reshape(64) @ proj).astype(np.int64)
    return R, UH
def search(R, UH, iters=4000, restarts=20, seed=0, tenure=7, verbose=False):
    rng = np.random.default_rng(seed); best = (10 ** 18, None)
    ar = np.arange(n)
    for r in range(restarts):
        k = rng.integers(0, 64, size=n); k[0] = 0
        ch = R[ar[:, None], ar[None, :], SUB[k[:, None], k[None, :]]].sum(axis=(0, 1))
        tabu = np.zeros((n, 64), int); v = np.maximum(ch - UH, 0).sum(); bl = (v, k.copy())
        for it in range(iters):
            moves = []
            a_list = rng.choice(np.arange(1, n), size=12, replace=False)
            bestmove = None
            for a in a_list:
                cur = R[a, ar, SUB[k[a], k]].sum(0) + R[ar, a, SUB[k, k[a]]].sum(0) - R[a, a, 0]
                # all 64 values t
                newc = R[a, ar[None, :], SUB[np.arange(64)[:, None], k[None, :]]].sum(1) \
                     + R[ar[None, :], a, SUB[k[None, :], np.arange(64)[:, None]]].sum(1)
                # correct the diagonal term counted twice and using old k[a]
                newc = newc - R[a, a, SUB[np.arange(64), k[a]]] - R[a, a, SUB[k[a], np.arange(64)]] + R[a, a, 0][None, :]
                cand = ch[None, :] - cur[None, :] + newc
                vals = np.maximum(cand - UH[None, :], 0).sum(1)
                vals[k[a]] = 10 ** 18
                for t in np.argsort(vals)[:3]:
                    if tabu[a, t] > it and vals[t] >= bl[0]: continue
                    if bestmove is None or vals[t] < bestmove[0]: bestmove = (vals[t], a, t, cand[t])
                    break
            if bestmove is None: continue
            vv, a, t, cnew = bestmove
            tabu[a, k[a]] = it + tenure + rng.integers(0, 5)
            k[a] = t; ch = cnew; v = vv
            if v < bl[0]: bl = (v, k.copy())
            if v == 0: break
        if verbose: print('  restart', r, 'best', bl[0], flush=True)
        if bl[0] < best[0]: best = bl
        if best[0] == 0: break
    return best
if __name__ == '__main__':
    t0 = time.time()
    tests = [('2-torsion orth (1,1,0) [control, feasible]', lambda x: min(tuple(t % 2 for t in x), tuple((t + b) % 2 for t, b in zip(x, (1, 1, 0))))),
             ('2-torsion orth (1,0,0)', lambda x: min(tuple(t % 2 for t in x), tuple((t + b) % 2 for t, b in zip(x, (1, 0, 0))))),
             ('2-torsion (Z/2)^3', lambda x: tuple(t % 2 for t in x)),
             ('full G', None)]
    for name, q in tests:
        R, UH = build(q)
        b = search(R, UH, iters=3000, restarts=10, seed=1)
        print(f'{name}: best violation {b[0]}  ({time.time() - t0:.0f}s)', flush=True)
        np.save(f'tabu_best_{name.split()[0]}_{len(UH)}.npy', b[1])
