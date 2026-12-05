"""2-torsion test with the threefolds at their Koszul linearisation (where every threefold class sum vanishes on the
2-torsion) and the eight line bundles twisted by arbitrary k_lambda in (Z/2)^3 (k for lambda=0 fixed): exhaustive."""
import numpy as np, itertools, json
X = np.load('chi_g_pairs.npy'); n = X.shape[-1]
L = json.load(open('ladder_sectors.json'))
U = np.zeros((4, 4, 4), np.int64)
for k, v in L['U'].items(): U[tuple(int(x) for x in k.strip('()').split(','))] = v
tw = list(itertools.product((0, 2), repeat=3))
U2 = {}
for xi in itertools.product(range(4), repeat=3):
    key = tuple(x % 2 for x in xi); U2[key] = U2.get(key, 0) + int(U[xi])
etas = list(itertools.product((0, 1), repeat=3))
lines = list(range(32, 40))
# threefold rows: check that with k=0 the threefold part of Psi_g vanishes: chi_g(k=0 threefolds, lines) depends only on lines
res = {}
K = np.array(list(itertools.product(range(8), repeat=7)))            # 2M configs for lines 33..39
bitsK = np.zeros((len(K), 8, 3), np.int8)
for j in range(7):
    for c in range(3): bitsK[:, j + 1, c] = (K[:, j] >> c) & 1
chis = {}
for g in tw:
    M = np.round(X[g].real)
    if g == (0, 0, 0): continue
    S = [c for c in range(3) if g[c] == 2]
    w_th = np.ones(32)
    # full chi with threefold w = 1 and line w from bits
    wl = (-1.0) ** bitsK[:, :, S].sum(axis=2)                          # (N, 8)
    A = M[:32, :32]; B = M[:32, 32:]; C = M[32:, 32:]
    chis[g] = w_th @ A @ w_th + 2 * (wl @ (B.T @ w_th)) + np.einsum('ni,ij,nj->n', wl, C, wl)
    print(g, 'threefold self', w_th @ A @ w_th, ' cross row sums zero:', np.allclose(B.T @ w_th, 0), flush=True)
ok = np.ones(len(K), bool); excess = np.zeros(len(K))
for eta in etas:
    tot = -114 + sum((-1) ** (sum(e * (gg // 2) for e, gg in zip(eta, g))) * chis[g] for g in tw if g != (0, 0, 0))
    ok &= tot <= 8 * U2[eta]; excess += np.maximum(tot - 8 * U2[eta], 0)
print('line configurations meeting the 2-torsion bounds:', ok.sum(), 'of', len(K), '; min excess*8', excess.min())
if ok.any():
    i = np.argmax(ok); print('example k_lambda (bits):', bitsK[i].tolist()); np.save('lines_only_example.npy', bitsK[i])
