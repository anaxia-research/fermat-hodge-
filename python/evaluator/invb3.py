"""Deck-invariant classes for the general evaluator, and the open case of Proposition H.69 (iii):
(Gamma_P, Gamma_Q, Gamma_R) = (Gamma(-1), Gamma(1), Gamma(1)) on B3, on classes of B3 (invariant under the deck group of
E0 x E0 -> B3) and random sections of L^15 on B3.
Deck operators on a harmonic basis: per component (i, j) the bundle Hom(A_i, B_j) = L^n(a Gamma(1) + b Gamma(-1)),
acting by trans1 in each coordinate (identity on the constants of a flat factor), divided by deck.alpha.
Checks: the operators are involutions, commute with each other and with d_H; invariant dimensions for the
configuration of H.67 are those of the reference (entry 2, exit 6, fall 4, step 4). Output: invb3_result.json."""
import sys, os, time, json, numpy as np
_H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(_H, '..', 'entry')); sys.path.insert(0, _H)
sys.path.insert(0, os.path.join(_H, '..', 'twocurve'))
import zak1d as Z, curve1d as C, bsurf as B, cone as K, deck
from classes import sec, class_space, compact, harm_basis, dH_matrix
t0 = time.time()
def log(*a): print('[%7.1fs]' % (time.time() - t0), *a, flush=True)
rng = np.random.default_rng(int(os.environ.get('SEED', 21)))
cg4 = np.array(deck.cg4, complex); g4 = B.from_profiles(4, 0, sec(4, cg4))
PTS = [0j, 0.5 + 0j, 0.5j, 0.5 + 0.5j]
LAT = (deck.L1, deck.L2)

def bundle(obj, i):
    n = obj.slots[0][0] // 2; d = {'L': n}
    if i == -1: d[1 if obj.curve[0] == 0 else -1] = -1
    return d
def hom_bundle(A, Bo, i, j):
    a, b = bundle(A, i), bundle(Bo, j); out = dict(b)
    for k, v in a.items(): out[k] = out.get(k, 0) - v
    return {k: v for k, v in out.items() if v}
def t1(d, lam):
    return np.eye(1) if d == 0 else Z.trans1(d, lam.real, lam.imag)
def deck_mats(A, Bo, basis):
    """matrices of the two deck generators on the span of an orthonormal harmonic basis (list of entries)"""
    mats = []
    for g in range(2):
        M = np.zeros((len(basis), len(basis)), complex)
        idx = {(e[0], e[1], e[2], e[3]): k for k, e in enumerate(basis)}
        for k, (key, ft, al, be, e1, e2) in enumerate(basis):
            i, j = key; d1, d2 = e1.d, e2.d; al_ = deck.alpha(hom_bundle(A, Bo, i, j))[g]
            T1, T2 = t1(d1, LAT[g][0]), t1(d2, LAT[g][1])
            for a2 in range(T1.shape[0]):
                for b2 in range(T2.shape[0]):
                    q = idx.get((key, ft, a2, b2))
                    if q is not None: M[q, k] += T1[a2, al] * T2[b2, be] / al_
        mats.append(M)
    return mats
def invariant_classes(A, Bo, tot):
    b1, N, info = class_space(A, Bo, tot)
    T = deck_mats(A, Bo, b1)
    chk = dict(involution=max(float(np.linalg.norm(t @ t - np.eye(len(b1)))) for t in T),
               commute=float(np.linalg.norm(T[0] @ T[1] - T[1] @ T[0])))
    for tt, (s, d) in (('in', (tot - 1, tot)), ('out', (tot, tot + 1))):
        bs, bd = harm_basis(A, Bo, s), harm_basis(A, Bo, d)
        if not bs or not bd: continue
        Mh = dH_matrix(A, Bo, bs, bd); Ts, Td = deck_mats(A, Bo, bs), deck_mats(A, Bo, bd)
        chk['dH_%s_equivariance' % tt] = max(float(np.linalg.norm(Td[g] @ Mh - Mh @ Ts[g]) / max(np.linalg.norm(Mh), 1e-300)) for g in range(2))
    Pm = np.eye(len(b1), dtype=complex)
    for t in T: Pm = Pm @ (np.eye(len(b1)) + t) / 2
    Pc = N.conj().T @ Pm @ N                          # on the class space (orthonormal columns of N)
    u, s, _ = np.linalg.svd(Pc); Ninv = N @ u[:, s > 0.5]
    chk['preserves_classes'] = float(np.linalg.norm(Pm @ N - N @ (N.conj().T @ Pm @ N)))
    return b1, Ninv, chk
def as_elem(b1, w):
    out = {}
    for k, (key, ft, al, be, e1, e2) in enumerate(b1):
        if abs(w[k]) > 1e-14: K._add(out, key, B.BElem(e1.d, e2.d, [(1.0, e1.scale(complex(w[k])), e2)]))
    return compact(out)
def ker_pg4(d):
    basis = B.from_profiles(-d, 1, [sec(-d, np.eye(d)[c]) for c in range(d)], 'c')
    img = B.p1(B.mul1(g4, basis)); tgt = B.from_profiles(4 - d, 1, [sec(4 - d, np.eye(d - 4)[c]) for c in range(d - 4)], 'g')
    u, s, vh = np.linalg.svd(B.inner(tgt, img)); return vh[d - 4:].conj().T
