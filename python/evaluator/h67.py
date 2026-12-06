"""Acceptance test of stage 2b: Proposition H.67 (m:prop-b3factor) from the general cone evaluator.

The term p(h3(x1 h1(x2 h1(x3 h2(x4 h2(x5 h3(x6 x7)))))) x8) on B3 is evaluated as the tree
        V = p_eps( h'( (sigma . Theta) . h'(e . eta) ) . x8 )
in the Hom complexes of the Koszul cones P = K_{Gamma(1)} (x) L^-1, R = K_{Gamma(1)} (x) L^18, Q = K_{Gamma(-1)} (x) L^-1,
with every component kept: the leaves are i'(c) for harmonic classes c, the homotopies are the perturbed ones h', the
root is p_eps of Lemma m:lem-rootproj. Nothing of the reduction formula of b3factor.py is used.
Class spaces: ker d_H perpendicular to im d_H, computed here for the entry, exit and step; for the fall, d_H is checked
to vanish on K1 (x) K2. Inputs taken from the reference run (python/entry/b3factor.py odd, file pieces.npz): the
staircase Theta, the coefficient bases C1, K1, K2, W4 and g4, and, for the comparison only, its cover tensor and its
deck-invariant bases. Output: h67_result.json."""
import sys, os, time, json, numpy as np
_H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(_H, '..', 'entry')); sys.path.insert(0, _H)
sys.path.insert(0, os.path.join(_H, '..', 'twocurve'))
import zak1d as Z, curve1d as C, bsurf as B, cone as K, deck
t0 = time.time()
def log(*a): print('[%7.1fs]' % (time.time() - t0), *a, flush=True)
REF = os.environ.get('REF', 'ref')     # directory where `python3 ../entry/b3factor.py odd` was run
P_ = np.load(os.path.join(REF, 'pieces.npz')); Vref = np.load(os.path.join(REF, 'cover_tensor_odd.npy'))
Wref = np.load(os.path.join(REF, 'B3_factor_odd.npy'))
C1, K1, K2, W4, cg4, Theta = (P_[k] for k in ('C1', 'K1', 'K2', 'W4', 'cg4', 'Theta'))
E = lambda n, i: np.eye(n)[i]
grid = lambda S: {c: S.profile(c, C.T) for c in S.terms}
def sec(d, coef, level=0): return grid(Z.level_sec(d, np.asarray(coef, complex), level=level))
def hol(d, coefs, label, deg=0):
    """batched level-0 objects: holomorphic sections (d > 0) or H^1 classes (d < 0, deg = 1)"""
    return B.from_profiles(d, deg, [sec(d, c) for c in coefs], label)
ONE = lambda deg: B.from_profiles(0, deg, np.pad(np.ones((1, 1), complex), ((C.KM, C.KM), (C.NM, C.NM))))
PTS = [0j, 0.5 + 0j, 0.5j, 0.5 + 0.5j]
g4 = B.from_profiles(4, 0, sec(4, cg4))
P = K.cone(-1, 0, g4, 'P'); R = K.cone(18, 0, g4, 'R'); Q = K.cone(-1, 1, g4, 'Q')
L0, L15 = K.line(0, 'L0'), K.line(15, 'L15')
res = {}

# ------------------------------------------------------------------ harmonic bases and d_H
def basis1(d, f):
    """orthonormal harmonic basis of one coordinate: list of unbatched BObj"""
    if d == 0: return [ONE(f)]
    if (d > 0 and f == 0) or (d < 0 and f == 1): return [B.from_profiles(d, f, sec(d, E(abs(d), a))) for a in range(abs(d))]
    return []
def harm_basis(A, Bo, total):
    out = []
    for i in A.slots:
        for j in Bo.slots:
            f = total - (j - i); d1, d2 = K.comp_deg(A, Bo, i, j)
            for f1 in (0, 1):
                f2 = f - f1
                if f2 not in (0, 1): continue
                b1, b2 = basis1(d1, f1), basis1(d2, f2)
                for al, e1 in enumerate(b1):
                    for be, e2 in enumerate(b2): out.append(((i, j), (f1, f2), al, be, e1, e2))
    return out
