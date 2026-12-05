import numpy as np, sys, time
from fall import run
for GR, GQ, name in ((1j, -1, 'surface 3: R = i, Q = -1'), (1j, 1, 'surface 2: R = i, Q = 1')):
    t0 = time.time()
    res, out = run(GR, GQ, -1, 18, 8)
    print(name, flush=True)
    for key, v in res.items(): print(f'  {key}: {np.array2string(np.asarray(v), precision=3) if isinstance(v, np.ndarray) else v}', flush=True)
    a, b = out['hx_low'][0]
    np.save(f'stamp_hx_{name[8]}.npy', np.concatenate([a['10'].ravel(), a['01'].ravel(), b['00'].ravel()]))
    np.save(f'stamp_m2_{name[8]}.npy', np.array(out['m2']))
