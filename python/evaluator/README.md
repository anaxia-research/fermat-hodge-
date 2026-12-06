# General surface evaluator (in progress)

The decisive computation for the first obstruction at h = 1 needs the values of the trees of the block (3,0,3) with
the root projection p′ (Proposition H.72, Remark H.73): 29 tree shapes, about 1490 surface factors. The earlier
programs (`../entry/b3factor.py`, `b12factor.py`, `heisen.py`) evaluate one hand-reduced shape each. This directory
builds a general evaluator in four checked stages:

1. **One curve** (`curve1d.py`, done): products, the Dolbeault homotopy h = D⁺ and the projections for arbitrary
   profiles on E₀ = ℂ/ℤ[i], so that nested homotopies h(A · h(B)) can be evaluated. Checked by `test_curve1d.py`
   against the closed forms of `../entry/zak1d.py`: products to 5·10⁻¹⁰, homotopies to 4·10⁻¹⁰, and on a nested
   source D h F = F (degree 6) and D h F = F − pF (degree −6) to 6·10⁻⁹ (`test_curve1d.json`). Degree-0 (flat)
   factors, which the degenerate bundles of the surfaces produce, are stored by their Fourier coefficients:
   ∂̄ h = 1 − p exactly, the product of degrees d and −d agrees with pointwise values to 4·10⁻¹¹ and its mean with
   the formula of `zak1d.py` to 3·10⁻¹², and flat × degree d agrees pointwise to 1.3·10⁻¹⁰ (`test_flat.py`,
   `test_flat.json`).
2. **One surface.** (a) Done: `surface_pm.py`, elements of the Dolbeault complexes of diagonal line bundles on
   E₀ × E₀ as sums of tensor terms, with ∂̄, the Künneth homotopy h₁ ⊗ 1 + i₁p₁ ⊗ h₂, ip and products with Koszul
   signs; `test_surface_pm.py` checks ∂̄h + h∂̄ = 1 − ip to 10⁻⁹ on five bundles (degenerate ones included) and all
   form types, hh = ph = h·ip = 0 to 5·10⁻¹⁶, and the Leibniz rule to 10⁻⁹. (b) Next: Hom complexes between line bundles and Koszul cones with slot components (i, j, f), products,
   the Koszul-perturbed homotopy, i p and the root projection p′; accepted only if it reproduces Propositions H.67
   (0.74081), H.69 (c₁ = 0) and H.70 (0.09819, 0.001956, 0.06337).
3. **The block (3,0,3)**, with (3,3,0) from it by the reshuffle.
4. **The rank test** against the mirror count, sector by sector.

The constructions are Deep Bhattacharjee's.
