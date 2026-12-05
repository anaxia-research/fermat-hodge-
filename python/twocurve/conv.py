"""Convergence in the number of Landau levels J of the innermost edge h'(fall . exit), levels < 6."""
import numpy as np, sys
from fall import run
GR, GQ, k, kp = 1j, -1, -1, 4
vals = {}
for J in [int(x) for x in sys.argv[1:]]:
    res, out = run(GR, GQ, k, kp, J)
    a, b = out['hx_low'][0]
    vals[J] = np.concatenate([a['10'].ravel(), a['01'].ravel(), b['00'].ravel()])
    print(f'J={J}: residuals {np.array2string(res["residuals (fall closed: E0, E1; x closed; D h x = x - i p x)"], precision=2)}, |h x| (levels<6) = {np.linalg.norm(vals[J]):.10f}', flush=True)
Js = sorted(vals); ref = vals[Js[-1]]
for J in Js[:-1]:
    print(f'  |hx(J={J}) - hx(J={Js[-1]})| / |hx| = {np.linalg.norm(vals[J] - ref) / np.linalg.norm(ref):.2e}')
