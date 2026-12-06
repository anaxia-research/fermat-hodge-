"""Analytic step 1, first piece: the unit automorphism J = [i] of E0 = C/Z[i] on level-0 sections of degree d.
(J f)(z) = e^{-pi d z^2} f(i z) preserves the space of degree-d theta functions (holomorphic gauge) and is exactly
multiplicative: J(fg) = Jf Jg.  This script finds its matrix on the Zak basis, checks unitarity, multiplicativity
against hol_table, and reports the J-characters (eigenvalue multiplicities) of H^0(d) and of the stored class spaces."""
import sys, numpy as np
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from zak1d import eval_level, hol_from_values, hol_table
def Jmat(d):
    M = np.zeros((d, d), complex); res = 0
    for c in range(d):
        f = lambda z, c=c: np.exp(-np.pi * d * z * z) * eval_level(d, np.eye(d)[c], 1j * z)
        co, r = hol_from_values(d, f, npts=8 * d + 20); M[:, c] = co; res = max(res, r)
    return M, res
def chars(M, V=None):
    if V is not None:
        Q, _ = np.linalg.qr(V); A = Q.conj().T @ M @ Q
        leak = np.linalg.norm(M @ Q - Q @ A) / np.linalg.norm(M @ Q)
    else: A, leak = M, 0.0
    ev = np.linalg.eigvals(A); out = {}
    for lab, z in (('1', 1), ('i', 1j), ('-1', -1), ('-i', -1j)): out[lab] = int(np.sum(np.abs(ev - z) < 1e-6))
    return out, leak
if __name__ == '__main__':
    J = {}
    for d in range(1, 9):
        J[d], r = Jmat(d)
        F = np.array([[np.exp(2j * np.pi * a * b / d) for b in range(d)] for a in range(d)]) / np.sqrt(d)
        mult = {'1': d // 4 + 1, 'i': (d + 1) // 4, '-1': (d + 2) // 4, '-i': (d - 1) // 4}
        print('d=%d  fit %.1e  unitary %.1e  J^4=1 %.1e  |J - inverse DFT| %.1e  chars %s  formula %s' % (d, r,
              np.linalg.norm(J[d].conj().T @ J[d] - np.eye(d)), np.linalg.norm(np.linalg.matrix_power(J[d], 4) - np.eye(d)),
              np.linalg.norm(J[d] - F), chars(J[d])[0], 'ok' if chars(J[d])[0] == mult else mult))
    for d1, d2 in ((1, 1), (2, 2), (1, 3), (2, 4), (3, 5)):
        T = hol_table(d1, d2); L = np.einsum('abc,ax,by->xyc', T, J[d1], J[d2]); R = np.einsum('abc,zc->abz', T, J[d1 + d2])
        print('multiplicative %d x %d -> %d: %.1e' % (d1, d2, d1 + d2, np.linalg.norm(L - R) / np.linalg.norm(R)))
    np.savez('Jmats.npz', **{'J%d' % d: J[d] for d in J})
    P = np.load('pieces.npz')
    for name, V, d in (('C1 (entry/exit, H^0(6))', P['C1'], 6), ('W4 (step complement, H^0(4))', P['W4'], 4), ('cg4 (g4, H^0(4))', P['cg4'][:, None], 4)):
        c, leak = chars(J[d], V); print('%-30s J-invariant subspace: leak %.1e  chars %s' % (name, leak, c))
