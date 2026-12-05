"""Witnesses for all proper subgroups of G[2], obtained from verified ones by permuting the three surfaces (which
permutes the pieces and the coordinates of the twists) and checked again from the sector multiplicities."""
import numpy as np, itertools, json, glob
from verify_witnesses import check, XI
from target_sectors import pieces
n = len(pieces)
def perm_index(p):
    """piece i -> index of the piece with permuted components (lines fixed)."""
    key = {}
    for i, (P, s, tag) in enumerate(pieces): key[(tag[0], tuple(tag[1]) if tag[0] != 'L' else tag[1])] = i
    out = []
    for i, (P, s, tag) in enumerate(pieces):
        if tag[0] == 'L': out.append(i); continue
        z = tag[1]; zp = tuple(z[p.index(c)] for c in range(3))     # new component c is old component p^{-1}(c)
        out.append(key[(tag[0], zp)])
    return out
def q_order2(b): return lambda x: (sum(t * bb for t, bb in zip(x, b)) % 2,)
def q_order4(b): return lambda x: min(tuple(t % 2 for t in x), tuple((t % 2 + bb) % 2 for t, bb in zip(x, b)))
known = {}
for f in glob.glob('witness_*.npy'):
    name = f[len('witness_'):-4].replace(',_', ', ').replace('G[2]_cap_', 'G[2] cap ')
    if name.startswith('final'): continue
    known[name] = np.load(f)
for nm, f in (('G[2] cap (1, 1, 0)-perp', 'bits_control.npy'), ('G[2] cap (1, 0, 0)-perp', 'bits_i2i3.npy')):
    known.setdefault(nm, np.load(f))
res = {}
for b in itertools.product((0, 1), repeat=3):
    if b == (0, 0, 0): continue
    for kind, q in (('order2', q_order2), ('order4', q_order4)):
        target = (f'<g_{b}>' if kind == 'order2' else f'G[2] cap {b}-perp')
        ok = False; how = None
        for p in itertools.permutations(range(3)):
            bsrc = tuple(b[p[c]] for c in range(3))                   # source subgroup mapped onto b by p
            src = (f'<g_{bsrc}>' if kind == 'order2' else f'G[2] cap {bsrc}-perp')
            if src not in known: continue
            kap = known[src]; pi = perm_index(p)
            new = np.zeros_like(kap)
            for i in range(n): new[pi[i]] = [kap[i][p[c]] for c in range(3)]
            good, tot = check(new, q(b))
            if good: ok = True; how = (src, p); np.save(f'witnesses/witness_final_{kind}_{"".join(map(str, b))}.npy', new); break
        res[target] = ok; print(target, 'verified' if ok else 'NOT FOUND', how, flush=True)
json.dump({k: bool(v) for k, v in res.items()}, open('witnesses_final.json', 'w'), indent=1)
print('all proper subgroups met:', all(res.values()))
