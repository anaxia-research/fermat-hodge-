# Exhaustive check of the excess count in Proposition m:prop-order.
# Pieces: threefolds T(level, zeta-id) and line bundles L(level) with distinct levels (S2), distinct zeta (S1).
# Minimal raw degree of a step a->b (rho = number of differing coordinates, here >=1 for distinct threefolds):
import itertools
def dmin(a,b):
    ka,la=a; kb,lb=b
    if ka=='L' and kb=='L': return 0 if lb>la else 6
    if ka=='L' and kb=='T': return 0 if lb>=la else 3
    if ka=='T' and kb=='L': return 3 if lb>=la else 6
    return 1 if lb>=la else 3          # T->T, rho>=1
def run(levelsT, levelsL, maxlen):
    pieces=[('T',k) for k in levelsT]+[('L',l) for l in levelsL]
    worst=None
    for n in range(2,maxlen+1):
        for path in itertools.permutations(range(1,len(pieces)),n-1):
            cyc=[0]+list(path)
            if pieces[0][0]!='T': continue
            tot=sum(dmin(pieces[cyc[i]],pieces[cyc[(i+1)%n]]) for i in range(n))
            if tot<=n:
                nL=sum(1 for i in cyc if pieces[i][0]=='L')
                if nL>0 and (n<6 or nL<4):
                    return ('VIOLATION',[pieces[i] for i in cyc],tot)
    return 'ok'
# start piece is index 0, a threefold; try several level patterns
cases=[([0,1,2],[-1,0,1,2,3,4]),([1,0,3],[-2,-1,2,4,5,6]),([0,2,0],[1,3,5,7,-3,-1]),([3,3,1],[0,1,2,3,4,5,6])]
for T,L in cases:
    print(T,L,run(T,L,7))
