"""Stage 2b backend: the operations of curve1d.py / surface_pm.py on BATCHED one-curve objects.

A BObj(d, deg, labels, sizes, data) is a family of one-curve objects indexed by named batch axes (labels), e.g. the
four entry classes s1 or the fourteen terms r of a staircase. data is a dict  Zak class c -> array (*batch, NT)  for
d != 0, and an array (*batch, 2KM+1, 2NM+1) of Fourier coefficients for d = 0 (conventions of curve1d.py).
Products broadcast over the union of the labels (outer product over distinct labels, diagonal over shared ones), so a
tree evaluated once on labelled inputs gives its values on all products of input basis vectors.
Speed: products evaluate the shifted profiles only on the overlap of their supports; the homotopy D^+ precomputes the
Gauss-Legendre integrals for all grid intervals and runs the exponential recurrence once for the whole batch.
Same algorithms as curve1d.py (checked in test_bsurf.py against curve1d / surface_pm on unbatched inputs)."""
import numpy as np
from math import pi
from scipy.interpolate import CubicSpline
from scipy.signal import fftconvolve
import curve1d as C

T, DT = C.T, C.DT
NT = len(T)
TOL = 1e-17                     # support threshold, relative to the largest value of the object

# ----------------------------------------------------------------------------- labels
def union(l1, l2):
    return tuple(l1) + tuple(l for l in l2 if l not in l1)

def align(arr, lf, lt, nextra):
    """arr has batch axes lf followed by nextra trailing axes; return a view broadcastable to batch axes lt."""
    lf = tuple(lf); keep = [l for l in lt if l in lf]
    perm = [lf.index(l) for l in keep] + list(range(len(lf), len(lf) + nextra))
    a = np.transpose(arr, perm); shp = []; it = iter(a.shape[:len(keep)])
    for l in lt: shp.append(next(it) if l in lf else 1)
    return a.reshape(tuple(shp) + a.shape[len(keep):])

class BObj:
    __slots__ = ('d', 'deg', 'labels', 'sizes', 'data', '_sp')
    def __init__(self, d, deg, labels, sizes, data):
        self.d, self.deg, self.labels, self.sizes, self.data, self._sp = d, deg, tuple(labels), dict(sizes), data, None
    @property
    def bshape(self): return tuple(self.sizes[l] for l in self.labels)
    def scale(self, s):
        if self.d == 0: return BObj(0, self.deg, self.labels, self.sizes, s * self.data)
        return BObj(self.d, self.deg, self.labels, self.sizes, {c: s * w for c, w in self.data.items()})
    def norm(self):
        if self.d == 0: return float(np.sqrt(np.sum(np.abs(self.data) ** 2)))
        return float(np.sqrt(sum(np.sum(np.abs(w) ** 2) * DT for w in self.data.values())))
    # -- cropped splines of each Zak class (support of the whole batch)
    def splines(self):
        if self._sp is None:
            sp = {}; mx = max((np.max(np.abs(w)) for w in self.data.values()), default=0.0)
            for c, w in self.data.items():
                env = np.max(np.abs(w).reshape(-1, NT), axis=0)
                idx = np.nonzero(env > TOL * mx)[0]
                if len(idx) == 0: continue
                i0, i1 = max(idx[0] - 4, 0), min(idx[-1] + 5, NT)
                sp[c] = (T[i0], T[i1 - 1], CubicSpline(T[i0:i1], w[..., i0:i1], axis=-1, extrapolate=False))
            self._sp = sp
        return self._sp

def from_profiles(d, deg, profs, label=None):
    """profs: dict c -> array(NT) (unbatched), or a list of such dicts stacked along a new label."""
    if label is None:
        if d == 0: return BObj(0, deg, (), {}, np.asarray(profs))
        return BObj(d, deg, (), {}, {c: np.asarray(w, complex) for c, w in profs.items()})
    n = len(profs)
    if d == 0: return BObj(0, deg, (label,), {label: n}, np.stack(profs))
    cls = sorted(set().union(*[set(p) for p in profs]))
    data = {c: np.stack([np.asarray(p[c], complex) if c in p else np.zeros(NT, complex) for p in profs]) for c in cls}
    return BObj(d, deg, (label,), {label: n}, data)

