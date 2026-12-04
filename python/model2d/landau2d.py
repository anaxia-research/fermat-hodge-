"""Two-dimensional Landau model on A = (C/Z[i])^2 for line bundles with real symmetric integral forms N
(classical gauge, isotropic lattice Z^2): a section has Fourier modes c_k(y) e^{2 pi i k.x}, k in Z^2, with
c_k(y) = e^{pi y^T N y} u_a(y + N^{-1} k), a = class of k in Z^2/N Z^2; u_a in L^2(R^2).
Landau levels: N = R diag(lam) R^T; in s = R^T t the basis is psi_{j1}^{|lam1|}(s1) psi_{j2}^{|lam2|}(s2).
del-bar_{xi-bar_j} = sum_a R[j, a] (i/2)(d/ds_a + 2 pi lam_a s_a)."""
import numpy as np
from numpy.polynomial.hermite import hermgauss
from math import pi, sqrt
from itertools import product as iprod

def herm_norm(J, x):
    x = np.asarray(x, float); out = np.zeros((J,) + x.shape); out[0] = 1.0
    if J > 1: out[1] = sqrt(2.0) * x
    for j in range(1, J - 1):
        out[j + 1] = sqrt(2.0 / (j + 1)) * x * out[j] - sqrt(j / (j + 1)) * out[j - 1]
    return out

class Bundle:
    def __init__(self, N):
        self.N = np.array(N, dtype=float); assert abs(np.linalg.det(self.N)) > 1e-9
        self.Ni = np.linalg.inv(self.N)
        lam, R = np.linalg.eigh(self.N); self.lam, self.R = lam, R
        self.det = int(round(abs(np.linalg.det(self.N))))
        # representatives of Z^2 / N Z^2, keyed exactly by adj(N) k mod det
        Ni_ = np.array(N, dtype=int)
        self.adj = np.array([[Ni_[1, 1], -Ni_[0, 1]], [-Ni_[1, 0], Ni_[0, 0]]])
        self.sdet = int(round(np.linalg.det(self.N)))
        reps, seen = [], {}
        rng = range(-self.det - 2, self.det + 3)
        for k in sorted(iprod(rng, rng), key=lambda v: v[0] ** 2 + v[1] ** 2):
            key = tuple(int(v) % self.det for v in (self.adj @ np.array(k)) * (1 if self.sdet > 0 else -1))
            if key not in seen:
                seen[key] = len(reps); reps.append(np.array(k))
        assert len(reps) == self.det, (len(reps), self.det)
        self.reps = reps; self.keymap = seen
    def cls(self, k):
        key = tuple(int(v) % self.det for v in (self.adj @ np.array(k)) * (1 if self.sdet > 0 else -1))
        return self.keymap[key]
    def basis_poly(self, J, t):
        """Hermite factors (without Gaussian) of the basis at points t (shape (2, npts)): array [J, J, npts]."""
        s = self.R.T @ t
        h1 = (2 * abs(self.lam[0])) ** 0.25 * herm_norm(J, np.sqrt(2 * pi * abs(self.lam[0])) * s[0])
        h2 = (2 * abs(self.lam[1])) ** 0.25 * herm_norm(J, np.sqrt(2 * pi * abs(self.lam[1])) * s[1])
        return h1[:, None, :] * h2[None, :, :]
    def gauss(self, t):
        s = self.R.T @ t
        return np.exp(-pi * (abs(self.lam[0]) * s[0] ** 2 + abs(self.lam[1]) * s[1] ** 2))
    def Q(self):
        return self.R @ np.diag(np.abs(self.lam)) @ self.R.T

def product(B1, J1, B2, J2, J, qr=6, cut=50.0):
    """C[a1, j, a2, j', A, jj] (2D levels j = (j1, j2) flattened J1*J1 etc.): coefficients of the product."""
    N = B1.N + B2.N; B = Bundle(N)
    Q1, Q2, Q3 = B1.Q(), B2.Q(), B.Q(); Qt = Q1 + Q2 + Q3
    w, V = np.linalg.eigh(Qt)
    NG = (2 * (J1 + J2 + J)) // 2 + 4
    xg, wg = hermgauss(NG)
    X = np.array(list(iprod(xg, xg))).T; W = np.array([a * b for a, b in iprod(wg, wg)])
    C = np.zeros((B1.det, J1 * J1, B2.det, J2 * J2, B.det, J * J))
    for A, kA in enumerate(B.reps):
        for a1, r1 in enumerate(B1.reps):
            m0 = np.round(B.Ni @ kA - B1.Ni @ r1).astype(int)
            for m in iprod(range(-qr, qr + 1), repeat=2):
                k1 = r1 + B1.N.astype(int) @ (m0 + np.array(m))
                k2 = kA - k1
                a2 = B2.cls(k2)
                s1 = B1.Ni @ k1 - B.Ni @ kA; s2 = B2.Ni @ k2 - B.Ni @ kA
                # complete the square
                b = Q1 @ s1 + Q2 @ s2
                t0 = -np.linalg.solve(Qt, b)
                Cg = s1 @ Q1 @ s1 + s2 @ Q2 @ s2 - b @ np.linalg.solve(Qt, b)
                if pi * Cg > cut: continue
                t = t0[:, None] + V @ (X / np.sqrt(pi * w)[:, None])
                p1 = B1.basis_poly(J1, t + s1[:, None]).reshape(J1 * J1, -1)
                p2 = B2.basis_poly(J2, t + s2[:, None]).reshape(J2 * J2, -1)
                p3 = B.basis_poly(J, t).reshape(J * J, -1)
                fac = np.exp(-pi * Cg) / (pi * np.sqrt(w[0] * w[1]))
                C[a1, :, a2, :, A, :] += fac * np.einsum('g,ig,jg,kg->ijk', W, p1, p2, p3, optimize=True)
    return C, B

def evaluate(Bn, coeffs, xi, qr=8):
    """Value at xi = x + i y (complex 2-vector) of the section sum coeffs[a, j] (a, j); coeffs shape (det, J*J)."""
    J = int(round(sqrt(coeffs.shape[1])))
    x, y = xi.real, xi.imag; val = 0j
    for a, r in enumerate(Bn.reps):
        for m in iprod(range(-qr, qr + 1), repeat=2):
            k = r + Bn.N.astype(int) @ np.array(m)
            t = (y + Bn.Ni @ k)[:, None]
            g = Bn.gauss(t)[0]
            if g < 1e-30: continue
            poly = Bn.basis_poly(J, t).reshape(J * J)
            val += np.exp(pi * y @ Bn.N @ y) * np.exp(2j * pi * k @ x) * g * (coeffs[a] @ poly)
    return val

def dbar_ops(Bn, J):
    """Matrices D_j (j = 1, 2) of del-bar_{xi-bar_j} on the 2D level index (flattened), acting on each Zak class."""
    def ladder(lam, J):
        M = np.zeros((J, J), complex)
        for j in range(J):
            if lam > 0 and j >= 1: M[j - 1, j] = 1j * sqrt(pi * lam * j)
            if lam < 0 and j + 1 < J: M[j + 1, j] = -1j * sqrt(pi * abs(lam) * (j + 1))
        return M
    I = np.eye(J)
    La = [np.kron(ladder(Bn.lam[0], J), I), np.kron(I, ladder(Bn.lam[1], J))]   # del-bar along s_a
    return [Bn.R[j, 0] * La[0] + Bn.R[j, 1] * La[1] for j in range(2)]
