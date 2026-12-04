# Lamp for Witt index one: Kuga-Satake class on S x C x C^dual, C the factor of KS(S) cut out by e=(1+u)/2,
# u = e3e4e5e6, H^1(C) = C^+ e, complex structure J = left mult by e1e2, H^{1,0} = (+i)-eigenspace,
# KS map phi(v)(x) = v x v0 with v0 = e1 (commutes with e), Hodge morphism T(1) -> End(H^1(C)).
import numpy as np, itertools, sys
from scipy import sparse
eps=[1,1,-1,-1,-1,-1]          # q on T (complex model of signature (2,4))
def cmul(a,b):                  # Clifford monomials as bitmasks over e0..e5 (e0=e1 of the text etc.)
    s=1
    for i in range(6):
        if b>>i&1:
            # move e_i (from b) past the higher generators of a
            s*= (-1)**bin(a>>(i+1)).count('1')
            if a>>i&1: s*=eps[i]
    return s, a^b
even=[m for m in range(64) if bin(m).count('1')%2==0]; idx={m:k for k,m in enumerate(even)}
def mat_left(m):   # left multiplication by monomial m on C^+ (32x32), m even
    M=np.zeros((32,32))
    for k,x in enumerate(even):
        s,y=cmul(m,x); M[idx[y],k]=s
    return M
def vec_mul(v,x,side):  # v in T (6-vector), x in C^{+/-} as dict mask->coef ; returns dict
    out={}
    for i in range(6):
        if abs(v[i])<1e-15: continue
        for m,c in x.items():
            s,y=(cmul(1<<i,m) if side=='L' else cmul(m,1<<i))
            out[y]=out.get(y,0)+v[i]*c*s
    return out
J=mat_left(0b000011)
U=mat_left(0b111100)   # left mult by u; we need right mult for the idempotent
def mat_right(m):
    M=np.zeros((32,32))
    for k,x in enumerate(even):
        s,y=cmul(x,m); M[idx[y],k]=s
    return M
Ru=mat_right(0b111100); E=(np.eye(32)+Ru)/2
assert np.allclose(J@J,-np.eye(32)) and np.allclose(E@E,E) and np.allclose(J@E,E@J)
# H^1(C)_C = image of E, split by J
w,V=np.linalg.eig(J@E+0*np.eye(32))
img=np.linalg.svd(E)[0][:,:16]                       # basis of image of E (real)
JJ=np.linalg.lstsq(img,J@img,rcond=None)[0]          # J on H^1(C), 16x16 real
ev,P=np.linalg.eig(JJ)
f=img@P[:,np.isclose(ev,1j)]; fb=img@P[:,np.isclose(ev,-1j)]
assert f.shape[1]==8 and fb.shape[1]==8
Bas=np.hstack([f,fb]); Binv=np.linalg.pinv(Bas)       # coordinates of H^1(C)_C in basis (f_1..f_8, fb_1..fb_8)
def phi(v):        # 32x32 matrix of x -> v x v0 on C^+, v0 = e1 (bit 0)
    M=np.zeros((32,32),complex)
    for k,x in enumerate(even):
        y=vec_mul(v,{x:1.0},'L'); z={}
        for m,c in y.items():
            s,r=cmul(m,1); z[r]=z.get(r,0)+c*s
        for m,c in z.items(): M[idx[m],k]+=c
    return M
def end_coords(M):   # 16x16 matrix of M restricted to H^1(C) in basis (f,fb)
    return Binv@M@Bas
# T basis e1..e6, sigma = e1 + i e2
Tb=np.eye(6)
for i in range(6):
    A=end_coords(phi(Tb[i]))
    assert np.allclose(A@Binv@E@Bas, A), 'phi preserves H^1(C)'
