"""Sector Euler characteristics chi_xi(E, E) of a G-symmetric convolution of the forty pieces of the chi = -114 target,
for linearisation twists kappa_i in (Z/4)^3 of the pieces (Koszul linearisation times the character kappa_i):
chi_g(E,E) = sum_{ij} s_i s_j conj(kappa_i(g)) kappa_j(g) prod_c chi_{g_c}(P_i^c, P_j^c),  chi_xi = mean_g conj(xi(g)) chi_g."""
import numpy as np, itertools, json
from lefschetz import chi_u, U4
idx = lambda z: [1, 1j, -1, -1j].index(z)
words = list(itertools.product(range(4), repeat=3))
G32 = [z for z in words if sum(z) % 2 == 0]; T0 = [z for z in G32 if all(a % 2 == 0 for a in z)]
cv = lambda z: 0 if sum(z) % 4 == 0 else 1
pieces = []
for z in T0: pieces.append(([('G', z[c], -1) for c in range(3)], 2 + cv(z), ('T0', z)))
for z in G32:
    if z not in T0: pieces.append(([('G', z[c], 18) for c in range(3)], 4 + cv(z), ('G', z)))
for l, s in zip((0, 1, 2, 4, 10, 12, 13, 15), (0, 1, 1, 2, 2, 3, 3, 4)): pieces.append(([('L', l)] * 3, s, ('L', l)))
n = len(pieces)
# per-surface tables chi_u for all pairs and all u
X = np.zeros((4, 4, 4, n, n), complex)       # [u1, u2, u3, i, j] product over surfaces
per = np.zeros((4, n, n, 3), complex)
for ui, u in enumerate(U4):
    for i, (Pi, si, _) in enumerate(pieces):
        for j, (Pj, sj, _) in enumerate(pieces):
            for c in range(3): per[ui, i, j, c] = chi_u(Pi[c], Pj[c], u)
s = np.array([(-1) ** p[1] for p in pieces])
for a, b, c in words:
    X[a, b, c] = per[a, :, :, 0] * per[b, :, :, 1] * per[c, :, :, 2]
X *= np.outer(s, s)[None, None, None]
np.save('chi_g_pairs.npy', X)
def sectors(kappa):
    """kappa: (n, 3) array of exponents; returns chi_xi for all 64 xi."""
    out = {}
    chig = {}
    for g in words:
        ch = np.array([np.prod([U4[g[c]] ** kappa[i, c] for c in range(3)]) for i in range(n)])
        chig[g] = np.conj(ch) @ X[g] @ ch
    for xi in words:
        out[xi] = sum(np.conj(np.prod([U4[g[c]] ** xi[c] for c in range(3)])) * chig[g] for g in words) / 64
    return out
if __name__ == '__main__':
    assert abs(X[0, 0, 0].sum() + 114) < 1e-6
    L = json.load(open('ladder_sectors.json')); Ub = {tuple(int(x) for x in k.strip('()').split(',')): v for k, v in L['U'].items()}
    chi = sectors(np.zeros((n, 3), int))
    print('sum chi_xi =', round(sum(chi.values()).real, 6), '; Serre symmetry max|chi_xi - chi_{w-xi}| =',
          max(abs(chi[xi] - chi[tuple((2 - a) % 4 for a in xi)]) for xi in words))
    viol = []
    for xi in words:
        v = chi[xi]; assert abs(v.imag) < 1e-6
        u = Ub.get(xi, 0)
        if v.real > u + 1e-6: viol.append((xi, round(v.real), u))
    print('natural linearisation: sectors with chi_xi > U_xi:', len(viol))
    for x in viol[:20]: print('  ', x)
    print('chi_xi values (natural):', sorted(set(int(round(v.real)) for v in chi.values())))
