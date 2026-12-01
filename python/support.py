"""The support bound and the non-split polarisation at A = E_0^6 (Proposition w:prop-support,
Theorem w:thm-supporttowers, Proposition w:prop-nonsplitext, Theorem w:thm-nonsplit,
Proposition w:prop-koszulglue).  Needs numpy, scipy and networkx.

Run:  python3 support.py example      the tower (1, 2, -2) at theta and at theta_h       (seconds)
      python3 support.py split32      Thm w:thm-supporttowers(ii): N = +-32 at theta     (about 15 min)
      python3 support.py nonsplit     Thm w:thm-nonsplit(i), (ii), (iv) at theta_h        (about 25 min)
      python3 support.py glue         Prop w:prop-koszulglue                              (seconds)

Pieces on the dual side after the Fourier-Mukai transform, as in towers3.py:
  ('T', z, t): O_{Y_z} (x) U_t, z in {0..3}^3 with even sum (zeta = i^z), slope -1/t, rank |t|^6;
  ('M', s):    the transform of L^s (principal theta) or of L_h^s (theta_h, h = (3,1,1,1,1,1)).
A piece sits in degree sh; Ext^k(F_a, F_b) has total degree k + sh_b - sh_a.

The support bound.  Blocks are the groups between pieces at a general twist g, each in one total
degree.  The window graph Gamma has an edge a -> b when the Ext window of (a, b) contains a degree of
total degree one.  A block (a, b) precedes (c, e) when c reaches a and b reaches e in Gamma.  rho_m is
the maximal flow from the blocks of degree m to the blocks of degree m+1 that they precede, with the
dimensions as capacities; then e_2(g) >= p_2 - rho_1 - rho_2.  Precedence depends only on the strong
components of a and b, so blocks are merged by strong components before the (exact, integer) flow.
"""
import itertools, sys, math
from fractions import Fraction as Fr
from collections import defaultdict, Counter
import numpy as np
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import connected_components
import networkx as nx

Z = [z for z in itertools.product(range(4), repeat=3) if sum(z) % 2 == 0]
cz = {z: (0 if sum(z) % 4 == 0 else 1) for z in Z}
I4 = [1, 1j, -1, -1j]
def dz(a, b): return sum(1 for j in range(3) if a[j] == b[j])
def npts(a, b):
    n = 1
    for j in range(3):
        if a[j] != b[j]: n *= round(abs(I4[a[j]] - I4[b[j]]) ** 2)
    return n

# ---------------------------------------------------------------- the model, for a polarisation h
class Model:
    def __init__(self, h):
        self.h = h; self.ph = math.prod(h)
        self.c = [Fr(1, 2) * (Fr(1, h[j]) + Fr(1, h[j + 3])) for j in range(3)]
    def lam(self, s, t): return [cj / s - Fr(1, t) for cj in self.c]
    def generic(self, a, b):
        if a[0] == 'M' and b[0] == 'M':
            if a[1] == b[1]: return {}
            return {0 if Fr(1, a[1]) > Fr(1, b[1]) else 6: self.ph * abs(b[1] - a[1]) ** 6}
        if a[0] == 'M' or b[0] == 'M':
            s, t = (a[1], b[2]) if a[0] == 'M' else (b[1], a[2])
            L = self.lam(s, t)
            if any(x == 0 for x in L): return {}
            v = 8 * self.ph * abs(s * t) ** 6 * abs(math.prod(L)); assert v.denominator == 1
            if a[0] == 'M': return {sum(1 for x in L if x < 0): int(v)}
            return {3 + sum(1 for x in L if x > 0): int(v)}
        if a[2] == b[2] and a[1] == b[1]: return {}
        if dz(a[1], b[1]) > 0: return {}
        return {3: npts(a[1], b[1]) * abs(a[2]) ** 6 * abs(b[2]) ** 6}
    def window(self, a, b):
        if a == b: return set()
        if a[0] == 'M' and b[0] == 'M': return {0} if Fr(1, a[1]) > Fr(1, b[1]) else {6}
        if a[0] == 'M' or b[0] == 'M':
            s, t = (a[1], b[2]) if a[0] == 'M' else (b[1], a[2])
            L = self.lam(s, t); ng = sum(1 for x in L if x < 0); ps = sum(1 for x in L if x > 0)
            return set(range(ng, 4 - ps)) if a[0] == 'M' else set(range(3 + ps, 7 - ng))
        d = dz(a[1], b[1]); ma, mb = Fr(-1, a[2]), Fr(-1, b[2])
        if mb > ma: return set(range(3 - d, 4))
        if mb < ma: return set(range(3, 4 + d))
        return set(range(3 - d, 4 + d))
    def chi_A(self, a, b):
        """Euler pairing on A from Chern characters, independent of the dual side."""
        if a[0] == 'M' and b[0] == 'M': return self.ph * (b[1] - a[1]) ** 6
        if a[0] == 'T' and b[0] == 'T':
            t, u = a[2], b[2]; p = 1
            for j in range(3): p *= -t * t * u * u * round(abs(I4[a[1][j]] - I4[b[1][j]]) ** 2)
            return p if dz(a[1], b[1]) == 0 else 0
        s, t = (a[1], b[2]) if a[0] == 'M' else (b[1], a[2]); p = 1
        for j in range(3):
            hj, hk = self.h[j], self.h[j + 3]; p *= s * t * (2 * s * hj * hk - t * (hj + hk))
        return p