print('model: H^1(C) 16-dim, J^2=-1, E idempotent, phi(T) preserves H^1(C)')
# Hodge check: phi(sigma) maps fb -> f and kills f ; phi(e3..e6) preserve types
Ps=end_coords(phi(Tb[0]+1j*Tb[1]))
print('phi(sigma): f-block', np.abs(Ps[:,:8]).max().round(12), ' fb->fb', np.abs(Ps[8:,8:]).max().round(12))
P3=end_coords(phi(Tb[2]))
print('phi(e3): off-diagonal type blocks', np.abs(P3[:8,8:]).max().round(12), np.abs(P3[8:,:8]).max().round(12))
np.save('ends.npy',np.array([end_coords(phi(Tb[i])) for i in range(6)]))
# --- rank computation
def right_mults(n,seed=1):
    rng=np.random.default_rng(seed); out=[]
    for _ in range(n):
        c=np.zeros(32)
        for k,m in enumerate(even): c[k]=rng.normal()
        M=sum(c[k]*mat_right(m) for k,m in enumerate(even))
        M=E@M@E
        out.append(Binv@M@Bas)
    return out

import numpy as np, itertools
ends=np.array([end_coords(phi(Tb[i])) for i in range(6)])            # 6 matrices 16x16 in basis (f_1..8, fb_1..8)
eps=np.array([1,1,-1,-1,-1,-1.])
# ---- forms on Y = C x C^dual: bits 0-7 dz, 8-15 dzb, 16-23 dw, 24-31 dwb
def bitk(k): return k if k<8 else k          # basis_k of H^1(C): f_k -> dz_k (k<8), fb -> dzb (bit k)
def bitl(l): return 24+l if l<8 else 16+(l-8) # dual: f_l^* -> dwb_l, fb_l^* -> dw_{l-8}
def sgn_ins(mask,b): return -1 if bin(mask & ((1<<b)-1)).count('1')%2 else 1
def wedge1(form,b):
    out={}
    for m,c in form.items():
        if m>>b&1: continue
        out[m|1<<b]=out.get(m|1<<b,0)+c*sgn_ins(m,b)
    return out
def contr1(form,b):
    out={}
    for m,c in form.items():
        if not m>>b&1: continue
        out[m&~(1<<b)]=out.get(m&~(1<<b),0)+c*sgn_ins(m,b)
    return out
def end_form(A):
    out={}
    for k in range(16):
        for l in range(16):
            c=A[k,l]
            if abs(c)<1e-13: continue
            a,b=bitk(k),bitl(l)
            if a==b: continue
            m=(1<<a)|(1<<b); s=1 if a<b else -1
            out[m]=out.get(m,0)+c*s
    return out
def wedge(x,y):
    out={}
    for a,ca in x.items():
        for b,cb in y.items():
            if a&b: continue
            s=1
            for i in range(32):
                if b>>i&1: s*= sgn_ins(a,i)
            out[a|b]=out.get(a|b,0)+ca*cb*s
    return out
# ---- S model: 0=1, 1=pt, 2..7 = e1..e6, 8..23 NS
nS=24
q=np.zeros((22,22)); q[:6,:6]=np.diag(eps); q[6:,6:]=np.diag([2]+[-2]*15)
sig=np.zeros(22,complex); sig[0]=1; sig[1]=1j
sigb=sig.conj(); sigbp=sigb/(sig@q@sigb)
Eop=np.zeros((nS,nS),complex); Pop=np.zeros((nS,nS),complex)
Eop[2:,0]=sigb; Eop[1,2:]=sigb@q
Pop[0,2:]=sigbp@q; Pop[2:,1]=sigbp
h11=[np.eye(22)[i] for i in range(2,22)]
Bh=np.column_stack([sig]+h11+[sigb]); Bhi=np.linalg.inv(Bh)
def Rop(k):
    img=np.zeros((22,22),complex); img[:,0]=k
    for m,a in enumerate(h11): img[:,1+m]=-(k@q@a)*sigbp
    R=np.zeros((nS,nS),complex); R[2:,2:]=img@Bhi; return R
