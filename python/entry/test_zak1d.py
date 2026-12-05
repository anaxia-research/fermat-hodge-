import numpy as np, sys
from math import pi, sqrt
import os as _os; _H = _os.path.dirname(_os.path.abspath(__file__)); sys.path.insert(0, _os.path.join(_H, '..', 'twocurve'))
from zak1d import *
rng = np.random.default_rng(1)
def rpt(): return complex(rng.uniform(0, 1), rng.uniform(0, 1))
# 1. holomorphic table against pointwise products
M = hol_table(6, 30); a = rng.normal(size=6) + 1j * rng.normal(size=6); b = rng.normal(size=30) + 1j * rng.normal(size=30)
ab = np.einsum('i,j,ijk->k', a, b, M); v = rpt()
print('1. hol table 6x30:', abs(eval_level(36, ab, v) - eval_level(6, a, v) * eval_level(30, b, v)) / abs(eval_level(36, ab, v)))
# 2. GSec products: hol x ground (degrees 36, -32) vs pointwise; and hol x hol = table
S1 = level_sec(36, rng.normal(size=36) + 1j * rng.normal(size=36)); S2 = level_sec(-32, rng.normal(size=32) + 1j * rng.normal(size=32))
P = mul(S1, S2)
def ev(S, v): return eval_profiles(S.d, S.profile, v)
for _ in range(2):
    v = rpt(); print('2. product 36 x (-32) pointwise rel err:', abs(ev(P, v) - ev(S1, v) * ev(S2, v)) / abs(ev(P, v)))
S3 = level_sec(6, a); S4 = level_sec(30, b); P2 = mul(S3, S4)
print('   hol x hol psi0 coefficients vs table:', np.linalg.norm(psi0_coef(P2) - ab) / np.linalg.norm(ab))
# 3. h_pos and h_neg: D h F = F (- pF), by finite differences
tg = np.arange(-9, 9 + 1e-12, 1 / 512); dt = 1 / 512
def D(g, d): return 0.5j * (np.gradient(g, dt, edge_order=2) + 2 * pi * d * tg * g)
F = mul(level_sec(36, rng.normal(size=36)), level_sec(-32, rng.normal(size=32)))      # degree 4 form
G = h_pos(F, tg, (tg, dt))
err = max(np.max(np.abs(D(G[c], 4) - F.profile(c, tg))) / np.max(np.abs(F.profile(c, tg))) for c in F.terms)
orth = max(abs(np.sum(G[c] * psi(0, 4, tg)) * dt) for c in G)
print('3. h_pos (d=4): |D h F - F|/|F| = %.1e, <h F, psi0> = %.1e' % (err, orth))
F2 = mul(level_sec(6, rng.normal(size=6)), level_sec(-38, rng.normal(size=38)))     # degree -32 form
tl = np.arange(-3, 3 + 1e-12, 1 / 2048); dl = 1 / 2048
G2 = h_neg(F2, tl); p = psi0_coef(F2)
err = 0
for c in F2.terms:
    g = G2[c]; Dg = 0.5j * (np.gradient(g, dl, edge_order=2) + 2 * pi * (-32) * tl * g)
    rhs = F2.profile(c, tl) - p[c] * psi(0, 32, tl)
    err = max(err, np.max(np.abs(Dg - rhs)) / np.max(np.abs(F2.profile(c, tl))))
print('   h_neg (d=-32): |D h F - (F - pF)|/|F| = %.1e   max|g| at edges %.1e' % (err, max(np.max(np.abs(G2[c][[0, -1]])) for c in G2)))
F3 = mul(level_sec(38, rng.normal(size=38)), level_sec(-42, rng.normal(size=42)))    # degree -4 form
G3 = h_neg(F3, tg); p3 = psi0_coef(F3); err = 0
for c in F3.terms:
    g = G3[c]; Dg = D(g, -4); rhs = F3.profile(c, tg) - p3[c] * psi(0, 4, tg)
    err = max(err, np.max(np.abs(Dg - rhs)) / np.max(np.abs(F3.profile(c, tg))))
print('   h_neg (d=-4): rel err %.1e' % err)
# 4. mean over the torus of a product of degrees -4 and 4: profile formula vs 2D quadrature
A = mul(level_sec(38, rng.normal(size=38)), level_sec(-42, rng.normal(size=42)))     # degree -4
Bs = level_sec(4, rng.normal(size=4) + 1j * rng.normal(size=4))
form = sum(np.sum(A.profile(c, tg) * Bs.profile((-c) % 4, tg)) * dt for c in range(4))
N = 80; xs = (np.arange(N) + 0.5) / N; tot = 0
for x in xs:
    for e in xs:
        v = complex(x, e); tot += ev(A, v) * ev(Bs, v)      # holomorphic gauges: e^{-4 pi e^2} e^{4 pi e^2} = 1
print('4. mean formula vs quadrature:', abs(form - tot / N ** 2) / abs(form))
# 5. 1D translations against deck.deck_matrix on L^3 = (6,6)
import deck
B = deck.bundle({'L': 3}); r = 6
for lam in (deck.L1, deck.L2):
    M2 = deck.deck_matrix(B, 1.0, lam)
    T1 = trans1(6, lam[0].real, lam[0].imag); T2 = trans1(6, lam[1].real, lam[1].imag)
    idx = [ (int(round(K[0])) % 6) * 6 + int(round(K[1])) % 6 for K in B.reps]
    Mp = np.kron(T1, T2)[np.ix_(idx, idx)]
    print('5. deck: product of 1D translations vs deck_matrix:', np.linalg.norm(Mp - M2))
