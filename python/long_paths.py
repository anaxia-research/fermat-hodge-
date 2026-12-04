"""Which terms can reach a mixed component on the closed paths of excess zero of lengths 8 and 12
(Proposition m:prop-allpaths), with the root projections p_eps at twist k and p' at twist k' (Lemma m:lem-rootproj).

Interval dynamic programme over planar binary trees with the Kunneth homotopy h = h1 + i1p1 h2 + i1p1 i2p2 h3.
State of an edge element on each surface c: (degree d_c, kind) with kind
   I  a multiple of the identity,  H  a representative (i of a class),  Hh  h_c(u) with only identities joined since,
   G  anything else.
Rules: Lemma H.20 (h kills I and H, h after h or p after h kills Hh), rule (a) (holomorphic runs are representatives
on every surface, so no edge carries them), rule (b) (h_c needs d_c - 1 >= 0 into a line bundle, >= -1 into a cone),
rule (c) (i_a p_a and the root p_a need Ext^{d_a} != 0 between the ends of the edge on B_a).
Root projection on the surface t of degree 0 (Lemma m:lem-rootproj): p_eps reads only End(L^k), p' only End(L^k(-Gamma)).
If the root splits at a line bundle with left child of degree d on B_t, the product lies in (e->e),(f->e) for d = 1
and in (f->e),(f->f) for d = 0; at a threefold piece, (f->f) needs d in {0,-1} and (e->e) needs d in {0,1}.
The threefolds are actual zeta in G = {zeta1 zeta2 zeta3 = +-1}, T0 = {+-1}^3, c = 0 or 1 as the product is +1 or -1.
"""
import itertools
from functools import lru_cache

KK, KP = -1, 18
UNITS = [1, 1j, -1, -1j]
G = [z for z in itertools.product(UNITS, repeat=3) if abs((z[0] * z[1] * z[2]).imag) < 1e-9]
T0 = [z for z in G if all(abs(u.imag) < 1e-9 for u in z)]
def cval(z): return 0 if (z[0] * z[1] * z[2]).real > 0 else 1
CLASS = {('k', 2): [z for z in T0 if cval(z) == 0], ('k', 3): [z for z in T0 if cval(z) == 1],
         ("k'", 4): [z for z in G if z not in T0 and cval(z) == 0], ("k'", 5): [z for z in G if z not in T0 and cval(z) == 1]}
def rho(a, b): return sum(1 for x, y in zip(a, b) if x != y)

# pieces: ('L', level) or ('T', twist_level, name); names refer to zeta assignments
def L(l): return ('L', l)
def T(name, tw): return ('T', KK if tw == 'k' else KP, name)

def ext_block(src, tgt, z):
    """Degrees of Ext on one surface between the factors of src and tgt; z maps names to the curve label on this surface."""
    if src[0] == 'L' and tgt[0] == 'L':
        n = tgt[1] - src[1]
        return {0} if n > 0 else ({0, 1, 2} if n == 0 else {2})
    if src[0] == 'L':
        n = tgt[1] - src[1]
        return {0} if n > 0 else ({0, 1} if n == 0 else {1})
    if tgt[0] == 'L':
        n = tgt[1] - src[1]
        return {1} if n > 0 else ({1, 2} if n == 0 else {2})
    if z[src[2]] != z[tgt[2]]:
        return {1}
    n = tgt[1] - src[1]
    return {0, 1} if n > 0 else ({0, 1, 2} if n == 0 else {1, 2})

def step_options(src, tgt, zeta):
    """Block-degree splittings of a step of the path, with kinds (I or H) on each surface."""
    if src[0] == 'L' and tgt[0] == 'L':
        return [((0, 0, 0), ('H', 'H', 'H'))]
    if src[0] == 'T' and tgt[0] == 'L':
        return [((1, 1, 1), ('H', 'H', 'H'))]          # entry of raw degree three (k < level)
    if src[0] == 'L' and tgt[0] == 'T':
        return [((0, 0, 0), ('H', 'H', 'H'))]          # exit of raw degree zero (level < k')
    a, b = zeta[src[2]], zeta[tgt[2]]
    if src[1] != tgt[1]:                               # the fall k' -> k of raw degree three
        return [((1, 1, 1), ('H', 'H', 'H'))]
    # same twist, raw degree two, rho = 1: the differing surface has degree 1, one common surface degree 1, one 0
    dif = [c for c in range(3) if a[c] != b[c]]
    assert len(dif) == 1
    com = [c for c in range(3) if a[c] == b[c]]
    out = []
    for one in com:
        deg = [0, 0, 0]; kind = ['I', 'I', 'I']
        deg[dif[0]] = 1; kind[dif[0]] = 'H'
        deg[one] = 1; kind[one] = 'H'
        out.append((tuple(deg), tuple(kind)))
    return out

def leaf_kind(src, tgt):
    if src[0] == 'L' and tgt[0] == 'L': return 'th'
    if src[0] == 'T' and tgt[0] == 'L' and src[1] == KK: return 'en'
    if src[0] == 'L' and tgt[0] == 'T' and tgt[1] == KP: return 'ex'
    return 'x'

def harmonic(seg):
    return (all(x == 'th' for x in seg) or (seg[0] == 'en' and all(x == 'th' for x in seg[1:]))
            or (seg[-1] == 'ex' and all(x == 'th' for x in seg[:-1])))

def mulkind(a, b):
    if a == 'I': return b
    if b == 'I': return a
    return 'G'

