"""Stage 3, the first H^1-reading tree on B3 along the Heisenberg pencil (the E_0^6 test with the root p').
Staircase x_k(t) = theta^{n_k} + t T_y(theta^{n_k}), n = (1, 3, 8) for x2 (fixed), x3, x4 and n = 3 for x5; T = x2 x3 x4.
The tree is linear in T and in x5, so V(t) = V0 + t V1 + O(t^2) with V0 = V(theta^12, theta^3) = 0 and
V1 = V(T', theta^3) + V(theta^12, T_y theta^3),  T' = theta (T_y theta^3) theta^8 + theta theta^3 (T_y theta^8).
Output: stage3/b3_prime_heis.json (the line values of V0 and V1 and their norms and ranks).
Based on b3_prime_probe3.py:
Tree p(1 h1(2 h2(3 h2(4 h3(5 h3(6 7))) 8))) of the p' census (768 trees with this B3 factor), B3 factor
  V = root( x1 . T . h'(x5 . h'(x6 . x7)) . x8 ),   T = x2 x3 x4 in H^0(L^12)  (identity edges on B3),
path key (1, 4, 12): T = theta^12, x5 = theta^3 (or random deck-invariant sections of L^12, L^3).
Memory: the product x1 . T (degree 30) is never formed.  The root reads (z.w)_{-1,l} with z = x1 . T in Hom(P, L^12)
and w = b . x8 in Hom(L^12, P); on the lines of Gamma_P the u-factors multiply pointwise, so their values are
values(x1_u) values(T_u) values(w_u), and the mean along the lines is mean2(T_v, x1_v . w_v) with T batched over its
SVD terms (label 't').  b = h'(x5 . a) is computed term by term (h' is linear).  CHECK=1 compares the streamed root with
cone.root_product on a truncated T.  Output: stage3/b3_prime_probe3.json."""
import sys, os, time, json, numpy as np
_H = os.path.dirname(os.path.abspath(__file__)); _E = os.path.dirname(_H)
for p in (os.path.join(_E, '..', 'entry'), _E, os.path.join(_E, '..', 'twocurve')): sys.path.insert(0, p)
import bsurf as B, cone as K
import invb3 as I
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
def batched(b1, N, label):
    out = {}; n = N.shape[1]
    for q, (key, ft, al, be, e1, e2) in enumerate(b1):
        coef = N[q]
        if np.max(np.abs(coef)) < 1e-14: continue
        a = B.BObj(e1.d, e1.deg, (label,), {label: n}, (coef[:, None, None] * e1.data[None]) if e1.d == 0 else {c: coef[:, None] * w[None] for c, w in e1.data.items()})
        K._add(out, key, B.BElem(e1.d, e2.d, [(1.0, a, e2)]))
    return out
def svd_terms(M, n):
    U, S, Vh = np.linalg.svd(M); rk = int(np.sum(S > 1e-12 * S[0])); d = 2 * n
    return [(B.from_profiles(d, 0, I.sec(d, U[:, r] * S[r])), B.from_profiles(d, 0, I.sec(d, Vh[r]))) for r in range(rk)]
def svd_batched(M, n, label):
    U, S, Vh = np.linalg.svd(M); rk = int(np.sum(S > 1e-12 * S[0])); d = 2 * n
    return (B.from_profiles(d, 0, [I.sec(d, U[:, r] * S[r]) for r in range(rk)], label),
            B.from_profiles(d, 0, [I.sec(d, Vh[r]) for r in range(rk)], label), rk)

KEY = {(0, 0): 'N', (-1, 1): 'H1'}
_VC = {}
def _cv(o):
    """point values of the long-lived objects (x1 and T), cached; the cache keeps them alive, so ids stay unique"""
    k = id(o)
    if k not in _VC: _VC[k] = (o, B.values(o, PTS))
    return _VC[k][1]            # (target slot l, form degree) of (z.w)_{-1,l}, i = -1 (p')

