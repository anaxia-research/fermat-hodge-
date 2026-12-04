"""Independent check of the surface factor: build the full Dolbeault forms on A' with the Kunneth retraction, the
cone retraction from the perturbation lemma, and verify (1) D h + h D = 1 - i p for the 2D Kunneth retraction,
(2) the fall representative is closed and W = fall . exit is closed, (3) D(hW) = W - ipW on the cone, and (4) the
B-part of hW equals the shortcut f = sum h1(s p1 x) (x) h2 y used in factor.py."""
import numpy as np, sys
from math import pi, sqrt
from landau1d import dbar, homotopy
from surface import theta_tensor, s_gamma, C
from spaces import V_chain, fall_kernel

J = 14
def ip1(n, deg, Jn):
    """i p on one factor: projection onto harmonic forms (level 0) of degree deg for level n."""
    P = np.zeros((Jn, Jn)); 
    if (n > 0 and deg == 0) or (n < 0 and deg == 1): P[0, 0] = 1
    return P
def on1(Mat, T):  return np.einsum('kj,ajbl->akbl', Mat, T)
def on2(Mat, T):  return np.einsum('lj,akbj->akbl', Mat, T)
def zero(N): return np.zeros((abs(N[0]), J, abs(N[1]), J), complex)
def kh(form, N):
    """Kunneth homotopy h = h1(x)1 + i1p1(x)h2 on a form {comp: tensor}, comps '00','10','01','11'."""
    H1, H2 = homotopy(N[0], J), homotopy(N[1], J)
    out = {c: zero(N) for c in ('00', '10', '01', '11')}
    out['00'] += on1(H1, form['10'])
    out['00'] += on2(H2, on1(ip1(N[0], 0, J), form['01']))
    out['01'] += on1(H1, form['11'])
    out['10'] -= on2(H2, on1(ip1(N[0], 1, J), form['11']))
    return out
def kd(form, N):
    D1, D2 = dbar(N[0], J), dbar(N[1], J)
    out = {c: zero(N) for c in ('00', '10', '01', '11')}
    out['10'] += on1(D1, form['00']); out['01'] += on2(D2, form['00'])
    out['11'] += -on2(D2, form['10']) + on1(D1, form['01'])
    return out
def kip(form, N):
    out = {}
    for c in ('00', '10', '01', '11'):
        out[c] = on2(ip1(N[1], int(c[1]), J), on1(ip1(N[0], int(c[0]), J), form[c]))
    return out
def add(*fs, coef=None):
    coef = coef or [1] * len(fs)
    return {c: sum(k * f[c] for k, f in zip(coef, fs)) for c in fs[0]}
def norm(f): return sqrt(sum(np.linalg.norm(f[c]) ** 2 for c in f))
def low(f, cut):  # restrict to low levels to avoid truncation edges
    return {c: f[c][:, :cut, :, :cut] for c in f}

def mulf(T, NT, form, NF, NO):
    """Multiply a level-0 holomorphic section tensor T (levels NT, shape (.,1,.,1)) into a form (levels NF)."""
    C1 = C(NT[0], 1, NF[0], J, J)[:, 0]; C2 = C(NT[1], 1, NF[1], J, J)[:, 0]
    return {c: np.einsum('ab,aBjA k,bDlCm->AkCm'.replace(' ', ''), T[:, 0, :, 0], C1, C2) if False else
            np.einsum('ab,aBjAk,bDlCm,BjDl->AkCm', T[:, 0, :, 0], C1, C2, form[c], optimize=True) for c in form}
def mul_s(form, NF):
    sv = s_gamma()[:, 0]; Cs = C(4, 1, NF[0], J, J)[:, 0]
    return {c: np.einsum('s,sBjAk,Bjcl->Akcl', sv, Cs, form[c], optimize=True) for c in form}

