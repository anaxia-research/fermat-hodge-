"""Exact CP-SAT test of the sector bounds on subgroups H of the 2-torsion of G.  For g in H, chi_g(E,E) = w_g^T X_g w_g
with w_g[i] = kappa_i(g) = +-1.  Pieces whose rows of X_g agree up to sign form classes; with class sums y_C,
chi_g = sum_{C,D} G_g[C,D] y_C y_D exactly (integers).  The sector bounds of H are linear in these products."""
import numpy as np, itertools, json, sys, time
from ortools.sat.python import cp_model
X = np.load('chi_g_pairs.npy'); n = X.shape[-1]
L = json.load(open('ladder_sectors.json'))
U = np.zeros((4, 4, 4), np.int64)
for k, v in L['U'].items(): U[tuple(int(x) for x in k.strip('()').split(','))] = v
XI = list(itertools.product(range(4), repeat=3))
def classes(M):
    keys, cls, sgn = {}, [], []
    for i in range(n):
        r = M[i]; nz = np.nonzero(r)[0]
        if len(nz) == 0: cls.append(-1); sgn.append(0); continue
        u = 1 if r[nz[0]] > 0 else -1
        key = tuple((u * r).tolist())
        if key not in keys: keys[key] = len(keys)
        cls.append(keys[key]); sgn.append(u)
    reps = {}
    for i in range(n):
        if cls[i] >= 0: reps.setdefault(cls[i], i)
    m = len(keys); G = np.zeros((m, m), np.int64)
    for C in range(m):
        for D in range(m):
            i, j = reps[C], reps[D]; G[C, D] = sgn[i] * sgn[j] * M[i, j]
    return cls, sgn, G
def build(H, extra=None, soft=False, gauge=0):
    model = cp_model.CpModel()
    b = [[model.NewBoolVar(f'b{i}{c}') for c in range(3)] for i in range(n)]
    for c in range(3): model.Add(b[gauge][c] == 0)
    chi = {}
    for g in H:
        if g == (0, 0, 0): continue
        M = np.round(X[g].real).astype(np.int64); assert np.abs(X[g] - M).max() < 1e-6
        S = [c for c in range(3) if g[c] == 2]
        cls, sgn, G = classes(M)
        # w_i = (-1)^{sum_{c in S} b_ic}: parity bit
        par = []
        for i in range(n):
            if len(S) == 1: par.append(b[i][S[0]])
            else:
                p = model.NewBoolVar(''); model.AddBoolXOr([b[i][c] for c in S] + [p.Not()]); par.append(p)
        m = G.shape[0]; ys = []; sz = []
        for C in range(m):
            mem = [i for i in range(n) if cls[i] == C]
            y = model.NewIntVar(-len(mem), len(mem), '')
            model.Add(y == sum(sgn[i] * (1 - 2 * par[i]) for i in mem)); ys.append(y); sz.append(len(mem))
        terms = []
        for C in range(m):
            for D in range(C, m):
                coef = G[C, D] * (1 if C == D else 2)
                if coef == 0: continue
                p = model.NewIntVar(-sz[C] * sz[D], sz[C] * sz[D], '')
                model.AddMultiplicationEquality(p, [ys[C], ys[D]]); terms.append((int(coef), p))
        cv = model.NewIntVar(-10 ** 9, 10 ** 9, f'chi{g}')
        model.Add(cv == sum(cf * p for cf, p in terms)); chi[g] = cv
        print(f'  g={g}: {m} classes, {len(terms)} products', flush=True)
    UH = {}
    for xi in XI:
        key = tuple((sum(xi[c] * g[c] for c in range(3)) // 2) % 2 for g in H)
        UH[key] = UH.get(key, 0) + int(U[xi])
    exc = []
    for key, uval in UH.items():
        lhs = sum((-1) ** e * (chi[g] if g != (0, 0, 0) else -114) for e, g in zip(key, H))
        if soft:
            v = model.NewIntVar(0, 10 ** 9, ''); model.Add(lhs - len(H) * uval <= v); exc.append(v)
        else:
            model.Add(lhs <= len(H) * uval)
    if soft: model.Minimize(sum(exc))
    return model, b, chi, UH
def solve(name, H, timeout):
    model, b, chi, UH = build(H)
    s = cp_model.CpSolver(); s.parameters.max_time_in_seconds = timeout; s.parameters.num_workers = 8
    st = s.Solve(model)
    print(f'{name}: {s.StatusName(st)} ({s.WallTime():.0f}s)  U^H={list(UH.values())}', flush=True)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        bits = [[s.Value(b[i][c]) for c in range(3)] for i in range(n)]
        print('   chi_g:', {g: s.Value(v) for g, v in chi.items()})
        return bits
    return None
if __name__ == '__main__':
    tw = list(itertools.product((0, 2), repeat=3))
    which = sys.argv[1]; T = int(sys.argv[2]) if len(sys.argv) > 2 else 600
    if which == 'control': H = [g for g in tw if (g[0] // 2 + g[1] // 2) % 2 == 0]
    elif which == 'i2i3': H = [g for g in tw if g[0] == 0]
    elif which == 'tw': H = tw
    bits = solve(which, H, T)
    if bits is not None: np.save(f'bits_{which}.npy', np.array(bits))
