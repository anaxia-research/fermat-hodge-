"""Step 4: exact CSP on the key level.  Each family picks one of its realisable key vectors; the line twists pick one
of the surviving configurations; for every involution g the summed key must be one for which some threefold
configuration puts chi_g in its window, for that line configuration.  INFEASIBLE proves that no twists of the forty
pieces meet the 2-torsion sector bounds (a necessary condition), hence none meets the bounds of G."""
import numpy as np, itertools, pickle, sys
from ortools.sat.python import cp_model
T = pickle.load(open('joint_tables.pkl', 'rb')); D2 = pickle.load(open('joint_step2.pkl', 'rb')); D3 = pickle.load(open('joint_step3.pkl', 'rb'))
tw = [g for g in itertools.product((0, 2), repeat=3) if g != (0, 0, 0)]
rs = [T[g]['keys'].shape[1] for g in tw]; offs = np.cumsum([0] + rs)
model = cp_model.CpModel()
nL = len(D2['idx'])
Lvar = model.NewIntVar(0, nL - 1, 'L')
sums = {g: [0] * rs[a] for a, g in enumerate(tw)}
for f, V in D3['vecs'].items():
    V = V.astype(np.int64)
    # per g: distinct projections -> index
    idxv = []; tabs = []
    for a, g in enumerate(tw):
        P = V[:, offs[a]:offs[a + 1]]
        Pu, inv = np.unique(P, axis=0, return_inverse=True)
        tabs.append((Pu, inv.ravel())); idxv.append(model.NewIntVar(0, len(Pu) - 1, f'{f}{g}'))
    tuples = np.unique(np.stack([t[1] for t in tabs], 1), axis=0)
    model.AddAllowedAssignments(idxv, tuples.tolist())
    for a, g in enumerate(tw):
        Pu = tabs[a][0]
        for d in range(rs[a]):
            z = model.NewIntVar(int(Pu[:, d].min()), int(Pu[:, d].max()), '')
            model.AddElement(idxv[a], Pu[:, d].tolist(), z)
            sums[g][d] = sums[g][d] + z
for a, g in enumerate(tw):
    keys = T[g]['keys']; A = D2['allowed'][g]                     # (nL, K)
    sv = []
    for d in range(rs[a]):
        v = model.NewIntVar(int(keys[:, d].min()) - 100, int(keys[:, d].max()) + 100, ''); model.Add(v == sums[g][d]); sv.append(v)
    li, ki = np.nonzero(A)
    tuples = np.concatenate([li[:, None], keys[ki]], 1)
    model.AddAllowedAssignments([Lvar] + sv, tuples.tolist())
s = cp_model.CpSolver(); s.parameters.max_time_in_seconds = float(sys.argv[1]) if len(sys.argv) > 1 else 600; s.parameters.num_workers = 2
st = s.Solve(model)
print('key-level CSP:', s.StatusName(st), f'({s.WallTime():.1f}s)')
if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
    print('line configuration index', s.Value(Lvar), 'bits', D2['bits'][s.Value(Lvar)].tolist())