SPLIT = Model((1, 1, 1, 1, 1, 1)); NONSPLIT = Model((3, 1, 1, 1, 1, 1))

def check_rr(M, R=6):
    rng = [x for x in range(-R, R + 1) if x]; n = 0
    for s in rng:
        for t in rng:
            for z in (Z[0], Z[5]):
                for (a, b) in ((('M', s), ('T', z, t)), (('T', z, t), ('M', s))):
                    e = sum((-1) ** k * v for k, v in M.generic(a, b).items())
                    assert -e == M.chi_A(a, b), (a, b); n += 1
    return n

def build(levels, off, thetas):
    P = []; S = []
    for i, t in enumerate(levels):
        for z in Z: P.append(('T', z, t)); S.append(i + (off if cz[z] else 0))
    for (s, sh) in thetas: P.append(('M', s)); S.append(sh)
    return P, S

# ---------------------------------------------------------------- the support bound
def blocks(M, P, S, gen=None, win=None):
    gen = gen or M.generic; win = win or M.window
    n = len(P); D = {m: np.zeros((n, n), np.int64) for m in (1, 2, 3)}; W = np.zeros((n, n), bool)
    pg = defaultdict(int)
    for a in range(n):
        for b in range(n):
            if a == b: continue
            for k, v in gen(P[a], P[b]).items():
                td = k + S[b] - S[a]; pg[td] += v
                if td in D: D[td][a, b] += v
            W[a, b] = any(k + S[b] - S[a] == 1 for k in win(P[a], P[b]))
    return D, W, dict(sorted(pg.items()))

def condense(W):
    k, lab = connected_components(csr_matrix(W), directed=True, connection='strong')
    A = np.zeros((k, k), bool); ii, jj = np.nonzero(W); A[lab[ii], lab[jj]] = True
    np.fill_diagonal(A, True); R = A.copy()
    while True:
        R2 = (R.astype(np.int64) @ R.astype(np.int64)) > 0
        if (R2 == R).all(): return k, lab, R
        R = R2

def maxflow(C1, C2, R):
    xs = np.argwhere(C1 > 0); ys = np.argwhere(C2 > 0)
    G = nx.DiGraph(); G.add_node('s'); G.add_node('t')
    for i, (a, b) in enumerate(xs): G.add_edge('s', ('x', i), capacity=int(C1[a, b]))
    for j, (c, e) in enumerate(ys): G.add_edge(('y', j), 't', capacity=int(C2[c, e]))
    for i, (a, b) in enumerate(xs):
        for j, (c, e) in enumerate(ys):
            if R[c, a] and R[b, e]: G.add_edge(('x', i), ('y', j))
    return nx.maximum_flow_value(G, 's', 't')

def support_bound(D, W):
    k, lab, R = condense(W)
    C = {}
    for m in (1, 2, 3):
        C[m] = np.zeros((k, k), np.int64); ii, jj = np.nonzero(D[m])
        np.add.at(C[m], (lab[ii], lab[jj]), D[m][ii, jj])
    return int(D[2].sum()) - maxflow(C[1], C[2], R) - maxflow(C[2], C[3], R)

