"""Gluings of line bundles and the thirty-two threefold pieces at the non-split polarisation h = (3,1,1,1,1,1)
(Proposition w:prop-negdeg, Corollary w:cor-negdeg, Example w:ex-slope, Proposition w:prop-thick,
Theorem w:thm-commontwist).  Needs numpy, scipy and networkx, and support.py in the same folder.

Run:  python3 gluing.py slope     the tower of Example w:ex-slope (twist of slope 3/2)            (seconds)
      python3 gluing.py thick     the Koszul gluing with reduced and thickened threefolds         (seconds)
      python3 gluing.py three     Theorem w:thm-commontwist, three line bundles                   (about 3 min)
      python3 gluing.py koszul    Theorem w:thm-commontwist, the Koszul four                      (about 20 min)

Coordinates: A = B^6, B: y^2 = x^3 - x, L_h of degrees (1,1,1,1,1,3) on the six factors, ordered so that the pair with
degrees (1,3) comes last; d = (2,2,4) are the degrees of L_h on the three curves of each threefold.  The threefold
piece Y^m_lambda (x) M has multiplicities m = (m1,m2,m3) and a common twist M of degrees mu on the curves; the pieces
with c = 0 sit in degree 0 and those with c = 1 in degree o.  Line bundles L_h^e sit in degree s.
The cycle test depends only on the windows, hence only on the order of the exponents e and on where each
mu_j / d_j falls among them (Proposition w:prop-thick(i)); the codes below enumerate these positions.
"""
import itertools, sys, time
import numpy as np
from collections import defaultdict
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import connected_components
from support import support_bound
U = [1, 1j, -1, -1j]
cval = {1j: 1, -1j: -1, 1: 1j, -1: -1j}
G = []
for lam in itertools.product(U, repeat=3):
    e = (cval[lam[0]] * cval[lam[1]] * cval[lam[2]]).real
    if abs(abs(e) - 1) < 1e-9: G.append((lam, int(round(e))))
assert len(G) == 32
NG = 32; d = (2, 2, 4); PH = 3
def npts(l, m):
    p = 1
    for a, b in zip(l, m): p *= round(abs(a - b) ** 2)
    return p
def deq(l, m): return sum(1 for a, b in zip(l, m) if a == b)
# graph-graph data: dims (degree 3, all coords unequal) and windows
GGdim = np.zeros((NG, NG), np.int64); GGwin = [[None] * NG for _ in range(NG)]
for i, (l, _) in enumerate(G):
    for j, (m, _) in enumerate(G):
        if i == j: continue
        dq = deq(l, m)
        if dq == 0: GGdim[i, j] = npts(l, m)
        GGwin[i][j] = set(range(3 - dq, 4 + dq))
gsh = lambda o: [0 if e == 1 else o for _, e in G]

def ggW(o):
    S = gsh(o); W = np.zeros((NG, NG), bool)
    for i in range(NG):
        for j in range(NG):
            if i != j and (1 + S[i] - S[j]) in GGwin[i][j]: W[i, j] = True
    return W
GGW = {o: ggW(o) for o in (-5, -3, -1, 1, 3, 5)}

def lg_win(v):   # line -> graph, v_j = mu_j - e d_j
    ng = sum(1 for x in v if x < 0); z = sum(1 for x in v if x == 0)
    return set(range(ng, ng + z + 1))
def gl_win(v):   # graph -> line, u = -v
    ng = sum(1 for x in v if x > 0); z = sum(1 for x in v if x == 0)
    return set(range(3 + ng, 3 + ng + z + 1))

def signs_from_codes(codes, rank):
    # rank[i] = index of distinct exponent of line i (0..k-1); code p_j in 0..2k: even 2r = between e_r and e_{r+1}
    # (r = 0: below all), odd 2r+1 = equal to e_{r+1} (1-indexed); returns v-sign per (line, coord): mu_j - e_i d_j
    out = []
    for ri in rank:
        row = []
        for p in codes:
            if p % 2 == 0: r = p // 2; row.append(1 if ri < r else -1)
            else:
                r = p // 2
                row.append(1 if ri < r else (0 if ri == r else -1))
        out.append(row)
    return out

def cycle_ok(sg, rank, shifts, o):
    nl = len(rank); n = nl + NG
    W = np.zeros((n, n), bool); W[nl:, nl:] = GGW[o]; S = list(shifts) + gsh(o)
    for i in range(nl):
        for j in range(nl):
            if i == j: continue
            if rank[i] == rank[j]: w = set(range(7))
            else: w = {0} if rank[j] > rank[i] else {6}
            W[i, j] = (1 + S[i] - S[j]) in w
        wl = lg_win(sg[i]); wg = gl_win(sg[i])
        for g in range(NG):
            W[i, nl + g] = (1 + S[i] - S[nl + g]) in wl
            W[nl + g, i] = (1 + S[nl + g] - S[i]) in wg
    k, lab = connected_components(csr_matrix(W), directed=True, connection='strong')
    cnt = np.bincount(lab, minlength=k)
    return bool((cnt[lab[nl:]] > 1).all())

