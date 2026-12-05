import numpy as np
from math import pi
import theta1d as T1
from model import Bundle, Rank1, mul_rank1, evaluate
rng = np.random.default_rng(5)
cg4, _ = T1.fit(4, 0, 0, T1.g4); ch2, _ = T1.fit(2, .5, .5, T1.h2)
S = {1: Rank1(4, (1, 0), 0, 0, cg4), -1: Rank1(4, (0, 1), 0, 0, cg4),
     1j: Rank1(2, (1, 1), .5, .5, ch2), -1j: Rank1(2, (1, -1), .5, .5, ch2)}
def sval(z, xi):
    s = S[z]; return T1.eval_hol(s.d, s.g1, s.g2, s.c, s.v @ xi)
# zeros of each s_zeta on its curve: Gamma(zeta) = {z + zeta w = 0} with z = xi1 + i xi2, w = xi1 - i xi2
for zt in (1, -1, 1j, -1j):
    tau = complex(rng.uniform(), rng.uniform())
    # a point with z + zeta w = 0: z = tau, w = -tau/zeta  ->  xi1 = (z+w)/2, xi2 = (z-w)/(2i)
    z, w = tau, -tau / zt; xi = np.array([(z + w) / 2, (z - w) / 2j])
    print('s on Gamma(%s): %.1e   off it: %.2f' % (zt, abs(sval(zt, xi)), abs(sval(zt, xi + np.array([0.13, 0.31j])))))
# products: s_zeta * F for a random F in a positive bundle with characteristic, against pointwise products
for zt in (1, 1j, -1j):
    B1 = Bundle([[6, 0], [0, 6]], c1=(0.5, 0.5), c2=(0, 0.5))
    J1, Jo = 3, 14
    F = rng.normal(size=(B1.det, J1 * J1)) + 1j * rng.normal(size=(B1.det, J1 * J1))
    B, out = mul_rank1(S[zt], B1, F, Jo)
    errs = []
    for _ in range(3):
        xi = rng.uniform(0, 1, 2) + 1j * rng.uniform(0, 1, 2)
        lhs = evaluate(B, out, xi); rhs = sval(zt, xi) * evaluate(B1, F, xi)
        errs.append(abs(lhs - rhs) / abs(rhs))
    print('product s_%s * F (levels %d -> %d): bundle N=%s c1=%s c2=%s, relative errors' % (zt, J1, Jo, B.N.astype(int).tolist(), B.c1, B.c2), np.array(errs))
