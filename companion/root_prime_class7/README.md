# The Root p′ at E₀⁶ and Torsion-Free Reflection Lattices for the Class −7

Companion to "Hodge Conjecture for Abelian Varieties and Algebraic Weil Classes" (Preprints.org 202602.0462). Its results are now in the main paper (Lemma C.18, Proposition C.19, Remark H.73).
The constructions are Deep Bhattacharjee's.

| Result | Program | Status |
|---|---|---|
| ℓ_p(g) = 0 at every inert p ≥ 7 of ℚ(i) for every element of a μ₄-twisted Weyl group (any rank; A_n with p ∤ n+1) and of a monomial reflection group; so these covers give only the classes −1, −3 | [`python/severn_next_class.py`](../../python/severn_next_class.py) (Smith normal forms, `severn_next_class.json`) | proved (Theorem 3.3, Corollary 3.4); new mathematics, not formalised in Lean |
| A group reaching −7 needs an element of order seven with an odd number of summands ℤ₇[i][ζ₇] on a lattice unimodular at 7; on (18,2) of S₂₀ an untwisted point of order seven does not fit the count | same | proved (Proposition 3.6); the frontier case is not decided |
| The root p′: chain map, equal to p_ε on cohomology; census of the parts it reads; the H.67 term vanishes at θ-powers with p′ | [`python/evaluator/test_root.py`](../../python/evaluator/test_root.py), [`stage3/b3_prime_probe.py`](../../python/evaluator/stage3/b3_prime_probe.py) | computed (Proposition 4.1); the trees with the part H¹(O_Γ) are not yet evaluated (memory) |