def as_hom(entry):
    key, _, _, _, e1, e2 = entry; return {key: B.BElem(e1.d, e2.d, [(1.0, e1, e2)])}
def coords(phi, basis):
    """coordinates of a harmonic element (unbatched or batched) in an orthonormal basis: array (*labels, n)"""
    vals = []
    for (key, ft, al, be, e1, e2) in basis:
        acc = 0
        X = phi.get(key)
        if X is not None:
            for c, a, b in X.terms:
                if (a.deg, b.deg) != ft or a.d != e1.d or b.d != e2.d: continue
                lt = B.union(a.labels, b.labels)
                acc = acc + c * B.align(np.asarray(B.inner(e1, a)), a.labels, lt, 0) * B.align(np.asarray(B.inner(e2, b)), b.labels, lt, 0)
        vals.append(acc)
    return vals
def dH_matrix(A, Bo, src, dst):
    M = np.zeros((len(dst), len(src)), complex)
    for k, e in enumerate(src):
        cs = coords(K.dH(as_hom(e), A, Bo), dst); M[:, k] = [complex(np.squeeze(c)) if not np.isscalar(c) else c for c in cs]
    return M
def class_space(A, Bo, total):
    b0, b1, b2 = harm_basis(A, Bo, total - 1), harm_basis(A, Bo, total), harm_basis(A, Bo, total + 1)
    Min = dH_matrix(A, Bo, b0, b1) if b0 else np.zeros((len(b1), 0))
    Mout = dH_matrix(A, Bo, b1, b2) if b2 else np.zeros((0, len(b1)))
    # ker Mout intersected with (im Min)^perp: null space of [Mout; Min^H]
    S = np.vstack([Mout, Min.conj().T]) if (Mout.size or Min.size) else np.zeros((0, len(b1)))
    u, s, vh = np.linalg.svd(S) if S.size else (None, np.zeros(0), np.eye(len(b1)))
    tol = 1e-6 * (s[0] if len(s) else 1); rank = int(np.sum(s > tol))
    N = vh[rank:].conj().T
    info = dict(dims=(len(b0), len(b1), len(b2)), rank_in=int(np.linalg.matrix_rank(Min, 1e-6 * max(np.abs(Min).max(), 1e-300))) if Min.size else 0,
                rank_out=int(np.linalg.matrix_rank(Mout, 1e-6 * max(np.abs(Mout).max(), 1e-300))) if Mout.size else 0,
                sv_gap=(float(s[rank - 1]) if rank else None, float(s[rank]) if rank < len(s) else 0.0), classes=N.shape[1])
    return b1, N, info

def principal(Ub, Uref):
    """largest principal angle (sine) between the column spans"""
    qa, _ = np.linalg.qr(Ub); qb, _ = np.linalg.qr(Uref)
    s = np.linalg.svd(qa.conj().T @ qb, compute_uv=False); return float(np.sqrt(max(0.0, 1 - s.min() ** 2)))

# entry Ext^1(P, L0) and exit Ext^0(L15, R): generic class spaces against C1 (x) H^0(2), C1 (x) H^0(6)
for tag, (A, Bo, tot, n2) in {'entry': (P, L0, 1, 2), 'exit': (L15, R, 0, 6)}.items():
    b1, N, info = class_space(A, Bo, tot)
    ref = np.zeros((len(b1), 4 * n2), complex)
    idx = {(e[2], e[3]): k for k, e in enumerate(b1) if e[0] == ((-1, 0) if tag == 'entry' else (0, 0)) and e[1] == (0, 0)}
    for s1 in range(4):
        for s2 in range(n2):
            for a in range(6): ref[idx[(a, s2)], s1 * n2 + s2] = C1[a, s1]
    info['max_principal_angle_sine_vs_reference'] = principal(N, ref); res[tag] = info
    log(tag, info)

