"""The factors on B1 and B2 of the term p(h3(x1 h1(x2 h1(x3 h2(x4 h2(x5 h3(x6 x7)))))) x8), zeta_R = (i,i,1).
On B1 and B2: Gamma_P = Gamma_Q = Gamma(1) (so K_P = K_Q there), Gamma_R = Gamma(i).  Edge operations
   B1: ip, ip, ip, h, h, ip, p        B2: ip, h, h, 1, 1, ip, p   (edges at x6x7, x5, x4, x3, x2, x1, root).
The edge at x1 ends in Ext^0(K_P, K_Q) = C id, whose special-retraction projection of an element with the single
component F in the slot (-1 -> -1) (the trivial bundle) is (mean F / 2) id; the root then gives c [x8].  With m the
class m2(x6, x7) in Ext^1(L^15, K_Q) (ground (0,2)-forms of L^-16(-Gamma) killed by p o s_Q):
   c2 = (1/2) mean( sigma x2 x3 . h( x4 . h( x5 . m ) ) ),
   c1 = (1/2) mean( sigma . h( x2 . h( x3 . Y ) ) ),   Y = m2(x4, m2(x5, m))   (Toeplitz products, projected).
Only the slot (0 -> -1) components contribute; in each final h the branch i1 p1 (x) h2 meets p1 of a function of
negative degree and vanishes, leaving -h1(. p1(.)) (x) (. h2(.)).  Staircase: powers of theta_L."""
import numpy as np, sys, time, json
from math import pi, sqrt
import os as _os; _H = _os.path.dirname(_os.path.abspath(__file__)); sys.path.insert(0, _os.path.join(_H, '..', 'twocurve'))
import deck
from fastmap import harmonic_map_fast
from zak1d import *
t0 = time.time()
def log(*a): print('[%6.1fs]' % (time.time() - t0), *a, flush=True)
E = lambda n, i: np.eye(n)[i]
DT = 1 / 512; TG = np.arange(-9, 9 + 1e-12, DT)
cg4 = np.array(deck.cg4, complex)
M = {}
def table(a, b):
    if (a, b) not in M: M[(a, b)] = hol_table(a, b)
    return M[(a, b)]
rng = np.random.default_rng(5)
pts = [rng.uniform(0, 1, 2) + 1j * rng.uniform(0, 1, 2) for _ in range(40)]
Am = np.array([[eval_level(2, E(2, a), p[0]) * eval_level(2, E(2, b), p[1]) for a in range(2) for b in range(2)] for p in pts])
th, *_ = np.linalg.lstsq(Am, np.array([deck.theta_L(p) for p in pts]), rcond=None); th = th.reshape(2, 2); th /= np.linalg.norm(th)
def power(n):
    T = th.copy()
    for k in range(1, n): T = np.einsum('ab,cd,ace,bdf->ef', th, T, table(2, 2 * k), table(2, 2 * k))
    return T
def prod2(A, B):
    return np.einsum('ab,cd,ace,bdf->ef', A, B, table(A.shape[0], B.shape[0]), table(A.shape[1], B.shape[1]))
X3, X4, X5 = power(3), power(8), power(3)
MODE = _os.environ.get('STAIR', 'theta')
def invb(nn, parity=None):
    d = 2 * nn; ops = []
    for lam, al in zip((deck.L1, deck.L2), deck.alpha({'L': nn})):
        ops.append(np.kron(trans1(d, lam[0].real, lam[0].imag), trans1(d, lam[1].real, lam[1].imag)) / al)
    Pr = (np.eye(d * d) + ops[0]) @ (np.eye(d * d) + ops[1]) / 4
    if parity is not None:
        Pi = np.zeros((d, d))
        for c in range(d): Pi[(-c) % d, c] = 1
        Pr = Pr @ (np.eye(d * d) + parity * np.kron(Pi, Pi)) / 2
    u, s_, _ = np.linalg.svd(Pr); return u[:, s_ > 0.5]
if MODE != 'theta':
    rr = np.random.default_rng(int(_os.environ.get('SEED', 1)))
    par = {'even': 1, 'odd': -1, 'random': None}[MODE]
    def rsec(nn, p):
        U = invb(nn, p); return (U @ (rr.normal(size=U.shape[1]) + 1j * rr.normal(size=U.shape[1]))).reshape(2 * nn, 2 * nn)
    X3, X4 = rsec(3, None if par is None else 1), rsec(8, None if par is None else 1)
    X5 = rsec(3, par)
    print('staircase mode', MODE)
