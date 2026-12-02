"""Check of the local formula for the discriminant (Lemma lem:sev-local of the paper):
for p inert in K, F a G-stable O_K-lattice unimodular at p with (F/pF)^G = 0,
    v_p(det h)  =  sum_j length_p( (F/(1 - g_j)F)_tors )   (mod 2),
so the class of A_sigma(C) depends only on the conjugacy classes of the branch points.
Compares both sides on random Hurwitz data.  Usage: python3 local_parity.py <seed> <count>"""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from qfield import K, mat_id, mat_sub
import rgroups as R, hurwitz as Hz, localdisc as L

def lengths(G, el, p):
    I = mat_id(G.n)
    return [L.tors_length(mat_sub(I, e), p) for e, _ in el]

def run(G, types, extras_angles, primes, rng, count, label):
    K.D = G.D; done = 0
    while done < count:
        extras = [Hz.random_element(G, a, rng) for a in extras_angles]
        el = Hz.sample(G, types, rng, extras=extras)
        if el is None: continue
        res = Hz.disc_data(G, el)
        out = []
        for p in primes:
            lhs = L.vpr(res['det'], p) % 2
            rhs = sum(lengths(G, el, p)) % 2
            out.append((p, lhs, rhs, 'ok' if lhs == rhs else 'MISMATCH'))
        print(label, 'class', res['class'], out, flush=True)
        done += 1

if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    rng = random.Random(seed)
    w = complex(np.exp(2j * np.pi / 3)); wb = w.conjugate()
    G = R.G32()
    run(G, [w] * 5 + [wb] * 6, [[0, 1/3, 1/2, 1/2]], [2, 5], rng, count, 'G32 non-split datum')
    run(G, [w] * 6 + [wb] * 6, [[0, 0, 1/4, 3/4]], [2, 5], rng, count, 'G32 order-4 datum  ')
    run(G, [w] * 7 + [wb] * 7, [], [2, 5], rng, count, 'G32 reflections    ')
    G = R.G26()
    run(G, [-1] * 8 + [w] * 2 + [wb] * 2, [], [2, 5], rng, count, 'G26 reflections    ')