def q0(pg): return sum((-1) ** (-m) * v for m, v in pg.items() if m <= 0)
def chi_of(M, levels, thetas):
    N = 32 * sum((-1) ** (i + 1) * t ** 6 for i, t in enumerate(levels))
    return N, 2 * N * N + M.ph * sum((-1) ** (x[1] + y[1]) * (y[0] - x[0]) ** 6 for x in thetas for y in thetas)

def example():
    for name, M, exp in (('theta', SPLIT, 13633023), ('theta_h', NONSPLIT, 36826621)):
        print(name, 'Riemann-Roch agrees on', check_rr(M), 'pairs')
        levels, th = [1, 2, -2], [(-2, 0), (-1, 1), (3, 1), (4, 0)]
        P, S = build(levels, -1, th); D, W, pg = blocks(M, P, S)
        N, chi = chi_of(M, levels, th); assert sum((-1) ** m * v for m, v in pg.items()) == chi
        fb = support_bound(D, W); print(name, 'chi', chi, 'page', pg, 'q0', q0(pg), 'support bound', fb)
        assert fb == exp
    # Theorem w:thm-supporttowers(i): the single block bound at theta
    P, S = build([1, 2, -2], -1, [(-2, 0), (-1, 1), (3, 1), (4, 0)]); D, W, _ = blocks(SPLIT, P, S)
    g4 = 99; assert P[g4] == ('M', 4) and not W[:, g4].any()
    print('no edge enters G_4; row of G_4: degree 2 to F_{zeta,-2}, c=0:',
          int(sum(D[2][g4, b] for b in range(len(P)) if P[b][0] == 'T' and P[b][2] == -2 and cz[P[b][1]] == 0)),
          ' degree 3:', int(D[3][g4].sum()))

# ---------------------------------------------------------------- sweeps
TS = [-3, -2, -1, 1, 2, 3]; SV = [-3, -2, -1, 1, 2, 3, 4]; SH = [-1, 0, 1, 2]
def level_sets(n): return [sorted(c, key=lambda t: Fr(-1, t)) for c in itertools.combinations(TS, n)]
def configs():
    for k in (3, 4):
        for ss in itertools.combinations(SV, k):
            for shv in itertools.product(SH, repeat=k): yield list(zip(ss, shv))

def assemble(M, levels, off, cache):
    """tower part once per (levels, off); rows of the line bundles once per (s, sh)."""
    P, S = build(levels, off, []); n = len(P)
    D0, W0, pg0 = blocks(M, P, S)
    def mrow(x):
        if x not in cache:
            s, sh = x; Mx = ('M', s); r = {}
            for m in (1, 2, 3): r[m] = (np.zeros(n, np.int64), np.zeros(n, np.int64))
            wr = np.zeros(n, bool); wc = np.zeros(n, bool); pg = defaultdict(int)
            for a in range(n):
                for k, v in M.generic(Mx, P[a]).items():
                    td = k + S[a] - sh; pg[td] += v
                    if td in r: r[td][0][a] += v
                for k, v in M.generic(P[a], Mx).items():
                    td = k + sh - S[a]; pg[td] += v
                    if td in r: r[td][1][a] += v
                wr[a] = any(k + S[a] - sh == 1 for k in M.window(Mx, P[a]))
                wc[a] = any(k + sh - S[a] == 1 for k in M.window(P[a], Mx))
            cache[x] = (r, wr, wc, pg)
        return cache[x]
    def full(th):
        k = len(th); N = n + k
        D = {m: np.zeros((N, N), np.int64) for m in (1, 2, 3)}; W = np.zeros((N, N), bool)
        pg = defaultdict(int, pg0)
        for m in D: D[m][:n, :n] = D0[m]
        W[:n, :n] = W0
        for i, x in enumerate(th):
            r, wr, wc, pgx = mrow(x)
            for m in D: D[m][n + i, :n] = r[m][0]; D[m][:n, n + i] = r[m][1]
            W[n + i, :n] = wr; W[:n, n + i] = wc
            for mm, v in pgx.items(): pg[mm] += v
            for j, y in enumerate(th):
                if i == j: continue
                for kk, v in M.generic(('M', x[0]), ('M', y[0])).items():
                    td = kk + y[1] - x[1]; pg[td] += v
                    if td in D: D[td][n + i, n + j] += v
                W[n + i, n + j] = any(kk + y[1] - x[1] == 1 for kk in M.window(('M', x[0]), ('M', y[0])))
        return D, W, pg
    return full

