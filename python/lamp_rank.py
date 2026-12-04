# Target rank r(gamma) = rank of HT^2(S x B) -> H^*(S x B), xi -> xi _| gamma, for the Kuga-Satake class
# gamma = kappa in T(S) (x) W, W the K3-type subspace of H^2(B), B = E0^4 of Weil type for Q(i),
# K acting by (i,i,-i,-i), hermitian form H = diag(h1,h2,-h3,-h4). HT^2 = HT^2(S) + HT^2(B) (HT^1(S)=0), dim 22+28.
import numpy as np, itertools, sys, random
h=[int(x) for x in (sys.argv[1] if len(sys.argv)>1 else '3,1,1,1').split(',')]
lam=1/np.sqrt(h[0]*h[1]*h[2]*h[3])
# ---- exterior algebra on dz1..dz4 (bits 0-3), dzb1..dzb4 (bits 4-7)
def sgn(a,b):
    s=0
    for i in range(8):
        if a>>i&1:
            for j in range(i):
                if b>>j&1: s+=1
    return -1 if s%2 else 1
def wedge(x,y):
    out={}
    for a,ca in x.items():
        for b,cb in y.items():
            if a&b: continue
            out[a|b]=out.get(a|b,0)+ca*cb*sgn(a,b)
    return {k:v for k,v in out.items() if abs(v)>1e-14}
def g(i): return {1<<i:1.0}
dz=[g(i) for i in range(4)]; dzb=[g(4+i) for i in range(4)]
def add(*xs):
    out={}
    for c,x in xs:
        for k,v in x.items(): out[k]=out.get(k,0)+c*v
    return {k:v for k,v in out.items() if abs(v)>1e-14}
# operators on B-forms: wedge with dzb_k (twist) and contraction with d/dz_k (translation)
def op_wedge(i):
    return lambda x: wedge(g(i),x)
def op_contr(i):
    def f(x):
        out={}
        for a,c in x.items():
            if a>>i&1:
                s=sum(1 for j in range(i) if a>>j&1)
                out[a&~(1<<i)]=out.get(a&~(1<<i),0)+c*(-1)**s
        return out
    return f
gens=[op_wedge(4+k) for k in range(4)]+[op_contr(k) for k in range(4)]
HT2B=[(lambda p,q: (lambda x: gens[p](gens[q](x))))(p,q) for p,q in itertools.combinations(range(8),2)]
# ---- W: u = (dz1,dz2,dzb3,dzb4) spans V_i; psi(u_a u_b) = eps_{abcd}/(H_c H_d) conj(u_c) conj(u_d)
u=[dz[0],dz[1],dzb[2],dzb[3]]; ub=[dzb[0],dzb[1],dz[2],dz[3]]
Hd=[h[0],h[1],-h[2],-h[3]]
pairs=list(itertools.combinations(range(4),2))
def perm_sign(p):
    s=1; p=list(p)
    for i in range(4):
        for j in range(i+1,4):
            if p[i]>p[j]: s=-s
    return s
def psi(a,b):
    c,d=[x for x in range(4) if x not in (a,b)]
    return add((perm_sign((a,b,c,d))*(Hd[c]*Hd[d]), wedge(ub[c],ub[d])))
W=[add((1,wedge(u[a],u[b])),(lam,psi(a,b))) for a,b in pairs]
theta=add(*[(h[j]*0.5j, wedge(dz[j],dzb[j])) for j in range(4)])
th2=wedge(theta,theta)
def integ(x): return x.get(255,0)
qW=np.array([[integ(wedge(wedge(W[i],W[j]),th2)) for j in range(6)] for i in range(6)])
assert np.linalg.matrix_rank(qW)==6
# ---- S: basis 0=1, 1=pt, 2..7 = t (T ~ W), 8..23 = n (NS, form diag(2,-2,...))
nS=24
qH2=np.zeros((22,22),complex); qH2[:6,:6]=qW; qH2[6:,6:]=np.diag([2]+[-2]*15)
sig=np.zeros(22,complex); sig[0]=1.0                 # t_{12} <-> W[0] is of type (2,0)
sigb=np.zeros(22,complex); sigb[5]=lam*h[2]*h[3]   # conj(W[0]) = lam h3 h4 * W[5]
qss=sig@qH2@sigb; sigbp=sigb/qss
def H2vec(v): x=np.zeros(nS,complex); x[2:]=v; return x
E=np.zeros((nS,nS),complex); P=np.zeros((nS,nS),complex)
E[2:,0]=sigb; E[1,2:]=sigb@qH2            # 1 -> sigb, x -> q(sigb,x) pt
P[0,2:]=sigbp@qH2; P[2:,1]=sigbp          # x -> q(x,sigb') 1, pt -> sigb'
# H^{1,1}: t_{13},t_{14},t_{23},t_{24} (indices 1..4 of pairs) and NS
h11=[]
for idx in (1,2,3,4):
    v=np.zeros(22,complex); v[idx]=1; h11.append(v)
