# The mirror of the lamp

Computations for the section "The mirror of the lamp" of the paper: D. Bhattacharjee's mirror construction
(the Bhattacharjee mirror criterion and mirror matrix for Weil sixfolds) carried over to the lamp, the
Kuga–Satake correspondence of a K3 surface of Picard number sixteen.

| script | what it checks | result |
|---|---|---|
| `lamp_symmetry.py` | exact rational Clifford algebra of T = <1,1,-1,-2,-5,-10>: the central unit u = e1…e6/10 of C⁺(T) has u² = −1, commutes with every complex structure of the family and with the right multiplications, and reverses the Kuga–Satake class; KS_{e1} is a Q(i)-antilinear involution, so the transcendental part of the class at σ₀ splits along eight Q(i)-lines | all assertions pass (`lamp_symmetry.json`) |
| `lamp_ray.py` | at the Kummer point, each of these eight summands (and each summand of the split lamp) is a rational multiple of the signed sum of ONE selection ζ₁ζ₂ = ±1 or ±i of the pieces {z₁ + ζ₁w = 0, z₂ + ζ₂w′ = 0} | passes in every convention giving the Hodge type of the paper (`lamp_ray.json`) |
| `lamp_mirror_matrix.py` | the Ext groups and their mirror splitting for the transcendental pieces, by the rule for abelian subvarieties and the derived McKay model; validated against the 32 signed threefolds of E₀⁶ (224, 1344, 7456, … and 32, 1152, 2784, …) | split lamp (target 46): Ext² = 664, Ext²₊ = 344; Witt index one (target 514): Ext² = 30112, Ext²₊ = 6560, Ext²₋ = 23552; Ext^{<0} = 0, χ = χ_ι = 0; symmetric gluings only from sign 0 to sign 1 |
| `lamp_mirror_rows.py` | degree-two rows | every row carries 43 (split) or 205 (Witt index one) symmetric dimensions, 15 or 153 on the diagonal |

Run each with `python3 <script>` (sympy, numpy). Each writes a `.json`; the `.log` files are the printed output.
