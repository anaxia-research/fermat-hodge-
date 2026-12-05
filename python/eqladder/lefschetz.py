"""Equivariant Euler characteristics on B = E0 x E0 under mu_4 (u acting on both coordinates), by the holomorphic
Lefschetz formula with isolated fixed points:  chi_u(X, Y) = sum_{x in B^u} conj(phi_X(x)) phi_Y(x) / (1 - u)^2,
phi_{L^n}(x) = tau_x^n,  phi_{O_Gamma (x) L^n}(x) = (1 - u) tau_x^n for x in Gamma (Koszul linearisation), 0 otherwise.
tau_x = tau_1(x_1) tau_1(x_2) is the character of L = O(p) x O(p) at a fixed point (theta invariant):
u = i: tau_1(0) = 1, tau_1(p) = -i;  u = -1: tau_1 = 1 at 0, 1/2, i/2 and -1 at p.  u = 1: ordinary Euler forms."""
import numpy as np, itertools
U4 = [1, 1j, -1, -1j]
def e0pts(u):
    """Fixed points of u on E0 as (a, b) meaning (a + b i)/2, with tau_1."""
    if u == 1j:  return [((0, 0), 1), ((1, 1), -1j)]
    if u == -1j: return [((0, 0), 1), ((1, 1), 1j)]
    if u == -1:  return [((0, 0), 1), ((1, 0), 1), ((0, 1), 1), ((1, 1), -1)]
def on_curve(z, w, zeta):
    val = (z[0] + 1j * z[1]) / 2 + zeta * (w[0] + 1j * w[1]) / 2
    return abs(val.real - round(val.real)) < 1e-9 and abs(val.imag - round(val.imag)) < 1e-9
INT = {0: 0, 1: 2, 2: 4, 3: 2}
def chi_plain(X, Y):
    if X[0] == 'L' and Y[0] == 'L': return (Y[1] - X[1]) ** 2
    if X[0] == 'L': return 2 * (Y[2] - X[1])
    if Y[0] == 'L': return 2 * (X[2] - Y[1])
    return -INT[(Y[1] - X[1]) % 4]
def phi(X, x, tau, u):
    if X[0] == 'L': return tau ** X[1]
    z, w = x
    return (1 - u) * tau ** X[2] if on_curve(z, w, U4[X[1]]) else 0
def chi_u(X, Y, u):
    """X, Y: ('L', n) or ('G', index of zeta in U4, n)."""
    if u == 1: return chi_plain(X, Y)
    tot = 0
    for (z, t1), (w, t2) in itertools.product(e0pts(u), repeat=2):
        tau = t1 * t2
        tot += np.conj(phi(X, (z, w), tau, u)) * phi(Y, (z, w), tau, u)
    return tot / (1 - u) ** 2
def traces_to_mult(tr):
    """multiplicities of u^0..u^3 from the traces of u = 1, i, -1, -i (alternating sums allowed)."""
    return [np.round(sum(tr[k] * np.conj(U4[k]) ** a for k in range(4)) / 4, 10) for a in range(4)]
if __name__ == '__main__':
    # checks against the computed characters (Proposition m:prop-frequencies, Theorem m:thm-magic)
    for n, m in ((1, (1, 0, 0, 0)), (2, (2, 0, 2, 0)), (3, (2, 2, 3, 2)), (4, (5, 4, 5, 2))):
        tr = [chi_u(('L', 0), ('L', n), u) for u in U4]
        print(f'H0(L^{n}):', traces_to_mult(tr), ' computed', m)
    for z in range(4):
        tr = [chi_u(('L', 5), ('G', z, 8), u) for u in U4]
        print(f'exits into Gamma({U4[z]}):', traces_to_mult(tr), ' computed (2, 1, 2, 1)')
    for n, m in ((1, (0, 1, 0, 1)), (2, (1, 1, 0, 2)), (3, (1, 2, 1, 2))):
        tr = [-chi_u(('G', 0, -1), ('L', -1 + n), u) for u in U4]       # Ext^1 only: minus the Euler characteristic
        print(f'entries gap {n}:', traces_to_mult(tr), ' computed', m)
    for (a, b, m) in ((1, 0, (0, 1, 0, 1)), (2, 0, (0, 2, 0, 2))):
        tr = [-chi_u(('G', a, 18), ('G', b, 11), u) for u in U4]          # falls n = -7, Ext^1 only
        print(f'falls index difference {(b - a) % 4}:', traces_to_mult(tr), ' computed', m)
    # the magic matrix at t = -1: d(-1), r(-1), o(-1) by character
    for (a, b, name) in ((0, 0, 'equal'), (0, 1, 'ratio i'), (0, 2, 'opposite')):
        tr = [chi_u(('G', a, 0), ('G', b, 0), u) for u in U4]
        print(f'Ext(O_G, O_G\') {name}: alternating multiplicities', traces_to_mult(tr))
