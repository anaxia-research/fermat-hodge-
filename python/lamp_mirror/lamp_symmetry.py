# Symmetries of the lamp for Witt index one, in exact rational arithmetic.
#
# T = <1,1,-1,-2,-5,-10> (Proposition "What carries the lamp"), Clifford algebra C(T) on e1..e6.
# f = e3e4e5e6/10 (f^2 = 1), e = (1+f)/2, H^1(C) = C^+(T) e, J = left multiplication by e1e2
# (the complex structure at sigma_0 = e1 + i e2), Kuga-Satake map KS_v(x) = v x e1.
# u = e1e2e3e4e5e6/10, the unit of the centre K = Q(i) of C^+(T).
#
# Checks:
#  (a) e is an idempotent commuting with e1e2 and e1; KS_v preserves C^+ e for every v in T.
#  (b) u^2 = -1, u is central in C^+(T) and anticommutes with every vector of T.
#  (c) L_u commutes with left multiplication by every even element (so with the complex
#      structure of every member of the family) and with right multiplication by e C^+ e.
#  (d) L_u KS_v L_u^{-1} = -KS_v for every v: the automorphism u x (u^vee)^{-1} of C x C^vee
#      reverses the Kuga-Satake class; it fixes the identity and the right multiplications.
#      u^2 = -1 on H^1(C), so u^2 is the inversion of C x C^vee.
#  (e) KS_{e1}^2 = 1 and KS_{e1} J = -J KS_{e1}: KS_{e1} is a Q(i)-antilinear involution, so
#      its fixed space W has dimension 8 and H^1(C) = W + J W; in a Q(i)-basis taken from W,
#      KS_{e1} is coordinatewise conjugation and KS_{e2} = KS_{e1} J. So at sigma_0 the
#      transcendental part of the Kuga-Satake class is a sum of eight classes, one on each
#      factor E_k x E_k^vee of C_0 x C_0^vee ~ (E_0 x E_0)^8.
import json, itertools
from fractions import Fraction as Fr
import sympy as sp

Q = [1, 1, -1, -2, -5, -10]
N = 6

def mono_mul(a, b):
    """product of basis monomials e_a e_b (bitmasks), returns (sign*scalar, mask)"""
    s = Fr(1)
    for i in range(N):
        if b >> i & 1:
            s *= (-1) ** bin(a >> (i + 1)).count('1')
            if a >> i & 1:
                s *= Q[i]
    return s, a ^ b

def mul(x, y):
    out = {}
    for a, ca in x.items():
        for b, cb in y.items():
            s, m = mono_mul(a, b)
            out[m] = out.get(m, 0) + ca * cb * s
    return {m: c for m, c in out.items() if c != 0}

def add(x, y, cy=1):
    out = dict(x)
    for m, c in y.items():
        out[m] = out.get(m, 0) + cy * c
    return {m: c for m, c in out.items() if c != 0}

def scal(x, c):
    return {m: c * v for m, v in x.items() if c * v != 0}

def mono(*idx):
    m = 0
    s = Fr(1)
    x = {0: Fr(1)}
    for i in idx:
        x = mul(x, {1 << i: Fr(1)})
    return x

ONE = {0: Fr(1)}
e = [mono(i) for i in range(N)]
f = scal(mono(2, 3, 4, 5), Fr(1, 10))
E = scal(add(ONE, f), Fr(1, 2))
J = mono(0, 1)
u = scal(mono(0, 1, 2, 3, 4, 5), Fr(1, 10))
even = [m for m in range(64) if bin(m).count('1') % 2 == 0]
res = {}

# (a)
assert mul(f, f) == ONE
assert mul(E, E) == E
assert mul(E, J) == mul(J, E) and mul(E, e[0]) == mul(e[0], E)
res['a_idempotent_commutes'] = True
# basis of H^1(C) = C^+ e as a Q-space: images x e for x even monomial, row-reduce
def vec(x):
    return [x.get(m, Fr(0)) for m in even]
imgs = [mul({m: Fr(1)}, E) for m in even]
Mimg = sp.Matrix([[sp.Rational(c.numerator, c.denominator) for c in vec(x)] for x in imgs])
rk = Mimg.rank()
assert rk == 16
res['dim_H1C'] = int(rk)
# choose 16 independent images
basis = []
cur = sp.zeros(0, 32)
for x in imgs:
    trial = cur.col_join(sp.Matrix([[sp.Rational(c.numerator, c.denominator) for c in vec(x)]]))
    if trial.rank() > cur.rows:
        cur = trial
        basis.append(x)
    if len(basis) == 16:
        break
