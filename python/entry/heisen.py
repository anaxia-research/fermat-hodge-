"""Heisenberg-translated staircases for the 96 remaining trees of the block (3,0,3) (Proposition H.69), and the blow-up
of the staircase pencil along its zero locus.
Staircase x_k(t) = theta_L^{n_k} + t T_y(theta_L^{n_k}) on every surface, T_y the theta-group translation by the
point y = lambda/n of order n (lambda = ((1+0)/2, (1-0)/2i) in the lattice of B), x2 = theta_L.  Each factor is
multilinear in (x3, x4, x5), so it is a polynomial in t; at t = 0 every tree vanishes (H.69), and the leading
coefficient is the restriction of the block to the exceptional divisor of the blow-up of the pencil at t = 0.
The 96 trees: Gamma_P = Gamma_Q = Gamma(-1) on B1 and B2, (Gamma_P, Gamma_Q) = (Gamma(1), Gamma(-1)) on B3.
B1 (curve in xi2):  c1 = -1/2 sum mean1(sig1 h1(th1 p1(x3_1 Y_1))) mean2(sig2 th2 h2(x3_2 Y_2)),
B2:                 c2 = -1/2 sum mean1(S_1 h1(x4_1 p1(x5_1 m_1))) mean2(S_2 x4_2 h2(x5_2 m_2)),  S = sigma x2 x3,
with m = m2(exit, fall) in H^1(-32) (x) ker2(-36), Y = P_ker T_x4 P_ker T_x5 m in H^1(-10) (x) ker2(-14)."""
import numpy as np, sys, time, json, itertools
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
def prod2(A, B): return np.einsum('ab,cd,ace,bdf->ef', A, B, table(A.shape[0], B.shape[0]), table(A.shape[1], B.shape[1]))
def power(n):
    T = th.copy()
    for k in range(1, n): T = prod2(th, T)
    return T
def Pi(d):
    P = np.zeros((d, d))
    for c in range(d): P[(-c) % d, c] = 1
    return P
def invproj(n):
    d = 2 * n; ops = []
    for lam, al in zip((deck.L1, deck.L2), deck.alpha({'L': n})):
        ops.append(np.kron(trans1(d, lam[0].real, lam[0].imag), trans1(d, lam[1].real, lam[1].imag)) / al)
    return (np.eye(d * d) + ops[0]) @ (np.eye(d * d) + ops[1]) / 4
def heis(n):
    """theta_L^n and its translate by y = (1/2, -i/2)/n, a point of order n on B, normalised; invariance checked."""
    T = power(n); y = np.array([0.5, -0.5j]) / n; d = 2 * n
    Ty = (np.kron(trans1(d, y[0].real, y[0].imag), trans1(d, y[1].real, y[1].imag)) @ T.ravel())
    Pr = invproj(n); inv = np.linalg.norm(Pr @ Ty - Ty) / np.linalg.norm(Ty)
    Ty = (Pr @ Ty).reshape(d, d); Ty /= np.linalg.norm(Ty); T = T / np.linalg.norm(T)
    par = {'odd1': None, 'odd2': None}
    par = {k: float(np.linalg.norm((np.eye(d * d) - (np.kron(Pi(d), np.eye(d)) if k == 'odd1' else np.kron(np.eye(d), Pi(d)))) @ Ty.ravel()) / 2) for k in par}
    return T, Ty, inv, par
ST = {}
for n in (3, 8):
    T, Ty, inv, par = heis(n); ST[n] = (T, Ty)
    log('L^%d: translate by a point of order %d: invariant part defect %.1e; odd parts (xi1, xi2 reflections) %.3f, %.3f' % (n, n, inv, par['odd1'], par['odd2']))
def Tp(dh, dg):
    return np.array([[psi0_coef(mul(level_sec(dh, E(dh, a)), level_sec(dg, E(-dg, g)))) for g in range(-dg)] for a in range(dh)])
