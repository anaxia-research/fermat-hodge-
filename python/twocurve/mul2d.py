"""Product of sections of two bundles of model.py (characteristics included):  F1 (B1, T1[class, J1*J1]) times
F2 (B2, T2[class, J2*J2]) in B = (N1 + N2, c1 + c1', c2 + c2'), truncated to Jout levels. Mode K = k1 + k2, summed over
k2 = r2 + N2 m (r2 a representative of B2) near the centre of the Gaussian; one Gauss-Hermite rule per term."""
import numpy as np
from numpy.polynomial.hermite import hermgauss
from math import pi, sqrt
from itertools import product as iprod
from model import Bundle, add_char

def mul2d(B1, T1, B2, T2, Jout, win=4, cut=60.0):
    J1 = int(round(sqrt(T1.shape[1]))); J2 = int(round(sqrt(T2.shape[1])))
    B = Bundle(B1.N + B2.N, add_char(B1.c1, B2.c1), add_char(B1.c2, B2.c2))
    Q1, Q2, Q = B1.Q(), B2.Q(), B.Q(); Qt = Q1 + Q2 + Q; w, V = np.linalg.eigh(Qt); Qti = np.linalg.inv(Qt)
    NG = J1 + J2 + Jout + 2
    xg, wg = hermgauss(NG); X = np.array(list(iprod(xg, xg))).T; W = np.array([a * b for a, b in iprod(wg, wg)])
    sc = V @ (X / np.sqrt(pi * w)[:, None]); fac0 = 1.0 / (pi * sqrt(w[0] * w[1]))
    out = np.zeros((B.det, Jout * Jout), complex)
    N2 = B2.N; N2i = B2.Ni
    for A, K in enumerate(B.reps):
        NiK = B.Ni @ K
        for a2, r2 in enumerate(B2.reps):
            if not np.any(T2[a2]): continue
            m0 = np.round(N2i @ (N2 @ NiK - r2)).astype(int)          # k2 near N2 N^{-1} K
            for m in iprod(range(-win, win + 1), repeat=2):
                k2 = r2 + N2 @ (m0 + np.array(m)); k1 = K - k2
                s1 = B1.Ni @ k1 - NiK; s2 = N2i @ k2 - NiK
                b = Q1 @ s1 + Q2 @ s2
                Cg = s1 @ Q1 @ s1 + s2 @ Q2 @ s2 - b @ Qti @ b
                if pi * Cg > cut: continue
                a1 = B1.cls(k1)
                t = (-Qti @ b)[:, None] + sc
                ph = np.exp(-2j * pi * (B1.c2 @ B1.Ni @ k1 + B2.c2 @ N2i @ k2 - B.c2 @ NiK))
                v1 = T1[a1] @ B1.poly(J1, t + s1[:, None]); v2 = T2[a2] @ B2.poly(J2, t + s2[:, None])
                out[A] += ph * fac0 * np.exp(-pi * Cg) * (B.poly(Jout, t) @ (W * v1 * v2))
    return B, out