def exact_neg(pg):
    """Exactness in negative degrees: the ranks r_t = sum_j (-1)^j p_{t-j} must satisfy 0 <= r_t <= p_{t+1}, t < 0."""
    r = 0
    for t in range(min(k for k in pg if pg[k]), 0):
        r = pg.get(t, 0) - r
        if r < 0 or r > pg.get(t + 1, 0): return False
    return True

def sweep(M, nlev, offs, flow_if):
    res = []
    for levels in level_sets(nlev):
        for off in offs:
            N = 32 * sum((-1) ** (i + 1) * t ** 6 for i, t in enumerate(levels))
            if N == 0: continue
            full = assemble(M, levels, off, {})
            for th in configs():
                D, W, pg = full(th); chi = chi_of(M, levels, th)[1]
                assert sum((-1) ** m * v for m, v in pg.items()) == chi
                surv = chi <= 2 * q0(pg) + 114
                fb = support_bound(D, W) if (surv and flow_if(N)) else None
                res.append((tuple(levels), off, N, surv, fb, exact_neg(pg)))
    return res

def split32():
    res = sweep(SPLIT, 3, [-5, -3, -1, 1, 3], lambda N: abs(N) == 32)
    r = [x for x in res if abs(x[2]) == 32]
    sf = sum(1 for x in r if not x[3]); ff = sum(1 for x in r if x[4] is not None and x[4] > 57)
    print('N=+-32 at theta:', len(r), 'survival fails', sf, 'support bound > 57', ff, 'remain', len(r) - sf - ff)
    rem = [x for x in r if x[3] and x[4] <= 57]
    print('of these, exact in negative degrees is possible for', sum(1 for x in rem if x[5]))

# graph test (closed walks of excess zero with parities), as in towers.py, with concrete values
BND = 60; MASK = (1 << (2 * BND + 1)) - 1
def shbits(m, c): return ((m << c) if c >= 0 else (m >> (-c))) & MASK
def graph_passes(M, levels, sig, offs):
    nodes, par = [], []
    for li, t in enumerate(levels):
        for z in Z: nodes.append(('T', z, t)); par.append((cz[z] + offs[li]) % 2)
    for si, s in enumerate(sig): nodes.append(('M', s)); par.append(offs[len(levels) + si] % 2)
    adj = [[] for _ in nodes]
    for a in range(len(nodes)):
        for b in range(len(nodes)):
            if a == b: continue
            w = M.window(nodes[a], nodes[b])
            vals = [q - 1 for q in sorted(w) if (q - (1 + par[a] - par[b])) % 2 == 0]
            if vals: adj[a].append((b, vals))
    def zero_walk(v):
        reach = [0] * len(adj)
        for (y, vals) in adj[v]:
            for c in vals: reach[y] |= shbits(1 << BND, c)
        changed = True
        while changed:
            changed = False
            for x in range(len(adj)):
                if not reach[x]: continue
                for (y, vals) in adj[x]:
                    new = reach[y]
                    for c in vals: new |= shbits(reach[x], c)
                    if new != reach[y]: reach[y] = new; changed = True
        return (reach[v] >> BND) & 1 == 1
    z1 = next(z for z in Z if cz[z] == 1)
    reps = [li * 32 + Z.index(z) for li in range(len(levels)) for z in ((0, 0, 0), z1)]
    return all(zero_walk(v) for v in reps)

