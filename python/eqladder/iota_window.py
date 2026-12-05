"""The mirror (iota-symmetric) version: chi_iota(E,E) = w^T X w over the iota-signs w in {+-1}^40 of the pieces (with
the shift signs included).  A simple iota-symmetric stamp meeting the criterion needs 158 <= chi_iota <= 346
(odd sectors: chi_- = (chi - chi_iota)/2 <= -136; even: chi_+ <= 116)."""
import numpy as np, itertools, json
X = np.load('chi_g_pairs.npy')[2, 2, 2].real            # g = iota = (-1,-1,-1)
assert np.allclose(X, X.T)
n = X.shape[0]
L = json.load(open('ladder_sectors.json'))
U = {tuple(int(x) for x in k.strip('()').split(',')): v for k, v in L['U'].items()}
Up = sum(v for k, v in U.items() if sum(k) % 2 == 0); Um = sum(v for k, v in U.items() if sum(k) % 2 == 1)
print('U_+ =', Up, ' U_- =', Um, ' window for chi_iota: [', -114 - 2 * Um, ',', 2 * Up + 114, ']')
print('natural signs: chi_iota =', X.sum())
print('entries of X: threefold block values', sorted(set(np.round(X[:32, :32]).astype(int).ravel())), ' LL', sorted(set(np.round(X[32:, 32:]).astype(int).ravel())), ' LZ', sorted(set(np.round(X[:32, 32:]).astype(int).ravel())))
# exact range: the line-bundle signs (2^7 up to a global sign) times the threefold signs; for fixed line-bundle signs
# the threefold part is a quadratic form in 32 signs: search exhaustively by structure (blocks T0 and G \ T0)
rng = np.random.default_rng(0)
def val(w): return w @ X @ w
best_in = None; vals = set()
for trial in range(4000):
    w = rng.choice([-1, 1], size=n)
    # local moves toward the window
    for it in range(200):
        v = val(w)
        vals.add(int(round(v)))
        if 158 <= v <= 346: best_in = (v, w.copy()); break
        target = 252
        i = rng.integers(n); w2 = w.copy(); w2[i] *= -1
        if abs(val(w2) - target) <= abs(v - target): w = w2
    if best_in: break
print('a sign choice in the window:', None if best_in is None else round(best_in[0]))
print('values seen (min, max):', min(vals), max(vals), ' count', len(vals))
if best_in is not None: np.save('iota_signs.npy', best_in[1])
