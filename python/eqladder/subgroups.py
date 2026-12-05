"""Necessary conditions from subgroups.  U_g - chi_g(E,E) must be a positive-definite function on G with value 94 at 1,
so |U_g - chi_g| <= 94 for every g, and for every subgroup H the H-sector sums obey the bounds.  For each order-two g
the form chi_g = w^T X_g w over signs w; report its rank and whether the window is reachable (annealing)."""
import numpy as np, itertools, json
X = np.load('chi_g_pairs.npy'); n = X.shape[-1]
U4 = np.array([1, 1j, -1, -1j])
L = json.load(open('ladder_sectors.json'))
U = np.zeros((4, 4, 4))
for k, v in L['U'].items(): U[tuple(int(x) for x in k.strip('()').split(','))] = v
def Ug(g): return sum(U[xi] * np.prod([U4[g[c]] ** xi[c] for c in range(3)]) for xi in itertools.product(range(4), repeat=3))
rng = np.random.default_rng(1)
for g in itertools.product((0, 2), repeat=3):
    if g == (0, 0, 0): continue
    M = X[g].real; assert np.allclose(M, M.T) and np.abs(X[g].imag).max() < 1e-9
    ug = Ug(g).real; lo, hi = ug - 94, ug + 94
    ev = np.linalg.eigvalsh(M)
    best = None; seen_min, seen_max = 1e18, -1e18
    for t in range(300):
        w = rng.choice([-1., 1.], n); v = w @ M @ w
        for it in range(400):
            i = rng.integers(n); w[i] *= -1; v2 = w @ M @ w
            tgt = (lo + hi) / 2
            if abs(v2 - tgt) <= abs(v - tgt) or rng.random() < 0.02: v = v2
            else: w[i] *= -1
            seen_min, seen_max = min(seen_min, v), max(seen_max, v)
            if lo <= v <= hi: best = v; break
        if best is not None: break
    print(g, 'U_g =', round(ug), ' window', (round(lo), round(hi)), ' rank', int((np.abs(ev) > 1e-8).sum()),
          ' eig range', (round(ev.min(), 2), round(ev.max(), 2)), ' hit:', best, ' seen', (round(seen_min), round(seen_max)))
