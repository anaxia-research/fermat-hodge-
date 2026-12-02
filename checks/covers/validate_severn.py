"""Validation on Severn's datum (App. app:severn): G = W(E8).mu4 over Q(i), ten reflections and
i*x1, i*x2 with charpoly(x1) = Phi4^4, charpoly(x2) = Phi2^2 Phi6 Phi12.  Expected: Weil type
(3,3), discriminant class [-3]; the conjugate datum (-i*x2) also [-3].  (Run as: python3 validate_severn.py <seed> <count> [severn] [conj].)
Usage: python3 validate_severn.py <seed> <count>"""
import sys, os, random, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from qfield import K, mat_mul, mat_id
import rgroups as R, hurwitz as Hz

def charpoly_int(Mf):
    """characteristic polynomial of an integer matrix (Faddeev-LeVerrier, exact)"""
    from fractions import Fraction
    n = Mf.shape[0]
    A = [[int(round(Mf[i, j].real)) for j in range(n)] for i in range(n)]
    M = [[0] * n for _ in range(n)]; c = [Fraction(1)]
    I = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    for k in range(1, n + 1):
        M = [[sum(A[i][l] * M[l][j] for l in range(n)) + (c[-1] if i == j else 0) for j in range(n)] for i in range(n)]
        AM = [[sum(A[i][l] * M[l][j] for l in range(n)) for j in range(n)] for i in range(n)]
        c.append(Fraction(-sum(AM[i][i] for i in range(n)), k))
    return tuple(int(x) for x in c)

def polymul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i + j] += x * y
    return tuple(out)
Phi2 = (1, 1); Phi4 = (1, 0, 1); Phi6 = (1, -1, 1); Phi12 = (1, 0, -1, 0, 1)
CP_X1 = polymul(polymul(Phi4, Phi4), polymul(Phi4, Phi4))
CP_X2 = polymul(polymul(Phi2, Phi2), polymul(Phi6, Phi12))
CP_CTRL = polymul(polymul(Phi2, Phi2), polymul(Phi4, polymul(Phi6, Phi6)))

def random_element(G, cp, rng, length=60):
    while True:
        word = [rng.randrange(len(G.refl)) for _ in range(length)]
        Mf = np.eye(G.n)
        for i in word: Mf = Mf @ G.refl[i]['Mf']
        if charpoly_int(Mf) == cp:
            Me = mat_id(G.n)
            for i in word: Me = mat_mul(Me, G.refl[i]['M'])
            return Me, Mf

def scal(z, Me, Mf):
    return tuple(tuple(z * x for x in row) for row in Me), complex(R.kc(z)) * Mf

def run(seed, count, which):
    rng = random.Random(seed)
    G = R.weyl_twisted('E', 8, 4); K.D = 1
    i_ = K(0, 1)
    done = 0
    while done < count:
        x1 = random_element(G, CP_X1, rng)
        x2 = random_element(G, CP_X2 if which != 'ctrl' else CP_CTRL, rng)
        z2 = i_ if which != 'conj' else -i_
        extras = [scal(i_, *x1), scal(z2, *x2)]
        el = Hz.sample(G, [-1] * 10, rng, extras=extras, k_tail=10)
        if el is None: continue
        Tf = [f for _, f in el]
        gen = len(G.reflection_closure(Tf)) == len(G.lines)
        p = Hz.hodge_p(Tf)
        res = Hz.disc_data(G, el)
        print(which, done, 'gen' if gen else 'proper', 'p=%.2f' % p, 'dim', res['dim'], 'sig', res['sig'],
              'det', res['det'], 'class', res['class'], 'split' if res['split'] else 'NONSPLIT', flush=True)
        done += 1

if __name__ == '__main__':
    seed = int(sys.argv[1]); count = int(sys.argv[2])
    for which in (sys.argv[3:] or ['severn', 'conj']):
        run(seed, count, which)


def local_check(seed):
    """the local formula at the inert prime 3 on Severn's datum: sum of 3-torsion lengths is odd"""
    import localdisc as L
    from qfield import mat_sub
    rng = random.Random(seed)
    G = R.weyl_twisted('E', 8, 4); K.D = 1
    i_ = K(0, 1)
    x1 = random_element(G, CP_X1, rng); x2 = random_element(G, CP_X2, rng)
    el = None
    while el is None:
        el = Hz.sample(G, [-1] * 10, rng, extras=[scal(i_, *x1), scal(i_, *x2)], k_tail=10)
    res = Hz.disc_data(G, el)
    I = mat_id(8)
    ls = [L.tors_length(mat_sub(I, e), 3) for e, _ in el]
    print('Severn datum: class', res['class'], 'v_3(det h) =', L.vpr(res['det'], 3), ' 3-torsion lengths', ls)
