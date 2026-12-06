"""Stage 2a of the general evaluator: elements of the Dolbeault complexes of diagonal line bundles on the cover
E0 x E0 (the product model of Proposition m:prop-flat), as finite sums of tensor terms a (x) b of one-curve objects.
A one-curve object is Obj(d, deg, data): degree d of the bundle, form degree deg in {0, 1} (1 = coefficient of
d xi-bar), data = dict of Zak-class grid profiles (d != 0) or a Fourier array (d = 0), as in curve1d.py.
On tensor terms (Koszul signs, |a| = deg of a):
   D(a (x) b)  = Da (x) b + (-1)^|a| a (x) Db
   h(a (x) b)  = h1 a (x) b + (-1)^|a| i1 p1 a (x) h2 b          (the Kunneth homotopy h1 (x) 1 + i1 p1 (x) h2)
   ip(a (x) b) = p1 a (x) p2 b
   (a (x) b)(a' (x) b') = (-1)^{|b||a'|} (a a') (x) (b b').
Checked in test_surface_pm.py: D h + h D = 1 - ip, h h = 0, p h = 0, h ip = 0 and the Leibniz rule."""
import numpy as np
import curve1d as C

class Obj:
    __slots__ = ('d', 'deg', 'data')
    def __init__(self, d, deg, data): self.d, self.deg, self.data = d, deg, data
    def zero(self): return Obj(self.d, self.deg, np.zeros_like(self.data) if self.d == 0 else {})
    def scale(self, s):
        return Obj(self.d, self.deg, s * self.data if self.d == 0 else {c: s * w for c, w in self.data.items()})
    def add(self, o):
        assert (o.d, o.deg) == (self.d, self.deg)
        if self.d == 0: return Obj(0, self.deg, self.data + o.data)
        out = dict(self.data)
        for c, w in o.data.items(): out[c] = out[c] + w if c in out else w
        return Obj(self.d, self.deg, out)
    def norm(self):
        if self.d == 0: return float(np.sqrt(np.sum(np.abs(self.data) ** 2)))
        return float(np.sqrt(sum(np.sum(np.abs(w) ** 2) * C.DT for w in self.data.values())))

def D1(a):
    if a.deg == 1: return None
    if a.d == 0: return Obj(0, 1, C.flat_dbar(a.data))
    return Obj(a.d, 1, C.dbar(a.d, a.data))

def h1(a):
    if a.deg == 0: return None
    if a.d == 0: return Obj(0, 0, C.flat_h(a.data))
    return Obj(a.d, 0, C.h(a.d, a.data))

def p1(a):
    """harmonic projection: sections of d > 0, forms of d < 0 (level 0); constants for d = 0; else zero"""
    if a.d == 0: return Obj(0, a.deg, C.flat_p(a.data))
    if (a.d > 0 and a.deg == 0) or (a.d < 0 and a.deg == 1):
        g = C.psi0(abs(a.d), C.T)
        return Obj(a.d, a.deg, {c: (np.sum(w * g) * C.DT) * g for c, w in a.data.items()})
    return None

def mul1(a, b):
    d = a.d + b.d; deg = a.deg + b.deg
    if deg > 1: return None
    if a.d != 0 and b.d != 0 and d != 0: data = C.mul(a.d, a.data, b.d, b.data)
    elif a.d != 0 and b.d != 0: data = C.mul_sec_sec_flat(a.d, a.data, b.data)
    elif a.d == 0 and b.d != 0: data = C.mul_flat_sec(a.data, b.d, b.data)
    elif a.d != 0 and b.d == 0: data = C.mul_flat_sec(b.data, a.d, a.data)
    else: data = _flat_flat(a.data, b.data)
    return Obj(d, deg, data)

def _flat_flat(F, G):
    from scipy.signal import fftconvolve
    full = fftconvolve(F, G)                    # indices shift by (KM, NM)
    return full[C.KM:C.KM + F.shape[0], C.NM:C.NM + F.shape[1]]

class Elem:
    """sum of (coef, a, b) on the bundle (d1, d2); total form degree may be mixed across terms"""
    def __init__(self, d1, d2, terms=None): self.d1, self.d2, self.terms = d1, d2, list(terms or [])
    def add(self, o): assert (o.d1, o.d2) == (self.d1, self.d2); return Elem(self.d1, self.d2, self.terms + o.terms)
    def scale(self, s): return Elem(self.d1, self.d2, [(s * c, a, b) for c, a, b in self.terms])
    def by_type(self):
        """collapse to one tensor term per form type when the factors can be summed exactly is not possible in
        general; instead expand into a dense representation for comparisons (small test sizes only)."""
        return self.terms

def D(X):
    out = []
    for c, a, b in X.terms:
        da = D1(a)
        if da is not None: out.append((c, da, b))
        db = D1(b)
        if db is not None: out.append((c * (-1) ** a.deg, a, db))
    return Elem(X.d1, X.d2, out)

def h(X):
    out = []
    for c, a, b in X.terms:
        ha = h1(a)
        if ha is not None: out.append((c, ha, b))
        pa = p1(a); hb = h1(b)
        if pa is not None and hb is not None: out.append((c * (-1) ** a.deg, pa, hb))
    return Elem(X.d1, X.d2, out)

def ip(X):
    out = []
    for c, a, b in X.terms:
        pa, pb = p1(a), p1(b)
        if pa is not None and pb is not None: out.append((c, pa, pb))
    return Elem(X.d1, X.d2, out)

def mul(X, Y):
    out = []
    for c, a, b in X.terms:
        for c2, a2, b2 in Y.terms:
            aa = mul1(a, a2); bb = mul1(b, b2)
            if aa is None or bb is None: continue
            out.append((c * c2 * (-1) ** (b.deg * a2.deg), aa, bb))
    return Elem(X.d1 + Y.d1, X.d2 + Y.d2, out)

# ---------------------------------------------------------------- dense evaluation for checks
def dense(X, pts1, pts2):
    """values (holomorphic gauge) of each form type at the grid of points pts1 x pts2: dict type -> array"""
    out = {}
    for c, a, b in X.terms:
        va = np.array([_val(a, z) for z in pts1]); vb = np.array([_val(b, z) for z in pts2])
        key = (a.deg, b.deg); out[key] = out.get(key, 0) + c * np.outer(va, vb)
    return out

def _val(a, z):
    if a.d == 0: return C.eval_flat(a.data, z)
    return C.eval_sec(a.d, a.data, z)
