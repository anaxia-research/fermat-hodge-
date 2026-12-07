# The grafts of Markman's sheaf (Theorems "The sixfold graft" and "The eightfold graft" of the paper, Appendix I).
#
# Leading-order matrix test.  Pieces sit at positions p with shifts s_0 - p; a block from p to p' has total degree
# (raw degree) + (p' - p).  At leading order (twist step u large, multiplicities ~ C(7,i) times a large Koszul
# parameter) only the degree-0 coefficients of the rising blocks (p' > p) and the degree-6 coefficients of the
# falling blocks (p' < p) count, with weight C(7,i) C(7,i') |p' - p|^6 in units of X = c^2 t^2 r^2 u^6 int(theta_1^6)/720.
#
# (1) Sixfolds: 24 pieces B (x) L_1^{iu} L_h^{jv}, i = 0..7, j = 0..2, at p = 3i + j.  Prints sigma(g), the totals
#     mu^q = sigma(6-q) + sigma(q) in degrees -17..0, the forced ranks rho^q = mu^q - rho^{q-1}, and the margin
#     mu^0 - rho^{-1} = 131131.  Nothing depends on the field, the discriminant or Markman's rank r = 8d.
# (2) Eightfolds: 168 pieces (B (x) V_e (x) L_1^{(8 phi + i)u}) [x] Y_y on A x S, S = E_K x E_K, rows
#     phi = 7e + y - 1, Y = (O_S, L_S^v, L_S^{2v}, O_{C_1}, O_{C_-1}, O_{C_tau}, O_{C_-tau}), positions 8 phi + i.
#     The surface blocks are those of the general global matrix with n = 1 and h = (m, 1).  Checks the test on a
#     grid of (D, m, v) for the family-blocked order (passes) and the interleaved order (fails somewhere).
# (3) With --symbolic (needs sympy): the totals of (2) as polynomials in D, m, v; after D = 1 + x (D = 1, 2 mod 4)
#     or D = 3 + x (D = 3 mod 4), m = 1 + y, v = 1 + z every forced rank, every gap to the next total and the
#     margin have nonnegative coefficients and positive constant term.  Prints the two margin polynomials.
#
# Usage: python3 graft.py [--symbolic]
import sys
from math import comb

# ---------- (1) sixfolds ----------
P6 = [(i, j) for i in range(8) for j in range(3)]
def sigma(g):
    s = 0
    for a in P6:
        for b in P6:
            if 3*b[0]+b[1] - (3*a[0]+a[1]) == g and b[0] > a[0]:
                s += comb(7, a[0])*comb(7, b[0])*(b[0]-a[0])**6
    return s
S6 = {g: sigma(g) for g in range(24)}
print('sixfold sigma(g), g = 0..23:', [S6[g] for g in range(24)])
prev, ok = 0, True
for q in range(-17, 0):
    mu, nxt = S6[6-q], S6[5-q]
    r = mu - prev
    ok &= 0 < r < nxt
    print(f'  q={q:4d}  mu={mu:9d}  rho={r:9d}  next total={nxt:9d}')
    prev = r
print('  margin mu^0 - rho^-1 =', S6[6]-prev, ' test passes:', ok and S6[6]-prev > 0)

# ---------- (2) eightfolds ----------
def surface(D, m, v, sym=None):
    """Ext_S(Y, Z) as {degree: dim}; norms N(a - a') and degrees m N(a) + 1 for the curves C_a."""
    fam3 = (D % 4 == 3) if sym is None else (sym == 'B')
    if fam3: Nt, N1p, N1m, N2t = (D+1)/4 if sym else (D+1)//4, (D+9)/4 if sym else (D+9)//4, (D+1)/4 if sym else (D+1)//4, D+1
    else: Nt, N1p, N1m, N2t = D, D+1, D+1, 4*D
    N = {('1','-1'): 4, ('1','t'): N1m, ('1','-t'): N1p, ('t','-t'): N2t, ('t','-1'): N1p, ('-t','-1'): N1m}
    Nn = {'1': 1, '-1': 1, 't': Nt, '-t': Nt}
    def ext(Y, Z):
        if Y[0] == 'L' and Z[0] == 'L':
            d = Z[1]-Y[1]
            return {0: d*d*v*v*m} if d > 0 else ({2: d*d*v*v*m} if d < 0 else {0: 1, 1: 2, 2: 1})
        if Y[0] == 'L':
            a = Y[1]; dl = m*Nn[Z[1]]+1
            return {1: a*v*dl} if a > 0 else {0: 1, 1: 1}
        if Z[0] == 'L':
            return {2-q: x for q, x in ext(Z, Y).items()}
        if Y[1] == Z[1]: return {0: 1, 1: 2, 2: 1}
        return {1: N.get((Y[1], Z[1]), N.get((Z[1], Y[1])))}
    return ext

YS = [('L', 0), ('L', 1), ('L', 2), ('C', '1'), ('C', '-1'), ('C', 't'), ('C', '-t')]
def totals8(D, m, v, order='block', sym=None):
    ext = surface(D, m, v, sym)
    rows = [(e, Y) for e in range(3) for Y in YS]
    pieces = [((8*f+i) if order == 'block' else (21*i+f), rows[f], i) for f in range(21) for i in range(8)]
    cache, tot = {}, {}
    for p, F, i in pieces:
        for pp, G, ii in pieces:
            if p == pp: continue
            w = comb(7, i)*comb(7, ii)*abs(pp-p)**6
            a = 0 if pp > p else 6
            key = (F[1], G[1])
            if key not in cache: cache[key] = ext(*key)
            for sq, dim in cache[key].items():
                q = a+sq+(pp-p)
                tot[q] = tot.get(q, 0)+w*dim
    return tot

def test(tot):
    lo, prev, ok = min(tot), 0, True
    for q in range(lo, 0):
        r = tot.get(q, 0)-prev
        ok &= 0 < r < tot.get(q+1, 0)
        prev = r
    return ok and tot.get(0, 0)-prev > 0, tot.get(0, 0)-prev, lo

for order in ['block', 'inter']:
    fails = 0
    for D in [1, 2, 3, 7, 11]:
        for m in [1, 2, 3, 5]:
            for v in [1, 2, 5]:
                ok, mg, lo = test(totals8(D, m, v, order))
                fails += not ok
    print(f'eightfold, {order} order: failures on the grid = {fails}')
for D in [1, 3]:
    ok, mg, lo = test(totals8(D, 1, 1))
    print(f'  D={D}, m=v=1: lowest degree {lo}, passes {ok}, margin {mg}')

# ---------- (3) symbolic ----------
if '--symbolic' in sys.argv:
    import sympy as sp
    D, m, v, x, y, z = sp.symbols('D m v x y z')
    for fam, Dsub in [('A', 1+x), ('B', 3+x)]:
        tot = {q: sp.expand(c) for q, c in totals8(D, m, v, sym=fam).items()}
        def nonneg(e):
            Pl = sp.Poly(sp.expand(e.subs({D: Dsub, m: 1+y, v: 1+z})), x, y, z)
            return all(c >= 0 for c in Pl.coeffs()) and Pl.eval({x: 0, y: 0, z: 0}) > 0
        prev, ok = 0, True
        for q in range(min(tot), 0):
            r = sp.expand(tot.get(q, 0)-prev)
            ok &= nonneg(r) and nonneg(tot.get(q+1, 0)-r)
            prev = r
        margin = sp.expand(tot.get(0, 0)-prev)
        ok &= nonneg(margin)
        print(f'family {fam}: all conditions hold for every D, m, v: {ok}; margin = {sp.factor(margin)}')
