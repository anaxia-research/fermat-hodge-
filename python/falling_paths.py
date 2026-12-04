# Zero-excess closed paths through threefold slots (level, shift) with two twists k < k'.
import itertools, sys
from functools import lru_cache
A8=[0,1,1,2,1,2,2,3]; B8=[0,1,1,2,2,3,3,4]
LAMS={'A8':(0,1,2,4,8,9,12,17),'B8':(0,1,2,4,10,12,13,15)}
def tl(k,l): return {3} if l>k else ({3,4,5,6} if l==k else {6})
def lt(l,k): return {0} if l<k else ({0,1,2,3} if l==k else {3})
def ll(a,b): return {0} if b>a else {6}
def tt(ka,sa,kb,sb):
    """feasible raw degrees threefold(ka,sa) -> threefold(kb,sb), distinct pieces; c-parity = shift parity"""
    out=set()
    for rho in (1,2,3):
        if rho==1 and (sa-sb)%2==0: continue      # same c => differ in >= 2 coordinates
        if ka==kb: rng=range(rho,6-rho+1)
        elif ka<kb: rng=range(rho,4)
        else: rng=range(3,6-rho+1)
        out|=set(rng)
    return out
def passages(lines,kin,sin,kout,sout):
    n=len(lines); res=[]
    for m in range(1,n+1):
        for seq in itertools.permutations(range(n),m):
            (l0,s0)=lines[seq[0]]; d=1+sin-s0
            if d not in tl(kin,l0): continue
            ex=d-1; ok=True
            for a,b in zip(seq,seq[1:]):
                (la,sa),(lb,sb)=lines[a],lines[b]; d=1+sa-sb
                if d not in ll(la,lb): ok=False;break
                ex+=d-1
            if not ok: continue
            (le,se)=lines[seq[-1]]; d=1+se-sout
            if d not in lt(le,kout): continue
            res.append((ex+d-1,frozenset(seq)))
    return res
def analyse(name,k,kp,shifts=range(-2,9)):
    lines=list(zip(LAMS[name],B8 if name=='B8' else A8))
    lev=(k,kp); slots=[(a,s) for a in (0,1) for s in shifts]
    P={}
    for x in slots:
        for y in slots:
            P[x,y]=[(e,u) for e,u in passages(lines,lev[x[0]],x[1],lev[y[0]],y[1]) if e<=6]
    T={(x,y):{d-1 for d in tt(lev[x[0]],x[1],lev[y[0]],y[1]) if d==1+x[1]-y[1]} for x in slots for y in slots}
    # cycles with up to three threefold slots: x -> y -> z -> x, each hop a passage or a direct step
    def hops(x,y):
        out=[(e,frozenset()) for e in T[x,y] if x!=y or True]
        out+=P[x,y]
        return out
    good={}
    for x in slots:
        cyc=[]
        for e,u in P[x,x]:
            if e==0: cyc.append(((x,),u))
        for y in slots:
            for e1,u1 in hops(x,y):
                if e1>6: continue
                for e2,u2 in hops(y,x):
                    if e1+e2==0 and not (u1&u2) and (u1 or u2): cyc.append(((x,y),u1|u2))
        if cyc: good[x]=sorted({c for c,_ in cyc})
    return good
if __name__=='__main__':
    name=sys.argv[1]; k=int(sys.argv[2]); kp=int(sys.argv[3])
    g=analyse(name,k,kp)
    for x,c in g.items(): print(x, c[:6])
