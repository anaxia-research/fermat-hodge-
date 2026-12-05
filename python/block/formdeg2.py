"""The form-degree rule with the cohomological degrees of each bundle: in the coordinates of Lemma m:lem-realstructure,
L = diag(2,2), O(G(1)) = diag(4,0), O(G(-1)) = diag(0,4), O(G(+-i)) = 2[[1,+-1],[+-1,1]].  A line bundle whose form
has i negative and z zero eigenvalues has cohomology only in degrees i..i+z (Mumford's index theorem; i alone when
z = 0).  A harmonic representative of a class of degree d in an edge complex starts in a Koszul slot kappa whose bundle
has cohomology in degree f = d - kappa, and the transferred inclusion only lowers f; so its form degree is at most the
largest such f.  Leaves are harmonic representatives of the same kind."""
import sys, itertools, numpy as np
import os as _os; _H = _os.path.dirname(_os.path.abspath(__file__)); sys.path.insert(0, _os.path.join(_H, '..')); sys.path.insert(0, _H)
import long_paths as lp
from formdeg import kmin
Lf = np.diag([2.0, 2.0])
def Gf(z):
    if abs(z - 1) < 1e-9: return np.diag([4.0, 0.0])
    if abs(z + 1) < 1e-9: return np.diag([0.0, 4.0])
    s = 1 if abs(z - 1j) < 1e-9 else -1
    return 2.0 * np.array([[1.0, s], [s, 1.0]])
def qrange(N):
    ev = np.linalg.eigvalsh(N); neg = int(np.sum(ev < -1e-9)); zer = int(np.sum(np.abs(ev) <= 1e-9))
    return set(range(neg, neg + zer + 1))
def slots(src, tgt, zc):
    """Koszul slots (kappa, form N) of the edge complex Hom(src, tgt) on one surface; zc maps names to the curve."""
    def lev(p): return p[1]
    if src[0] == 'L' and tgt[0] == 'L': return [(0, (lev(tgt) - lev(src)) * Lf)]
    if src[0] == 'L':
        n = lev(tgt) - lev(src); G = Gf(zc[tgt[2]]); return [(-1, n * Lf - G), (0, n * Lf)]
    if tgt[0] == 'L':
        n = lev(tgt) - lev(src); G = Gf(zc[src[2]]); return [(0, n * Lf), (1, n * Lf + G)]
    n = lev(tgt) - lev(src); G, Gp = Gf(zc[src[2]]), Gf(zc[tgt[2]])
    return [(-1, n * Lf - Gp), (0, n * Lf), (0, n * Lf + G - Gp), (1, n * Lf + G)]
def Fmax(src, tgt, zc, d):
    fs = [d - k for k, N in slots(src, tgt, zc) if (d - k) in qrange(N)]
    return max(fs) if fs else None
def analyse_F2(pieces, zeta, target, leafopts):
    n = len(pieces) - 1
    kinds = [lp.leaf_kind(pieces[i], pieces[i + 1]) for i in range(n)]
    zb = [{nm: zeta[nm][c] for nm in zeta} for c in range(3)]
    memo = {}
    def states(a, b):
        if (a, b) in memo: return memo[(a, b)]
        if a == b:
            d, k = leafopts[a - 1]; F = []
            for c in range(3):
                if k[c] == 'I': F.append(0); continue
                f = Fmax(pieces[a - 1], pieces[a], zb[c], d[c])
                F.append(-1 if f is None else f)
            out = {} if -1 in F else {(d, k, tuple(F)): None}
            memo[(a, b)] = out; return out
        out = {}
        if lp.harmonic(kinds[a - 1:b]): memo[(a, b)] = out; return out
        src, tgt = pieces[a - 1], pieces[b]
        for s in range(a, b):
            for (dl, kl, Fl) in states(a, s):
                for (dr, kr, Fr) in states(s + 1, b):
                    d = [dl[c] + dr[c] for c in range(3)]; k = [lp.mulkind(kl[c], kr[c]) for c in range(3)]
                    F0 = [min(2, Fl[c] + Fr[c]) for c in range(3)]
                    for c in range(3):
                        ok = True; nd, nk, nF = list(d), list(k), list(F0)
                        for a2 in range(c):
                            if nk[a2] == 'Hh' or nd[a2] not in lp.ext_block(src, tgt, zb[a2]): ok = False; break
                            if nk[a2] != 'I':
                                f = Fmax(src, tgt, zb[a2], nd[a2])
                                if f is None: ok = False; break
                                nk[a2] = 'H'; nF[a2] = f
                        if not ok or nk[c] in ('I', 'H', 'Hh'): continue
                        lo = 0 if tgt[0] == 'L' else -1
                        if nd[c] - 1 < lo or nF[c] == 0: continue
                        nd[c] -= 1; nk[c] = 'Hh'; nF[c] -= 1
                        out[(tuple(nd), tuple(nk), tuple(nF))] = None
        memo[(a, b)] = out; return out
    surv = set()
    t = [c for c in range(3) if target[c] == 0][0]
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
    after = defaultdict(int); detail = defaultdict(set)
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
                        s1 = [s for s in analyse_F2(rot, zeta, target, choice) if not lp.killed_by(proj, s[1], s[2])]
                        after[key[0]] += len(s1)
                        if s1: detail[key[0]].add((rot[0][2], target))
    for k in ('8A', '8B', '12'): print(f'paths of type {k}: surviving root configurations with the sharpened form-degree rule: {after[k]};  (base, component) pairs with survivors: {sorted(detail[k])}')