HT2S=[Eop,Pop]+[Rop(k) for k in h11]
# ---- the class kappa = sum_i e_i/q(e_i) (x) phi(e_i)
def kap():
    out={}
    for i in range(6):
        for m,c in end_form(ends[i]).items():
            out[(2+i,m)]=out.get((2+i,m),0)+c/eps[i]
    return out
def actS(M,g):
    out={}
    for (s,m),c in g.items():
        col=M[:,s]
        for s2 in np.nonzero(np.abs(col)>1e-14)[0]:
            out[(s2,m)]=out.get((s2,m),0)+col[s2]*c
    return out
anti=list(range(8,16))+list(range(24,32)); holo=list(range(0,8))+list(range(16,24))
gens=[('w',b) for b in anti]+[('c',b) for b in holo]
def actY1(g,form): return wedge1(form,g[1]) if g[0]=='w' else contr1(form,g[1])
def actY(pair,G):
    by={}
    for (s,m),c in G.items(): by.setdefault(s,{})[m]=c
    out={}
    for s,form in by.items():
        r=actY1(pair[0],actY1(pair[1],form))
        for m,c in r.items(): out[(s,m)]=out.get((s,m),0)+c
    return out
pairs=list(itertools.combinations(gens,2))
assert len(pairs)==496
def images(G): return [actS(M,G) for M in HT2S]+[actY(p,G) for p in pairs]
def rank(ims,tol=1e-9):
    keys={}
    for im in ims:
        for k,v in im.items():
            if abs(v)>1e-12: keys.setdefault(k,len(keys))
    A=np.zeros((len(ims),len(keys)),complex)
    for i,im in enumerate(ims):
        for k,v in im.items():
            if k in keys: A[i,keys[k]]=v
    s=np.linalg.svd(A,compute_uv=False)
    r=int((s>tol*s[0]).sum())
    print('  singular values around the cut (relative):', ['%.1e'%x for x in s[max(0,r-3):r+3]/s[0]])
    return r, None
K=kap()
# ---- consistency: for kappa' in T^{1,1}=span(e3..e6), find xi_Y in H^1(T_Y) with (R + xi_Y) kappa = 0
h1T=[p for p in pairs if (p[0][0]!=p[1][0])]
print('H^1(T_Y)-type operators:',len(h1T))
colsY=[actY(p,K) for p in h1T]
for j in range(2,6):
    k=np.zeros(22); k[j]=1
    tgt=actS(Rop(k),K)
    keys=sorted(set(kk for c in colsY+[tgt] for kk in c))
    kix={kk:i for i,kk in enumerate(keys)}
    A=np.zeros((len(keys),len(colsY)),complex); b=np.zeros(len(keys),complex)
    for i,c in enumerate(colsY):
        for kk,v in c.items(): A[kix[kk],i]=v
    for kk,v in tgt.items(): b[kix[kk]]=-v
    x=np.linalg.lstsq(A,b,rcond=None)[0]
    print('family direction e%d: residual %.2e'%(j+1, np.linalg.norm(A@x-b)/max(1,np.linalg.norm(b))))
r,_=rank(images(K)); print('r(kappa) =',r,'of',len(HT2S)+len(pairs))
# always-Hodge classes on Y: identity and right multiplications by e C^+ e (commute with J on the whole family)
np.random.seed(0)
I16=end_form(np.eye(16))

Rc=[end_form(M) for M in right_mults(3)]
Ycls=[{0:1.0},I16]+Rc+[wedge(I16,I16),wedge(I16,Rc[0])]
G=dict(K)
for s in (0,1,8):
    for Y in Ycls:
        c=np.random.normal()
        for m,v in Y.items(): G[(s,m)]=G.get((s,m),0)+c*v
r2,_=rank(images(G)); print('r(kappa + gamma0) =',r2)
