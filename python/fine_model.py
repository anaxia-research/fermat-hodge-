# Python port of julia/line_bundle_chains.jl (run table) and julia/line_bundle_fine.jl (fine model),
# with the condition C5 of Proposition m:prop-order / Corollary m:cor-staircase added.
import functools, sys
BMAX=12
LT,EQ,GT=1,2,3
def enter_degrees(rel): return (0,) if rel==GT else (3,) if rel==LT else (0,1,2,3)
def leave_degrees(rel): return (3,) if rel==LT else (6,) if rel==GT else (3,4,5,6)
def internal_degrees(d): return (2,3) if d==1 else (2,3,4,5) if d==2 else (3,4,5)
def step_rel(rel,d):
    if d==1: return (LT,EQ,GT) if rel==LT else (GT,)
    if d==2: return (rel,)
    return (LT,EQ,GT) if rel==GT else (LT,)
@functools.lru_cache(None)
def finish(rel,x):
    tot={x+d-1 for d in leave_degrees(rel)}
    if x<BMAX:
        for d in (1,2,3):
            for dd in internal_degrees(d):
                if x+dd-1<=BMAX:
                    for r2 in step_rel(rel,d): tot|=finish(r2,x+dd-1)
    return frozenset(t for t in tot if t<=BMAX)
def run_table():
    table={}
    for dec in (False,True):
        def first(rel):
            if dec: return (LT,EQ,GT) if rel==LT else (GT,)
            return (LT,EQ,GT) if rel==GT else (LT,)
        seen=set(); stack=[]
        for rl in (LT,EQ,GT):
            for d in enter_degrees(rl):
                for rel in first(rl):
                    st=(rel,d-1)
                    if st not in seen: seen.add(st); stack.append(st)
        while stack:
            rel,x=stack.pop()
            if x>=BMAX: continue
            for d in (1,2,3):
                for dd in internal_degrees(d):
                    for r2 in step_rel(rel,d):
                        st=(r2,x+dd-1)
                        if st[1]<=BMAX and st not in seen: seen.add(st); stack.append(st)
        for b in range(1,BMAX+1):
            table[(b,dec)]=sorted({x for (rel,x) in seen if b in finish(rel,x)})
    return table
RUNS=run_table()
def abstract_graph(s):
    n=len(s); E=[]
    for a in range(n):
        for b in range(a+1,n):
            if s[b]==s[a]+1: E.append((a,b,1,0))
    for a in range(n):
        for b in range(n):
            if a==b: continue
            beta=s[a]-s[b]
            if beta>=1:
                xs=RUNS.get((beta,b<a),[])
                if xs:
                    par=0
                    for x in xs: par|=1<<((s[a]-x)%2)
                    E.append((a,b,2,par))
            if b<a and s[b]==s[a]-5: E.append((a,b,3,0))
    return E
def fine_data(s):
    n=len(s); E=abstract_graph(s); m=len(E)
    upmask=sum(1<<i for i,e in enumerate(E) if e[2]==1)
    adj=[[] for _ in range(n)]
    for i,e in enumerate(E): adj[e[0]].append((e[1],i))
    cyc=set()
    def sc(start,v,vis,mask):
        for w,i in adj[v]:
            if w==start: cyc.add(mask|1<<i)
            elif w>start and not vis>>w&1: sc(start,w,vis|1<<w,mask|1<<i)
    for st in range(n): sc(st,st,1<<st,0)
    cyc=sorted(cyc)
    runcyc=[]
    for cm in cyc:
        par=0
        for i in range(m):
            if cm>>i&1 and E[i][2]==2: par|=E[i][3]
        if par: runcyc.append((cm,par))
    prs=[]
    for a in range(n):
        for c in range(a+1,n):
            if s[c]==s[a]+2:
                ps=[]
                def sp(v,vis,mask):
                    for w,i in adj[v]:
                        if vis>>w&1: continue
                        if w==c: ps.append(mask|1<<i)
                        else: sp(w,vis|1<<w,mask|1<<i)
                sp(a,1<<a,0)
                two=[p for p in ps if p&~upmask==0 and bin(p).count('1')==2]
                prs.append((ps,two))
    return dict(E=E,m=m,upmask=upmask,cycles=cyc,runcycles=runcyc,pairs=prs,n=n)
def pass_c12(d,NG):
    for cm in d['cycles']:
        if NG&cm==0: return False
    for ps,two in d['pairs']:
        cnt=sum(1 for p in ps if NG&p==0)
        if cnt==1:
            for t in two:
                if NG&t==0: return False
    return True
def etadead_of(d,NG,rounds):
    etadead=0
    for _ in range(rounds):
        new=etadead
        for ps,two in d['pairs']:
            live=False; cnt=0
            for p in ps:
                out=NG&p; pc=bin(out).count('1')
                live|=pc==0
                cnt+=(pc==1 and out&etadead==0)
            if not live and cnt==1:
                for t in two:
                    out=NG&t
                    if bin(out).count('1')==1 and out&etadead==0: new|=out
        if new==etadead: break
        etadead=new
    return etadead
def pass_c34(d,NG,rounds):
    etadead=etadead_of(d,NG,rounds)
    reach=0
    for cm,pm in d['runcycles']:
        out=NG&cm
        if bin(out).count('1')==1 and out&etadead==0: reach|=pm
    return reach==3
# ---- condition C5: for each parity, a cycle through a run admitting it, with at most one dead edge,
# whose up-edge segments are staircases with sum (r - 2) >= 2 (Corollary m:cor-staircase).
def cycle_order(d,cm):
    E=d['E']; es=[E[i]+(i,) for i in range(d['m']) if cm>>i&1]
    nxt={e[0]:e for e in es}
    start=es[0][0]; order=[]; v=start
    while True:
        e=nxt[v]; order.append(e); v=e[1]
        if v==start: break
    return order
def stair_value(order):
    # cyclic sequence of edges; segments of consecutive up edges; a segment with k up edges has r = k+1 vertices
    k=len(order); kinds=[e[2] for e in order]
    if all(x==1 for x in kinds): return -1
    # rotate to start after a non-up edge
    j=max(i for i in range(k) if kinds[i]!=1)
    rot=kinds[j+1:]+kinds[:j+1]
    segs=[]; cur=0
    for x in rot:
        if x==1: cur+=1
        else:
            if cur: segs.append(cur)
            cur=0
    if cur: segs.append(cur)
    return sum((u+1)-2 for u in segs if u+1>=3)
def c5_data(d):
    out=[]
    for cm,pm in d['runcycles']:
        order=cycle_order(d,cm)
        nverts=len(order)
        out.append((cm,pm,nverts,stair_value(order)))
    return out
def pass_c5(c5,NG,strong=True):
    reach=0
    for cm,pm,nv,sv in c5:
        if bin(NG&cm).count('1')<=1 and nv>=4 and (sv>=2 if strong else True):
            reach|=pm
    return reach==3
def analyse(s):
    d=fine_data(s); c5=c5_data(d); full=(1<<d['m'])-1
    a12=nb=n5w=n5s=0
    for g in range(full+1):
        NG=~g&full
        if pass_c12(d,NG):
            a12+=1
            if pass_c34(d,NG,8):
                nb+=1
                if pass_c5(c5,NG,False): n5w+=1
                if pass_c5(c5,NG,True): n5s+=1
    return d['m'],len(d['cycles']),a12,nb,n5w,n5s
if __name__=='__main__':
    A8=[0,1,1,2,1,2,2,3]; B8=[0,1,1,2,2,3,3,4]
    for s in (A8,B8):
        print(s, analyse(s))
