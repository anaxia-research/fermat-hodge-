# C^+(T) for a rank-6 rational quadratic space T is central simple of degree 4 over K = Q(sqrt(delta)), delta = -det T,
# with Brauer class c(T) (x) K, c(T) = s(T) (-1, det T) the Clifford invariant (Lam, Prop. V.3.20, dim = 6 mod 8),
# s(T) = prod_{i<j} (a_i, a_j). Over a local field a quaternion class is killed by any quadratic extension, so
# C^+(T) splits over K iff c(T) is unramified at every prime that splits in K (K is imaginary: no real places).
from sympy import factorint, legendre_symbol
def hilbert(a,b,p):
    # Hilbert symbol (a,b)_p for nonzero integers, p prime or 0 for infinity
    if p==0: return -1 if (a<0 and b<0) else 1
    def split(x):
        v=0
        while x%p==0: x//=p; v+=1
        return v,x
    va,ua=split(a); vb,ub=split(b)
    if p!=2:
        s=(-1)**(va*vb*((p-1)//2)) * legendre_symbol(ua%p,p)**vb * legendre_symbol(ub%p,p)**va
        return s
    eps=lambda u: ((u-1)//2)%2
    om=lambda u: ((u*u-1)//8)%2
    e=eps(ua)*eps(ub)+va*om(ub)+vb*om(ua)
    return (-1)**(e%2)
def cinv(a):
    det=1
    for x in a: det*=x
    primes=set([2])
    for x in a: primes|=set(factorint(abs(x)).keys())
    out={}
    for p in sorted(primes)+[0]:
        s=1
        for i in range(6):
            for j in range(i+1,6): s*=hilbert(a[i],a[j],p)
        s*=hilbert(-1,det,p)
        out[p]=s
    return det,out
def splits_in(p,D):   # does p split in Q(sqrt(D)), D squarefree negative
    if p==2: return D%8==1
    if D%p==0: return False
    return legendre_symbol(D%p,p)==1
def sqfree(n):
    s=1 if n>0 else -1; n=abs(n)
    for p,e in factorint(n).items():
        if e%2: s*=p
    return s
for a,witt in [((1,1,-1,-2,-3,-3),1),((1,1,-1,-2,-5,-10),1),((1,1,-1,-1,-7,-7),2),((1,1,-1,-1,-5,-23),2),((1,1,-1,-1,-7,-23),2)]:
    det,inv=cinv(a); D=sqfree(-det)
    ram=[p for p,v in inv.items() if v==-1]
    bad=[p for p in ram if p and splits_in(p,D)]
    print(a,'Witt',witt,'det',det,'K=Q(sqrt(%d))'%D,'c(T) ramified at',ram,'-> split in K:',bad,'=> C+ split over K:',not bad)
