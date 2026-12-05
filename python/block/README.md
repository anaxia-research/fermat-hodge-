# The decisive terms on one path (Proposition H.63, Remark H.64)

Programs for the entries of the block (3,3,0) of the cancellation matrix on the path
P → L⁰ → L¹ → L⁴ → L¹² → L¹⁵ → R → Q → P with ζ = (1,1,1), (1,i,i), (1,1,−1), k = −1, k′ = 18.
The constructions are Deep Bhattacharjee's.

| Program | What it does |
|---|---|
| `trees.py` | The rules of `../long_paths.py` with the surviving decorated trees recorded: 2, 3, 3 trees reach the mixed components (1,1,0), (1,0,1), (0,1,1) |
| `factors.py` | The three surface factors of every tree (h, i p or identity on each edge, p at the root); writes `decisive_trees.json` |
| `formdeg.py`, `formdeg2.py` | The form-degree rule, then with the cohomological degrees of each bundle (Mumford's index theorem): 3976 → 2560 → 960 root configurations on the paths of length eight |
| `corners.py` | Proposition H.65: components (source slot, target slot, form degree) tracked exactly; 360 on types 8A and 8B, 8608 on type 12 (`python3 corners.py 8A`) |
| `corner_trees.py` | The surviving decorated trees with their surface-3 factors (`python3 corner_trees.py P 101`) |
| `trees_F.py` | The trees of the block (3,3,0) under the form-degree rule |
| `second_edge.py` | On B₃ (Γ(i), Γ(−1)): the innermost edge of `../twocurve/fall.py` and the second edge h(x₅ a) for the nine sections x₅ of L³, with the homotopy identity (six Landau levels; run with `python3 second_edge.py 6`, a second truncation as further arguments) |

Requirements: NumPy and the modules of `../twocurve/`.
