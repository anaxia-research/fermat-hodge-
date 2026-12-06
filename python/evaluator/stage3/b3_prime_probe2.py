"""Stage 3, second probe of the root p' on B3: a shape whose root reads H^1(O_Gamma).
Tree p(1 h1(2 h2(3 h2(4 h3(5 h3(6 7))) 8))) of the p' census, B3 factor
  V = root( x1 . ( Theta_c . ( (x4 . h'(x5 . h'(x6 . x7))) . x8 ) ) ),
path key (b, c, d) = (1, 4, 12); on B3 the edges between x2, x3, x4 are identities, so only T12 = x2 x3 x4 in H^0(L^12)
enters, with x5 in H^0(L^3): theta^12 and theta^3, or random deck-invariant sections of L^12 and L^3.  Entry, exit and fall are random deck-invariant classes, the step is batched over
its invariant classes, so each root part is a matrix (line, step class).  p_eps reads only H^0(N) here (the entry has only
its component from slot -1); p' reads H^0(N) and H^1(O).  Curves on B3 with Gamma_R = Gamma(+-1).
Run from python/evaluator with REF=ref. Output: stage3/b3_prime_probe2.json."""
import sys, os, time, json, numpy as np
_H = os.path.dirname(os.path.abspath(__file__)); _E = os.path.dirname(_H)
for p in (os.path.join(_E, '..', 'entry'), _E, os.path.join(_E, '..', 'twocurve')): sys.path.insert(0, p)
import bsurf as B, cone as K
import invb3 as I
def batched(b1, N, label):
    """the classes N[:, k] (k over the label) as one batched harmonic element"""
    out = {}; n = N.shape[1]
    for q, (key, ft, al, be, e1, e2) in enumerate(b1):
        coef = N[q]
        if np.max(np.abs(coef)) < 1e-14: continue
        a = B.BObj(e1.d, e1.deg, (label,), {label: n}, (coef[:, None, None] * e1.data[None]) if e1.d == 0 else {c: coef[:, None] * w[None] for c, w in e1.data.items()})
        K._add(out, key, B.BElem(e1.d, e2.d, [(1.0, a, e2)]))
    return out
t0 = time.time()
def log(*a): print('[%7.1fs]' % (time.time() - t0), *a, flush=True)
rng = np.random.default_rng(int(os.environ.get('SEED', 43)))
PTS = I.PTS
TB = {}
def table(a, b):
    if (a, b) not in TB: TB[(a, b)] = I.Z.hol_table(a, b)
    return TB[(a, b)]
def theta_pow(n):
    T = I.th.copy()
    for k in range(1, n): T2 = table(2, 2 * k); T = np.einsum('ab,cd,ace,bdf->ef', I.th, T, T2, T2)
    return T / np.linalg.norm(T)
def section(M, n):
    """a section of L^n on the cover (coefficient matrix M, 2n x 2n) as a multi-term element of Hom(L^m, L^{m+n})"""
    U, S, Vh = np.linalg.svd(M); rk = int(np.sum(S > 1e-12 * S[0])); d = 2 * n
    return {(0, 0): B.BElem(d, d, [(1.0, B.from_profiles(d, 0, I.sec(d, U[:, r] * S[r])), B.from_profiles(d, 0, I.sec(d, Vh[r]))) for r in range(rk)])}, rk

