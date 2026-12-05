"""Two-dimensional Landau model on the cover A' = C^2/Z[i]^2 (coordinates xi) with characteristics.
A bundle (N, c1, c2): N real symmetric integral, nondegenerate; c1, c2 in (R/Z)^2:
   f(xi + m) = e^{2 pi i c1.m} f(xi),   f(xi + i m) = e^{2 pi i c2.m} e^{pi m^T N m - 2 pi i m^T N xi} f(xi).
Zak form: f = sum_{k in Z^2 + c1} c_k(y) e^{2 pi i k.x},  c_k(y) = e^{pi y^T N y} e^{-2 pi i c2.N^{-1} k} u_[k](y + N^{-1} k),
[k] the class of k in (Z^2 + c1)/N Z^2. Landau levels: N = R diag(lam) R^T, s = R^T t, basis psi_{j1}^{|lam1|}(s1) psi_{j2}^{|lam2|}(s2).
A rank-one section s(xi) = g(v.xi), g of degree d and characteristic (g1, g2) (theta1d), lies in (d v v^T, g1 v, g2 v)."""
import numpy as np
from numpy.polynomial.hermite import hermgauss
from math import pi, sqrt
from itertools import product as iprod

def hn(J, x):
    x = np.asarray(x, float); out = np.zeros((J,) + x.shape); out[0] = 1.0
    if J > 1: out[1] = sqrt(2.0) * x
    for j in range(1, J - 1):
        out[j + 1] = sqrt(2.0 / (j + 1)) * x * out[j] - sqrt(j / (j + 1)) * out[j - 1]
    return out

def frac(c): return np.array([float(x) - np.floor(float(x) + 1e-12) for x in c])

class Bundle:
    def __init__(self, N, c1=(0, 0), c2=(0, 0)):
        self.N = np.array(N, dtype=float); self.Ni = np.linalg.inv(self.N)
        self.c1, self.c2 = frac(c1), frac(c2)
        lam, R = np.linalg.eigh(self.N)
        if np.linalg.det(R) < 0: R[:, 1] *= -1
        self.lam, self.R = lam, R
        self.sdet = int(round(np.linalg.det(self.N))); self.det = abs(self.sdet)
        Ni = np.array(N, dtype=int); self.adj = np.array([[Ni[1, 1], -Ni[0, 1]], [-Ni[1, 0], Ni[0, 0]]])
        Rbox = int(1.5 * max(abs(lam))) + 3
        while True:
            reps, seen = [], {}
            rng = range(-Rbox, Rbox + 1)
            for m in sorted(iprod(rng, rng), key=lambda v: (v[0] + self.c1[0]) ** 2 + (v[1] + self.c1[1]) ** 2):
                key = self._key(np.array(m))
                if key not in seen:
                    seen[key] = len(reps); reps.append(np.array(m) + self.c1)
                if len(reps) == self.det: break
            if len(reps) == self.det: break
            Rbox *= 2
        assert len(reps) == self.det
        self.reps, self.keymap = reps, seen
        self.keyarr = np.full(self.det * self.det, -1, dtype=np.int64)
        for (a, b), idx in seen.items(): self.keyarr[a * self.det + b] = idx
    def cls_many(self, K):
        """Class indices of the rows of K (array (S, 2)), vectorised."""
        M = np.round(np.asarray(K) - self.c1).astype(np.int64)
        keys = (M @ self.adj.T) * (1 if self.sdet > 0 else -1)
        keys %= self.det
        out = self.keyarr[keys[:, 0] * self.det + keys[:, 1]]
        assert np.all(out >= 0)
        return out
    def _key(self, m):
        return tuple(int(v) % self.det for v in (self.adj @ m) * (1 if self.sdet > 0 else -1))
    def cls(self, k):
        m = np.round(np.asarray(k) - self.c1).astype(int)
        assert np.allclose(np.asarray(k) - self.c1, m, atol=1e-9)
        return self.keymap[self._key(m)]
    def Q(self): return self.R @ np.diag(np.abs(self.lam)) @ self.R.T
    def poly(self, J, t):
        """[J*J, npts] Hermite parts (no Gaussian) of the basis at points t (2, npts)."""
        s = self.R.T @ t
        h1 = (2 * abs(self.lam[0])) ** 0.25 * hn(J, np.sqrt(2 * pi * abs(self.lam[0])) * s[0])
        h2 = (2 * abs(self.lam[1])) ** 0.25 * hn(J, np.sqrt(2 * pi * abs(self.lam[1])) * s[1])
        return (h1[:, None, :] * h2[None, :, :]).reshape(J * J, -1)
    def gauss(self, t):
        s = self.R.T @ t
        return np.exp(-pi * (abs(self.lam[0]) * s[0] ** 2 + abs(self.lam[1]) * s[1] ** 2))
    def ground_degree(self): return int(np.sum(self.lam < 0))

