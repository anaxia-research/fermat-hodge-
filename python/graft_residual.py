# The graft in every dimension and its residual pieces (Theorem "The graft in every dimension", Lemma "The binomial
# window" and Proposition "Residual trivialisation" of the paper, Appendix I).
#
# Pieces (B (x) V_e (x) L_1^{(8 phi + i)u}) [x] Y_y on Z_k = A x S_1 x ... x S_k, S_j = E_K x E_K, 2n = 6 + 2k.
# Objects on S_1 x ... x S_k: the three line bundles L_0, L_1, L_2, then the 4^k products of the curves
# C_1, C_-1, C_tau, C_-tau in lexicographic order; rows phi = e * O_k + y, e = 0, 1, 2, positions 8 phi + i, shifts
# s_0 - (8 phi + i).  At leading order in u a block from position p to p' has weight |m||m'| |p' - p|^6 times the
# surface dimension in degree s, in total degree (p' - p) + s if p' > p and 6 + (p' - p) + s if p' < p.
#
# (1) koszul: multiplicities t C(7, i) (the leading order in t of the theorem); checks the matrix test.
# (2) residual: the multiplicities r_{phi,i} that remain after the Koszul rows are removed.  At leading order in u,
#     sum_i a_{phi,i} y^i = (G_phi(0)/rk T_e) sum_{k<=6} C(8 phi + k - 1, k) (1 - y)^k, and t_phi is the least
#     integer (of the sign of t) making a + t_phi (-1)^i C(7, i) of the sign of t (-1)^i for i <= 6; for phi = 0,
#     whose higher coefficients vanish at leading order, one Koszul row is kept.  G_phi(0) = lambda_e nu_j on the
#     line-bundle rows (nu = (1, -1, 1)) and +-c_{e,l} on the curve rows, with sum_e c_{e,l} = 0.  Random choices of
#     lambda (positive) and c, both signs of t, several (D, m, v); checks that every forced rank from the lowest
#     degree to 0 is positive and prints the least ratio rho^q / mu^q.
#
# Usage: python3 graft_residual.py
import itertools, random
from math import comb

def norms(D):
    if D % 4 == 3:
        return (D + 1) // 4, (D + 9) // 4, (D + 1) // 4, D + 1
    return D, D + 1, D + 1, 4 * D

def surface_ext(D, m, v):
    Nt, N1p, N1m, N2t = norms(D)
    N = {('1', '-1'): 4, ('1', 't'): N1m, ('1', '-t'): N1p, ('t', '-t'): N2t, ('t', '-1'): N1p, ('-t', '-1'): N1m}
    Nn = {'1': 1, '-1': 1, 't': Nt, '-t': Nt}
    def ext(Y, Z, mm):
        if Y[0] == 'L' and Z[0] == 'L':
            d = Z[1] - Y[1]
            return (d*d*v*v*mm, 0, 0) if d > 0 else ((0, 0, d*d*v*v*mm) if d < 0 else (1, 2, 1))
        if Y[0] == 'L':
            a = Y[1]; dl = mm*Nn[Z[1]] + 1
            return (0, a*v*dl, 0) if a > 0 else (1, 1, 0)
        if Z[0] == 'L':
            r = ext(Z, Y, mm); return (r[2], r[1], r[0])
        if Y[1] == Z[1]:
            return (1, 2, 1)
        return (0, N.get((Y[1], Z[1]), N.get((Z[1], Y[1]))), 0)
    return ext

