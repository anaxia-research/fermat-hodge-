from fine_model import *
from collections import Counter
def witness_runs(s):
    d=fine_data(s); c5=c5_data(d); E=d['E']; full=(1<<d['m'])-1
    runsets=Counter(); allstates=0
    for g in range(full+1):
        NG=~g&full
        if not(pass_c12(d,NG) and pass_c34(d,NG,8)): continue
        allstates+=1
        used=set()
        for cm,pm,nv,sv in c5:
            if bin(NG&cm).count('1')<=1 and nv>=4 and sv>=2:
                for i in range(d['m']):
                    if cm>>i&1 and E[i][2]==2: used.add((E[i][0]+1,E[i][1]+1))
        runsets[frozenset(used)]+=1
    return allstates, runsets
for name,s in (('A8',[0,1,1,2,1,2,2,3]),('B8',[0,1,1,2,2,3,3,4])):
    n,rs=witness_runs(s)
    allruns=set().union(*rs.keys())
    common=set.intersection(*[set(k) for k in rs.keys()])
    print(name,n,'states; runs used by witnesses:',sorted(allruns),'; in every state:',sorted(common))
