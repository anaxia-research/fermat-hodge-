# Homotopy transfer on the Landau model: m2 = p(mu), m3(x,y,z) = p mu(h mu(x,y), z) +- p mu(x, h mu(y,z)),
# with h(psi_j dzb) = -i psi_{j+1}/sqrt(pi n (j+1)) for n > 0, i psi_{j-1}/sqrt(pi |n| j) for n < 0 (j >= 1).
import numpy as np, itertools
from elliptic_landau import mult, pi
import sys
J=int(sys.argv[1])
def h_form(n,coef):   # coef[a,j] of a (0,1)-form of L_n -> function coefficients
    m=abs(n); out=np.zeros((m,J),complex)
    for a in range(m):
        for j in range(J):
            c=coef[a,j]
            if abs(c)<1e-300: continue
            if n>0 and j+1<J: out[a,j+1]+=-1j*c/np.sqrt(pi*n*(j+1))
            if n<0 and j>=1: out[a,j-1]+=1j*c/np.sqrt(pi*abs(n)*j)
    return out
def product(n1,c1,n2,c2):   # general elements (coef arrays) -> coef array of L_{n1+n2}
    m=abs(n1+n2); out=np.zeros((m,J),complex)
    for a1 in range(abs(n1)):
        for j1 in range(J):
            if abs(c1[a1,j1])<1e-14: continue
            for a2 in range(abs(n2)):
                for j2 in range(J):
                    if abs(c2[a2,j2])<1e-14: continue
                    out+=c1[a1,j1]*c2[a2,j2]*mult(n1,a1,j1,n2,a2,j2,J)
    return out
def ground(n,a):
    c=np.zeros((abs(n),J),complex); c[a,0]=1; return c
def proj(c): out=np.zeros_like(c); out[:,0]=c[:,0]; return out
# objects: x in H^0(L_2), y in H^1(L_{-3}) (harmonic form), z in H^0(L_2), w in H^0(L_2)
dx,dy,dz,dw=2,-3,2,2
x=ground(dx,0)+0.3*ground(dx,1); y=ground(dy,0)-0.5j*ground(dy,2); z=ground(dz,1); w=ground(dw,0)+0.7*ground(dw,1)
def m2(n1,c1,n2,c2): return proj(product(n1,c1,n2,c2))
def m3(n1,c1,n2,c2,n3,c3,sign):
    A=product(n1+n2,h_form(n1+n2,product(n1,c1,n2,c2)),n3,c3)
    B=product(n1,c1,n2+n3,h_form(n2+n3,product(n2,c2,n3,c3)))
    return proj(A+sign*B)
for sign in (-1,):
    T1=m2(dx+dy+dz,m3(dx,x,dy,y,dz,z,sign),dw,w)
    T2=m2(dx,x,dy+dz+dw,m3(dy,y,dz,z,dw,w,sign))
    T3=m3(dx+dy,m2(dx,x,dy,y),dz,z,dw,w,sign)
    T4=m3(dx,x,dy+dz,m2(dy,y,dz,z),dw,w,sign)
    T5=m3(dx,x,dy,y,dz+dw,m2(dz,z,dw,w),sign)
    terms=[T1,T2,T3,T4,T5]
    scale=max(np.abs(t).max() for t in terms)
    cand=[(np.abs(sum(e*t for e,t in zip(es,terms))).max(),es) for es in itertools.product((1,-1),repeat=5) if es[0]==1]
    best,bes=min(cand)
    print('  signs',bes)
    print('sign of the second term of m3:',sign,' scale %.3e'%scale,' best signed sum %.3e'%best)
    print('   m3(x,y,z) =',np.round(m3(dx,x,dy,y,dz,z,sign)[:,0],10))
