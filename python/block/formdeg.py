"""The rules of long_paths.py refined by the form degree.  On each surface an element of an edge complex is a sum of
components of Koszul degree kappa and form degree f.  A homotopy h' = sum (-h delta')^k h applies h first, and h
lowers f by one and vanishes in form degree 0; delta' keeps f; products add form degrees; i p replaces an element by
a harmonic representative, of form degree at most d - kappa_min of the edge complex.  We track an upper bound F of
the form degree on each surface and kill a term whenever h meets F = 0.
Leaves (harmonic representatives, Proposition m:prop-innermost and the spectral sequences of the cones):
entries, sections and exits have F = 0 (holomorphic, in the top or the bottom Koszul slot); falls have F = 2 (H^2 of
the negative bundle E_{-1}); steps between threefolds of equal twist have F <= min(2, d + 1) on a surface of degree d
(F = 0 for a multiple of the identity)."""
import sys, itertools
import os as _os; _H = _os.path.dirname(_os.path.abspath(__file__)); sys.path.insert(0, _os.path.join(_H, '..')); sys.path.insert(0, _H)
import long_paths as lp
def kmin(src, tgt):
    if src[0] == 'L' and tgt[0] == 'L': return 0
    if src[0] == 'L': return -1           # Hom(L, K) = [L(-G) -> L]: degrees -1, 0
    if tgt[0] == 'L': return 0            # Hom(K, L): degrees 0, 1
    return -1                             # Hom(K, K'): degrees -1, 0, 1
def leafF(src, tgt, d, k):
    kind = lp.leaf_kind(src, tgt)
    if kind in ('en', 'th', 'ex'): return 0
    if src[0] == 'T' and tgt[0] == 'T' and src[1] != tgt[1]: return 2     # fall
    if k == 'I': return 0
    return min(2, d + 1)
def analyse_F(pieces, zeta, target, leafopts, record=False):
    n = len(pieces) - 1
    kinds = [lp.leaf_kind(pieces[i], pieces[i + 1]) for i in range(n)]
    zb = [{nm: zeta[nm][c] for nm in zeta} for c in range(3)]
    t = [c for c in range(3) if target[c] == 0][0]
    memo = {}
    def states(a, b):
        if (a, b) in memo: return memo[(a, b)]
        if a == b:
            d, k = leafopts[a - 1]
            F = tuple(leafF(pieces[a - 1], pieces[a], d[c], k[c]) for c in range(3))
            out = {(d, k, F): [('leaf', a)] if record else None}
            memo[(a, b)] = out; return out
        out = {}
        if lp.harmonic(kinds[a - 1:b]): memo[(a, b)] = out; return out
        src, tgt = pieces[a - 1], pieces[b]
        for s in range(a, b):
            for (dl, kl, Fl), TL in states(a, s).items():
                for (dr, kr, Fr), TR in states(s + 1, b).items():
                    d = [dl[c] + dr[c] for c in range(3)]; k = [lp.mulkind(kl[c], kr[c]) for c in range(3)]
                    F0 = [min(2, Fl[c] + Fr[c]) for c in range(3)]
                    for c in range(3):
                        ok = True; nd, nk, nF = list(d), list(k), list(F0)
                        for a2 in range(c):
                            if nk[a2] == 'Hh' or nd[a2] not in lp.ext_block(src, tgt, zb[a2]): ok = False; break
                            if nk[a2] != 'I':
                                nk[a2] = 'H'; nF[a2] = max(0, min(2, nd[a2] - kmin(src, tgt)))
                        if not ok or nk[c] in ('I', 'H', 'Hh'): continue
                        lo = 0 if tgt[0] == 'L' else -1
                        if nd[c] - 1 < lo: continue
                        if nF[c] == 0: continue                    # h vanishes in form degree 0
                        nd[c] -= 1; nk[c] = 'Hh'; nF[c] -= 1
                        key = (tuple(nd), tuple(nk), tuple(nF))
                        if record: out.setdefault(key, []).extend(('node', x, y, c) for x in TL for y in TR)
                        else: out[key] = None
        memo[(a, b)] = out; return out
    surv = set()
    for r in range(1, n):
        X = pieces[r]
        for (dl, kl, Fl) in states(1, r):
            for (dr, kr, Fr) in states(r + 1, n):
                d = tuple(dl[c] + dr[c] for c in range(3))
                if d != tuple(target): continue
                k = [lp.mulkind(kl[c], kr[c]) for c in range(3)]
                if any(x == 'Hh' for x in k): continue
                if any(d[c] not in lp.ext_block(pieces[0], pieces[0], zb[c]) for c in range(3)): continue
                surv.add((r, X[0], dl[t]))
    return surv
if __name__ == '__main__':
    from collections import defaultdict
    before, after = defaultdict(int), defaultdict(int)
    for key, (cyc, classes) in lp.cycles().items():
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
                        s0 = [s for s in lp.analyse(rot, zeta, target, choice) if not lp.killed_by(proj, s[1], s[2])]
                        s1 = [s for s in analyse_F(rot, zeta, target, choice) if not lp.killed_by(proj, s[1], s[2])]
                        before[key[0]] += len(s0); after[key[0]] += len(s1)
    for k in sorted(before): print(f'paths of type {k}: surviving root configurations {before[k]} before, {after[k]} with the form-degree rule')
