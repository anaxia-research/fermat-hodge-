"""Corner-and-form-degree refinement of the survivor count.  On each surface an element of Hom(A, B), A and B line
bundles (one slot, 0) or Koszul cones K = [L^k(-G) -> L^k] (slots -1, 0), is a sum of components (i, j, f): from the
slot i of A to the slot j of B, a form of degree f, of total degree (j - i) + f.  Upper bounds on the set of
components, propagated exactly:
  harmonic representatives (leaves, i p): start where the bundle Hom(A^i, B^j) has cohomology in degree f (Mumford),
     then the transferred inclusion sum (-h delta')^k i adds the components reached by delta' (j: -1 -> 0 on the target,
     i: 0 -> -1 on the source) each followed by h (f -> f-1);
  products compose (i,j,f)(j,l,f') -> (i,l,f+f');  h kills f = 0 and adds the same delta'-descendants;
  identity: (0,0,0) and (-1,-1,0).
At the root (Lemma m:lem-rootproj): p_eps reads only components with j = 0 (target slot L^k), p' only i = -1."""
import sys, itertools, numpy as np
import os as _os; _H = _os.path.dirname(_os.path.abspath(__file__)); sys.path.insert(0, _os.path.join(_H, '..')); sys.path.insert(0, _H)
import long_paths as lp
from formdeg2 import Lf, Gf, qrange
from functools import lru_cache
def slots_of(p): return (0,) if p[0] == 'L' else (-1, 0)
def comp_bundle(src, tgt, zc, i, j):
    a, b = src[1], tgt[1]
    N = (b - a) * Lf
    if j == -1: N = N - Gf(zc[tgt[2]])
    if i == -1: N = N + Gf(zc[src[2]])
    return N
QR = {}
def qr(N):
    key = tuple(np.round(N, 6).ravel())
    if key not in QR: QR[key] = qrange(N)
    return QR[key]
def descend(comps, src, tgt):
    """close under delta' followed by h"""
    out = set(comps); stack = list(comps)
    while stack:
        i, j, f = stack.pop()
        moves = []
        if tgt[0] == 'T' and j == -1: moves.append((i, 0))
        if src[0] == 'T' and i == 0: moves.append((-1, j))
        for (i2, j2) in moves:
            if f >= 1:
                c = (i2, j2, f - 1)
                if c not in out: out.add(c); stack.append(c)
    return out
def harmonic(src, tgt, zc, d):
    st = set()
    for i in slots_of(src):
        for j in slots_of(tgt):
            f = d - (j - i)
            if 0 <= f <= 2 and f in qr(comp_bundle(src, tgt, zc, i, j)): st.add((i, j, f))
    return descend(st, src, tgt) if st else None
def apply_h(comps, src, tgt):
    st = set((i, j, f - 1) for (i, j, f) in comps if f >= 1)
    return descend(st, src, tgt) if st else None
def compose(A, B):
    return frozenset((i, l, f + g) for (i, j, f) in A for (j2, l, g) in B if j == j2 and f + g <= 2)
