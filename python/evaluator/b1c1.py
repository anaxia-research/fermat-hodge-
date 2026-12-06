"""Acceptance test of stage 2b, Proposition H.69 (m:prop-block303) (ii), diagonal cases: the factor on B1 of the term
p(h3(x1 h1(x2 h1(x3 h2(x4 h2(x5 h3(x6 x7)))))) x8), whose edges on B1 carry  ip, ip, ip, h, h, ip, p, evaluated with the
general cone evaluator as
        c = class of  p'( sigma . h'( x2 . h'( x3 . i'p'( x4 . i'p'( x5 . i'p'( e . eta ))))) )  in Ext^0(K_P, K_Q),
with K_P = K_Q (P and Q on the same curve of B1), every component kept, on random classes and random staircases.
Claims tested: c = 0 for all inputs if Gamma_P = Gamma(1); if Gamma_P = Gamma(-1) and Gamma_R = Gamma(-1), c = 0 unless
x3 has a part odd under xi2 -> -xi2; if Gamma_R = Gamma(1) != Gamma_Q, c = 0 (the case Gamma_R = Gamma(1) quoted in the
proof of Proposition H.70).  Curves Gamma(+-i) need the two-dimensional model (stage 2c).  Output: b1c1_result.json."""
import sys, os, time, json, numpy as np
_H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(_H, '..', 'entry')); sys.path.insert(0, _H)
sys.path.insert(0, os.path.join(_H, '..', 'twocurve'))
import zak1d as Z, curve1d as C, bsurf as B, cone as K, deck
from classes import sec, hol, class_space, coords, harm_basis, compact
t0 = time.time()
def log(*a): print('[%7.1fs]' % (time.time() - t0), *a, flush=True)
rng = np.random.default_rng(int(os.environ.get('SEED', 4)))
cg4 = np.array(deck.cg4, complex); g4 = B.from_profiles(4, 0, sec(4, cg4))
NR = 1                                              # one random class per input (several seeds)
def rvec(n): v = rng.normal(size=n) + 1j * rng.normal(size=n); return v / np.linalg.norm(v)
def Pi(d):
    M = np.zeros((d, d))
    for c in range(d): M[(-c) % d, c] = 1
    return M
def stair(n, even2=False):
    a, b = rvec(2 * n), rvec(2 * n)
    if even2: b = (b + Pi(2 * n) @ b) / 2; b /= np.linalg.norm(b)
    return B.BElem(2 * n, 2 * n, [(1.0, B.from_profiles(2 * n, 0, sec(2 * n, a)), B.from_profiles(2 * n, 0, sec(2 * n, b)))])
def from_classes(b1, N, label, idx=None):
    """random combinations (NR of them, label) of the classes N (columns, coordinates in the harmonic basis b1)"""
    W = N @ (rng.normal(size=(N.shape[1], NR)) + 1j * rng.normal(size=(N.shape[1], NR)))
    out = {}
    for k, (key, ft, al, be, e1, e2) in enumerate(b1):
        if np.max(np.abs(W[k])) < 1e-14: continue
        a = e1.scale(complex(W[k][0])); a = B.BObj(a.d, a.deg, (), {}, a.data)
        K._add(out, key, B.BElem(e1.d, e2.d, [(1.0, a, e2)]))
    return compact(out)

def ker_pg4(d):
    """kernel of p o g4 : H^1(-d) -> H^1(-d+4) on one curve, from the evaluator's own product and projection"""
    basis = B.from_profiles(-d, 1, [sec(-d, np.eye(d)[c]) for c in range(d)], 'c')
    img = B.p1(B.mul1(g4, basis)); tgt = B.from_profiles(4 - d, 1, [sec(4 - d, np.eye(d - 4)[c]) for c in range(d - 4)], 'g')
    M = B.inner(tgt, img)                        # (g, c)
    u, s, vh = np.linalg.svd(M); return vh[d - 4:].conj().T, s
