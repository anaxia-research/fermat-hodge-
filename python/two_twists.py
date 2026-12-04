import itertools
from collections import defaultdict
G=[m for m in itertools.product(range(4),repeat=3) if sum(m)%2==0]
B=[tuple(x+1 for x in a) for a in itertools.product((-1,0,1),repeat=3) if 0 in a]
# exact Gaussian-integer character values as pairs (re, im)
U=[(1,0),(0,1),(-1,0),(0,-1)]
def vec(m): 
    out=[]
    for b in B:
        u=U[sum(x*y for x,y in zip(b,m))%4]; out+= [u[0],u[1]]
    return out
V=[vec(m) for m in G]
L,R=G[:16],G[16:]
VL,VR=V[:16],V[16:]
def sums(vs):
    d=defaultdict(list)
    for mask in range(1<<16):
        s=[0]*len(vs[0])
        for i in range(16):
            if mask>>i&1:
                v=vs[i]; s=[a+b for a,b in zip(s,v)]
        d[tuple(s)].append(mask)
    return d
dl=sums(VL); dr=sums(VR)
sols=[]
for key,masks in dl.items():
    neg=tuple(-x for x in key)
    if neg in dr:
        for a in masks:
            for b in dr[neg]:
                sols.append((a,b))
print('subsets T of G with theta*X = 0:',len(sols))
sizes=defaultdict(int)
for a,b in sols: sizes[bin(a).count('1')+bin(b).count('1')]+=1
print(sorted(sizes.items()))
import pickle; pickle.dump((G,sols),open('splits.pkl','wb'))
import pickle
G,sols=pickle.load(open('splits.pkl','rb'))
c=lambda m: 0 if sum(m)%4==0 else 1
good=[]
for a,b in sols:
    T=[G[i] for i in range(16) if a>>i&1]+[G[16+i] for i in range(16) if b>>i&1]
    Tp=[m for m in G if m not in T]
    if not T or not Tp: continue
    T0=any(c(m)==0 for m in T); T1=any(c(m)==1 for m in T)
    P0=any(c(m)==0 for m in Tp); P1=any(c(m)==1 for m in Tp)
    convA=(not T1 or P1) and (not P0 or T0)   # c=0 at even shifts: T at 2 (c=0), 3 (c=1); T' at 4 (c=0), 5 (c=1)
    convB=(not T0 or P0) and (not P1 or T1)
    if convA or convB: good.append((len(T),convA,convB,sorted(T)))
print('admissible two-twist splits for B8 with k<0<15<k\':',len(good))
from collections import Counter
print(Counter((n,A,B) for n,A,B,_ in good))
print('smallest example T:',min(good)[3])