def analyse(pieces, zeta, target, leafopts):
    """pieces: list of n+1 pieces (closed); leafopts: chosen splitting for each step. Returns the surviving root
    configurations as a set of (split index r, piece at the split, degree on B_t of the left child)."""
    n = len(pieces) - 1
    kinds = [leaf_kind(pieces[i], pieces[i + 1]) for i in range(n)]
    zb = [{nm: zeta[nm][c] for nm in zeta} for c in range(3)]
    t = [c for c in range(3) if target[c] == 0][0]
    @lru_cache(maxsize=None)
    def states(a, b):
        """set of (deg, kind) of the element of the interval [a,b] (1-based leaves), as a leaf or a decorated edge."""
        if a == b:
            d, k = leafopts[a - 1]
            return frozenset([(d, k)])
        if harmonic(kinds[a - 1:b]):
            return frozenset()
        src, tgt = pieces[a - 1], pieces[b]
        out = set()
        for s in range(a, b):
            for (dl, kl) in states(a, s):
                for (dr, kr) in states(s + 1, b):
                    d = [dl[c] + dr[c] for c in range(3)]
                    k = [mulkind(kl[c], kr[c]) for c in range(3)]
                    for c in range(3):                      # h on surface c
                        ok = True
                        nd, nk = list(d), list(k)
                        for a2 in range(c):                 # i p on surfaces before c
                            if nk[a2] == 'Hh' or nd[a2] not in ext_block(src, tgt, zb[a2]): ok = False; break
                            if nk[a2] != 'I': nk[a2] = 'H'
                        if not ok: continue
                        if nk[c] in ('I', 'H', 'Hh'): continue
                        lo = 0 if tgt[0] == 'L' else -1
                        if nd[c] - 1 < lo: continue
                        nd[c] -= 1; nk[c] = 'Hh'
                        out.add((tuple(nd), tuple(nk)))
        return frozenset(out)
    surv = set()
    for r in range(1, n):
        X = pieces[r]
        for (dl, kl) in states(1, r):
            for (dr, kr) in states(r + 1, n):
                d = tuple(dl[c] + dr[c] for c in range(3))
                if d != tuple(target): continue
                k = [mulkind(kl[c], kr[c]) for c in range(3)]
                if any(x == 'Hh' for x in k): continue
                if any(d[c] not in ext_block(pieces[0], pieces[0], zb[c]) for c in range(3)): continue
                surv.add((r, X[0], dl[t]))
    return surv

def killed_by(proj, X, dL):
    if X == 'L':
        if dL == 1: return proj == 'eps'      # (e->e),(f->e)
        if dL == 0: return proj == 'prime'    # (f->e),(f->f)
        return True
    ff = dL in (0, -1); ee = dL in (0, 1)
    return (not ff) if proj == 'eps' else (not ee)

def cycles():
    """The cycles of lengths 8 and 12 with their pieces; names P, Q, R, Qp for the threefolds."""
    P, Q, R, Qp = T('P', 'k'), T('Q', 'k'), T('R', "k'"), T('Qp', "k'")
    out = {}
    for (b, c, d) in itertools.product((1, 2), (4, 10), (12, 13)):
        climb = [L(0), L(b), L(c), L(d), L(15)]
        out[('8A', b, c, d)] = ([P] + climb + [R, Q, P], {'P': ('k', 2), 'Q': ('k', 3), 'R': ("k'", 5)})
        out[('8B', b, c, d)] = ([P] + climb + [R, Qp, P], {'P': ('k', 2), 'Qp': ("k'", 4), 'R': ("k'", 5)})
        b2, c2, d2 = 3 - b, 14 - c, 25 - d
        out[('12', b, c, d)] = ([P] + climb + [R, Q, L(b2), L(c2), L(d2), Qp, P],
                                {'P': ('k', 2), 'Q': ('k', 3), 'R': ("k'", 5), 'Qp': ("k'", 4)})
    return out

def realizations(pieces, classes):
    names = sorted(classes)
    for zs in itertools.product(*[CLASS[classes[nm]] for nm in names]):
        zeta = dict(zip(names, zs))
        ok = True
        for i in range(len(pieces) - 1):
            a, b = pieces[i], pieces[i + 1]
            if a[0] == 'T' and b[0] == 'T':
                r = rho(zeta[a[2]], zeta[b[2]])
                delta = 2 if a[1] == b[1] else 3
                if a[1] == b[1] and r != 1: ok = False       # raw degree two needs rho = 1
                if r == 0: ok = False
        if ok:
            yield zeta

if __name__ == '__main__':
    import sys
    from collections import defaultdict
    report = defaultdict(set)
    for key, (cyc, classes) in cycles().items():
        n = len(cyc) - 1
        pats = {}
        for zeta in realizations(cyc, classes):
            sig = tuple(tuple(zeta[nm][c] for nm in sorted(classes)) for c in range(3))
            # reduce to equality patterns on each surface
            pat = tuple(tuple(tuple(int(x == y) for y in col) for x in col) for col in sig)
            pats.setdefault(pat, zeta)
        for pat, zeta in pats.items():
            for start in range(n):
                if cyc[start][0] != 'T': continue
                rot = cyc[start:-1] + cyc[:start] + [cyc[start]]
                proj = 'eps' if rot[0][1] == KK else 'prime'
                opts = [step_options(rot[i], rot[i + 1], zeta) for i in range(n)]
                for target in [(1, 1, 0), (1, 0, 1), (0, 1, 1)]:
                    for choice in itertools.product(*opts):
                        surv = analyse(rot, zeta, target, choice)
                        left = [s for s in surv if not killed_by(proj, s[1], s[2])]
                        if left:
                            report[(key[0], classes[rot[0][2]])].add(tuple(sorted(set((x[1], x[2]) for x in left))))
    for k, v in sorted(report.items()):
        print(k, 'surviving root splits (piece at the split, degree of the left child on B_t):', sorted(v)[:6], len(v))
    if not report:
        print('every term vanishes on every path of length 8 and 12, for every realisation, base piece and component')
