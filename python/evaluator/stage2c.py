"""Stage 2c: curves Gamma(+-i) of R on B3 in the general evaluator.
Only the exit and fall classes see Gamma_R: the exit representative is its (0,0) component (a section of L^3) and the
fall enters the tree only through its components from the slot 0 of R, which i' builds from the class kappa with the
diagonal s_Q alone. So the class spaces are taken from the two-dimensional model (python/twocurve, as in
../entry/b3general.py) and everything else is evaluated here, with R replaced by its slot 0 (L^18).
A. (P, Q) = (Gamma(1), Gamma(-1)), Gamma_R = Gamma(i), Gamma(-i): random classes of B3, staircases theta_L^15 and odd;
   the values z1(c_j) mean(z2 w) (line j, step datum w) against the hand formula of b3general.py (pieces b3pieces.npz).
B. (P, Q) = (Gamma(-1), Gamma(1)), Gamma_R = Gamma(+-i), the 16 trees left open: random classes of B3 (invariant entry
   and step from invb3.py, exit and fall from the two-dimensional model) and random sections of L^15 on B3.
Output: stage2c_result.json."""
import sys, os, time, json, numpy as np
_H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(_H, '..', 'entry')); sys.path.insert(0, _H)
TC = os.environ.get('TWOCURVE', os.path.join(_H, '..', 'twocurve')); sys.path.insert(0, TC)
import zak1d as Z, curve1d as C, bsurf as B, cone as K, deck
from fastmap import harmonic_map_fast
from classes import sec
import invb3 as I
t0 = time.time()
def log(*a): print('[%7.1fs]' % (time.time() - t0), *a, flush=True)
rng = np.random.default_rng(int(os.environ.get('SEED', 31)))
REF2 = os.environ.get('REF2', 'ref2')     # where ../entry/b3general.py was run (b3pieces.npz); REF = os.environ.get('REF', 'ref')
P3 = np.load(os.path.join(REF2, 'b3pieces.npz')); P_ = np.load(os.path.join(REF, 'pieces.npz'))
C1, W4, cg4, Th_odd = P_['C1'], P_['W4'], P_['cg4'], P_['Theta']
g4 = I.g4; PTS = I.PTS; Th15 = I.Th15
om = B.from_profiles(4, 0, sec(4, cg4 / (1j * np.sqrt(4 * np.pi)), level=1)).scale(-1.0)
WB = [B.from_profiles(4, 0, sec(4, W4[:, i])) for i in range(3)] + [om]
CHUNK = int(os.environ.get('CHUNK', 10))

def shared(Mat, d1, d2, deg, label):
    """the tensor sum_r (sum_a M[a,r] e_a) (x) (sum_b ... ) given as an SVD M = U S Vh, one term with a shared label"""
    u, s, vh = np.linalg.svd(Mat); r = int(np.sum(s > 1e-13 * s[0]))
    A = B.from_profiles(d1, deg, [sec(d1, u[:, k] * s[k]) for k in range(r)], label)
    Bv = B.from_profiles(d2, deg, [sec(d2, vh[k]) for k in range(r)], label)
    return A, Bv, r
def chunks(A, Bv, r):
    for c0 in range(0, r, CHUNK):
        c1 = min(r, c0 + CHUNK); lab = A.labels[0]
        sub = lambda O: B.BObj(O.d, O.deg, O.labels, {lab: c1 - c0}, {c: w[c0:c1] for c, w in O.data.items()})
        yield sub(A), sub(Bv)
def to_prod(Bd, d1, d2):
    return np.array([(int(round(Kk[0])) % abs(d1)) * abs(d2) + int(round(Kk[1])) % abs(d2) for Kk in Bd.reps])
def fall_classes_2d(GR, GQ, n=-19):
    """invariant fall classes (coefficients in H^1 (x) H^1 of L^n(-Gamma_Q)) from the two-dimensional model"""
    Em1 = deck.bundle({'L': n, GQ: -1}); E0a = deck.bundle({'L': n}); E0b = deck.bundle({'L': n} if GR == GQ else {'L': n, GR: 1, GQ: -1})
    D0 = np.vstack([harmonic_map_fast(deck.CURVES[GQ], Em1, E0a), harmonic_map_fast(deck.CURVES[GR], Em1, E0b)])
    Ui = deck.invariant_basis(Em1, {'L': n, GQ: -1})[0]
    u, s, vh = np.linalg.svd(D0 @ Ui); r = int(np.sum(s > 1e-8 * s[0])); Kc = Ui @ vh[r:].conj().T
    d1, d2 = int(round(Em1.N[0, 0])), int(round(Em1.N[1, 1]))
    Kp = np.zeros((abs(d1) * abs(d2), Kc.shape[1]), complex); Kp[to_prod(Em1, d1, d2)] = Kc
    return Kp.reshape(abs(d1), abs(d2), -1), (d1, d2)

