# Closed paths of excess zero through a threefold piece when all threefold pieces share one twist k.
# Steps (raw degree delta = 1 + s_a - s_b must be a degree where Ext between the pieces is nonzero):
#   threefold(k) -> line l : H^{delta-3}(Z, L^{l-k}):  l>k: {3};  l=k: {3,4,5,6};  l<k: {6}
#   line l -> threefold(k) : H^{delta}(Z, L^{k-l}):    l<k: {0};  l=k: {0,1,2,3};  l>k: {3}
#   line a -> line b       : H^delta(A, L^{b-a}):      b>a: {0};  b<a: {6}
#   threefold -> threefold, rho differing coords (rho>=1): delta in [rho, rho+2(3-rho)]; same shift needs rho>=2 (S3)
import itertools, sys
A8=[0,1,1,2,1,2,2,3]; B8=[0,1,1,2,2,3,3,4]
LAMS={'A8':(0,1,2,4,8,9,12,17),'B8':(0,1,2,4,10,12,13,15)}
def tl(k,l): return {3} if l>k else ({3,4,5,6} if l==k else {6})
def lt(l,k): return {0} if l<k else ({0,1,2,3} if l==k else {3})
def ll(a,b): return {0} if b>a else {6}
def passages(lines, k, sP_in, sP_out):
    """all sequences of distinct line bundles X1..Xr+1 from a threefold at shift sP_in to one at shift sP_out;
       yield total excess"""
    n=len(lines)
    for m in range(1,n+1):
        for seq in itertools.permutations(range(n),m):
            ok=True; ex=0
            (l0,s0)=lines[seq[0]]
            d=1+sP_in-s0
            if d not in tl(k,l0): continue
            ex+=d-1
            for a,b in zip(seq,seq[1:]):
                (la,sa),(lb,sb)=lines[a],lines[b]
                d=1+sa-sb
                if d not in ll(la,lb): ok=False;break
                ex+=d-1
            if not ok: continue
            (le,se)=lines[seq[-1]]
            d=1+se-sP_out
            if d not in lt(le,k): continue
            ex+=d-1
            yield ex, seq
for name,sh in (('A8',A8),('B8',B8)):
    lines=list(zip(LAMS[name],sh))
    res={}
    for k in range(-3,20):
        for sP in range(-3,9):
            # one passage, back to the same piece
            zero=[seq for ex,seq in passages(lines,k,sP,sP) if ex==0]
            neg=[seq for ex,seq in passages(lines,k,sP,sP) if ex<0]
            assert not neg
            # two pieces: P -> passage -> Q -> ... -> P ; minimal excess of any passage between two threefold shifts
            if zero: res.setdefault((sP, 'k<=0' if k<=0 else ('k>=15' if k>=15 else k)),set()).add(len(zero))
    # minimal passage excess over all shift pairs (for multi-passage paths)
    mins=min(ex for k in range(-3,20) for a in range(-3,9) for b in range(-3,9) for ex,_ in passages(lines,k,a,b))
    print(name,'zero-excess one-passage closed paths (shift of P, twist range): ',sorted(res.items(),key=str),' min passage excess:',mins)

# two passages P -> (lines) -> Q -> (lines) -> P with disjoint line bundles
for name,sh in (('A8',A8),('B8',B8)):
    lines=list(zip(LAMS[name],sh)); found=[]
    for k in range(-3,20):
        for sP in range(-3,9):
            for sQ in range(-3,9):
                p1=[(ex,set(seq)) for ex,seq in passages(lines,k,sP,sQ) if ex<=0]
                if not p1: continue
                p2=[(ex,set(seq)) for ex,seq in passages(lines,k,sQ,sP) if ex<=0]
                for e1,s1 in p1:
                    for e2,s2 in p2:
                        if e1+e2==0 and not (s1&s2): found.append((k,sP,sQ))
    print(name,'two-passage closed paths of excess zero:',found[:5],len(found))