def Tp(dh, dg):
    """Toeplitz p(phi_a . psi0_g): hol degree dh, ground degree dg < 0 -> ground degree dg + dh < 0; [a, g, c]."""
    return np.array([[psi0_coef(mul(level_sec(dh, E(dh, a)), level_sec(dg, E(-dg, g)))) for g in range(-dg)] for a in range(dh)])
def kerproj(d):
    """Orthogonal projector on the kernel of p o g4 : H^1(-d) -> H^1(-d+4)."""
    Mn = np.array([psi0_coef(mul(level_sec(4, cg4), level_sec(-d, E(d, c)))) for c in range(d)]).T
    u, s, vh = np.linalg.svd(Mn); K = vh[d - 4:].conj().T; return K @ K.conj().T
def mean_pair(Fp, Gp, d):
    """mean over E0 of f g, f of degree d > 0 and g of degree -d, from class profiles on TG."""
    return sum(np.sum(Fp[c] * Gp[(-c) % d]) * DT for c in range(d) if c in Fp and (-c) % d in Gp)
def holprof(d, coef): S = level_sec(d, coef); return {c: S.profile(c, TG) for c in S.terms}
def complement_of_g4(d):
    img = np.einsum('a,abc->bc', cg4, table(4, d - 4)).T
    q, _ = np.linalg.qr(img); u, s, _ = np.linalg.svd(np.eye(d) - q @ q.conj().T); return u[:, : d - img.shape[1]]
C1 = complement_of_g4(6)
# ---------------------------------------------------------------- classes on B1 (= B2): entry, exit, fall
L1, L2 = deck.L1, deck.L2
def inv_basis(ops, n):
    P = np.eye(n, dtype=complex)
    for T in ops: P = P @ (np.eye(n) + T) / 2
    u, s, _ = np.linalg.svd(P); return u[:, s > 0.5]
def T1D(d, lam, Q=None):
    T = trans1(d, lam.real, lam.imag); return T if Q is None else Q.conj().T @ T @ Q
a1, a2 = deck.alpha({'L': 1, 1: 1})
Sinv = inv_basis([np.kron(T1D(6, L1[0], C1), T1D(2, L1[1])) / a1, np.kron(T1D(6, L2[0], C1), T1D(2, L2[1])) / a2], 8)
Sig = np.einsum('ia,abp->ibp', C1, Sinv.reshape(4, 2, -1))                   # entry sections in H^0(6) (x) H^0(2)
def to_prod(B, d1, d2): return np.array([(int(round(K[0])) % abs(d1)) * abs(d2) + int(round(K[1])) % abs(d2) for K in B.reps])
GR, GQ, n = 1j, 1, -19
Em1 = deck.bundle({'L': n, GQ: -1}); E0a = deck.bundle({'L': n}); E0b = deck.bundle({'L': n, GR: 1, GQ: -1})
D0 = np.vstack([harmonic_map_fast(deck.CURVES[GQ], Em1, E0a), harmonic_map_fast(deck.CURVES[GR], Em1, E0b)])
Ui = deck.invariant_basis(Em1, {'L': n, GQ: -1})[0]; u, s, vh = np.linalg.svd(D0 @ Ui); Kf = Ui @ vh[int(np.sum(s > 1e-8 * s[0])):].conj().T
d1, d2 = int(round(Em1.N[0, 0])), int(round(Em1.N[1, 1])); assert (d1, d2) == (-42, -38)
Kp = np.zeros((42 * 38, Kf.shape[1]), complex); Kp[to_prod(Em1, d1, d2)] = Kf; Kp = Kp.reshape(42, 38, -1)
Be_, Bem = deck.bundle({'L': 3}), deck.bundle({'L': 3, GR: -1})
Ue = deck.invariant_basis(Be_, {'L': 3})[0]; Uem = deck.invariant_basis(Bem, {'L': 3, GR: -1})[0]
img = harmonic_map_fast(deck.CURVES[GR], Bem, Be_) @ Uem; u, s, _ = np.linalg.svd(Ue - img @ np.linalg.pinv(img) @ Ue)
ex = u[:, :int(np.sum(s > 1e-8))]; Ep = np.zeros((36, ex.shape[1]), complex); Ep[to_prod(Be_, 6, 6)] = ex; Ep = Ep.reshape(6, 6, -1)
log('B1/B2 classes: entry %d, exit %d, fall %d' % (Sig.shape[2], Ep.shape[2], Kp.shape[2]))
# ---------------------------------------------------------------- m = m2(exit, fall): [c36, d32, exit q, fall r]
T6a, T6b = Tp(6, -42), Tp(6, -38)
m = np.einsum('abq,klr,akc,bld->cdqr', Ep, Kp, T6a, T6b)
Pk36 = kerproj(36); m = np.einsum('xc,cdqr->xdqr', Pk36, m)
log('m2(exit, fall): norm %.6e' % np.linalg.norm(m))
# ---------------------------------------------------------------- B2:  c2 = -1/2 sum S2 X4 X5 m P1 P2
T6_36, T6_32 = Tp(6, -36), Tp(6, -32)
hol14 = [holprof(14, E(14, a)) for a in range(14)]
Hm = np.zeros((14, 16, 30), complex)
for a1_ in range(16):
    for c in range(30):
        Hd = h_neg(mul(level_sec(16, E(16, a1_)), level_sec(-30, E(30, c))), TG)
        for a2_ in range(14): Hm[a2_, a1_, c] = mean_pair(hol14[a2_], Hd, 14)
