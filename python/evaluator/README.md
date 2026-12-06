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
     (Γ(−1), Γ(1)) and Γ_R = Γ(−1): |V| = 4·10⁻¹¹ even for random cover classes and staircases.
     (Γ(−1), Γ(1)) and Γ_R = Γ(1), **on deck-invariant classes** (`invb3.py`; invariant dimensions 2, 6, 38, 4;
     deck operators involutive, commuting and d_H-equivariant to 5·10⁻¹⁴; for the H.67 configuration they give the
     reference dimensions 2, 6, 4, 4): two random sections of L¹⁵ on B₃ of norm one give |V| = 6.88 and 0.737, the
     line values obeying the deck relation to 2·10⁻¹⁴; ϑ_L¹⁵ gives 3·10⁻¹⁴. So the vanishing "for every staircase"
     claimed in H.69 (iii) **fails** for this case; the paper now states the corrected counts (H.69 (iv): 208 trees
     vanish for every staircase by (ii)–(iii); H.70 (i): 352, plus 16 that vanish on the symmetric staircases and
     enter the Heisenberg pencil only at order t³, so C₂ is unchanged).
   - **Γ(±i) and H.70, rerun with the original two-dimensional-model programs** (`../entry/b3general.py`,
     `../entry/heisen.py`, R1 = −1): 1.129227 for ϑ_L¹⁵ (H.69 (iii)); leading factors 0.09819, 0.001956, 0.06337
     for both curve combinations (H.70). The general evaluator does not yet treat Γ(±i).
   - **Stage 2c (`stage2c.py`, `stage2c_result.json`).** For Γ_R = Γ(±i) only the exit and fall classes see Γ_R (the
     fall enters through its components from slot 0 of R, built from the class with s_Q alone), so these class
     spaces come from the two-dimensional model and the rest of the tree is evaluated here. Against the formula of
     `../entry/b3general.py` for (Γ(1), Γ(−1)): 6.8·10⁻¹⁰, 7.6·10⁻¹⁰, 7.0·10⁻¹⁰, 5.3·10⁻¹⁰ (Γ(i), Γ(−i); ϑ_L¹⁵, odd),
     sign −1 as for H.67. The 16 open trees, (Γ(−1), Γ(1)) and Γ_R = Γ(±i) on B₃, invariant classes, random sections
     of L¹⁵ on B₃: |V| = 0.444 and 0.329 (deck relation 10⁻¹⁴); on ϑ_L¹⁵ 1·10⁻¹⁰ and 4·10⁻¹⁰. So their B₃ factor does
     not vanish for general staircases; it does vanish at t = 0 of the Heisenberg pencil.
   - Earlier note: Only the exit and fall
     class spaces see Γ_R (the (0, j) components of the fall cocycle are diagonal), so 2c can import those class
     spaces from the two-dimensional model and evaluate the rest of the tree here.
   (c) Next: the two-dimensional model for Γ(±i) (`../twocurve/`), invariant classes, then H.70.
3. **The block (3,0,3)**, with (3,3,0) from it by the reshuffle. (a) Census (`stage3/terms_P_101_prime.json`): 19 968
   trees in 29 shapes. (b) The root projection p′ of Lemma m:lem-rootproj (`cone.root`, `cone.root_product`; the edge
   i′p′ is `cone.ipp`): p′ is p_ε of the transposed endomorphism on the dual cone, so it reads the components leaving
   slot −1 (slot (−1,−1) in degree 0 and for H¹(O_Γ), slot (−1,0) for H⁰(N_Γ), the latter shared with p_ε). Checks
   (`test_root.py`, `test_root.json`), on both curves Γ(±1): p′(Dψ) = 0 to 1.3·10⁻¹⁵ in every part; the product
   formula agrees with p′ of the formed product to 2·10⁻¹²; on the classes of End(P) (4 in degree 0, 8 in degree 1
   on the cover) c ↦ p′(i′c) has full rank and equals c ↦ p_ε(i′c) to 1.3·10⁻¹⁶, sign +1, so the two roots are the
   same isomorphism on cohomology and differ only off the cocycles. (c) First evaluations with p′ (`stage3/`): the H.67 term reads only H⁰(N) on B₃, so p′ = p_ε there, and it
   vanishes at θ¹⁵ (5·10⁻¹⁵, `b3_prime_probe.json`). The first H¹-reading tree, B₃ factor p′(x₁ T h′(x₅ h′(x₆x₇)) x₈) with
   T = x₂x₃x₄ ∈ H⁰(L¹²), is evaluated in bounded memory by `b3_prime_probe3.py` (the products of degree 30 are never
   formed: point values of the normal factors multiply, the mean along the lines is taken against all SVD terms of T at
   once; check against `cone.root_product` 2·10⁻¹⁰; 100 s per staircase, 5 GB): the H¹ part needs Γ_P = Γ_Q; for
   Γ_P = Γ_Q = Γ_R = Γ(1) random invariant sections give |N| = 3.11, |H¹| = 0.0955 (rank 1 each in the step), for Γ_R = Γ(−1)
   0.255 and 0.0078; at the θ-power staircase both vanish (≤ 4·10⁻¹⁵).
4. **The rank test** against the mirror count, sector by sector.

The constructions are Deep Bhattacharjee's.
