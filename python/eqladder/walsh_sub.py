"""The exact model of walsh_full.py restricted to a subgroup H of G (here mu_4^2 on the surfaces 1, 2): the bounds
summed over the characters of H.  INFEASIBLE would exclude every twist for G; FEASIBLE gives a witness for H."""
import numpy as np, itertools, sys, time
from fractions import Fraction
from math import lcm
from ortools.sat.python import cp_model
import walsh_full as wf
XI, U4, U = wf.XI, wf.U4, wf.U
def run(H, T):
    model = cp_model.CpModel(); n = 40
    x = [[model.NewBoolVar('') for t in range(64)] for i in range(n)]
    for i in range(n): model.AddExactlyOne(x[i])
    model.Add(x[32][0] == 1)
    # only g in H: reuse wf.build's per-g code by temporarily restricting XI is awkward; inline a copy
    Q = {}; done = set()
    for g in H:
        if g == (0, 0, 0) or g in done: continue
        gi = tuple((-a) % 4 for a in g); done |= {g, gi}
        c, Mr, Mi = wf.form(g)
        used = sorted(set(np.nonzero(np.abs(Mr).sum(1) + np.abs(Mi).sum(1))[0]))
        A, B = {}, {}
        for p in used:
            if p < 32:
                F, a = divmod(p, 8); nu = wf.nus[a]
                mem = [((-1) ** sum(u * v for u, v in zip(nu, wf.sig_of[i])), i) for i in range(32) if wf.fam_of[i] == F]
            else: mem = [(1, p)]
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
        for p in used:
            sp = 8 if p < 32 else 1
            for q in used:
                if q < p: continue
                sq = 8 if q < 32 else 1; r, im = int(Mr[p, q]), int(Mi[p, q])
                if p == q:
                    if r:
                        for V in (A[p], B[p]):
                            z = model.NewIntVar(0, sp * sp, ''); model.AddElement(V + sp, [k * k for k in range(-sp, sp + 1)], z); terms.append((r, z))
                    continue
                for (cf, u, v) in ((2 * r, A[p], A[q]), (2 * r, B[p], B[q]), (-2 * im, A[p], B[q]), (2 * im, B[p], A[q])):
                    if cf:
                        pr = model.NewIntVar(-sp * sq, sp * sq, ''); model.AddMultiplicationEquality(pr, [u, v]); terms.append((cf, pr))
        qv = model.NewIntVar(-10 ** 13, 10 ** 13, ''); model.Add(qv == sum(cf * v for cf, v in terms))
        Q[g] = (qv, c); Q[gi] = (qv, complex(c).conjugate())
    labels = {}
    for xi in XI:
        key = tuple(sum(a * b for a, b in zip(xi, g)) % 4 for g in H); labels.setdefault(key, []).append(xi)
    for key, xis in labels.items():
        coef = {}
        for e, g in zip(key, H):
            if g == (0, 0, 0): continue
            w = complex(U4[e]).conjugate(); qv, c = Q[g]
            re = Fraction((w * complex(c)).real).limit_denominator(64)
            if re: coef[qv.Index()] = (coef.get(qv.Index(), (Fraction(0), qv))[0] + re, qv)
        den = lcm(*[v[0].denominator for v in coef.values()], 1)
        UH = sum(U.get(xi, 0) for xi in xis)
        # (1/|H|)[-114 + sum re Q/64] <= UH
        model.Add(sum(int(v[0] * den) * v[1] for v in coef.values() if v[0]) <= den * 64 * (len(H) * UH + 114))
    s = cp_model.CpSolver(); s.parameters.max_time_in_seconds = T; s.parameters.num_workers = 2
    st = s.Solve(model)
    kap = None
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        kap = np.array([XI[next(t for t in range(64) if s.Value(x[i][t]))] for i in range(n)])
    return s.StatusName(st), s.WallTime(), kap
if __name__ == '__main__':
    H = [g for g in XI if g[2] == 0]
    st, wt, kap = run(H, float(sys.argv[1]))
    print('mu_4^2 on surfaces 1,2:', st, f'({wt:.0f}s)', flush=True)
    if kap is not None: np.save('witness_mu4sq.npy', kap); print(kap.tolist())
