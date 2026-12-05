# The equivariant ladder (Section H.17)

Programs behind Proposition H.56, Lemma H.57, Theorems H.58 and H.60, Proposition H.61, Remarks H.59 and H.62 and Figure 30 of
*Hodge Conjecture for Abelian Varieties* (D. Bhattacharjee, U. Bhattacharya). The constructions are
Deep Bhattacharjee's.

Run them from this folder, in this order. The first three write the data files the others read.

| Program | What it does |
|---|---|
| `sector_ladder.py` | Ranks r_k(ξ) of the contraction into the target in each of the 64 sectors of G = μ₄³ (exact, modulo 998244353), and the bounds U_ξ; writes `ladder_sectors.json` |
| `lefschetz.py` | Equivariant Euler characteristics χ_u on B = E₀ × E₀ by the holomorphic Lefschetz formula; checks them against every character of Proposition H.53 and Theorem H.54 |
| `target_sectors.py` | χ_g(P_i, P_j) for the forty pieces and all 64 elements g (writes `chi_g_pairs.npy`); the sector values for the Koszul structures: 32 sectors over the bound |
| `kappa_search.py` | Sector multiplicities c_ij(ξ) of the pairs (writes `c_sectors.npy` on import); annealing over the twists |
| `lines_only.py` | Theorem H.58(ii): threefolds invisible on G[2]; all 8⁷ twists of the line bundles fail; smallest excess 15264/8 = 1908 |
| `deduce_iota.py`, `iota_window.py` | Theorem H.58(iii): the window at ι allows only χ_ι = 322 |
| `valuesets.py`, `values_single.py` | Exact value sets of χ_g for the involutions, one at a time |
| `joint_lines.py`, `joint_step2.py`, `joint_step3.py`, `joint_csp.py` | The 1312 surviving line twists, the family key vectors and the key-level constraint problem (satisfiable) |
| `exact2.py`, `exact2_pruned.py` | Exact CP-SAT models of the G[2] bounds; `python3 exact2.py control` and `python3 exact2.py i2i3` give two witnesses; the pruned full model did not finish |
| `subgroups.py`, `sub_anneal.py`, `sub_anneal2.py`, `tabu.py`, `pair_lp.py` | Searches and relaxations; best total excess for all of G is 1946 |
| `verify_witnesses.py`, `witness4.py`, `permute_witnesses.py` | Witnesses for every proper subgroup of G[2], carried by permutations of the surfaces and checked from c_ij; results in `witnesses_final.json` and `witnesses/` |
| `walsh_basis.py` | The involution forms in Walsh coordinates of the families: which coefficients enter, the line coupling only at ν = (1,1,1), the cross-family pattern (Theorem H.60(i)) |
| `walsh_exact.py` | Exact CP-SAT decision of the eight G[2] bounds over all twists, line twists up to permutation (256): feasible; the witness is `g2_witness.npy` (Theorem H.60(ii)) |
| `walsh_full.py`, `walsh_sub.py` | The exact model of all 64 bounds (3868 products) and its restriction to a subgroup; not decided |
| `count_single.py` | Counts of class vectors and twist patterns within the windows for one line configuration |
| `draw_eqladder.py` | Figure 30 |

Requirements: Python 3 with NumPy, SciPy, Matplotlib and OR-Tools (`pip install ortools`).