def pmul(a, b):
    r = [0]*(len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                r[i + j] += x*y
    return r

def objects(k):
    obs = [tuple([('L', j)]*k) for j in range(3)]
    obs += [tuple(('C', a) for a in t) for t in itertools.product(['1', '-1', 't', '-t'], repeat=k)]
    return obs

def rows_of(k):
    return [(e, o) for e in range(3) for o in objects(k)]

def totals(k, D, m, v, mult, rows):
    ext = surface_ext(D, m, v); ms = [m] + [1]*(k - 1); cache = {}
    def blk(o, o2):
        if (o, o2) not in cache:
            p = [1]
            for j in range(k):
                p = pmul(p, list(ext(o[j], o2[j], ms[j])))
            cache[(o, o2)] = p
        return cache[(o, o2)]
    tot = {}; items = list(mult.items())
    for (f, i), x in items:
        for (g, j), y in items:
            d = 8*(g - f) + j - i
            if d == 0:
                continue
            base = d if d > 0 else 6 + d
            w = x*y*abs(d)**6
            for s, h in enumerate(blk(rows[f][1], rows[g][1])):
                if h:
                    tot[base + s] = tot.get(base + s, 0) + w*h
    return tot

def matrix_test(tot):
    lo = min(tot); prev = 0; ok = True; worst = 9.0
    for q in range(lo, 1):
        r = tot.get(q, 0) - prev
        if r <= 0:
            ok = False
        else:
            worst = min(worst, r / tot[q])
        prev = r
    return ok, lo, worst

def alpha(N, i):
    if N == 0:
        return 1 if i == 0 else 0
    return sum(comb(N + k - 1, k)*comb(k, i) for k in range(i, 7))

def residual(k, lam, c1, c2, sign_t):
    rows = rows_of(k); mult = {}
    for f, (e, o) in enumerate(rows):
        if o[0][0] == 'L':
            g = lam[e]*[1, -1, 1][o[0][1]]
        else:
            sgn = 1
            for (_, a) in o:
                if a in ('-1', '-t'):
                    sgn = -sgn
            g = sgn*(c1 if o[0][1] in ('1', '-1') else c2)[e]
        g *= sign_t
        a = [abs(g)*alpha(8*f, i) for i in range(7)] + [0]
        if g == 0:
            r = [0]*8
        elif g > 0 and f > 0:
            r = a
        elif g > 0:
            r = [a[i] + comb(7, i) for i in range(8)]
        else:
            t0 = max(a[i] // comb(7, i) for i in range(8)) + 1
            r = [t0*comb(7, i) - a[i] for i in range(8)]
        for i in range(8):
            if r[i]:
                mult[(f, i)] = r[i]
    return rows, mult

if __name__ == '__main__':
    print('(1) Koszul part, leading order in t')
    for k in [1, 2, 3]:
        rows = rows_of(k); mult = {(f, i): comb(7, i) for f in range(len(rows)) for i in range(8)}
        ok, lo, w = matrix_test(totals(k, 1, 1, 1, mult, rows))
        print(f'  2n = {6 + 2*k}: rows {len(rows)}, lowest degree {lo} '
              f'(formula {k - 1 - 8*(len(rows) - 1)}), passes {ok}, least rho/mu {w:.4f}')
    print('(2) residual pieces, leading order in u')
    random.seed(7)
    for k, trials, grid in [(1, 30, [(1, 1, 1), (2, 1, 1), (3, 2, 1), (7, 1, 2)]), (2, 6, [(1, 1, 1), (3, 1, 1)])]:
        n = fails = 0; worst = 9.0; most = 0
        for _ in range(trials):
            lam = [random.randint(1, 9) for _ in range(3)]
            x = [random.randint(-9, 9) for _ in range(2)]; c1 = [x[0], x[1], -x[0] - x[1]]
            y = [random.randint(-9, 9) for _ in range(2)]; c2 = [y[0], y[1], -y[0] - y[1]]
            if c1 == [0, 0, 0] or c2 == [0, 0, 0]:
                continue
            for st in [1, -1]:
                rows, mult = residual(k, lam, c1, c2, st); most = max(most, len(mult))
                for (D, m, v) in grid:
                    ok, lo, w = matrix_test(totals(k, D, m, v, mult, rows)); n += 1
                    fails += not ok
                    if ok:
                        worst = min(worst, w)
        print(f'  2n = {6 + 2*k}: {n} cases, {fails} fail, up to {most} distinct pieces, least rho/mu {worst:.4f}')
