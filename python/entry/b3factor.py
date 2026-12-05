"""The surface-3 factor of the surviving term
        p( h3( x1 . x2 x3 x4 x5 . h3(x6 x7) ) . x8 )
on the path P -> L^0 -> L^1 -> L^4 -> L^12 -> L^15 -> R -> Q -> P with zeta_P = (1,1,1), zeta_Q = (1,1,-1),
zeta_R = (i,i,1), twists k = -1, k' = 18, step of block degrees (1,0,1), based at P with p_eps.
On B3 the curves are Gamma_P = Gamma_R = Gamma(1) = {g4(xi1) = 0}, Gamma_Q = Gamma(-1) = {g4(xi2) = 0}; every bundle
is diagonal in xi, so every complex is a tensor product of one-dimensional ones on the cover E0 x E0 (zak1d.py).

With the Kunneth homotopy h = h1 (x) 1 + i1 p1 (x) h2 on each surface the factor reduces to
   V_j = chi(c_j) sum_{a,b} Theta[a,b] ( - alpha_j(s1 phi_a; u1, k1) gamma(s2 phi_b; u2, k2; w)
                                        + beta_j(s1 phi_a; u1, k1) delta(s2 phi_b; u2, k2; w) ),
   alpha_j(A; u1,k1) = h1(A . p1(u1 k1))(c_j),      beta_j(A; u1,k1) = p1(A . h1(u1 k1))(c_j),
   gamma(B; u2,k2; w) = mean(B . h2(u2 k2) . w),     delta(B; u2,k2; w) = mean(h2(B u2 k2) . w),
for the entry sigma = s1 (x) s2, the staircase Theta = x2 x3 x4 x5 = sum Theta[a,b] phi_a (x) phi_b, the exit
e = u1 (x) u2, the fall eta = k1 (x) k2 and the step x8 with (-1 -> 0) component chi (x) w; c_j are the four lines
of Gamma_P on the cover and V_j the value of p_eps (an element of H^0(N_Gamma_P)) on the line xi1 = c_j."""
import numpy as np, sys, time, json
from math import pi, sqrt
import os as _os; _H = _os.path.dirname(_os.path.abspath(__file__)); sys.path.insert(0, _os.path.join(_H, '..', 'twocurve'))
import deck
from zak1d import *

t0 = time.time()
def log(*a): print('[%6.1fs]' % (time.time() - t0), *a, flush=True)
E = lambda n, i: np.eye(n)[i]
import os
DT = 1 / float(os.environ.get('NDT', 512))
TM = float(os.environ.get('TMX', 3)); TL = np.arange(-TM, TM + 1e-12, DT)          # grid for the localized profiles (degrees -32, -36)
TG = np.arange(-9, 9 + 1e-12, DT)          # wide grid (degrees 4, -4)
PTS = [0j, 0.5 + 0j, 0.5j, 0.5 + 0.5j]     # the zeros of g4: lines of Gamma(1) (in xi1), of Gamma(-1) (in xi2)

# ---------------------------------------------------------------- data on the cover
cg4 = np.array(deck.cg4, complex)
g4c, res = hol_from_values(4, lambda v: deck.T1.g4(v)); assert res < 1e-10 and np.allclose(g4c, cg4)
assert max(abs(eval_level(4, cg4, p)) for p in PTS) < 1e-9 * np.max(np.abs(cg4))
M = {}
def table(a, b):
    if (a, b) not in M: M[(a, b)] = hol_table(a, b)
    return M[(a, b)]
# theta_L on the cover in H^0(2) (x) H^0(2), unit norm
rng = np.random.default_rng(5)
pts = [rng.uniform(0, 1, 2) + 1j * rng.uniform(0, 1, 2) for _ in range(40)]
Amat = np.array([[eval_level(2, E(2, a), p[0]) * eval_level(2, E(2, b), p[1]) for a in range(2) for b in range(2)] for p in pts])
y = np.array([deck.theta_L(p) for p in pts]); th, *_ = np.linalg.lstsq(Amat, y, rcond=None)
log('theta_L fit residual %.1e' % (np.linalg.norm(Amat @ th - y) / np.linalg.norm(y)))
th = th.reshape(2, 2); th /= np.linalg.norm(th)
Theta = th.copy()
NPOW = 15 if (len(sys.argv) < 2 or sys.argv[1] != 'odd') else 13
for n in range(1, NPOW):
    T2 = table(2, 2 * n); Theta = np.einsum('ab,cd,ace,bdf->ef', th, Theta, T2, T2)
