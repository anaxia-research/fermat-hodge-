"""Exact decision of the eight G[2] sector bounds for the chi = -114 target, over all twists modulo 2.
Coordinates: for each involution g (support S) and family F, the Walsh coefficients W_F^S(nu), nu containing S,
of w_i = (-1)^{S.k_i} over the eight threefolds of F.  chi_g is an exact integer quadratic form in these (sparse,
see walsh_basis.py) plus a line part; the line twists range over the 1312 configurations of joint_step2.py, taken up
to the permutations of the three surfaces.  All implied constraints added are consequences of the bounds."""
import numpy as np, itertools, pickle, sys, json, time
from fractions import Fraction
from ortools.sat.python import cp_model
from walsh_basis import walsh_form, fam_of, sig_of, nus, fams, H
from target_sectors import pieces
X = np.load('chi_g_pairs.npy')
D2 = pickle.load(open('joint_step2.pkl', 'rb'))
tw = [g for g in itertools.product((0, 2), repeat=3) if g != (0, 0, 0)]
Ug = {1: 12, 2: -4, 3: 252}
def canon(bits):
    return min(tuple(bits[:, list(p)].ravel()) for p in itertools.permutations(range(3)))
reps = {}
for j, bits in enumerate(D2['bits']): reps.setdefault(canon(bits), j)
Ls = sorted(reps.values()); NL = len(Ls)
def build(line_subset=None, extra=True):
    Lsub = Ls if line_subset is None else line_subset
    model = cp_model.CpModel()
    b = [[model.NewBoolVar(f'b{i}_{c}') for c in range(3)] for i in range(32)]
    Lv = model.NewIntVar(0, len(Lsub) - 1, 'L')
    chi = {}
    for g in tw:
        S = [c for c in range(3) if g[c]]
        par = []
        for i in range(32):
            if len(S) == 1: par.append(b[i][S[0]])
            else:
                p = model.NewBoolVar(''); model.AddBoolXOr([b[i][c] for c in S] + [p.Not()]); par.append(p)
        M, B, C = walsh_form(g)
        Mi = np.round(M * 64).astype(np.int64); assert np.allclose(Mi, M * 64)   # entries of M times 64
        used = sorted(set(p for p in range(32) for q in range(32) if Mi[p, q] or Mi[q, p]) | set(p for p in range(32) if np.abs(B[p]).max() > 1e-9))
        W = {}
        for p in used:
            F, a = divmod(p, 8); nu = nus[a]
            terms = [((-1) ** sum(x * y for x, y in zip(nu, sig_of[i])), i) for i in range(32) if fam_of[i] == F]
            v = model.NewIntVar(-8, 8, ''); model.Add(v == sum(sg * (1 - 2 * par[i]) for sg, i in terms)); W[p] = v
        lin = []
        # quadratic part: chi = sum_{p,q} M[p,q] W_p W_q = (1/64) sum Mi
        for p in used:
            for q in used:
                if q < p: continue
                coef = Mi[p, q] * (1 if p == q else 2)
                if coef == 0: continue
                if p == q:
                    sq = model.NewIntVar(0, 64, ''); model.AddElement(W[p] + 8, [x * x for x in range(-8, 9)], sq); lin.append((int(coef), sq))
                else:
                    pr = model.NewIntVar(-64, 64, ''); model.AddMultiplicationEquality(pr, [W[p], W[q]]); lin.append((int(coef), pr))
        # line part, as functions of the line configuration index
        consts, coefs = [], {p: [] for p in used if np.abs(B[p]).max() > 1e-9}
        for j in Lsub:
            wl = np.array([(-1) ** int(sum(D2['bits'][j][l][c] for c in S)) for l in range(8)])
            consts.append(int(round(wl @ C @ wl)))
            for p in coefs: coefs[p].append(int(round(2 * B[p] @ wl * 64)))   # times 64 to match Mi scaling
        cst = model.NewIntVar(min(consts), max(consts), ''); model.AddElement(Lv, consts, cst)
        for p, arr in coefs.items():
            cv = model.NewIntVar(min(arr), max(arr), ''); model.AddElement(Lv, arr, cv)
            pr = model.NewIntVar(-8 * max(abs(x) for x in arr) - 1, 8 * max(abs(x) for x in arr) + 1, '')
            model.AddMultiplicationEquality(pr, [cv, W[p]]); lin.append((1, pr))
        # chi_g * 64 = sum lin + 64 cst
        x64 = model.NewIntVar(-10 ** 12, 10 ** 12, f'chi64_{g}')
        model.Add(x64 == sum(c * v for c, v in lin) + 64 * cst)
        chi[g] = x64
        if extra:
            u = Ug[len(S)]; model.Add(x64 >= 64 * (u - 94)); model.Add(x64 <= 64 * (u + 94))
    if extra: model.Add(chi[(2, 2, 2)] == 64 * 322)
    # the eight sector bounds of G[2]:  -114 + sum_g (-1)^{eta.S} chi_g <= 8 U^{(2)}_eta
    U2 = {0: 32, 1: -32, 2: 28, 3: -40}
    for eta in itertools.product((0, 1), repeat=3):
        lhs = sum((-1) ** sum(e * (x // 2) for e, x in zip(eta, g)) * chi[g] for g in tw)
        model.Add(lhs - 64 * 114 <= 64 * 8 * U2[sum(eta)])
    return model, b, Lv, chi, Lsub
if __name__ == '__main__':
    T = float(sys.argv[1]) if len(sys.argv) > 1 else 600
    print('line configurations up to permutation:', NL, flush=True)
    t0 = time.time(); model, b, Lv, chi, Lsub = build()
    print(f'model built in {time.time() - t0:.0f}s', flush=True)
    s = cp_model.CpSolver(); s.parameters.max_time_in_seconds = T; s.parameters.num_workers = 2
    st = s.Solve(model)
    print('G[2] exact:', s.StatusName(st), f'({s.WallTime():.0f}s)', flush=True)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        bits = np.array([[s.Value(b[i][c]) for c in range(3)] for i in range(32)])
        j = Lsub[s.Value(Lv)]
        np.save('walsh_solution.npy', np.concatenate([bits, D2['bits'][j]], 0))
        print('line configuration', j, {g: s.Value(v) / 64 for g, v in chi.items()})
