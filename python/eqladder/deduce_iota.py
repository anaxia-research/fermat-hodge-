"""Verify the deduction from the iota window: over all class sums, chi_iota in [158, 346] forces chi_iota = 322."""
import numpy as np, itertools
X = np.load('chi_g_pairs.npy'); M = np.round(X[2, 2, 2].real).astype(int)
from exact2 import classes
cls, sgn, G = classes(M)
sizes = [cls.count(C) for C in range(G.shape[0])]
print('iota classes:', G.shape[0], 'sizes', sizes); print(G)
vals = {}
ranges = [range(-s, s + 1, 2) for s in sizes]
for y in itertools.product(*ranges):
    y = np.array(y); v = int(y @ G @ y)
    if 158 <= v <= 346: vals.setdefault(v, []).append(tuple(y))
print({v: len(l) for v, l in vals.items()})
for v, l in vals.items(): print(v, l[:6])
