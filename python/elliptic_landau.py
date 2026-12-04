# Dolbeault model of line bundles on E0 = C/(Z+iZ) in the Landau-level basis.
# A section of L_n (n != 0) with Fourier modes c_k(y) e^{2 pi i k x} is c_k(y) = e^{pi n y^2} u_a(y + k/n), k = a mod |n|;
# del-bar acts by (i/2)(d/dt + 2 pi n t); the basis is psi_j^{(|n|)}, Hermite functions of frequency 2 pi |n|.
import numpy as np
from numpy.polynomial.hermite import hermgauss
from math import pi, sqrt, factorial
def psi(j,m,t):          # normalized Hermite function of level j for |n| = m, in L^2(dt)
    x=np.sqrt(2*pi*m)*t
    h0=np.ones_like(x); h1=2*x
    if j==0: H=h0
    else:
        a,b=h0,h1
        for k in range(1,j): a,b=b,2*x*b-2*k*a
        H=b
    return (2*m)**0.25/np.sqrt(2.0**j*factorial(j))*H*np.exp(-pi*m*t*t)
def overlap(m1,j1,s1,m2,j2,s2,m,j):
    # int psi_{j1}^{m1}(t+s1) psi_{j2}^{m2}(t+s2) psi_j^{m}(t) dt, exact Gauss-Hermite after completing the square
    W=m1+m2+m; t0=-(m1*s1+m2*s2)/W
    N=(j1+j2+j)//2+3
    x,w=hermgauss(N); t=t0+x/np.sqrt(pi*W)
    # integrand / e^{-pi W (t-t0)^2}
    f=psi(j1,m1,t+s1)*psi(j2,m2,t+s2)*psi(j,m,t)*np.exp(pi*W*(t-t0)**2)
    return float(np.sum(w*f)/np.sqrt(pi*W))
def mult(n1,a1,j1,n2,a2,j2,J,cut=80.0):
    # coefficients of psi_{a1,j1}^{(n1)} * psi_{a2,j2}^{(n2)} in the basis (a,j) of L_{n1+n2}, j < J
    n=n1+n2; m1,m2,m=abs(n1),abs(n2),abs(n)
    out=np.zeros((m,J))
    for a in range(m):
        for q in range(-200,201):
            k1=a1+m1*q; k2=a-k1
            if (k2-a2)%m2: continue
            s1=k1/n1-a/n; s2=k2/n2-a/n
            C=m1*s1*s1+m2*s2*s2-(m1*s1+m2*s2)**2/(m1+m2+m)
            if pi*C>cut: continue
            for j in range(J): out[a,j]+=overlap(m1,j1,s1,m2,j2,s2,m,j)
    return out
