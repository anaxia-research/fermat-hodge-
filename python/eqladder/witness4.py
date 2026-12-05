"""Exact witnesses (CP-SAT) for the six order-four subgroups of G[2] of the forms <g_a, g_b> and <g_a g_b, g_c>,
each verified independently from the sector multiplicities."""
import numpy as np, itertools, json
import exact2 as e2
from verify_witnesses import check, XI
from ortools.sat.python import cp_model
tw = list(itertools.product((0, 2), repeat=3))
res = json.load(open('witnesses.json'))
for b in itertools.product((0, 1), repeat=3):
    if b == (0, 0, 0) or b == (1, 1, 1): continue
    H = [g for g in tw if sum((x // 2) * bb for x, bb in zip(g, b)) % 2 == 0]
    model, bits, chi, UH = e2.build(H)
    s = cp_model.CpSolver(); s.parameters.max_time_in_seconds = 600; s.parameters.num_workers = 2
    st = s.Solve(model)
    name = f'G[2] cap {b}-perp'
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        kap = np.array([[s.Value(bits[i][cc]) for cc in range(3)] for i in range(e2.n)])
        q = lambda x, b=b: min(tuple(t % 2 for t in x), tuple((t % 2 + bb) % 2 for t, bb in zip(x, b)))
        ok, tot = check(kap, q); res[name] = bool(ok); np.save(f'witness_{name.replace(" ", "_")}.npy', kap)
        print(name, s.StatusName(st), f'{s.WallTime():.0f}s', 'verified' if ok else 'FAILED CHECK', flush=True)
    else:
        print(name, s.StatusName(st), flush=True)
json.dump(res, open('witnesses.json', 'w'), indent=1); print(res)
