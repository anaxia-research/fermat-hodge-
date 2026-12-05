"""Explicit surviving decorated trees on one closed path of length eight (the rules of long_paths.py, with the trees
recorded).  A tree is ('leaf', i) or ('node', left, right, c) with c the surface carrying h on the edge above the
node (on surfaces a < c the edge carries i_a p_a, on a > c the identity).  The root carries the projection."""
import sys, itertools
sys.path.insert(0, __import__('os').path.join(__import__('os').path.dirname(__import__('os').path.abspath(__file__)), '..'))
import long_paths as lp
def analyse_trees(pieces, zeta, target, leafopts):
    n = len(pieces) - 1
    kinds = [lp.leaf_kind(pieces[i], pieces[i + 1]) for i in range(n)]
    zb = [{nm: zeta[nm][c] for nm in zeta} for c in range(3)]
    t = [c for c in range(3) if target[c] == 0][0]
    memo = {}
    def states(a, b):
        if (a, b) in memo: return memo[(a, b)]
        if a == b:
            d, k = leafopts[a - 1]; out = {(d, k): [('leaf', a)]}
            memo[(a, b)] = out; return out
        out = {}
        if lp.harmonic(kinds[a - 1:b]): memo[(a, b)] = out; return out
        src, tgt = pieces[a - 1], pieces[b]
        for s in range(a, b):
            for (dl, kl), TL in states(a, s).items():
                for (dr, kr), TR in states(s + 1, b).items():
                    d = [dl[c] + dr[c] for c in range(3)]; k = [lp.mulkind(kl[c], kr[c]) for c in range(3)]
                    for c in range(3):
                        ok = True; nd, nk = list(d), list(k)
                        for a2 in range(c):
                            if nk[a2] == 'Hh' or nd[a2] not in lp.ext_block(src, tgt, zb[a2]): ok = False; break
                            if nk[a2] != 'I': nk[a2] = 'H'
                        if not ok or nk[c] in ('I', 'H', 'Hh'): continue
                        lo = 0 if tgt[0] == 'L' else -1
                        if nd[c] - 1 < lo: continue
                        nd[c] -= 1; nk[c] = 'Hh'
                        key = (tuple(nd), tuple(nk))
                        out.setdefault(key, []).extend(('node', x, y, c) for x in TL for y in TR)
        memo[(a, b)] = out; return out
    surv = []
    for r in range(1, n):
        X = pieces[r]
        for (dl, kl), TL in states(1, r).items():
            for (dr, kr), TR in states(r + 1, n).items():
                d = tuple(dl[c] + dr[c] for c in range(3))
                if d != tuple(target): continue
                k = [lp.mulkind(kl[c], kr[c]) for c in range(3)]
                if any(x == 'Hh' for x in k): continue
                if any(d[c] not in lp.ext_block(pieces[0], pieces[0], zb[c]) for c in range(3)): continue
                for x in TL:
                    for y in TR: surv.append((r, X[0], dl[t], ('root', x, y)))
    return surv
def show(T):
    if T[0] == 'leaf': return str(T[1])
    if T[0] == 'root': return f'p({show(T[1])} * {show(T[2])})'
    return f'h{T[3] + 1}({show(T[1])} * {show(T[2])})'
if __name__ == '__main__':
    U = lp.UNITS
    P, Q, R = lp.T('P', 'k'), lp.T('Q', 'k'), lp.T('R', "k'")
    climb = [lp.L(0), lp.L(1), lp.L(4), lp.L(12), lp.L(15)]
    cyc = [P] + climb + [R, Q, P]
    zeta = {'P': (1, 1, 1), 'Q': (1, 1, -1), 'R': (1, 1j, 1j)}
    n = len(cyc) - 1
    opts = [lp.step_options(cyc[i], cyc[i + 1], zeta) for i in range(n)]
    print('steps:', [lp.leaf_kind(cyc[i], cyc[i + 1]) for i in range(n)], ' options per step:', [len(o) for o in opts])
    for target in [(1, 1, 0), (1, 0, 1), (0, 1, 1)]:
        tot = []
        for choice in itertools.product(*opts):
            surv = analyse_trees(cyc, zeta, target, choice)
            left = [s for s in surv if not lp.killed_by('eps', s[1], s[2])]
            for s in left: tot.append((choice[-1], s))
        print(f'target {target}: {len(tot)} surviving decorated trees')
        for ch, (r, X, dL, T) in tot[:12]:
            print(f'   step Q->P degrees {ch[0]}; root split at {r} ({X}), left degree on B_t {dL}:  {show(T)}')
