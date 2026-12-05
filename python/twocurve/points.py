"""m2(F, e) = e(P1) v1 + e(P2) v2: exactly two fall directions c make e -> m2(c.F, e) of rank one (the falls supported at
one intersection point), and the values of the exits at the two points are independent."""
import numpy as np, sys
for tag in sys.argv[1:]:
    M = np.load(f'stamp_m2_{tag}.npy')                     # rows: (fall i, exit j), i = 0, 1, j = 0..5
    nf, ne = 2, M.shape[0] // 2
    U, s, Vh = np.linalg.svd(M.T, full_matrices=False); B = U[:, :2]   # basis of the 2-dim image
    A = [(B.conj().T @ M[i * ne:(i + 1) * ne].T) for i in range(nf)]   # 2 x 6 each
    # roots of the minor on exits (0, 1):  det(A0 + t A1)[:, :2] = 0
    a0, a1 = A[0][:, :2], A[1][:, :2]
    c2 = np.linalg.det(a1); c0 = np.linalg.det(a0); c1 = np.linalg.det(a0 + a1) - c0 - c2
    roots = np.roots([c2, c1, c0])
    for t in roots:
        Mt = A[0] + t * A[1]; sv = np.linalg.svd(Mt, compute_uv=False)
        print(f'surface {tag}: t = {t:.6f}: singular values of e -> m2((F0 + t F1), e): {sv[0]:.3e}, {sv[1]:.1e}')
    E = np.array([np.linalg.svd(A[0] + t * A[1])[2][0] for t in roots])   # the exit functionals at P1, P2
    print(f'surface {tag}: the two exit functionals are independent: singular values {np.round(np.linalg.svd(E, compute_uv=False), 4)}')
