"""Pontryagin towers of three levels at A = E_0^6 (Proposition w:prop-towerext,
Theorem w:thm-threelevels).  Run: python3 towers3.py  (about four minutes).

Pieces on the dual side after the Fourier-Mukai transform:
  ('T', z, t): O_{Y_z} (x) U_t, z in {0..3}^3 with even sum (zeta = i^z), level t != 0,
               slope -1/t, rank |t|^6;
  ('M', s):    U_s = Phi(L^s), s != 0, slope -1/s, rank |s|^6.
A piece sits in degree sh; Ext^k(F_a, F_b) has total degree k + sh_b - sh_a.
Checks:
  1. the generic Ext dimensions against Riemann-Roch on A, for all pairs with |s|,|t| <= 4;
  2. the page of the tower with levels 1, 2, -2 and its Euler characteristic 41048;
  3. the shift patterns (with the parity of the polarised shape) for which the tower pieces
     alone put every threefold piece on a cycle of total degree one: offsets -5,-3,-1,1,3;
  4. the survival inequality chi <= 2 q_0 + 114 over 1,120,000 configurations: 343,778 fail.
"""
import itertools
from fractions import Fraction as Fr
from collections import defaultdict, Counter
from math import comb

Z = [z for z in itertools.product(range(4), repeat=3) if sum(z) % 2 == 0]
cz = {z: (0 if sum(z) % 4 == 0 else 1) for z in Z}
I4 = [1, 1j, -1, -1j]
def dz(a, b): return sum(1 for j in range(3) if a[j] == b[j])
def npts(a, b):
    n = 1
    for j in range(3):
        if a[j] != b[j]: n *= round(abs(I4[a[j]] - I4[b[j]]) ** 2)
    return n
def slope(P): return Fr(-1, P[2]) if P[0] == 'T' else Fr(-1, P[1])
def rank(P): return abs(P[2]) ** 6 if P[0] == 'T' else abs(P[1]) ** 6

def generic(a, b):
    """{k: dim} of Ext^k(F_a, g^* F_b) for g general in A^ x A."""
    lam = slope(b) - slope(a)
    if a[0] == 'M' and b[0] == 'M':
        return {} if lam == 0 else {0 if lam > 0 else 6: abs(b[1] - a[1]) ** 6}
    if a[0] == 'M' or b[0] == 'M':
        if lam == 0: return {}
        v = 8 * rank(a) * rank(b) * abs(lam) ** 3; assert v.denominator == 1
        if a[0] == 'M': return {0 if lam > 0 else 3: int(v)}
        return {3 if lam > 0 else 6: int(v)}
    if dz(a[1], b[1]) > 0: return {}
    return {3: npts(a[1], b[1]) * rank(a) * rank(b)}

def window(a, b):
    """possible Ext degrees for some twists (the windows of the paper)."""
    if a == b: return set()
    lam = slope(b) - slope(a)
    if a[0] == 'M' and b[0] == 'M': return {0} if lam > 0 else {6}
    if a[0] == 'M': return {0} if lam > 0 else ({3} if lam < 0 else {0, 1, 2, 3})
    if b[0] == 'M': return {3} if lam > 0 else ({6} if lam < 0 else {3, 4, 5, 6})
    d = dz(a[1], b[1])
    if lam > 0: return set(range(3 - d, 4))
    if lam < 0: return set(range(3, 4 + d))
    return set(range(3 - d, 4 + d))

def chi_A(a, b):
    """Euler pairing on A from ch(O_Z * L^t) = prod_j (2t + t^2 [C_j]) and ch(L^s) = e^{s theta}."""
    if a[0] == 'M' and b[0] == 'M': return (b[1] - a[1]) ** 6
    if a[0] == 'M': s, t = a[1], b[2]; return 8 * s**3 * t**3 * (s - t)**3
    if b[0] == 'M': t, s = a[2], b[1]; return 8 * s**3 * t**3 * (s - t)**3
    t, u = a[2], b[2]; p = 1
    for j in range(3): p *= -t * t * u * u * round(abs(I4[a[1][j]] - I4[b[1][j]]) ** 2)
    return p

# 1. Riemann-Roch
S4 = [-4, -3, -2, -1, 1, 2, 3, 4]
allp = [('M', s) for s in S4] + [('T', z, t) for z in Z for t in S4]
n = 0
for a in allp:
    for b in allp:
        if a == b: continue
        g = generic(a, b); c = sum((-1) ** k * v for k, v in g.items())
        sign = -1 if (a[0] == 'T') != (b[0] == 'T') else 1   # odd shift of the transform
        assert c == sign * chi_A(a, b), (a, b); n += 1
print("1. Riemann-Roch agrees on", n, "pairs")

# 2. the tower with levels 1, 2, -2
def build(levels, base, off, thetas):
    P = []; S = []
    for i, t in enumerate(levels):
        for z in Z: P.append(('T', z, t)); S.append(base[i] + (off[i] if cz[z] else 0))
    for (s, sh) in thetas: P.append(('M', s)); S.append(sh)
    return P, S
def addpg(pg, a, b, sa, sb):
    for k, v in generic(a, b).items(): pg[k + sb - sa] += v
def page(P, S):
    pg = defaultdict(int)
    for a in range(len(P)):
        for b in range(len(P)):
            if a != b: addpg(pg, P[a], P[b], S[a], S[b])
    return dict(sorted(pg.items()))
