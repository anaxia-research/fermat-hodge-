"""Write a G32 Hurwitz datum (generators, and representatives of the branch classes) in GAP syntax."""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from fractions import Fraction as Fr
from qfield import K
import rgroups as R, hurwitz as Hz

def kgap(x):
    # x = a + b sqrt(-3), sqrt(-3) = E(3) - E(3)^2
    a, b = x.a, x.b
    return "(%s)+(%s)*(E(3)-E(3)^2)" % (a, b)

def mgap(M):
    return "[" + ",".join("[" + ",".join(kgap(x) for x in row) + "]" for row in M) + "]"

def main(seed, out):
    G = R.G32(); K.D = 3
    rng = random.Random(seed)
    w = complex(np.exp(2j * np.pi / 3))
    e = Hz.random_element(G, [0, 1/3, 1/2, 1/2], rng)
    el = Hz.sample(G, [w] * 5 + [w.conjugate()] * 6, rng, extras=[e])
    assert el is not None
    gens = [s['M'] for s in G.refl if abs(s['z'] - w) < 1e-9][:4]
    with open(out, 'w') as f:
        f.write("gens := [%s];\n" % ",".join(mgap(M) for M in [G.refl[2*i]['M'] for i in range(4)]))
        f.write("tuple := [%s];\n" % ",".join(mgap(M) for M, _ in el))
    print("wrote", out, "tuple length", len(el))

if __name__ == '__main__':
    main(int(sys.argv[1]), sys.argv[2])