# fall: d_H vanishes on K1 (x) K2 (and not on generic harmonic classes)
kap = {(0, -1): B.BElem(-38, -42, [(1.0, hol(-38, K1.T, 'k1', 1), hol(-42, K2.T, 'k2', 1))])}
dk = K.dH(kap, R, Q)
rnd = np.random.default_rng(2)
kr = {(0, -1): B.BElem(-38, -42, [(1.0, B.from_profiles(-38, 1, sec(-38, rnd.normal(size=38))), B.from_profiles(-42, 1, sec(-42, rnd.normal(size=42))))])}
dkr = K.dH(kr, R, Q)
_rq = np.random.default_rng(9); QP1 = [complex(*_rq.uniform(0, 1, 2)) for _ in range(3)]; QP2 = [complex(*_rq.uniform(0, 1, 2)) for _ in range(3)]
def hsize(phi, labels=('x', 'k1', 'k2')):
    """L^2 size of the values at 3 x 3 random points, terms summed first (so that cancellations count)"""
    tot = 0.0
    for key, X in phi.items():
        acc = {}
        for c, a, b in X.terms:
            va = B.align(B.values(a, QP1), a.labels, labels, 1); vb = B.align(B.values(b, QP2), b.labels, labels, 1)
            k = (a.deg, b.deg); acc[k] = acc.get(k, 0) + c * va[..., :, None] * vb[..., None, :]
        tot += sum(float(np.sum(np.abs(v) ** 2)) for v in acc.values())
    return float(np.sqrt(tot))
res['fall'] = dict(dH_on_K1xK2_relative=hsize(dk) / hsize(kap), dH_on_random_relative=hsize(dkr) / hsize(kr))
log('fall', res['fall'])

# step Ext^1(Q, P): generic classes, cocycles i'(c), batched over the label x
b1, Nst, info = class_space(Q, P, 1); res['step'] = info; log('step', info)
nx = Nst.shape[1]
cst = {}
for k, (key, ft, al, be, e1, e2) in enumerate(b1):
    coef = Nst[k]
    if np.max(np.abs(coef)) < 1e-14: continue
    a = e1.scale(1.0); a = B.BObj(a.d, a.deg, ('x',), {'x': nx}, (coef[:, None, None] * a.data[None]) if a.d == 0 else {c: coef[:, None] * w[None] for c, w in a.data.items()})
    K._add(cst, key, B.BElem(e1.d, e2.d, [(1.0, a, e2)]))
x8 = K.iprime(cst, Q, P)
Dx8 = K.D(x8, Q, P)
res['step']['cocycle_|D x8|/|x8|'] = hsize(Dx8) / max(hsize(x8), 1e-300)
log('step cocycles: components', sorted(x8), '|D x8|/|x8| = %.2e' % res['step']['cocycle_|D x8|/|x8|'])

# data of the step classes in the coordinates of the reference: (-1, 0) component = sum chi(xi1) (x) w(xi2),
# w on the basis W4 (3, level 0), -omega0 (level 1); also g4 and a residual
om = B.from_profiles(4, 0, sec(4, cg4 / (1j * np.sqrt(4 * np.pi)), level=1)).scale(-1.0)
wb = [B.from_profiles(4, 0, sec(4, W4[:, i])) for i in range(3)] + [om, B.from_profiles(4, 0, sec(4, cg4 / np.linalg.norm(cg4)))]
G = np.array([[complex(B.inner(p, q)) for q in wb] for p in wb])
X = np.zeros((nx, 4, 5), complex); r2 = np.zeros(nx); b2 = np.zeros(nx)
for c, a, b in x8[(-1, 0)].terms:
    va = np.broadcast_to(B.align(B.values(a, PTS), a.labels, ('x',), 1), (nx, 4))
    ib = np.stack([np.broadcast_to(B.align(np.asarray(B.inner(q, b)), b.labels, ('x',), 0), (nx,)) for q in wb])   # (5, nx)
    co = np.linalg.solve(G, ib)
    X += c * np.einsum('xj,wx->xjw', va, co)
    nb = np.broadcast_to(B.align(np.asarray(B.inner(b, b)), b.labels, ('x',), 0), (nx,)).real
    pr = np.real(np.einsum('wx,wv,vx->x', np.conj(co), G, co)); r2 += np.maximum(nb - pr, 0) * abs(c) ** 2; b2 += nb * abs(c) ** 2
