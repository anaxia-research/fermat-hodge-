# The smooth face and the integer face of a Weil lock (Proposition "The smooth face does not click" and
# Corollary "The integer face of a Weil lock" of the paper).
#
# (1) Ladders.  For a polarised abelian 2n-fold of Weil type, in the model with coordinates z_1..z_2n,
#     theta_h = sum_j h_j dz_j ^ dzbar_j and Weil class alpha = dz_1..dz_n dzbar_{n+1}..dzbar_{2n} (plus its
#     conjugate), gamma = N(alpha + alphabar) + sum_k c_k theta_h^k.  V = H^1(O) + H^0(T) acts by wedge with
#     dzbar_k and contraction with d/dz_k, and r_k is the rank of wedge^k V -> H^*(A), w -> w _| gamma.
#     Ranks are computed modulo p = 2^61 - 1 at random integer parameters (lower bounds for the generic
#     rank over Q).  The proposition says r_k does not depend on h; the script checks this at n = 3 for
#     forms h in the discriminant classes [-1], [-3], [-7], [-11], [-21] over Q(i).
# (2) Classes.  The class [-m(h)] of theta_h: m(h) is the product of the inert primes dividing h_1...h_6
#     to an odd power (p = 3 mod 4 for Q(i); p = 2 mod 3 for Q(sqrt(-3))).  Prints the first classes.
#
# Usage: python3 smooth_face.py [--n5]     (--n5 adds the ladder for n = 5, a few minutes)
import itertools, random, sys

P = 2**61 - 1
def pc(x): return bin(x).count('1')
def wedge(k, vec):
    out = {}
    for m, c in vec.items():
        if m >> k & 1: continue
        s = -1 if pc(m & ((1 << k) - 1)) & 1 else 1
        out[m | 1 << k] = (out.get(m | 1 << k, 0) + s * c) % P
    return {m: c for m, c in out.items() if c}
def contract(k, vec):
    out = {}
    for m, c in vec.items():
        if not m >> k & 1: continue
        s = -1 if pc(m & ((1 << k) - 1)) & 1 else 1
        out[m ^ 1 << k] = (out.get(m ^ 1 << k, 0) + s * c) % P
    return {m: c for m, c in out.items() if c}
def mono(idx):
    v = {0: 1}
    for k in reversed(idx): v = wedge(k, v)
    return v
def mul(a, b):
    out = {}
    for m1, c1 in a.items():
        for m2, c2 in b.items():
            if m1 & m2: continue
            s = 0; x = m2
            while x:
                low = x & -x; k = low.bit_length() - 1
                s += pc(m1 >> (k + 1)); x ^= low
            out[m1 | m2] = (out.get(m1 | m2, 0) + (-1 if s & 1 else 1) * c1 * c2) % P
    return {m: c for m, c in out.items() if c}
def gamma(n, N, cs):
    d = 2 * n
    theta = {}
    for j in range(d):
        for m, c in mono([j, d + j]).items(): theta[m] = (theta.get(m, 0) + c) % P
    g = {0: cs[0] % P}; pw = {0: 1}
    for k in range(1, d + 1):
        pw = mul(pw, theta)
        for m, c in pw.items(): g[m] = (g.get(m, 0) + cs[k] * c) % P
    a = mono(list(range(n)) + [d + j for j in range(n, d)])
    ab = mono([d + j for j in range(n)] + list(range(n, d)))
    for m, c in list(a.items()) + list(ab.items()): g[m] = (g.get(m, 0) + N * c) % P
    return {m: c for m, c in g.items() if c}
def act(w, vec):
    for t, k in reversed(w):
        vec = wedge(k, vec) if t == 'w' else contract(k, vec)
        if not vec: break
    return vec
def rank_mod(rows):
    piv = {}; r = 0
    for row in rows:
        row = dict(row)
        while row:
            lead = max(row)
            if lead in piv:
                prow = piv[lead]; f = row[lead]
                for m, c in prow.items():
                    v = (row.get(m, 0) - f * c) % P
                    if v: row[m] = v
                    else: row.pop(m, None)
            else:
                inv = pow(row[lead], P - 2, P)
                piv[lead] = {m: c * inv % P for m, c in row.items()}; r += 1; break
    return r

