"""The third surface factor for all 384 trees of the block (3,0,3) on the paths of type 8A based at P.
All 384 trees have the same shape p(h3(x1 h1(x2 h1(x3 h2(x4 h2(x5 h3(x6 x7)))))) x8) and step (1,0,1); on B3 the
factor depends only on the staircase product Theta and on the curves (P, Q, R) of B3, which are (+-1, -+1, R) with
R in {1, -1, i, -i}.  We compute, for (P, Q) = (1, -1) and the four R, the factor with the Kunneth homotopy
h12 = h1 (x) 1 + i1 p1 (x) h2 and with h21 = 1 (x) h2 + h1 (x) i2 p2; the swap (xi1, xi2) -> (xi2, xi1) carries
(P, Q, R) = (-1, 1, R) with h12 to (1, -1, swap R) with h21 (swap fixes Gamma(+-i), exchanges Gamma(1), Gamma(-1)),
and fixes theta_L^15 (its coefficient matrix is symmetric), so the eight configurations are covered.
   h12:  V_j = chi(c_j) sum Theta_ab ( -h1(A p1(u1 k1))(c_j) mean(B h2(u2 k2) w) + p1(A h1(u1 k1))(c_j) mean(h2(B u2 k2) w) )
   h21:  V_j = chi(c_j) sum Theta_ab (A h1(u1 k1))(c_j) mean(h2(B p2(u2 k2)) w)
The exit and fall classes depend on R and come from the two-dimensional model (twocurve/deck.py, fastmap.py)."""
import numpy as np, sys, time, json
from math import pi, sqrt
import os as _os; _H = _os.path.dirname(_os.path.abspath(__file__)); sys.path.insert(0, _os.path.join(_H, '..', 'twocurve'))
import deck
from fastmap import harmonic_map_fast
from zak1d import *
t0 = time.time()
def log(*a): print('[%6.1fs]' % (time.time() - t0), *a, flush=True)
E = lambda n, i: np.eye(n)[i]
DT = 1 / 512; TL = np.arange(-3, 3 + 1e-12, DT); TG = np.arange(-9, 9 + 1e-12, DT)
PTS = [0j, 0.5 + 0j, 0.5j, 0.5 + 0.5j]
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
T15 = power(15)
sPQ = np.outer(cg4, cg4); sPQ /= np.linalg.norm(sPQ)
Todd = np.einsum('ab,cd,ace,bdf->ef', power(13), sPQ, table(26, 4), table(26, 4))
log('theta^15 symmetric: %.1e' % (np.linalg.norm(T15 - T15.T) / np.linalg.norm(T15)))
def complement_of_g4(d):
    img = cg4[:, None] if d == 4 else np.einsum('a,abc->bc', cg4, table(4, d - 4)).T
    q, _ = np.linalg.qr(img); u, s, _ = np.linalg.svd(np.eye(d) - q @ q.conj().T); return u[:, : d - img.shape[1]]
C1 = complement_of_g4(6); W4 = complement_of_g4(4); cw0 = cg4 / (1j * sqrt(4 * pi))
OMEGA = [level_sec(4, W4[:, i]) for i in range(3)] + [scale(level_sec(4, cw0, level=1), -1.0)]

# ---------------------------------------------------------------- factor 1, full bases u1 in H^0(6), k1 in H^1(-38)
G1 = {(u, k): mul(level_sec(6, E(6, u)), level_sec(-38, E(38, k))) for u in range(6) for k in range(38)}
P1 = np.array([[psi0_coef(G1[(u, k)]) for k in range(38)] for u in range(6)])          # [u, k, g32]
Aal = np.zeros((36, 32, 4), complex)
for a in range(36):
    for g in range(32):
        F = mul(level_sec(36, E(36, a)), level_sec(-32, E(32, g)))
        def prof(c, tt, F=F):
            if c not in F.terms: return np.zeros(np.shape(tt), complex)
            return h_pos(GSec(4, {c: F.terms[c]}), tt, (TG, DT))[c]
        for j, p in enumerate(PTS): Aal[a, g, j] = eval_profiles(4, prof, p)
alpha = np.einsum('agj,ukg->aukj', Aal, P1)
log('factor 1: alpha done')
Kj = [np.array([np.conj(eval_level(4, E(4, b), p)) for b in range(4)]) for p in PTS]
Mb = {}
for a in range(36):
    Ac = conj_sec(level_sec(36, E(36, a)))
    for j in range(4):
        S = mul(Ac, level_sec(4, Kj[j])); Mb[(a, j)] = {c: S.profile(c, TL) for c in S.terms}
beta = np.zeros((36, 6, 38, 4), complex); eps1 = np.zeros((6, 38, 4), complex)
for (u, k), S in G1.items():
    Hd = h_neg(S, TL)
    for a in range(36):
        for j in range(4):
            beta[a, u, k, j] = sum(np.sum(Hd[c] * np.conj(Mb[(a, j)][c])) * DT for c in Hd if c in Mb[(a, j)])
    def prof(c, tt, S=S):
        if c not in S.terms: return np.zeros(np.shape(tt), complex)
        return h_neg(GSec(-32, {c: S.terms[c]}), tt)[c]
    for j, p in enumerate(PTS): eps1[u, k, j] = eval_profiles(-32, prof, p)
