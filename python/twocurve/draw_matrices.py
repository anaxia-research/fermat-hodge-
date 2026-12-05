"""Figures of the matrices of Appendix H: the mirror matrix M(t) of the 64 threefolds and its mirror M(-t) at t = 1,
the global matrix of the chi = -114 target, and the magic mirror matrix by characters."""
import numpy as np, itertools
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.colors import ListedColormap, BoundaryNorm, SymLogNorm
from matplotlib.patches import Rectangle
plt.rcParams.update({'font.family': 'serif', 'font.serif': ['DejaVu Serif'], 'mathtext.fontset': 'dejavuserif', 'font.size': 9})
OUT = '/home/claude/rounds/hodge6/work/figures/'
words = list(itertools.product(range(4), repeat=3))
def P(t):
    d = {0: (1 + t) ** 2, 1: 2 * t, 2: 4 * t, 3: 2 * t}
    return np.array([[d[(b - a) % 4] for b in range(4)] for a in range(4)], float)
def M(t):
    p = P(t); return np.kron(np.kron(p, p), p)
signed = [sum(w) % 2 == 0 for w in words]; cval = [0 if sum(w) % 4 == 0 else 1 for w in words]

# ---------- Figure 1: M(1) and M(-1), 64 x 64 ----------
fig, axs = plt.subplots(1, 2, figsize=(7.2, 3.75))
A, B = M(1.0), M(-1.0)
cmA = ListedColormap(['#c7d9e8', '#7fa9cf', '#3b6ea5', '#173f6b'])
normA = BoundaryNorm([4, 12, 24, 48, 100], cmA.N)
imA = axs[0].imshow(A, cmap=cmA, norm=normA, interpolation='nearest')
cmB = ListedColormap(['#7a1f1f', '#c0504d', '#e8a09a', '#f6dcd8', '#f2efe6'])
normB = BoundaryNorm([-100, -48, -24, -12, -4, 1], cmB.N)
imB = axs[1].imshow(B, cmap=cmB, norm=normB, interpolation='nearest')
for ax, title in ((axs[0], r'$M(1)$: $\dim\,\mathrm{Ext}^{*}(\mathcal{O}_{Z_\zeta},\mathcal{O}_{Z_{\zeta^\prime}})$'),
                  (axs[1], r'$M(-1)=\chi(\mathcal{O}_{Z_\zeta},\mathcal{O}_{Z_{\zeta^\prime}})=\sum_k\mathrm{tr}(\iota\,|\,\mathrm{Ext}^k)$')):
    ax.set_title(title, fontsize=8.5)
    for k in (16, 32, 48): ax.axhline(k - .5, color='k', lw=.6); ax.axvline(k - .5, color='k', lw=.6)
    for k in range(4, 64, 4): ax.axhline(k - .5, color='k', lw=.15); ax.axvline(k - .5, color='k', lw=.15)
    ax.set_xticks([8, 24, 40, 56]); ax.set_xticklabels([r'$\zeta_1=1$', r'$i$', r'$-1$', r'$-i$'])
    ax.set_yticks([8, 24, 40, 56]); ax.set_yticklabels([r'$1$', r'$i$', r'$-1$', r'$-i$'])
    # chess marks: the 32 signed threefolds, white c = 0, black c = 1
    for i, w in enumerate(words):
        if signed[i]:
            ax.add_patch(Rectangle((64.3, i - .5), 2.2, 1, facecolor='white' if cval[i] == 0 else 'black', edgecolor='k', lw=.2, clip_on=False))
            ax.add_patch(Rectangle((i - .5, 64.3), 1, 2.2, facecolor='white' if cval[i] == 0 else 'black', edgecolor='k', lw=.2, clip_on=False))
    ax.set_xlim(-.5, 63.5); ax.set_ylim(63.5, -.5); ax.tick_params(axis='x', pad=13, labelsize=7.5); ax.tick_params(axis='y', labelsize=7.5)
cb = fig.colorbar(imA, ax=axs[0], fraction=.046, pad=.1, ticks=[8, 18, 36, 74]); cb.ax.set_yticklabels(['8', '16', '32', '64'], fontsize=7)
cb = fig.colorbar(imB, ax=axs[1], fraction=.046, pad=.1, ticks=[-74, -36, -18, -8, -1.5]); cb.ax.set_yticklabels(['-64', '-32', '-16', '-8', '0'], fontsize=7)
plt.tight_layout(); plt.savefig(OUT + 'fig_mirrorboard.pdf', bbox_inches='tight'); plt.close()

