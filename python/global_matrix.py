"""The global matrix of the two-twist target (Proposition m:prop-globalmatrix): the 32 twisted threefolds and the 8 line
bundles of the second arrangement, unglued, each at its position s_i in the complex. Entry (i,j) is the Poincare
polynomial of Ext^* from E_i to E_j on A0 = B1 x B2 x B3, by Kunneth over the surfaces; the block Ext^m(E_i, E_j) lies
in the total degree m + s_j - s_i. Checks Serre duality G(t) = t^6 G(1/t)^T, chi = -114 by blocks, and
prints the Ext dimensions of the direct sum."""
import itertools, sympy as sp
t = sp.symbols('t')
U = [1, 1j, -1, -1j]
def idx(u): return min(range(4), key=lambda a: abs(U[a]-u))
G = [z for z in itertools.product(U, repeat=3) if abs((z[0]*z[1]*z[2]).imag) < 1e-9]
T0 = [z for z in G if all(abs(u.imag) < 1e-9 for u in z)]
def c(z): return 0 if (z[0]*z[1]*z[2]).real > 0 else 1
k, kp = -1, 18
pieces = []                                   # (kind, data, position)
for z in T0: pieces.append(('Z', (tuple(idx(u) for u in z), k), 2 + c(z)))
for z in G:
    if z not in T0: pieces.append(('Z', (tuple(idx(u) for u in z), kp), 4 + c(z)))
for lam, s in zip((0, 1, 2, 4, 10, 12, 13, 15), (0, 1, 1, 2, 2, 3, 3, 4)): pieces.append(('L', lam, s))
INT = {0: 0, 1: 2, 2: 4, 3: 2}                 # Gamma(zeta).Gamma(zeta') by index difference
def surf(X, Y, cc):
    """Ext Poincare polynomial on one surface from X to Y."""
    if X[0] == 'L' and Y[0] == 'L':
        n = Y[1] - X[1]; return n*n if n > 0 else (n*n*t**2 if n < 0 else (1+t)**2)
    if X[0] == 'L':
        n = Y[1][1] - X[1]; return 2*n if n > 0 else (2*(-n)*t if n < 0 else 1+t)
    if Y[0] == 'L':
        return sp.expand(t**2 * sp.sympify(surf(Y, X, cc)).subs(t, 1/t))      # Serre duality on the surface
    a, b = X[1][0][cc], Y[1][0][cc]
    if a != b: return INT[(b - a) % 4] * t
    n = Y[1][1] - X[1][1]; return 2*n*(1+t) if n > 0 else (2*(-n)*(t+t**2) if n < 0 else (1+t)**2)
N = len(pieces)
Gm = sp.zeros(N, N)
for i, X in enumerate(pieces):
    for j, Y in enumerate(pieces):
        Gm[i, j] = sp.expand(t**(Y[2] - X[2]) * surf(X, Y, 0) * surf(X, Y, 1) * surf(X, Y, 2))
# Serre duality (Bhattacharjee reciprocal) on A0: G*(t) = t^6 G(1/t)^T
Gstar = (Gm.subs(t, 1/t) * t**6).T.applyfunc(sp.expand)
print('pieces:', N, ' reciprocal equals global matrix:', all(sp.simplify(Gstar[i, j] - Gm[i, j]) == 0 for i in range(N) for j in range(N)))
tot = sp.expand(sum(Gm))
chi = tot.subs(t, -1)
print('chi = sum of all entries at t = -1:', chi)
poly = sp.Poly(sp.expand(tot * t**12), t)
co = {d - 12: v for (d,), v in poly.terms()}
print('dim Ext^k of the unglued direct sum:', {kk: co[kk] for kk in sorted(co)})
blocks = {}
for i, X in enumerate(pieces):
    for j, Y in enumerate(pieces):
        key = X[0] + Y[0]; blocks[key] = blocks.get(key, 0) + Gm[i, j].subs(t, -1)
print('chi by block type:', blocks)
