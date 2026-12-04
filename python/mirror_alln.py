# Mirror matrix M_n(t)=P(t)^{(x)n} for the 2^{2n-1} signed n-folds Z_zeta in E_0^{2n}, zeta in mu_4^n with prod zeta = +-1.
import itertools, sympy as sp
t=sp.symbols('t')
def bp(a,b):
    if a==b: return [1,2,1]
    return [0,4] if (b-a)%4==2 else [0,2]
def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): r[i+j]+=x*y
    return r
def run(n):
    idx=[z for z in itertools.product(range(4),repeat=n) if sum(z)%2==0]
    c={z:(sum(z)//2)%2 for z in idx}
    # Ext^k(E,E) for E = sum O_{Z_zeta}[c(zeta)]: block (z,w) contributes Ext^{k+c(w)-c(z)}(Z_z,Z_w)
    dims={}; trace={}
    for z in idx:
        for w in idx:
            p=[1]
            for a,b in zip(z,w): p=mul(p,bp(a,b))
            s=c[w]-c[z]
            for j,x in enumerate(p):
                k=j-s
                dims[k]=dims.get(k,0)+x
                trace[k]=trace.get(k,0)+x*(-1)**j      # iota acts by (-1)^j on Ext^j(Z,Z')
    ks=sorted(dims)
    D=[dims[k] for k in ks]; T=[trace[k] for k in ks]
    plus=[(d+tr)//2 for d,tr in zip(D,T)]; minus=[(d-tr)//2 for d,tr in zip(D,T)]
    chi=sum(d*(-1)**k for k,d in zip(ks,D))
    return len(idx), ks, D, plus, minus, chi
for n in (2,3,4,5):
    N,ks,D,pl,mi,chi=run(n)
    i2=ks.index(2)
    print(n,N,'k range',ks[0],ks[-1],'Ext2',D[i2],'+',pl[i2],'-',mi[i2],'chi',chi, '2^(4n-1)=',2**(4*n-1))
    print('   dims',D); print('   plus',pl)

def closed(n):
    l0=1+10*t+t**2; l2=(1+t)**2; l1=(1-t)**2
    G=sp.Rational(4**n,16)*((1+t)*(1+1/t)*(l0**n+l2**n)+(1-t)*(1-1/t)*2*l1**n)
    l0m=l0.subs(t,-t); l2m=l2.subs(t,-t); l1m=l1.subs(t,-t)
    H=sp.Rational(4**n,16)*((1+t)*(1+1/t)*(l0m**n+l2m**n)+(1-t)*(1-1/t)*2*l1m**n)
    return sp.expand(G), sp.expand(H)
for n in (2,3,4,5):
    N,ks,D,pl,mi,chi=run(n)
    G,H=closed(n)
    g=[G.coeff(t,k) for k in ks]; h=[H.coeff(t,k) for k in ks]
    tr=[p-m for p,m in zip(pl,mi)]
    print(n, g==D, h==tr)
