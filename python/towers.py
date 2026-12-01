"""Theorem w:thm-towers and Remark w:rem-towers of the Hodge paper.

Pontryagin towers O_{Z_zeta} * L^t on A = E_0^6, after the Fourier-Mukai transform (Proposition prop:pontryagin(iii)):
threefold pieces O_Y (x) U_t carrying the common slope mu = -1/t, against semihomogeneous bundles M_sigma of slopes
sigma in Q theta.  Only the order of the slopes matters, so all order types are enumerated.  Every Ext group allowed
by its window is taken to be nonzero (an upper bound for all twists and translations).  A piece can lie on a cycle of
excess zero only if some closed walk through it has sum(q_e - 1) = 0 with q_e in the window of e and
q_e = 1 + d_a - d_b mod 2, the shift parities being c(zeta) + (offset of the level) on tower pieces and free on the
other pieces.  The 32 cubes zeta in mu_4^3 with prod zeta = +-1; d(zeta, zeta') = number of equal coordinates.
Windows: T->T [3-d, 3+d] (equal slopes), [3-d, 3] (up), [3, 3+d] (down); M_s->T {3} (s > mu), {0} (s < mu),
[0, 3] (s = mu); T->M_s {6} (s < mu), {3} (s > mu), [3, 6] (s = mu); M->M {0} up, {6} down.
Run: python3 -I towers.py   (about three minutes)
"""
import itertools, collections
Z = [z for z in itertools.product(range(4), repeat=3) if sum(z) % 2 == 0]
cz = {z: (0 if sum(z) % 4 == 0 else 1) for z in Z}
def dd(a, b): return sum(1 for i in range(3) if a[i] == b[i])
def window(A, B):
    if A[0] == 'T' and B[0] == 'T':
        if A[2] == B[2] and A[1] == B[1]: return None
        d = dd(A[2], B[2]); ma, mb = A[1], B[1]
        if mb == ma: return (3 - d, 3 + d)
        return (3 - d, 3) if mb > ma else (3, 3 + d)
    if A[0] == 'M' and B[0] == 'T':
        s, m = A[1], B[1]; return (3, 3) if s > m else ((0, 0) if s < m else (0, 3))
    if A[0] == 'T' and B[0] == 'M':
        m, s = A[1], B[1]; return (6, 6) if s < m else ((3, 3) if s > m else (3, 6))
    if A[1] == B[1]: return None
    return (0, 0) if B[1] > A[1] else (6, 6)
BND = 60; MASK = (1 << (2 * BND + 1)) - 1
def sh(m, c): return ((m << c) if c >= 0 else (m >> (-c))) & MASK
def build(mus, sig, offs):
    nodes, par = [], []
    for li, m in enumerate(mus):
        for z in Z: nodes.append(('T', m, z)); par.append((cz[z] + offs[li]) % 2)
    for si, s in enumerate(sig): nodes.append(('M', s)); par.append(offs[len(mus) + si] % 2)
    adj = [[] for _ in nodes]
    for a in range(len(nodes)):
        for b in range(len(nodes)):
            if a == b: continue
            w = window(nodes[a], nodes[b])
            if w is None: continue
            vals = [q - 1 for q in range(w[0], w[1] + 1) if (q - (1 + par[a] - par[b])) % 2 == 0]
            if vals: adj[a].append((b, vals))
    return adj
def zero_walk(adj, v):
    reach = [0] * len(adj)
    for (y, vals) in adj[v]:
        for c in vals: reach[y] |= sh(1 << BND, c)
    changed = True
    while changed:
        changed = False
        for x in range(len(adj)):
            if not reach[x]: continue
            for (y, vals) in adj[x]:
                new = reach[y]
                for c in vals: new |= sh(reach[x], c)
                if new != reach[y]: reach[y] = new; changed = True
    return (reach[v] >> BND) & 1 == 1
def reps(nl):   # the translations zeta -> eta zeta, prod eta = 1, act transitively on each class c
    z1 = next(z for z in Z if cz[z] == 1)
    return [li * 32 + Z.index(z) for li in range(nl) for z in ((0, 0, 0), z1)]
def canon(mus, sig):
    vals = sorted(set(mus) | set(sig)); rk = {v: i for i, v in enumerate(vals)}
    return (tuple(rk[m] for m in mus), tuple(rk[s] for s in sig))
def run(nl, m):
    G = range(0, 2 * (nl + m) + 1); types = set()
    for sig in itertools.combinations(G, m):
        for mus in itertools.combinations(G, nl): types.add(canon(mus, sig))
    passing = 0
    for (mus, sig) in sorted(types):
        for offs in itertools.product([0, 1], repeat=nl - 1 + m):
            adj = build(list(mus), list(sig), (0,) + offs)
            if all(zero_walk(adj, v) for v in reps(nl)): passing += 1
    return len(types), passing
for (nl, m) in [(1, 4), (2, 1), (2, 2), (2, 3), (2, 4), (2, 5), (3, 4)]:
    t, p = run(nl, m); print(f"levels {nl}, multiples of theta {m}: {t} order types, {p} passing")
    if nl <= 2 and m <= 4: assert p == 0
assert run(2, 5)[1] == 24 and run(3, 4)[1] == 2080
print("tower checks passed")
