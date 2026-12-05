"""Characters of the falls (harmonic (0,2)-forms in the kernel of the first differential) at n = k - k' = -7, which has
the residue of -19 modulo 4 (the characters of the local classes depend on n only through the fibre characters of
L^n at the fixed points, so modulo 4)."""
import numpy as np
from freq import T_matrix, chars, show
from fall import inv_kernel
from deck import CURVES, bundle, invariant_basis
from fastmap import harmonic_map_fast
import sys
for GR, GQ in [eval(a) for a in sys.argv[1:]] or ((1j, -1), (1j, 1), (-1j, 1), (1, -1), (1, 1)):
    n = -7; cm1 = {'L': n, GQ: -1}
    Em1 = bundle(cm1); E0a = bundle({'L': n})
    E0b = bundle({'L': n, GR: 1, GQ: -1}) if GR != GQ else bundle({'L': n})
    D0 = np.vstack([harmonic_map_fast(CURVES[GQ], Em1, E0a), harmonic_map_fast(CURVES[GR], Em1, E0b)])
    K = inv_kernel(D0, invariant_basis(Em1, cm1)[0])
    M, err = T_matrix(Em1, K, top=True, npts=max(12, 4 * K.shape[1]))
    print(show(f'falls Gamma({GR}) -> Gamma({GQ}), dim {K.shape[1]}', chars(M)), f' (fit {err:.0e})', flush=True)