def streamed_root(x1, Tu, Tv, w, which, acc, nx):
    """add the root contributions of (x1 . T) . w; x1 has only its component (-1,0); T = Tu (x) Tv batched over 't';
    w is batched over the step classes 'x'.  acc[part] is an array (nx, 4)."""
    X = x1[(-1, 0)]; lab = ('t', 'x')
    for (j, l), Y in w.items():
        if j != 0: continue
        for c, a, b in X.terms:
            for c2, a2, b2 in Y.terms:
                f = a.deg + b.deg + a2.deg + b2.deg
                key = KEY.get((l, f))
                if key is None: continue
                u, u2, v, v2 = (a, a2, b, b2) if which == 0 else (b, b2, a, a2)
                if u.deg + u2.deg != 0: continue
                sgn = c * c2 * (-1) ** (b.deg * a2.deg) * (-1) ** (a2.deg + b2.deg)
                vu = (B.align(_cv(u), u.labels, lab, 1) * B.align(_cv(Tu), Tu.labels, lab, 1)
                      * B.align(B.values(u2, PTS), u2.labels, lab, 1))
                q = B.mul1(v, v2)
                if q is None: continue
                m = B.mean2(Tv, q)
                arr = vu * B.align(m, B.union(Tv.labels, q.labels), lab, 0)[..., None]
                arr = np.broadcast_to(arr, (arr.shape[0], nx, 4)).sum(axis=0)
                acc[key] = acc.get(key, 0) + sgn * arr
    return acc


sys.path.insert(0, os.path.join(_E, '..', 'entry'))
import zak1d as Zk, deck as Dk
def prod(A, Bm):
    T2 = table(A.shape[0], Bm.shape[0]); return np.einsum('ab,cd,ace,bdf->ef', A, Bm, T2, T2)
def unit(M): return M / np.linalg.norm(M)
def invproj(n):
    d = 2 * n; al = Dk.alpha({'L': n}); ops = []
    for g, lam in enumerate((Dk.L1, Dk.L2)):
        ops.append(np.kron(Zk.trans1(d, lam[0].real, lam[0].imag), Zk.trans1(d, lam[1].real, lam[1].imag)) / al[g])
    return (np.eye(d * d) + ops[0]) @ (np.eye(d * d) + ops[1]) / 4
def transl(M, n):
    """T_y M for the point y = (1/2, -i/2)/n of order n, projected to the deck-invariant sections; defect returned"""
    d = 2 * n; y = (0.5 / n, -0.5j / n)
    v = np.kron(Zk.trans1(d, y[0].real, y[0].imag), Zk.trans1(d, y[1].real, y[1].imag)) @ M.ravel()
    Pm = invproj(n); w = Pm @ v
    return unit(w.reshape(d, d)), float(np.linalg.norm(w - v) / np.linalg.norm(v))