def kerproj(d):
    Mn = np.array([psi0_coef(mul(level_sec(4, cg4), level_sec(-d, E(d, c)))) for c in range(d)]).T
    u, s, vh = np.linalg.svd(Mn); K = vh[d - 4:].conj().T; return K @ K.conj().T
def mean_pair(Fp, Gp, d): return sum(np.sum(Fp[c] * Gp[(-c) % d]) * DT for c in range(d) if c in Fp and (-c) % d in Gp)
def holprof(d, coef): S = level_sec(d, coef); return {c: S.profile(c, TG) for c in S.terms}
def complement_of_g4(d):
    img = np.einsum('a,abc->bc', cg4, table(4, d - 4)).T
    q, _ = np.linalg.qr(img); u, s, _ = np.linalg.svd(np.eye(d) - q @ q.conj().T); return u[:, : d - img.shape[1]]
def to_prod(B, d1, d2): return np.array([(int(round(K[0])) % abs(d1)) * abs(d2) + int(round(K[1])) % abs(d2) for K in B.reps])
def inv_basis(ops, n):
    P = np.eye(n, dtype=complex)
    for T in ops: P = P @ (np.eye(n) + T) / 2
    u, s, _ = np.linalg.svd(P); return u[:, s > 0.5]
L1, L2 = deck.L1, deck.L2
C1 = complement_of_g4(6)
a1, a2 = deck.alpha({'L': 1, -1: 1})       # entry classes for Gamma_P = Gamma(-1): H^0(2) (x) C1
T1D = lambda d, l, Q=None: trans1(d, l.real, l.imag) if Q is None else Q.conj().T @ trans1(d, l.real, l.imag) @ Q
Sinv = inv_basis([np.kron(T1D(2, L1[0]), T1D(6, L1[1], C1)) / a1, np.kron(T1D(2, L2[0]), T1D(6, L2[1], C1)) / a2], 8)
Sig = np.einsum('bi,aip->abp', C1, Sinv.reshape(2, 4, -1))                 # [s2 (xi1), s6 (xi2), entry]
def classes12(GR):
    """exit and fall classes on B1/B2 with Gamma_Q = Gamma(-1), and m = m2(exit, fall) in H^1(-32) (x) ker2(-36)."""
    GQ, n = -1, -19
    Em1 = deck.bundle({'L': n, GQ: -1}); E0a = deck.bundle({'L': n}); E0b = deck.bundle({'L': n} if GR == GQ else {'L': n, GR: 1, GQ: -1})
    D0 = np.vstack([harmonic_map_fast(deck.CURVES[GQ], Em1, E0a), harmonic_map_fast(deck.CURVES[GR], Em1, E0b)])
    Ui = deck.invariant_basis(Em1, {'L': n, GQ: -1})[0]; u, s, vh = np.linalg.svd(D0 @ Ui); Kf = Ui @ vh[int(np.sum(s > 1e-8 * s[0])):].conj().T
    d1, d2 = int(round(Em1.N[0, 0])), int(round(Em1.N[1, 1])); assert (d1, d2) == (-38, -42)
    Kp = np.zeros((38 * 42, Kf.shape[1]), complex); Kp[to_prod(Em1, d1, d2)] = Kf; Kp = Kp.reshape(38, 42, -1)
    Be_, Bem = deck.bundle({'L': 3}), deck.bundle({'L': 3, GR: -1})
    Ue = deck.invariant_basis(Be_, {'L': 3})[0]; Uem = deck.invariant_basis(Bem, {'L': 3, GR: -1})[0]
    img = harmonic_map_fast(deck.CURVES[GR], Bem, Be_) @ Uem; u, s, _ = np.linalg.svd(Ue - img @ np.linalg.pinv(img) @ Ue)
    ex = u[:, :int(np.sum(s > 1e-8))]; Ep = np.zeros((36, ex.shape[1]), complex); Ep[to_prod(Be_, 6, 6)] = ex; Ep = Ep.reshape(6, 6, -1)
    m = np.einsum('abq,klr,akc,bld->cdqr', Ep, Kp, TP['6,-38'], TP['6,-42'])
    return np.einsum('dx,cxqr->cdqr', KP[36], m)