if NPOW == 13:                                   # the reflection-odd staircase theta_L^13 s_P s_Q (s_P s_Q spans the odd part of H^0(L^2))
    sPQ = np.outer(cg4, cg4); sPQ /= np.linalg.norm(sPQ); T4 = table(26, 4)
    for lam, al in zip((deck.L1, deck.L2), deck.alpha({'L': 2})):
        Tl = np.kron(trans1(4, lam[0].real, lam[0].imag), trans1(4, lam[1].real, lam[1].imag)) / al
        log('s_P s_Q invariant under the deck group (bundle L^2): %.1e' % np.linalg.norm(Tl @ sPQ.ravel() - sPQ.ravel()))
    Theta = np.einsum('ab,cd,ace,bdf->ef', Theta, sPQ, T4, T4)
TAG = 'odd' if NPOW == 13 else 'theta15'
log('Theta = theta_L^15 in H^0(30) (x) H^0(30): norm %.6e, rank %d' % (np.linalg.norm(Theta), np.linalg.matrix_rank(Theta, 1e-10 * np.linalg.norm(Theta))))

def complement_of_g4(d):
    """Orthonormal basis of H^0(d) minus g4 H^0(d-4)."""
    img = cg4[:, None] if d == 4 else np.einsum('a,abc->bc', cg4, table(4, d - 4)).T          # columns: g4 phi_b
    q, _ = np.linalg.qr(img); P = np.eye(d) - q @ q.conj().T
    u, s, _ = np.linalg.svd(P); return u[:, : d - img.shape[1]]
def ground_kernel(d):
    """Orthonormal basis of the kernel of p o g4 : H^1(-d) -> H^1(-d+4) (ground-state coefficients)."""
    Mn = np.array([psi0_coef(mul(level_sec(4, cg4), level_sec(-d, E(d, c)))) for c in range(d)]).T
    u, s, vh = np.linalg.svd(Mn); return vh[d - 4:].conj().T, s
C1 = complement_of_g4(6)                       # entry s1 and exit u1 (Gamma_P = Gamma_R = Gamma(1) in xi1)
K1, s1v = ground_kernel(38); K2, s2v = ground_kernel(42)
log('dims: C1 %d, ker1 %d (smallest kept singular value %.1e, next %.1e), ker2 %d' % (C1.shape[1], K1.shape[1], s1v[-1], s1v[-5] if len(s1v) > 4 else 0, K2.shape[1]))
W4 = complement_of_g4(4)                       # phi classes of the step (H^0(4) minus g4)
cw0 = cg4 / (1j * sqrt(4 * pi))                # omega0 = h2(g4 dxi2-bar), a level-1 section
OMEGA = [level_sec(4, W4[:, i]) for i in range(3)] + [scale(level_sec(4, cw0, level=1), -1.0)]   # w = phi_i, or -omega0 (eps class)

# ---------------------------------------------------------------- factor 1
log('factor 1: P = p1(u1 k1), alpha tensor (1152 homotopies)')
G1 = {(u, k): mul(level_sec(6, C1[:, u]), level_sec(-38, K1[:, k])) for u in range(4) for k in range(4)}
P1 = {key: psi0_coef(S) for key, S in G1.items()}
Aal = np.zeros((36, 32, 4), complex)
for a in range(36):
    for g in range(32):
        F = mul(level_sec(36, E(36, a)), level_sec(-32, E(32, g)))
        cls = list(F.terms)
        # constants of orthogonalisation once, then values at the evaluation points
        def prof(c, tt, F=F):
            if c not in F.terms: return np.zeros(np.shape(tt), complex)
            return h_pos(GSec(4, {c: F.terms[c]}), tt, (TG, DT))[c]
        for j, p in enumerate(PTS): Aal[a, g, j] = eval_profiles(4, prof, p)
log('  alpha tensor done, max |alpha| %.3e' % np.max(np.abs(Aal)))
alpha = np.zeros((36, 4, 4, 4), complex)        # [a36, u1, k1, j]
for (u, k), p in P1.items(): alpha[:, u, k, :] = np.einsum('agj,g->aj', Aal, p)
log('factor 1: beta = <h1(u1 k1), conj(A) K_j>')
Kj = [np.array([np.conj(eval_level(4, E(4, b), p)) for b in range(4)]) for p in PTS]
H1 = {key: h_neg(S, TL) for key, S in G1.items()}
beta = np.zeros((36, 4, 4, 4), complex)
for a in range(36):
    Ac = conj_sec(level_sec(36, E(36, a)))
    for j in range(4):
        Mb = mul(Ac, level_sec(4, Kj[j]))
        prof = {c: Mb.profile(c, TL) for c in Mb.terms}
        for (u, k), Hd in H1.items():
            beta[a, u, k, j] = sum(np.sum(Hd[c] * np.conj(prof[c])) * DT for c in Hd if c in prof)
