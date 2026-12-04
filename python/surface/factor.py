"""The surface factor  Phi(entry, exit, fall) = p( (entry theta^d) . h(exit . fall) )  on a surface where the two
threefold pieces share the curve Gamma (Proposition m:prop-oneterm(ii), the surface carrying one homotopy on the
innermost edge).  Twists k = -1, k' = 18, d = 12.  With the Kunneth retraction on Hom(L^d, O_Gamma (x) L^k)
(first factor normal to Gamma, second along it), the B-part of h(W) is  f = sum h1(s . p1 x) (x) h2 y  for
W_A = eta F = sum x (x) y, and p at the root restricts to Gamma and averages: Phi = < (f G')|_Gamma >.
"""
import numpy as np, sys
from math import pi, sqrt
from landau1d import product, homotopy, psi_table
from surface import theta_tensor, s_gamma, mul, C
from spaces import entry_space, V_chain, fall_kernel

def ev0(n, J, qrange=40):
    m = abs(n); out = np.zeros((m, J))
    for a in range(m):
        for q in range(-qrange, qrange + 1):
            t = (a + m * q) / n
            if pi * m * t * t > 80: continue
            out[a] += psi_table(J, m, t)
    return out

def surface_factor(kk=-1, kp=18, d=12, J=30):
    TH, S = theta_tensor(), s_gamma()
    Gs, st = entry_space()
    V = V_chain(kp - d)
    Fb = V[kp - d]                                   # exits: columns, levels (2(k'-d), 2(k'-d))
    K, NK = fall_kernel(kk, kp)                      # falls: columns, levels (2n-4, 2n), n = k - k'
    nF = 2 * (kp - d)
    nA = (NK[0] + nF, NK[1] + nF)                    # levels of W_A: L^{k-d}(-Gamma)
    nB = (nA[0] + 4, nA[1])                          # L^{k-d}
    # entries times theta^d, evaluated on Gamma (first factor at 0)
    Gp = []
    for g in Gs:
        T, N = g, (6, 2)
        for _ in range(d):
            T = mul(TH, (2, 2), T, N); N = (N[0] + 2, N[1] + 2)
        Gp.append(T)
    e1 = ev0(N[0], 1)[:, 0]                          # values at eta1 = 0 of the level-0 basis of the first factor
    g1 = [np.einsum('a,ab->b', e1, T[:, 0, :, 0]) for T in Gp]     # second-factor sections of level N[1]
    # W_A = eta F: first factor level 0 of nA[0], second factor level 1 of nA[1]
    C1 = C(NK[0], 1, nF, 1, 1)[:, 0, :, 0, :, 0]                 # [a1, b1, A1]
    C2 = C(NK[1], 1, nF, 1, 2)[:, 0, :, 0, :, 1]                 # [a2, b2, A2] level-1 coefficient
    Kt = K.reshape(abs(NK[0]), abs(NK[1]), -1)
    Ft = Fb.reshape(nF, nF, -1)
    WA = np.einsum('ace,bdf,abA,cdB->ABef', Kt, Ft, C1, C2)      # [A1, A2, eta, F]
    Y = WA * (1j / sqrt(pi * abs(nA[1])))                         # h2: level 1 -> level 0 on the second factor
    # first factor: s * e_{A1} (level nA[0], level 0) -> level nB[0], J levels; then h1; then value at 0
    Cs = C(4, 1, nA[0], 1, J)[:, 0, :, 0, :, :]                  # [s index, A1, B1, J]
    sv = s_gamma()[:, 0]
    SE = np.einsum('s,sABj->ABj', sv, Cs)                         # [A1, B1, J]
    H1 = homotopy(nB[0], J)
    HSE = np.einsum('ABj,kj->ABk', SE, H1)                        # functions, levels J
    evB = ev0(nB[0], J)                                           # [B1, J]
    f1 = np.einsum('ABk,Bk->A', HSE, evB)                         # value at 0 of h1(s e_{A1})
    # pairing on the second factor: f2 index A2 (level nB[1] = nA[1] < 0) with g index -A2 (level -nA[1])
    m2 = abs(nA[1])
    Phi = np.zeros((len(Gs), Fb.shape[1], K.shape[1]), complex)
    for gi, g in enumerate(g1):
        gneg = np.array([g[(-A2) % m2] for A2 in range(m2)])
        Phi[gi] = -np.einsum('A,ABef,B->fe', f1, Y, gneg)     # h = h0 - h0 delta h0 (Dh + hD = 1 - ip)
    # the line s*theta pairs to zero (it vanishes on Gamma): use it to check
    Gm = np.array([g.reshape(-1) for g in Gs]).T
    c = np.linalg.lstsq(Gm, st.reshape(-1), rcond=None)[0]
    return Phi, c

if __name__ == '__main__':
    for J in (16, 24):
        Phi, c = surface_factor(J=J)
        on_st = np.einsum('g,gfe->fe', c, Phi)
        sv = np.linalg.svd(Phi.reshape(Phi.shape[0], -1), compute_uv=False)
        print(f'J={J:2d}  |Phi| = {np.linalg.norm(Phi):.12e}  on s*theta: {np.linalg.norm(on_st):.1e}  '
              f'singular values in the entry slot: {np.round(sv, 10)}')

    def ranks(T, tol=1e-9):
        out = []
        for ax in range(3):
            M = np.moveaxis(T, ax, 0).reshape(T.shape[ax], -1)
            sv = np.linalg.svd(M, compute_uv=False)
            out.append(int(np.sum(sv > tol * sv[0])))
        return out
    print('ranks of the unfoldings (entry, exit, fall):', ranks(Phi), ' of', Phi.shape, '(entry classes: 2)')
    np.save('phi_k-1_kp18_d12.npy', Phi)