th1 = unit(I.th); th3 = theta_pow(3); th8 = theta_pow(8); th12 = theta_pow(12)
Ty3, df3 = transl(th3, 3); Ty8, df8 = transl(th8, 8)
Tp = prod(th1, prod(Ty3, th8)) + prod(th1, prod(th3, Ty8)); Pm12 = invproj(12)
w12 = Pm12 @ Tp.ravel(); df12 = float(np.linalg.norm(w12 - Tp.ravel()) / np.linalg.norm(Tp)); Tp = w12.reshape(24, 24)
T0 = unit(prod(th1, prod(th3, th8)))
log('translates: invariant-part defects %.1e (L^3), %.1e (L^8), %.1e (T\', L^12); |T0 - theta^12| = %.1e' % (df3, df8, df12, np.linalg.norm(T0 - th12 * np.vdot(th12, T0))))
PENCIL = {'V0': [(T0, th3)], 'V1': [(Tp, th3), (T0, Ty3)]}
res = {}; OUT = os.path.join(_H, os.environ.get('OUT', 'b3_prime_heis.json'))
nm = {0: 'G(1)', 1: 'G(-1)'}
CONF = [tuple(int(c) for c in x) for x in os.environ.get('CONFIGS', '000,001').split(',')]
for (wP, wQ, wR) in CONF:
    tag = '(P,Q,R) = (%s,%s,%s)' % (nm[wP], nm[wQ], nm[wR])
    P = K.cone(-1, wP, I.g4); Q = K.cone(-1, wQ, I.g4); R = K.cone(18, wR, I.g4); L0, L15, L12 = K.line(0), K.line(15), K.line(12)
    be, Ne, _ = I.invariant_classes(P, L0, 1); bx, Nx, _ = I.invariant_classes(L15, R, 0); bs, Ns, _ = I.invariant_classes(Q, P, 1)
    Ks, Uf, _ = I.fall_inv(R, Q, wR, wQ)
    rv = lambda N: N @ (rng.normal(size=N.shape[1]) + 1j * rng.normal(size=N.shape[1]))
    x1 = I.as_elem(be, rv(Ne)); x6 = I.as_elem(bx, rv(Nx))
    x7 = K.iprime(I.fall_elem(Ks, Uf, R, Q, rng.normal(size=Uf.shape[1]) + 1j * rng.normal(size=Uf.shape[1])), R, Q)
    x8 = K.iprime(batched(bs, Ns, 'x'), Q, P); nx = Ns.shape[1]
    a_ = K.hprime(K.compose(x6, x7), L15, Q)
    r = dict(dims=dict(entry=Ne.shape[1], exit=Nx.shape[1], fall=Uf.shape[1], step=nx)); log(tag, 'invariant dims', r['dims'])
    for st, pairs in PENCIL.items():
      acc = {}; nb = 0
      for (M12, M5) in pairs:
        Tu, Tv, r12 = svd_batched(M12, 12, 't'); x5t = svd_terms(M5, 3)
        if False:                                       # streamed root against cone.root_product
            keep = 2
            Tu2 = B.BObj(Tu.d, 0, ('t',), {'t': keep}, {c: w[:keep] for c, w in Tu.data.items()})
            Tv2 = B.BObj(Tv.d, 0, ('t',), {'t': keep}, {c: w[:keep] for c, w in Tv.data.items()})
            bb = {}
            for key in a_:                                                # one nonzero term of b
                for tm in a_[key].terms:
                    bb = K.hprime(K.compose({(0, 0): B.BElem(6, 6, [(1.0,) + x5t[0]])}, {key: B.BElem(a_[key].d1, a_[key].d2, [tm])}), L12, Q)
                    if bb: break
                if bb: break
            w = K.compose(bb, x8)
            s = streamed_root(x1, Tu2, Tv2, w, wP, {}, nx)
            z = K.compose(x1, {(0, 0): B.BElem(24, 24, [(1.0, Tu2, Tv2)])})
            full = K.finish(K.root_product(z, w, P, PTS, 'prime'), ('t', 'x'))
            ref = {k: np.broadcast_to(np.asarray(v), (keep, nx, 4)).sum(axis=0) for k, v in full.items()}
            r['check_' + st] = {k: float(np.linalg.norm(np.asarray(s.get(k, 0)) - ref[k]) / max(np.linalg.norm(ref[k]), 1e-300)) for k in ref}
            log('  check streamed vs root_product:', r['check_' + st])
        for (u5, v5) in x5t:                                              # b = h'(x5 . a), term by term
            for key in a_:
                for tm in a_[key].terms:
                    bb = K.hprime(K.compose({(0, 0): B.BElem(6, 6, [(1.0, u5, v5)])}, {key: B.BElem(a_[key].d1, a_[key].d2, [tm])}), L12, Q)
                    if not bb: continue
                    nb += 1
                    acc = streamed_root(x1, Tu, Tv, K.compose(bb, x8), wP, acc, nx)
            log('    x5 term done, b terms so far', nb)
        log('  ', st, 'b terms', nb, 'staircase ranks', (r12, len(x5t)))
      if True:
        out = {}
        for key, arr in acc.items():
            M = np.asarray(arr).T                              # (line, step class)
            sv = np.linalg.svd(M, compute_uv=False)
            out[key] = dict(norm=float(np.linalg.norm(M)), rank=(int(np.sum(sv > 1e-8 * sv[0])) if sv[0] > 1e-9 else 0),
                            sv=[float(v) for v in sv], lines=[[[float(q.real), float(q.imag)] for q in row] for row in M], lines_step0=[[float(q.real), float(q.imag)] for q in M[:, 0]])
        r[st] = out; res[tag] = r
        log(tag, st, {k: ('%.3e' % v['norm'], v['rank']) for k, v in out.items()})
        json.dump(res, open(OUT, 'w'), indent=1)
log('done')
