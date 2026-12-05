"""Singular-value gaps behind the ranks of the E1 differentials, on the cover, for the stamp case n = -19 and n = 19."""
import numpy as np, sys
from fastmap import harmonic_map_fast
from deck import CURVES, bundle
def maps(G, Gp, n):
    cm1 = {'L': n, Gp: -1}; c0a = {'L': n}; c0b = {'L': n, G: 1, Gp: -1} if G != Gp else {'L': n}; c1 = {'L': n, G: 1}
    Bm1, B0a, B0b, B1 = (bundle(c) for c in (cm1, c0a, c0b, c1))
    D0 = np.vstack([harmonic_map_fast(CURVES[Gp], Bm1, B0a), harmonic_map_fast(CURVES[G], Bm1, B0b)])
    D1 = np.hstack([-harmonic_map_fast(CURVES[G], B0a, B1), harmonic_map_fast(CURVES[Gp], B0b, B1)])
    return D0, D1
if __name__ == "__main__":
    for n, (G, Gp) in ((-19, (1, 1j)), (-19, (1, -1)), (19, (1, 1j))):
      D0, D1 = maps(G, Gp, n)
      for name, D, r in (('D0', D0, None), ('D1', D1, None)):
          s = np.linalg.svd(D, compute_uv=False); s = s / s[0]
          rk = int(np.sum(s > 1e-8))
          last = s[rk - 1]; nxt = s[rk] if rk < len(s) else 0.0
          print(f'n={n:4d} {G}->{Gp}: {name} {D.shape}, rank {rk}: smallest kept {last:.2e}, largest dropped {nxt:.1e}')
