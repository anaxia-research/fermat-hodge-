"""Stage 3, first probe of the root p' on B3 (Step A of the shortcut).
The B3 factor of the tree p(h3(1 h1(2 h1(3 h2(4 h2(5 h3(6 7)))))) 8), which is in the p' census (384 trees), is
  V = root( h'( (sigma . Theta) . h'(e . eta) ) . x8 )
on deck-invariant classes, with root p_eps and p'.  For each curve configuration (Gamma_P, Gamma_Q, Gamma_R) with
Gamma_R = Gamma(+-1) the step x8 is batched over its invariant classes, so each root part is a matrix (line, step class);
staircases: theta_L^15 (all powers of theta_L) and a random invariant section of L^15.
The reflection that fixes Gamma_P pointwise acts by -1 on H^0(N) and by +1 on H^0(O), H^1(O): so at theta_L^15 the
N part must vanish (as in Proposition H.66 (iii)); the question is whether the H1 part, which only p' reads, does.
Run from python/evaluator with REF=ref (pieces.npz of ../entry/b3factor.py odd). Output: stage3/b3_prime_probe.json."""
import sys, os, time, json, numpy as np
_H = os.path.dirname(os.path.abspath(__file__)); _E = os.path.dirname(_H)
for p in (os.path.join(_E, '..', 'entry'), _E, os.path.join(_E, '..', 'twocurve')): sys.path.insert(0, p)
import bsurf as B, cone as K
from classes import class_space
import invb3 as I
t0 = time.time()
def log(*a): print('[%7.1fs]' % (time.time() - t0), *a, flush=True)
rng = np.random.default_rng(int(os.environ.get('SEED', 41)))
PTS = I.PTS

def batched(b1, N, label):
    """the classes N[:, k] (k over the label) as one batched harmonic element"""
    out = {}; n = N.shape[1]
    for q, (key, ft, al, be, e1, e2) in enumerate(b1):
        coef = N[q]
        if np.max(np.abs(coef)) < 1e-14: continue
        a = B.BObj(e1.d, e1.deg, (label,), {label: n}, (coef[:, None, None] * e1.data[None]) if e1.d == 0 else {c: coef[:, None] * w[None] for c, w in e1.data.items()})
        K._add(out, key, B.BElem(e1.d, e2.d, [(1.0, a, e2)]))
    return out

def factor(P, Q, sig, ee, eta, x8, Theta):
    """both roots at once: {proj: {part: array (step class, line)}}"""
    L15 = K.line(15); a_ = K.hprime(K.compose(ee, eta), L15, Q)
    U, S, Vh = np.linalg.svd(Theta); rk = int(np.sum(S > 1e-12 * S[0])); acc = {'eps': {}, 'prime': {}}
    log('    staircase rank', rk)
    for r in range(rk):
        th_ = {(0, 0): B.BElem(30, 30, [(1.0, B.from_profiles(30, 0, I.sec(30, U[:, r] * S[r])), B.from_profiles(30, 0, I.sec(30, Vh[r])))])}
        z = K.hprime(K.compose(K.compose(sig, th_), a_), P, Q)
        for proj in acc:
            for key, arr in K.finish(K.root_product(z, x8, P, PTS, proj), ('x',)).items():
                acc[proj][key] = acc[proj].get(key, 0) + arr
    return acc

res = {}
nm = {0: 'G(1)', 1: 'G(-1)'}
CONF = [tuple(int(c) for c in x) for x in os.environ.get('CONFIGS', '010,011,100,101').split(',')]
OUT = os.path.join(_H, os.environ.get('OUT', 'b3_prime_probe.json'))
for (wP, wQ, wR) in CONF:
    tag = '(P,Q,R) = (%s,%s,%s)' % (nm[wP], nm[wQ], nm[wR])
    P = K.cone(-1, wP, I.g4); Q = K.cone(-1, wQ, I.g4); R = K.cone(18, wR, I.g4); L0, L15 = K.line(0), K.line(15)
    be, Ne, _ = I.invariant_classes(P, L0, 1); bx, Nx, _ = I.invariant_classes(L15, R, 0); bs, Ns, _ = I.invariant_classes(Q, P, 1)
    Ks, Uf, _ = I.fall_inv(R, Q, wR, wQ)
    rv = lambda N: N @ (rng.normal(size=N.shape[1]) + 1j * rng.normal(size=N.shape[1]))
    sig = I.as_elem(be, rv(Ne)); ee = I.as_elem(bx, rv(Nx))
    eta = K.iprime(I.fall_elem(Ks, Uf, R, Q, rng.normal(size=Uf.shape[1]) + 1j * rng.normal(size=Uf.shape[1])), R, Q)
    x8 = K.iprime(batched(bs, Ns, 'x'), Q, P)
    r = dict(dims=dict(entry=Ne.shape[1], exit=Nx.shape[1], fall=Uf.shape[1], step=Ns.shape[1]))
    log(tag, 'invariant dims', r['dims'])
    for st in ('theta15', 'random_inv'):
        Theta = I.Th15 / np.linalg.norm(I.Th15) if st == 'theta15' else I.stair_inv(15)
        both = factor(P, Q, sig, ee, eta, x8, Theta)
        for proj in ('eps', 'prime'):
            acc = both[proj]; out = {}
            for key, arr in acc.items():
                M = np.broadcast_to(np.asarray(arr), (Ns.shape[1], 4)).T          # (line, step class)
                sv = np.linalg.svd(M, compute_uv=False)
                out[key] = dict(norm=float(np.linalg.norm(M)), rank=int(np.sum(sv > 1e-8 * max(sv[0], 1e-300))) if sv[0] > 1e-9 else 0,
                                sv=[float(v) for v in sv])
            r['%s %s' % (st, proj)] = out
            log(tag, st, proj, {k: ('%.3e' % v['norm'], v['rank']) for k, v in out.items()})
            res[tag] = r
            json.dump(res, open(OUT, 'w'), indent=1)
log('done')
