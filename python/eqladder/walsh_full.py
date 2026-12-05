"""Exact model of all 64 sector bounds of G = mu_4^3 for the chi = -114 target, over all twists kappa_i in (Z/4)^3
(kappa of L^0 fixed).  For g in G with support S(g), the threefolds of a family enter chi_g only through the Walsh
coefficients W_F^g(nu) = sum_{i in F} (-1)^{nu.sigma_i} i^{<kappa_i, g>}, nu containing S(g); chi_g = c_g Q_g with
Q_g a hermitian form with Gaussian-integer coefficients (times 64) in these and in the line values."""
import numpy as np, itertools, json, sys, time
from fractions import Fraction
from math import lcm
from ortools.sat.python import cp_model
from walsh_basis import fam_of, sig_of, nus, H
X = np.load('chi_g_pairs.npy'); n = 40
U4 = [1, 1j, -1, -1j]
XI = list(itertools.product(range(4), repeat=3))
L = json.load(open('ladder_sectors.json'))
U = {tuple(int(x) for x in k.strip('()').split(',')): v for k, v in L['U'].items()}
def cfac(g):
    out = complex(1)
    for gc in g:
        if gc in (1, 3): out *= 1 / (1 - U4[gc]) ** 2
    return out
# full basis change: threefolds to family Walsh coordinates (32), lines unchanged (8)
Hfull = np.zeros((40, 40)); Hfull[:32, :32] = H; Hfull[32:, 32:] = np.eye(8)
def form(g):
    c = cfac(g); Hg = X[g] / c
    R = np.round(Hg.real); I = np.round(Hg.imag); assert np.abs(Hg - (R + 1j * I)).max() < 1e-6
    M = Hfull.T @ (R + 1j * I) @ Hfull * 64          # coordinates: W (32) then w_lines (8); scaled by 64
    Mr = np.round(M.real); Mi = np.round(M.imag); assert np.abs(M - (Mr + 1j * Mi)).max() < 1e-6
    return c, Mr.astype(np.int64), Mi.astype(np.int64)
def build(hint=None, fix_low=None):
    model = cp_model.CpModel()
    x = [[model.NewBoolVar('') for t in range(64)] for i in range(n)]
    for i in range(n): model.AddExactlyOne(x[i])
    model.Add(x[32][0] == 1)                              # gauge: L^0 untwisted
    if fix_low is not None:                               # optional: fix kappa mod 2
        for i in range(n):
            for t in range(64):
                if tuple(v % 2 for v in XI[t]) != tuple(fix_low[i]): model.Add(x[i][t] == 0)
    if hint is not None:
        for i in range(n):
            for t in range(64): model.AddHint(x[i][t], int(XI[t] == tuple(hint[i])))
    Q = {}; done = set(); nprod = 0
    for g in XI:
        if g == (0, 0, 0) or g in done: continue
        gi = tuple((-a) % 4 for a in g); done |= {g, gi}
        c, Mr, Mi = form(g)
        used = sorted(set(np.nonzero(np.abs(Mr).sum(1) + np.abs(Mi).sum(1))[0]))
        A, B = {}, {}
        for p in used:
            # coordinate p: Walsh (F, nu) for p < 32 (sum over family with signs), or line p for p >= 32
            if p < 32:
                F, a = divmod(p, 8); nu = nus[a]
                mem = [((-1) ** sum(u * v for u, v in zip(nu, sig_of[i])), i) for i in range(32) if fam_of[i] == F]
            else:
                mem = [(1, p)]
            ea, eb = [], []
            for sg, i in mem:
                for t in range(64):
                    w = sg * U4[sum(XI[t][cc] * g[cc] for cc in range(3)) % 4]
                    if round(w.real): ea.append((int(round(w.real)), x[i][t]))
                    if round(w.imag): eb.append((int(round(w.imag)), x[i][t]))
            bd = len(mem)
            A[p] = model.NewIntVar(-bd, bd, ''); model.Add(A[p] == sum(cf * v for cf, v in ea))
            B[p] = model.NewIntVar(-bd, bd, ''); model.Add(B[p] == sum(cf * v for cf, v in eb))
        terms = []
        def prod(u, v, s):
            nonlocal nprod
            pr = model.NewIntVar(-s, s, ''); model.AddMultiplicationEquality(pr, [u, v]); nprod += 1; return pr
        for p in used:
            sp = 8 if p < 32 else 1
            for q in used:
                if q < p: continue
                sq = 8 if q < 32 else 1
                r, im = int(Mr[p, q]), int(Mi[p, q])
                if p == q:
                    if r:
                        for V in (A[p], B[p]):
                            z = model.NewIntVar(0, sp * sp, ''); model.AddElement(V + sp, [k * k for k in range(-sp, sp + 1)], z); terms.append((r, z))
                    continue
                if r:
                    terms.append((2 * r, prod(A[p], A[q], sp * sq))); terms.append((2 * r, prod(B[p], B[q], sp * sq)))
                if im:
                    terms.append((-2 * im, prod(A[p], B[q], sp * sq))); terms.append((2 * im, prod(B[p], A[q], sp * sq)))
        qv = model.NewIntVar(-10 ** 13, 10 ** 13, f'Q{g}'); model.Add(qv == sum(cf * v for cf, v in terms))
        Q[g] = (qv, c); Q[gi] = (qv, complex(c).conjugate())
    # sector bounds: sum_g conj(xi(g)) c_g Q_g / 64 <= 64 U_xi   (Q is 64 times the form), plus chi_1 = -114
    cons = 0
    for xi in XI:
        coef = {}
        for g in XI:
            if g == (0, 0, 0): continue
            w = complex(U4[sum(a * b for a, b in zip(xi, g)) % 4]).conjugate()
            qv, c = Q[g]; re = Fraction((w * complex(c)).real).limit_denominator(64)
            assert abs(float(re) - (w * complex(c)).real) < 1e-12
            if re: coef[qv.Index()] = (coef.get(qv.Index(), (Fraction(0), qv))[0] + re, qv)
        den = lcm(*[v[0].denominator for v in coef.values()], 1)
        # (1/64) [ -114*64 + sum re*Q_g ] <= 64*U  ->  sum re*Q_g <= 64*64*U + 114*64
        model.Add(sum(int(v[0] * den) * v[1] for v in coef.values() if v[0]) <= den * (64 * 64 * U.get(xi, 0) + 114 * 64)); cons += 1
    return model, x, Q, nprod
if __name__ == '__main__':
    T = float(sys.argv[1]) if len(sys.argv) > 1 else 600
    mode = sys.argv[2] if len(sys.argv) > 2 else 'free'
    hint = np.load('g2_witness.npy')
    t0 = time.time()
    model, x, Q, nprod = build(hint=hint, fix_low=hint if mode == 'lift' else None)
    print(f'model: {nprod} products, built {time.time() - t0:.0f}s, mode {mode}', flush=True)
    s = cp_model.CpSolver(); s.parameters.max_time_in_seconds = T; s.parameters.num_workers = 2
    st = s.Solve(model)
    print('full G exact:', s.StatusName(st), f'({s.WallTime():.0f}s)', flush=True)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        kap = np.array([XI[next(t for t in range(64) if s.Value(x[i][t]))] for i in range(n)])
        np.save(f'full_witness_{mode}.npy', kap); print(kap.tolist())