TP = {'6,-38': Tp(6, -38), '6,-42': Tp(6, -42), '6,-32': Tp(6, -32), '6,-36': Tp(6, -36), '16,-26': Tp(16, -26), '16,-30': Tp(16, -30), '6,-10': Tp(6, -10)}
KP = {36: kerproj(36), 30: kerproj(30), 14: kerproj(14)}
log('Toeplitz tables ready')
# ------------- 1D pairings (independent of the staircase)
def hm(da, dc, dpair):
    """[a_pair, a, c] = mean(phi_{a_pair}^{(dpair)} h(phi_a^{(da)} psi0_c^{(-dc)})), da - dc = -dpair."""
    hp = [holprof(dpair, E(dpair, x)) for x in range(dpair)]; out = np.zeros((dpair, da, dc), complex)
    for a in range(da):
        for c in range(dc):
            Hd = h_neg(mul(level_sec(da, E(da, a)), level_sec(-dc, E(dc, c))), TG)
            for x in range(dpair): out[x, a, c] = mean_pair(hp[x], Hd, dpair)
    return out
P1f = np.einsum('apc,xyc->xyap', TP['6,-32'], hm(16, 26, 10))            # B2 xi1: [S1 (10), x4 (16), x5 (6), m1 (32)]
P2f = np.einsum('xzy,ybq->xzbq', table(14, 16), hm(6, 36, 30))           # B2 xi2: [S2 (14), x4 (16), x5 (6), m2 (36)]
Q1f = np.einsum('apc,xyc->xyap', TP['6,-10'], hm(2, 4, 2))               # B1 xi1: [sig1 (2), th (2), x3 (6), Y1 (10)]
Q2f = np.einsum('xzy,ybq->xzbq', table(6, 2), hm(6, 14, 8))              # B1 xi2: [sig2 (6), th (2), x3 (6), Y2 (14)]
log('pairings ready')
def c2f(m, X3, X4, X5):
    S = np.array([prod2(prod2(Sig[:, :, i], th), X3) for i in range(Sig.shape[2])])           # (2+2+6, 6+2+6) = (10, 14)
    return -0.5 * np.einsum('ixy,zw,ab,pqer,xzap,ywbq->ier', S, X4, X5, m, P1f, P2f, optimize=True)
def c1f(m, X3, X4, X5):
    Y = np.einsum('ab,apc,bqd,pqer->cder', X5, TP['6,-32'], TP['6,-36'], m); Y = np.einsum('dx,cxer->cder', KP[30], Y)
    Y = np.einsum('ab,apc,bqd,pqer->cder', X4, TP['16,-26'], TP['16,-30'], Y); Y = np.einsum('dx,cxer->cder', KP[14], Y)
    return -0.5 * np.einsum('xyi,zw,ab,pqer,xzap,ywbq->ier', Sig, th, X3, Y, Q1f, Q2f, optimize=True)
# ------------- B3 factor from the saved pieces
P3 = np.load('b3pieces.npz')
def V3f(Rname, Theta):
    Al, Be, Ga, De, Sinv3, Xinv = (P3[k] for k in ('Al', 'Be', 'Ga', 'De', 'Sinv', 'Xinv')); Kr, Er = P3['K_' + Rname], P3['E_' + Rname]
    def contract(A, G):
        G2 = np.einsum('ab,tbvlw->atvlw', Theta, G); X = np.tensordot(A, G2, axes=([1], [0]))
        X = np.einsum('sukjtvlw,klr->sujtvwr', X, Kr, optimize=True); X = np.einsum('sujtvwr,uvq->sjtwrq', X, Er, optimize=True)
        X = np.einsum('sjtwrq,stp->jwrqp', X, Sinv3, optimize=True); return np.einsum('jwrqp,jwx->pqrxj', X, Xinv, optimize=True)[..., 0]
    return -contract(Al, Ga) + contract(Be, De)
