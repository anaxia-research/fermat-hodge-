"""The exact 2-torsion model of exact2.py with valid implied constraints: the gauge fixes the twist of L^0; the line
twists lie among the 1312 configurations of step 2; chi_iota = 322 (forced by its window); every chi_g in its window."""
import numpy as np, itertools, pickle, sys, time
from ortools.sat.python import cp_model
import exact2 as e2
tw = list(itertools.product((0, 2), repeat=3))
model, b, chi, UH = e2.build(tw, gauge=32)
D2 = pickle.load(open('joint_step2.pkl', 'rb'))
lb = [b[i][c] for i in range(33, 40) for c in range(3)]
tuples = D2['bits'][:, 1:, :].reshape(len(D2['bits']), -1).tolist()
model.AddAllowedAssignments(lb, tuples)
model.Add(chi[(2, 2, 2)] == 322)
for g, v in chi.items():
    u = {1: 12, 2: -4, 3: 252}[sum(1 for x in g if x)]
    model.Add(v >= u - 94); model.Add(v <= u + 94)
s = cp_model.CpSolver(); s.parameters.max_time_in_seconds = float(sys.argv[1]); s.parameters.num_workers = 2
s.parameters.log_search_progress = False
st = s.Solve(model)
print('pruned exact 2-torsion model:', s.StatusName(st), f'({s.WallTime():.0f}s)', flush=True)
if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
    bits = np.array([[s.Value(b[i][c]) for c in range(3)] for i in range(e2.n)]); np.save('bits_tw.npy', bits)
    print('chi_g', {g: s.Value(v) for g, v in chi.items()})