res['step']['w_outside_span(W4,omega0,g4)_relative'] = float(np.sqrt(r2.sum() / max(b2.sum(), 1e-300)))
res['step']['g4_component_relative'] = float(np.linalg.norm(X[..., 4]) / np.linalg.norm(X))
log('step data: residual outside span %.2e, g4 component %.2e' % (res['step']['w_outside_span(W4,omega0,g4)_relative'], res['step']['g4_component_relative']))
Mdata = X[..., :4].reshape(nx, 16).T            # column x = data (j, w) of the class x
res['step']['data_map_singular_values'] = [float(v) for v in np.linalg.svd(Mdata, compute_uv=False)]

if os.environ.get('STOP') == 'classes':
    json.dump(res, open('h67_classes.json', 'w'), indent=1, default=str); sys.exit(0)
# ------------------------------------------------------------------ the tree
sig = {(-1, 0): B.BElem(6, 2, [(1.0, hol(6, C1.T, 's1'), hol(2, np.eye(2), 's2'))])}
ee = {(0, 0): B.BElem(6, 6, [(1.0, hol(6, C1.T, 'u1'), hol(6, np.eye(6), 'u2'))])}
eta = K.iprime(kap, R, Q)
res['fall']['cocycle_|D eta|/|eta|'] = hsize(K.D(eta, R, Q)) / hsize(eta)
log('fall cocycle components', sorted(eta), '|D eta|/|eta| = %.2e' % res['fall']['cocycle_|D eta|/|eta|'])
inner_ = K.compose(ee, eta)
a_ = K.hprime(inner_, L15, Q)
log('inner edge a = h\'(e eta): components', {k: len(v.terms) for k, v in a_.items()})
U, S, Vh = np.linalg.svd(Theta); rk = int(np.sum(S > 1e-12 * S[0])); log('staircase rank', rk)
OUT = ('s1', 's2', 'u1', 'u2', 'k1', 'k2', 'x')
Vgen = {'N': 0, 'H1': 0}
for r in range(rk):
    th = {(0, 0): B.BElem(30, 30, [(1.0, B.from_profiles(30, 0, sec(30, U[:, r] * S[r])), B.from_profiles(30, 0, sec(30, Vh[r])))])}
    st = K.compose(sig, th)                          # sigma . Theta_r in Hom(P, L15)
    Y = K.compose(st, a_)                            # in Hom(P, Q)
    z = K.hprime(Y, P, Q)
    parts = K.finish(K.peps_product(z, x8, P, PTS), OUT)
    for k in parts: Vgen[k] = Vgen[k] + parts[k]
    log('r = %d: z components %s, |V_N| so far %.4e' % (r, {k: len(v.terms) for k, v in z.items()}, np.linalg.norm(Vgen['N'])))
VN = np.broadcast_to(Vgen['N'], tuple([4, 2, 4, 6, 4, 4, nx, 4])) if not np.isscalar(Vgen['N']) else np.zeros((4, 2, 4, 6, 4, 4, nx, 4))
res['H1_part_norm'] = float(np.linalg.norm(Vgen['H1'])) if not np.isscalar(Vgen['H1']) else 0.0
np.save('h67_Vgen.npy', VN)

# ------------------------------------------------------------------ comparison with the reference
# reference cover tensor Vref[s1,s2,u1,u2,k1,k2,w,j]; generic V[..., x, j] should be sum_w X[x,j,w] Vref[..., w, j]
pred = np.einsum('xjw,abcdefwj->abcdefxj', X[..., :4], Vref)
res['cover_tensor_rel_diff'] = float(np.linalg.norm(VN - pred) / np.linalg.norm(pred))
log('generic vs reference cover tensor (through the step data): rel diff %.3e' % res['cover_tensor_rel_diff'])
# B3 factor in the reference normalisation: step classes with data Xinv
L1, L2 = deck.L1, deck.L2
def T1D(d, lam, Qm=None):
    Tm = Z.trans1(d, lam.real, lam.imag); return Tm if Qm is None else Qm.conj().T @ Tm @ Qm
