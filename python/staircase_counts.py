exec(open(__file__.replace('staircase_counts.py','staircase.py')).read().split("print('C31")[0])
import itertools
A8=[0,1,1,2,1,2,2,3]; B8=[0,1,1,2,2,3,3,4]
print('A8',best(A8),'B8',best(B8))
for n in range(4,9):
    tot=0; ok=0
    for s in itertools.product(range(n),repeat=n):
        if min(s)!=0 or set(s)!=set(range(max(s)+1)): continue
        tot+=1
        if best(s)>=2: ok+=1
    print(n,tot,ok)
