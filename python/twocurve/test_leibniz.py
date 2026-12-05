import numpy as np
from model import Bundle
from deck import CURVES, bundle
from dolbeault import *
rng = np.random.default_rng(2)
for (G, coef) in ((1j, {'L': -3, -1: -1}), (-1, {'L': -3, 1j: -1}), (1j, {'L': 3, 1: -1})):
    B = bundle(coef); J1, Jo = 6, 22
    for q in (0, 1):
        f = {c: np.zeros((B.det, J1, J1), complex) for c in KEYS[q]}
        for c in f: f[c][:, :4, :4] = rng.normal(size=(B.det, 4, 4)) + 1j * rng.normal(size=(B.det, 4, 4))
        Bo, sf = mul_s(CURVES[G], B, f, q, Jo)
        lhs = dbar(Bo, sf, q)                                   # dbar(s f)
        Bo2, rhs = mul_s(CURVES[G], B, pad(dbar(B, f, q), J1), q + 1, Jo)   # s dbar f
        err = norm(low(add(lhs, rhs, coef=[1, -1]), 14)) / norm(low(rhs, 14))
        print(f's_{G} on {coef} lam {np.round(B.lam,2)} -> lam {np.round(Bo.lam,2)}, q={q}: |dbar(s f) - s dbar f| / |s dbar f| (levels < 14) = {err:.1e}')
