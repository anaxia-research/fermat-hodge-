"""Independent checks of the 2-torsion statements, from the sector multiplicities c_ij(eta) of the pairs of pieces.
(a) For every family of eight threefolds and every involution g, the family's rows of the matrix chi_g(P_i,P_j)
    (signs included) add up to zero: twists constant along a family make the threefolds invisible on G[2].
(b) Witnesses for every proper subgroup H of G[2]: twists (mod 2) meeting the H-sector bounds, checked from c."""
import numpy as np, itertools, json, sys
sys.argv = ['x']
from sub_anneal2 import run
from target_sectors import pieces
X = np.load('chi_g_pairs.npy'); c = np.load('c_sectors.npy'); n = c.shape[0]
L = json.load(open('ladder_sectors.json'))
U = np.zeros((4, 4, 4), np.int64)
for k, v in L['U'].items(): U[tuple(int(x) for x in k.strip('()').split(','))] = v
XI = list(itertools.product(range(4), repeat=3))
fam = {}
for i in range(32):
    z = pieces[i][2][1]
    key = 'T0' if pieces[i][2][0] == 'T0' else 'A@' + str([cc for cc in range(3) if z[cc] % 2 == 0][0])
    fam.setdefault(key, []).append(i)
tw = [g for g in itertools.product((0, 2), repeat=3) if g != (0, 0, 0)]
print('(a) family row sums vanish on G[2]:', all(np.allclose(X[g][mem].sum(0), 0) for g in tw for mem in fam.values()))
def chi_sectors(kap):
    out = np.zeros((4, 4, 4), np.int64)
    for i in range(n):
        for j in range(n):
            d = (kap[i] - kap[j]) % 4; out += np.roll(c[i, j], shift=tuple(-d), axis=(0, 1, 2))
    return out
def check(kap, q):
    ch = chi_sectors(kap); agg = {}; aggU = {}
    for xi in XI:
        k = q(xi); agg[k] = agg.get(k, 0) + ch[xi]; aggU[k] = aggU.get(k, 0) + U[xi]
    return all(agg[k] <= aggU[k] for k in agg), ch.sum()
if __name__ == '__main__':
    results = {}
    # order-two subgroups <g_b>, b != 0 ; order-four subgroups orthogonal to b
    for b in itertools.product((0, 1), repeat=3):
        if b == (0, 0, 0): continue
        q2 = lambda x, b=b: (sum(t * bb for t, bb in zip(x, b)) % 2,)
        q4 = lambda x, b=b: min(tuple(t % 2 for t in x), tuple((t % 2 + bb) % 2 for t, bb in zip(x, b)))
        for name, q in ((f'<g_{b}>', q2), (f'G[2] cap {b}-perp', q4)):
            best, labels, UH = run(name, q, restarts=12, steps=20000, seed=3)
            ok = False
            if best[0] == 0:
                kq = best[1][0]; rep = {l: next(x for x in XI if q(x) == l) for l in labels}
                kap = np.array([rep[labels[a]] for a in kq])
                ok, tot = check(kap, q)
                np.save(f'witness_{name.replace(" ", "_")}.npy', kap)
            results[name] = bool(ok); print(name, 'witness verified' if ok else 'NO WITNESS', flush=True)
    for nm, f in (('control', 'bits_control.npy'), ('i2i3', 'bits_i2i3.npy')):
        bits = np.load(f); print(nm, 'CP-SAT witness shape', bits.shape)
    json.dump(results, open('witnesses.json', 'w'), indent=1)
    print(results)

