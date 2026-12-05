"""The ladder by sector: ranks r_k(xi) of the contraction wedge^k V -> H^*(A0) into gamma, restricted to the sector xi of
wedge^k V under G = mu_4^3.  Each of the twelve generators (wedge dz_k-bar, contraction d/dz_l) has the character u^3
on its surface (coordinates j and j+3 lie on B_j).  U_xi = sum_k (-1)^k r_k(xi) bounds the Euler characteristic of a
G-symmetric simple stamp in the sector xi."""
import itertools, sys, json, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
from ladder import gamma_exp, act, rank
lams = [0, 1, 2, 4, 10, 12, 13, 15]; shifts = [0, 1, 1, 2, 2, 3, 3, 4]
g = gamma_exp(32, [(-1) ** s for s in shifts], lams, [1] * 6)
def surf(gen): return (gen if gen < 6 else gen - 6) % 3
def sector(w):
    cnt = [0, 0, 0]
    for x in w: cnt[surf(x)] += 1
    return tuple((3 * c) % 4 for c in cnt)
r = {}
for k in range(7):
    by = {}
    for w in itertools.combinations(range(12), k):
        by.setdefault(sector(w), []).append(w)
    for xi, ws in by.items():
        rows = [act(list(w), g) for w in ws]
        r[(k, xi)] = rank([x for x in rows if x])
    print('k =', k, 'total rank', sum(v for (kk, _), v in r.items() if kk == k), flush=True)
U = {}
for (k, xi), v in r.items(): U[xi] = U.get(xi, 0) + (-1) ** k * v
json.dump({'r': {f'{k}|{xi}': v for (k, xi), v in r.items()}, 'U': {str(k): v for k, v in U.items()}}, open('ladder_sectors.json', 'w'))
print('sum of U:', sum(U.values()))
for xi in sorted(U): print(xi, 'U =', U[xi], '  r_k:', [r.get((k, xi), 0) for k in range(7)])
