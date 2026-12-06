"""Stage 2b of the general evaluator: Hom complexes between line bundles and Koszul cones on E0 x E0.

An object is a line bundle (one slot 0) or a Koszul cone [A_{-1} --s_Gamma--> A_0] of a diagonal curve Gamma(1) =
{g4(xi1) = 0} or Gamma(-1) = {g4(xi2) = 0}; slot bundles are given by their degrees (d1, d2) on the cover.
An element of Hom(A, B) is a dict (i, j) -> BElem (bsurf.py), the component from slot i of A to slot j of B, a form of
degree f on the bundle B_j - A_i, of total degree j - i + f.

Conventions (path order: a product phi.psi means phi first, then psi):
   (phi.psi)_{il} = sum_j (-1)^{(j-i) f(psi_jl)} phi_ij psi_jl            (forms multiplied in surface_pm/bsurf order)
   D phi = dbar phi + delta' phi,   delta' phi = delta_A.phi - (-1)^{|phi|} phi.delta_B,
with delta the component (-1, 0) of a cone, multiplication by s_Gamma. D is a derivation of the product and D^2 = 0.
The unperturbed retraction is componentwise (Kunneth homotopy of bsurf); the perturbation lemma gives
   h' = sum (-h delta')^k h,   i' = sum (-h delta')^k i,   p' = p sum (-delta' h)^k,   d_H = p delta' i'.
The root projection p_eps of Lemma m:lem-rootproj: compose with the augmentation (restriction of slot 0 to Gamma) and
project harmonically on Gamma; on the cover Gamma(1) is the four lines xi1 = c_j (c_j the zeros of g4), so the part in
H^0(N_Gamma) is  V_j = harmonic part in xi2 of the (-1, 0) component restricted to xi1 = c_j.
Checked in test_cone.py."""
import numpy as np
import bsurf as B

class Obj:
    def __init__(self, slots, curve=None, name=''):
        """slots: dict i -> (d1, d2); curve: (which, s) with s an unbatched bsurf.BObj (the section g4) or None"""
        self.slots, self.curve, self.name = dict(slots), curve, name

def line(n, name=''):
    return Obj({0: (2 * n, 2 * n)}, None, name)

def cone(n, which, g4, name=''):
    d = (2 * n - 4, 2 * n) if which == 0 else (2 * n, 2 * n - 4)
    return Obj({-1: d, 0: (2 * n, 2 * n)}, (which, g4), name)

def comp_deg(A, Bo, i, j):
    return (Bo.slots[j][0] - A.slots[i][0], Bo.slots[j][1] - A.slots[i][1])

def _add(out, key, X):
    out[key] = out[key].add(X) if key in out else X

def add(*phis):
    out = {}
    for phi in phis:
        for k, X in phi.items(): _add(out, k, X)
    return out

def scale(phi, s): return {k: X.scale(s) for k, X in phi.items()}
def nonempty(phi): return {k: X for k, X in phi.items() if X.terms}
def drop_f0(phi): return nonempty({k: X.select(lambda t: B.fdeg(t) > 0) for k, X in phi.items()})

def dbar(phi): return nonempty({k: B.D(X) for k, X in phi.items()})
def h(phi): return nonempty({k: B.h(X) for k, X in phi.items()})
def ip(phi): return nonempty({k: B.ip(X) for k, X in phi.items()})

def delta(phi, A, Bo):
    out = {}
    if A.curve is not None:
        which, s = A.curve
        for (i, l), X in phi.items():
            if i != 0: continue
            Y = B.mul_coord(BElemSigned(X, lambda t: (-1) ** B.fdeg(t)), which, s)
            _add(out, (-1, l), Y)
    if Bo.curve is not None:
        which, s = Bo.curve
        for (i, j), X in phi.items():
            if j != -1: continue
            Y = B.mul_coord(BElemSigned(X, lambda t, i=i: -(-1) ** ((-1 - i) + B.fdeg(t))), which, s)
            _add(out, (i, 0), Y)
    return nonempty(out)

def BElemSigned(X, sgn):
    return B.BElem(X.d1, X.d2, [(sgn((c, a, b)) * c, a, b) for c, a, b in X.terms])

def D(phi, A, Bo): return add(dbar(phi), delta(phi, A, Bo))

