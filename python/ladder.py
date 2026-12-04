# The Bhattacharjee ladder: ranks r_k(gamma) of  wedge^k V -> H^*(A), w -> w _| gamma,  on A = E_0^6,
# V = H^1(O) + H^0(T) (dz-bar_k by wedge, d/dz_l by contraction), over GF(p), p = 998244353, i = sqrt(-1).
import itertools, random, sys
P=998244353
I=pow(3,(P-1)//4,P)
assert I*I%P==P-1
def wedge_bit(form,b):
    out={}
    for m,c in form.items():
        if m>>b&1: continue
        sgn=-1 if bin(m&((1<<b)-1)).count('1')%2 else 1
        k=m|1<<b; out[k]=(out.get(k,0)+sgn*c)%P
    return out
def contract_bit(form,b):
    out={}
    for m,c in form.items():
        if not m>>b&1: continue
        sgn=-1 if bin(m&((1<<b)-1)).count('1')%2 else 1
        k=m&~(1<<b); out[k]=(out.get(k,0)+sgn*c)%P
    return out
def mul(x,y):
    out={}
    for a,ca in x.items():
        for b,cb in y.items():
            if a&b: continue
            # sign of a then b: count pairs (i in a, j in b, i>j)
            s=0; bb=b
            while bb:
                j=(bb&-bb).bit_length()-1; bb&=bb-1
                s+=bin(a>>(j+1)).count('1')
            k=a|b; out[k]=(out.get(k,0)+(-1)**s*ca*cb)%P
    return {k:v for k,v in out.items() if v}
def add(*fs):
    out={}
    for f in fs:
        for k,v in f.items(): out[k]=(out.get(k,0)+v)%P
    return {k:v for k,v in out.items() if v}
def scal(c,f): return {k:v*c%P for k,v in f.items()}
half_i=I*pow(2,P-2,P)%P
def two(i,j,c): # c * dz_i ^ dzbar_j  (bit i, bit 6+j)
    return mul({1<<i:1},{1<<(6+j):c})
def theta(h): return add(*[two(x,x,half_i*h[x]%P) for x in range(6)])
def power(f,k):
    r={0:1}
    for _ in range(k): r=mul(r,f)
    return r
alpha={0:1}; alphab={0:1}
for j in range(3):
    alpha=mul(alpha,two(j,3+j,half_i))      # c_j = (i/2) dz_j dzbar_{3+j}
    alphab=mul(alphab,two(3+j,j,half_i))    # cbar_j = (i/2) dz_{3+j} dzbar_j
omega=add(alpha,alphab)
def gamma_shape(N,cs,h):
    th=theta(h); g=scal(N%P,omega)
    for k,c in enumerate(cs): g=add(g,scal(c%P,power(th,k)))
    return g
def gamma_exp(N,mus,lams,h):
    # N omega + sum mu e^{lambda theta}
    th=theta(h); g=scal(N%P,omega); fact=[1,1,2,6,24,120,720]
    for mu,la in zip(mus,lams):
        for k in range(7):
            g=add(g,scal(mu*pow(la,k,P)*pow(fact[k],P-2,P)%P,power(th,k)))
    return g
def act(gens,form):
    # apply the generators (0..5: dzbar_k wedge; 6..11: d/dz_l contraction) right to left
    f=form
    for g in reversed(gens):
        f=wedge_bit(f,6+g) if g<6 else contract_bit(f,g-6)
        if not f: break
    return f
def rank(rows):
    piv={}; r=0
    for row in rows:
        row=dict(row)
        while row:
            k=max(row); c=row[k]
            if k in piv:
                prow=piv[k]; f=c*pow(prow[k],P-2,P)%P
                for kk,vv in prow.items():
                    row[kk]=(row.get(kk,0)-f*vv)%P
                    if row[kk]==0: del row[kk]
            else:
                piv[k]=row; r+=1; break
    return r
def ranks(g):
    out=[]
    for k in range(7):
        rows=[act(list(w),g) for w in itertools.combinations(range(12),k)]
        out.append(rank([x for x in rows if x]))
    return out
def serre_rank(g):
    top=sum(1<<b for b in range(6,12))
    W2=list(itertools.combinations(range(12),2)); W4=list(itertools.combinations(range(12),4))
    rows=[]
    for w2 in W2:
        row={}
        for j,w4 in enumerate(W4):
            if set(w2)&set(w4): continue
            v=act(list(w2)+list(w4),g).get(top,0)
            if v: row[j]=v
        rows.append(row)
    return rank(rows)
if __name__=='__main__':
    random.seed(1)
    for h in ([1]*6,[2,1,1,1,1,1],[3,1,1,1,1,1],[5,1,1,1,1,1]):
        cs=[random.randrange(1,10**6) for _ in range(7)]
        g=gamma_shape(random.randrange(1,10**6),cs,h)
        print('generic polarised shape h=',h, ranks(g))
    g260=gamma_exp(-32,[-1,1,1,-1],[-2,-1,3,4],[1]*6)
    print('260 pieces', ranks(g260), 'Serre rank', serre_rank(g260))
    print('c1..c5=0', ranks(gamma_shape(7,[5,0,0,0,0,0,3],[1]*6)), 'gamma = N omega', ranks(gamma_shape(7,[0]*7,[1]*6)))
