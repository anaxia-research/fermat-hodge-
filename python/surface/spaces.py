import numpy as np
from surface import *

def inv_basis(N1, N2, m, J1=1, J2=1):
    B = deck_projector(N1, N2, m, J1, J2)
    return [B[:, i].reshape(abs(N1), J1, abs(N2), J2) for i in range(B.shape[1])]

def span(vecs):
    M = np.array([v.reshape(-1) for v in vecs]).T
    return M

def orth_complement(sub, full):
    """Orthonormal basis of the orthogonal complement of span(sub) inside span(full) (columns = vectors)."""
    Qf, _ = np.linalg.qr(full)
    if sub.shape[1] == 0:
        return Qf
    Qs, R = np.linalg.qr(sub)
    r = np.sum(np.abs(np.diag(R)) > 1e-10)
    Qs = Qs[:, :r]
    X = Qf - Qs @ (Qs.conj().T @ Qf)
    U, S, _ = np.linalg.svd(X, full_matrices=False)
    k = Qf.shape[1] - r
    return U[:, :k]

TH = theta_tensor(); S = s_gamma()

def entry_space():
    """H^0(B, L(Gamma)) (levels (6,2), m = 1) and the line s*theta in it."""
    G = inv_basis(6, 2, 1)
    st = mul_first(S, 4, TH, (2, 2), 1)
    return G, st

def V_chain(nmax, nmin=3):
    """Theta-stable complements V_n of s H^0(L^n(-Gamma)) in H^0(L^n), n = nmin..nmax (levels (2n, 2n))."""
    V = {}
    for n in range(nmin, nmax + 1):
        full = span(inv_basis(2 * n, 2 * n, 0))
        sub_s = span([mul_first(S, 4, g, (2 * n - 4, 2 * n), 1) for g in inv_basis(2 * n - 4, 2 * n, -1)])
        if n == nmin:
            V[n] = orth_complement(sub_s, full)
        else:
            prev = [V[n - 1][:, i].reshape(2 * n - 2, 1, 2 * n - 2, 1) for i in range(V[n - 1].shape[1])]
            tv = span([mul(TH, (2, 2), v, (2 * n - 2, 2 * n - 2)) for v in prev])
            both = np.hstack([tv, sub_s])
            W = orth_complement(both, full)
            V[n] = np.hstack([tv, W])
        # checks: dimension 2n and V_n + s H^0 = H^0
        assert V[n].shape[1] == 2 * n, (n, V[n].shape)
        assert np.linalg.matrix_rank(np.hstack([V[n], sub_s]), 1e-9) == full.shape[1]
    return V

def fall_kernel(kk, kp):
    """K = ker(s: H^2(L^{k-k'}(-Gamma)) -> H^2(L^{k-k'})) on B: harmonic (0,2)-forms, levels (2n-4, 2n), n = k-k' < 0."""
    n = kk - kp
    Hm = inv_basis(2 * n - 4, 2 * n, -1)                        # ground states of L^n(-Gamma)
    Hn = span(inv_basis(2 * n, 2 * n, 0))
    img = np.array([mul_first(S, 4, h, (2 * n - 4, 2 * n), 1).reshape(-1) for h in Hm]).T   # level-0 part of s*h
    A = Hn.conj().T @ img
    _, sv, Vh = np.linalg.svd(A)
    r = np.sum(sv > 1e-9 * sv[0])
    Kc = Vh[r:].conj().T                                         # kernel coordinates
    Hmat = span(Hm)
    return Hmat @ Kc, (2 * n - 4, 2 * n)