res = {}; OUT = os.path.join(_H, os.environ.get('OUT', 'b3_prime_probe2.json'))
nm = {0: 'G(1)', 1: 'G(-1)'}
CONF = [tuple(int(c) for c in x) for x in os.environ.get('CONFIGS', '010,011,100,101,000').split(',')]
for (wP, wQ, wR) in CONF:
    tag = '(P,Q,R) = (%s,%s,%s)' % (nm[wP], nm[wQ], nm[wR])
    P = K.cone(-1, wP, I.g4); Q = K.cone(-1, wQ, I.g4); R = K.cone(18, wR, I.g4); L0, L15 = K.line(0), K.line(15)
    L4, L12 = K.line(4), K.line(12)
    be, Ne, _ = I.invariant_classes(P, L0, 1); bx, Nx, _ = I.invariant_classes(L15, R, 0); bs, Ns, _ = I.invariant_classes(Q, P, 1)
    Ks, Uf, _ = I.fall_inv(R, Q, wR, wQ)
    rv = lambda N: N @ (rng.normal(size=N.shape[1]) + 1j * rng.normal(size=N.shape[1]))
    x1 = I.as_elem(be, rv(Ne)); x6 = I.as_elem(bx, rv(Nx))
    x7 = K.iprime(I.fall_elem(Ks, Uf, R, Q, rng.normal(size=Uf.shape[1]) + 1j * rng.normal(size=Uf.shape[1])), R, Q)
    x8 = K.iprime(batched(bs, Ns, 'x'), Q, P)
    a_ = K.hprime(K.compose(x6, x7), L15, Q)
    r = dict(dims=dict(entry=Ne.shape[1], exit=Nx.shape[1], fall=Uf.shape[1], step=Ns.shape[1]))
    log(tag, 'invariant dims', r['dims'])
    for st in ('theta_powers', 'random_inv'):
        if st == 'theta_powers': M12, M5 = theta_pow(12), theta_pow(3)
        else: M12, M5 = I.stair_inv(12), I.stair_inv(3)
        x5, r5 = section(M5, 3); T12, r12 = section(M12, 12)      # T12 = x2 x3 x4: identity edges on B3
        zs = [K.compose(x1, {(0, 0): B.BElem(24, 24, [tm])}) for tm in T12[(0, 0)].terms]   # Hom(P, L^12), one term of T12 each
        bt = {}
        for tm5 in x5[(0, 0)].terms:                              # b = h'(x5 . a), term by term (h' is linear)
            for key in a_:
                for tm in a_[key].terms:
                    bb = K.hprime(K.compose({(0, 0): B.BElem(6, 6, [tm5])}, {key: B.BElem(a_[key].d1, a_[key].d2, [tm])}), L12, Q)
                    for k2, X in bb.items():
                        for t3 in X.terms: bt.setdefault(k2, []).append((X.d1, X.d2, t3))
        log('    b computed:', {k: len(v) for k, v in bt.items()}, 'terms')
        acc = {'eps': {}, 'prime': {}}; zcache = {}
        zids = set(id(o) for zt in zs for X in zt.values() for (c, a, b) in X.terms for o in (a, b))
        for k2, lst in bt.items():
            for (d1, d2, t3) in lst:
                w = K.compose({k2: B.BElem(d1, d2, [t3])}, x8)        # Hom(L^12, P), batched over the step classes
                local = dict(zcache)                              # point values of the z terms persist, those of w do not
                for zt in zs:
                    for proj in acc:
                        for key, arr in K.finish(K.root_product(zt, w, P, PTS, proj, local), ('x',)).items():
                            acc[proj][key] = acc[proj].get(key, 0) + arr
                for k, v in local.items():
                    if k in zids: zcache[k] = v
        log('    roots accumulated')
        out = {}
        for proj in ('eps', 'prime'):
            o = {}
            for key, arr in acc[proj].items():
                M = np.broadcast_to(np.asarray(arr), (Ns.shape[1], 4)).T
                sv = np.linalg.svd(M, compute_uv=False)
                o[key] = dict(norm=float(np.linalg.norm(M)), rank=(int(np.sum(sv > 1e-8 * sv[0])) if sv[0] > 1e-9 else 0), sv=[float(v) for v in sv],
                              lines=[[float(q.real), float(q.imag)] for q in M[:, 0]])
            out[proj] = o
            log(tag, st, proj, 'staircase ranks', (r12, r5), {k: ('%.3e' % v['norm'], v['rank']) for k, v in o.items()})
        r[st] = out; res[tag] = r
        json.dump(res, open(OUT, 'w'), indent=1)
log('done')
