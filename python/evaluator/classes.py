"""Generic class spaces of Hom complexes (stage 2b): orthonormal harmonic bases, the matrices of d_H, and the
classes ker d_H perpendicular to im d_H.  Shared by h67.py and b1c1.py."""
import sys, os, numpy as np
_H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(_H, '..', 'entry')); sys.path.insert(0, _H)
import zak1d as Z, curve1d as C, bsurf as B, cone as K
E = lambda n, i: np.eye(n)[i]
grid = lambda S: {c: S.profile(c, C.T) for c in S.terms}
def sec(d, coef, level=0): return grid(Z.level_sec(d, np.asarray(coef, complex), level=level))
def hol(d, coefs, label, deg=0):
    """batched level-0 objects: holomorphic sections (d > 0) or H^1 classes (d < 0, deg = 1)"""
    return B.from_profiles(d, deg, [sec(d, c) for c in coefs], label)
ONE = lambda deg: B.from_profiles(0, deg, np.pad(np.ones((1, 1), complex), ((C.KM, C.KM), (C.NM, C.NM))))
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
def coords(phi, basis, labels=None):
    """coordinates of a harmonic element (unbatched or batched) in an orthonormal basis: array (*labels, n)"""
    vals = []
    for (key, ft, al, be, e1, e2) in basis:
        acc = 0
        X = phi.get(key)
        if X is not None:
            for c, a, b in X.terms:
                if (a.deg, b.deg) != ft or a.d != e1.d or b.d != e2.d: continue
                lt = labels if labels is not None else B.union(a.labels, b.labels)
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


def _bbasis(d, f, label):
    """batched orthonormal harmonic basis of one coordinate (label), or None"""
    if d == 0: return B.from_profiles(0, f, [ONE(f).data], label)
    if (d > 0 and f == 0) or (d < 0 and f == 1):
        return B.from_profiles(d, f, [sec(d, E(abs(d), a)) for a in range(abs(d))], label)
    return None

def compact(phi, tol=1e-13):
    """rewrite an unbatched harmonic element (output of p') as few tensor terms: per component and form type, the
    coefficient matrix in the orthonormal harmonic bases, compressed by its singular value decomposition"""
    out = {}
    for key, X in phi.items():
        groups = {}
        for c, a, b in X.terms:
            assert not a.labels and not b.labels
            groups.setdefault((a.deg, b.deg), []).append((c, a, b))
        terms = []
        for (f1, f2), lst in groups.items():
            e1, e2 = _bbasis(X.d1, f1, 'al'), _bbasis(X.d2, f2, 'be')
            if e1 is None or e2 is None: continue
            Cm = sum(c * np.outer(B.inner(e1, a), B.inner(e2, b)) for c, a, b in lst)
            u, s, vh = np.linalg.svd(Cm)
            for r in range(len(s)):
                if s[r] <= tol * max(s[0], 1e-300): break
                A_ = B.BObj(e1.d, f1, (), {}, (np.tensordot(u[:, r], e1.data, 1)) if e1.d == 0 else {cc: np.tensordot(u[:, r], w, 1) for cc, w in e1.data.items()})
                B_ = B.BObj(e2.d, f2, (), {}, (np.tensordot(vh[r], e2.data, 1)) if e2.d == 0 else {cc: np.tensordot(vh[r], w, 1) for cc, w in e2.data.items()})
                terms.append((s[r], A_, B_))
        if terms: out[key] = B.BElem(X.d1, X.d2, terms)
    return out
