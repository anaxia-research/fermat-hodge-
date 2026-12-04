# Staircase criterion (Theorem m:thm-staircase): an arrangement of line bundles, given as the list of shifts
# in the order of increasing exponents, passes iff it contains vertex-disjoint staircases
# i_1<...<i_r with s_{i_{t+1}} = s_{i_t} + 1 (paper convention: delta_ab in Ext^{1+s_a-s_b}), with sum (r_c - 2) >= 2.
import itertools, functools
C31=[[0,0,1,2,1,2,2,3],[0,0,1,2,1,2,3,3],[0,1,0,1,2,3,3,4],[0,1,1,2,1,2,2,3],[0,1,1,2,1,2,3,3],[0,1,1,2,1,2,3,4],
     [0,1,1,2,2,3,3,4],[0,1,1,2,2,3,4,3],[0,1,1,2,3,2,3,4],[0,1,1,2,3,4,3,4],[0,1,2,1,2,2,3,4],[0,1,2,1,2,3,3,4],
     [0,1,2,1,2,3,4,3],[0,1,2,1,3,2,3,4],[0,1,2,2,1,2,3,4],[0,1,2,2,3,2,3,4],[0,1,2,2,3,3,4,5],[0,1,2,2,3,4,3,5],
     [0,1,2,2,3,4,5,3],[0,1,2,2,3,4,5,4],[0,1,2,3,1,2,3,4],[0,1,2,3,2,2,3,4],[0,1,2,3,2,3,3,4],[0,1,2,3,2,3,4,5],
     [0,1,2,3,3,4,5,6],[0,2,1,2,3,3,4,5],[1,0,1,2,2,3,3,4],[1,0,1,2,2,3,4,3],[1,0,1,2,3,2,3,4],[1,0,1,2,3,3,4,5],
     [2,0,1,2,3,3,4,5]]
def best(s):
    n=len(s)
    # maximum of sum(r-2) over vertex-disjoint staircases of length >= 3 (length 1, 2 contribute <= 0, omit)
    @functools.lru_cache(None)
    def rec(used):
        b=0
        free=[i for i in range(n) if not used>>i&1]
        # enumerate staircases starting anywhere among free vertices
        def ext(path,mask):
            nonlocal b
            if len(path)>=3:
                b=max(b,len(path)-2+rec(mask))
            last=path[-1]
            for j in range(last+1,n):
                if not mask>>j&1 and s[j]==s[last]+1:
                    ext(path+[j],mask|1<<j)
        for i in free:
            ext([i],used|1<<i)
        return b
    return rec(0)
def longest(s):
    n=len(s); L=[1]*n
    for j in range(n):
        for i in range(j):
            if s[j]==s[i]+1: L[j]=max(L[j],L[i]+1)
    return max(L)
print('C31 staircase values', [best(s) for s in C31], 'longest', [longest(s) for s in C31])
print('passing among C31:', sum(best(s)>=2 for s in C31))
# all arrangements with shifts forming an interval [0..w], n line bundles, counted up to nothing (raw lists)
for n in range(4,9):
    tot=0; ok=0
    for s in itertools.product(range(n),repeat=n):
        if min(s)!=0 or set(s)!=set(range(max(s)+1)): continue
        if max(s.count(x) for x in set(s))>3 and n<=8: pass
        tot+=1
        if best(s)>=2: ok+=1
    print(n,'interval arrangements',tot,'pass staircase',ok)
