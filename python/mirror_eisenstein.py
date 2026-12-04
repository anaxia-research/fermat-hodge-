import itertools, cmath
def bp6(a,b,t):
    d=(b-a)%6
    if d==0: return (1+t)**2
    return {1:1,5:1,2:3,4:3,3:4}[d]*t
for n in (2,3):
    idx=list(itertools.product(range(6),repeat=n))
    v={z:round(2*cmath.exp(2j*cmath.pi*sum(z)/6).real) for z in idx}
    t=-1
    chi=0
    for z in idx:
        if v[z]==0: continue
        for w in idx:
            if v[w]==0: continue
            p=1
            for a,b in zip(z,w): p*=bp6(a,b,t)
            chi+=v[z]*v[w]*p
    print(n,chi,2*6**(2*n), sorted(set(v.values())))
