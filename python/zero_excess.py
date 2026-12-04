"""All closed paths of excess zero through a threefold piece for the two-twist target of Corollary m:cor-twotarget.
Pieces: the eight line bundles of the second arrangement (level, shift) and threefold pieces in four classes
(k,2), (k,3), (k',4), (k',5) with 4, 4, 12, 12 members (distinct pieces have distinct zeta, so rho >= 1).
A step a -> b has raw degree delta = 1 + s_a - s_b (twisted degree one) and is allowed when Ext^delta can be nonzero:
  line bundle -> line bundle: 0 rising, 6 falling;  line bundle -> twist k': 0;  line bundle -> twist k: 3;
  twist k -> line bundle: 3;  twist k' -> line bundle: 6;
  threefold -> threefold: rho >= 2 if the shifts have the same parity (equal zeta1 zeta2 zeta3), rho >= 1 otherwise;
  same twist: delta in [rho, 6 - rho];  twist k -> twist k': delta in [rho, 3];  twist k' -> twist k: delta in [3, 6 - rho].
Pieces are visited at most once (q is strictly triangular, the one y-step returns)."""
import itertools
LB = [(0, 0), (1, 1), (2, 1), (4, 2), (10, 2), (12, 3), (13, 3), (15, 4)]
TF = {('k', 2): 4, ('k', 3): 4, ("k'", 4): 12, ("k'", 5): 12}
nodes = [('L', l, s) for l, s in LB] + [('T', tw, s) for (tw, s) in TF]

def allowed(a, b):
    if a[0] == 'T' and b[0] == 'T':
        # c = parity of the shift; equal c means equal zeta1 zeta2 zeta3, hence rho >= 2
        delta = 1 + a[2] - b[2]
        rmin = 2 if (a[2] - b[2]) % 2 == 0 else 1
        if a[1] == b[1]: lo, hi = rmin, 6 - rmin
        elif a[1] == 'k': lo, hi = rmin, 3
        else: lo, hi = 3, 6 - rmin
        return delta if lo <= delta <= hi else None
    delta = 1 + a[2] - b[2]
    if a[0] == 'L' and b[0] == 'L':
        ok = (b[1] > a[1] and delta == 0) or (b[1] < a[1] and delta == 6)
    elif a[0] == 'L':
        ok = delta == (0 if b[1] == "k'" else 3)
    else:
        ok = delta == (3 if a[1] == 'k' else 6)
    return delta if ok else None

def paths(base, maxlen):
    out = []
    def rec(path, used, exc):
        a = path[-1]
        for b in nodes:
            d = allowed(a, b)
            if d is None: continue
            e = exc + d - 1
            if b == base and len(path) >= 2:
                if e == 0: out.append((tuple(path), ))
                continue
            if b[0] == 'L' and b in used: continue
            if b[0] == 'T' and used.get(b, 0) >= TF[(b[1], b[2])] - (1 if b == base else 0): continue
            if len(path) >= maxlen: continue
            u = dict(used); u[b] = u.get(b, 0) + 1
            rec(path + [b], u, e)
    rec([base], {}, 0)
    return out

if __name__ == '__main__':
    from collections import Counter
    for base in [('T', 'k', 2), ('T', 'k', 3), ('T', "k'", 4), ('T', "k'", 5)]:
        P = paths(base, 12)
        by_len = Counter(len(p[0]) for p in P)
        print(base[1:], 'closed paths of excess zero by length:', dict(sorted(by_len.items())))
        shapes = sorted(set(tuple((x[0], x[1]) if x[0] == 'T' else ('L',) for x in p[0]) for p in P if len(p[0]) == 7))[:3]
        for p in [q for q in P if len(q[0]) == 8][:2]:
            print('    e.g.', ' -> '.join(f'L^{x[1]}[{x[2]}]' if x[0] == 'L' else f'({x[1]},{x[2]})' for x in p[0]))
