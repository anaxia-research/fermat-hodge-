"""Validation on lengths 6 and 7, and counts of surviving decorated trees on lengths 8 and 12."""
import itertools
from functools import lru_cache
from collections import defaultdict
import long_paths as LP

def count_terms(pieces, zeta, target, leafopts, proj):
    n = len(pieces) - 1
    kinds = [LP.leaf_kind(pieces[i], pieces[i + 1]) for i in range(n)]
    zb = [{nm: zeta[nm][c] for nm in zeta} for c in range(3)]
    t = [c for c in range(3) if target[c] == 0][0]
    @lru_cache(maxsize=None)
    def states(a, b):
        if a == b:
            d, k = leafopts[a - 1]
            return {(d, k): 1}
        if LP.harmonic(kinds[a - 1:b]):
            return {}
        src, tgt = pieces[a - 1], pieces[b]
        out = defaultdict(int)
        for s in range(a, b):
            for (dl, kl), ml in states(a, s).items():
                for (dr, kr), mr in states(s + 1, b).items():
                    d = [dl[c] + dr[c] for c in range(3)]
                    k = [LP.mulkind(kl[c], kr[c]) for c in range(3)]
                    for c in range(3):
                        ok = True; nd, nk = list(d), list(k)
                        for a2 in range(c):
                            if nk[a2] == 'Hh' or nd[a2] not in LP.ext_block(src, tgt, zb[a2]): ok = False; break
                            if nk[a2] != 'I': nk[a2] = 'H'
                        if not ok or nk[c] in ('I', 'H', 'Hh'): continue
                        if nd[c] - 1 < (0 if tgt[0] == 'L' else -1): continue
                        nd[c] -= 1; nk[c] = 'Hh'
                        out[(tuple(nd), tuple(nk))] += ml * mr
        return dict(out)
    total = 0
    for r in range(1, n):
        X = pieces[r]
        for (dl, kl), ml in states(1, r).items():
            for (dr, kr), mr in states(r + 1, n).items():
                d = tuple(dl[c] + dr[c] for c in range(3))
                if d != tuple(target): continue
                k = [LP.mulkind(kl[c], kr[c]) for c in range(3)]
                if any(x == 'Hh' for x in k): continue
                if any(d[c] not in LP.ext_block(pieces[0], pieces[0], zb[c]) for c in range(3)): continue
                if LP.killed_by(proj, X[0], dl[t]): continue
                total += ml * mr
    return total

def short_cycles():
    P, Pp, R = LP.T('P', 'k'), LP.T('Pp', "k'"), LP.T('R', "k'")
    out = {}
    for (b, c, d) in itertools.product((1, 2), (4, 10), (12, 13)):
        out[('6i', b, c, d)] = ([P, LP.L(0), LP.L(b), LP.L(c), LP.L(d), Pp, P], {'P': ('k', 2), 'Pp': ("k'", 4)})
        out[('7', b, c, d)] = ([P, LP.L(0), LP.L(b), LP.L(c), LP.L(d), LP.L(15), R, P], {'P': ('k', 2), 'R': ("k'", 5)})
    return out

def realizations_any(pieces, classes):
    names = sorted(classes)
    for zs in itertools.product(*[LP.CLASS[classes[nm]] for nm in names]):
        zeta = dict(zip(names, zs))
        ok = True
        for i in range(len(pieces) - 1):
            a, b = pieces[i], pieces[i + 1]
            if a[0] == 'T' and b[0] == 'T':
                r = LP.rho(zeta[a[2]], zeta[b[2]])
                if r == 0 or (a[1] == b[1] and r != 1): ok = False
        if ok: yield zeta

def run(cyc_dict):
    res = defaultdict(int); nreal = defaultdict(int)
    for key, (cyc, classes) in cyc_dict.items():
        n = len(cyc) - 1
        pats = {}
        for zeta in realizations_any(cyc, classes):
            sig = tuple(tuple(zeta[nm][c] for nm in sorted(classes)) for c in range(3))
            pat = tuple(tuple(tuple(int(x == y) for y in col) for x in col) for col in sig)
            pats.setdefault(pat, zeta)
        for pat, zeta in pats.items():
            for start in range(n):
                if cyc[start][0] != 'T': continue
                rot = cyc[start:-1] + cyc[:start] + [cyc[start]]
                proj = 'eps' if rot[0][1] == LP.KK else 'prime'
                opts = [LP.step_options(rot[i], rot[i + 1], zeta) for i in range(n)]
                for target in [(1, 1, 0), (1, 0, 1), (0, 1, 1)]:
                    for choice in itertools.product(*opts):
                        m = count_terms(rot, zeta, target, choice, proj)
                        res[(key[0], rot[0][1])] = max(res[(key[0], rot[0][1])], m)
    return res

if __name__ == '__main__':
    print('lengths 6 and 7 (Proposition m:prop-shortpaths), max surviving terms per component:', dict(run(short_cycles())))
    print('lengths 8 and 12, max surviving terms per component (base twist):', dict(run(LP.cycles())))