def _ev(spl, x):
    lo, hi, sp = spl; y = sp(x); return np.where(np.isnan(y), 0.0, y)

# ----------------------------------------------------------------------------- one-curve operations
def deriv(w):
    out = np.gradient(w, DT, axis=-1, edge_order=2)
    out[..., 2:-2] = (-w[..., 4:] + 8 * w[..., 3:-1] - 8 * w[..., 1:-3] + w[..., :-4]) / (12 * DT)
    return out

def D1(a):
    if a.deg == 1: return None
    if a.d == 0: return BObj(0, 1, a.labels, a.sizes, C._DB * a.data)
    return BObj(a.d, 1, a.labels, a.sizes, {c: 0.5j * (deriv(w) + 2 * pi * a.d * T * w) for c, w in a.data.items()})

def p1(a):
    if a.d == 0:
        P = np.zeros_like(a.data); P[..., C.KM, C.NM] = a.data[..., C.KM, C.NM]; return BObj(0, a.deg, a.labels, a.sizes, P)
    if (a.d > 0 and a.deg == 0) or (a.d < 0 and a.deg == 1):
        g = C.psi0(abs(a.d), T)
        return BObj(a.d, a.deg, a.labels, a.sizes, {c: (np.sum(w * g, axis=-1) * DT)[..., None] * g for c, w in a.data.items()})
    return None

_GLX, _GLW = C.GL_X, C.GL_W
_NODES = (0.5 * (T[:-1] + T[1:]))[:, None] + 0.5 * DT * _GLX[None, :]           # (NT-1, 6)

def _solve(d, F):
    """batched version of curve1d._solve: F (B, NT) -> w (B, NT)."""
    B = F.shape[0]; i0 = NT // 2; w = np.zeros((B, NT), complex)
    env = np.max(np.abs(F), axis=0); idx = np.nonzero(env > TOL * max(env.max(), 1e-300))[0]
    If = np.zeros((B, NT - 1), complex); Ib = np.zeros((B, NT - 1), complex)
    if len(idx):
        j0, j1 = max(idx[0] - 4, 0), min(idx[-1] + 4, NT - 1)            # intervals [T_k, T_k+1], k in [j0, j1)
        sp = CubicSpline(T[j0:j1 + 1], F[:, j0:j1 + 1], axis=-1, extrapolate=False)
        nod = _NODES[j0:j1]; Fn = np.nan_to_num(sp(nod.ravel())).reshape(B, j1 - j0, len(_GLX))
        s2 = nod ** 2; ta2, tb2 = (T[j0:j1] ** 2)[:, None], (T[j0 + 1:j1 + 1] ** 2)[:, None]
        If[:, j0:j1] = np.einsum('m,bkm->bk', _GLW, np.exp(-pi * d * (tb2 - s2))[None] * Fn) * 0.5 * DT
        Ib[:, j0:j1] = -np.einsum('m,bkm->bk', _GLW, np.exp(-pi * d * (ta2 - s2))[None] * Fn) * 0.5 * DT
    Af = np.exp(-pi * d * (T[1:] ** 2 - T[:-1] ** 2)); Ab = 1.0 / Af
    if d > 0:
        for k in range(i0, NT - 1): w[:, k + 1] = Af[k] * w[:, k] - 2j * If[:, k]
        for k in range(i0, 0, -1): w[:, k - 1] = Ab[k - 1] * w[:, k] - 2j * Ib[:, k - 1]
    else:
        wr = np.zeros((B, NT), complex); wl = np.zeros((B, NT), complex)
        for k in range(NT - 1, i0, -1): wr[:, k - 1] = Ab[k - 1] * wr[:, k] - 2j * Ib[:, k - 1]
        for k in range(0, i0): wl[:, k + 1] = Af[k] * wl[:, k] - 2j * If[:, k]
        w[:, i0:] = wr[:, i0:]; w[:, :i0] = wl[:, :i0]; w[:, i0] = 0.5 * (wr[:, i0] + wl[:, i0])
    return w