def chern_chi(levels, base, thetas):
    N = 32 * sum((-1) ** (base[i] + 1) * t ** 6 for i, t in enumerate(levels))
    sg = [(-1) ** sh for (s, sh) in thetas]; ss = [s for (s, sh) in thetas]
    th = sum(sg[i] * sg[l] * (ss[l] - ss[i]) ** 6 for i in range(len(ss)) for l in range(len(ss)))
    return N, 2 * N * N + th
def q0(pg): return sum((-1) ** (-m) * v for m, v in pg.items() if m <= 0)
P, S = build([1, 2, -2], [0, 1, 2], [-1] * 3, [(-2, 0), (-1, 1), (3, 1), (4, 0)])
pg = page(P, S); N, chi = chern_chi([1, 2, -2], [0, 1, 2], [(-2, 0), (-1, 1), (3, 1), (4, 0)])
assert N == -32 and chi == 41048 == sum((-1) ** m * v for m, v in pg.items())
assert [pg[m] for m in range(-1, 4)] == [15626, 3670592, 28502282, 49455616, 49175552]
assert q0(pg) == 3654966 and chi <= 2 * q0(pg) + 114
print("2. page", pg, "chi", chi, "q0", q0(pg))

# 3. shift patterns passing the graph test (tower pieces only, slopes in increasing order)
mus = [Fr(0), Fr(1), Fr(2)]           # only the order of the slopes enters the windows
nodes = [('T', z, None) for z in Z]
def win3(a, b):
    (la, za), (lb, zb) = a, b
    if a == b: return set()
    d = dz(za, zb)
    if lb > la: return set(range(3 - d, 4))
    if lb < la: return set(range(3, 4 + d))
    return set(range(3 - d, 4 + d))
NN = [(l, z) for l in range(3) for z in Z]
W = {(i, j): win3(NN[i], NN[j]) for i in range(96) for j in range(96) if i != j}
reps = [l * 32 + Z.index(z) for l in range(3) for z in ((0, 0, 0), next(z for z in Z if cz[z] == 1))]
def passes(sh):
    adj = [[] for _ in range(96)]
    for (i, j), w in W.items():
        if (1 + sh[i] - sh[j]) in w: adj[i].append(j)
    def oncyc(v):
        seen = set(); st = list(adj[v])
        while st:
            x = st.pop()
            if x == v: return True
            if x in seen: continue
            seen.add(x); st.extend(adj[x])
        return False
    return all(oncyc(v) for v in reps)
found = []
for vals in itertools.product(range(-6, 7), repeat=5):
    s = {(0, 0): 0, (0, 1): vals[0], (1, 0): vals[1], (1, 1): vals[2], (2, 0): vals[3], (2, 1): vals[4]}
    if not all((s[(l, 0)] - s[(l, 1)]) % 2 == 1 for l in range(3)): continue
    sh = [s[(l, cz[z])] for l in range(3) for z in Z]
    if passes(sh): found.append(s)
offs = sorted(s[(0, 1)] for s in found)
assert offs == [-5, -3, -1, 1, 3] and all(s[(l, 0)] == l and s[(l, 1)] - l == s[(0, 1)] for s in found for l in range(3))
print("3. graph test passes exactly for offsets", offs)

# 4. survival sweep
Ts = [-3, -2, -1, 1, 2, 3]
lev_sets = [sorted(c, key=lambda t: Fr(-1, t)) for c in itertools.combinations(Ts, 3)]
svals = [-3, -2, -1, 1, 2, 3, 4]; shs = [-1, 0, 1, 2]
count = fails = 0; bad = Counter(); good = Counter()
for off in [-5, -3, -1, 1, 3]:
    for levels in lev_sets:
        base = [0, 1, 2]; P, S = build(levels, base, [off] * 3, [])
        tt = defaultdict(int)
        for a in range(len(P)):
            for b in range(len(P)):
                if a != b: addpg(tt, P[a], P[b], S[a], S[b])
        tm = {}
        for s in svals:
            for sh in shs:
                d = defaultdict(int); M = ('M', s)
                for a in range(len(P)): addpg(d, P[a], M, S[a], sh); addpg(d, M, P[a], sh, S[a])
                tm[(s, sh)] = d
        for k in (3, 4):
            for ss in itertools.combinations(svals, k):
                for shv in itertools.product(shs, repeat=k):
                    th = list(zip(ss, shv)); pg = defaultdict(int, tt)
                    for x in th:
                        for m, v in tm[x].items(): pg[m] += v
                    for x in th:
                        for y in th:
                            if x != y: addpg(pg, ('M', x[0]), ('M', y[0]), x[1], y[1])
                    N, chi = chern_chi(levels, base, th)
                    assert N != 0 and sum((-1) ** m * v for m, v in pg.items()) == chi
                    count += 1
                    key = ('adj' if off in (-1, 1) else 'far', abs(N))
                    if 2 * q0(pg) + 114 < chi: fails += 1; bad[key] += 1
                    else: good[key] += 1
assert count == 1120000 and fails == 343778
assert all(good[('adj', n)] == 0 for n in (19232, 21248, 21312, 23264))
assert good[('adj', 32)] == 89595 and bad[('adj', 32)] == 5
assert sum(v for (o, n), v in bad.items() if o == 'far') == 34363 and all(n <= 2048 for (o, n) in bad if o == 'far')
print("4. survival: %d configurations, %d fail" % (count, fails))
print("tower checks passed")
