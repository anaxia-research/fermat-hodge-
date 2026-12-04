# Labelled Ext matrix of the 32 signed threefolds Z_zeta on E_0^6, by quadrants.
# Block code per coordinate: e (same curve, P=(1+t)^2), d (zeta'_j=-zeta_j, P=4t), o (zeta'_j=+-i zeta_j, P=2t).
import itertools, json
from collections import Counter, defaultdict
def code1(a,b):
    if a==b: return 'e'
    return 'd' if (b-a)%4==2 else 'o'
def poly(word):            # coefficients of t^0..t^6, integer
    p=[1]
    for ch in word:
        f={'e':[1,2,1],'d':[0,4],'o':[0,2]}[ch]
        q=[0]*(len(p)+len(f)-1)
        for i,x in enumerate(p):
            for j,y in enumerate(f): q[i+j]+=x*y
        p=q
    return p+[0]*(7-len(p))
idx=[z for z in itertools.product(range(4),repeat=3) if sum(z)%2==0]
c={z:(sum(z)//2)%2 for z in idx}          # prod zeta = i^{sum} = +1 (c=0) or -1 (c=1)
idx.sort(key=lambda z:(c[z],z))
lab=lambda z:''.join(map(str,z))
W={}
for z in idx:
    for w in idx:
        W[(z,w)]=''.join(code1(a,b) for a,b in zip(z,w))
types=Counter(''.join(sorted(W[k])) for k in W)
legend=[]
for ty in sorted(types, key=lambda s:(s.count('e')*-1,s)):
    p=poly(ty); legend.append((ty,types[ty],p))
# mirror parity of a block of Ext^k between Z,Z': iota acts by (-1)^k on Ext^k (Prop. threefoldext); in the signed sum
# Ext^2(E,E) block (z,w) is Ext^{2+c(w)-c(z)}(Z_z,Z_w) with parity (-1)^{2+c(w)-c(z)}
def tex_quadrant(ci,cj):
    rows=[z for z in idx if c[z]==ci]; cols=[w for w in idx if c[w]==cj]
    s=[]
    s.append('\\begin{tabular}{@{}r|'+'c'*16+'@{}}')
    s.append(' & '+' & '.join('\\rotatebox{90}{\\scriptsize$%s$}'%lab(w) for w in cols)+'\\\\ \\hline')
    for z in rows:
        cells=[]
        for w in cols:
            wd=W[(z,w)]
            cells.append('\\textsf{%s}'%wd if wd!='eee' else '$\\bullet$')
        s.append('\\scriptsize$%s$ & '%lab(z)+' & '.join(cells)+'\\\\')
    s.append('\\end{tabular}')
    return '\n'.join(s)
out={}
for ci in (0,1):
    for cj in (0,1):
        out['q%d%d'%(ci,cj)]=tex_quadrant(ci,cj)
json.dump({'legend':legend,'labels':[lab(z) for z in idx],'c':[c[z] for z in idx]},open('mirror_words.json','w'))
for k,v in out.items(): pass
print(legend)
# checks: number of o's even for every pair, totals of Ext^k over all ordered pairs
assert all(W[k].count('o')%2==0 for k in W)
tot=[0]*7
for k in W:
    p=poly(W[k]); tot=[a+b for a,b in zip(tot,p)]
print('sum over ordered pairs of dim Ext^k(Z,Z\'):',tot, sum(tot))
# same-sign pairs have an even number of d's? record (sign relation vs code)
rel=Counter((c[z]==c[w], W[(z,w)].count('d')%2) for z in idx for w in idx)
print(rel)
