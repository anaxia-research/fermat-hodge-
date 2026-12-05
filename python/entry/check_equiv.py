import numpy as np, sys
from math import pi
import os as _os; _H = _os.path.dirname(_os.path.abspath(__file__)); sys.path.insert(0, _os.path.join(_H, '..', 'twocurve'))
import deck
from zak1d import trans1
V = np.load('cover_tensor_odd.npy'); P = np.load('pieces.npz'); C1, K1, K2, W4, cg4 = P['C1'], P['K1'], P['K2'], P['W4'], P['cg4']
PTS = [0j, 0.5 + 0j, 0.5j, 0.5 + 0.5j]
def T1D(d, lam, Q=None):
    T = trans1(d, lam.real, lam.imag); return T if Q is None else Q.conj().T @ T @ Q
def perm(l):
    Pm = np.zeros((4, 4))
    for i, c in enumerate(PTS):
        cc = c + l; cc = complex(cc.real % 1, cc.imag % 1); j = min(range(4), key=lambda q: abs(PTS[q] - cc)); Pm[i, j] = 1
    return Pm
def omega_op(l):
    T = trans1(4, l.real, l.imag); lam_g4 = (T @ cg4) @ np.conj(cg4) / np.vdot(cg4, cg4)
    return np.block([[W4.conj().T @ T @ W4, np.zeros((3, 1))], [np.zeros((1, 3)), np.array([[lam_g4]])]])
def ev(Vt, S, Ex, K, X):   # line values
    return np.einsum('stuvklwj,st,uv,kl,jw->j', Vt, S, Ex, K, X)
def line_at(vals, c):
    m, n = int(np.floor(c.real + 1e-9)), int(np.floor(c.imag + 1e-9)); c0 = c - m - 1j * n
    j = min(range(4), key=lambda q: abs(PTS[q] - c0)); val = vals[j]
    for s in range(n): val = np.exp(pi * 4 - 2j * pi * 4 * (c0 + 1j * s)) * val
    return val
rng = np.random.default_rng(0)
R = lambda *sh: rng.normal(size=sh) + 1j * rng.normal(size=sh)
S, Ex, K, X = R(4, 2), R(4, 6), R(4, 4), R(4, 4)
v0 = ev(V, S, Ex, K, X)
aP = deck.alpha({1: 1})
for idx, lam in enumerate((deck.L1, deck.L2)):
    l1, l2 = lam
    def op(coef, f1, f2, M):
        a = deck.alpha(coef)[idx]; return (f1(l1) @ M @ f2(l2).T) / a
    S2 = op({'L': 1, 1: 1}, lambda l: T1D(6, l, C1), lambda l: T1D(2, l), S)
    E2 = op({'L': 3}, lambda l: T1D(6, l, C1), lambda l: T1D(6, l), Ex)
    K2_ = op({'L': -19, -1: -1}, lambda l: T1D(-38, l, K1), lambda l: T1D(-42, l, K2), K)
    X2 = op({-1: 1}, perm, omega_op, X)
    v1 = ev(V, S2, E2, K2_, X2)
    mu, nu = l1.real, l1.imag
    pred = [np.exp(2j * pi * nu * 4 * c + 1j * pi * nu * 4 * mu - pi * nu * 4 * nu) / aP[idx] * line_at(v0, c + l1) for c in PTS]
    print('deck element', idx + 1, ': |V(T inputs) - T V(inputs)| / |V| =', np.linalg.norm(v1 - np.array(pred)) / np.linalg.norm(v0))
    print('   ratios', np.round(v1 / np.array(pred), 4))
