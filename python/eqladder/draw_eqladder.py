"""Figure: the sector ladder U_xi (upper row) and the sector Euler characteristics chi_xi(E,E) of the chi = -114 target
at the Koszul linearisation (lower row), in four slices xi_3 = 0..3; red cells exceed the bound."""
import numpy as np, json, itertools
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.colors import ListedColormap
plt.rcParams.update({'font.family': 'serif', 'font.serif': ['DejaVu Serif'], 'mathtext.fontset': 'dejavuserif', 'font.size': 9})
OUT = './'
nat = json.load(open('natural_sectors.json'))
V = {tuple(int(x) for x in k.strip('()').split(',')): v for k, v in nat.items()}
fig, axs = plt.subplots(2, 4, figsize=(7.2, 4.1))
for c in range(4):
    for row in range(2):
        ax = axs[row, c]
        col = np.zeros((4, 4))
        for a in range(4):
            for b in range(4):
                chi, u = V[(a, b, c)]
                if row == 0: col[a, b] = 0 if u == 0 else (1 if u > 0 else 2)
                else: col[a, b] = 3 if chi > u else 4
        cmap = ListedColormap(['#eeeeee', '#dcebd5', '#f1d9d4', '#e9a99f', '#d6e6f2'])
        ax.imshow(col, cmap=cmap, vmin=0, vmax=4)
        for a in range(4):
            for b in range(4):
                chi, u = V[(a, b, c)]
                txt = str(u) if row == 0 else str(chi)
                ax.text(b, a, txt, ha='center', va='center', fontsize=7.5 if row == 0 else 6.2,
                        color='#888888' if (row == 0 and u == 0) else 'k')
        ax.set_xticks(range(4)); ax.set_yticks(range(4)); ax.set_xticklabels(range(4), fontsize=7); ax.set_yticklabels(range(4), fontsize=7)
        ax.set_xlabel(r'$\xi_2$', fontsize=8)
        if c == 0: ax.set_ylabel((r'$U_\xi$' if row == 0 else r'$\chi_\xi(\mathcal{E},\mathcal{E})$') + '\n' + r'$\xi_1$', fontsize=8)
        ax.set_title(r'$\xi_3=%d$' % c, fontsize=8.5)
plt.tight_layout(); plt.savefig(OUT + 'fig_eqladder.pdf', bbox_inches='tight'); plt.close()
print('U total', sum(v[1] for v in V.values()), ' chi total', sum(v[0] for v in V.values()), ' red', sum(1 for v in V.values() if v[0] > v[1]))
