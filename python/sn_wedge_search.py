# Search for Severn-type data of the symmetric group S_n twisted by the roots of unity of K, on the
# representations (n-2,1,1) and (n-2,2) (Remark "Codimension and connectivity" of the paper).
# Usage: python3 sn_wedge_search.py W FIELD n0 n1   (W = 1 for (n-2,1,1), 2 for (n-2,2); FIELD = i or 3)
#
# Necessary-condition search for Severn-type data of S_n twisted by mu_K on W=(n-2,1,1) or (n-2,2).
# Two points with non-real scalars zeta, zeta^-1 (cycle lengths dividing 24 over Q(i), 18 over Q(sqrt(-3))), >=10 untwisted points
# (cycle lengths <= 12). Conditions: sum c = 2d+6, sum age = d+3, sum ind >= 2n-2, sum ind even.
# Necessary test: c1+c2 + G(T,par) <= 2d+6 where G = least cost of >=10 untwisted points with sum ind >= T.
import sys, math, itertools
from fractions import Fraction
import numpy as np

def parts_iter(n, P):
    P=sorted(P, reverse=True)
    def rec(i, rem):
        if i==len(P)-1:
            if rem % P[i]==0: yield {P[i]: rem//P[i]}
            return
        p=P[i]
        for m in range(rem//p, -1, -1):
            for rest in rec(i+1, rem-m*p):
                d=dict(rest); d[p]=m; yield d
    yield from rec(0, n)

def spectrum(m, N, W):
    spec=np.zeros(N, dtype=np.int64)
    L=[l for l in m if m[l]>0]
    def add_roots(order, mult):
        step=N//order
        spec[::step]+=mult
    # C^n
    cn=np.zeros(N,dtype=np.int64)
    for l in L:
        cn[::N//l]+=m[l]
    # wedge2 or 2-subsets
    for a in range(len(L)):
        l=L[a]
        add_roots(l, (m[l]*(m[l]-1)//2)*l)
        for b in range(a+1,len(L)):
            l2=L[b]; g=math.gcd(l,l2); lc=l*l2//g
            add_roots(lc, m[l]*m[l2]*g)
        if l%2==1:
            add_roots(l, m[l]*((l-1)//2))
        else:
            add_roots(l, m[l]*(l//2-1))
            if W==1:  # antipodal orbit, sign -1: exponents (2a+1)/l
                for a2 in range(l//2):
                    spec[((2*a2+1)*N//l)%N]+=m[l]
            else:
                for a2 in range(l//2):
                    spec[(a2*2*N//l)%N]+=m[l]
    spec-=cn
    if W==1: spec[0]+=1
    return spec

def dimW(n,W): return (n-1)*(n-2)//2 if W==1 else n*(n-3)//2

def untw_table(n, W, tmax, maxlen=12):
    # f[t] = least codimension of an untwisted w with ind t, cycle lengths <= maxlen
    d=dimW(n,W); INF=10**9
    f=[INF]*(tmax+1)
    lens=list(range(2,maxlen+1))
    G=np.array([[math.gcd(a,b) for b in range(1,maxlen+1)] for a in range(1,maxlen+1)])
    def rec(i, t, moved, vec):
        if i==len(lens):
            if t==0 or moved>n: return
            m1=n-moved
            mv=np.zeros(maxlen,dtype=np.int64); mv[0]=m1
            for j,l in enumerate(lens): mv[l-1]=vec[j]
            ls=np.arange(1,maxlen+1)
            pairs=(mv@G@mv - (mv*ls).sum())//2
            s=mv.sum()
            if W==1:
                fix=pairs + sum(vec[j]*((l-1)//2) for j,l in enumerate(lens)) - (s-1)
            else:
                fix=pairs + m1*0 + sum(vec[j]*(l//2) for j,l in enumerate(lens)) - s
            c=d-fix
            if c<f[t]: f[t]=c
            return
        l=lens[i]
        k=0
        while t+k*(l-1)<=tmax and moved+k*l<=n:
            vec.append(k); rec(i+1, t+k*(l-1), moved+k*l, vec); vec.pop(); k+=1
    rec(0,0,0,[])
    return f

def G_table(f, Tmax, kmin=10):
    INF=10**9
    tmax=len(f)-1
    # best[k][S][par]: least cost with k items (k capped at kmin), sum t = S capped at Tmax
    best=[[[INF]*2 for _ in range(Tmax+1)] for _ in range(kmin+1)]
    best[0][0][0]=0
    for k in range(kmin+1):
        for S in range(Tmax+1):
            for par in range(2):
                v=best[k][S][par]
                if v>=INF: continue
                for t in range(1,tmax+1):
                    if f[t]>=INF: continue
                    k2=min(k+1,kmin); S2=min(S+t,Tmax); p2=(par+t)%2
                    if v+f[t]<best[k2][S2][p2]:
                        best[k2][S2][p2]=v+f[t]
        # k=kmin self loop handled by repeating
    for rep in range(4):
        k=kmin
        for S in range(Tmax+1):
            for par in range(2):
                v=best[k][S][par]
                if v>=INF: continue
                for t in range(1,tmax+1):
                    if f[t]>=INF: continue
                    S2=min(S+t,Tmax); p2=(par+t)%2
                    if v+f[t]<best[k][S2][p2]: best[k][S2][p2]=v+f[t]
    # G[T][par] = min over S>=T
    G=[[INF,INF] for _ in range(Tmax+1)]
    for T in range(Tmax,-1,-1):
        for par in range(2):
            G[T][par]=min(best[kmin][T][par], G[T+1][par] if T<Tmax else INF)
    return G

def run(n, W, field):
    if field=='i': N=24; P=[1,2,3,4,6,8,12,24]; zs=[(Fraction(1,4),Fraction(3,4))]
    else: N=18; P=[1,2,3,6,9,18]; zs=[(Fraction(1,3),Fraction(2,3)),(Fraction(1,6),Fraction(5,6))]
    d=dimW(n,W); budget=2*d+6
    tw={}  # for each z: list of (ind, c, aval)
    recs=[]
    for m in parts_iter(n,P):
        s=sum(m.values()); ind=n-s
        spec=spectrum(m,N,W)
        assert spec.sum()==d, (m, spec.sum(), d)
        for z1,z2 in zs:
            for z,tag in ((z1,0),(z2,1)):
                sh=int(z*N)
                c=d-int(spec[(-sh)%N])
                age=Fraction(int(sum(int(spec[e])*((e+sh)%N) for e in range(N))),N)
                recs.append((z1,tag,ind,c,age-Fraction(c,2)))
    # best (least c) per (z1, tag, ind, a)
    best={}
    for z1,tag,ind,c,a in recs:
        key=(z1,tag,ind,a)
        if key not in best or c<best[key]: best[key]=c
    cmin=min(v for v in best.values())
    tmax=max(1,(budget-2*cmin)//1)
    # untwisted item cost at least n-3, so each item has t bounded by remaining budget; use tmax = n
    f=untw_table(n,W,min(n, 2*n))
    G=G_table(f, 2*n)
    hits=[]
    by={}
    for (z1,tag,ind,a),c in best.items(): by.setdefault((z1,tag),[]).append((ind,a,c))
    for z1,_ in zs:
        A=by.get((z1,0),[]); B=by.get((z1,1),[])
        Bidx={}
        for ind,a,c in B: Bidx.setdefault(a,[]).append((ind,c))
        for ind1,a1,c1 in A:
            for ind2,c2 in Bidx.get(-a1,[]):
                T=max(0,2*n-2-ind1-ind2); par=(ind1+ind2)%2
                g=G[min(T,2*n)][par]
                if c1+c2+g<=budget: hits.append((str(z1),ind1,ind2,c1,c2,g,budget))
    return hits, f

if __name__=='__main__':
    W=int(sys.argv[1]); field=sys.argv[2]; n0=int(sys.argv[3]); n1=int(sys.argv[4])
    for n in range(n0,n1+1):
        hits,f=run(n,W,field)
        print(n, 'hits', len(hits), hits[:3], flush=True)
