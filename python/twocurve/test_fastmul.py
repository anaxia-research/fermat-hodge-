import numpy as np, time
from deck import bundle, CURVES
from mul2d import mul2d
from model import mul_rank1
from fastmul import mul2d_fast, mul_rank1_fast
rng = np.random.default_rng(9)
B1, B2 = bundle({'L': -5, 1j: -1}), bundle({'L': 3})
T1 = rng.normal(size=(B1.det, 9)) + 1j * rng.normal(size=(B1.det, 9)); T2 = rng.normal(size=(B2.det, 1)) + 0j
t0 = time.time(); _, a = mul2d(B1, T1, B2, T2, 6); t1 = time.time(); _, b = mul2d_fast(B1, T1, B2, T2, 6); t2 = time.time()
print('mul2d fast vs slow:', np.linalg.norm(a - b) / np.linalg.norm(a), f' times {t1-t0:.1f}s {t2-t1:.1f}s')
F = rng.normal(size=(B1.det, 16)) + 1j * rng.normal(size=(B1.det, 16))
for z in (1j, -1):
    t0 = time.time(); _, a = mul_rank1(CURVES[z], B1, F, 8); t1 = time.time(); _, b = mul_rank1_fast(CURVES[z], B1, F, 8); t2 = time.time()
    print(f'mul_rank1 s_{z} fast vs slow:', np.linalg.norm(a - b) / np.linalg.norm(a), f' times {t1-t0:.1f}s {t2-t1:.1f}s')
