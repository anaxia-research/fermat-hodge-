"""Anneal the sector bounds restricted to a subgroup H of G = mu_4^3: H-sectors are classes of xi modulo the
annihilator of H, given by a linear map q: (Z/4)^3 -> Z/4^m (or Z/2).  Only q(kappa_i) matters."""
import numpy as np, itertools, json, sys
c = np.load('c_sectors.npy'); n = c.shape[0]
L = json.load(open('ladder_sectors.json'))
U = np.zeros((4, 4, 4), np.int64)
for k, v in L['U'].items(): U[tuple(int(x) for x in k.strip('()').split(','))] = v
XI = list(itertools.product(range(4), repeat=3))
def run(name, q, mods, restarts=8, steps=20000, seed=0):
    labels = sorted(set(q(xi) for xi in XI)); lab = {l: a for a, l in enumerate(labels)}; m = len(labels)
    # cH[i,j,a,b]: contribution of pair (i,j) to H-sector a when q(kappa_i - kappa_j) = labels[b]
    cH = np.zeros((n, n, m, m), np.int64)
    UH = np.zeros(m, np.int64)
    for xi in XI: UH[lab[q(xi)]] += U[xi]
    for d in labels:
        # choose a representative d3 in (Z/4)^3 with q(d3) = d
        d3 = next(x for x in XI if q(x) == d)
        for xi in XI:
            sh = tuple((xi[t] + d3[t]) % 4 for t in range(3))
            cH[:, :, lab[q(xi)], lab[d]] += c[:, :, sh[0], sh[1], sh[2]]
    sub = lambda a, b: lab[tuple((x - y) % mo for x, y, mo in zip(a, b, mods))]
    rng = np.random.default_rng(seed); best = 10 ** 18
    def chi(kq):
        out = np.zeros(m, np.int64)
        for i in range(n):
            for j in range(n): out += cH[i, j, :, sub(kq[i], kq[j])]
        return out
    def contrib(kq, a):
        out = cH[a, a, :, sub(kq[a], kq[a])].copy()
        for j in range(n):
            if j != a: out += cH[a, j, :, sub(kq[a], kq[j])] + cH[j, a, :, sub(kq[j], kq[a])]
        return out
    for r in range(restarts):
        kq = [labels[rng.integers(m)] for _ in range(n)]
        ch = chi(kq); v = np.maximum(ch - UH, 0).sum(); T = max(v, 1) / 5
        for s in range(steps):
            a = rng.integers(1, n); old = kq[a]
            ch2 = ch - contrib(kq, a); kq[a] = labels[rng.integers(m)]; ch2 += contrib(kq, a)
            v2 = np.maximum(ch2 - UH, 0).sum()
            if v2 <= v or rng.random() < np.exp((v - v2) / T): ch, v = ch2, v2
            else: kq[a] = old
            T = max(T * 0.9995, 0.5)
            if v == 0: break
        best = min(best, v)
        if v == 0: break
    print(f'{name}: {m} H-sectors, U^H = {UH.tolist()}, best violation {best}', flush=True)
    return best
if __name__ == '__main__':
    run('2-torsion (Z/2)^3', lambda x: tuple(t % 2 for t in x), (2, 2, 2))
    run('surface 1 mu_4', lambda x: (x[0],), (4,))
    run('diagonal mu_4 (i,i,i)', lambda x: ((x[0] + x[1] + x[2]) % 4,), (4,))
    run('(i,i,1)', lambda x: ((x[0] + x[1]) % 4,), (4,))
    run('(i,-i,1)', lambda x: ((x[0] - x[1]) % 4,), (4,))
    run('(i,i,-i)', lambda x: ((x[0] + x[1] - x[2]) % 4,), (4,))
    run('(i,-1,1)', lambda x: ((x[0] + 2 * x[1]) % 4,), (4,))
    run('surfaces 1,2 mu_4^2', lambda x: (x[0], x[1]), (4, 4), restarts=6)
