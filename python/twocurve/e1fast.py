import numpy as np, sys, time
import e1
from fastmap import harmonic_map_fast
e1.harmonic_map = lambda s, Bin, Bout: harmonic_map_fast(s, Bin, Bout)
if __name__ == '__main__':
    pairs = [(1, 1), (1, -1), (1, 1j), (1, -1j), (1j, -1), (-1j, 1j), (1j, 1)]
    ns = [int(x) for x in sys.argv[1:]]
    for n in ns:
        for G, Gp in pairs:
            t0 = time.time(); r = e1.complex_dims(G, Gp, n)
            print(f'n={n:4d}  {str(G):>5}->{str(Gp):<5} q={r["q"]}  sizes {r["sizes"]}  |D1 D0| {r["D1D0"]:.0e}  '
                  f'cover {tuple(int(x) for x in r["cover"])}  on B {tuple(int(x) for x in r["B"])}  (leak {r["leak"]:.0e}, {time.time()-t0:.0f}s)', flush=True)
