"""The Koszul complex Hom(K_G (x) L^a, K_G' (x) L^b), K_G = [O(-G) -> O], n = b - a, on the cover and on B:
   p = -1: L^n(-G')  ->  p = 0: L^n  +  L^n(G - G')  ->  p = 1: L^n(G),
   f -> (s_G' f, s_G f),   (g0, g1) -> s_G' g1 - s_G g0.
For n with all three kinds of bundles definite of one sign, the cohomology of each sits in one Dolbeault degree q
(0 for positive, 2 for negative), and Ext is the cohomology of the complex of harmonic spaces (the E1 page)."""
import numpy as np, sys, time
from model import Bundle, mul_rank1
from deck import CURVES, bundle, invariant_basis

def harmonic_map(s, Bin, Bout_expected):
    """Matrix of p(s * .) from the harmonic space of Bin to that of the product bundle (level 0 in, level 0 out)."""
    M = np.zeros((Bout_expected.det, Bin.det), complex)
    for a in range(Bin.det):
        T = np.zeros((Bin.det, 1), complex); T[a, 0] = 1
        B, out = mul_rank1(s, Bin, T, 1)
        if a == 0:
            assert np.allclose(B.N, Bout_expected.N) and np.allclose(B.c1, Bout_expected.c1) and np.allclose(B.c2, Bout_expected.c2)
            perm = [B.cls(K) for K in Bout_expected.reps]
        M[:, a] = out[perm, 0]
    return M

def complex_dims(G, Gp, n, descend=True):
    cm1 = {'L': n, Gp: -1}; c0a = {'L': n}; c0b = {'L': n, G: 1, Gp: -1} if G != Gp else {'L': n}; c1 = {'L': n, G: 1}
    Bm1, B0a, B0b, B1 = (bundle(c) for c in (cm1, c0a, c0b, c1))
    sg = [int(np.sum(B.lam > 0)) for B in (Bm1, B0a, B0b, B1)]
    assert len(set(sg)) == 1 and sg[0] in (0, 2), ('not all definite of one sign', [B.lam for B in (Bm1, B0a, B0b, B1)])
    q = 0 if sg[0] == 2 else 2
    sG, sGp = CURVES[G], CURVES[Gp]
    d0a = harmonic_map(sGp, Bm1, B0a); d0b = harmonic_map(sG, Bm1, B0b)
    e1a = harmonic_map(sGp, B0b, B1); e1b = harmonic_map(sG, B0a, B1)
    D0 = np.vstack([d0a, d0b]); D1 = np.hstack([-e1b, e1a])
    out = {'q': q, 'sizes': (Bm1.det, B0a.det + B0b.det, B1.det), 'D1D0': np.linalg.norm(D1 @ D0) / (np.linalg.norm(D1) * np.linalg.norm(D0))}
    def coh(D0, D1, dims):
        r0 = np.linalg.matrix_rank(D0, tol=1e-8 * max(1, np.abs(D0).max())); r1 = np.linalg.matrix_rank(D1, tol=1e-8 * max(1, np.abs(D1).max()))
        return (dims[0] - r0, dims[1] - r0 - r1, dims[2] - r1)
    out['cover'] = coh(D0, D1, out['sizes'])
    if descend:
        U = [invariant_basis(B, c)[0] for B, c in ((Bm1, cm1), (B0a, c0a), (B0b, c0b), (B1, c1))]
        Um1, U0 = U[0], np.block([[U[1], np.zeros((B0a.det, U[2].shape[1]))], [np.zeros((B0b.det, U[1].shape[1])), U[2]]])
        U1 = U[3]
        D0i = U0.conj().T @ D0 @ Um1; D1i = U1.conj().T @ D1 @ U0
        # check that the maps preserve the invariant subspaces
        out['leak'] = max(np.linalg.norm(D0 @ Um1 - U0 @ D0i), np.linalg.norm(D1 @ U0 - U1 @ D1i))
        out['B'] = coh(D0i, D1i, (Um1.shape[1], U0.shape[1], U1.shape[1]))
    return out

if __name__ == '__main__':
    pairs = [(1, 1), (1, -1), (1, 1j), (1, -1j), (1j, -1), (-1j, 1j), (1j, 1)]
    for n in [int(x) for x in sys.argv[1:]] or [3, -5]:
        for G, Gp in pairs:
            t0 = time.time(); r = complex_dims(G, Gp, n)
            print(f'n={n:4d}  {str(G):>5}->{str(Gp):<5} q={r["q"]}  sizes {r["sizes"]}  |D1 D0| {r["D1D0"]:.0e}  '
                  f'H^(-1,0,1) cover {r["cover"]}  on B {r["B"]}  (leak {r["leak"]:.0e}, {time.time()-t0:.0f}s)', flush=True)