if __name__ == '__main__':
    rng = np.random.default_rng(3)
    # (1) Kunneth retraction identity on a random form of a negative product bundle
    N = (-12, -8)
    f = {c: rng.normal(size=(12, J, 8, J)) + 1j * rng.normal(size=(12, J, 8, J)) for c in ('00', '10', '01', '11')}
    lhs = add(kd(kh(f, N), N), kh(kd(f, N), N)); rhs = add(f, kip(f, N), coef=[1, -1])
    print('(1) Kunneth: |Dh + hD - (1 - ip)| on low levels:', norm(low(add(lhs, rhs, coef=[1, -1]), J - 2)), ' |f|', norm(f))
    # small case: k = -1, k' = 8, d = 3
    kk, kp, d = -1, 8, 3
    n = kk - kp
    V = V_chain(kp - d); F = V[kp - d][:, 0].reshape(2 * (kp - d), 1, 2 * (kp - d), 1)
    K, NK = fall_kernel(kk, kp)
    eta = (K @ rng.normal(size=K.shape[1])).reshape(abs(NK[0]), 1, abs(NK[1]), 1)
    etaf = {c: zero(NK) for c in ('00', '10', '01', '11')}; etaf['11'][:, 0, :, 0] = eta[:, 0, :, 0]
    NM = (2 * n, 2 * n)
    seta = mul_s(etaf, NK)
    print('    harmonic part of s*eta (should be 0):', np.linalg.norm(seta['11'][:, 0, :, 0]))
    beta = kh(seta, NM); beta = {c: -beta[c] for c in beta}
    # (2) closedness of the fall: dbar beta = -s eta
    print('(2) |dbar beta + s eta| (low levels):', norm(low(add(kd(beta, NM), seta), J - 2)))
    nF = (2 * (kp - d), 2 * (kp - d))
    NA = (NK[0] + nF[0], NK[1] + nF[1]); NB = (NA[0] + 4, NA[1])
    WA = mulf(F, nF, etaf, NK, NA); WB = mulf(F, nF, beta, NM, NB)
    sWA = mul_s(WA, NA)
    print('    |D W|_B = |s W_A + dbar W_B| (low levels):', norm(low(add(sWA, kd(WB, NB)), J - 3)), ' |W_B|', norm(WB))
    # (3) the cone retraction (convention Dh + hD = 1 - ip, so h_inf = h - h delta h): h W = (h_A W_A, h_B(W_B + s h_A W_A)),
    #     ip W = (p_A W_A, -h_B(s p_A W_A))
    hA = kh(WA, NA); hB = kh(add(WB, mul_s(hA, NA), coef=[1, 1]), NB)
    pA = kip(WA, NA); ipB = kh(mul_s(pA, NA), NB); ipB = {c: -ipB[c] for c in ipB}
    DhA = kd(hA, NA)
    DhB = add(mul_s(hA, NA), kd(hB, NB), coef=[-1, 1])     # (-1)^{|a|} s a with |a| = 1
    resA = add(DhA, WA, pA, coef=[1, -1, 1]); resB = add(DhB, WB, ipB, coef=[1, -1, 1])
    print('(3) cone: |D(hW) - W + ipW| (low levels): A', norm(low(resA, J - 3)), ' B', norm(low(resB, J - 3)), ' |W|', norm(WA) + norm(WB))
    # (4) the shortcut
    H1, H2 = homotopy(NB[0], J), homotopy(NA[1], J)
    x0 = WA['11'][:, 0, :, :]                                   # first factor level 0
    y1 = np.einsum('lj,Abj->Abl', H2, x0)                       # h2 on the second factor
    tmp = {c: zero(NA) for c in ('00', '10', '01', '11')}; tmp['10'][:, 0, :, :] = y1
    short = kh(mul_s(tmp, NA), NB)['00']
    print('(4) |B-part of hW + shortcut| (the shortcut has the opposite sign):', np.linalg.norm(hB['00'] + short), ' |hW_B|', np.linalg.norm(hB['00']),
          ' other components of hW_B:', norm({c: hB[c] for c in ('10', '01', '11')}))