def page(es, shifts, mu, m, o):
    mm = m[0] * m[1] * m[2]; nl = len(es); n = nl + NG; S = list(shifts) + gsh(o)
    D = {t: np.zeros((n, n), np.int64) for t in (1, 2, 3)}; W = np.zeros((n, n), bool); pg = defaultdict(int)
    for i in range(nl):
        for j in range(nl):
            if i == j: continue
            a, b = es[i], es[j]
            if a == b: w = set(range(7))
            else:
                q = 0 if b > a else 6; w = {q}; v = PH * abs(b - a) ** 6; t = q + S[j] - S[i]
                pg[t] += v
                if t in D: D[t][i, j] += v
            W[i, j] = (1 + S[i] - S[j]) in w
        v = [mu[k] - es[i] * d[k] for k in range(3)]
        wl = lg_win(v); wg = gl_win(v)
        zero = any(x == 0 for x in v); dim = mm * abs(v[0] * v[1] * v[2])
        ql = sum(1 for x in v if x < 0); qg = 3 + sum(1 for x in v if x > 0)
        for g in range(NG):
            sg_ = S[nl + g]
            W[i, nl + g] = (1 + S[i] - sg_) in wl; W[nl + g, i] = (1 + sg_ - S[i]) in wg
            if not zero:
                t = ql + sg_ - S[i]; pg[t] += dim
                if t in D: D[t][i, nl + g] += dim
                t = qg + S[i] - sg_; pg[t] += dim
                if t in D: D[t][nl + g, i] += dim
    W[nl:, nl:] = GGW[o]
    Sg = np.array(gsh(o)); TT = 3 + Sg[None, :] - Sg[:, None]
    for t in np.unique(TT):
        msk = (TT == t) & (GGdim > 0)
        v = int(GGdim[msk].sum()) * mm * mm
        if v: pg[int(t)] += v
        if int(t) in D: D[int(t)][nl:, nl:] += np.where(msk, GGdim * mm * mm, 0)
    return {k: v for k, v in pg.items() if v}, D, W

def exact_neg(pg):
    r = 0
    for t in range(min(pg), 0):
        r = pg.get(t, 0) - r
        if r < 0 or r > pg.get(t + 1, 0): return False
    return True
def hankel3(es, shifts):
    mom = [sum((-1) ** s * e ** j for e, s in zip(es, shifts)) for j in range(7)]
    H = np.array([[mom[i + j] for j in range(3)] for i in range(5)], dtype=float)
    return np.linalg.matrix_rank(H) == 3


def slope():
    es = [0, 2, 1, 2, 2]; sh = [-1, -2, -4, -5, -5]      # O, L^2, L, L^2, L^2 in degrees 3, 2, 0, -1, -1 (shifted by -4)
    print('Hankel rank three:', hankel3(es, sh))
    pg, D, W = page(es, sh, (3, 3, 6), (1, 1, 1), -3)
    print('pages', dict(sorted(pg.items())))
    print('exact in negative degrees possible:', exact_neg(pg), '  p_-5, p_-4, p_-3 =', pg.get(-5, 0), pg.get(-4, 0), pg.get(-3, 0))
    nl = len(es); k, lab = connected_components(csr_matrix(W), directed=True, connection='strong')
    cnt = np.bincount(lab, minlength=k)
    print('threefold pieces on a cycle:', int((cnt[lab[nl:]] > 1).sum()), '  support bound:', support_bound(D, W))

def thick():
    for m in [(1, 1, 1), (3, 3, 4)]:
        pg, D, W = page([2, 4, 4, 6], [-4, -3, -3, -2], (12, 12, 24), m, -1)
        chi = sum((-1) ** t * v for t, v in pg.items()); mm = m[0] * m[1] * m[2]
        assert chi == 2 * (32 * mm) ** 2 + 3 * (2 * 4 ** 6 - 8 * 2 ** 6)
        print('m =', m, 'pages', dict(sorted(pg.items())), 'chi', chi, 'support bound', support_bound(D, W))

def stage1(fam):
    SH = range(-5, 6); t0 = time.time(); passed = []; ntest = 0; k = 3
    rank = (0, 1, 2) if fam == 'three' else (0, 1, 1, 2)
    codes_all = [(p1, p2, p3) for p1 in range(2 * k + 1) for p2 in range(p1, 2 * k + 1) for p3 in range(2 * k + 1)]  # pairs 1, 2 symmetric
    for codes in codes_all:
        sg = signs_from_codes(codes, rank)
        for o in (-5, -3, -1, 1, 3, 5):
            for shifts in itertools.product(SH, repeat=len(rank)):
                if fam == 'koszul' and shifts[1] > shifts[2]: continue
                ntest += 1
                if cycle_ok(sg, rank, shifts, o): passed.append((codes, o, shifts))
    print(fam, ':', len(codes_all), 'positions,', ntest, 'choices,', len(passed), 'put every threefold piece on a cycle',
          round(time.time() - t0), 's')

if __name__ == '__main__':
    a = sys.argv[1]
    {'slope': slope, 'thick': thick, 'three': lambda: stage1('three'), 'koszul': lambda: stage1('koszul')}[a]()
