"""Discriminant classes of the Weil factor for Hurwitz data with prescribed branch types.

  python3 search.py <group> <seed> <count> <spec>

<group>: G24 G25 G26 G32 G33 G34, or W:<type><rank>:<m> (twisted Weyl group W . mu_m, m = 4, 6).
<spec>: semicolon-separated items
    refl:<angle>:<k>         k reflections with eigenvalue exp(2 pi i angle)
    elt:<a1,...,an>          one element with eigenvalue angles a1..an (multiples of 1/2520)
    selt:<s>:<a1,...,an>     one element s*w, w in W, s = exp(2 pi i s) (twisted Weyl groups)
Every tuple is rebuilt exactly; the program prints the Hodge number p (the (1,0)-part has
dimension p over one embedding), dim, signature, det h and its class in Q^x/N(K^x)."""
import sys, os, random, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from fractions import Fraction as Fr
from qfield import K
import rgroups as R, hurwitz as Hz


def parse_angle(s):
    if '/' in s:
        a, b = s.split('/'); return float(Fr(int(a), int(b)))
    return float(s)


def get_group(name):
    if name.startswith('W:'):
        _, tn, m = name.split(':')
        return R.weyl_twisted(tn[0], int(tn[1:]), int(m))
    return Hz.GROUPS[name]()


def exact_root_of_unity(angle, D):
    """exp(2 pi i angle) as an element of K, for angle a multiple of 1/4 (D = 1) or 1/6 (D = 3)"""
    K.D = D
    z = complex(np.exp(2j * np.pi * angle))
    cands = []
    if D == 1:
        cands = [K(1), K(0, 1), K(-1), K(0, -1)]
    if D == 3:
        w = K(Fr(-1, 2), Fr(1, 2)); cands = [K(1), w, w * w, K(-1), -w, -(w * w)]
    for c in cands:
        if abs(R.kc(c) - z) < 1e-9:
            return c
    raise ValueError(angle)


def main():
    name, seed, count, spec = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
    rng = random.Random(seed)
    G = get_group(name); K.D = G.D
    types = []; extras_spec = []
    for item in spec.split(';'):
        f = item.split(':')
        if f[0] == 'refl':
            types += [complex(np.exp(2j * np.pi * parse_angle(f[1])))] * int(f[2])
        elif f[0] == 'elt':
            extras_spec.append((None, [parse_angle(x) for x in f[1].split(',')]))
        elif f[0] == 'selt':
            extras_spec.append((exact_root_of_unity(parse_angle(f[1]), G.D), [parse_angle(x) for x in f[2].split(',')]))
    print('#', G.name, 'spec', spec, 'seed', seed, flush=True)
    done = 0; t0 = time.time(); fails = 0
    while done < count:
        extras = []
        for sc, ang in extras_spec:
            e = Hz.random_element(G, ang, rng, scalar=sc)
            if e is None:
                print('# element not found', ang); return
            extras.append(e)
        el = Hz.sample(G, types, rng, extras=extras)
        if el is None:
            fails += 1
            if fails > 50 and done == 0:
                print('# no tuple found'); return
            continue
        Tf = [f for _, f in el]
        gen = len(G.reflection_closure(Tf)) == len(G.lines)
        irr = Hz.irreducible(Tf)
        p = Hz.hodge_p(Tf)
        res = Hz.disc_data(G, el)
        print(done, 'gen' if gen else 'proper', 'irr' if irr else 'red', 'p=%.2f' % p, 'dim', res['dim'],
              'sig', res['sig'], 'det', res['det'], 'class', res['class'],
              'split' if res['split'] else 'NONSPLIT', '%.0fs' % (time.time() - t0), flush=True)
        done += 1


if __name__ == '__main__':
    main()