def compose(phi, psi):
    out = {}
    for (i, j), X in phi.items():
        for (j2, l), Y in psi.items():
            if j2 != j: continue
            ev = Y.select(lambda t: B.fdeg(t) % 2 == 0); od = Y.select(lambda t: B.fdeg(t) % 2 == 1)
            if ev.terms: _add(out, (i, l), B.mul(X, ev))
            if od.terms: _add(out, (i, l), B.mul(X, od).scale((-1) ** (j - i)))
    return nonempty(out)

def hprime(phi, A, Bo, kmax=6):
    X = h(phi); out = X
    for _ in range(kmax):
        Xf = drop_f0(X)                      # delta' keeps the form degree and h kills form degree 0
        if not Xf: break
        X = scale(h(delta(Xf, A, Bo)), -1)
        if not X: break
        out = add(out, X)
    return out

def iprime(c, A, Bo, kmax=6):
    X = c; out = c
    for _ in range(kmax):
        Xf = drop_f0(X)
        if not Xf: break
        X = scale(h(delta(Xf, A, Bo)), -1)
        if not X: break
        out = add(out, X)
    return out

def pprime(phi, A, Bo, kmax=6):
    acc = ip(phi); Y = phi
    for _ in range(kmax):
        Y = scale(delta(h(Y), A, Bo), -1)
        if not Y: break
        acc = add(acc, ip(Y))
    return acc

def dH(c, A, Bo): return pprime(delta(iprime(c, A, Bo), A, Bo), A, Bo)

# ------------------------------------------------------------------ root projection
def _collect(parts, key, labels, arr):
    parts.setdefault(key, []).append((labels, arr))

def finish(parts, out_labels):
    """sum the collected arrays after aligning them to out_labels (+ trailing point axis)"""
    res = {}
    for key, lst in parts.items():
        tot = 0
        for labels, arr in lst:
            assert set(labels) <= set(out_labels), (labels, out_labels)
            tot = tot + B.align(arr, labels, out_labels, 1)
        res[key] = tot
    return res

def peps_product(z, x, P, pts):
    """p_eps of the product z.x in End(P), P a cone of Gamma(1) or Gamma(-1), without forming the product:
    restriction to the lines of Gamma is multiplicative and the harmonic projection along them is the torus mean.
    Returns parts 'N' (H^0(N_Gamma), from the component (-1, 0), form degree 0) and 'H1' (H^1(O_Gamma), from (0, 0),
    form degree 1), each a list of (labels, array[..., point])."""
    which = P.curve[0]; parts = {}
    for (i, j), X in z.items():
        for (j2, l), Y in x.items():
            if j2 != j or l != 0: continue
            for c, a, b in X.terms:
                for c2, a2, b2 in Y.terms:
                    f = a.deg + b.deg + a2.deg + b2.deg
                    key = 'N' if (i == -1 and f == 0) else ('H1' if (i == 0 and f == 1) else None)
                    if key is None: continue
                    u, u2, v, v2 = (a, a2, b, b2) if which == 0 else (b, b2, a, a2)
                    if u.deg + u2.deg != 0: continue                  # d xi-bar of the normal coordinate restricts to 0
                    sgn = c * c2 * (-1) ** (b.deg * a2.deg) * (-1) ** ((j - i) * (a2.deg + b2.deg))
                    lu = B.union(u.labels, u2.labels)
                    val = B.align(B.values(u, pts), u.labels, lu, 1) * B.align(B.values(u2, pts), u2.labels, lu, 1)
                    m = B.mean2(v, v2); lv = B.union(v.labels, v2.labels); lt = B.union(lu, lv)
                    arr = B.align(val, lu, lt, 1) * B.align(m, lv, lt, 0)[..., None]
                    _collect(parts, key, lt, sgn * arr)
    return parts

ROOTKEY = {
    # proj -> (i, l, f) -> part.  p_eps reads the components entering slot 0 (augmentation P -> O_Gamma (x) A_0);
    # p' is p_eps of the transposed element on the dual cone P^v[1], whose slot 0 is A_{-1}^v: it reads the components
    # leaving slot -1.  The N part, component (-1, 0) of form degree 0, is common to both.
    'eps': {(0, 0, 0): 'O', (-1, 0, 0): 'N', (0, 0, 1): 'H1'},
    'prime': {(-1, -1, 0): 'O', (-1, 0, 0): 'N', (-1, -1, 1): 'H1'},
}

