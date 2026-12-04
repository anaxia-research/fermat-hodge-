# Exact checks for the Bhattacharjee mirror stamps (Appendix H of the paper). Pure integer arithmetic, no dependencies.
# Usage: python3 python/mirror.py   (a few seconds; writes mirror_matrix.json next to the working directory)
import itertools, json
from math import comb
# mu_4 indexed 0..3 as 1, i, -1, -i ; ratio index (b-a) mod 4
def block(a,b):            # Poincare polynomial of Ext_{E0^2}(O_{C_a},O_{C_b}) as coeff list
    r=(b-a)%4
    if r==0: return [1,2,1]
    if r==2: return [0,4]
    return [0,2]
def pmul(p,q):
    out=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): out[i+j]+=x*y
    return out
def ext(z,w):
    p=[1]
    for a,b in zip(z,w): p=pmul(p,block(a,b))
    return p
def coeff(p,k): return p[k] if 0<=k<len(p) else 0
sgn=lambda z: sum(z)%4          # product of zeta = i^(sum)
idx=[z for z in itertools.product(range(4),repeat=3) if sgn(z) in (0,2)]
c={z:(0 if sgn(z)==0 else 1) for z in idx}
idx.sort(key=lambda z:(c[z],z))
assert len(idx)==32
# Ext^k of the signed sum E_Z = sum O_Z[c]
dims={k:sum(coeff(ext(z,w),k+c[w]-c[z]) for z in idx for w in idx) for k in range(-1,8)}
plus2=sum(coeff(ext(z,w),2+c[w]-c[z]) for z in idx for w in idx if (2+c[w]-c[z])%2==0)
minus2=dims[2]-plus2
chi=sum((-1)**k*dims[k] for k in range(7))
chi_iota=sum((-1)**(c[z]+c[w])*sum(ext(z,w)) for z in idx for w in idx)
print("Ext^k dims k=0..6:",[dims[k] for k in range(7)]," Ext2+ =",plus2," Ext2- =",minus2," chi =",chi," chi_iota =",chi_iota)
# per-k symmetric parts
for k in range(7):
    pk=sum(coeff(ext(z,w),k+c[w]-c[z]) for z in idx for w in idx if (k+c[w]-c[z])%2==0)
    print(" k",k,"plus",pk,"minus",dims[k]-pk)
# fixed point check: enumerate A[2] = (E0[2])^6, E0[2] = F2^2 with i acting by swap of coords (1/2 <-> i/2)
E2=[(0,0),(1,0),(0,1),(1,1)]
def mul(a,q):   # a in 0..3 (i^a), q in F2^2 ; i swaps coordinates; -1 trivial
    return (q[1],q[0]) if a%2==1 else q
def add(q,r): return ((q[0]+r[0])%2,(q[1]+r[1])%2)
def inZ(z,p):   # p = (p1..p6); Z_zeta = ker of f_j = z_j + zeta_j z_{3+j}
    return all(add(p[j],mul(z[j],p[3+j]))==(0,0) for j in range(3))
pts=list(itertools.product(E2,repeat=6))
assert len(pts)==4096
tauZ=[8*sum((-1)**c[z] for z in idx if inZ(z,p)) for p in pts]
chi_iota_fp=sum(t*t for t in tauZ)//64
assert sum(t*t for t in tauZ)%64==0
print("fixed-point chi_iota(E_Z,E_Z) =",chi_iota_fp)
# 260-piece configuration with canonical linearisations
zcount=lambda p: sum(1 for q in p if q==(0,0))
tau260=[tauZ[i]+(2*(-1)**zcount(p)-2) for i,p in enumerate(pts)]
S=sum(t*t for t in tau260); assert S%64==0
print("chi_iota(260 pieces, canonical) =",S//64)
# even/odd theta counts on E0 and products
he=lambda d: d//2+1; ho=lambda d: (d+1)//2-1
def split(ds):
    e,o=1,0
    for d in ds: e,o=e*he(d)+o*ho(d), e*ho(d)+o*he(d)
    return e,o
for s in range(1,5):
    print("L_h^%d"%s, split([3*s]+[s]*5), "principal L^%d"%s, split([s]*6))
# big matrix entries
M=[[ (coeff(ext(z,w),2+c[w]-c[z]), (2+c[w]-c[z])%2) for w in idx] for z in idx]
json.dump({"idx":idx,"c":[c[z] for z in idx],"M":M},open("mirror_matrix.json","w"))
