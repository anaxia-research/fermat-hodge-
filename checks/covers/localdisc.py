"""Local lengths for the discriminant (Lemma lem:sev-local of the paper).  For p inert in K and a G-stable
lattice F on which the form is unimodular at p:  v_p(det h) = sum_j l((F/(1-g_j)F)_tors) mod 2.
tors_length(M, p) is the length at p of the torsion of coker(M) over O_K, by a Smith form (O_K Euclidean:
D = 1, 2, 3, 7, 11).  predicted_vp also carries index terms for a lattice that is not unimodular; that
version is exploratory and is not used in the paper."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from qfield import K, mat_mul, mat_id, mat_inv, mat_sub, mat_conjT, rank, det, nullspace
from fractions import Fraction as Fr
import math

def vp_int(x, p):
    x = abs(x); c = 0
    if x == 0: return 10**9
    while x % p == 0: x //= p; c += 1
    return c
def vpr(q, p):
    q = Fr(q); return vp_int(q.numerator, p) - vp_int(q.denominator, p)
def vP(x, p):
    """valuation at the inert prime (p) of x in K"""
    if x.iszero(): return 10**9
    v = vpr(x.norm(), p); assert v % 2 == 0, "p not inert or bad input"
    return v // 2

def is_integral(x):
    # x = a + b w, w = sqrt(-D); O_K = Z[w] if -D = 2,3 mod 4 else Z[(1+w)/2]
    D = K.D
    if (-D) % 4 == 1:
        # x = (a - b) + 2b * (1+w)/2
        return (x.a - x.b).denominator == 1 and (2*x.b).denominator == 1
    return x.a.denominator == 1 and x.b.denominator == 1

def kround(x):
    D = K.D
    if (-D) % 4 == 1:
        # x = s + t*om, om = (1+w)/2 : t = 2b, s = a - b
        t = round(2*x.b); s = round(x.a - Fr(t, 2))
        return K(s + Fr(t, 2), Fr(t, 2))
    return K(round(x.a), round(x.b))

def snf_diag(M):
    """diagonal of a Smith form of M over O_K (Euclidean), as a list of K elements (nonzero)."""
    A = [list(r) for r in M]; n = len(A); m = len(A[0])
    diag = []
    t = 0
    while t < min(n, m):
        # find nonzero entry of minimal norm in A[t:, t:]
        best = None
        for i in range(t, n):
            for j in range(t, m):
                if not A[i][j].iszero():
                    nv = A[i][j].norm()
                    if best is None or nv < best[0]: best = (nv, i, j)
        if best is None: break
        _, i, j = best
        A[t], A[i] = A[i], A[t]
        for row in A: row[t], row[j] = row[j], row[t]
        done = False
        while not done:
            done = True
            for i in range(t+1, n):
                if not A[i][t].iszero():
                    q = kround(A[i][t] / A[t][t])
                    A[i] = [A[i][k] - q*A[t][k] for k in range(m)]
                    if not A[i][t].iszero():
                        done = False
                        if A[i][t].norm() < A[t][t].norm(): A[t], A[i] = A[i], A[t]
            for j in range(t+1, m):
                if not A[t][j].iszero():
                    q = kround(A[t][j] / A[t][t])
                    for row in A: row[j] = row[j] - q*row[t]
                    if not A[t][j].iszero():
                        done = False
                        if A[t][j].norm() < A[t][t].norm():
                            for row in A: row[t], row[j] = row[j], row[t]
            if done:
                # divisibility condition
                for i in range(t+1, n):
                    for j in range(t+1, m):
                        if not A[i][j].iszero() and not is_integral(A[i][j] / A[t][t]):
                            A[t] = [A[t][k] + A[i][k] for k in range(m)]
                            done = False; break
                    if not done: break
        diag.append(A[t][t]); t += 1
    return diag

def tors_length(Mint, p):
    """length at inert p of the torsion of coker(Mint), Mint over O_K"""
    return sum(vP(d, p) for d in snf_diag(Mint))

def lattice_data(B, H):
    Binv = mat_inv(B)
    Bs = mat_conjT(B)
    G = mat_mul(mat_mul(Bs, H), B)  # Gram: G_ij = h(b_j, b_i) with h(x,y)=y^* H x
    return Binv, G

def to_basis(Binv, g, B):
    return mat_mul(mat_mul(Binv, g), B)

def kernel_lattice(Mint):
    """basis (list of coordinate vectors over O_K) of {x in O^n : Mint x = 0}"""
    n = len(Mint[0])
    Z = nullspace(Mint, n)  # K-basis
    if not Z: return []
    # saturate: lattice = K-span(Z) cap O^n.  Use: x in O^n with x = Z^T c.
    # pick pivot coordinates to express; do HNF-like saturation via SNF of the matrix
    # whose rows are Z: the saturation of the row module.
    rows = [list(z) for z in Z]
    # clear denominators
    den = 1
    for z in rows:
        for x in z:
            den = den * x.a.denominator * x.b.denominator // math.gcd(den, x.a.denominator * x.b.denominator)
    rows = [[x * den for x in z] for z in rows]
    # saturation of an O-submodule L of O^n of rank k: (L tensor K) cap O^n.
    # Compute via repeated division: find SNF U L V = D ; saturation spanned by rows of V^{-1} first k
    return saturate(rows)

def saturate(rows):
    """saturation in O^n of the O-span of the given integral row vectors (independent)"""
    k = len(rows); n = len(rows[0])
    A = [list(r) for r in rows]
    # column operations tracked in V (n x n)
    V = [[K(1) if i == j else K(0) for j in range(n)] for i in range(n)]
    t = 0
    while t < k:
        best = None
        for i in range(t, k):
            for j in range(t, n):
                if not A[i][j].iszero():
                    nv = A[i][j].norm()
                    if best is None or nv < best[0]: best = (nv, i, j)
        _, i, j = best
        A[t], A[i] = A[i], A[t]
        for row in A: row[t], row[j] = row[j], row[t]
        for row in V: row[t], row[j] = row[j], row[t]
        changed = True
        while changed:
            changed = False
            for j in range(t+1, n):
                if not A[t][j].iszero():
                    q = kround(A[t][j] / A[t][t])
                    for row in A: row[j] = row[j] - q*row[t]
                    for row in V: row[j] = row[j] - q*row[t]
                    if not A[t][j].iszero():
                        changed = True
                        if A[t][j].norm() < A[t][t].norm():
                            for row in A: row[t], row[j] = row[j], row[t]
                            for row in V: row[t], row[j] = row[j], row[t]
            for i in range(t+1, k):
                if not A[i][t].iszero():
                    q = kround(A[i][t] / A[t][t])
                    A[i] = [A[i][kk] - q*A[t][kk] for kk in range(n)]
                    if not A[i][t].iszero():
                        changed = True
                        if A[i][t].norm() < A[t][t].norm(): A[t], A[i] = A[i], A[t]
        t += 1
    # now A = L' * (lower-triangular-ish) in new coords x' = V^{-1} x ; A has zeros right of diag
    # the span of A rows (in x' coords) is supported in first k coords -> saturation = first k unit vectors
    Vinv = mat_inv(tuple(tuple(r) for r in V))
    # x = V x' : unit vector e_t in x' coords corresponds to x = column t of V
    return [[V[i][t] for i in range(n)] for t in range(k)]

def index_length(sub, sup, p):
    """length at p of [sup : sub] for lattices given by bases (lists of vectors) of the same K-span"""
    k = len(sub)
    if k == 0: return 0
    n = len(sub[0])
    # express sub vectors in terms of sup basis: solve sup^T c = s
    from parabolic import solve_full_col_rank
    A = [[sup[j][i] for j in range(k)] for i in range(n)]
    C = [solve_full_col_rank(A, s) for s in sub]
    return vP(det(tuple(tuple(r) for r in C)), p)

def local_terms(B, H, g, p):
    """returns (tors, idx) for one element: tors = l((F/(1-g)F)_tors), idx = [F#^g : F^g]"""
    n = len(B)
    Binv = mat_inv(B)
    I = mat_id(n)
    M = to_basis(Binv, mat_sub(I, g), B)
    for r_ in M:
        for x in r_: assert is_integral(x), "g does not preserve F"
    tors = tors_length(M, p)
    # dual lattice basis: B# = (B^* H)^{-1}
    Bs = mat_conjT(B)
    Bd = mat_inv(mat_mul(Bs, H))
    Bdinv = mat_inv(Bd)
    Md = to_basis(Bdinv, mat_sub(I, g), Bd)
    kF = kernel_lattice(M); kFd = kernel_lattice(Md)
    # to K^n vectors
    vF = [[sum((B[i][j]*v[j] for j in range(n)), K(0)) for i in range(n)] for v in kF]
    vFd = [[sum((Bd[i][j]*v[j] for j in range(n)), K(0)) for i in range(n)] for v in kFd]
    idx = index_length(vF, vFd, p)
    return tors, idx

def disc_length(B, H, p):
    Bs = mat_conjT(B)
    G = mat_mul(mat_mul(Bs, H), B)
    d = det(G); assert d.b == 0
    return vpr(d.a, p)

def predicted_vp(B, H, Ts, p):
    r = len(Ts)
    tot = (r - 2) * disc_length(B, H, p)
    for g in Ts:
        t, i = local_terms(B, H, g, p)
        tot += t - i
    return tot
