"""Stage 2b, Proposition H.69 (m:prop-block303) (iii), diagonal cases, with the general cone evaluator: the factor on B3
        V = p_eps( h'( (sigma . Theta) . h'(e . eta) ) . x8 )
for the curves (Gamma_P, Gamma_Q, Gamma_R) of B3, on random classes (cover level) and the staircases theta_L^15
(reflection-even), theta_L^13 s_P s_Q (odd, the control of H.67) and random ones.
Claims tested: with (Gamma(1), Gamma(-1)) and Gamma_R = Gamma(+-1) the factor vanishes on theta_L^15; with
(Gamma(-1), Gamma(1)) it vanishes for every staircase.  Output: b3var_result.json."""
import sys, os, time, json, numpy as np
_H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(_H, '..', 'entry')); sys.path.insert(0, _H)
sys.path.insert(0, os.path.join(_H, '..', 'twocurve'))
import zak1d as Z, curve1d as C, bsurf as B, cone as K, deck
from classes import sec, class_space, compact
t0 = time.time()
def log(*a): print('[%7.1fs]' % (time.time() - t0), *a, flush=True)
rng = np.random.default_rng(int(os.environ.get('SEED', 8)))
P_ = np.load(os.path.join(os.environ.get('REF', 'ref'), 'pieces.npz')); th, Th_odd = P_['th'], P_['Theta']
cg4 = np.array(deck.cg4, complex); g4 = B.from_profiles(4, 0, sec(4, cg4))
PTS = [0j, 0.5 + 0j, 0.5j, 0.5 + 0.5j]
TB = {}
def table(a, b):
    if (a, b) not in TB: TB[(a, b)] = Z.hol_table(a, b)
    return TB[(a, b)]
Th15 = th.copy()
for n in range(1, 15): T2 = table(2, 2 * n); Th15 = np.einsum('ab,cd,ace,bdf->ef', th, Th15, T2, T2)
def rnd_low(n, r=3):
    return sum(np.outer(rng.normal(size=n) + 1j * rng.normal(size=n), rng.normal(size=n) + 1j * rng.normal(size=n)) for _ in range(r))
def rnd_inv(nn):
    d = 2 * nn; ops = [np.kron(Z.trans1(d, lam[0].real, lam[0].imag), Z.trans1(d, lam[1].real, lam[1].imag)) / al
                       for lam, al in zip((deck.L1, deck.L2), deck.alpha({'L': nn}))]
    Pr = (np.eye(d * d) + ops[0]) @ (np.eye(d * d) + ops[1]) / 4
    v = Pr @ (rng.normal(size=d * d) + 1j * rng.normal(size=d * d)); return v.reshape(d, d)
STAIRS = {'random_inv': rnd_inv(15), 'theta15': Th15, 'odd': Th_odd, 'random': rnd_low(30) * np.linalg.norm(Th15) / np.linalg.norm(rnd_low(30))}
STAIRS['random_inv'] *= np.linalg.norm(Th15) / np.linalg.norm(STAIRS['random_inv'])
def rclass(A, Bo, tot):
    b1, N, _ = class_space(A, Bo, tot); w = N @ (rng.normal(size=N.shape[1]) + 1j * rng.normal(size=N.shape[1]))
    out = {}
    for k, (key, ft, al, be, e1, e2) in enumerate(b1):
        if abs(w[k]) > 1e-14: K._add(out, key, B.BElem(e1.d, e2.d, [(1.0, e1.scale(complex(w[k])), e2)]))
    return compact(out)
def ker_pg4(d):
    basis = B.from_profiles(-d, 1, [sec(-d, np.eye(d)[c]) for c in range(d)], 'c')
    img = B.p1(B.mul1(g4, basis)); tgt = B.from_profiles(4 - d, 1, [sec(4 - d, np.eye(d - 4)[c]) for c in range(d - 4)], 'g')
    u, s, vh = np.linalg.svd(B.inner(tgt, img)); return vh[d - 4:].conj().T
def rfall(R, Q, wR, wQ):
    d1, d2 = K.comp_deg(R, Q, 0, -1); vs = []
    for coord, d in ((0, -d1), (1, -d2)):
        Kc = ker_pg4(d) if coord in (wR, wQ) else np.eye(d)
        vs.append(Kc @ (rng.normal(size=Kc.shape[1]) + 1j * rng.normal(size=Kc.shape[1])))
    return {(0, -1): B.BElem(d1, d2, [(1.0, B.from_profiles(d1, 1, sec(d1, vs[0])), B.from_profiles(d2, 1, sec(d2, vs[1])))])}
def run(wP, wQ, wR, stair):
    P = K.cone(-1, wP, g4); Q = K.cone(-1, wQ, g4); R = K.cone(18, wR, g4); L0, L15 = K.line(0), K.line(15)
    sig = rclass(P, L0, 1); ee = rclass(L15, R, 0); x8 = rclass(Q, P, 1); x8 = K.iprime(x8, Q, P)
    eta = K.iprime(rfall(R, Q, wR, wQ), R, Q)
    a_ = K.hprime(K.compose(ee, eta), L15, Q)
    U, S, Vh = np.linalg.svd(STAIRS[stair]); rk = int(np.sum(S > 1e-12 * S[0])); V = 0
    for r in range(rk):
        th_ = {(0, 0): B.BElem(30, 30, [(1.0, B.from_profiles(30, 0, sec(30, U[:, r] * S[r])), B.from_profiles(30, 0, sec(30, Vh[r])))])}
        z = K.hprime(K.compose(K.compose(sig, th_), a_), P, Q)
        parts = K.finish(K.peps_product(z, x8, P, PTS), ())
        V = V + parts.get('N', 0)
    return np.atleast_1d(V), rk
res = {}
CASES = [((1, 0, 0), 'random_inv'), ((1, 0, 0), 'theta15')] if os.environ.get('INV') else [((0, 1, 0), 'odd'), ((0, 1, 0), 'theta15'), ((0, 1, 1), 'theta15'), ((0, 1, 1), 'odd'),
         ((1, 0, 0), 'random'), ((1, 0, 1), 'random'), ((1, 0, 0), 'odd')]
nm = {0: 'G(1)', 1: 'G(-1)'}
for (wP, wQ, wR), st in CASES:
    tag = '(P,Q,R) = (%s,%s,%s), %s' % (nm[wP], nm[wQ], nm[wR], st)
    V, rk = run(wP, wQ, wR, st)
    res[tag] = dict(values_on_the_four_lines=[[float(v.real), float(v.imag)] for v in V], norm=float(np.linalg.norm(V)), staircase_rank=rk)
    log('%-44s |V| = %.3e  (staircase rank %d)' % (tag, np.linalg.norm(V), rk))
    json.dump(res, open('b3var_inv_result.json' if os.environ.get('INV') else 'b3var_result.json', 'w'), indent=1)