def inv_basis(ops, n):
    Pm = np.eye(n, dtype=complex)
    for Tm in ops: Pm = Pm @ (np.eye(n) + Tm) / 2
    u, s, _ = np.linalg.svd(Pm); return u[:, s > 0.5]
def deck_ops(coef, f1, f2):
    a1, a2 = deck.alpha(coef); return [np.kron(f1(L1[0]), f2(L1[1])) / a1, np.kron(f1(L2[0]), f2(L2[1])) / a2]
def perm(l):
    Pm = np.zeros((4, 4))
    for i, c in enumerate(PTS):
        cc = c + l; cc = complex(cc.real % 1, cc.imag % 1); j = min(range(4), key=lambda q: abs(PTS[q] - cc)); Pm[i, j] = 1
    return Pm
def omega_op(l):
    Tm = Z.trans1(4, l.real, l.imag); lam = (Tm @ cg4) @ np.conj(cg4) / np.vdot(cg4, cg4)
    return np.block([[W4.conj().T @ Tm @ W4, np.zeros((3, 1))], [np.zeros((1, 3)), np.array([[lam]])]])
Sinv = inv_basis(deck_ops({'L': 1, 1: 1}, lambda l: T1D(6, l, C1), lambda l: T1D(2, l)), 8)
Einv = inv_basis(deck_ops({'L': 3}, lambda l: T1D(6, l, C1), lambda l: T1D(6, l)), 24)
Kinv = inv_basis(deck_ops({'L': -19, -1: -1}, lambda l: T1D(-38, l, K1), lambda l: T1D(-42, l, K2)), 16)
Xinv = inv_basis(deck_ops({-1: 1}, perm, omega_op), 16)
Y = np.linalg.lstsq(Mdata, Xinv, rcond=None)[0]              # generic step classes with the reference data
res['step']['Xinv_in_span_of_generic_data'] = float(np.linalg.norm(Mdata @ Y - Xinv) / np.linalg.norm(Xinv))
Vx = np.einsum('abcdefxj,xy->abcdefyj', VN, Y)
Wg = np.einsum('stuvklxj,stp,uvq,klr,xy->pqryj', Vx, Sinv.reshape(4, 2, -1), Einv.reshape(4, 6, -1), Kinv.reshape(4, 4, -1), np.eye(Xinv.shape[1]), optimize=True)
W0 = Wg[..., 0]; sv = np.linalg.svd(W0.reshape(W0.shape[0] * W0.shape[1], -1), compute_uv=False)
res['B3_tensor_rel_diff_vs_reference'] = float(np.linalg.norm(Wg - Wref) / np.linalg.norm(Wref))
res['line0_norm'] = float(np.linalg.norm(W0)); res['line0_rank'] = int(np.sum(sv > 1e-8 * sv[0])); res['line0_top_sv'] = float(sv[0])
res['reference'] = dict(line0_norm=float(np.linalg.norm(Wref[..., 0])), top_sv=float(np.linalg.svd(Wref[..., 0].reshape(12, -1), compute_uv=False)[0]))
sg = np.sign(np.real(np.vdot(pred, VN)))
res['global_sign_generic_vs_reference'] = int(sg)
res['cover_tensor_rel_diff_after_sign'] = float(np.linalg.norm(VN - sg * pred) / np.linalg.norm(pred))
res['B3_tensor_rel_diff_after_sign'] = float(np.linalg.norm(Wg - sg * Wref) / np.linalg.norm(Wref))
np.savez('h67_data.npz', X=X, Mdata=Mdata, Y=Y, Wg=Wg)
res['time_s'] = time.time() - t0
log('H.67 from the general evaluator: line-0 norm %.6f (reference %.6f), rank %d, top singular value %.6f; B3 tensor rel diff after the global sign %+d: %.2e'
    % (res['line0_norm'], res['reference']['line0_norm'], res['line0_rank'], res['line0_top_sv'], res['global_sign_generic_vs_reference'], res['B3_tensor_rel_diff_after_sign']))
json.dump(res, open('h67_result.json', 'w'), indent=1, default=str)