log('  beta done, max |beta| %.3e' % np.max(np.abs(beta)))

# ---------------------------------------------------------------- factor 2
log('factor 2: gamma = <h2(u2 k2), conj(B w)>')
H2 = {(u, k): h_neg(mul(level_sec(6, E(6, u)), level_sec(-42, K2[:, k])), TL) for u in range(6) for k in range(4)}
gamma = np.zeros((32, 6, 4, 4), complex)        # [b32, u2, k2, w]
for b in range(32):
    for w, Om in enumerate(OMEGA):
        Y = conj_sec(mul(level_sec(32, E(32, b)), Om)); prof = {c: Y.profile(c, TL) for c in Y.terms}
        for (u, k), Hd in H2.items():
            gamma[b, u, k, w] = sum(np.sum(Hd[c] * np.conj(prof[c])) * DT for c in Hd if c in prof)
log('  gamma done, max |gamma| %.3e' % np.max(np.abs(gamma)))
log('factor 2: delta0 = mean(h2(phi_b38 k2) w) (152 homotopies)')
omprof = [{c: Om.profile(c, TG) for c in range(4)} for Om in OMEGA]
delta0 = np.zeros((38, 4, 4), complex)
for b in range(38):
    for k in range(4):
        F = mul(level_sec(38, E(38, b)), level_sec(-42, K2[:, k])); Hd = h_neg(F, TG)
        for w in range(4):
            delta0[b, k, w] = sum(np.sum(Hd[c] * omprof[w][(-c) % 4]) * DT for c in Hd)
delta = np.einsum('xuy,ykw->xukw', table(32, 6), delta0)     # B u2 = sum M[b32, u2, b38] phi_b38
log('  delta done, max |delta| %.3e' % np.max(np.abs(delta)))

# ---------------------------------------------------------------- assembly on the cover
A36 = np.einsum('si,iax->sax', C1.T, table(6, 30))           # s1 phi_a (s1 in C1 basis) in H^0(36)
B32 = table(2, 30)                                           # s2 phi_b in H^0(32)
Al = np.einsum('sax,xukj->saukj', A36, alpha); Be = np.einsum('sax,xukj->saukj', A36, beta)
Ga = np.einsum('sby,yuvw->sbuvw', B32, gamma); De = np.einsum('sby,yuvw->sbuvw', B32, delta)
# V[s1, s2, u1, u2, k1, k2, w, j] before the point function chi(c_j)
Va = np.einsum('ab,saukj,tbvlw->stuvklwj', Theta, Al, Ga, optimize=True); Vbt = np.einsum('ab,saukj,tbvlw->stuvklwj', Theta, Be, De, optimize=True)
V = -Va + Vbt
log('cover tensor: shape %s, norm %.6e; alpha-part %.3e, beta-part %.3e' % (V.shape, np.linalg.norm(V), np.linalg.norm(Va), np.linalg.norm(Vbt)))
np.save('cover_tensor_%s.npy' % TAG, V)
np.savez('pieces.npz', Al=Al, Be=Be, Ga=Ga, De=De, Theta=Theta, alpha=alpha, beta=beta, gamma=gamma, delta=delta, C1=C1, K1=K1, K2=K2, W4=W4, cg4=cg4, A36=A36, B32=B32, th=th)

# ---------------------------------------------------------------- descent to B3: invariant inputs
L1, L2 = deck.L1, deck.L2
def T1D(d, lam, Q=None):
    T = trans1(d, lam.real, lam.imag); return T if Q is None else Q.conj().T @ T @ Q
def inv_basis(ops, n):
    P = np.eye(n, dtype=complex)
    for T in ops: P = P @ (np.eye(n) + T) / 2
    for T in ops: assert np.linalg.norm(T @ T - np.eye(n)) < 1e-8, np.linalg.norm(T @ T - np.eye(n))
    assert np.linalg.norm(ops[0] @ ops[1] - ops[1] @ ops[0]) < 1e-8
    u, s, _ = np.linalg.svd(P); return u[:, s > 0.5]
def deck_ops(coef, f1, f2):
    a1, a2 = deck.alpha(coef)
    return [np.kron(f1(L1[0]), f2(L1[1])) / a1, np.kron(f1(L2[0]), f2(L2[1])) / a2]