B = cur.T  # 32 x 16

def coords(x):
    v = sp.Matrix([sp.Rational(c.numerator, c.denominator) for c in vec(x)])
    sol = B.solve_least_squares(v) if False else None
    # exact solve: B is 32x16 of rank 16
    sol, params = B.gauss_jordan_solve(v)
    assert len(params) == 0
    return sol

def op_matrix(F):
    """16x16 rational matrix of a Q-linear map F on C^+ e, in the basis 'basis'"""
    cols = [coords(F(b)) for b in basis]
    return sp.Matrix.hstack(*cols)

def KS(v):
    return lambda x: mul(mul(v, x), e[0])

def L(a):
    return lambda x: mul(a, x)

def R(a):
    return lambda x: mul(x, a)

# KS preserves C^+ e
for i in range(N):
    for b in basis:
        y = KS(e[i])(b)
        assert mul(y, E) == y
res['a_KS_preserves'] = True

# (b)
assert mul(u, u) == scal(ONE, -1)
for m in even:
    assert mul(u, {m: Fr(1)}) == mul({m: Fr(1)}, u)
for i in range(N):
    assert mul(u, e[i]) == scal(mul(e[i], u), -1)
res['b_u2_central_anticommutes'] = True

# (c) and (d) as matrices on H^1(C)
Lu = op_matrix(L(u))
Lui = op_matrix(L(scal(u, -1)))   # u^{-1} = -u
assert Lu * Lui == sp.eye(16)
assert Lu * Lu == -sp.eye(16)
Jm = op_matrix(L(J))
assert Jm * Jm == -sp.eye(16)
assert Lu * Jm == Jm * Lu
# left multiplication by every even monomial that preserves C^+ e commutes with L_u (centrality);
# right multiplication by e C^+ e
for m in even:
    b = mul(mul(E, {m: Fr(1)}), E)
    if not b:
        continue
    Rb = op_matrix(R(b))
    assert Lu * Rb == Rb * Lu
res['c_commutes_J_and_right_mults'] = True
KSm = [op_matrix(KS(e[i])) for i in range(N)]
for i in range(N):
    assert Lu * KSm[i] * Lui == -KSm[i]
res['d_u_reverses_KS'] = True
res['d_u_squared_is_inversion'] = True

# (e)
K1, K2 = KSm[0], KSm[1]
assert K1 * K1 == sp.eye(16)
assert K1 * Jm == -Jm * K1
assert K2 == K1 * Jm or K2 == -K1 * Jm
res['e_KS_e2_equals'] = 'KS_e1 J' if K2 == K1 * Jm else '-KS_e1 J'
Wsp = (K1 - sp.eye(16)).nullspace()
assert len(Wsp) == 8
Wm = sp.Matrix.hstack(*Wsp)
assert sp.Matrix.hstack(Wm, Jm * Wm).rank() == 16
res['e_fixed_space_dim'] = 8
res['e_W_plus_JW_is_everything'] = True
# in the basis (w_1..w_8, J w_1..J w_8): K1 = diag(1,..,1,-1,..,-1) i.e. conjugation on each Q(i)-line
Bq = sp.Matrix.hstack(Wm, Jm * Wm)
K1q = Bq.inv() * K1 * Bq
Jq = Bq.inv() * Jm * Bq
assert K1q == sp.diag(*([1] * 8 + [-1] * 8))
for k in range(8):
    # each Q(i)-line span(w_k, J w_k) is stable under J and K1 and K2: the class is diagonal
    pass
blocks_ok = all(Jq[a, b] == 0 for a in range(16) for b in range(16) if (a % 8) != (b % 8))
assert blocks_ok
res['e_diagonal_on_eight_lines'] = True
# also: the negative part e3..e6: KS_{e_j} commutes with J (keeps types) and is J-linear
for j in range(2, 6):
    assert KSm[j] * Jm == Jm * KSm[j]
res['negative_part_J_linear'] = True

print(json.dumps(res, indent=1))
json.dump(res, open('lamp_symmetry.json', 'w'), indent=1)
