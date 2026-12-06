# The split Weil eightfold over Q(i): the unit [i] fixes the Weil class (i^8 = 1, Lemma "Signs"(ii)), so the mirror can
# be taken with the whole group mu_4.  Target of a mu_4-symmetric stamp: rank of the contraction on HT^2(A)^{mu_4}.
# Weights under [i] (eigenvalue i^w): dz_l (l<4) +1, dz_l (l>=4) -1, so dzbar_k: -1 (k<4), +1 (k>=4) and the vector
# fields d/dz_l: -1 (l<4), +1 (l>=4).  Generators 0..7 = dzbar_k wedge, 8..15 = d/dz_l contraction (as in eightfold_ladder).
import itertools, random, json
exec(open('eightfold_ladder.py').read().split('res = {}')[0])
def weight(x): return (-1 if x < 4 else 1) if x < 8 else (-1 if x - 8 < 4 else 1)
def ranks_inv(gm, kmax):
    out = []
    for k in range(kmax + 1):
        ws = [w for w in itertools.combinations(range(16), k) if sum(weight(x) for x in w) % 4 == 0]
        rows = [act(list(w), gm) for w in ws]
        out.append((len(ws), rank([x for x in rows if x])))
    return out
# check that omega and theta have weight 0 mod 4
def form_weight(m):
    w = 0
    for b in range(16):
        if m >> b & 1: w += (1 if b < 4 else -1) if b < 8 else (-1 if b - 8 < 4 else 1)
    return w % 4
assert all(form_weight(m) == 0 for m in omega) and all(form_weight(m) == 0 for m in theta([1] * 8))
res = {}
random.seed(1)
for h in ([1] * 8, [3] + [1] * 7):
    cs = [random.randrange(1, 10 ** 6) for _ in range(9)]
    gm = gamma_shape(random.randrange(1, 10 ** 6), cs, h)
    r = ranks_inv(gm, 8)
    res['h=' + ''.join(map(str, h))] = r
    print('h =', h, '(dim of invariant wedge^k, rank) for k = 0..8:', r)
# family directions: H^1(T)^{K} = pairs (dzbar_k, d/dz_l) of weight 0 with both in the same eigenspace pattern
fam = [(k, 8 + l) for k in range(8) for l in range(8) if weight(k) + weight(8 + l) == 0]
res['HT2_inv_dim'] = res['h=11111111'][2][0]; res['target_mu4'] = res['h=11111111'][2][1]
# signed fourfolds: [i] maps Z_zeta to Z_{-zeta} (same sign), no block of Hom is fixed by [i] or [i]^3, so
# dim Ext^2(E_Z,4)^{mu_4} = (dim Ext^2 + tr(iota | Ext^2)) / 4 = (symmetric part) / 2
sym2 = json.load(open('eightfold_ladder.json'))['signed_fourfolds']['symmetric'][2]
res['signed_fourfolds_Ext2_mu4'] = sym2 // 2
print(json.dumps(res, indent=1)); json.dump(res, open('eightfold_mu4.json', 'w'), indent=1)
