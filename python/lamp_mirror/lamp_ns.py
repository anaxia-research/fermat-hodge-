# The Neron-Severi part of the lamp class at sigma_0: kappa_0 - kappa_0^tr = sum_{j=3..6} e_j^vee (x) [KS_{e_j}],
# where KS_{e_j}: x -> e_j x e_1 is J-linear (J = e1e2), i.e. a matrix in M_8(Q(i)) in the basis w_1..w_8 of
# Lemma "Signs on the lamp"(iii).  Each is a Hodge class on C_0 x C_0^vee = E_0^16, a combination of graph divisors.
import json
exec(open('lamp_symmetry.py').read().split("print(json.dumps(res")[0])
import sympy as sp
out = {}
for j in range(2, 6):
    Mq = Bq.inv() * KSm[j] * Bq                       # 16x16 in (w, Jw)
    A = Mq[:8, :8]; Bm = Mq[8:, :8]
    assert Mq[:8, 8:] == -Bm and Mq[8:, 8:] == A          # J-linear: A + iB
    Z = A + sp.I * Bm
    out['e%d' % (j + 1)] = dict(matrix=[[str(sp.nsimplify(Z[a, b])) for b in range(8)] for a in range(8)],
                                 rank=int(Z.rank()), square=str(sp.simplify((Z * Z)[0, 0])),
                                 nonzero_entries=int(sum(1 for a in range(8) for b in range(8) if Z[a, b] != 0)))
    print('KS_e%d in M_8(Q(i)): rank %d, entries %d, Z^2 = %s * Id: %s' % (j + 1, Z.rank(), out['e%d' % (j + 1)]['nonzero_entries'],
          sp.simplify((Z * Z)[0, 0]), Z * Z == (Z * Z)[0, 0] * sp.eye(8)))
json.dump(out, open('lamp_ns.json', 'w'), indent=1)