_BCACHE = {}
def cbundle(N, c1=(0, 0), c2=(0, 0)):
    key = (tuple(np.round(np.array(N, float).ravel(), 9)), tuple(np.round(frac(c1), 9)), tuple(np.round(frac(c2), 9)))
    if key not in _BCACHE: _BCACHE[key] = Bundle(N, c1, c2)
    return _BCACHE[key]

def add_char(*cs): return frac(np.sum([np.asarray(c, float) for c in cs], axis=0))

def evaluate(B, T, xi, mmax=6):
    """Value at xi (complex 2-vector) of the section with tensor T[class, J*J]."""
    J = int(round(sqrt(T.shape[1]))); x, y = xi.real, xi.imag; val = 0j
    for a, r in enumerate(B.reps):
        for m in iprod(range(-mmax, mmax + 1), repeat=2):
            k = r + B.N @ np.array(m, float)
            t = (y + B.Ni @ k)[:, None]
            g = B.gauss(t)[0]
            if g < 1e-30: continue
            val += (np.exp(pi * y @ B.N @ y) * np.exp(-2j * pi * B.c2 @ B.Ni @ k) * np.exp(2j * pi * k @ x)
                    * g * (T[a] @ B.poly(J, t)[:, 0]))
    return val

class Rank1:
    """s(xi) = g(v.xi), g holomorphic of degree d, characteristic (g1, g2), Zak coefficients c[b] (theta1d)."""
    def __init__(self, d, v, g1, g2, c):
        self.d, self.v, self.g1, self.g2, self.c = d, np.array(v, float), g1, g2, np.asarray(c, complex)
        self.N = d * np.outer(self.v, self.v); self.c1 = frac(g1 * self.v); self.c2 = frac(g2 * self.v)

def mul_rank1(s, B1, T, Jout, kwin=6, cut=60.0):
    """Product s * F, F = (B1, T[class, J*J]); returns (B, out[class, Jout*Jout]) with B = (N1 + s.N, c1 + s.c1, c2 + s.c2)."""
    J1 = int(round(sqrt(T.shape[1])))
    B = Bundle(B1.N + s.N, add_char(B1.c1, s.c1), add_char(B1.c2, s.c2))
    Q1, Q = B1.Q(), B.Q(); v, d = s.v, s.d
    Qt = d * np.outer(v, v) + Q1 + Q; w, V = np.linalg.eigh(Qt)
    NG = J1 + Jout + 3
    xg, wg = hermgauss(NG); X = np.array(list(iprod(xg, xg))).T; W = np.array([a * b for a, b in iprod(wg, wg)])
    out = np.zeros((B.det, Jout * Jout), complex)
    c2t = B.c2
    for A, K in enumerate(B.reps):
        k0 = d * (v @ B.Ni @ K)
        for kk in range(int(np.floor(k0 - s.g1)) - kwin * d, int(np.ceil(k0 - s.g1)) + kwin * d + 1):
            k = s.g1 + kk
            b = int(round(k - s.g1)) % d
            if s.c[b] == 0: continue
            Kp = K - k * v
            ap = B1.cls(Kp)
            sig1 = k / d - v @ B.Ni @ K
            sig2 = B1.Ni @ Kp - B.Ni @ K
            bl = d * sig1 * v + Q1 @ sig2
            t0 = -np.linalg.solve(Qt, bl)
            Cg = d * sig1 ** 2 + sig2 @ Q1 @ sig2 - bl @ np.linalg.solve(Qt, bl)
            if pi * Cg > cut: continue
            t = t0[:, None] + V @ (X / np.sqrt(pi * w)[:, None])
            ph = np.exp(-2j * pi * (s.g2 * k / d + B1.c2 @ B1.Ni @ Kp - c2t @ B.Ni @ K))
            p0 = (2 * d) ** 0.25                                        # psi_0^{(d)} without its Gaussian
            p1 = B1.poly(J1, t + sig2[:, None]); p3 = B.poly(Jout, t)
            fac = np.exp(-pi * Cg) / (pi * sqrt(w[0] * w[1]))
            out[A] += ph * s.c[b] * p0 * fac * np.einsum('g,ig,kg,i->k', W, p1, p3, T[ap], optimize=True)
    return B, out
