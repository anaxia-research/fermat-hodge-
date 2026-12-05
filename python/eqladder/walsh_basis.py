"""The forms chi_g, g in G[2], in Walsh coordinates of the families: for a family F of eight threefolds indexed by the
sign vector sigma in (Z/2)^3, W_F(nu) = sum_{i in F} (-1)^{nu.sigma_i} w_i with w_i = kappa_i(g) = +-1.  We compute
chi_g = sum M[(F,nu),(F',nu')] W W' + 2 sum B[(F,nu),lam] W w_lam + lines, and report the sparsity."""
import numpy as np, itertools
from target_sectors import pieces
X = np.load('chi_g_pairs.npy'); n = 40
fams = ['T0', 'A@0', 'A@1', 'A@2']
fam_of, sig_of = [], []
for i in range(32):
    tag = pieces[i][2]; z = tag[1]
    f = 'T0' if tag[0] == 'T0' else 'A@' + str([c for c in range(3) if z[c] % 2 == 0][0])
    fam_of.append(fams.index(f)); sig_of.append(tuple(e // 2 for e in z))
nus = list(itertools.product((0, 1), repeat=3))
# H: 32 x 32 map from Walsh coordinates (F, nu) to piece values: w_i = (1/8) sum_nu (-1)^{nu.sigma_i} W_F(nu)
H = np.zeros((32, 32))
for i in range(32):
    for a, nu in enumerate(nus):
        H[i, fam_of[i] * 8 + a] = (-1) ** sum(x * y for x, y in zip(nu, sig_of[i])) / 8
def walsh_form(g):
    Xg = np.round(X[g].real)
    M = H.T @ Xg[:32, :32] @ H; B = H.T @ Xg[:32, 32:]; C = Xg[32:, 32:]
    return M, B, C
if __name__ == '__main__':
    assert sorted(set(fam_of)) == [0, 1, 2, 3] and all(fam_of.count(f) == 8 for f in range(4))
    for g in itertools.product((0, 2), repeat=3):
        if g == (0, 0, 0): continue
        M, B, C = walsh_form(g)
        nz = [(fams[p // 8], nus[p % 8], fams[q // 8], nus[q % 8], M[p, q]) for p in range(32) for q in range(p, 32) if abs(M[p, q]) > 1e-9]
        nzB = sorted(set((fams[p // 8], nus[p % 8]) for p in range(32) if np.abs(B[p]).max() > 1e-9))
        same_nu = all(a[1] == a[3] for a in nz)
        print(g, 'nonzero entries', len(nz), ' all on equal nu:', same_nu, ' nu used:', sorted(set(a[1] for a in nz)), ' line-coupled:', nzB)
        offdiag = [(a[0], a[2], a[1]) for a in nz if a[0] != a[2]]
        print('   cross-family (F, F\', nu):', sorted(set(offdiag)))
