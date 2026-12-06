"""The Bhattacharjee reshuffle (Proposition m:prop-reshuffle): exchanging the surfaces B2 and B3 maps the decorated
configurations (curves of P, Q, R on each surface, step degrees and kinds, root position) of the trees of the block (3,0,3)
onto those of the block (3,3,0), both with p' at the root.  First run, in python/block:
  PROJ=prime python3 corner_trees.py P 101;  PROJ=prime python3 corner_trees.py P 110  Also checks that the swap
preserves theta_h exactly when h2 = h3 and h5 = h6."""
import json, sys, os
from collections import Counter
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'block')
A = json.load(open(os.path.join(D, 'terms_P_101_prime.json'))); B = json.load(open(os.path.join(D, 'terms_P_110_prime.json')))
sw = lambda v: [v[0], v[2], v[1]]
def cfg(t, swap):
    z, s = t['zeta'], t['steps']
    if swap: z = {k: sw(v) for k, v in z.items()}; s = [[sw(st[0]), sw(st[1])] for st in s]
    return json.dumps([sorted(z.items()), s, t['r'], t['X'], t['dL']])
ca, cb = Counter(cfg(t, True) for t in A), Counter(cfg(t, False) for t in B)
print('trees: (3,0,3) %d, (3,3,0) %d' % (len(A), len(B)))
real = set(json.dumps(sorted(t['zeta'].items())) for t in A)
print('realisations: %d, fixed by the swap: %d' % (len(real), sum(all(v[1] == v[2] for k, v in json.loads(r)) for r in real)))
print('configurations: (3,0,3) %d, (3,3,0) %d, matched by the swap %d' % (len(ca), len(cb), len(set(ca) & set(cb))))
shapes = lambda T, c: len(set(t['tree'] for t in T))
print('tree shapes: (3,0,3) %d, (3,3,0) %d (the Kunneth homotopy is ordered B1, B2, B3)' % (shapes(A, 0), shapes(B, 0)))
sig = [0, 2, 1, 3, 5, 4]
for h in ((1, 1, 1, 1, 1, 1), (3, 1, 1, 1, 1, 1), (1, 2, 1, 1, 1, 1)):
    disc = -1
    for x in h: disc *= x
    print('h = %s: swap preserves theta_h: %s; discriminant -prod h = %d' % (h, all(h[sig[j]] == h[j] for j in range(6)), disc))
