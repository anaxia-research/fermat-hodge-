import numpy as np
from model import evaluate
from deck import bundle
from mul2d import mul2d
rng = np.random.default_rng(4)
for c1, c2, J1, J2 in (({'L': -5, -1: -1}, {'L': 3}, 1, 1), ({'L': -5, 1j: -1}, {'L': 3}, 3, 1), ({'L': 2, 1j: 1}, {'L': 1, -1j: 1}, 2, 2)):
    B1, B2 = bundle(c1), bundle(c2)
    T1 = rng.normal(size=(B1.det, J1 * J1)) + 1j * rng.normal(size=(B1.det, J1 * J1))
    T2 = rng.normal(size=(B2.det, J2 * J2)) + 1j * rng.normal(size=(B2.det, J2 * J2))
    B, out = mul2d(B1, T1, B2, T2, 24)
    errs = []
    for _ in range(3):
        xi = rng.uniform(0, 1, 2) + 1j * rng.uniform(0, 1, 2)
        lhs = evaluate(B, out, xi); rhs = evaluate(B1, T1, xi) * evaluate(B2, T2, xi)
        errs.append(abs(lhs - rhs) / abs(rhs))
    print(f'{c1} x {c2}: lam {np.round(B1.lam,2)} x {np.round(B2.lam,2)} -> {np.round(B.lam,2)} c1 {B.c1} c2 {B.c2}; relative errors', np.array(errs))
