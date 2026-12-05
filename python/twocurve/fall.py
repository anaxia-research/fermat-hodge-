"""Corrected fall classes on a surface with curves Gamma_R (twist k') and Gamma_Q (twist k), and the innermost edge
h'(fall . exit) of the surviving terms (Proposition m:prop-longpaths), in the model of dolbeault.py.
Fall complex (n = k - k' < 0, all bundles negative definite): E_{-1} = L^n(-G_Q), E_0 = L^n + L^n(G_R - G_Q), E_1 = L^n(G_R).
Total differential D = dbar + (-1)^q delta; with dbar h + h dbar = 1 - ip the transferred inclusion is
i' = sum (-h delta')^k i, so the fall is F = (eta, y1 = -h(delta eta), y2 = -h(delta' y1)).
Exit: a class of Hom(L^l, O_R (x) L^{k'}), l = k' - 3, represented by a holomorphic section e of L^3 in the
orthogonal (deck-invariant) complement of s_R H^0(L^3(-G_R)).  x = F o e lies in Hom(L^l, K_Q (x) L^k):
x_{-1} = eta e in L^m(-G_Q) (q = 2), x_0 = (y1)_{L^n} e in L^m (q = 1), m = k - l."""
import numpy as np, sys, time
from math import sqrt
from model import Bundle
from deck import CURVES, bundle, invariant_basis
from fastmap import harmonic_map_fast
from dolbeault import *
from fastmul import mul2d_fast as mul2d

def inv_kernel(D, U_in):
    """Kernel of D restricted to the span of the columns of U_in (orthonormal), as cover vectors."""
    M = D @ U_in; u, s, vh = np.linalg.svd(M); r = int(np.sum(s > 1e-8 * s[0]))
    return U_in @ vh[r:].conj().T

def mulform2d(B1, f, q, B2, e, Jout):
    """Product of a form f (degree q, bundle B1, eigenframe) with a holomorphic section e of B2 (level 0)."""
    g = to_xi(B1, f, q); out = {}; Bo = None
    for c, T in g.items():
        Bo, o = mul2d(B1, T.reshape(B1.det, -1), B2, e.reshape(B2.det, 1), Jout)
        out[c] = o.reshape(Bo.det, Jout, Jout)
    return Bo, from_xi(Bo, out, q)

