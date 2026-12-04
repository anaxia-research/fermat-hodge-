import itertools, sys
from ladder import gamma_exp, ranks
A8=[0,1,1,2,1,2,2,3]; B8=[0,1,1,2,2,3,3,4]
SPREAD=int(sys.argv[1]) if len(sys.argv)>1 else 24
def linepart(mus,lams):
    return sum(mus[i]*mus[j]*(lams[i]-lams[j])**6 for i in range(8) for j in range(i+1,8))
for name,sh in (('A8',A8),('B8',B8)):
    mus=[(-1)**s for s in sh]
    hits=[]; cnt=0; neg=0; closest=None
    for rest in itertools.combinations(range(1,SPREAD+1),7):
        lams=(0,)+rest; cnt+=1
        c=2*1024+2*linepart(mus,lams)
        if c<=-20:
            neg+=1
            if closest is None or c>closest[0]: closest=(c,lams)
            if c==-20: hits.append(lams)
    print(name,'spread<=%d:'%SPREAD,cnt,'exponent sets;',neg,'with chi<=-20;',len(hits),'with chi=-20; closest',closest)
    for lams in hits[:3]:
        g=gamma_exp(-32,mus,list(lams),[1]*6)
        print('   chi=-20 at',lams,'ranks',ranks(g))