# entry: C1 (x) H^0_2(2), bundle L(Gamma(1));  exit: C1 (x) H^0_2(6), bundle L^3
Sinv = inv_basis(deck_ops({'L': 1, 1: 1}, lambda l: T1D(6, l, C1), lambda l: T1D(2, l)), 8)
Einv = inv_basis(deck_ops({'L': 3}, lambda l: T1D(6, l, C1), lambda l: T1D(6, l)), 24)
# fall: ker1 (x) ker2 in H^1(-38) (x) H^1(-42), bundle L^-19(-Gamma(-1))
Kinv = inv_basis(deck_ops({'L': -19, -1: -1}, lambda l: T1D(-38, l, K1), lambda l: T1D(-42, l, K2)), 16)
# step: point functions on the c_j (x) span(W4, omega0), slot bundle O(Gamma(-1))
def perm(l):
    Pm = np.zeros((4, 4))
    for i, c in enumerate(PTS):
        cc = c + l; cc = complex(cc.real % 1, cc.imag % 1)
        j = min(range(4), key=lambda q: abs(PTS[q] - cc)); Pm[i, j] = 1      # (P chi)(c_i) = chi(c_i + l)
    return Pm
def omega_op(l):
    T = trans1(4, l.real, l.imag); lam_g4 = (T @ cg4) @ np.conj(cg4) / np.vdot(cg4, cg4)
    assert np.allclose(T @ cg4, lam_g4 * cg4)
    Q = W4; return np.block([[Q.conj().T @ T @ Q, np.zeros((3, 1))], [np.zeros((1, 3)), np.array([[lam_g4]])]])
Xinv = inv_basis(deck_ops({-1: 1}, perm, omega_op), 16)
log('invariant dimensions on B3: entry %d, exit %d, fall %d, step %d' % (Sinv.shape[1], Einv.shape[1], Kinv.shape[1], Xinv.shape[1]))

# contract: V[s1,s2,u1,u2,k1,k2,w,j] with chi(c_j): step X[chi_i, w] gives sum_j X[j, w] V[..., w, j]
Sr = Sinv.reshape(4, 2, -1); Er = Einv.reshape(4, 6, -1); Kr = Kinv.reshape(4, 4, -1); Xr = Xinv.reshape(4, 4, -1)
W = np.einsum('stuvklwj,stp,uvq,klr,jwx->pqrxj', V, Sr, Er, Kr, Xr, optimize=True)
Wa = np.einsum('stuvklwj,stp,uvq,klr,jwx->pqrxj', Va, Sr, Er, Kr, Xr, optimize=True)
log('on B3: alpha-part norm %.6e, beta-part norm %.6e' % (np.linalg.norm(Wa), np.linalg.norm(W + Wa)))
log('B3 factor tensor W[entry, exit, fall, step; line]: shape %s, norm %.6e' % (W.shape, np.linalg.norm(W)))
# deck relation between the lines for invariant inputs: V(c + l1) = alpha_P e1_l(c) V(c)
aP = deck.alpha({1: 1})
def e1(l, xi, d=4):
    mu, nu = l.real, l.imag; return np.exp(-2j * pi * nu * d * xi - 1j * pi * nu * d * mu + pi * nu * d * nu)
def line_value(Wv, c):
    """value at the point c (any representative) from the values at the four c_j, by quasi-periodicity (degree 4)."""
    m, n = int(np.floor(c.real + 1e-9)), int(np.floor(c.imag + 1e-9)); c0 = c - m - 1j * n
    j = min(range(4), key=lambda q: abs(PTS[q] - c0)); val = Wv[j]
    for _ in range(n): val = np.exp(pi * 4 - 2j * pi * 4 * (c0 + 1j * _)) * val
    return val
errs = []
for li, (l, a) in enumerate(zip((L1[0], L2[0]), aP)):
    for j, c in enumerate(PTS):
        lhs = line_value(W.reshape(-1, 4).T, c + l); rhs = a * e1(l, c) * W[..., j].reshape(-1)
        errs.append(np.linalg.norm(lhs - rhs) / max(np.linalg.norm(rhs), 1e-300))
log('deck relation between the four lines: max relative error %.2e' % max(errs))
np.save('B3_factor_%s.npy' % TAG, W)
W0 = W[..., 0]
sv = np.linalg.svd(W0.reshape(W0.shape[0] * W0.shape[1], -1), compute_uv=False)
log('line c = 0: max |W| %.6e, entries above 1e-8 max: %d of %d' % (np.max(np.abs(W0)), int(np.sum(np.abs(W0) > 1e-8 * np.max(np.abs(W0)))), W0.size))
json.dump({'W_line0_real': W0.real.tolist(), 'W_line0_imag': W0.imag.tolist(), 'norm': float(np.linalg.norm(W0)),
           'theta_norm': float(np.linalg.norm(Theta))}, open('B3_factor_%s.json' % TAG, 'w'))