def tree_data(P, Q, sig, emat, kmat, kd, Theta, step=None):
    """per line j: either the data z1(c_j) mean(z2 w) for the four w of the reference (step=None), or V_j for the
    step cocycle x8 (step given); the exit and the fall are summed over their shared labels"""
    L15, R0 = K.line(15), K.line(18)
    eA, eB, er = shared(emat, 6, 6, 0, 'eb'); ee = {(0, 0): B.BElem(6, 6, [(1.0, eA, eB)])}
    kA, kB, kr = shared(kmat, kd[0], kd[1], 1, 'fs')
    U, S, Vh = np.linalg.svd(Theta); rk = int(np.sum(S > 1e-12 * S[0])); out = 0
    for kA_, kB_ in chunks(kA, kB, kr):
        eta = K.iprime({(0, -1): B.BElem(kd[0], kd[1], [(1.0, kA_, kB_)])}, R0, Q)
        a_ = K.hprime(K.compose(ee, eta), L15, Q)
        for r in range(rk):
            th_ = {(0, 0): B.BElem(30, 30, [(1.0, B.from_profiles(30, 0, sec(30, U[:, r] * S[r])), B.from_profiles(30, 0, sec(30, Vh[r])))])}
            z = K.hprime(K.compose(K.compose(sig, th_), a_), P, Q)
            if step is None:
                for (i, j), X in z.items():
                    if (i, j) != (-1, -1): continue
                    for c, a1, b1 in X.terms:
                        if a1.deg != 0 or b1.deg != 0: continue
                        lt = B.union(a1.labels, b1.labels); va = B.align(B.values(a1, PTS), a1.labels, lt, 1)
                        mw = np.stack([B.align(B.mean2(b1, w), b1.labels, lt, 0) for w in WB], -1)
                        out = out + c * np.sum((va[..., :, None] * mw[..., None, :]).reshape(-1, 4, len(WB)), axis=0)
            else:
                parts = K.peps_product(z, step, P, PTS)
                for labels, arr in parts.get('N', []): out = out + np.sum(arr.reshape(-1, 4), axis=0)
        log('    chunk of the fall done')
    return out

res = {'A': {}, 'B': {}}
# ---------------------------------------------------------------- A
P = K.cone(-1, 0, g4); Q = K.cone(-1, 1, g4)
for GR in ('i', '-i'):
    Kr, Er = P3['K_' + GR], P3['E_' + GR]
    for trial in range(int(os.environ.get('TRIALS_A', 1))):
        s = (P3['Sinv'] @ (rng.normal(size=2) + 1j * rng.normal(size=2)))           # (4 C1, 2 H0(2))
        e = Er @ (rng.normal(size=Er.shape[2]) + 1j * rng.normal(size=Er.shape[2]))  # 6 x 6
        kk = Kr @ (rng.normal(size=Kr.shape[2]) + 1j * rng.normal(size=Kr.shape[2]))  # 38 x 42
        sA, sB, _ = shared(C1 @ s, 6, 2, 0, 'sb'); sig = {(-1, 0): B.BElem(6, 2, [(1.0, sA, sB)])}
        for tag, Th in (('theta15', Th15), ('odd', Th_odd)):
            Vg = tree_data(P, Q, sig, e, kk, (-38, -42), Th)
            G2 = np.einsum('ab,tbvlw->atvlw', Th, P3['Ga']); D2 = np.einsum('ab,tbvlw->atvlw', Th, P3['De'])
            Vo = (-np.einsum('saukj,atvlw,st,uv,kl->jw', P3['Al'], G2, s, e, kk, optimize=True)
                  + np.einsum('saukj,atvlw,st,uv,kl->jw', P3['Be'], D2, s, e, kk, optimize=True))
            sg = np.sign(np.real(np.vdot(Vo, Vg)))
            rd = float(np.linalg.norm(Vg - sg * Vo) / np.linalg.norm(Vo))
            res['A']['R=%s %s trial %d' % (GR, tag, trial)] = dict(rel_diff_after_sign=rd, sign=int(sg), norm=float(np.linalg.norm(Vo)))
            log('A  R = Gamma(%s) %-8s generic vs b3general: rel diff %.2e (sign %+d), |V| %.3e' % (GR, tag, rd, sg, np.linalg.norm(Vo)))
            json.dump(res, open('stage2c_result.json', 'w'), indent=1)
# ---------------------------------------------------------------- B
P = K.cone(-1, 1, g4); Q = K.cone(-1, 0, g4); L0 = K.line(0)
be, Ne, _ = I.invariant_classes(P, L0, 1); bs, Ns, _ = I.invariant_classes(Q, P, 1)
rv = lambda N: N @ (rng.normal(size=N.shape[1]) + 1j * rng.normal(size=N.shape[1]))
for GR, gr in (('i', 1j), ('-i', -1j)):
    Kr, kd = fall_classes_2d(gr, 1); Er = P3['E_' + GR]
    log('B  R = Gamma(%s): fall classes %d on B3, degrees %s' % (GR, Kr.shape[2], kd))
    for st in os.environ.get('STAIRS_B', 'random_inv,theta15').split(','):
        Theta = I.stair_inv(15) if st == 'random_inv' else Th15 / np.linalg.norm(Th15)
        sig = I.as_elem(be, rv(Ne)); x8 = K.iprime(I.as_elem(bs, rv(Ns)), Q, P)
        e = Er @ (rng.normal(size=Er.shape[2]) + 1j * rng.normal(size=Er.shape[2]))
        kk = Kr @ (rng.normal(size=Kr.shape[2]) + 1j * rng.normal(size=Kr.shape[2]))
        V = tree_data(P, Q, sig, e, kk, kd, Theta, step=x8)
        res['B']['R=%s %s' % (GR, st)] = dict(V_lines=[[float(v.real), float(v.imag)] for v in np.atleast_1d(V)], norm=float(np.linalg.norm(V)))
        log('B  (P,Q,R) = (G(-1),G(1),G(%s)) %-10s |V| on the four lines = %.3e' % (GR, st, np.linalg.norm(V)))
        json.dump(res, open('stage2c_result.json', 'w'), indent=1)
