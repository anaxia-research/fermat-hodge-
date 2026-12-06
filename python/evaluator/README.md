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
   form types, hh = ph = h·ip = 0 to 5·10⁻¹⁶, and the Leibniz rule to 10⁻⁹. (b) Done: Hom complexes between line bundles and Koszul cones (`cone.py`, on the batched
   backend `bsurf.py`): components (i, j, f), products with Koszul signs, D = ∂̄ + δ′, the perturbed retraction
   h′ = Σ(−hδ′)ᵏh, i′, p′, d_H = pδ′i′, and the root projection p_ε of Lemma m:lem-rootproj (restriction to the
   curve, harmonic projection along it). Class spaces are computed as ker d_H ⟂ im d_H (`classes.py`).
   Checks (`test_bsurf.json`, `test_cone.json`): the batched operations agree with the closed forms to 5·10⁻¹⁰;
   on Hom complexes between cones, degenerate ones included, Dh′ + h′D = 1 − i′p′ to 7·10⁻¹⁰, p′i′ = 1 to 3·10⁻¹⁶,
   h′i′ = p′h′ = h′h′ = 0 to 10⁻¹⁷, Leibniz to 6·10⁻⁹, p_ε(Dψ) = 0 to 4·10⁻¹⁹; D² = 0 to 1.5·10⁻⁶, the error of the
   finite-difference ∂̄, which the trees do not use.
   Acceptance (`h67.py`, `b1c1.py`, `b3var.py`; results in the `.json` and `.log` files):
   - **H.67 reproduced.** The term is evaluated as p_ε(h′((σ·Θ)·h′(e·η))·x₈) with all components kept and the
     leaves i′(c). The generic class spaces of the entry and exit coincide with C₁ ⊗ H⁰ of the reference (largest
     principal angle 3·10⁻⁸), d_H vanishes on K₁ ⊗ K₂ (10⁻¹⁰), the 16 step classes are D-cocycles (3·10⁻¹⁰) whose
     (−1,0) components lie in span(W₄, ω₀) (residual 7·10⁻⁹, no g₄ part). The cover tensor and the B₃ tensor agree
     with `../entry/b3factor.py odd` to 7.6·10⁻¹⁰ and 7.3·10⁻¹⁰, up to an overall sign −1 that comes from the sign
     convention of the cone complexes; line ξ₁ = 0: norm 0.740810, rank 8, top singular value 0.740603
     (reference 0.740810, 8, 0.740603). The part in H¹(O_Γ) is 0.
   - **H.69 (ii), diagonal curves.** The factor c on B₁ (edges ip, ip, ip, h, h, ip, p), random cover classes and
     staircases: |c| ≤ 2·10⁻¹¹ for Γ_P = Γ(1) with Γ_R = Γ(±1); for Γ_P = Γ_R = Γ(−1), |c| = 0.30 and 0.078, and
     ≤ 2·10⁻¹¹ when x₃ is even under ξ₂ ↦ −ξ₂; ≤ 8·10⁻¹² for Γ_P = Γ(−1), Γ_R = Γ(1).
   - **H.69 (iii), diagonal curves.** On B₃ with (Γ_P, Γ_Q) = (Γ(1), Γ(−1)) and Γ_R = Γ(±1): |V| ≤ 4·10⁻¹¹ on
     ϑ_L¹⁵ against 3.7·10³ and 4.0·10³ on the odd staircase (same random cover classes, unnormalised). With
     (Γ(−1), Γ(1)) and Γ_R = Γ(−1): |V| = 4·10⁻¹¹ even for a random staircase. With (Γ(−1), Γ(1)) and
     Γ_R = Γ(1): |V| = 9·10⁻¹⁰ on ϑ_L¹⁵ and 7·10⁻¹¹ on the odd staircase, but 1.4·10⁴ on a random deck-invariant
     staircase (and 4.9·10³ on a random cover tensor), all with random cover classes. H.69 (iii) asserts vanishing
     for every staircase on the classes of B₃, which are deck-invariant; this case is **open** until it is rerun
     with invariant entry, exit, fall and step classes (`b3var_inv.log`).
   - **Not yet reproduced.** H.69 (iii) for Γ_R = Γ(±i) (norm 1.1292) and H.70 (0.09819 on B₁, 0.001956 on B₂,
     0.06337 on B₃): the factors on B₂ and B₃ have Γ_R = Γ(±i), which needs the two-dimensional model (stage 2c);
     the B₁ number needs the deck-invariant classes of B₁ in the normalisation of `../entry/heisen.py`.
   (c) Next: the two-dimensional model for Γ(±i) (`../twocurve/`), invariant classes, then H.70.
3. **The block (3,0,3)**, with (3,3,0) from it by the reshuffle.
4. **The rank test** against the mirror count, sector by sector.

The constructions are Deep Bhattacharjee's.
