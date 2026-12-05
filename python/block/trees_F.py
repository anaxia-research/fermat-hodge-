"""Surviving decorated trees under the sharpened form-degree rule (formdeg2), recorded explicitly."""
import sys, itertools
import os as _os; _H = _os.path.dirname(_os.path.abspath(__file__)); sys.path.insert(0, _os.path.join(_H, '..')); sys.path.insert(0, _H)
import long_paths as lp
from formdeg2 import Fmax
def trees_F2(pieces, zeta, target, leafopts):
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
                f = Fmax(pieces[a - 1], pieces[a], zb[c], d[c]); F.append(-1 if f is None else f)
            out = {} if -1 in F else {(d, k, tuple(F)): [('leaf', a)]}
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
                                f = Fmax(src, tgt, zb[a2], nd[a2])
                                if f is None: ok = False; break
                                nk[a2] = 'H'; nF[a2] = f
                        if not ok or nk[c] in ('I', 'H', 'Hh'): continue
                        lo = 0 if tgt[0] == 'L' else -1
                        if nd[c] - 1 < lo or nF[c] == 0: continue
                        nd[c] -= 1; nk[c] = 'Hh'; nF[c] -= 1
                        out.setdefault((tuple(nd), tuple(nk), tuple(nF)), []).extend(('node', x, y, c) for x in TL for y in TR)
        memo[(a, b)] = out; return out
    t = [c for c in range(3) if target[c] == 0][0]
    res = []
    for r in range(1, n):
        X = pieces[r]
        for (dl, kl, Fl), TL in states(1, r).items():
            for (dr, kr, Fr), TR in states(r + 1, n).items():
                d = tuple(dl[c] + dr[c] for c in range(3))
                if d != tuple(target): continue
                k = [lp.mulkind(kl[c], kr[c]) for c in range(3)]
                if any(x == 'Hh' for x in k): continue
                if any(d[c] not in lp.ext_block(pieces[0], pieces[0], zb[c]) for c in range(3)): continue
                for x in TL:
                    for y in TR: res.append((r, X[0], dl[t], ('root', x, y)))
    return res
def show(T):
    if T[0] == 'leaf': return str(T[1])
    if T[0] == 'root': return f'p({show(T[1])} * {show(T[2])})'
    return f'h{T[3] + 1}({show(T[1])} * {show(T[2])})'
if __name__ == '__main__':
    target = (1, 1, 0)
    found = []
    for key, (cyc, classes) in lp.cycles().items():
        if key[0] != '8A': continue
        n = len(cyc) - 1
        for zeta in lp.realizations(cyc, classes):
            opts = [lp.step_options(cyc[i], cyc[i + 1], zeta) for i in range(n)]
            for choice in itertools.product(*opts):
                for (r, X, dL, T) in trees_F2(cyc, zeta, target, choice):
                    if lp.killed_by('eps', X, dL): continue
                    found.append((key, zeta, choice[-1][0], r, X, dL, show(T)))
    print('surviving (1,1,0) trees on 8A based at P:', len(found))
    seen = set()
    for f in found:
        key, zeta, sd, r, X, dL, s = f
        curves3 = tuple(zeta[nm][2] for nm in ('P', 'Q', 'R'))
        sig = (key[1:], curves3, s)
        if sig in seen: continue
        seen.add(sig)
        if len(seen) <= 25: print(key, 'zeta', {k: v for k, v in zeta.items()}, 'B3 curves P,Q,R', curves3, 'step', sd, '|', s)
