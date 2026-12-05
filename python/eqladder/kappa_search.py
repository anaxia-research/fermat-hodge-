"""Search over the linearisation twists kappa_i in (Z/4)^3 of the forty pieces for one meeting every sector bound
chi_xi(E,E) <= U_xi.  chi_xi = sum_{ij} c_ij(xi + kappa_i - kappa_j), with c_ij the sector multiplicities of the pair."""
import numpy as np, itertools, json, sys
X = np.load('chi_g_pairs.npy')                          # [g1,g2,g3,i,j], signs included
n = X.shape[-1]
U4 = np.array([1, 1j, -1, -1j])
# c[i,j,e1,e2,e3] = (1/64) sum_g conj(e(g)) X_g[i,j]
F = np.array([[np.conj(U4[g]) ** e for g in range(4)] for e in range(4)])      # F[e,g]
c = np.einsum('ag,bh,ck,ghkij->ijabc', F, F, F, X) / 64
assert np.abs(c.imag).max() < 1e-8 and np.abs(c - np.round(c)).max() < 1e-8
c = np.round(c.real).astype(np.int64)
np.save('c_sectors.npy', c)
L = json.load(open('ladder_sectors.json'))
U = np.zeros((4, 4, 4), np.int64)
for k, v in L['U'].items(): U[tuple(int(x) for x in k.strip('()').split(','))] = v
def chi_all(kap):
    out = np.zeros((4, 4, 4), np.int64)
    for i in range(n):
        for j in range(n):
            d = (kap[i] - kap[j]) % 4                    # chi_xi += c_ij(xi + d)
            out += np.roll(c[i, j], shift=tuple(-d), axis=(0, 1, 2))
    return out
def viol(ch): return np.maximum(ch - U, 0).sum()
def contrib(kap, a):
    """the part of chi_xi from pairs involving a (rows and columns, diagonal once)."""
    out = np.zeros((4, 4, 4), np.int64)
    for j in range(n):
        d = (kap[a] - kap[j]) % 4
        out += np.roll(c[a, j], shift=tuple(-d), axis=(0, 1, 2))
        if j != a:
            out += np.roll(c[j, a], shift=tuple(d), axis=(0, 1, 2))
    return out
if __name__ == '__main__':
    k0 = np.zeros((n, 3), int)
    ch0 = chi_all(k0); print('natural: violation', viol(ch0), ' sum', ch0.sum())
    print('diagonal part (independent of kappa): sectors with sum_i c_ii > U:',
          int((sum(c[i, i] for i in range(n)) > U).sum()), ' diag values', sorted(set(sum(c[i, i] for i in range(n)).ravel())))
    rng = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 0)
    best = (10 ** 18, None)
    moves = [np.array(m) for m in itertools.product(range(4), repeat=3)]
    for restart in range(int(sys.argv[2]) if len(sys.argv) > 2 else 20):
        kap = rng.integers(0, 4, size=(n, 3)); kap[0] = 0
        ch = chi_all(kap); v = viol(ch); T = 2000.0
        for step in range(30000):
            a = rng.integers(1, n); new = moves[rng.integers(64)]
            old = kap[a].copy()
            ch2 = ch - contrib(kap, a); kap[a] = new; ch2 = ch2 + contrib(kap, a)
            v2 = viol(ch2)
            if v2 <= v or rng.random() < np.exp((v - v2) / T): ch, v = ch2, v2
            else: kap[a] = old
            T *= 0.9997
            if v == 0: break
        if v < best[0]: best = (v, kap.copy())
        print('restart', restart, 'violation', v, flush=True)
        if v == 0: break
    np.save('kappa_best.npy', best[1]); print('best violation', best[0])
