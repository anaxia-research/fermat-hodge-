# Which signed pieces carry the transcendental part of the lamp at the Kummer point.
# Factors: 0 = E1 (z1), 1 = E2 (z2), 2 = E_a (w), 3 = E_b (w'); real 1-forms dx_j, dy_j (dz = dx + i dy).
# X_u = sum over zeta in mu_4^2 with zeta1 zeta2 = +-u of (-1)^c [Gamma1(zeta1)][Gamma2(zeta2)], mixed part,
# Gamma1(zeta) = {z1 + zeta w = 0} in E1 x E_a, Gamma2(zeta) = {z2 + zeta w' = 0} in E2 x E_b.
# Witt index one: kappa_k = Re(sigma_A) (x) [KS_e1]_k + Im(sigma_A) (x) [KS_e2]_k, KS_e1 = conjugation,
#   KS_e2 = KS_e1 J on the k-th Q(i)-line (lamp_symmetry.py), E_b = E_a^vee identified with E_0.
# Split: kappa = sigma_A (x) conj(sigma_W) + conj on one pair of coordinates of B.
# Result: in every convention in which kappa_k has the Hodge type of the paper (the span of X_1, X_i),
# kappa_k is a rational multiple of X_1 or of X_i, i.e. of the signed pieces of ONE unit selection.
import sympy as sp, itertools, json
I = sp.I
def wedge(a,b):
    out={}
    for ma,ca in a.items():
        for mb,cb in b.items():
            if set(ma)&set(mb): continue
            seq=list(ma)+list(mb); s=1
            # sign of sorting permutation
            arr=seq[:]
            for i in range(len(arr)):
                for j in range(len(arr)-1-i):
                    if arr[j]>arr[j+1]: arr[j],arr[j+1]=arr[j+1],arr[j]; s=-s
            k=tuple(arr); out[k]=sp.expand(out.get(k,0)+s*ca*cb)
    return {k:v for k,v in out.items() if v!=0}
def add(a,b,c=1):
    out=dict(a)
    for k,v in b.items(): out[k]=sp.expand(out.get(k,0)+c*v)
    return {k:v for k,v in out.items() if v!=0}
def one(i): return {(i,):1}
dx=lambda j: one(2*j); dy=lambda j: one(2*j+1)
def dz(j): return add(dx(j),dy(j),I)
def dzb(j): return add(dx(j),dy(j),-I)
def sc(a,c): return {k:sp.expand(c*v) for k,v in a.items()}
def graph(j,l,zeta):   # class of {z_j + zeta z_l = 0}: (i/2)(dz_j+zeta dz_l)(dzb_j+conj(zeta) dzb_l)
    u=add(dz(j),sc(dz(l),zeta)); v=add(dzb(j),sc(dzb(l),sp.conjugate(zeta)))
    return sc(wedge(u,v),I/2)
def mixed4(a):  # keep terms with one form from each factor
    return {k:v for k,v in a.items() if sorted(x//2 for x in k)==[0,1,2,3]}

def X(u):
    tot={}
    for z1,z2 in itertools.product(MU4,repeat=2):
        p=sp.nsimplify(sp.expand(z1*z2/u))
        if p not in (1,-1): continue
        c=0 if p==1 else 1
        tot=add(tot, mixed4(wedge(graph(0,2,z1),graph(1,3,z2))), (-1)**c)
    return tot
MU4 = [sp.Integer(1), I, sp.Integer(-1), -I]
X1 = X(sp.Integer(1)); Xi = X(I)
ReS = add(wedge(dx(0), dx(1)), wedge(dy(0), dy(1)), -1); ImS = add(wedge(dx(0), dy(1)), wedge(dy(0), dx(1)))
out = {}
ids = {'dx*,dy*': (dx(3), dy(3)), 'dy,-dx': (dy(3), sc(dx(3), -1)), '-dy,dx': (sc(dy(3), -1), dx(3)), 'dx*,-dy*': (dx(3), sc(dy(3), -1))}
for nm, (a, b) in ids.items():
    p1 = add(wedge(dx(2), a), wedge(dy(2), b), -1); p2 = add(wedge(dy(2), a), wedge(dx(2), b))
    for s in (1, -1):
        K = add(wedge(ReS, p1), wedge(ImS, p2), s)
        keys = sorted(set(K) | set(X1) | set(Xi)); v = lambda q: sp.Matrix([q.get(k, 0) for k in keys])
        inspan = sp.Matrix.hstack(v(K), v(X1), v(Xi)).rank() == 2
        r1 = sp.Matrix.hstack(v(K), v(X1)).rank() == 1; ri = sp.Matrix.hstack(v(K), v(Xi)).rank() == 1
        out['witt_one %s sign %+d' % (nm, s)] = dict(right_type=inspan, prop_X1=r1, prop_Xi=ri)
        if inspan:
            assert r1 or ri
sA = wedge(dz(0), dz(1)); sW = wedge(dz(2), dz(3)); sAb = wedge(dzb(0), dzb(1)); sWb = wedge(dzb(2), dzb(3))
K = add(wedge(sA, sWb), wedge(sAb, sW))
keys = sorted(set(K) | set(X1) | set(Xi)); v = lambda q: sp.Matrix([q.get(k, 0) for k in keys])
out['split'] = dict(prop_X1=sp.Matrix.hstack(v(K), v(X1)).rank() == 1, prop_Xi=sp.Matrix.hstack(v(K), v(Xi)).rank() == 1)
assert out['split']['prop_X1']
print(json.dumps(out, indent=1))
json.dump(out, open('lamp_ray.json', 'w'), indent=1)