# ---------- Figure 2: the global matrix of the target, 40 x 40, G(-1) ----------
U = [1, 1j, -1, -1j]
G = [z for z in itertools.product(range(4), repeat=3) if sum(z) % 2 == 0]
T0 = [z for z in G if all(a % 2 == 0 for a in z)]
pieces = [('Z', z, -1, 2 + (0 if sum(z) % 4 == 0 else 1)) for z in T0] + \
         [('Z', z, 18, 4 + (0 if sum(z) % 4 == 0 else 1)) for z in G if z not in T0] + \
         [('L', None, l, s) for l, s in zip((0, 1, 2, 4, 10, 12, 13, 15), (0, 1, 1, 2, 2, 3, 3, 4))]
INT = {0: 0, 1: 2, 2: 4, 3: 2}
def chiB(X, Y, c):
    if X[0] == 'L' and Y[0] == 'L': return (Y[2] - X[2]) ** 2
    if X[0] == 'L': return 2 * (Y[2] - X[2])
    if Y[0] == 'L': return 2 * (X[2] - Y[2])
    return -INT[(Y[1][c] - X[1][c]) % 4]
Gm = np.array([[(-1) ** abs(X[3] - Y[3]) * chiB(X, Y, 0) * chiB(X, Y, 1) * chiB(X, Y, 2) for Y in pieces] for X in pieces], float)
assert round(Gm.sum()) == -114 and round(Gm[:32, :32].sum()) == 2048 and round(Gm[32:, 32:].sum()) == -2162
fig, ax = plt.subplots(figsize=(4.9, 4.3))
im = ax.imshow(Gm, cmap='RdBu_r', norm=SymLogNorm(linthresh=1, vmin=-1.2e7, vmax=1.2e7), interpolation='nearest')
ax.axhline(31.5, color='k', lw=.8); ax.axvline(31.5, color='k', lw=.8)
ax.axhline(7.5, color='k', lw=.3, ls=':'); ax.axvline(7.5, color='k', lw=.3, ls=':')
ax.set_xticks([3.5, 19.5, 35.5]); ax.set_xticklabels([r'$T_0$, twist $k$', r'$G\setminus T_0$, twist $k^\prime$', r'$L^{\lambda_i}$'], fontsize=7.5)
ax.set_yticks([3.5, 19.5, 35.5]); ax.set_yticklabels([r'$T_0$', r'$G\setminus T_0$', r'$L^{\lambda_i}$'], fontsize=7.5)
ax.text(15.5, 15.5, r'$\Sigma=2048$', ha='center', va='center', fontsize=9, bbox=dict(fc='white', ec='none', alpha=.8))
ax.text(35.5, 15.5, r'$\Sigma=0$', ha='center', va='center', fontsize=8, bbox=dict(fc='white', ec='none', alpha=.8))
ax.text(15.5, 35.5, r'$\Sigma=0$', ha='center', va='center', fontsize=8, bbox=dict(fc='white', ec='none', alpha=.8))
ax.text(35.5, 35.5, r'$\Sigma=-2162$', ha='center', va='center', fontsize=7.5, bbox=dict(fc='white', ec='none', alpha=.8))
cb = fig.colorbar(im, ax=ax, fraction=.046, pad=.03); cb.ax.tick_params(labelsize=7)
ax.set_title(r'$G(-1)$: Euler characteristics $\chi(\mathcal{E}_i,\mathcal{E}_j)$, total $-114$', fontsize=8.5)
plt.tight_layout(); plt.savefig(OUT + 'fig_globalmatrix.pdf', bbox_inches='tight'); plt.close()

# ---------- Figure 3: Ext^2 of the signed threefolds by character, four slices xi_3 = 0..3 ----------
F = np.load('magic_F.npy'); E2 = F[3]
fig, axs = plt.subplots(1, 4, figsize=(7.2, 2.2))
for c in range(4):
    ax = axs[c]; S = E2[:, :, c]
    par = np.array([[(a + b + c) % 2 for b in range(4)] for a in range(4)])
    ax.imshow(np.where(par == 0, 0.0, 1.0), cmap=ListedColormap(['#e7f0e1', '#f3e2e2']), vmin=0, vmax=1)
    for a in range(4):
        for b in range(4):
            ax.text(b, a, str(int(S[a, b])), ha='center', va='center', fontsize=7.5, fontweight='bold' if S[a, b] else 'normal',
                    color='k' if S[a, b] else '#999999')
    ax.set_xticks(range(4)); ax.set_yticks(range(4)); ax.set_xticklabels(range(4), fontsize=7); ax.set_yticklabels(range(4), fontsize=7)
    ax.set_xlabel(r'$\xi_2$', fontsize=8); ax.set_ylabel(r'$\xi_1$', fontsize=8) if c == 0 else None
    ax.set_title(r'$\xi_3=%d$' % c, fontsize=8.5)
plt.tight_layout(); plt.savefig(OUT + 'fig_magicsectors.pdf', bbox_inches='tight'); plt.close()
print('figures written; check sums:', int(E2.sum()), int(E2[np.add.outer(np.add.outer(np.arange(4), np.arange(4)), np.arange(4)) % 2 == 0].sum()))