def h1(a):
    if a.deg == 0: return None
    if a.d == 0:
        W = np.zeros_like(a.data); m = np.abs(C._DB) > 0; W[..., m] = a.data[..., m] / C._DB[m]
        return BObj(0, 0, a.labels, a.sizes, W)
    r = abs(a.d); g = C.psi0(r, T); cls = list(a.data); shp = a.bshape
    F2 = np.concatenate([a.data[c].reshape(-1, NT) for c in cls], axis=0)          # all classes in one batch
    if a.d < 0: F2 = F2 - (np.sum(F2 * g, axis=-1) * DT)[:, None] * g
    w = _solve(a.d, F2)
    if a.d > 0: w = w - (np.sum(w * g, axis=-1) * DT)[:, None] * g
    n = int(np.prod(shp)) if shp else 1
    return BObj(a.d, 0, a.labels, a.sizes, {c: w[i * n:(i + 1) * n].reshape(shp + (NT,)) for i, c in enumerate(cls)})

def _mul_sec(a, b, lt, sizes):
    d1, d2 = a.d, b.d; d = d1 + d2; r1, r2, r = abs(d1), abs(d2), abs(d)
    s1, s2 = a.splines(), b.splines(); shp = tuple(sizes[l] for l in lt); out = {}
    for K in range(r):
        acc = None
        for c1, (lo1, hi1, _) in s1.items():
            # k = c1 + r1 m with a_k = k/d1 - K/d in [lo1 - TM, hi1 + TM]
            kx = sorted((d1 * (lo1 - C.TM - 1 + K / d), d1 * (hi1 + C.TM + 1 + K / d)))
            ks = range(c1 + r1 * int(np.ceil((kx[0] - c1) / r1)), c1 + r1 * int(np.floor((kx[1] - c1) / r1)) + 1, r1)
            for k in ks:
                av = k / d1 - K / d
                if av < lo1 - C.TM - 1e-9 or av > hi1 + C.TM + 1e-9: continue
                c2 = (K - k) % r2
                if c2 not in s2: continue
                lo2, hi2, _ = s2[c2]; bv = (K - k) / d2 - K / d
                tl = max(lo1 - av, lo2 - bv, T[0]); th = min(hi1 - av, hi2 - bv, T[-1])
                if tl > th: continue
                i0 = int(np.searchsorted(T, tl - 1e-12)); i1 = int(np.searchsorted(T, th + 1e-12, side='right'))
                if i1 <= i0: continue
                x = T[i0:i1]
                A = align(_ev(s1[c1], x + av), a.labels, lt, 1); Bv = align(_ev(s2[c2], x + bv), b.labels, lt, 1)
                if acc is None: acc = np.zeros(shp + (NT,), complex)
                acc[..., i0:i1] += A * Bv
        if acc is not None: out[K] = acc
    return out

_EMAT = {}
def _emat(shift):
    key = round(shift, 12)
    if key not in _EMAT: _EMAT[key] = np.exp(2j * pi * np.outer(T - shift, np.arange(-C.NM, C.NM + 1)))   # (NT, 2NM+1)
    return _EMAT[key]

def _mul_flat_sec(F, lf, b, lt, sizes):
    d = b.d; r = abs(d); s2 = b.splines(); shp = tuple(sizes[l] for l in lt); out = {}
    Fa = align(F, lf, lt, 2)
    rows = [K for K in range(-C.KM, C.KM + 1) if np.any(Fa[..., K + C.KM, :])]
    for Cc in range(r):
        acc = np.zeros(shp + (NT,), complex); Em = _emat(Cc / d)
        for K in rows:
            c2 = (Cc - K) % r
            if c2 not in s2: continue
            lo, hi, _ = s2[c2]
            i0 = int(np.searchsorted(T, lo + K / d - 1e-12)); i1 = int(np.searchsorted(T, hi + K / d + 1e-12, side='right'))
            if i1 <= i0: continue
            prof = np.einsum('...n,tn->...t', Fa[..., K + C.KM, :], Em[i0:i1])
            acc[..., i0:i1] += prof * align(_ev(s2[c2], T[i0:i1] - K / d), b.labels, lt, 1)
        out[Cc] = acc
    return out