def run(GR, GQ, k, kp, J, verbose=True):
    n, l = k - kp, kp - 3; m = k - l
    sR, sQ = CURVES[GR], CURVES[GQ]
    cm1, c0a, c0b, c1 = {'L': n, GQ: -1}, {'L': n}, {'L': n, GR: 1, GQ: -1}, {'L': n, GR: 1}
    Em1, E0a, E0b, E1 = (bundle(c) for c in (cm1, c0a, c0b, c1))
    t0 = time.time()
    # harmonic falls: invariant kernel of the first differential
    D0 = np.vstack([harmonic_map_fast(sQ, Em1, E0a), harmonic_map_fast(sR, Em1, E0b)])
    Ui = invariant_basis(Em1, cm1)[0]
    K = inv_kernel(D0, Ui)
    res = {'falls on B': K.shape[1]}
    # exits: invariant complement of s_R H^0(L^3(-G_R)) in H^0(L^3)
    Be, Bem = bundle({'L': 3}), bundle({'L': 3, GR: -1})
    Ue = invariant_basis(Be, {'L': 3})[0]; Uem = invariant_basis(Bem, {'L': 3, GR: -1})[0]
    img = harmonic_map_fast(sR, Bem, Be) @ Uem
    Pimg = img @ np.linalg.pinv(img)
    X = Ue - Pimg @ Ue; u, s, _ = np.linalg.svd(X); ex = u[:, :int(np.sum(s > 1e-8))]
    res['exits on B'] = ex.shape[1]
    # single-curve target complex Hom(L^l, K_Q (x) L^k): F_{-1} = L^m(-G_Q), F_0 = L^m
    Fm1, F0 = bundle({'L': m, GQ: -1}), bundle({'L': m})
    dQ = harmonic_map_fast(sQ, Fm1, F0); UFm1 = invariant_basis(Fm1, {'L': m, GQ: -1})[0]
    out = {'m2': [], 'res': []}
    for i in range(K.shape[1]):
        eta = zform(Em1, 1, 2); eta['11'][:, 0, 0] = K[:, i]
        if i > 0:
            for j in range(ex.shape[1]):
                _, xm1_0 = mulform2d(Em1, eta, 2, Be, ex[:, j], 1); out['m2'].append(xm1_0['11'][:, 0, 0].copy())
            continue
        B0a_, d0a = mul_s(sQ, Em1, eta, 2, J); B0b_, d0b = mul_s(sR, Em1, eta, 2, J)
        y1a = {c: -v for c, v in hom(E0a, d0a, 2).items()}; y1b = {c: -v for c, v in hom(E0b, d0b, 2).items()}
        _, t1 = mul_s(sQ, E0b, y1b, 1, J); _, t2 = mul_s(sR, E0a, y1a, 1, J)
        dp_y1 = add(t1, t2, coef=[-1, 1])                    # delta' y1 = -(s_Q y1b - s_R y1a)
        y2 = {c: -v for c, v in hom(E1, dp_y1, 1).items()}
        cut = J - 3
        r0 = norm(low(add(pad(d0a, J), dbar(E0a, y1a, 1)), cut)) + norm(low(add(pad(d0b, J), dbar(E0b, y1b, 1)), cut))
        r1 = norm(low(add(dp_y1, dbar(E1, y2, 0)), cut))
        sc = norm(low(d0a, cut)) + norm(low(d0b, cut))
        for j in range(ex.shape[1]):
            e = ex[:, j]
            _, xm1_0 = mulform2d(Em1, eta, 2, Be, e, 1)
            out['m2'].append(xm1_0['11'][:, 0, 0].copy())
            if i > 0 or j > 0: continue
            _, xm1 = mulform2d(Em1, eta, 2, Be, e, J)
            _, x0 = mulform2d(E0a, y1a, 1, Be, e, J)
            # closedness of x:  s_Q x_{-1} + dbar x_0 = 0
            _, sx = mul_s(sQ, Fm1, xm1, 2, J)
            rx = norm(low(add(sx, dbar(F0, x0, 1)), cut)) / max(norm(low(sx, cut)), 1e-300)
            c = xm1['11'][:, 0, 0].copy()
            out['m2_check'] = np.linalg.norm(c - out['m2'][-1]) / np.linalg.norm(c)
            # the innermost edge: h'x = (a, b) = (h x_{-1}, h x_0 + h(s_Q h x_{-1})), and D h'x = x - i'p'x
            a = hom(Fm1, xm1, 2)
            _, sa = mul_s(sQ, Fm1, a, 1, J)
            b = add(hom(F0, x0, 1), hom(F0, sa, 1))
            cf = zform(Fm1, J, 2); cf['11'][:, 0, 0] = c
            _, sc_ = mul_s(sQ, Fm1, trunc(cf, 1), 2, J)
            R1 = add(dbar(Fm1, a, 1), xm1, cf, coef=[1, -1, 1])
            R2 = add(sa, dbar(F0, b, 0), x0, hom(F0, sc_, 2), coef=[-1, 1, -1, -1])
            rh = (norm(low(R1, cut)) + norm(low(R2, cut))) / (norm(low(xm1, cut)) + norm(low(x0, cut)))
            out['res'].append((r0 / sc, r1 / max(norm(low(dp_y1, cut)), 1e-300), rx, rh))
            out.setdefault('hx_low', []).append((low(a, 6), low(b, 6)))
    M2 = np.array(out['m2']).T                                 # columns: (fall i, exit j)
    res['m2 in kernel'] = np.linalg.norm(dQ @ M2) / np.linalg.norm(M2)
    s = np.linalg.svd(UFm1.conj().T @ M2, compute_uv=False); res['m2 singular values'] = s / s[0]
    per = []
    for i in range(K.shape[1]):
        cols = M2[:, i * ex.shape[1]:(i + 1) * ex.shape[1]]
        sv = np.linalg.svd(cols, compute_uv=False); per.append(int(np.sum(sv > 1e-8 * sv[0])))
    res['rank per fall'] = per
    res['residuals (fall closed: E0, E1; x closed; D h x = x - i p x)'] = np.max(np.array(out['res']), axis=0)
    res['level-0 m2 vs full'] = out['m2_check']
    res['time'] = time.time() - t0
    return res, out

if __name__ == '__main__':
    GR, GQ = {'i': 1j, '-i': -1j, '1': 1, '-1': -1}[sys.argv[1]], {'i': 1j, '-i': -1j, '1': 1, '-1': -1}[sys.argv[2]]
    k, kp, J = int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
    res, out = run(GR, GQ, k, kp, J)
    for key, v in res.items(): print(f'  {key}: {np.array2string(np.asarray(v), precision=3) if isinstance(v, np.ndarray) else v}')
    0 and np.save(f'hx_{sys.argv[1]}_{sys.argv[2]}_{k}_{kp}_J{J}.npy', np.array([[np.concatenate([a["10"].ravel(), a["01"].ravel(), b["00"].ravel()]) for a, b in [p]] for p in out['hx_low']], dtype=object), allow_pickle=True)
