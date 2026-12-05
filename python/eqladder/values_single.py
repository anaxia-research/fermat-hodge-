"""Achievable chi_g for a single-surface involution g, exactly, chunked over the threefold class sums."""
import numpy as np, itertools, json
from valuesets import split
g = (2, 0, 0); lo, hi = 12 - 94, 12 + 94
G, sizes, isline = split(g)
F = np.where(~isline)[0]; Lc = np.where(isline)[0]
GF = G[np.ix_(F, F)]; GB = G[np.ix_(F, Lc)]; GL = G[np.ix_(Lc, Lc)]
# integer coordinates for the coupling: pick two line classes whose columns of GB are independent
cols = None
for a, b in itertools.combinations(range(len(Lc)), 2):
    if np.linalg.matrix_rank(GB[:, [a, b]].astype(float)) == 2: cols = (a, b); break
P = GB[:, list(cols)]                                   # yF -> (u, v) = yF @ P determines yF @ GB
coef = np.linalg.lstsq(P.astype(float), GB.astype(float), rcond=None)[0]   # GB = P @ coef
assert np.allclose(P @ coef, GB)
YL = np.array(list(itertools.product(*[np.arange(-s, s + 1, 2) for s in sizes[Lc]])))
LL = np.einsum('ni,ij,nj->n', YL, GL, YL)
Ar = list(itertools.product(*[np.arange(-s, s + 1, 2) for s in sizes[F[:8]]]))
Br = np.array(list(itertools.product(*[np.arange(-s, s + 1, 2) for s in sizes[F[8:]]])))
A = np.array(Ar); nA, nB = len(A), len(Br)
GAA = GF[:8, :8]; GAB = GF[:8, 8:]; GBB = GF[8:, 8:]
thB = np.einsum('ni,ij,nj->n', Br, GBB, Br); cB = Br @ P[8:]
table = {}
for i in range(nA):
    a = A[i]
    th = a @ GAA @ a + 2 * (Br @ (GAB.T @ a)) + thB
    cu = cB + a @ P[:8]
    key = cu[:, 0] * 100000 + cu[:, 1]
    for kk in np.unique(key):
        s = table.setdefault(int(kk), set()); s.update(np.unique(th[key == kk]).tolist())
    if i % 1000 == 0: print(i, len(table), flush=True)
vals = set()
for kk, ths in table.items():
    u, v = divmod(kk, 100000)
    if v > 50000: u, v = u + 1, v - 100000
    ths = np.array(sorted(ths))
    cvec = np.array([u, v]) @ coef                                     # yF @ GB
    base = LL + 2 * (YL @ cvec)
    for bval in np.unique(np.round(base).astype(np.int64)):
        sel = ths[(ths >= lo - bval) & (ths <= hi - bval)]
        vals.update((sel + bval).tolist())
vals = sorted(int(v) for v in vals)
print('single (2,0,0): achievable chi_g in the window:', vals)
d = json.load(open('valuesets.json')) if False else {}
json.dump({'single': vals}, open('values_single.json', 'w'))