def root_product(z, x, P, pts, proj='prime', cache=None):
    """root projection (p_eps or p') of the product z.x in End(P), P a cone, without forming the product.
    Parts: 'O' (H^0(O_Gamma), degree 0), 'N' (H^0(N_Gamma)) and 'H1' (H^1(O_Gamma)), degree 1; each a list of
    (labels, array[..., point]), the values on the lines of Gamma at pts after the torus mean along them.
    On the components it reads, (Dpsi)|Gamma = dbar(psi|Gamma) (the delta' terms carry s_Gamma), so it is a chain map."""
    which = P.curve[0]; parts = {}; keys = ROOTKEY[proj]
    for (i, j), X in z.items():
        if proj == 'prime' and i != -1: continue
        for (j2, l), Y in x.items():
            if j2 != j or (proj == 'eps' and l != 0): continue
            for c, a, b in X.terms:
                for c2, a2, b2 in Y.terms:
                    f = a.deg + b.deg + a2.deg + b2.deg
                    key = keys.get((i, l, f))
                    if key is None: continue
                    u, u2, v, v2 = (a, a2, b, b2) if which == 0 else (b, b2, a, a2)
                    if u.deg + u2.deg != 0: continue                  # d xi-bar of the normal coordinate restricts to 0
                    sgn = c * c2 * (-1) ** (b.deg * a2.deg) * (-1) ** ((j - i) * (a2.deg + b2.deg))
                    lu = B.union(u.labels, u2.labels)
                    val = B.align(_vals(u, pts, cache), u.labels, lu, 1) * B.align(_vals(u2, pts, cache), u2.labels, lu, 1)
                    m = B.mean2(v, v2); lv = B.union(v.labels, v2.labels); lt = B.union(lu, lv)
                    arr = B.align(val, lu, lt, 1) * B.align(m, lv, lt, 0)[..., None]
                    _collect(parts, key, lt, sgn * arr)
    return parts

def _vals(u, pts, cache):
    """values at the points, cached by object identity when a cache dict is given (the caller keeps the objects alive)"""
    if cache is None: return B.values(u, pts)
    k = id(u)
    if k not in cache: cache[k] = (u, B.values(u, pts))
    return cache[k][1]

def root(phi, P, pts, proj='prime'):
    """root projection of one element of End(P): same parts as root_product."""
    which = P.curve[0]; parts = {}; keys = ROOTKEY[proj]
    for (i, l), X in phi.items():
        for c, a, b in X.terms:
            key = keys.get((i, l, a.deg + b.deg))
            if key is None: continue
            u, v = (a, b) if which == 0 else (b, a)
            if u.deg != 0: continue
            assert v.d == 0
            lt = B.union(u.labels, v.labels)
            _collect(parts, key, lt, c * B.align(B.values(u, pts), u.labels, lt, 1) * B.align(v.data[..., B.C.KM, B.C.NM], v.labels, lt, 0)[..., None])
    return parts

def ipp(phi, A, Bo, kmax=6):
    """the edge i'p' of the Kunneth homotopy on a surface where another surface carries h"""
    return iprime(pprime(phi, A, Bo, kmax), A, Bo, kmax)

def peps(phi, P, pts):
    """p_eps of one element of End(P) (checks): same parts as peps_product."""
    which = P.curve[0]; parts = {}
    for (i, l), X in phi.items():
        if l != 0: continue
        for c, a, b in X.terms:
            f = a.deg + b.deg
            key = 'N' if (i == -1 and f == 0) else ('H1' if (i == 0 and f == 1) else None)
            if key is None: continue
            u, v = (a, b) if which == 0 else (b, a)
            if u.deg != 0: continue
            assert v.d == 0
            _collect(parts, key, B.union(u.labels, v.labels),
                     c * B.align(B.values(u, pts), u.labels, B.union(u.labels, v.labels), 1) * B.align(v.data[..., B.C.KM, B.C.NM], v.labels, B.union(u.labels, v.labels), 0)[..., None])
    return parts