P1 = np.einsum('apc,xyc->xyap', T6_36, Hm)                           # [a14, a16, a6, p36]
hol26 = [holprof(26, E(26, y)) for y in range(26)]
Hq = np.zeros((26, 6, 32), complex)
for b in range(6):
    for q in range(32):
        Hd = h_neg(mul(level_sec(6, E(6, b)), level_sec(-32, E(32, q))), TG)
        for y in range(26): Hq[y, b, q] = mean_pair(hol26[y], Hd, 26)
P2 = np.einsum('xzy,ybq->xzbq', table(10, 16), Hq)                   # [b10, b16, b6, q32]
S2 = np.array([prod2(prod2(Sig[:, :, i], th), X3) for i in range(Sig.shape[2])])     # sigma x2 x3 in H^0(14) (x) H^0(10)
c2 = -0.5 * np.einsum('ixy,zw,ab,pqer,xzap,ywbq->ier', S2, X4, X5, m, P1, P2, optimize=True)
log('B2 factor c2 [entry, exit, fall]: norm %.6e, max %.6e' % (np.linalg.norm(c2), np.max(np.abs(c2))))
# ---------------------------------------------------------------- B1:  Y = P T_x4 P T_x5 m ;  c1 = -1/2 sum sigma theta X3 Y Q1 Q2
Y = np.einsum('ab,apc,bqd,pqer->cder', X5, T6_36, T6_32, m); Y = np.einsum('xc,cder->xder', kerproj(30), Y)
Y = np.einsum('ab,apc,bqd,pqer->cder', X4, Tp(16, -30), Tp(16, -26), Y); Y = np.einsum('xc,cder->xder', kerproj(14), Y)
log('Y = m2(x4, m2(x5, m)): norm %.6e' % np.linalg.norm(Y))
hol6 = [holprof(6, E(6, a)) for a in range(6)]
Hm1 = np.zeros((6, 2, 8), complex)
for a1_ in range(2):
    for c in range(8):
        Hd = h_neg(mul(level_sec(2, E(2, a1_)), level_sec(-8, E(8, c))), TG)
        for s1 in range(6): Hm1[s1, a1_, c] = mean_pair(hol6[s1], Hd, 6)
Q1 = np.einsum('apc,xyc->xyap', Tp(6, -14), Hm1)                     # [s6, a2, a6, p14]
hol4 = [holprof(4, E(4, y)) for y in range(4)]
Hq1 = np.zeros((4, 6, 10), complex)
for b in range(6):
    for q in range(10):
        Hd = h_neg(mul(level_sec(6, E(6, b)), level_sec(-10, E(10, q))), TG)
        for y in range(4): Hq1[y, b, q] = mean_pair(hol4[y], Hd, 4)
Q2 = np.einsum('xzy,ybq->xzbq', table(2, 2), Hq1)                    # [s2, b2, b6, q10]
c1 = -0.5 * np.einsum('xyi,zw,ab,pqer,xzap,ywbq->ier', Sig, th, X3, Y, Q1, Q2, optimize=True)
log('B1 factor c1 [entry, exit, fall]: norm %.6e, max %.6e' % (np.linalg.norm(c1), np.max(np.abs(c1))))
np.savez('b12_factors.npz', c1=c1, c2=c2)
json.dump({'c1_norm': float(np.linalg.norm(c1)), 'c2_norm': float(np.linalg.norm(c2)),
           'c1_sv': np.linalg.svd(c1.reshape(c1.shape[0], -1), compute_uv=False).tolist(),
           'c2_sv': np.linalg.svd(c2.reshape(c2.shape[0], -1), compute_uv=False).tolist()}, open('b12_factors.json', 'w'), indent=1)
