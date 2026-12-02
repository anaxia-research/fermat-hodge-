"""Exact arithmetic in an imaginary quadratic field K = Q(sqrt(-D)).
Elements a + b*w with w = sqrt(-D), a, b rational (Fraction)."""
from fractions import Fraction as Fr

class K:
    D = 7  # set before use: K.D = 7 for Q(sqrt(-7)), 3 for Q(sqrt(-3)), 1 for Q(i)
    __slots__ = ("a", "b")
    def __init__(self, a=0, b=0):
        self.a = Fr(a); self.b = Fr(b)
    def __add__(s, o):
        o = o if isinstance(o, K) else K(o); return K(s.a + o.a, s.b + o.b)
    __radd__ = __add__
    def __neg__(s): return K(-s.a, -s.b)
    def __sub__(s, o):
        o = o if isinstance(o, K) else K(o); return K(s.a - o.a, s.b - o.b)
    def __rsub__(s, o): return K(o) - s
    def __mul__(s, o):
        o = o if isinstance(o, K) else K(o)
        return K(s.a * o.a - K.D * s.b * o.b, s.a * o.b + s.b * o.a)
    __rmul__ = __mul__
    def conj(s): return K(s.a, -s.b)
    def norm(s): return s.a * s.a + K.D * s.b * s.b
    def inv(s):
        n = s.norm(); return K(s.a / n, -s.b / n)
    def __truediv__(s, o):
        o = o if isinstance(o, K) else K(o); return s * o.inv()
    def __eq__(s, o):
        o = o if isinstance(o, K) else K(o); return s.a == o.a and s.b == o.b
    def __hash__(s): return hash((s.a, s.b))
    def iszero(s): return s.a == 0 and s.b == 0
    def __repr__(s):
        if s.b == 0: return str(s.a)
        return "(%s%+s*w)" % (s.a, s.b)
    def cplx(s):
        import math
        return complex(float(s.a), float(s.b) * math.sqrt(K.D))

def mat_mul(A, B):
    n, m, p = len(A), len(B), len(B[0])
    return tuple(tuple(sum((A[i][k] * B[k][j] for k in range(m)), K(0)) for j in range(p)) for i in range(n))

def mat_id(n): return tuple(tuple(K(1) if i == j else K(0) for j in range(n)) for i in range(n))

def mat_conjT(A): return tuple(tuple(A[j][i].conj() for j in range(len(A))) for i in range(len(A[0])))

def mat_sub(A, B): return tuple(tuple(A[i][j] - B[i][j] for j in range(len(A[0]))) for i in range(len(A)))

def mat_inv(A):
    n = len(A); M = [list(A[i]) + [K(1) if i == j else K(0) for j in range(n)] for i in range(n)]
    for c in range(n):
        p = next(r for r in range(c, n) if not M[r][c].iszero())
        M[c], M[p] = M[p], M[c]
        iv = M[c][c].inv(); M[c] = [x * iv for x in M[c]]
        for r in range(n):
            if r != c and not M[r][c].iszero():
                f = M[r][c]; M[r] = [M[r][j] - f * M[c][j] for j in range(2 * n)]
    return tuple(tuple(M[i][n:]) for i in range(n))

def det(A):
    n = len(A); M = [list(r) for r in A]; d = K(1)
    for c in range(n):
        p = next((r for r in range(c, n) if not M[r][c].iszero()), None)
        if p is None: return K(0)
        if p != c: M[c], M[p] = M[p], M[c]; d = -d
        d = d * M[c][c]; iv = M[c][c].inv()
        for r in range(c + 1, n):
            if not M[r][c].iszero():
                f = M[r][c] * iv; M[r] = [M[r][j] - f * M[c][j] for j in range(n)]
    return d

def rank(rows):
    M = [list(r) for r in rows]; rk = 0; ncol = len(M[0]) if M else 0
    for c in range(ncol):
        p = next((r for r in range(rk, len(M)) if not M[r][c].iszero()), None)
        if p is None: continue
        M[rk], M[p] = M[p], M[rk]; iv = M[rk][c].inv(); M[rk] = [x * iv for x in M[rk]]
        for r in range(len(M)):
            if r != rk and not M[r][c].iszero():
                f = M[r][c]; M[r] = [M[r][j] - f * M[rk][j] for j in range(ncol)]
        rk += 1
    return rk

def nullspace(rows, ncol):
    """Basis of {x : rows * x = 0} (right kernel), exact."""
    M = [list(r) for r in rows]; piv = []; rk = 0
    for c in range(ncol):
        p = next((r for r in range(rk, len(M)) if not M[r][c].iszero()), None)
        if p is None: continue
        M[rk], M[p] = M[p], M[rk]; iv = M[rk][c].inv(); M[rk] = [x * iv for x in M[rk]]
        for r in range(len(M)):
            if r != rk and not M[r][c].iszero():
                f = M[r][c]; M[r] = [M[r][j] - f * M[rk][j] for j in range(ncol)]
        piv.append(c); rk += 1
    free = [c for c in range(ncol) if c not in piv]; basis = []
    for f in free:
        v = [K(0)] * ncol; v[f] = K(1)
        for i, c in enumerate(piv): v[c] = -M[i][f]
        basis.append(v)
    return basis