def analyse_C(pieces, zeta, target, leafopts, proj):
    n = len(pieces) - 1
    kinds = [lp.leaf_kind(pieces[i], pieces[i + 1]) for i in range(n)]
    zb = [{nm: zeta[nm][c] for nm in zeta} for c in range(3)]
    memo = {}
    def states(a, b):
        if (a, b) in memo: return memo[(a, b)]
        src, tgt = pieces[a - 1], pieces[b]
        if a == b:
            d, k = leafopts[a - 1]; C = []
            for c in range(3):
                if k[c] == 'I': C.append(frozenset({(0, 0, 0), (-1, -1, 0)})); continue
                hset = harmonic(src, tgt, zb[c], d[c])
                if hset is None: memo[(a, b)] = set(); return set()
                C.append(frozenset(hset))
            out = {(d, k, tuple(C))}
            memo[(a, b)] = out; return out
        out = set()
        if lp.harmonic(kinds[a - 1:b]): memo[(a, b)] = out; return out
        for s in range(a, b):
            for (dl, kl, Cl) in states(a, s):
                for (dr, kr, Cr) in states(s + 1, b):
                    d = [dl[c] + dr[c] for c in range(3)]; k = [lp.mulkind(kl[c], kr[c]) for c in range(3)]
                    C0 = [compose(Cl[c], Cr[c]) for c in range(3)]
                    if any(len(x) == 0 for x in C0): continue
                    for c in range(3):
                        ok = True; nd, nk, nC = list(d), list(k), list(C0)
                        for a2 in range(c):
                            if nk[a2] == 'Hh' or nd[a2] not in lp.ext_block(src, tgt, zb[a2]): ok = False; break
                            if nk[a2] != 'I':
                                hs = harmonic(src, tgt, zb[a2], nd[a2])
                                if hs is None: ok = False; break
                                nk[a2] = 'H'; nC[a2] = frozenset(hs)
                        if not ok or nk[c] in ('I', 'H', 'Hh'): continue
                        lo = 0 if tgt[0] == 'L' else -1
                        if nd[c] - 1 < lo: continue
                        hc = apply_h(nC[c], src, tgt)
                        if hc is None: continue
                        nd[c] -= 1; nk[c] = 'Hh'; nC[c] = frozenset(hc)
                        out.add((tuple(nd), tuple(nk), tuple(nC)))
        memo[(a, b)] = out; return out
    surv = set()
    for r in range(1, n):
        X = pieces[r]
        for (dl, kl, Cl) in states(1, r):
            for (dr, kr, Cr) in states(r + 1, n):
                d = tuple(dl[c] + dr[c] for c in range(3))
                if d != tuple(target): continue
                k = [lp.mulkind(kl[c], kr[c]) for c in range(3)]
                if any(x == 'Hh' for x in k): continue
                if any(d[c] not in lp.ext_block(pieces[0], pieces[0], zb[c]) for c in range(3)): continue
                ok = True
                for c in range(3):
                    R = compose(Cl[c], Cr[c])
                    R = [x for x in R if (x[1] - x[0]) + x[2] == d[c]]
                    if proj == 'eps': R = [x for x in R if x[1] == 0]
                    else: R = [x for x in R if x[0] == -1]
                    if not R: ok = False; break
                if ok: surv.add((r, X[0], dl[[c for c in range(3) if target[c] == 0][0]]))
    return surv
if __name__ == '__main__':
    from collections import defaultdict
    after = defaultdict(int); detail = defaultdict(set)
    only = sys.argv[1] if len(sys.argv) > 1 else None
    for key, (cyc, classes) in lp.cycles().items():
        if only and key[0] != only: continue
        n = len(cyc) - 1
        pats = {}
        for zeta in lp.realizations(cyc, classes):
            sig = tuple(tuple(zeta[nm][c] for nm in sorted(classes)) for c in range(3))
            pat = tuple(tuple(tuple(int(x == y) for y in col) for x in col) for col in sig)
            pats.setdefault(pat, zeta)
        for pat, zeta in pats.items():
            for start in range(n):
                if cyc[start][0] != 'T': continue
                rot = cyc[start:-1] + cyc[:start] + [cyc[start]]
                proj = 'eps' if rot[0][1] == lp.KK else 'prime'
                opts = [lp.step_options(rot[i], rot[i + 1], zeta) for i in range(n)]
                for target in [(1, 1, 0), (1, 0, 1), (0, 1, 1)]:
                    for choice in itertools.product(*opts):
                        s1 = analyse_C(rot, zeta, target, choice, proj)
                        after[key[0]] += len(s1)
                        if s1: detail[key[0]].add((rot[0][2], target))
    for k in sorted(after): print(f'paths of type {k}: surviving root configurations with corners and form degrees: {after[k]};  (base, component) with survivors: {sorted(detail[k])}', flush=True)