def _mul_sec_sec_flat(a, b, lt, sizes):
    d = a.d; r = abs(d); s1, s2 = a.splines(), b.splines(); shp = tuple(sizes[l] for l in lt)
    M = 2 * C.NM + 1; eta = np.arange(M) / M; F = np.zeros(shp + (2 * C.KM + 1, M), complex)
    for K in range(-C.KM, C.KM + 1):
        acc = np.zeros(shp + (M,), complex)
        for k in range(-int(r * (C.TM + 2)) - abs(K), int(r * (C.TM + 2)) + abs(K) + 1):
            av, bv = k / d, -(K - k) / d
            c1, c2 = k % r, (K - k) % r
            if c1 not in s1 or c2 not in s2: continue
            if av + 1 < s1[c1][0] or av > s1[c1][1] or bv + 1 < s2[c2][0] or bv > s2[c2][1]: continue
            acc = acc + align(_ev(s1[c1], eta + av), a.labels, lt, 1) * align(_ev(s2[c2], eta + bv), b.labels, lt, 1)
        F[..., K + C.KM, :] = np.fft.fftshift(np.fft.fft(acc, axis=-1), axes=-1) / M
    return F

def mul1(a, b):
    deg = a.deg + b.deg
    if deg > 1: return None
    lt = union(a.labels, b.labels); sizes = dict(a.sizes); sizes.update(b.sizes)
    for l in set(a.labels) & set(b.labels): assert a.sizes[l] == b.sizes[l]
    d = a.d + b.d
    if a.d != 0 and b.d != 0 and d != 0: data = _mul_sec(a, b, lt, sizes)
    elif a.d != 0 and b.d != 0: data = _mul_sec_sec_flat(a, b, lt, sizes)
    elif a.d == 0 and b.d != 0: data = _mul_flat_sec(a.data, a.labels, b, lt, sizes)
    elif a.d != 0 and b.d == 0: data = _mul_flat_sec(b.data, b.labels, a, lt, sizes)
    else:
        A, B = np.broadcast_arrays(align(a.data, a.labels, lt, 2), align(b.data, b.labels, lt, 2))
        full = fftconvolve(A, B, axes=(-2, -1)); data = full[..., C.KM:C.KM + A.shape[-2], C.NM:C.NM + A.shape[-1]]
    return BObj(d, deg, lt, sizes, data)

def values(a, zs):
    """holomorphic-gauge values at the points zs: array (*batch, len(zs))"""
    out = np.zeros(a.bshape + (len(zs),), complex)
    if a.d == 0:
        for q, z in enumerate(zs):
            out[..., q] = np.sum(a.data * np.exp(2j * pi * (C.KS * z.real + C.NS * z.imag)), axis=(-2, -1))
        return out
    r = abs(a.d); sp = a.splines()
    for q, z in enumerate(zs):
        x, eta = z.real, z.imag
        for c, spl in sp.items():
            for m in range(-int(C.TM * r) - 3, int(C.TM * r) + 4):
                k = c + r * m; tt = eta + k / a.d
                if tt < spl[0] or tt > spl[1]: continue
                out[..., q] += _ev(spl, np.array([tt]))[..., 0] * np.exp(2j * pi * k * x)
        out[..., q] *= np.exp(pi * a.d * eta * eta)
    return out

