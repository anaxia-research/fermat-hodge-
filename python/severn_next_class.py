"""The next discriminant class after Severn's: m = 7 over Q(i) (and the budget for m = 5 over Q(sqrt(-3))).

Lemma lem:sev-local: at a prime p inert in K, with a G-stable lattice F unimodular at p and no nonzero vector of F/pF
fixed by G, the local symbol of d(S) at p is the parity of sum_j ell_p(g_j), ell_p(g) the p-length of the torsion of
F/(1-g)F, and ell_p(g) = 0 unless g has an eigenvalue of p-power order.  This program checks the finite facts behind
Proposition (Severn's covers do not reach the class [-7]) of the companion paper:
 1. Phi_7 is irreducible over Q(i) (degree 6) and Phi_28 has degree 12: an element of <W, i> on Q(i)^n with an
    eigenvalue of order 7 has codimension >= 6, and i^a w with such an eigenvalue needs n >= 12.
 2. On the root lattices of type A_n (7 not dividing n+1), D_n, E_7, E_8 and on Z^n (type B_n), every element of order 7
    of the Weyl group has ell_7 = 0 (Smith normal form of 1 - g); the lattice A_6, of discriminant 7, has ell_7 = 1.
    For a permutation lattice this is the general fact that F/(1-g)F is free for every permutation g.
 3. A_6 admits no datum of Lemma lem:sev-shape: the eigenvalue i of an element of S_7 on its reflection representation
    has multiplicity at most one, so the two points outside +-W have codimension >= 5 each.
 2b. The same for the prime 5 and the elements of order 5 (for the class -5 over Q(sqrt(-3))).
 4. Budget for m = 5 over Q(sqrt(-3)): Phi_5 is irreducible over Q(sqrt(-3)) (degree 4); with sum_j c(g_j) = 2d + 6 and
    r >= 12 an element with an eigenvalue of order 5 fits only when d >= 5 (G_32, d = 4, does not; G_33, G_34 do).
Output: severn_next_class.json."""
import json, itertools, numpy as np, sympy as sp
from sympy.matrices.normalforms import smith_normal_form
x = sp.symbols('x'); res = {}
# 1
res['Phi7_over_Qi_factor_degrees'] = [int(sp.degree(f, x)) for f, _ in sp.factor_list(sp.cyclotomic_poly(7, x), extension=sp.I)[1]]
res['phi_28'] = int(sp.totient(28)); res['phi_44'] = int(sp.totient(44))
res['Phi5_over_Qsqrt-3_factor_degrees'] = [int(sp.degree(f, x)) for f, _ in sp.factor_list(sp.cyclotomic_poly(5, x), extension=sp.sqrt(-3))[1]]
# 2
def cartan(t, n):
    C = 2 * np.eye(n, dtype=int)
    if t == 'A':
        for i in range(n - 1): C[i, i + 1] = C[i + 1, i] = -1
    elif t == 'D':
        for i in range(n - 2): C[i, i + 1] = C[i + 1, i] = -1
        C[n - 3, n - 1] = C[n - 1, n - 3] = -1
    elif t == 'E':
        for a, b in [(0, 2), (2, 3), (3, 4), (4, 5), (5, 6), (6, 7), (1, 3)]:
            if a < n and b < n: C[a, b] = C[b, a] = -1
    return C
def refl(C, i):
    n = len(C); M = np.eye(n, dtype=int)
    for j in range(n): M[i, j] -= C[j, i]
    return M
def order(M, cap=400):
    X = M.copy(); I = np.eye(len(M), dtype=int)
    for k in range(1, cap + 1):
        if (X == I).all(): return k
        X = X @ M
    return None
def ell(Mg, p):
    n = len(Mg); S = smith_normal_form(sp.Matrix(np.eye(n, dtype=int) - Mg), domain=sp.ZZ)
    return int(sum(sp.multiplicity(p, abs(S[k, k])) for k in range(n) if abs(S[k, k]) not in (0, 1)))
def p_elements(gens, p, tries, rng):
    """elements of order p (p-parts of random words), one per characteristic polynomial"""
    n = len(gens[0]); found = {}
    for _ in range(tries):
        w = np.eye(n, dtype=int)
        for _ in range(rng.integers(1, 4 * n)): w = w @ gens[rng.integers(len(gens))]
        o = order(w)
        if o is None or o % p: continue
        g = np.linalg.matrix_power(w, o // p)
        key = str(sp.factor(sp.Matrix(g).charpoly(x).as_expr()))
        found.setdefault(key, g)
    return found
rng = np.random.default_rng(7); res['ell7'] = {}
for (t, n) in [('A', 6), ('A', 7), ('A', 8), ('A', 9), ('A', 10), ('A', 11), ('D', 7), ('D', 8), ('D', 9), ('E', 7), ('E', 8)]:
    C = cartan(t, n); gens = [refl(C, i) for i in range(n)]
    els = p_elements(gens, 7, 6000, rng)
    res['ell7']['%s%d (disc %d)' % (t, n, int(round(np.linalg.det(C))))] = {k: ell(g, 7) for k, g in els.items()}
for n in (7, 8, 9, 10):                      # type B_n on Z^n: signed permutations
    gens = []
    for i in range(n - 1):
        P = np.eye(n, dtype=int); P[[i, i + 1]] = P[[i + 1, i]]; gens.append(P)
    S = np.eye(n, dtype=int); S[0, 0] = -1; gens.append(S)
    els = p_elements(gens, 7, 4000, rng)
    res['ell7']['B%d on Z^%d' % (n, n)] = {k: ell(g, 7) for k, g in els.items()}
# 2b: ell_5 for the elements of order 5 of the Weyl groups (the prime 5 is inert in Q(sqrt(-3)))
res['ell5'] = {}
for (t, n) in [('A', 4), ('A', 5), ('A', 6), ('A', 7), ('A', 8), ('D', 5), ('D', 6), ('D', 7), ('D', 8), ('E', 6), ('E', 7), ('E', 8)]:
    C = cartan(t, n); gens = [refl(C, i) for i in range(n)]
    els = p_elements(gens, 5, 8000, rng)
    res['ell5']['%s%d (disc %d)' % (t, n, int(round(np.linalg.det(C))))] = {k: ell(g, 5) for k, g in els.items()}
# 3: multiplicity of the eigenvalue i of elements of S_7 on the 6-dimensional reflection representation
def parts(n, m=None):
    if n == 0: yield (); return
    m = n if m is None else m
    for k in range(min(n, m), 0, -1):
        for q in parts(n - k, k): yield (k,) + q
mult_i = {str(c): sum(1 for l in c if l % 4 == 0) for c in parts(7)}
res['A6_max_multiplicity_of_i'] = max(mult_i.values())
res['A6_min_codim_outside'] = 6 - res['A6_max_multiplicity_of_i']
res['A6_budget'] = dict(needed_at_least=2 * res['A6_min_codim_outside'] + 10, available=2 * 6 + 6)
# 4: budget sum c = 2d + 6, r >= 12, one element with c >= 4 (order 5 over Q(sqrt(-3)))
res['m5_budget'] = {name: dict(d=d, available=2 * d + 6, needed_at_least=4 + 11, fits=(4 + 11 <= 2 * d + 6))
                    for name, d in (('G32', 4), ('G33', 5), ('G34', 6))}
print(json.dumps(res, indent=1))
json.dump(res, open('severn_next_class.json', 'w'), indent=1)
