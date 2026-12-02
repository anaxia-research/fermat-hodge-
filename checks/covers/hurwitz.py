"""Random Hurwitz data for a finite complex reflection group G and the discriminant class of
the Weil factor A_sigma(C), sigma the natural representation.

A datum is a tuple (g_1, ..., g_r) in G with g_1 ... g_r = 1.  The factor A_sigma(C) of the
G-cover C of P^1 with these local monodromies has H^1 equal to the parabolic cohomology of
the local system of sigma, of K-dimension m = -2n + sum_j rank(g_j - 1), with Hodge numbers
(p, q), p = sum_j age(g_j^{-1}) - n (Chevalley-Weil), and Hermitian form h computed exactly
by parabolic.par_form.  Its discriminant class is the class of det h in Q^x / N(K^x).

Usage:  python3 hurwitz.py <group> <seed> <count> [options]   (see main())
"""
import sys, os, random, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from fractions import Fraction as Fr
from qfield import K, mat_mul, mat_id, mat_inv
import parabolic as P
import rgroups as R


def codim(Mf):
    return int(np.linalg.matrix_rank(Mf - np.eye(Mf.shape[0]), tol=1e-7))


def age(Mf):
    ev = np.linalg.eigvals(Mf)
    a = np.angle(ev) / (2 * np.pi)
    a = np.where(a < -1e-9, a + 1, a)
    a = np.where(abs(a) < 1e-9, 0.0, a)
    return float(np.sum(a))


def hodge_p(Tf):
    """dim of the (1,0)-part over the given embedding: sum_j age(T_j^{-1}) - n"""
    n = Tf[0].shape[0]
    return sum(age(np.linalg.inv(T)) for T in Tf) - n


def irreducible(Tf):
    n = Tf[0].shape[0]
    rows = []
    for T in Tf:
        # X T - T X = 0, X as n*n vector (row-major)
        A = np.kron(np.eye(n), T.T) - np.kron(T, np.eye(n))
        rows.append(A)
    A = np.vstack(rows)
    s = np.linalg.svd(A, compute_uv=False)
    return int(np.sum(s < 1e-8)) == 1


def decompose(G, w_f, types, rng, tries=200):
    """reflections s_1, ..., s_k of the given eigenvalue types with s_1 ... s_k = w (float);
    returns list of indices into G.refl, or None"""
    for _ in range(tries):
        out = []; cur = w_f.copy(); ok = True
        for j, t in enumerate(types):
            left = len(types) - j
            cands = [i for i, s in enumerate(G.refl) if abs(s['z'] - t) < 1e-9]
            rng.shuffle(cands)
            pick = None
            for i in cands:
                rest = np.linalg.inv(G.refl[i]['Mf']) @ cur
                c = codim(rest)
                if left == 1:
                    if c == 0:
                        pick = i; break
                    continue
                if c <= left - 1:
                    # check the determinant of the rest against the remaining types
                    dt = np.prod([types[jj] for jj in range(j + 1, len(types))])
                    if abs(np.linalg.det(rest) - dt) < 1e-7:
                        pick = i; break
            if pick is None:
                ok = False; break
            out.append(pick); cur = np.linalg.inv(G.refl[pick]['Mf']) @ cur
        if ok:
            return out
    return None


def sample(G, types, rng, extras=(), k_tail=None):
    """random tuple: extras (list of (exact, float) elements) first, then reflections of the
    eigenvalue types in `types` (list of complex numbers, shuffled), product 1.
    Returns list of (exact, float) matrices."""
    n = G.n
    types = list(types); rng.shuffle(types)
    k = k_tail if k_tail is not None else min(len(types), n + 2)
    head_types, tail_types = types[:len(types) - k], types[len(types) - k:]
    elems = list(extras)
    for t in head_types:
        cands = [s for s in G.refl if abs(s['z'] - t) < 1e-9]
        s = rng.choice(cands); elems.append((s['M'], s['Mf']))
    p = np.eye(n, dtype=complex)
    for _, gf in elems:
        p = p @ gf
    w = np.linalg.inv(p)
    idx = decompose(G, w, tail_types, rng)
    if idx is None:
        return None
    elems += [(G.refl[i]['M'], G.refl[i]['Mf']) for i in idx]
    # exact check of the product
    I = mat_id(n); q = I
    for ge, _ in elems:
        q = mat_mul(q, ge)
    if q != I:
        return None
    return elems