def fall_classes(wR, wQ, R, Q):
    """Ext^1(R, Q): harmonic (0,-1) component of form type (1,1), kernel of p o g4 in each coordinate carrying a curve"""
    d1, d2 = K.comp_deg(R, Q, 0, -1)
    bases = []
    for coord, d in ((0, -d1), (1, -d2)):
        if coord in (wR, wQ): Kc, s = ker_pg4(d); bases.append(Kc)
        else: bases.append(np.eye(d))
    A = bases[0] @ (rng.normal(size=(bases[0].shape[1], NR)) + 1j * rng.normal(size=(bases[0].shape[1], NR)))
    Bm = bases[1] @ (rng.normal(size=(bases[1].shape[1], NR)) + 1j * rng.normal(size=(bases[1].shape[1], NR)))
    # NR random rank-one classes kappa1 (x) kappa2 sharing the label f
    k1 = B.from_profiles(d1, 1, sec(d1, A[:, 0])); k2 = B.from_profiles(d2, 1, sec(d2, Bm[:, 0]))
    return {(0, -1): B.BElem(d1, d2, [(1.0, k1, k2)])}, (bases[0].shape[1], bases[1].shape[1])

def run(wP, wR, even2=False):
    P = K.cone(-1, wP, g4, 'P'); Q = K.cone(-1, wP, g4, 'Q'); R = K.cone(18, wR, g4, 'R')
    Ls = {n: K.line(n) for n in (0, 1, 4, 12, 15)}
    b1e, Ne, _ = class_space(P, Ls[0], 1); sig = from_classes(b1e, Ne, 's')
    b1x, Nx, _ = class_space(Ls[15], R, 0); ee = from_classes(b1x, Nx, 'e')
    kap, fdims = fall_classes(wR, wP, R, Q); eta = K.iprime(kap, R, Q)
    x2, x3, x4, x5 = stair(1), stair(3, even2), stair(8), stair(3)
    ip_ = lambda phi, A, Bo: K.iprime(compact(K.pprime(phi, A, Bo)), A, Bo)
    m = ip_(K.compose(ee, eta), Ls[15], Q)
    y = ip_(K.compose({(0, 0): x5}, m), Ls[12], Q)
    y = ip_(K.compose({(0, 0): x4}, y), Ls[4], Q)
    y = K.hprime(K.compose({(0, 0): x3}, y), Ls[1], Q)
    y = K.hprime(K.compose({(0, 0): x2}, y), Ls[0], Q)
    out = K.pprime(K.compose(sig, y), P, Q)
    b0, N0, info0 = class_space(P, Q, 0)
    cv = coords(out, b0)
    full = np.array([complex(np.squeeze(v)) if not np.isscalar(v) else complex(v) for v in cv])
    cls = full @ N0.conj()                         # coordinates on the degree-0 classes (ker d_H perp im d_H)
    scale = float(np.linalg.norm(full))
    return dict(wP=wP, wR=wR, x3_even_in_xi2=even2, fall_dims=fdims, degree0_class_dim=int(N0.shape[1]),
                dH_on_fall_relative=None, class_coords_norm=float(np.linalg.norm(cls)), harmonic_output_norm=scale,
                class_coords=[[float(z.real), float(z.imag)] for z in np.ravel(cls)])

res = {}
for (wP, wR, ev) in ((0, 0, False), (0, 1, False), (1, 1, False), (1, 1, True), (1, 0, False)):
    tag = 'Gamma_P=%s Gamma_R=%s%s' % ('G(1)' if wP == 0 else 'G(-1)', 'G(1)' if wR == 0 else 'G(-1)', ' x3 even in xi2' if ev else '')
    res[tag] = []
    for trial in range(int(os.environ.get('TRIALS', 2))):
        r = run(wP, wR, ev); res[tag].append(r)
        log('%-40s trial %d: |c| = %.3e  (|p\' output| %.3e, degree-0 classes %d, fall dims %s)' % (tag, trial, r['class_coords_norm'], r['harmonic_output_norm'], r['degree0_class_dim'], r['fall_dims']))
    json.dump(res, open('b1c1_result.json', 'w'), indent=1)