# ------------- the pencil: multilinear expansion in (x3, x4, x5)
X = {3: ST[3], 8: ST[8]}
def stair(S):      # S subset of {3,4,5}: those components take the translate
    return X[3][1 if 3 in S else 0], X[8][1 if 4 in S else 0], X[3][1 if 5 in S else 0]
subsets = [S for r in range(4) for S in itertools.combinations((3, 4, 5), r)]
def orders(vals):
    """vals: dict subset -> tensor; coefficient of t^k = sum over |S| = k; returns (order, leading norm, norms by k)."""
    nk = [float(np.linalg.norm(sum(vals[S] for S in subsets if len(S) == k))) for k in range(4)]
    k0 = next((k for k in range(4) if nk[k] > 1e-12), None)
    return k0, nk
res = {}
CL = {}
for Rb in [{'1': 1, '-1': -1, '1j': 1j, '(-0-1j)': -1j}[x] for x in _os.environ.get('RB', '1,-1,1j,(-0-1j)').split(',')]:
    CL[Rb] = classes12(Rb)
log('B1/B2 classes for the four curves of R ready')
th15 = None
for R1, R2, R3 in sorted({(r1, r2, r3) for r1 in ('1', '-1', 'i', '-i') for r2 in ('1', '-1', 'i', '-i') for r3 in ('1', '-1', 'i', '-i')}):
    pass
census = json.load(open('terms_P_101.json'))
combos = sorted({(t['zeta']['R'][0], t['zeta']['R'][1], t['zeta']['R'][2]) for t in census
                 if t['zeta']['P'][0] == '-1' and t['zeta']['P'][2] == '1' and t['zeta']['R'][0] == _os.environ.get('R1', t['zeta']['R'][0])})
cmap = {'1': 1, '-1': -1, '1j': 1j, '(-0-1j)': -1j}; nmap = {'1': '1', '-1': '-1', '1j': 'i', '(-0-1j)': '-i'}
log('%d curve combinations of R among the 96 trees' % len(combos))
for (r1, r2, r3) in combos:
    v1 = {S: c1f(CL[cmap[r1]], *stair(S)) for S in subsets}
    v2 = {S: c2f(CL[cmap[r2]], *stair(S)) for S in subsets}
    v3 = {S: V3f(nmap[r3], prod2(prod2(prod2(th, stair(S)[0]), stair(S)[1]), stair(S)[2])) for S in subsets}
    o1, n1 = orders(v1); o2, n2 = orders(v2); o3, n3 = orders(v3)
    ntrees = sum(1 for t in census if (t['zeta']['R'][0], t['zeta']['R'][1], t['zeta']['R'][2]) == (r1, r2, r3) and t['zeta']['P'][0] == '-1' and t['zeta']['P'][2] == '1')
    lead = (n1[o1] * n2[o2] * n3[o3]) if None not in (o1, o2, o3) else 0.0
    res['%s,%s,%s' % (nmap[r1], nmap[r2], nmap[r3])] = dict(trees=ntrees, orders=[o1, o2, o3], B1=n1, B2=n2, B3=n3, total_order=(None if None in (o1, o2, o3) else o1 + o2 + o3), leading=lead)
    log('R on (B1,B2,B3) = (%s,%s,%s), %d trees: orders %s, total %s; leading norms %.3e x %.3e x %.3e = %.3e' %
        (nmap[r1], nmap[r2], nmap[r3], ntrees, (o1, o2, o3), None if None in (o1, o2, o3) else o1 + o2 + o3,
         n1[o1] if o1 is not None else 0, n2[o2] if o2 is not None else 0, n3[o3] if o3 is not None else 0, lead))
json.dump(res, open('heisen_%s.json' % _os.environ.get('R1', 'all'), 'w'), indent=1)
