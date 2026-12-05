"""Surface factors of the decisive trees: on surface a an edge whose homotopy sits on surface c carries h_a if c = a,
i_a p_a if a < c, and the identity if a > c; the root carries p_a.  Prints, for each tree, the sequence of operations
from the innermost edge outwards on each surface, with the inputs joined at each edge."""
import itertools, json
from trees import analyse_trees, show
import long_paths as lp
def spine(T):
    """The comb as a list of (joined leaf, surface of h) from the innermost edge outwards, and the right leaf at the root."""
    left, right = T[1], T[2]
    seq = []
    node = left
    while node[0] == 'node':
        a, b, c = node[1], node[2], node[3]
        if b[0] == 'node': seq.append((a[1], c)); node = b
        else: seq.append(((a[1], b[1]), c)); break
    return list(reversed(seq)), right[1]
P, Q, R = lp.T('P', 'k'), lp.T('Q', 'k'), lp.T('R', "k'")
cyc = [P, lp.L(0), lp.L(1), lp.L(4), lp.L(12), lp.L(15), R, Q, P]
zeta = {'P': (1, 1, 1), 'Q': (1, 1, -1), 'R': (1, 1j, 1j)}
names = {1: 'entry', 2: 'th^1', 3: 'th^3', 4: 'th^8', 5: 'th^3', 6: 'exit', 7: 'fall', 8: 'step'}
opts = [lp.step_options(cyc[i], cyc[i + 1], zeta) for i in range(8)]
table = {}
for target in [(1, 1, 0), (1, 0, 1), (0, 1, 1)]:
    rows = []
    for choice in itertools.product(*opts):
        for (r, X, dL, T) in analyse_trees(cyc, zeta, target, choice):
            if lp.killed_by('eps', X, dL): continue
            seq, rt = spine(T)
            fac = {}
            for a in range(3):
                ops = []
                for joined, c in seq:
                    op = f'h{a + 1}' if c == a else (f'i{a + 1}p{a + 1}' if a < c else 'id')
                    j = joined if isinstance(joined, tuple) else (joined,)
                    ops.append(f'{op}[{"*".join(names[x] for x in j)}]')
                ops.append(f'p{a + 1}[*{names[rt]}]')
                fac[a + 1] = ops
            rows.append({'tree': show(T), 'step degrees': choice[-1][0], 'factors': fac})
    table[str(target)] = rows
    print(f'== component {target}: {len(rows)} trees')
    for row in rows:
        print('  ', row['tree'], ' step degrees', row['step degrees'])
        for a, ops in row['factors'].items(): print(f'      B{a}: ' + ' -> '.join(ops))
json.dump(table, open('decisive_trees.json', 'w'), indent=1)