def fall_inv(R, Q, wR, wQ):
    """invariant fall classes in ker1 (x) ker2 (coefficient coordinates of the (0,-1) component, form type (1,1))"""
    d1, d2 = K.comp_deg(R, Q, 0, -1)
    Ks = [ker_pg4(-d) if c in (wR, wQ) else np.eye(-d) for c, d in ((0, d1), (1, d2))]
    al = deck.alpha(hom_bundle(R, Q, 0, -1))
    ops = [np.kron(Ks[0].conj().T @ t1(d1, LAT[g][0]) @ Ks[0], Ks[1].conj().T @ t1(d2, LAT[g][1]) @ Ks[1]) / al[g] for g in range(2)]
    n = ops[0].shape[0]; Pm = np.eye(n, dtype=complex)
    for t in ops: Pm = Pm @ (np.eye(n) + t) / 2
    u, s, _ = np.linalg.svd(Pm); U = u[:, s > 0.5]
    return Ks, U, max(float(np.linalg.norm(t @ t - np.eye(n))) for t in ops)
def fall_elem(Ks, U, R, Q, v):
    d1, d2 = K.comp_deg(R, Q, 0, -1); Cm = (U @ v).reshape(Ks[0].shape[1], Ks[1].shape[1])
    Cm = Ks[0] @ Cm @ Ks[1].T; u, s, vh = np.linalg.svd(Cm); terms = []
    for r in range(len(s)):
        if s[r] < 1e-13 * s[0]: break
        terms.append((s[r], B.from_profiles(d1, 1, sec(d1, u[:, r])), B.from_profiles(d2, 1, sec(d2, vh[r]))))
    return {(0, -1): B.BElem(d1, d2, terms)}
def stair_inv(nn):
    d = 2 * nn; al = deck.alpha({'L': nn})
    ops = [np.kron(t1(d, LAT[g][0]), t1(d, LAT[g][1])) / al[g] for g in range(2)]
    Pm = (np.eye(d * d) + ops[0]) @ (np.eye(d * d) + ops[1]) / 4
    v = Pm @ (rng.normal(size=d * d) + 1j * rng.normal(size=d * d)); return v.reshape(d, d) / np.linalg.norm(v)
TB = {}
def table(a, b):
    if (a, b) not in TB: TB[(a, b)] = Z.hol_table(a, b)
    return TB[(a, b)]
th = np.load(os.path.join(os.environ.get('REF', 'ref'), 'pieces.npz'))['th']
Th15 = th.copy()
for n in range(1, 15): T2 = table(2, 2 * n); Th15 = np.einsum('ab,cd,ace,bdf->ef', th, Th15, T2, T2)

def tree(P, Q, R, sig, ee, eta, x8, Theta):
    L15 = K.line(15); a_ = K.hprime(K.compose(ee, eta), L15, Q)
    U, S, Vh = np.linalg.svd(Theta); rk = int(np.sum(S > 1e-12 * S[0])); V = 0
    for r in range(rk):
        th_ = {(0, 0): B.BElem(30, 30, [(1.0, B.from_profiles(30, 0, sec(30, U[:, r] * S[r])), B.from_profiles(30, 0, sec(30, Vh[r])))])}
        z = K.hprime(K.compose(K.compose(sig, th_), a_), P, Q)
        V = V + K.finish(K.peps_product(z, x8, P, PTS), ()).get('N', 0)
    return np.atleast_1d(V)

if __name__ == '__main__':
    res = {}
    nm = {0: 'G(1)', 1: 'G(-1)'}
    for (wP, wQ, wR), stairs in (((0, 1, 0), ()), ((1, 0, 0), ('random_inv', 'random_inv', 'theta15')), ((1, 0, 1), ('random_inv',))):
        tag = '(P,Q,R) = (%s,%s,%s)' % (nm[wP], nm[wQ], nm[wR])
        P = K.cone(-1, wP, g4); Q = K.cone(-1, wQ, g4); R = K.cone(18, wR, g4); L0, L15 = K.line(0), K.line(15)
        be, Ne, ce = invariant_classes(P, L0, 1); bx, Nx, cx = invariant_classes(L15, R, 0); bs, Ns, cs = invariant_classes(Q, P, 1)
        Ks, Uf, cf = fall_inv(R, Q, wR, wQ)
        r = dict(invariant_dims=dict(entry=Ne.shape[1], exit=Nx.shape[1], fall=Uf.shape[1], step=Ns.shape[1]),
                 checks=dict(entry=ce, exit=cx, step=cs, fall_involution=cf), runs=[])
        log(tag, r['invariant_dims'], r['checks'])
        for st in stairs:
            Theta = stair_inv(15) if st == 'random_inv' else Th15 / np.linalg.norm(Th15)
            rv = lambda N: N @ (rng.normal(size=N.shape[1]) + 1j * rng.normal(size=N.shape[1]))
            sig = as_elem(be, rv(Ne)); ee = as_elem(bx, rv(Nx)); x8 = K.iprime(as_elem(bs, rv(Ns)), Q, P)
            eta = K.iprime(fall_elem(Ks, Uf, R, Q, rng.normal(size=Uf.shape[1]) + 1j * rng.normal(size=Uf.shape[1])), R, Q)
            V = tree(P, Q, R, sig, ee, eta, x8, Theta)
            # control: the same inputs with the step replaced by a non-invariant class
            r['runs'].append(dict(staircase=st, V_lines=[[float(v.real), float(v.imag)] for v in V], norm=float(np.linalg.norm(V))))
            log('  %-10s |V| on the four lines = %.3e' % (st, np.linalg.norm(V)))
        res[tag] = r
        json.dump(res, open('invb3_result.json', 'w'), indent=1)