log('factor 1: beta, eps done')
# ---------------------------------------------------------------- factor 2, full bases u2 in H^0(6), k2 in H^1(-42)
G2 = {(u, k): mul(level_sec(6, E(6, u)), level_sec(-42, E(42, k))) for u in range(6) for k in range(42)}
BW = {}
for b in range(32):
    for w, Om in enumerate(OMEGA):
        Y = conj_sec(mul(level_sec(32, E(32, b)), Om)); BW[(b, w)] = {c: Y.profile(c, TL) for c in Y.terms}
gamma = np.zeros((32, 6, 42, 4), complex)
for (u, k), S in G2.items():
    Hd = h_neg(S, TL)
    for b in range(32):
        for w in range(4):
            gamma[b, u, k, w] = sum(np.sum(Hd[c] * np.conj(BW[(b, w)][c])) * DT for c in Hd if c in BW[(b, w)])
log('factor 2: gamma done')
omprof = [{c: Om.profile(c, TG) for c in range(4)} for Om in OMEGA]
def mean_w(Hd):
    return np.array([sum(np.sum(Hd[c] * omprof[w][(-c) % 4]) * DT for c in Hd) for w in range(4)])
delta0 = np.array([[mean_w(h_neg(mul(level_sec(38, E(38, b)), level_sec(-42, E(42, k))), TG)) for k in range(42)] for b in range(38)])
delta = np.einsum('xuy,ykw->xukw', table(32, 6), delta0)
P2 = np.array([[psi0_coef(G2[(u, k)]) for k in range(42)] for u in range(6)])           # [u, k, c36]
D21 = np.array([[mean_w(h_neg(mul(level_sec(32, E(32, b)), level_sec(-36, E(36, c))), TG)) for c in range(36)] for b in range(32)])
gam21 = np.einsum('bcw,ukc->bukw', D21, P2)
log('factor 2: delta, h21 piece done')

# ---------------------------------------------------------------- assembly pieces (Theta-independent)
A36 = np.einsum('si,iax->sax', C1.T, table(6, 30)); B32 = table(2, 30)
Al = np.einsum('sax,xukj->saukj', A36, alpha); Be = np.einsum('sax,xukj->saukj', A36, beta)
Ga = np.einsum('sby,yuvw->sbuvw', B32, gamma); De = np.einsum('sby,yuvw->sbuvw', B32, delta)
Aval = np.array([[eval_level(36, E(36, x), p) for p in PTS] for x in range(36)])           # phi_x(c_j)
Al21 = np.einsum('sax,xj,ukj->saukj', A36, Aval, eps1); Ga21 = np.einsum('sby,yuvw->sbuvw', B32, gam21)

# ---------------------------------------------------------------- class spaces
L1, L2 = deck.L1, deck.L2
def inv_basis(ops, n):
    P = np.eye(n, dtype=complex)
    for T in ops: P = P @ (np.eye(n) + T) / 2
    u, s, _ = np.linalg.svd(P); return u[:, s > 0.5]
def deck_ops(coef, f1, f2):
    a1, a2 = deck.alpha(coef); return [np.kron(f1(L1[0]), f2(L1[1])) / a1, np.kron(f1(L2[0]), f2(L2[1])) / a2]
def T1D(d, lam, Q=None):
    T = trans1(d, lam.real, lam.imag); return T if Q is None else Q.conj().T @ T @ Q
def perm(l):
    Pm = np.zeros((4, 4))
    for i, c in enumerate(PTS):
        cc = c + l; cc = complex(cc.real % 1, cc.imag % 1); Pm[i, min(range(4), key=lambda q: abs(PTS[q] - cc))] = 1
    return Pm
def omega_op(l):
    T = trans1(4, l.real, l.imag); lam = (T @ cg4) @ np.conj(cg4) / np.vdot(cg4, cg4)
    return np.block([[W4.conj().T @ T @ W4, np.zeros((3, 1))], [np.zeros((1, 3)), np.array([[lam]])]])
Sinv = inv_basis(deck_ops({'L': 1, 1: 1}, lambda l: T1D(6, l, C1), lambda l: T1D(2, l)), 8).reshape(4, 2, -1)
Xinv = inv_basis(deck_ops({-1: 1}, perm, omega_op), 16).reshape(4, 4, -1)
def to_prod(B, d1, d2):
    return np.array([(int(round(K[0])) % abs(d1)) * abs(d2) + int(round(K[1])) % abs(d2) for K in B.reps])
