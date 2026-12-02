"""Hermitian form on parabolic cohomology H^1_par(P^1 - {r pts}, L) for a unitary local
system L on W = K^n with arbitrary finite-order unitary local monodromies T_i.
Severn's formula (App. app:severn of the paper):
  S(a,b) = sum_i h_W(Q_i^{-1} F_i^a + a_i, c_i^b),  Q_i = T_1...T_{i-1},
  c_i = (1 - T_i) a_i,  F_i = sum_{j<i} Q_j c_j,  parabolic cocycles: sum_i Q_i c_i = 0.
a_i ranges over K^n modulo ker(1-T_i); S does not depend on the representative.
h = theta * S, theta = sqrt(-D).  Returns dim, det (rational), signature."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from qfield import K, mat_mul, mat_id, mat_inv, mat_sub, nullspace, rank, det
from fractions import Fraction as Fr

def vec_apply(M, v): return [sum((M[i][k]*v[k] for k in range(len(v))), K(0)) for i in range(len(M))]
def hW(x, y, H):
    n = len(x); return sum((y[i].conj()*H[i][j]*x[j] for i in range(n) for j in range(n)), K(0))

def colspace_basis(M):
    """indices of columns of M forming a basis of its column space; returns list of
    standard basis vectors e_j such that (M e_j) are independent and span im M."""
    n = len(M); cols = []; cur = []
    for j in range(n):
        col = [M[i][j] for i in range(n)]
        if rank(cur + [col]) > len(cur):
            cur.append(col); cols.append(j)
    return cols

def par_form(Ts, H, check=True):
    n = len(Ts[0]); r = len(Ts)
    I = mat_id(n)
    Q = [I]
    for i in range(r): Q.append(mat_mul(Q[-1], Ts[i]))
    assert Q[r] == I, "product of monodromies is not 1"
    OneMinus = [mat_sub(I, T) for T in Ts]
    # parameters: for each i, a_i = sum_k t_{i,k} e_{j_k} with (1-T_i)e_{j_k} a basis of im(1-T_i)
    idx = [colspace_basis(M) for M in OneMinus]
    slots = [(i, j) for i in range(r) for j in idx[i]]
    N = len(slots)
    def a_vec(t, i):
        v = [K(0)]*n
        for s, (ii, j) in enumerate(slots):
            if ii == i: v[j] = v[j] + t[s]
        return v
    # cocycle condition: sum_i Q_i (1-T_i) a_i = 0
    cols = []
    for (i, j) in slots:
        e = [K(1) if k == j else K(0) for k in range(n)]
        cols.append(vec_apply(Q[i], vec_apply(OneMinus[i], e)))
    rows = [[cols[s][k] for s in range(N)] for k in range(n)]
    Z = nullspace(rows, N)
    # coboundaries of x: (1-T_i)a_i = (1-T_i)x ; solve for the slot coordinates
    Bvecs = []
    for k in range(n):
        x = [K(1) if j == k else K(0) for j in range(n)]
        t = [K(0)]*N
        for i in range(r):
            target = vec_apply(OneMinus[i], x)
            sl = [s for s, (ii, j) in enumerate(slots) if ii == i]
            # solve sum_s t_s (1-T_i) e_{j_s} = target
            A = [[cols_i for cols_i in [vec_apply(OneMinus[i], [K(1) if kk == slots[s][1] else K(0) for kk in range(n)])[row] for s in sl]] for row in range(n)]
            # least: pick independent rows
            sol = solve_full_col_rank(A, target)
            for s, val in zip(sl, sol): t[s] = val
        Bvecs.append(t)
    Qinv = [mat_inv(Q[i]) for i in range(r)]
    def S(ta, tb):
        tot = K(0); F = [K(0)]*n
        for i in range(r):
            ai = a_vec(ta, i); bi = a_vec(tb, i)
            ci = vec_apply(OneMinus[i], ai); cbi = vec_apply(OneMinus[i], bi)
            arg = [x + y for x, y in zip(vec_apply(Qinv[i], F), ai)]
            tot = tot + hW(arg, cbi, H)
            QF = vec_apply(Q[i], ci)
            F = [x + y for x, y in zip(F, QF)]
        return tot
    if check:
        for b in Bvecs:
            for z in Z[:4]:
                assert S(b, z).iszero() and S(z, b).iszero(), "S does not vanish on coboundaries"
    basis = []; cur = [list(b) for b in Bvecs]
    rk = rank(cur)
    for z in Z:
        if rank(cur + [z]) > rk:
            cur.append(z); basis.append(z); rk += 1
    m = len(basis)
    th = K(0, 1)
    G = [[th * S(basis[i], basis[j]) for j in range(m)] for i in range(m)]
    herm = all(G[i][j] == G[j][i].conj() for i in range(m) for j in range(m))
    d = det(G); assert d.b == 0, "det not rational"; d = d.a
    import numpy as np
    Gc = np.array([[G[i][j].cplx() for j in range(m)] for i in range(m)])
    ev = np.linalg.eigvalsh((Gc + Gc.conj().T) / 2)
    sig = (int(sum(ev > 1e-9)), int(sum(ev < -1e-9)))
    return dict(dim=m, hermitian=herm, det=d, sig=sig)

def solve_full_col_rank(A, b):
    """Solve A x = b for A (n x k) of full column rank, exact."""
    n = len(A); k = len(A[0]) if A else 0
    M = [list(A[i]) + [b[i]] for i in range(n)]
    piv = []; rk = 0
    for c in range(k):
        p = next((rr for rr in range(rk, n) if not M[rr][c].iszero()), None)
        assert p is not None
        M[rk], M[p] = M[p], M[rk]; iv = M[rk][c].inv(); M[rk] = [x*iv for x in M[rk]]
        for rr in range(n):
            if rr != rk and not M[rr][c].iszero():
                f = M[rr][c]; M[rr] = [M[rr][j] - f*M[rk][j] for j in range(k+1)]
        piv.append(c); rk += 1
    for rr in range(rk, n): assert M[rr][k].iszero(), "inconsistent"
    return [M[i][k] for i in range(k)]

# ---------- norm classes (Hilbert symbols) ----------
def vp(x, p):
    x = abs(x); c = 0
    while x % p == 0: x //= p; c += 1
    return c
def hilbert(a, b, p):
    if p == 0: return -1 if (a < 0 and b < 0) else 1
    al, be = vp(a, p), vp(b, p); u = a // p**al; v = b // p**be
    if p != 2:
        leg = lambda x: 1 if pow(x % p, (p-1)//2, p) == 1 else -1
        s = (-1) ** (al*be*((p-1)//2))
        return s * (leg(u) ** be) * (leg(v) ** al)
    eps = lambda x: ((x - 1)//2) % 2
    om = lambda x: ((x*x - 1)//8) % 2
    e = eps(u)*eps(v) + al*om(v) + be*om(u)
    return -1 if e % 2 else 1
def primes_of(x):
    x = abs(x); ps = set(); p = 2
    while p*p <= x:
        while x % p == 0: ps.add(p); x //= p
        p += 1
    if x > 1: ps.add(x)
    return ps
def is_norm(q, D):
    q = Fr(q); a = q.numerator * q.denominator
    if a < 0: return False
    ps = primes_of(a*D) | {2}
    return all(hilbert(a, -D, p) == 1 for p in ps)
def disc_class(d, D, bound=500):
    """representative m (squarefree, |m| minimal) with d = m in Q^x/N(K^x)."""
    d = Fr(d)
    for m in sorted(set(range(-bound, bound + 1)) - {0}, key=lambda x: (abs(x), x > 0)):
        if is_norm(d * m, D): return m
    return None
