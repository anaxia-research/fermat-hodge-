"""Anneal on subgroups H, with H-sectors given by a label function and twists acting through labels of xi mod 2."""
import numpy as np, itertools, json, sys
c = np.load('c_sectors.npy'); n = c.shape[0]
L = json.load(open('ladder_sectors.json'))
U = np.zeros((4, 4, 4), np.int64)
for k, v in L['U'].items(): U[tuple(int(x) for x in k.strip('()').split(','))] = v
XI = list(itertools.product(range(4), repeat=3))
def run(name, q, restarts=10, steps=20000, seed=0):
    """q: label of a sector; must be a group homomorphism (Z/4)^3 -> finite abelian group given by labels with
    q(x+y) determined by q(x), q(y).  Twists enter through q(kappa)."""
    labels = sorted(set(q(xi) for xi in XI)); lab = {l: a for a, l in enumerate(labels)}; m = len(labels)
    rep = {l: next(x for x in XI if q(x) == l) for l in labels}
    addt = np.zeros((m, m), int)
    for a in labels:
        for b in labels: addt[lab[a], lab[b]] = lab[q(tuple((x + y) % 4 for x, y in zip(rep[a], rep[b])))]
    negt = np.array([lab[q(tuple((-x) % 4 for x in rep[l]))] for l in labels])
    cH = np.zeros((n, n, m, m), np.int64); UH = np.zeros(m, np.int64)
    for xi in XI: UH[lab[q(xi)]] += U[xi]
    for d in labels:
        for xi in XI:
            sh = tuple((xi[t] + rep[d][t]) % 4 for t in range(3))
            cH[:, :, lab[q(xi)], lab[d]] += c[:, :, sh[0], sh[1], sh[2]]
    sub = lambda a, b: addt[a, negt[b]]
    rng = np.random.default_rng(seed); best = (10 ** 18, None)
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
        kq = list(rng.integers(0, m, size=n)); kq[0] = lab[q((0, 0, 0))]
        ch = chi(kq); v = np.maximum(ch - UH, 0).sum(); T = max(v, 1) / 5
        for s in range(steps):
            a = rng.integers(1, n); old = kq[a]
            ch2 = ch - contrib(kq, a); kq[a] = rng.integers(m); ch2 += contrib(kq, a)
            v2 = np.maximum(ch2 - UH, 0).sum()
            if v2 <= v or rng.random() < np.exp((v - v2) / T): ch, v = ch2, v2
            else: kq[a] = old
            T = max(T * 0.9995, 0.3)
            if v == 0: break
        if v < best[0]: best = (v, (list(kq), ch.copy()))
        if v == 0: break
    print(f'{name}: {m} sectors, U^H = {UH.tolist()}, best violation {best[0]}', flush=True)
    return best, labels, UH
if __name__ == '__main__':
    for b in itertools.product((0, 1), repeat=3):
        if b == (0, 0, 0): continue
        # H = {g in 2-torsion with g.b = 0}: its characters are xi mod 2 modulo <b>
        def q(x, b=b):
            v = tuple(t % 2 for t in x); w = tuple((vi + bi) % 2 for vi, bi in zip(v, b)); return min(v, w)
        run(f'order-4 subgroup of the 2-torsion orthogonal to b={b}', q, restarts=6, steps=15000)
    for b in itertools.product((0, 1), repeat=3):
        if b == (0, 0, 0): continue
        # H = <g_b>, g_b = -1 on the surfaces where b=1: characters xi.b mod 2
        run(f'order-2 subgroup <-1 on {b}>', lambda x, b=b: (sum(t * bb for t, bb in zip(x, b)) % 2,), restarts=4, steps=8000)
