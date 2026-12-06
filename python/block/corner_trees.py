"""Record the decorated trees that survive the corner-and-form-degree rule (block/corners.py), with their B3 factors.
Usage: python3 corner_trees.py P 101 (block (3,0,3)); PROJ=prime forces the root projection p' (Lemma m:lem-rootproj)."""
import sys, itertools, json
import os as _os; _H = _os.path.dirname(_os.path.abspath(__file__)); sys.path.insert(0, _os.path.join(_H, '..')); sys.path.insert(0, _H)
import long_paths as lp
from corners import harmonic, apply_h, compose
def trees_C(pieces, zeta, target, leafopts, proj):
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
                hs = harmonic(src, tgt, zb[c], d[c])
                if hs is None: memo[(a, b)] = {}; return {}
                C.append(frozenset(hs))
            out = {(d, k, tuple(C)): [('leaf', a)]}
            memo[(a, b)] = out; return out
        out = {}
        if lp.harmonic(kinds[a - 1:b]): memo[(a, b)] = out; return out
        for s in range(a, b):
            for (dl, kl, Cl), TL in states(a, s).items():
                for (dr, kr, Cr), TR in states(s + 1, b).items():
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
                        out.setdefault((tuple(nd), tuple(nk), tuple(nC)), []).extend(('node', x, y, c) for x in TL for y in TR)
        memo[(a, b)] = out; return out
    res = []
    for r in range(1, n):
        X = pieces[r]
        for (dl, kl, Cl), TL in states(1, r).items():
            for (dr, kr, Cr), TR in states(r + 1, n).items():
                d = tuple(dl[c] + dr[c] for c in range(3))
                if d != tuple(target): continue
                k = [lp.mulkind(kl[c], kr[c]) for c in range(3)]
                if any(x == 'Hh' for x in k): continue
                if any(d[c] not in lp.ext_block(pieces[0], pieces[0], zb[c]) for c in range(3)): continue
                ok = True; rootc = []
                for c in range(3):
                    R = [x for x in compose(Cl[c], Cr[c]) if (x[1] - x[0]) + x[2] == d[c]]
                    R = [x for x in R if (x[1] == 0 if proj == 'eps' else x[0] == -1)]
                    if not R: ok = False; break
                    rootc.append(sorted(R))
                if ok:
                    t = [c for c in range(3) if target[c] == 0][0]
                    for x in TL:
                        for y in TR: res.append((r, X[0], dl[t], ('root', x, y), rootc))
    return res
def show(T, surf=None):
    if T[0] == 'leaf': return str(T[1])
    if T[0] == 'root': return f'p({show(T[1], surf)} * {show(T[2], surf)})'
    c = T[3]
    if surf is None: lab = f'h{c + 1}'
    else: lab = 'h' if c == surf else ('ip' if surf < c else '')
    return f'{lab}({show(T[1], surf)} * {show(T[2], surf)})'
if __name__ == '__main__':
    base, target = sys.argv[1], tuple(int(x) for x in sys.argv[2])
    found = []
    for key, (cyc, classes) in lp.cycles().items():
        if key[0] != '8A': continue
        n = len(cyc) - 1
        for zeta in lp.realizations(cyc, classes):
            for start in range(n):
                if cyc[start][0] != 'T' or cyc[start][2] != base: continue
                rot = cyc[start:-1] + cyc[:start] + [cyc[start]]
                proj = _os.environ.get('PROJ', 'eps' if rot[0][1] == lp.KK else 'prime')
                opts = [lp.step_options(rot[i], rot[i + 1], zeta) for i in range(n)]
                for choice in itertools.product(*opts):
                    for (r, X, dL, T, rootc) in trees_C(rot, zeta, target, choice, proj):
                        if lp.killed_by(proj, X, dL): continue
                        found.append(dict(key=list(key), zeta={k: [str(x) for x in v] for k, v in zeta.items()}, rot=[list(map(str, p)) for p in rot],
                                          steps=[list(map(list, c)) for c in choice], r=r, X=X, dL=dL, tree=show(T), B3=show(T, 2), root=str(rootc)))
    print(base, target, 'surviving terms:', len(found))
    json.dump(found, open(f'terms_{base}_{sys.argv[2]}_{_os.environ.get("PROJ", "auto")}.json', 'w'))
    from collections import Counter
    cnt = Counter((f['B3'], tuple(f['zeta'][nm][2] for nm in sorted(f['zeta'])), str(f['steps'][-1][0])) for f in found)
    for (b3, z3, st), m in cnt.most_common(12): print(m, 'B3 curves (P,Q,R)=', z3, 'B3 factor:', b3)
