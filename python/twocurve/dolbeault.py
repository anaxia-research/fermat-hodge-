"""Dolbeault complexes of the bundles of model.py, in the eigenframe zeta = R^T xi of each bundle, with the Kunneth
special deformation retraction h = h1 (x) 1 + i1 p1 (x) h2 (Proposition m:prop-surface(i)), for real eigenvalues.
A form of degree q is a dict of components, arrays [class, J, J] (levels j1, j2 along zeta1, zeta2):
   q = 0: {'00'};  q = 1: {'10' (d zeta1-bar), '01' (d zeta2-bar)};  q = 2: {'11' (d zeta1-bar ^ d zeta2-bar)}.
Since det R = 1, the (0,2) component is the same in every frame."""
import numpy as np
from math import pi, sqrt
from fastmul import mul_rank1_fast as mul_rank1

def ladder(lam, J):
    M = np.zeros((J, J), complex)
    for j in range(J):
        if lam > 0 and j >= 1: M[j - 1, j] = 1j * sqrt(pi * lam * j)
        if lam < 0 and j + 1 < J: M[j + 1, j] = -1j * sqrt(pi * abs(lam) * (j + 1))
    return M
def hom1(lam, J):
    H = np.zeros((J, J), complex)
    for j in range(J):
        if lam > 0 and j + 1 < J: H[j + 1, j] = -1j / sqrt(pi * lam * (j + 1))
        if lam < 0 and j >= 1: H[j - 1, j] = 1j / sqrt(pi * abs(lam) * j)
    return H
def ip1(lam, deg, J):
    P = np.zeros((J, J))
    if (lam > 0 and deg == 0) or (lam < 0 and deg == 1): P[0, 0] = 1
    return P
def on1(M, T): return np.einsum('kj,ajl->akl', M, T)
def on2(M, T): return np.einsum('lj,akj->akl', M, T)

KEYS = {0: ('00',), 1: ('10', '01'), 2: ('11',)}
def zero(B, J): return np.zeros((B.det, J, J), complex)
def zform(B, J, q): return {c: zero(B, J) for c in KEYS[q]}

def dbar(B, f, q):
    J = next(iter(f.values())).shape[1]; D1, D2 = ladder(B.lam[0], J), ladder(B.lam[1], J)
    if q == 0: return {'10': on1(D1, f['00']), '01': on2(D2, f['00'])}
    if q == 1: return {'11': -on2(D2, f['10']) + on1(D1, f['01'])}
    return None
def hom(B, f, q):
    """h: degree q -> q - 1 (Kunneth: h1 (x) 1 + i1 p1 (x) h2)."""
    J = next(iter(f.values())).shape[1]; l1, l2 = B.lam
    H1, H2 = hom1(l1, J), hom1(l2, J)
    if q == 1: return {'00': on1(H1, f['10']) + on2(H2, on1(ip1(l1, 0, J), f['01']))}
    if q == 2: return {'01': on1(H1, f['11']), '10': -on2(H2, on1(ip1(l1, 1, J), f['11']))}
    return None
def ip(B, f, q):
    J = next(iter(f.values())).shape[1]; l1, l2 = B.lam
    return {c: on2(ip1(l2, int(c[1]), J), on1(ip1(l1, int(c[0]), J), f[c])) for c in f}

def to_xi(B, f, q):
    if q != 1: return dict(f)
    R = B.R; return {'x1': R[0, 0] * f['10'] + R[0, 1] * f['01'], 'x2': R[1, 0] * f['10'] + R[1, 1] * f['01']}
def from_xi(B, g, q):
    if q != 1: return dict(g)
    R = B.R; return {'10': R[0, 0] * g['x1'] + R[1, 0] * g['x2'], '01': R[0, 1] * g['x1'] + R[1, 1] * g['x2']}

def mul_s(s, B, f, q, Jout):
    """s * f for a rank-one holomorphic section s; returns (B_out, form in the eigenframe of B_out)."""
    g = to_xi(B, f, q); out = {}; Bo = None
    for c, T in g.items():
        Bo, o = mul_rank1(s, B, T.reshape(B.det, -1), Jout)
        out[c] = o.reshape(Bo.det, Jout, Jout)
    return Bo, from_xi(Bo, out, q)

def add(*fs, coef=None):
    coef = coef or [1] * len(fs)
    return {c: sum(k * f[c] for k, f in zip(coef, fs)) for c in fs[0]}
def norm(f): return sqrt(sum(np.linalg.norm(v) ** 2 for v in f.values()))
def low(f, cut): return {c: v[:, :cut, :cut] for c, v in f.items()}
def trunc(f, J): return {c: v[:, :J, :J] for c, v in f.items()}
def pad(f, J):
    out = {}
    for c, v in f.items():
        w = np.zeros((v.shape[0], J, J), complex); w[:, :v.shape[1], :v.shape[2]] = v; out[c] = w
    return out