def disc_data(G, elems):
    K.D = G.D
    Ts = [e for e, _ in elems]
    res = P.par_form(Ts, G.H, check=True)
    d = res['det']
    split = P.is_norm(-d, G.D) if res['dim'] % 4 == 2 else P.is_norm(d, G.D)
    res['class'] = P.disc_class(d, G.D)
    res['split'] = split
    return res


GROUPS = dict(G24=R.G24, G25=R.G25, G26=R.G26, G32=R.G32, G33=R.G33, G34=R.G34)


def main():
    name = sys.argv[1]; seed = int(sys.argv[2]); count = int(sys.argv[3])
    rng = random.Random(seed)
    G = GROUPS[name]()
    K.D = G.D
    w = complex(np.exp(2j * np.pi / 3))
    # eigenvalue types for each group: m_sigma = 6 and Hodge numbers (3,3)
    if name == 'G24':
        types = [-1] * 12
    elif name == 'G25':
        types = [w] * 6 + [w.conjugate()] * 6
    elif name == 'G26':
        b = int(sys.argv[4]) if len(sys.argv) > 4 else 2
        types = [-1] * (12 - 2 * b) + [w] * b + [w.conjugate()] * b
    elif name == 'G32':
        types = [w] * 7 + [w.conjugate()] * 7
    elif name == 'G33':
        types = [-1] * 16
    elif name == 'G34':
        types = [-1] * 18
    print('#', G.name, 'D =', G.D, 'r =', len(types), 'seed', seed, flush=True)
    done = 0; t0 = time.time()
    while done < count:
        el = sample(G, types, rng)
        if el is None:
            continue
        Tf = [f for _, f in el]
        gen = len(G.reflection_closure(Tf)) == len(G.lines)
        irr = irreducible(Tf)
        p = hodge_p(Tf)
        res = disc_data(G, el)
        print(done, 'gen' if gen else 'proper', 'irr' if irr else 'red', 'p=%.0f' % p, 'dim', res['dim'],
              'sig', res['sig'], 'det', res['det'], 'class', res['class'],
              'split' if res['split'] else 'NONSPLIT', '%.0fs' % (time.time() - t0), flush=True)
        done += 1


if __name__ == '__main__':
    main()


def eig_signature(Mf):
    """sorted eigenvalue angles in [0,1), rounded"""
    ev = np.linalg.eigvals(Mf)
    a = np.angle(ev) / (2 * np.pi)
    a = np.where(a < -1e-9, a + 1, a)
    a = np.where(abs(a) < 1e-9, 0.0, a)
    return tuple(sorted(round(float(x) * 2520) / 2520 for x in a))


def random_element(G, angles, rng, length=40, tries=200000, scalar=None):
    """element of G (as a word in the reflections, optionally times an exact scalar) whose
    eigenvalues are exp(2 pi i a), a in `angles` (multiples of 1/2520); exact and float"""
    target = tuple(sorted(round(a * 2520) / 2520 for a in angles))
    zf = 1.0 if scalar is None else R.kc(scalar)
    for _ in range(tries):
        word = [rng.randrange(len(G.refl)) for _ in range(rng.randrange(length // 2, length))]
        Mf = np.eye(G.n, dtype=complex)
        for i in word:
            Mf = Mf @ G.refl[i]['Mf']
        if eig_signature(zf * Mf) == target:
            Me = mat_id(G.n)
            for i in word:
                Me = mat_mul(Me, G.refl[i]['M'])
            if scalar is not None:
                Me = tuple(tuple(scalar * x for x in row) for row in Me)
            return Me, zf * Mf
    return None
