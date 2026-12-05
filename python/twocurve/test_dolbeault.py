import numpy as np
from model import Bundle
from dolbeault import *
rng = np.random.default_rng(1); J = 10
for N, c1, c2 in (([[8, 2], [2, 8]], (0, 0), (0.5, 0)), ([[-40, 2], [2, -36]], (0.5, 0.5), (0.5, 0.5)), ([[2, -2], [-2, -2]], (0, 0.5), (0, 0)), ([[-38, -2], [-2, -38]], (0, 0), (0, 0))):
    B = Bundle(N, c1, c2)
    for q in (0, 1, 2):
        f = {c: rng.normal(size=(B.det, J, J)) + 1j * rng.normal(size=(B.det, J, J)) for c in KEYS[q]}
        parts = []
        if q < 2: parts.append(hom(B, dbar(B, f, q), q + 1))
        if q > 0: parts.append(dbar(B, hom(B, f, q), q - 1))
        lhs = add(*parts); rhs = add(f, ip(B, f, q), coef=[1, -1])
        err = norm(low(add(lhs, rhs, coef=[1, -1]), J - 2)) / norm(f)
        e2 = norm(hom(B, hom(B, f, q), q - 1)) if q == 2 else 0.0
        e3 = norm(hom(B, ip(B, f, q), q)) if q > 0 else 0.0
        e4 = norm(ip(B, hom(B, f, q), q - 1)) if q > 0 else 0.0
        print(f'N={N} lam={np.round(B.lam,3)} q={q}: |Dh+hD-(1-ip)| {err:.1e}  |hh| {e2:.1e}  |hi p| {e3:.1e}  |p h| {e4:.1e}')