def nonsplit():
    print('Riemann-Roch at theta_h agrees on', check_rr(NONSPLIT), 'pairs')
    for nl in (1, 2):
        tot = ok = 0
        for levels in level_sets(nl):
            for m in (3, 4):
                for sig in itertools.combinations(SV, m):
                    for offs in itertools.product([0, 1], repeat=nl - 1 + m):
                        tot += 1; ok += graph_passes(NONSPLIT, levels, list(sig), (0,) + offs)
        print('graph test,', nl, 'level(s):', tot, 'choices,', ok, 'pass')
    offs = [-5, -3, -1, 1, 3, 5]
    for nl in (1, 2, 3):
        res = sweep(NONSPLIT, nl, offs, lambda N, nl=nl: nl == 3 and abs(N) == 32)
        print(nl, 'level(s):', len(res), 'configurations, survival fails', sum(1 for x in res if not x[3]))
        if nl == 3:
            s32 = [x for x in res if abs(x[2]) == 32 and x[3]]
            ff = sum(1 for x in s32 if x[4] > 57)
            print('three levels, N=+-32, passing survival:', len(s32), 'support bound > 57:', ff, 'remain:', len(s32) - ff)
            print('of these, exact in negative degrees is possible for', sum(1 for x in s32 if x[4] <= 57 and x[5]))

# ---------------------------------------------------------------- Proposition w:prop-koszulglue
def glue():
    VOL = 16; PH = 3        # theta_h has degrees 2, 2, 4 on the curves of Z_zeta; h1...h6 = 3
    def gen(A, B, k):
        if A[0] == 'L' and B[0] == 'L':
            a, b = A[1], B[1]
            return {} if a == b else {0 if b > a else 6: PH * abs(b - a) ** 6}
        if A[0] == 'L':
            a = A[1]; return {} if k == a else ({0: VOL * (k - a) ** 3} if k > a else {3: VOL * (a - k) ** 3})
        if B[0] == 'L':
            a = B[1]; return {} if k == a else ({3: VOL * (a - k) ** 3} if a > k else {6: VOL * (k - a) ** 3})
        return {} if dz(A[1], B[1]) > 0 else {3: npts(A[1], B[1])}
    def win(A, B, k):
        if A[0] == 'L' and B[0] == 'L':
            a, b = A[1], B[1]
            return set(range(7)) if a == b else ({0} if b > a else {6})
        if A[0] == 'L': return set(range(4)) if k == A[1] else ({0} if k > A[1] else {3})
        if B[0] == 'L': return set(range(3, 7)) if k == B[1] else ({3} if B[1] > k else {6})
        d = dz(A[1], B[1]); return set(range(3 - d, 4 + d))
    def chiA(A, B, k):
        if A[0] == 'L' and B[0] == 'L': return PH * (B[1] - A[1]) ** 6
        if A[0] == 'L': return VOL * (k - A[1]) ** 3
        if B[0] == 'L': return -VOL * (B[1] - k) ** 3
        return -npts(A[1], B[1]) if dz(A[1], B[1]) == 0 else 0
    tot = surv_f = flow_f = cyc_f = 0
    for k in range(-4, 13):
        for a0 in range(-8, 7, 2):
            for o in (-7, -5, -3, -1, 1, 3, 5, 7):
                P = [('L', 2), ('L', 4), ('L', 4), ('L', 6)] + [('G', z) for z in Z]
                S = [-2, -1, -1, 0] + [a0 + (o if cz[z] else 0) for z in Z]
                D, W, pg = blocks(None, P, S, gen=lambda A, B: gen(A, B, k), win=lambda A, B: win(A, B, k))
                sg = [(-1) ** s for s in S]
                chi = sum(sg[i] * sg[j] * chiA(P[i], P[j], k) for i in range(len(P)) for j in range(len(P)) if i != j)
                assert chi == 25088 and sum((-1) ** m * v for m, v in pg.items()) == chi
                tot += 1
                surv = chi <= 2 * q0(pg) + 114; fb = support_bound(D, W)
                if (not surv) or fb > 57:
                    surv_f += (not surv); flow_f += (fb > 57)
                    if (k, a0, o) == (6, 2, -1): print('k=6, a=2, o=-1: page', pg, 'support bound', fb)
                    continue
                Rr = np.zeros(W.shape, bool); kk, lab, Rc = condense(W); Rr = Rc[np.ix_(lab, lab)]
                on = all(bool((W[i] & Rr[:, i]).any()) for i in range(4, len(P)))
                assert not on; cyc_f += 1
    print('configurations', tot, 'survival fails', surv_f, 'support bound > 57', flow_f,
          'excluded by these', tot - cyc_f, 'others with a threefold piece on no cycle', cyc_f)

if __name__ == '__main__':
    {'example': example, 'split32': split32, 'nonsplit': nonsplit, 'glue': glue}[sys.argv[1]]()