def mean2(a, b):
    """torus mean of a (degree d) times b (degree -d), both sections: array over the union of the labels.
    For two flat objects: the (0,0) Fourier mode of the product."""
    lt = union(a.labels, b.labels); sizes = dict(a.sizes); sizes.update(b.sizes)
    if a.d == 0 and b.d == 0:
        A = align(a.data, a.labels, lt, 2); B = align(b.data, b.labels, lt, 2)
        return np.sum(A * B[..., ::-1, ::-1], axis=(-2, -1))
    assert a.d == -b.d and a.d != 0
    r = abs(a.d); acc = np.zeros(tuple(sizes[l] for l in lt), complex)
    for c, w in a.data.items():
        c2 = (-c) % r
        if c2 in b.data: acc = acc + np.sum(align(w, a.labels, lt, 1) * align(b.data[c2], b.labels, lt, 1), axis=-1) * DT
    return acc

def inner(a, b):
    """L^2 pairing <a, b> = int conj(a) b over E0 (same degree, same form degree): array over the union of labels."""
    lt = union(a.labels, b.labels)
    if a.d == 0:
        return np.sum(np.conj(align(a.data, a.labels, lt, 2)) * align(b.data, b.labels, lt, 2), axis=(-2, -1))
    acc = 0
    for c, w in a.data.items():
        if c in b.data: acc = acc + np.sum(np.conj(align(w, a.labels, lt, 1)) * align(b.data[c], b.labels, lt, 1), axis=-1) * DT
    return acc

# ----------------------------------------------------------------------------- tensor terms on E0 x E0
class BElem:
    """sum of (coef, a, b), a in xi1 and b in xi2, on the diagonal bundle of degrees (d1, d2)"""
    def __init__(self, d1, d2, terms=None): self.d1, self.d2, self.terms = d1, d2, list(terms or [])
    def add(self, o):
        assert (o.d1, o.d2) == (self.d1, self.d2), ((o.d1, o.d2), (self.d1, self.d2)); return BElem(self.d1, self.d2, self.terms + o.terms)
    def scale(self, s): return BElem(self.d1, self.d2, [(s * c, a, b) for c, a, b in self.terms])
    def select(self, pred): return BElem(self.d1, self.d2, [t for t in self.terms if pred(t)])

def fdeg(term): return term[1].deg + term[2].deg

def D(X):
    out = []
    for c, a, b in X.terms:
        da = D1(a)
        if da is not None: out.append((c, da, b))
        db = D1(b)
        if db is not None: out.append((c * (-1) ** a.deg, a, db))
    return BElem(X.d1, X.d2, out)

def h(X):
    out = []
    for c, a, b in X.terms:
        ha = h1(a)
        if ha is not None: out.append((c, ha, b))
        if b.deg == 1:
            pa = p1(a)
            if pa is not None: out.append((c * (-1) ** a.deg, pa, h1(b)))
    return BElem(X.d1, X.d2, out)

def ip(X):
    out = []
    for c, a, b in X.terms:
        pa = p1(a)
        if pa is None: continue
        pb = p1(b)
        if pb is not None: out.append((c, pa, pb))
    return BElem(X.d1, X.d2, out)

def mul(X, Y):
    out = []
    for c, a, b in X.terms:
        for c2, a2, b2 in Y.terms:
            if a.deg + a2.deg > 1 or b.deg + b2.deg > 1: continue
            aa = mul1(a, a2); bb = mul1(b, b2)
            out.append((c * c2 * (-1) ** (b.deg * a2.deg), aa, bb))
    return BElem(X.d1 + Y.d1, X.d2 + Y.d2, out)

def mul_coord(X, which, s):
    """multiply the factor in coordinate `which` (0 = xi1, 1 = xi2) by the unbatched section s (form degree 0)"""
    out = []
    for c, a, b in X.terms:
        if which == 0: out.append((c, mul1(s, a), b))
        else: out.append((c, a, mul1(s, b)))
    dd = (s.d, 0) if which == 0 else (0, s.d)
    return BElem(X.d1 + dd[0], X.d2 + dd[1], out)

def dense(X, pts1, pts2):
    """values at pts1 x pts2 per form type, unbatched elements only (checks)"""
    out = {}
    for c, a, b in X.terms:
        va = values(a, pts1); vb = values(b, pts2)
        key = (a.deg, b.deg); out[key] = out.get(key, 0) + c * np.einsum('...i,...j->...ij', va, vb)
    return out
