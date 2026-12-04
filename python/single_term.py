"""One term on each falling path (Proposition m:prop-oneterm of the paper).

For each kind of closed path of Proposition m:prop-falling, read from a threefold piece back to it, and each
component of block degree e_j + e_m, enumerate the 42 planar binary trees with six leaves and the 81 placements of
the homotopies of the Kunneth model, and keep the terms that survive the three rules of the proof:
  (a) an internal edge whose leaves are powers of theta, possibly preceded by an entry of raw degree three or
      followed by an exit of raw degree zero, carries a representative, and the homotopy kills it;
  (b) h_c cannot lower the degree on B_c below the lowest degree of the Hom complex at the edge
      (0 if the edge ends at a line bundle, -1 if it ends at a curve, through the Koszul cone);
  (c) i_a p_a, which accompanies h_c for a < c, and the final p_a vanish on an element of degree d on B_a
      when Ext^d on B_a between the ends of the edge is zero.
Exactly one term survives in every case: the comb from the non-holomorphic step, with the homotopies in
non-increasing order of the surface.  Also checks the characters of mu_4 used in part (iii).

Pieces, surface by surface: ('L', l) is L^l and ('C', l) is O_Gamma (x) L^l.  Twists k = -1 and k' = 18.
"""
import itertools


def ext_degrees(src, tgt):
    (s, a), (t, b) = src, tgt
    n = b - a
    if s == 'L' and t == 'L':
        return {0} if n > 0 else ({0, 1, 2} if n == 0 else {2})
    if s == 'L' and t == 'C':
        return {0} if n > 0 else ({0, 1} if n == 0 else {1})
    if s == 'C' and t == 'L':
        return {1} if n > 0 else ({1, 2} if n == 0 else {2})
    return {0, 1} if n > 0 else ({0, 1, 2} if n == 0 else {1, 2})   # a curve to itself (the root)


def min_degree(tgt):
    return 0 if tgt[0] == 'L' else -1


def trees(a, b):
    if a == b:
        return [((a, b), None)]
    return [((a, b), (l, r)) for s in range(a, b) for l in trees(a, s) for r in trees(s + 1, b)]


def internal_nodes(t, root=True):
    iv, ch = t
    if ch is None:
        return []
    return ([] if root else [iv]) + internal_nodes(ch[0], False) + internal_nodes(ch[1], False)


def evaluate(t, deco, steps, pieces):
    """Block degrees at the root after p, or None if a rule (b) or (c) kills the term."""
    iv, ch = t
    a, b = iv
    if ch is None:
        return list(steps[a - 1])
    left = evaluate(ch[0], deco, steps, pieces)
    right = evaluate(ch[1], deco, steps, pieces) if left is not None else None
    if right is None:
        return None
    d = [left[x] + right[x] for x in range(3)]
    src, tgt = pieces[a - 1], pieces[b]
    if iv in deco:
        c = deco[iv]
        if d[c] - 1 < min_degree(tgt):
            return None
        if any(d[x] not in ext_degrees(src, tgt) for x in range(c)):
            return None
        d[c] -= 1
    elif any(d[x] not in ext_degrees(src, tgt) for x in range(3)):
        return None
    return d


def kinds(pieces, steps):
    out = []
    for r in range(6):
        s, t, d = pieces[r], pieces[r + 1], steps[r]
        if s[0] == 'L' and t[0] == 'L' and d == (0, 0, 0):
            out.append('th')
        elif s[0] == 'C' and t[0] == 'L' and d == (1, 1, 1):
            out.append('en')
        elif s[0] == 'L' and t[0] == 'C' and d == (0, 0, 0):
            out.append('ex')
        else:
            out.append('x')
    return out


def harmonic(iv, kd):
    a, b = iv
    seg = kd[a - 1:b]
    return (all(x == 'th' for x in seg) or (seg[0] == 'en' and all(x == 'th' for x in seg[1:]))
            or (seg[-1] == 'ex' and all(x == 'th' for x in seg[:-1])))


def survivors(steps, pieces, target, rule_a=True):
    kd = kinds(pieces, steps)
    out = []
    for t in trees(1, 6):
        edges = internal_nodes(t)
        if rule_a and any(harmonic(e, kd) for e in edges):
            continue
        for choice in itertools.product(range(3), repeat=len(edges)):
            deco = dict(zip(edges, choice))
            if evaluate(t, deco, steps, pieces) == list(target):
                out.append((t, deco))
    return out


def characters(m):
    """Exponents mod 4 of the characters of mu_4 (pull-back) on the functions on E_0 = C/Z[i] with poles of
    order at most m at the origin: 1, and one function of each exact pole order 2..m."""
    return sorted({0} | {(-p) % 4 for p in range(2, m + 1)})


k, kp, b, c, d = -1, 18, 1, 4, 12
P, Pp, L = ('C', k), ('C', kp), (lambda l: ('L', l))
A, Z = (1, 1, 1), (0, 0, 0)
PATHS = {
    '(i) at P':        ([P, L(0), L(b), L(c), L(d), Pp, P], [A, Z, Z, Z, Z, A]),
    "(i) at P'":       ([Pp, P, L(0), L(b), L(c), L(d), Pp], [A, A, Z, Z, Z, Z]),
    '(ii) at P':       ([P, L(b), L(c), L(d), L(15), Pp, P], [A, Z, Z, Z, Z, A]),
    "(ii) at P'":      ([Pp, P, L(b), L(c), L(d), L(15), Pp], [A, A, Z, Z, Z, Z]),
    '(iii) at (k,2)':  ([P, L(0), L(b), L(c), L(d), L(15), P], [A, Z, Z, Z, Z, A]),
    "(iii) at (k',5)": ([Pp, L(0), L(b), L(c), L(d), L(15), Pp], [(2, 2, 2), Z, Z, Z, Z, Z]),
}

if __name__ == '__main__':
    print('planar binary trees with six leaves:', len(trees(1, 6)))
    for name, (pieces, steps) in PATHS.items():
        for j, m in itertools.permutations(range(3), 2):
            tgt = [0, 0, 0]; tgt[j] = 1; tgt[m] = 1
            without_a = len(survivors(steps, pieces, tgt, rule_a=False))
            s = survivors(steps, pieces, tgt)
            assert len(s) == 1, (name, j, m, len(s))
            t, deco = s[0]
            order = [deco[e] + 1 for e in sorted(deco, key=lambda e: e[1] - e[0])]
            assert order == sorted(order, reverse=True)
            assert sorted(order) == sorted([j + 1, m + 1] + [3 - j - m + 1] * 2)
            print(f'{name:16s} (j,m)=({j+1},{m+1}): rules (b),(c) leave {without_a:2d}; with (a) one term, '
                  f'homotopies on B{order} from the innermost edge')
    for mm in (6, 10, 26, 40):
        assert characters(mm) == [0, 1, 2, 3]
    print('every character of mu_4 occurs on sections of degree >= 6')
    print('terms:', 768 * 6 * 504, '->', 768 * 2 * 3)
