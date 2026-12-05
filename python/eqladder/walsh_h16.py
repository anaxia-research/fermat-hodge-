"""Exact test of the sector bounds on the subgroup H16 = G[2] u ((1,1,1) + G[2]) of order 16 (the involutions and the
eight elements with every component +-i).  A twist enters through its bits k = kappa mod 2 and t = <kappa,(1,1,1)> mod 4
(t = |k| mod 2 + 2e).  For the odd elements every family enters through its total only.  The line twists run over the
256 low-bit configurations of joint_step2 (up to permutation) times the 2^7 choices of e for L^1..L^15 (32768), as
constants selected by an index.  INFEASIBLE excludes every twist for G."""
import numpy as np, itertools, pickle, sys, json, time
from fractions import Fraction
from math import lcm
from ortools.sat.python import cp_model
from walsh_basis import walsh_form, fam_of, sig_of, nus
from walsh_exact import Ls, D2
import walsh_full as wf
U4 = [1, 1j, -1, -1j]; XI = wf.XI; U = wf.U
tw = [g for g in itertools.product((0, 2), repeat=3) if g != (0, 0, 0)]
odd = [tuple(1 + 2 * f for f in F) for F in itertools.product((0, 1), repeat=3)]
H = [(0, 0, 0)] + tw + odd
# line configurations: (low index j, e bits for lines 1..7)
LC = [(j, eb) for j in Ls for eb in itertools.product((0, 1), repeat=7)]
def line_vals(j, eb, g):
    k = D2['bits'][j]; out = []
    for l in range(8):
        kl = k[l]; e = 0 if l == 0 else eb[l - 1]
        if g in tw: out.append((-1) ** int(sum(kl[c] * (g[c] // 2) for c in range(3))))
        else:
            t = (int(sum(kl)) % 2 + 2 * e) % 4; f = [(x - 1) // 2 for x in g]
            out.append(U4[t] * (-1) ** int(sum(kl[c] * f[c] for c in range(3))))
    return np.array(out)
def build():
    model = cp_model.CpModel()
    b = [[model.NewBoolVar('') for c in range(3)] for i in range(32)]
    e = [model.NewBoolVar('') for i in range(32)]
    Lv = model.NewIntVar(0, len(LC) - 1, 'L')
    chi = {}
    # involutions: Walsh coordinates, as in walsh_exact
    for g in tw:
        S = [c for c in range(3) if g[c]]
        par = []
        for i in range(32):
            if len(S) == 1: par.append(b[i][S[0]])
            else:
                p = model.NewBoolVar(''); model.AddBoolXOr([b[i][c] for c in S] + [p.Not()]); par.append(p)
        M, Bm, C = walsh_form(g); Mi = np.round(M * 64).astype(np.int64)
        used = sorted(set(p for p in range(32) for q in range(32) if Mi[p, q]) | set(p for p in range(32) if np.abs(Bm[p]).max() > 1e-9))
        W = {}
        for p in used:
            F, a = divmod(p, 8); nu = nus[a]
            terms = [((-1) ** sum(x * y for x, y in zip(nu, sig_of[i])), i) for i in range(32) if fam_of[i] == F]
            v = model.NewIntVar(-8, 8, ''); model.Add(v == sum(sg * (1 - 2 * par[i]) for sg, i in terms)); W[p] = v
        lin = []
        for p in used:
            for q in used:
                if q < p or Mi[p, q] == 0: continue
                if p == q:
                    sq = model.NewIntVar(0, 64, ''); model.AddElement(W[p] + 8, [x * x for x in range(-8, 9)], sq); lin.append((int(Mi[p, q]), sq))
                else:
                    pr = model.NewIntVar(-64, 64, ''); model.AddMultiplicationEquality(pr, [W[p], W[q]]); lin.append((int(2 * Mi[p, q]), pr))
        consts, coefs = [], {p: [] for p in used if np.abs(Bm[p]).max() > 1e-9}
        for (j, eb) in LC:
            wl = line_vals(j, eb, g).real
            consts.append(int(round(64 * (wl @ C @ wl))))
            for p in coefs: coefs[p].append(int(round(2 * Bm[p] @ wl * 64)))
        cst = model.NewIntVar(min(consts), max(consts), ''); model.AddElement(Lv, consts, cst)
        for p, arr in coefs.items():
            cv = model.NewIntVar(min(arr), max(arr), ''); model.AddElement(Lv, arr, cv)
            m = max(abs(x) for x in arr) * 8 + 1
            pr = model.NewIntVar(-m, m, ''); model.AddMultiplicationEquality(pr, [cv, W[p]]); lin.append((1, pr))
        x = model.NewIntVar(-10 ** 12, 10 ** 12, ''); model.Add(x == sum(c * v for c, v in lin) + cst)
        chi[g] = (x, complex(1))                           # 64 * chi_g
    # odd elements: family totals T_F(g) = sum_i s'_i i^{t_i} (-1)^{<k_i, f>}, Walsh nu = (1,1,1) coefficient
    done = set()
    for g in odd:
        if g in done: continue
        gi = tuple((-a) % 4 for a in g); done |= {g, gi}
        c, Mr, Mim = wf.form(g)                            # 64 * (X_g / c) in Walsh coordinates (40 x 40)
        f = [(x - 1) // 2 for x in g]
        # i^{t} (-1)^{<k,f>}: t = |k| + 2 e mod 4 -> value i^{|k|} (-1)^{e + <k,f>}
        used = sorted(set(np.nonzero(np.abs(Mr[:32]).sum(1) + np.abs(Mim[:32]).sum(1))[0]))
        A, B = {}, {}
        for p in used:
            F, a = divmod(p, 8); nu = nus[a]
            ea, eb_ = [], []
            for i in range(32):
                if fam_of[i] != F: continue
                sg = (-1) ** sum(x * y for x, y in zip(nu, sig_of[i]))
                # enumerate the 16 states of (k, e) of piece i with indicator booleans
                for kk in itertools.product((0, 1), repeat=3):
                    for ee in (0, 1):
                        val = sg * U4[sum(kk) % 4] * (-1) ** (ee + sum(x * y for x, y in zip(kk, f)))
                        lits = [b[i][cc] if kk[cc] else b[i][cc].Not() for cc in range(3)] + [e[i] if ee else e[i].Not()]
                        z = model.NewBoolVar(''); model.AddBoolAnd(lits).OnlyEnforceIf(z); model.AddBoolOr([l.Not() for l in lits] + [z])
                        if round(val.real): ea.append((int(round(val.real)), z))
                        if round(val.imag): eb_.append((int(round(val.imag)), z))
            A[p] = model.NewIntVar(-8, 8, ''); model.Add(A[p] == sum(cf * v for cf, v in ea))
            B[p] = model.NewIntVar(-8, 8, ''); model.Add(B[p] == sum(cf * v for cf, v in eb_))
        lin = []
        for p in used:
            for q in used:
                if q < p: continue
                r, im = int(Mr[p, q]), int(Mim[p, q])
                if p == q:
                    if r:
                        for V in (A[p], B[p]):
                            z = model.NewIntVar(0, 64, ''); model.AddElement(V + 8, [k * k for k in range(-8, 9)], z); lin.append((r, z))
                    continue
                for (cf, u, v) in ((2 * r, A[p], A[q]), (2 * r, B[p], B[q]), (-2 * im, A[p], B[q]), (2 * im, B[p], A[q])):
                    if cf:
                        pr = model.NewIntVar(-64, 64, ''); model.AddMultiplicationEquality(pr, [u, v]); lin.append((cf, pr))
        # line part: 2 Re(conj(W_F) c_F) + line-line, with c_F = sum_l M[F,l] w_l
        consts, cre, cim = [], {p: [] for p in used}, {p: [] for p in used}
        for (j, eb) in LC:
            wl = line_vals(j, eb, g)
            Ml = Mr[32:, 32:] + 1j * Mim[32:, 32:]
            consts.append(int(round((np.conj(wl) @ Ml @ wl).real)))
            for p in used:
                cF = (Mr[p, 32:] + 1j * Mim[p, 32:]) @ wl
                cre[p].append(int(round(2 * cF.real))); cim[p].append(int(round(2 * cF.imag)))
        cst = model.NewIntVar(min(consts), max(consts), ''); model.AddElement(Lv, consts, cst)
        for p in used:
            for arr, V in ((cre[p], A[p]), (cim[p], B[p])):
                if not any(arr): continue
                cv = model.NewIntVar(min(arr), max(arr), ''); model.AddElement(Lv, arr, cv)
                m = max(abs(x) for x in arr) * 8 + 1
                pr = model.NewIntVar(-m, m, ''); model.AddMultiplicationEquality(pr, [cv, V]); lin.append((1, pr))
        x = model.NewIntVar(-10 ** 13, 10 ** 13, ''); model.Add(x == sum(cf * v for cf, v in lin) + cst)
        chi[g] = (x, c); chi[gi] = (x, complex(c).conjugate())       # chi_g = c * x / 64
    # the sixteen sector bounds of H16
    labels = {}
    for xi in XI:
        key = tuple(sum(a * bb for a, bb in zip(xi, g)) % 4 for g in H); labels.setdefault(key, []).append(xi)
    for key, xis in labels.items():
        coef = {}
        for ee, g in zip(key, H):
            if g == (0, 0, 0): continue
            w = complex(U4[ee]).conjugate(); x, c = chi[g]
            re = Fraction((w * complex(c)).real).limit_denominator(64)
            if re: coef[x.Index()] = (coef.get(x.Index(), (Fraction(0), x))[0] + re, x)
        den = lcm(*[v[0].denominator for v in coef.values()], 1)
        UH = sum(U.get(xi, 0) for xi in xis)
        model.Add(sum(int(v[0] * den) * v[1] for v in coef.values() if v[0]) <= den * 64 * (len(H) * UH + 114))
    return model, b, e, Lv, chi, len(labels)
if __name__ == '__main__':
    T = float(sys.argv[1]); t0 = time.time()
    model, b, e, Lv, chi, nlab = build()
    print(f'H16 model built in {time.time() - t0:.0f}s, {nlab} characters, {len(LC)} line configurations', flush=True)
    s = cp_model.CpSolver(); s.parameters.max_time_in_seconds = T; s.parameters.num_workers = 2
    st = s.Solve(model)
    print('H16 exact:', s.StatusName(st), f'({s.WallTime():.0f}s)', flush=True)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        kb = np.array([[s.Value(b[i][c]) for c in range(3)] + [s.Value(e[i])] for i in range(32)])
        j, eb = LC[s.Value(Lv)]
        np.save('h16_witness.npy', {'threefolds': kb, 'line_low': D2['bits'][j], 'line_e': eb}, allow_pickle=True)
        print('found; line low index', j, 'e bits', eb)
