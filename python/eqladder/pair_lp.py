"""Pairwise certificate.  For weights lambda_eta >= 0 on the H-sectors (sum 1),
sum_eta lambda_eta (chi_eta - U_eta) >= sum_eta lambda_eta (D_eta - U_eta) + sum_{i<j} min_d a_ij(lambda, d),
D the diagonal (twist-independent) part and a_ij(lambda, d) = sum_eta lambda_eta [c_ij(eta + d) + c_ji(eta - d)].
If the maximum over lambda of the right side is positive, no choice of twists meets the bounds on H."""
import numpy as np, itertools, json, sys
from scipy.optimize import linprog
c = np.load('c_sectors.npy'); n = c.shape[0]
L = json.load(open('ladder_sectors.json'))
U = np.zeros((4, 4, 4), np.int64)
for k, v in L['U'].items(): U[tuple(int(x) for x in k.strip('()').split(','))] = v
XI = list(itertools.product(range(4), repeat=3))
def lp(name, q, mods):
    labels = sorted(set(q(x) for x in XI)); lab = {l: a for a, l in enumerate(labels)}; m = len(labels)
    cH = np.zeros((n, n, m, m))                 # [i,j,eta,d] contribution to H-sector eta when q(k_i-k_j)=d
    UH = np.zeros(m)
    for xi in XI: UH[lab[q(xi)]] += U[xi]
    for d in labels:
        d3 = next(x for x in XI if q(x) == d)
        for xi in XI:
            sh = tuple((xi[t] + d3[t]) % 4 for t in range(3))
            cH[:, :, lab[q(xi)], lab[d]] += c[:, :, sh[0], sh[1], sh[2]]
    neg = {lab[d]: lab[tuple((-x) % mo for x, mo in zip(d, mods))] for d in labels}
    D = sum(cH[i, i, :, lab[tuple(0 for _ in mods)]] for i in range(n))
    pairs = [(i, j) for i in range(n) for j in range(i + 1, n)]
    # variables: lambda (m), t_ij (len(pairs)); maximise sum lambda(D-U) + sum t
    nv = m + len(pairs); cost = np.zeros(nv); cost[:m] = -(D - UH); cost[m:] = -1
    A, b = [], []
    for p, (i, j) in enumerate(pairs):
        for d in range(m):
            row = np.zeros(nv); row[m + p] = 1
            row[:m] = -(cH[i, j, :, d] + cH[j, i, :, neg[d]]); A.append(row); b.append(0)
    Aeq = np.zeros((1, nv)); Aeq[0, :m] = 1
    res = linprog(cost, A_ub=np.array(A), b_ub=b, A_eq=Aeq, b_eq=[1], bounds=[(0, None)] * m + [(None, None)] * len(pairs), method='highs')
    print(f'{name}: LP value {-res.fun:.4f}  (positive = excluded);  lambda = {np.round(res.x[:m], 4).tolist()}', flush=True)
    return -res.fun, res.x[:m]
if __name__ == '__main__':
    lp('2-torsion (Z/2)^3', lambda x: tuple(t % 2 for t in x), (2, 2, 2))
    lp('surfaces 1,2 mu_4^2', lambda x: (x[0], x[1]), (4, 4))
    lp('full G', lambda x: x, (4, 4, 4))
