"""Validation of parabolic.par_form against Prop. prop:cycliccovers(ii) of the paper:
cyclic covers of order 6 of P^1 with eight branch points of Weil type (3,3) over Q(sqrt(-3))
are non-split exactly when r' = #{j : 3 does not divide c_j} is odd.  All data up to order."""
import sys, os, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from qfield import K
from fractions import Fraction as Fr
import parabolic as P
K.D = 3
z6 = K(Fr(1, 2), Fr(1, 2))
def zpow(c):
    z = K(1)
    for _ in range(c % 6): z = z * z6
    return z
cnt = ok = 0
for cs in itertools.combinations_with_replacement(range(1, 6), 8):
    if sum(cs) != 24: continue          # sum of exponents 24 <=> Hodge numbers (3,3)
    res = P.par_form([((zpow(c),),) for c in cs], ((K(1),),))
    rp = sum(1 for c in cs if c % 3)
    ns = not P.is_norm(-res['det'], 3)
    good = (ns == (rp % 2 == 1)) and res['sig'] == (3, 3) and res['dim'] == 6
    cnt += 1; ok += good
    if not good: print(cs, "r'=", rp, res, "MISMATCH")
print("cyclic order-6 data with eight points and sum 24:", cnt, "agree with Prop. cycliccovers(ii):", ok)