for k in range(16):
    v=np.zeros(22,complex); v[6+k]=1; h11.append(v)
def Rop(kap):
    R=np.zeros((nS,nS),complex)
    # sigma -> kap ; alpha in H^{1,1} -> -q(kap,alpha) sigb' ; sigb -> 0. Write on the basis of H^2 via projections.
    # H^2 = C sig + H^{1,1} + C sigb (basis change)
    B=np.column_stack([sig]+h11+[sigb]); Binv=np.linalg.inv(B)
    img=np.zeros((22,22),complex)
    img[:,0]=kap
    for m,a in enumerate(h11): img[:,1+m]=-(kap@qH2@a)*sigbp
    M=img@Binv
    R[2:,2:]=M
    return R
HT2S=[E,P]+[Rop(k) for k in h11]
# ---- kappa = sum t_i^vee (x) w_i
qinv=np.linalg.inv(qW)
def kappa():
    out={}
    for i in range(6):
        for j in range(6):
            c=qinv[i,j]
            for a,v in W[j].items():
                out[(2+i,a)]=out.get((2+i,a),0)+c*v
    return out
def addg(*xs):
    out={}
    for c,x in xs:
        for k,v in x.items(): out[k]=out.get(k,0)+c*v
    return out
def tensor(svec,bform):
    out={}
    for s in range(nS):
        if abs(svec[s])>1e-14:
            for a,v in bform.items(): out[(s,a)]=out.get((s,a),0)+svec[s]*v
    return out
def e_s(i): v=np.zeros(nS,complex); v[i]=1; return v
def actS(M,gam):
    out={}
    for (s,a),v in gam.items():
        col=M[:,s]
        for s2 in np.nonzero(np.abs(col)>1e-14)[0]:
            out[(s2,a)]=out.get((s2,a),0)+col[s2]*v
    return out
def actB(f,gam):
    out={}
    by={}
    for (s,a),v in gam.items(): by.setdefault(s,{})[a]=v
    for s,form in by.items():
        for a,v in f(form).items(): out[(s,a)]=out.get((s,a),0)+v
    return out
def rank_of(gam):
    imgs=[actS(M,gam) for M in HT2S]+[actB(f,gam) for f in HT2B]
    keys=sorted(set(k for im in imgs for k in im))
    A=np.array([[im.get(k,0) for k in keys] for im in imgs])
    return np.linalg.matrix_rank(A,tol=1e-8), A.shape[0]
rng=np.random.default_rng(1)
K=kappa()
th=[{0:1.0},theta,th2,wedge(th2,theta),wedge(th2,th2)]
weil=[add((1,wedge(wedge(dz[0],dz[1]),wedge(dzb[2],dzb[3])))),add((1,wedge(wedge(dzb[0],dzb[1]),wedge(dz[2],dz[3]))))]
def rnd(): return rng.normal()
print('h =',h)
print('r(kappa) =',rank_of(K))
g1=addg((1,K),*[(rnd(),tensor(e_s(0),t)) for t in th])
print('r(kappa + 1 (x) p(theta)) =',rank_of(g1))
g2=addg((1,K),*[(rnd(),tensor(e_s(s),t)) for s in (0,1,8) for t in th])
print('r(kappa + {1,pt,l} (x) p(theta)) =',rank_of(g2))
g3=addg((1,K),*[(rnd(),tensor(e_s(s),t)) for s in (0,1,8) for t in th+weil])
print('r(kappa + {1,pt,l} (x) (p(theta)+Weil)) =',rank_of(g3))
