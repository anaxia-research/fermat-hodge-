"""One-dimensional Landau model on E0 = C/(Z + iZ) in the classical gauge f(z+1) = f(z), f(z+i) = e^{pi n - 2 pi i n z} f(z).
A section of level n != 0 has Fourier modes c_k(y) e^{2 pi i k x} with c_k(y) = e^{pi n y^2} u_a(y + k/n), k = a mod |n|;
u_a in L^2(R) is expanded in the normalized Hermite functions psi_j of frequency 2 pi |n| (the Landau levels).
del-bar acts on u by (i/2)(d/dt + 2 pi n t): psi_j -> i sqrt(pi n j) psi_{j-1} (n > 0), -i sqrt(pi |n| (j+1)) psi_{j+1} (n < 0).
"""
import numpy as np
from numpy.polynomial.hermite import hermgauss
from math import pi, sqrt

def hermite_table(J, x):
    """hn[j] = H_j(x)/sqrt(2^j j!) for j < J (normalized Hermite polynomials, without the Gaussian)."""
    x = np.asarray(x, dtype=float)
    out = np.zeros((J,) + x.shape)
    out[0] = 1.0
    if J > 1:
        out[1] = sqrt(2.0) * x
    for j in range(1, J - 1):
        out[j + 1] = sqrt(2.0 / (j + 1)) * x * out[j] - sqrt(j / (j + 1)) * out[j - 1]
    return out

def psi_table(J, m, t):
    """psi_j^{(m)}(t) for j < J."""
    t = np.asarray(t, dtype=float)
    return (2 * m) ** 0.25 * hermite_table(J, np.sqrt(2 * pi * m) * t) * np.exp(-pi * m * t * t)

def product(n1, J1, n2, J2, J, qrange=60, cut=60.0):
    """C[a1, j1, a2, j2, A, jj]: coefficient of the basis section (A, jj) of level n1+n2 in the product of the basis
    sections (a1, j1) of level n1 and (a2, j2) of level n2.  Exact by Gauss-Hermite for each pair of shifts."""
    n = n1 + n2
    m1, m2, m = abs(n1), abs(n2), abs(n)
    assert m > 0
    W = m1 + m2 + m
    NG = (J1 + J2 + J) // 2 + 4
    xg, wg = hermgauss(NG)
    C = np.zeros((m1, J1, m2, J2, m, J))
    for A in range(m):
        for a1 in range(m1):
            for q in range(-qrange, qrange + 1):
                k1 = a1 + m1 * q
                k2 = A - k1
                a2 = k2 % m2
                s1 = k1 / n1 - A / n
                s2 = k2 / n2 - A / n
                Cg = m1 * s1 * s1 + m2 * s2 * s2 - (m1 * s1 + m2 * s2) ** 2 / W
                if pi * Cg > cut:
                    continue
                t0 = -(m1 * s1 + m2 * s2) / W
                t = t0 + xg / np.sqrt(pi * W)
                h1 = (2 * m1) ** 0.25 * hermite_table(J1, np.sqrt(2 * pi * m1) * (t + s1))
                h2 = (2 * m2) ** 0.25 * hermite_table(J2, np.sqrt(2 * pi * m2) * (t + s2))
                h3 = (2 * m) ** 0.25 * hermite_table(J, np.sqrt(2 * pi * m) * t)
                fac = np.exp(-pi * Cg) / np.sqrt(pi * W)
                C[a1, :, a2, :, A, :] += fac * np.einsum('g,ig,jg,kg->ijk', wg, h1, h2, h3)
    return C

def evaluate(n, coeffs, z, qrange=60):
    """Value at z = x + i y (classical gauge) of the section sum_{a,j} coeffs[a, j] (a, j) of level n."""
    m = abs(n)
    J = coeffs.shape[1]
    x, y = z.real, z.imag
    val = 0j
    for a in range(m):
        for q in range(-qrange, qrange + 1):
            k = a + m * q
            t = y + k / n
            if pi * m * t * t > 80:
                continue
            ps = psi_table(J, m, t)
            val += np.exp(pi * n * y * y) * np.exp(2j * pi * k * x) * (coeffs[a] @ ps)
    return val

def dbar(n, J):
    """Matrix of del-bar on levels: (dbar u)_j' = sum_j D[j', j] u_j, coefficients of dz-bar."""
    D = np.zeros((J, J), dtype=complex)
    m = abs(n)
    for j in range(J):
        if n > 0 and j >= 1:
            D[j - 1, j] = 1j * sqrt(pi * m * j)
        if n < 0 and j + 1 < J:
            D[j + 1, j] = -1j * sqrt(pi * m * (j + 1))
    return D

def homotopy(n, J):
    """Matrix of h from (0,1)-forms to functions: h = dbar^{-1} on exact forms, 0 on harmonic forms."""
    H = np.zeros((J, J), dtype=complex)
    m = abs(n)
    for j in range(J):
        if n > 0 and j + 1 < J:
            H[j + 1, j] = -1j / sqrt(pi * m * (j + 1))
        if n < 0 and j >= 1:
            H[j - 1, j] = 1j / sqrt(pi * m * j)
    return H
