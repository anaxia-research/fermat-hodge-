import numpy as np
from gaps import maps
pairs = [(1, 1), (1, -1), (1, 1j), (1, -1j), (1j, -1), (-1j, 1j), (1j, 1)]
kept, dropped = 1.0, 0.0
for n in (3, -5, 19, -19):
    for G, Gp in pairs:
        for D in maps(G, Gp, n):
            s = np.linalg.svd(D, compute_uv=False); s = s / s[0]; rk = int(np.sum(s > 1e-8))
            kept = min(kept, s[rk - 1]); dropped = max(dropped, s[rk] if rk < len(s) else 0.0)
        print(n, G, Gp, f'min kept so far {kept:.3e}, max dropped so far {dropped:.1e}', flush=True)
print(f'ALL: smallest kept {kept:.3e}, largest dropped {dropped:.1e}')
