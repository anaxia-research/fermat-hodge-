"""Checks of the degree-0 part of curve1d.py."""
import sys, numpy as np, time
import os; _H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(_H, '..', 'entry')); sys.path.insert(0, _H)
import zak1d as Z, curve1d as C
rng = np.random.default_rng(2); res = {}; t0 = time.time()
grid = lambda S: {c: S.profile(c, C.T) for c in S.terms}
# 1. dbar h = 1 - p on a random smooth flat function
F = (rng.normal(size=C._DB.shape) + 1j * rng.normal(size=C._DB.shape)) * np.exp(-0.05 * (C.KS ** 2 + C.NS ** 2))
res['flat: dbar h F - (F - pF)'] = np.linalg.norm(C.flat_dbar(C.flat_h(F)) - (F - C.flat_p(F))) / np.linalg.norm(F)
# 2. section(d) x section(-d) -> flat: values against the pointwise product, mean against zak1d
for d in (4, 6):
    A = Z.add_secs(Z.level_sec(d, rng.normal(size=d) + 1j * rng.normal(size=d)), Z.level_sec(d, rng.normal(size=d), level=1))
    B = Z.conj_sec(Z.level_sec(d, rng.normal(size=d) + 1j * rng.normal(size=d)))      # degree -d
    Fp = C.mul_sec_sec_flat(d, grid(A), grid(B))
    pts = [complex(*rng.uniform(0, 1, 2)) for _ in range(6)]
    # holomorphic gauges multiply to a function: (e^{pi d eta^2} w)(e^{-pi d eta^2} w') -> plain product of gauge values
    errs = [abs(C.eval_flat(Fp, z) - C.eval_sec(d, grid(A), z) * C.eval_sec(-d, grid(B), z)) / max(abs(C.eval_flat(Fp, z)), 1e-12) for z in pts]
    res['sec(%d) x sec(-%d) -> flat, pointwise' % (d, d)] = max(errs)
    mean_z = sum(np.sum(A.profile(c, C.T) * B.profile((-c) % d, C.T)) * C.DT for c in A.terms if (-c) % d in B.terms)
    res['sec(%d) x sec(-%d) -> flat, mean vs zak1d formula' % (d, d)] = abs(Fp[C.KM, C.NM] - mean_z) / abs(mean_z)
# 3. flat x section(d) -> section(d), pointwise
Fs = np.zeros(C._DB.shape, complex)
for (K, n, a) in ((0, 0, 1.0), (1, 0, 0.5), (-1, 2, 0.3j), (2, -1, 0.2)): Fs[K + C.KM, n + C.NM] = a
for d in (4, -6):
    S = grid(Z.level_sec(d, rng.normal(size=abs(d)) + 1j * rng.normal(size=abs(d))))
    P = C.mul_flat_sec(Fs, d, S)
    pts = [complex(*rng.uniform(0, 1, 2)) for _ in range(6)]
    errs = [abs(C.eval_sec(d, P, z) - C.eval_flat(Fs, z) * C.eval_sec(d, S, z)) / max(abs(C.eval_sec(d, P, z)), 1e-12) for z in pts]
    res['flat x sec(%d), pointwise' % d] = max(errs)
for k, v in res.items(): print('%-52s %.2e' % (k, v))
print('time %.1fs' % (time.time() - t0))
import json; json.dump({k: float(v) for k, v in res.items()}, open('test_flat.json', 'w'), indent=1)