def classes(GR, GQ=-1, n=-19):
    Em1 = deck.bundle({'L': n, GQ: -1}); E0a = deck.bundle({'L': n}); E0b = deck.bundle({'L': n} if GR == GQ else {'L': n, GR: 1, GQ: -1})
    sQ, sR = deck.CURVES[GQ], deck.CURVES[GR]
    D0 = np.vstack([harmonic_map_fast(sQ, Em1, E0a), harmonic_map_fast(sR, Em1, E0b)])
    Ui = deck.invariant_basis(Em1, {'L': n, GQ: -1})[0]
    Mm = D0 @ Ui; u, s, vh = np.linalg.svd(Mm); r = int(np.sum(s > 1e-8 * s[0])); K = Ui @ vh[r:].conj().T
    d1, d2 = int(round(Em1.N[0, 0])), int(round(Em1.N[1, 1])); idx = to_prod(Em1, d1, d2)
    Kp = np.zeros((abs(d1) * abs(d2), K.shape[1]), complex); Kp[idx] = K
    Be_, Bem = deck.bundle({'L': 3}), deck.bundle({'L': 3, GR: -1})
    Ue = deck.invariant_basis(Be_, {'L': 3})[0]; Uem = deck.invariant_basis(Bem, {'L': 3, GR: -1})[0]
    img = harmonic_map_fast(sR, Bem, Be_) @ Uem; Pimg = img @ np.linalg.pinv(img)
    u, s, _ = np.linalg.svd(Ue - Pimg @ Ue); ex = u[:, :int(np.sum(s > 1e-8))]
    exp_ = np.zeros((36, ex.shape[1]), complex); exp_[to_prod(Be_, 6, 6)] = ex
    return Kp.reshape(abs(d1), abs(d2), -1), exp_.reshape(6, 6, -1)
res = {}
CLS = {}
aP = deck.alpha({1: 1})
def e1(l, xi, d=4):
    mu, nu = l.real, l.imag; return np.exp(-2j * pi * nu * d * xi - 1j * pi * nu * d * mu + pi * nu * d * nu)
def line_check(W):
    W = W.reshape(-1, 4); errs = []
    for l, a in zip((L1[0], L2[0]), aP):
        for j, c in enumerate(PTS):
            cc = c + l; m, n = int(np.floor(cc.real + 1e-9)), int(np.floor(cc.imag + 1e-9)); c0 = cc - m - 1j * n
            jj = min(range(4), key=lambda q: abs(PTS[q] - c0)); val = W[:, jj].copy()
            for s_ in range(n): val = np.exp(pi * 4 - 2j * pi * 4 * (c0 + 1j * s_)) * val
            errs.append(np.linalg.norm(val - a * e1(l, c) * W[:, j]) / max(np.linalg.norm(W), 1e-300))
    return max(errs)
for GR, name in [x for x in ((1, '1'), (-1, '-1'), (1j, 'i'), (-1j, '-i')) if x[1] in _os.environ.get('RLIST', '1,-1,i,-i').split(',')]:
    Kr, Er = classes(GR); CLS[name] = (Kr, Er)
    log('R = Gamma(%s): exit classes %d, fall classes %d on B3' % (name, Er.shape[2], Kr.shape[2]))
    for tag, Th in (('theta15', T15), ('odd', Todd)):
        def contract(A, G):
            G2 = np.einsum('ab,tbvlw->atvlw', Th, G); X = np.tensordot(A, G2, axes=([1], [0]))      # s,u,k,j,t,v,l,w
            X = X.transpose(0, 1, 2, 3, 4, 5, 6, 7)
            X = np.einsum('sukjtvlw,klr->sujtvwr', X, Kr, optimize=True)
            X = np.einsum('sujtvwr,uvq->sjtwrq', X, Er, optimize=True)
            X = np.einsum('sjtwrq,stp->jwrqp', X, Sinv, optimize=True)
            X = np.einsum('jwrqp,jwx->pqrxj', X, Xinv, optimize=True)
            return X
        W12 = -contract(Al, Ga) + contract(Be, De)
        W21 = contract(Al21, Ga21)
        for hname, W in (('h12', W12), ('h21', W21)):
            n0 = np.linalg.norm(W[..., 0]); chk = line_check(W) if np.linalg.norm(W) > 1e-8 else float('nan')
            res['%s|%s|%s' % (name, tag, hname)] = dict(norm_line0=float(n0), norm_all=float(np.linalg.norm(W)), deck=chk,
                                                         shape=list(W.shape[:4]))
            log('  %-8s %s: |W| on line 0 = %.6e (all lines %.3e), deck relation %.1e' % (tag, hname, n0, np.linalg.norm(W), chk))
np.savez('b3pieces.npz', Al=Al, Be=Be, Ga=Ga, De=De, Sinv=Sinv, Xinv=Xinv, **{'K_' + k: v[0] for k, v in CLS.items()}, **{'E_' + k: v[1] for k, v in CLS.items()})
json.dump(res, open('b3general_%s.json' % _os.environ.get('RLIST', 'all').replace(',', '_'), 'w'), indent=1)