def gamma_h(n, N, cs, h):
    d = 2 * n
    theta = {}
    for j in range(d):
        for m, c in mono([j, d + j]).items(): theta[m] = (theta.get(m, 0) + h[j] * c) % P
    g = {0: cs[0] % P}; pw = {0: 1}
    for k in range(1, d + 1):
        pw = mul(pw, theta)
        for m, c in pw.items(): g[m] = (g.get(m, 0) + cs[k] * c) % P
    a = mono(list(range(n)) + [d + j for j in range(n, d)])
    ab = mono([d + j for j in range(n)] + list(range(n, d)))
    for m, c in list(a.items()) + list(ab.items()): g[m] = (g.get(m, 0) + N * c) % P
    return {m: c for m, c in g.items() if c}

def ladder(n, h=None, seed=0):
    random.seed(20261206 + 97 * n + seed)
    d = 2 * n
    h = h or [1] * d
    OPS = [('w', d + k) for k in range(d)] + [('c', k) for k in range(d)]
    N = random.randrange(1, 10**9); cs = [random.randrange(1, 10**9) for _ in range(d + 1)]
    g = gamma_h(n, N, cs, h)
    return [rank_mod(act(w, g) for w in itertools.combinations(OPS, k)) for k in range(d + 1)]

def mclass(x, inert):
    m, p = 1, 2
    while p * p <= x:
        e = 0
        while x % p == 0: x //= p; e += 1
        if e % 2 and inert(p): m *= p
        p += 1
    if x > 1 and inert(x): m *= x
    return m

QI = lambda p: p % 4 == 3
QE = lambda p: p % 3 == 2

if __name__ == '__main__':
    ok = True
    expect = {2: [1, 8, 24, 8, 1], 3: [1, 12, 57, 112, 57, 12, 1], 4: [1, 16, 104, 304, 480, 304, 104, 16, 1],
              5: [1, 20, 165, 640, 1420, 2004, 1420, 640, 165, 20, 1]}
    ns = [2, 3, 4] + ([5] if '--n5' in sys.argv else [])
    for n in ns:
        r = ladder(n)
        good = r == expect[n] and r[2] == 7 * n * n - 2 * n and r == r[::-1]
        ok &= good
        print(f'n={n}: ladder {r}  r_2 = 7n^2-2n = {7*n*n-2*n}  {"ok" if good else "MISMATCH"}', flush=True)
    for h in ([1] * 6, [3, 1, 1, 1, 1, 1], [7, 1, 1, 1, 1, 1], [11, 1, 1, 1, 1, 1], [3, 7, 1, 1, 1, 1], [2, 3, 5, 7, 11, 13]):
        prod = 1
        for x in h: prod *= x
        r = ladder(3, h, seed=sum(h))
        good = r == expect[3]
        ok &= good
        print(f'n=3, h={h}: class [-{mclass(prod, QI)}] over Q(i), ladder {r}  {"ok" if good else "MISMATCH"}', flush=True)
    ci = [m for m in range(1, 60) if mclass(m, QI) == m]
    ce = [m for m in range(1, 60) if mclass(m, QE) == m]
    print('classes [-m] over Q(i), m < 60:       ', ci)
    print('classes [-m] over Q(sqrt(-3)), m < 60:', ce)
    print('settled: Q(i) m = 1 (Markman), 3 (Severn); Q(sqrt(-3)) m = 1, 2.  Next: Q(i) m =', ci[2], '; Q(sqrt(-3)) m =', ce[2])
    for x in range(1, 40):
        for l in (2, 3, 5):
            assert mclass(l ** 6 * x, QI) == mclass(x, QI) and mclass(l ** 6 * x, QE) == mclass(x, QE)
    print('scale invariance m(l^6 x) = m(x): ok for x < 40, l in {2,3,5}')
    print('ALL OK' if ok else 'FAILURES')
