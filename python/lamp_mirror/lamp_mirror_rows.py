# Row sums of the lamp mirror matrix in degree two (per induced piece on Km(A) x Y).
import itertools, sympy as sp, json, sys
sys.argv=['x']
exec(open('lamp_mirror_matrix.py').read().split('# ---------- validation')[0])
def rows(n,pairs):
    pieces=[];meta=[]
    for k,(a,b) in enumerate(pairs):
        for z in itertools.product(range(4),repeat=2):
            p=MU4[z[0]]*MU4[z[1]]
            if abs(p.imag)>0.5: continue
            c=0 if p.real>0 else 1
            pieces.append(([ {0:(1,0), a:gi(MU4[z[0]])}, {1:(1,0), b:gi(MU4[z[1]])} ],c)); meta.append((k,z,c))
    out={}
    for i,(Fa,ca) in enumerate(pieces):
        tot=0;sym=0;diag=None
        for j,(Fb,cb) in enumerate(pieces):
            p,tr,_=pair_poly(Fa,Fb,n)
            deg=2+cb-ca
            d=int(sp.Poly(p,t).coeff_monomial(t**deg)) if deg>=0 else 0
            s=int(sp.Poly(tr,t).coeff_monomial(t**deg)) if deg>=0 else 0
            tot+=d; sym+=(d+s)//2
            if i==j: diag=(d,(d+s)//2)
        out.setdefault(ca,set()).add((tot,sym,diag))
    return {('sign %d'%c):sorted(v) for c,v in out.items()}
r={'split':rows(6,[(2,3),(4,5)]),'witt_one':rows(18,[(2+k,10+k) for k in range(8)])}
print(json.dumps(r,indent=1))
json.dump(r,open('lamp_mirror_rows.json','w'),indent=1)
