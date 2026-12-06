# The split Weil eightfold at E_0^8: the Bhattacharjee ladder and the target rank of a stamp, and the mirror counts
# of the 128 signed fourfolds (Theorem "The mirror matrix of the signed n-folds", n = 4).
# r_k(gamma) = rank of wedge^k V -> H^*(A), w -> w _| gamma, A = E_0^8, V = H^1(O) + H^0(T) (dim 16),
# gamma = N omega + sum_k c_k theta_h^k, omega = c_1 c_2 c_3 c_4 + cbar_1 ... cbar_4 the real Weil class of the split
# family (K = Q(i) acting by i on z_1..z_4 and by -i on z_5..z_8), over GF(p), p = 998244353.
import itertools, random, json, sys, time
P = 998244353; I = pow(3, (P - 1) // 4, P); assert I * I % P == P - 1
n = 4; g = 2 * n
def sgn_before(m, b): return -1 if bin(m & ((1 << b) - 1)).count('1') % 2 else 1
def wedge_bit(form, b):
    out = {}
    for m, c in form.items():
        if m >> b & 1: continue
        k = m | 1 << b; out[k] = (out.get(k, 0) + sgn_before(m, b) * c) % P
    return out
def contract_bit(form, b):
    out = {}
    for m, c in form.items():
        if not m >> b & 1: continue
        k = m & ~(1 << b); out[k] = (out.get(k, 0) + sgn_before(m, b) * c) % P
    return out
def mul(x, y):
    out = {}
    for a, ca in x.items():
        for b, cb in y.items():
            if a & b: continue
            s = 0; bb = b
            while bb:
                j = (bb & -bb).bit_length() - 1; bb &= bb - 1
                s += bin(a >> (j + 1)).count('1')
            k = a | b; out[k] = (out.get(k, 0) + (-1) ** s * ca * cb) % P
    return {k: v for k, v in out.items() if v}
def add(*fs):
    out = {}
    for f in fs:
        for k, v in f.items(): out[k] = (out.get(k, 0) + v) % P
    return {k: v for k, v in out.items() if v}
def scal(c, f): return {k: v * c % P for k, v in f.items()}
half_i = I * pow(2, P - 2, P) % P
def two(i, j, c): return mul({1 << i: 1}, {1 << (g + j): c})        # c dz_i ^ dzbar_j
def theta(h): return add(*[two(x, x, half_i * h[x] % P) for x in range(g)])
def power(f, k):
    r = {0: 1}
    for _ in range(k): r = mul(r, f)
    return r
alpha = {0: 1}; alphab = {0: 1}
for j in range(n):
    alpha = mul(alpha, two(j, n + j, half_i)); alphab = mul(alphab, two(n + j, j, half_i))
omega = add(alpha, alphab)
def gamma_shape(N, cs, h):
    th = theta(h); gm = scal(N % P, omega)
    for k, c in enumerate(cs): gm = add(gm, scal(c % P, power(th, k)))
    return gm
def act(gens, form):
    f = form
    for x in reversed(gens):
        f = wedge_bit(f, g + x) if x < g else contract_bit(f, x - g)
        if not f: break
    return f
def rank(rows):
    piv = {}; r = 0
    for row in rows:
        row = dict(row)
        while row:
            k = max(row); c = row[k]
            if k in piv:
                prow = piv[k]; f = c * pow(prow[k], P - 2, P) % P
                for kk, vv in prow.items():
                    row[kk] = (row.get(kk, 0) - f * vv) % P
                    if row[kk] == 0: del row[kk]
            else:
                piv[k] = row; r += 1; break
    return r
def ranks(gm, kmax):
    out = []
    for k in range(kmax + 1):
        rows = [act(list(w), gm) for w in itertools.combinations(range(2 * g), k)]
        out.append(rank([x for x in rows if x])); print('   k =', k, 'rank', out[-1], flush=True)
    return out
res = {}
random.seed(1)
kmax = int(sys.argv[1]) if len(sys.argv) > 1 else 4
for h in ([1] * g, [3] + [1] * (g - 1)):
    cs = [random.randrange(1, 10 ** 6) for _ in range(g + 1)]
    gm = gamma_shape(random.randrange(1, 10 ** 6), cs, h)
    t0 = time.time(); r = ranks(gm, kmax)
    res['h=' + ''.join(map(str, h))] = r
    print('polarised shape h =', h, 'ladder r_0..r_%d =' % kmax, r, '(%.0fs)' % (time.time() - t0), flush=True)
# the mirror counts of the signed fourfolds, by the closed form of the paper
import sympy as sp
t = sp.symbols('t')
l0 = 1 + 10 * t + t ** 2; l2 = (1 + t) ** 2
Pn = sp.expand(4 ** (n - 2) * ((1 + t) ** 2 * (l0 ** n + l2 ** n) - 2 * (1 - t) ** (2 * n + 2)))
Tn = sp.expand(4 ** (n - 2) * ((1 + t) ** 2 * ((1 - 10 * t + t ** 2) ** n + (1 - t) ** (2 * n)) - 2 * (1 - t) ** 2 * (1 + t) ** (2 * n)))
dims = [int(Pn.coeff(t, k + 1)) for k in range(2 * n + 1)]; tr = [int(Tn.coeff(t, k + 1)) for k in range(2 * n + 1)]
sym = [(a + b) // 2 for a, b in zip(dims, tr)]
res['signed_fourfolds'] = dict(pieces=2 ** (2 * n - 1), dims=dims, symmetric=sym, antisymmetric=[a - s for a, s in zip(dims, sym)],
                               chi=sum((-1) ** k * x for k, x in enumerate(dims)))
res['HT2'] = (2 * g) * (2 * g - 1) // 2; res['family_dim'] = n * n
print(json.dumps(res, indent=1))
json.dump(res, open('eightfold_ladder.json', 'w'), indent=1)
