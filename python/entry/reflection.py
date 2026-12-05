"""The reflection rule of Proposition m:prop-b3factor(iii)-(iv).  iota1: xi1 -> -xi1 (in the flat coordinates
(z1, z2) -> (-z2, -z1)) acts on Zak classes of the first factor by c -> -c.  Run after b3factor.py (reads pieces.npz):
  * the class spaces of entry, exit, fall and step are iota1-even;
  * on the deck-invariant H^0(L^15) (225) the map Theta -> V vanishes on the even part (120) and has rank 28 on the
    odd part (105); the odd parts of H^0(L^n), n = 1, 2, 3, 8, 15, have dimensions n(n-1)/2;
  * s_P s_Q spans the odd part of H^0(L^2)."""
import numpy as np, sys
import os as _os; _H = _os.path.dirname(_os.path.abspath(__file__)); sys.path.insert(0, _os.path.join(_H, '..', 'twocurve'))
import deck
from zak1d import trans1
P = np.load('pieces.npz'); Al, Be, Ga, De = P['Al'], P['Be'], P['Ga'], P['De']
C1, K1, K2, W4, cg4 = P['C1'], P['K1'], P['K2'], P['W4'], P['cg4']
def Pi(d):
    M = np.zeros((d, d))
    for c in range(d): M[(-c) % d, c] = 1
    return M
for name, Q, d in (('entry s1 / exit u1 (C1 in H^0(6))', C1, 6), ('fall k1 (ker in H^1(-38))', K1, 38),
                   ('fall k2 (ker in H^1(-42))', K2, 42), ('step phi (H^0(4) minus g4)', W4, 4)):
    print('%-36s iota1 eigenvalues %s' % (name, np.round(np.linalg.eigvals(Q.conj().T @ Pi(d) @ Q).real, 9)))
print('g4 is iota1-odd: %s' % np.allclose(Pi(4) @ cg4, -cg4))
def invb(n):
    d = 2 * n; ops = []
    for lam, al in zip((deck.L1, deck.L2), deck.alpha({'L': n})):
        ops.append(np.kron(trans1(d, lam[0].real, lam[0].imag), trans1(d, lam[1].real, lam[1].imag)) / al)
    Pr = (np.eye(d * d) + ops[0]) @ (np.eye(d * d) + ops[1]) / 4; u, s, _ = np.linalg.svd(Pr); return u[:, s > 0.5]
for n in (1, 2, 3, 8, 15):
    U = invb(n); I1 = U.conj().T @ np.kron(Pi(2 * n), np.eye(2 * n)) @ U; ev = np.linalg.eigvalsh((I1 + I1.conj().T) / 2)
    print('H^0(L^%d) on B3: dim %3d = %3d even + %3d odd' % (n, U.shape[1], np.sum(ev > 0), np.sum(ev < 0)))
    if n == 2:
        odd = U @ np.linalg.eigh((I1 + I1.conj().T) / 2)[1][:, ev < 0]; sPQ = np.outer(cg4, cg4).ravel()
        print('   s_P s_Q in the odd line: residual %.1e' % (np.linalg.norm(sPQ - odd @ (odd.conj().T @ sPQ)) / np.linalg.norm(sPQ)))
    if n == 15:
        cols = []
        for i in range(U.shape[1]):
            T = U[:, i].reshape(30, 30)
            cols.append((-np.einsum('ab,saukj,tbvlw->stuvklwj', T, Al, Ga, optimize=True) + np.einsum('ab,saukj,tbvlw->stuvklwj', T, Be, De, optimize=True)).ravel())
        M = np.array(cols).T; s0 = np.linalg.svd(M, compute_uv=False)[0]
        w, v = np.linalg.eigh((I1 + I1.conj().T) / 2)
        for sg in (1, -1):
            sv = np.linalg.svd(M @ v[:, np.abs(w - sg) < 1e-8], compute_uv=False)
            print('   Theta -> V on the %s part: rank %d, largest singular value %.3e' % ('even' if sg > 0 else 'odd', int(np.sum(sv > 1e-9 * s0)), sv[0]))
