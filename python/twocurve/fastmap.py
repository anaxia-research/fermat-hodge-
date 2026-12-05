"""Closed form of the harmonic part of s * (ground state), for the E1 page: one Gaussian integral per (output class, s-mode).
M[A, a'] = sum_k phase * c_b * (2d)^{1/4} * n(B1) * n(B) * exp(-pi C) / sqrt(det Qt),  n(B) = (4 |lam1 lam2|)^{1/4}."""
import numpy as np
from math import pi, sqrt
from model import Bundle, add_char

def harmonic_map_fast(s, B1, Bout, kwin=6, cut=60.0):
    B = Bout
    assert np.allclose(B.N, B1.N + s.N)
    Q1, Q = B1.Q(), B.Q(); v, d = s.v, s.d
    Qt = d * np.outer(v, v) + Q1 + Q; Qti = np.linalg.inv(Qt); sq = sqrt(np.linalg.det(Qt))
    nrm = (2 * d) ** 0.25 * (4 * abs(B1.lam[0] * B1.lam[1])) ** 0.25 * (4 * abs(B.lam[0] * B.lam[1])) ** 0.25 / sq
    M = np.zeros((B.det, B1.det), complex)
    for A, K in enumerate(B.reps):
        NiK = B.Ni @ K; k0 = d * (v @ NiK)
        for kk in range(int(np.floor(k0 - s.g1)) - kwin * d, int(np.ceil(k0 - s.g1)) + kwin * d + 1):
            k = s.g1 + kk; b = int(round(k - s.g1)) % d
            if s.c[b] == 0: continue
            Kp = K - k * v; ap = B1.cls(Kp)
            sig1 = k / d - v @ NiK; sig2 = B1.Ni @ Kp - NiK
            bl = d * sig1 * v + Q1 @ sig2
            Cg = d * sig1 ** 2 + sig2 @ Q1 @ sig2 - bl @ Qti @ bl
            if pi * Cg > cut: continue
            ph = np.exp(-2j * pi * (s.g2 * k / d + B1.c2 @ B1.Ni @ Kp - B.c2 @ NiK))
            M[A, ap] += ph * s.c[b] * nrm * np.exp(-pi * Cg)
    return M
