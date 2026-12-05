"""Vectorised versions of mul2d.mul2d and model.mul_rank1 (same formulas): the candidate terms of each output class
are screened by their Gaussian factor in one numpy pass, and the surviving terms are integrated together."""
import numpy as np
from numpy.polynomial.hermite import hermgauss
from math import pi, sqrt
from itertools import product as iprod
from model import cbundle as Bundle, add_char

def _gh(NG):
    xg, wg = hermgauss(NG); X = np.array(list(iprod(xg, xg))).T; W = np.array([a * b for a, b in iprod(wg, wg)])
    return X, W

def mul2d_fast(B1, T1, B2, T2, Jout, win=4, cut=60.0):
    J1 = int(round(sqrt(T1.shape[1]))); J2 = int(round(sqrt(T2.shape[1])))
    B = Bundle(B1.N + B2.N, add_char(B1.c1, B2.c1), add_char(B1.c2, B2.c2))
    Q1, Q2, Q = B1.Q(), B2.Q(), B.Q(); Qt = Q1 + Q2 + Q; w, V = np.linalg.eigh(Qt); Qti = np.linalg.inv(Qt)
    X, W = _gh(J1 + J2 + Jout + 2); G = X.shape[1]
    sc = V @ (X / np.sqrt(pi * w)[:, None]); fac0 = 1.0 / (pi * sqrt(w[0] * w[1]))
    N2, N2i, N1i, Ni = B2.N, B2.Ni, B1.Ni, B.Ni
    live = [a for a in range(B2.det) if np.any(T2[a])]
    R2 = np.array([B2.reps[a] for a in live])                                  # (L, 2)
    Ms = np.array(list(iprod(range(-win, win + 1), repeat=2)), float)          # (M, 2)
    out = np.zeros((B.det, Jout * Jout), complex)
    for A, K in enumerate(B.reps):
        NiK = Ni @ K
        m0 = np.round((N2i @ ((N2 @ NiK)[:, None] - R2.T)).T)                 # (L, 2)
        k2 = R2[:, None, :] + ((m0[:, None, :] + Ms[None, :, :]) @ N2.T)       # (L, M, 2)
        k2 = k2.reshape(-1, 2); a2s = np.repeat(np.array(live), len(Ms))
        k1 = K[None, :] - k2
        s1 = k1 @ N1i.T - NiK; s2 = k2 @ N2i.T - NiK
        b = s1 @ Q1.T + s2 @ Q2.T
        Cg = np.einsum('ni,ij,nj->n', s1, Q1, s1) + np.einsum('ni,ij,nj->n', s2, Q2, s2) - np.einsum('ni,ij,nj->n', b, Qti, b)
        keep = np.nonzero(pi * Cg <= cut)[0]
        if len(keep) == 0: continue
        k1, k2, s1, s2, b, Cg, a2s = k1[keep], k2[keep], s1[keep], s2[keep], b[keep], Cg[keep], a2s[keep]
        S = len(keep)
        t = (-(b @ Qti.T))[:, :, None] + sc[None, :, :]                      # (S, 2, G)
        tt = t.transpose(1, 0, 2).reshape(2, -1)
        p1 = B1.poly(J1, tt + np.repeat(s1.T, G, axis=1)).reshape(J1 * J1, S, G)
        p2 = B2.poly(J2, tt + np.repeat(s2.T, G, axis=1)).reshape(J2 * J2, S, G)
        p3 = B.poly(Jout, tt).reshape(Jout * Jout, S, G)
        a1s = B1.cls_many(k1)
        v1 = np.einsum('si,isg->sg', T1[a1s], p1); v2 = np.einsum('si,isg->sg', T2[a2s], p2)
        ph = np.exp(-2j * pi * (k1 @ N1i.T @ B1.c2 + k2 @ N2i.T @ B2.c2 - B.c2 @ NiK))
        coef = ph * fac0 * np.exp(-pi * Cg)
        out[A] = np.einsum('ksg,g,s,sg->k', p3, W, coef, v1 * v2, optimize=True)
    return B, out

def mul_rank1_fast(s, B1, T, Jout, kwin=6, cut=60.0):
    J1 = int(round(sqrt(T.shape[1])))
    B = Bundle(B1.N + s.N, add_char(B1.c1, s.c1), add_char(B1.c2, s.c2))
    Q1, Q = B1.Q(), B.Q(); v, d = s.v, s.d
    Qt = d * np.outer(v, v) + Q1 + Q; w, V = np.linalg.eigh(Qt); Qti = np.linalg.inv(Qt)
    X, W = _gh(J1 + Jout + 3); G = X.shape[1]
    sc = V @ (X / np.sqrt(pi * w)[:, None]); fac0 = 1.0 / (pi * sqrt(w[0] * w[1])); p0 = (2 * d) ** 0.25
    out = np.zeros((B.det, Jout * Jout), complex)
    for A, K in enumerate(B.reps):
        NiK = B.Ni @ K; k0 = d * (v @ NiK)
        kk = np.arange(int(np.floor(k0 - s.g1)) - kwin * d, int(np.ceil(k0 - s.g1)) + kwin * d + 1)
        k = s.g1 + kk; bidx = np.round(k - s.g1).astype(int) % d
        nz = s.c[bidx] != 0; k, bidx = k[nz], bidx[nz]
        Kp = K[None, :] - k[:, None] * v[None, :]
        sig1 = k / d - v @ NiK; sig2 = Kp @ B1.Ni.T - NiK
        bl = d * sig1[:, None] * v[None, :] + sig2 @ Q1.T
        Cg = d * sig1 ** 2 + np.einsum('ni,ij,nj->n', sig2, Q1, sig2) - np.einsum('ni,ij,nj->n', bl, Qti, bl)
        keep = np.nonzero(pi * Cg <= cut)[0]
        if len(keep) == 0: continue
        k, bidx, Kp, sig2, bl, Cg = k[keep], bidx[keep], Kp[keep], sig2[keep], bl[keep], Cg[keep]
        S = len(keep)
        t = (-(bl @ Qti.T))[:, :, None] + sc[None, :, :]; tt = t.transpose(1, 0, 2).reshape(2, -1)
        p1 = B1.poly(J1, tt + np.repeat(sig2.T, G, axis=1)).reshape(J1 * J1, S, G)
        p3 = B.poly(Jout, tt).reshape(Jout * Jout, S, G)
        aps = B1.cls_many(Kp)
        v1 = np.einsum('si,isg->sg', T[aps], p1)
        ph = np.exp(-2j * pi * (s.g2 * k / d + Kp @ B1.Ni.T @ B1.c2 - B.c2 @ NiK))
        coef = ph * s.c[bidx] * p0 * fac0 * np.exp(-pi * Cg)
        out[A] = np.einsum('ksg,g,s,sg->k', p3, W, coef, v1, optimize=True)
    return B, out
