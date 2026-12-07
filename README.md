<p align="center"><img src="assets/banner.svg" alt="Proof of the Hodge Conjecture for Abelian Varieties under the Bhattacharjee Stamp Statement" width="100%"></p>

<p align="center">
  <a href=".github/workflows/lean.yml"><img src="https://github.com/anaxia-research/fermat-hodge-/actions/workflows/lean.yml/badge.svg" alt="Lean build"></a>
  <img src="https://img.shields.io/badge/Lean_4-360_theorems-7c5cff" alt="Lean 4: 360 theorems">
  <img src="https://img.shields.io/badge/axioms-standard_only-22d3ee" alt="Standard axioms only">
  <img src="https://img.shields.io/badge/Julia-52_programs-34d399" alt="Julia: 52 programs">
  <img src="https://img.shields.io/badge/license-MIT-f59e0b" alt="MIT licence">
</p>

# Proof of the Hodge Conjecture for Abelian Varieties under the Bhattacharjee Stamp Statement: Lean 4 Formalization

Lean 4 formalization and machine checks for the paper

**Proof of the Hodge Conjecture for Abelian Varieties under the Bhattacharjee Stamp Statement**

## Authors

- **Deep Bhattacharjee** (corresponding author and head of the project).
  Formerly, Electro-Gravitational Space Propulsion Laboratory (EGSPL),
  Bhubaneswar, Odisha 751030, India; formerly, University of Calcutta (Heramba
  Chandra College), Kolkata 700029, West Bengal, India.
  itsdeep@live.com, d.bhattacharjee@erl-forschung.de.
  ORCID [0000-0003-0466-750X](https://orcid.org/0000-0003-0466-750X).
- **Ushashi Bhattacharya**. Formerly, National Taiwan University, Taipei
  106319, Taiwan. rai.bhattacharya.in@gmail.com.
  ORCID [0009-0002-2254-3914](https://orcid.org/0009-0002-2254-3914).

## What the paper proves

| Statement | Input | Status |
|---|---|---|
| The Hodge conjecture is equivalent to (F2) and (F3′) together, and (F2) is equivalent to (AB); the minimal sets of statements that give the conjecture are exactly {F3}, {L, M}, {L, F3′}, {V, F3′}, {F2, F3′} | none | proved (Lean Section 1) |
| The algebraic locus of a flat Hodge class is either everything or meagre; for Weil classes it is dense | none | proved |
| Every Hodge class on an abelian variety is algebraic on a dense set of its deformations | the CM statement (CM), as a hypothesis | proved given (CM) (Lean Section 12) |
| The Hodge conjecture for every Fermat variety and every product of CM curves | (CM), as a hypothesis | proved given (CM) |
| The Hodge conjecture for B × C, with B of CM type and C of dimension at most five with semisimple Hodge group | (CM), as a hypothesis | proved given (CM) |
| (F2) holds at every CM point and on families of product type; (F2) is equivalent to the algebraic locus being closed in every Shimura family | (CM), as a hypothesis | proved given (CM) (Lean Section 11) |
| The Hodge conjecture on all powers and Hilbert schemes of every K3 surface of Picard number at least 17 | Floccari's theorem | proved |
| The Hodge conjecture on all powers of the Fricke families, N = 5, 7; real multiplication by √6, by Q(ζ₇)⁺ and Q(ζ₉)⁺, and by every Q(√d) in transcendental rank six | none (Floccari for rank six) | proved (Lean Sections 3, 4, 8) |
| The Hodge conjecture on a dense union of curves in every family of K3 surfaces with real multiplication of degree two | Floccari's theorem | proved |
| Weil classes are algebraic on every abelian sixfold of Weil type with complex multiplication; the Hodge conjecture for sixfolds with complex multiplication by KL | Markman's theorem | proved |
| Weil classes are algebraic on dense quaternionic loci of every family of non-split Weil sixfolds | none | proved |
| The discriminant of the Weil factor of a Galois cover of the line is decided by its branch points, one inert prime at a time; the covers with group G32 give non-split Weil sixfolds for Q(sqrt(-3)) of discriminant [-2] whose Weil classes are algebraic on every cover, in a nine-dimensional family | Severn's method (announced) for the last step | lemma proved; inputs computed ([`checks/`](checks)) |
| The sixfold link: real multiplication of Z_K is algebraic, and the link is all or nothing; link classes and the Hodge conjecture on X_t^a × Z_{K,t}^b at every special point | (CM) for the special points | proved; special points given (CM) (Lean Section 9) |
| At E₀⁶ and E₀⁸ no convolution of line bundles meets the polarised criterion, with any group | none | proved (Lean Sections 5, 6, 9) |
| The Bhattacharjee route: a Bhattacharjee bundle at one CM point of a non-split Weil sixfold family makes the Weil classes algebraic on the whole family; orbit transport, Pontryagin towers, the support bound and the survival inequality | none | proved (Lean Sections 13 to 20) |
| The Bhattacharjee mirror criterion: one complex symmetric under x ↦ −x, with dim Ext²₊ = 57, makes the Weil classes of the non-split family algebraic; at E₀⁶, 4672 of the 7456 second-order self-extensions of the 32 signed threefolds are antisymmetric; the mirror survival inequality | none | proved (Lean Section 21) |
| No complex built from one abelian threefold, its image under the units and line bundles has polarised shape; in the Künneth model a stamp cancels the mixed obstructions of its threefolds only through products of order at least six that run through at least four line bundles | none | proved (Lean Section 23) |
| The mirror matrix of the signed n-folds on E₀^{2n} in every dimension, with closed forms for the dimensions, the mirror traces and χ = 2^{4n−1}; the Eisenstein mirror matrix over Q(√−3) | none | proved (Lean Section 23) |
| Consequences: AB gives the conjecture on every variety built from abelian varieties, including Hilbert schemes and generalised Kummer varieties of abelian surfaces and G_mot = MT for abelian varieties; (CM) gives the Tate and Hodge standard conjectures for abelian varieties over finite fields; (F3′) makes every Hodge class absolutely Hodge and motivated and every Hodge locus defined over Q̄; both give the standard conjectures B, C, D in characteristic zero | the named hypothesis | implications proved (Lean Section 22) |
| On an abelian variety the first-order obstruction of a complex is the product of a central twist class and a translation class; a stamp satisfies nine quadratic relations in Ext²; twists act trivially between pieces of different levels | none | proved (Lean Section 24) |
| The line bundles of a stamp contain staircases with Σ(r−2) ≥ 2; all 31 open arrangements of eight and all 165 and 269 admissible states of the two remaining ones pass; the homotopies on a path of length six are shared 1, 1, 2 among the three surfaces | none | proved (Lean Sections 25, 26; state count by program) |
| The Bhattacharjee ladder: dim Extᵏ(E,E) ≥ (1, 12, 57, 112, 57, 12, 1) at E₀⁶ for every complex of polarised shape; a simple stamp has χ ≤ −20, and χ ≠ −20 for threefolds with rank-zero line bundles; two target Chern characters, χ = −130 and −114, in the open arrangements | none | proved (Lean Section 27; ranks by exact modular computation) |
| One twist is not enough: with all threefold pieces at one twist, at most nine line bundles and line-bundle shifts in five consecutive values, every threefold piece needs a staircase of length five and all threefolds sit at one shift; so the signed threefolds at one twist never glue, and both targets above are excluded | none | proved (Lean Section 28; all passages enumerated by program) |
| Two twists: exactly 216 splits of the 32 signed threefolds between two twists keep the polarised shape (the smallest: ζ ∈ {±1}³); with the second arrangement every threefold then lies on a falling path of excess zero, so the χ = −114 Chern character is a target again; the line-bundle part of the Maurer–Cartan equation is eight quadratic relations among theta functions | none | proved (Lean Section 29; splits and paths by program); the gluing is open |
| The Bhattacharjee reciprocal mirror M*(t) = t⁶ M(1/t)ᵀ equals the mirror matrix, on each half of the mirror split: this is Serre duality | none | proved (Lean Section 30) |
| The lamp: (F3′) for the powers of a family of K3 surfaces of Picard number 16 follows from one complex at one point of S × A with dim Ext² equal to the target rank; a rational K3-type subspace of a Weil fourfold exists only in the split case; target rank 46 = 50 − 4 on S × B | Varesco's theorem | the reduction proved (Lean Section 30; ranks by program); the lamp stamp for Witt index one is open |
| What carries the lamp: the even Clifford algebra C⁺(T) splits over K exactly when T ⊗ K is hyperbolic (always for Witt index two); for the Witt-index-one spaces ⟨1,1,−1,−2,−3,−3⟩ and ⟨1,1,−1,−2,−5,−10⟩ it is M₂(D) with D a quaternion division algebra, so KS(S) ~ C² with C an abelian eightfold with quaternionic multiplication, not a power of a Weil fourfold | none | proved (Lean Section 30; local invariants by program) |
| The target rank of the lamp for Witt index one: on S × C × C^∨, dim HT² = 518, rank 395 on the Kuga–Satake class and 514 = 518 − 4 with the classes that stay Hodge; the kernel is the 4-dimensional family (singular values drop from 7·10⁻³ to 8·10⁻¹⁶ at the cut). The rule target rank = dim HT² − dim family gives 57 = 66 − 9, 46 = 50 − 4 and 514 = 518 − 4 | none | proved (program; counts in Lean Section 30); the lamp stamp is open |
| The elliptic-curve layer of the order-six products: on E₀ the Dolbeault operators are diagonal in the Landau-level basis; Green operator 1/(2πnj), homotopy raising or lowering the level with factor (π|n|(j+1))^{−1/2} or (π|n|j)^{−1/2}, a special deformation retraction; the transferred triple product satisfies the A∞-relation of order four (residual 3·10⁻¹⁰ at 50 levels, decreasing geometrically) | none | proved (Proposition H.38); m₃ checked numerically (Proposition H.39); the surface layer is open |
| The surface layer: on E₀ × E₀ every line bundle is two oscillators (frequencies 2π|λ₁|, 2π|λ₂|, the eigenvalues of its hermitian form) or one oscillator and a flat direction; the curves Γ(ζ) enter through the Koszul cones of s_Γ between L^d and L^d(±Γ), with eigenvalues d, d ± 2; explicit special deformation retractions | none | proved (Proposition H.40; counts in Lean Section 30); the assembly over the three surfaces is open |
| The shape of the assembly: on each falling path every mixed component κ_jm of the order-six operation is a sum over 42 planar binary trees × 12 placements of the homotopies (one in B_j, one in B_m, two in B_t) of products of three surface values; none of the 504 terms is excluded by Lemma H.20, and there are 768 · 6 · 504 = 2,322,432 terms in all | none | proved (Proposition H.41; counts in Lean `Reciprocal.assembly_counts`); the values of the terms are not computed |
| One term on each falling path: with retractions chosen theta-stable and μ₄³-equivariant (holomorphic representatives that multiply as sections do, killed by the homotopy), every component of block degree e_j + e_m of the order-six product at a threefold piece is a single term, the comb from the non-holomorphic step with the homotopies in decreasing order of the surface; 2,322,432 terms become 4,608, each a product of comb terms of m₃, m₃ and m₄ on the three surfaces; the μ₄³ symmetry gives selection rules but excludes no path | none | proved (Proposition H.43; enumeration in Lean Section 31 and [`python/single_term.py`](python/single_term.py)); the values of the 4,608 terms are not computed |
| The first surface factor: on a surface where the two threefold pieces meet in the same curve Γ (k = −1, k′ = 18, a falling path of type (i) through L⁰, L¹, L⁴, L¹²), the factor p(e ϑ¹² · h(x · f)) with one homotopy is computed on the fourfold cover E₀ × E₀ → B, where L and O(Γ) become product bundles: it lies in H⁰(N_Γ), is not zero, and its unfoldings have ranks 2, 12 and 15 on the 2 entry, 12 exit and 38 fall classes; checked against the full perturbation-lemma retraction (D h(W) = W − ip(W) to 8·10⁻¹⁶) and stable under the Landau cut-off (2·10⁻¹¹) | none | computed (Proposition H.44; numerical, not interval-certified; [`python/surface/`](python/surface)); the factors on surfaces where the curves differ by ±i, and those with two homotopies, are not evaluated |
| All closed paths of excess zero for the two-twist target: lengths 6 (the 768 falling paths and type (iii)), 7 (a fall of raw degree 4), 8 (closed through a second threefold piece) and 12 (two climbs through all eight line bundles); nothing longer up to length 24 | none | proved (Proposition H.46; [`python/zero_excess.py`](python/zero_excess.py), degrees in Lean Section 33) |
| No cancellation in length six or seven: with the root projections p_ε (twist k) and p′ (twist k′) of Lemma H.45, the root of every term on a path of length 6 or 7 splits off the holomorphic entry or exit, and on the surface with two homotopies the product lies in one corner of the Koszul cone, which the projection ignores; so for k′ ≥ 18 a gluing meeting the criterion must cancel the mixed obstructions through the paths of lengths 8 and 12 | none | proved (Proposition H.47; root splits in Lean `ShortPaths.root_split`); the paths of lengths 8 and 12 are not analysed, so the target is neither excluded nor confirmed |
| What survives on the longer paths: with every rule available (Lemma H.20, rules (a)–(c), the root projections) and over all realisations by elements of G, at most 9 terms reach a mixed component on a path of length 8 (one in two of the base positions) and at most 1297 on a path of length 12; they split at the root at line bundles (left child of degree 0 at twist k, 1 at twist k′) or at threefold pieces, which no choice at the root removes. The same programme finds no survivor on lengths 6 and 7. The two-twist target is neither excluded nor confirmed | none | proved (Proposition H.48; [`python/long_paths.py`](python/long_paths.py), [`python/long_paths_count.py`](python/long_paths_count.py); corner table in Lean `RootCorners.corner_table`); the surviving terms are not evaluated |
| A common real structure: σ(z, w) = (w̄, z̄) preserves the lattice, L and every Γ(ζ), ζ ∈ μ₄; in ξ₁ = (z+w)/2, ξ₂ = (z−w)/2i it is complex conjugation, and on the fourfold cover C²/Z[i]² the forms of L, O(Γ(±1)), O(Γ(±i)) are diag(2,2), diag(4,0), diag(0,4), 2(1 ±1; ±1 1): one classical theta gauge, with characteristics of order two for Γ(±i), serves every surface, including those where the curves differ by ±i. The rotated-frame Landau model is built and tested (holomorphic products 4·10⁻¹⁴, same-sign excited products 10⁻¹⁵, a definite mixed product 5·10⁻⁵ at 24 levels) | none | proved (Lemma H.49; identities in Lean `RealStructure.forms`, `RealStructure.sigma_preserves`; [`python/model2d/landau2d.py`](python/model2d/landau2d.py)); the surviving terms on the paths of length 8 are not yet evaluated |
| The global matrix of the two-twist target: the mirror matrix extended to all forty pieces (32 twisted threefolds, 8 line bundles); its reciprocal t⁶G(1/t)ᵀ is itself, by Serre duality; at t = −1 its entries add up to χ(γ,γ) = −114, with blocks 2048 (threefolds), 0 (mixed) and −2162 (line bundles); for k = −1, k′ = 18 the unglued sum has Ext in degrees −5 to 11, 47,016,101 classes in negative degrees. Every gluing has the same χ, since the spectral sequence cancels classes in pairs of adjacent degrees, so χ = −114 does not decide the gluing | none | proved (Proposition H.36, Remark H.37; Lean `GlobalMatrix.serre_surface`, `GlobalMatrix.blocks`, `GlobalMatrix.unglued_dims`; [`python/global_matrix.py`](python/global_matrix.py)); the gluing is decided by the surviving terms on the paths of lengths 8 and 12 |
| Pairs of curves and the Koszul complexes between two curves: φ(z, w) = (z, iw) fixes L and permutes the four curves Γ(ζ), so a pair is equal, opposite or in ratio ±i (Γ·Γ′ = 0, 4, 2); only the last is not a product on a cover, and every path of length 8 contains one (the fall). On the cover C²/Z[i]² the bundles are classical theta functions with characteristics (Γ(±i) needs (½,½)); the deck group descends them to B. The complex L^n(−Γ′) → L^n ⊕ L^n(Γ−Γ′) → L^n(Γ) gives on B exactly 2|n|, 2|n| (equal), 4 (opposite) and 2 (ratio ±i), for n = 3, 19, −5, −19; at n = −19 (the falls of the target) the cover complex has sizes 1596, 2880, 1292. Singular-value gaps: kept ≥ 0.17, dropped ≤ 2·10⁻¹⁵ | none | proved and computed (Lemma H.50, Proposition H.51, Table 20; [`python/twocurve/`](python/twocurve); Lean `PairsCurves.*`); the corrections by the perturbation lemma and the products of the surviving terms are not yet computed |
| The corrected falls and the innermost edge on surfaces with curves in ratio ±i: the perturbation lemma corrects a harmonic fall η to (η, −h(s_Q η), …), and only its first two components enter a composition with an exit; m₂(fall, exit) = e(P₁)v₁ + e(P₂)v₂ for the two points of Γ_R ∩ Γ_Q with v₁, v₂ independent (proof: local Ext and an injective connecting map, degree 2m + 2 < 0), so it is never zero and spans exactly 2 dimensions; the innermost edge h′(fall·exit) satisfies D h′x = x − i′p′x (to 2·10⁻¹⁶) and its low Landau levels do not depend on the truncation. Computed for k = −1, k′ = 4 and at the target twists k = −1, k′ = 18 on both ±i surfaces of the realisation (1,1,1), (1,1,−1), (1,i,i); exactly two rank-one fall directions (second singular values 10⁻¹⁵) | none | proved and computed (Proposition H.52; [`python/twocurve/fall.py`](python/twocurve/fall.py), `stamp.py`, `points.py`; Lean `Innermost.*`); the further edges of the comb and the root are not yet computed |
| The frequencies of the inputs: μ₄ acting on each surface by pull-back (ϑ invariant, every s_Γ of character u); multiplicities of u⁰…u³: exits (2,1,2,1) for every curve, entries (0,1,0,1), (1,1,0,2), (1,2,1,2) for gaps 1, 2, 3, falls (0,1,0,1) (ratio ±i), (0,2,0,2) (opposite), (3,4,3,4) (equal, n = −7 ≡ −19 mod 4), with the Koszul complexes linearised so that their differential is equivariant; the falls between different curves have odd characters, so ι acts on them by −1, as M(−t) requires, H⁰(Lⁿ) (1,0,0,0), (2,0,2,0), (2,2,3,2), (5,4,5,2). Every surviving term contains an exit, and the exits carry every character, so the symmetry excludes no term; it splits each component into 4³ sectors, in each of which only exits of one character enter | none | computed (Proposition H.53; [`python/twocurve/freq.py`](python/twocurve/freq.py), `freq_falls.py`; Lean `Frequencies.*`); the amplitudes decide |
| The Bhattacharjee magic mirror matrix M(t; ξ): the mirror matrix with every Ext class labelled by its character ξ ∈ (Z/4)³; on one surface the circulant with entries d = [0] + 2[3]t + [2]t², r = 2[3]t (ratio ±i), o = ([1] + 3[3])t (opposite); ξ = 1 gives M(t), ξ = −1 gives M(−t), ξ = i gives the traces of (i,i,i) (eigenvalues 1 − 8it − t², 1 − t²). Ext² of the signed threefolds by character: even characters carry the 2784 symmetric classes, odd ones the 4672 antisymmetric ones, the invariant character none. Drawn in full with the mirror matrix and the global matrix (Figures 27–29). The cancellation matrix C_q (Remark H.55): a stamp needs every obstruction vector in its image; symmetry gives its block structure, not its entries | none | proved and computed (Theorem H.54, Remark H.55; [`python/twocurve/magic.py`](python/twocurve/magic.py), `draw_matrices.py`; Lean `Magic.*`); the entries of C_q are the surviving terms, not yet computed |
| The equivariant Bhattacharjee ladder: for a G-equivariant simple stamp (G = μ₄³) meeting the criterion, χ_ξ(E,E) ≤ U_ξ in each of the 64 sectors, U_ξ the alternating sum of the contraction ranks there (zero on every sector with a coordinate 1; values 1, 5, −4, −12, 14, −40; total −20); equivalently |U_g − χ_g| ≤ 94 for every g. The sector values of the χ = −114 target come from the holomorphic Lefschetz formula at the fixed points of μ₄. With the Koszul structures 32 sectors exceed the bound; with twists constant on each family of eight threefolds every twist of the line bundles fails the eight bounds of G[2]; for arbitrary twists χ_ι = 322 is forced, one family must break the cancellation at ι, 1312 of the 8⁷ line twists remain, and every proper subgroup of G[2] can meet its bounds (Figure 30) | none | proved and computed (Proposition H.56, Lemma H.57, Theorem H.58, Remark H.59; [`python/eqladder/`](python/eqladder); Lean `EqLadder.*`); twists varying inside a family are not decided, and non-equivariant stamps are not touched |
| The order-two test for arbitrary twists: in Walsh coordinates of the twists along each family every χ_g, g ∈ G[2], is a sparse quadratic form (≤ 26 coefficients); an exact constraint solver finds twists meeting all eight bounds of G[2], with 5, 6, 5, 5 different twists in the four families, χ_ι = 322 and three equalities, checked from the sector multiplicities. Where the obstruction lives: the 9 directions of the Weil family split 2 + 2 + 2 over the sectors permuting (0,3,3) and 1 + 1 + 1 over those permuting (0,0,2), so for an equivariant gluing only three blocks of the cancellation matrix carry right-hand sides, two each; row reduction of these blocks decides the six remaining bumps, it cannot flatten them | none | computed and proved (Theorem H.60, Proposition H.61, Remark H.62; [`python/eqladder/walsh_exact.py`](python/eqladder/walsh_exact.py); Lean `EqTwist.*`); the full group of 64 bounds is not decided; the entries of the three blocks are not computed |
| The decisive terms on one path of length eight (P → L⁰ → L¹ → L⁴ → L¹² → L¹⁵ → R → Q → P, ζ = (1,1,1), (1,i,i), (1,1,−1)): exactly 2, 3, 3 decorated trees reach the blocks (3,3,0), (3,0,3), (0,3,3) of the cancellation matrix, each a product of three surface factors with h, i p or the identity on each edge; on B₃ both trees of the block (3,3,0) begin h₃(x₅ h₃(x₆x₇)), and the second edge h(x₅a) is computed for the nine sections of L³ | none | proved and computed (Proposition H.63, Remark H.64; [`python/block/`](python/block); Lean `Decisive.decisive_degrees`); the entry lands at n = 0, where a model with flat directions is needed; the roots; the numbers of the block are not yet computed |
| Form degrees and corners: components (source Koszul slot, target slot, form degree) tracked on every surface, with Mumford's index theorem for degenerate and indefinite forms; surviving root configurations 3976 → 2560 → 960 → 360 on each type of length eight, 143,392 → 8,608 on length twelve; based at P no tree reaches the block (3,3,0), so the two trees above vanish. Flat directions: on surfaces with curves Γ(±1) every edge complex is a tensor product of one-dimensional Koszul–Dolbeault complexes, the perturbed retraction is the tensor product, and the homotopies are closed forms. The third surface factor of the term p(h₃(x₁h₁(x₂h₁(x₃h₂(x₄h₂(x₅h₃(x₆x₇))))))x₈) (block (3,0,3), ζ_R = (i,i,1)) computed end to end: it lies in H⁰(N_{Γ_P}) and vanishes on the half of H⁰(L¹⁵) even under the reflection ξ₁ ↦ −ξ₁, so for staircases of powers of ϑ_L the term is zero; on the odd half it has rank 28 (norm 0.74081 on one line for ϑ_L¹³ s_P s_Q) | none | proved and computed (Propositions H.65–H.67, Remark H.68; [`python/block/corners.py`](python/block/corners.py), [`python/entry/`](python/entry); Lean `B3Factor.*`); the factors on B₁ and B₂, the other 383 trees of the block; no entry of C_q is complete |
| The factors on B₁ and B₂ and the other 383 trees of the block (3,0,3) on the paths of type 8A based at P (Künneth homotopy with ξ₁ first): all 384 trees share one shape; on B₁, B₂ the factor is the identity coefficient c of Ext⁰(K_P, K_Q) times [x₈]; c₁ = 0 for every staircase when Γ_P = Γ(1) on B₁, and parity conditions otherwise; on B₃ the factor vanishes for every staircase when (Γ_P, Γ_Q) = (Γ(−1), Γ(1)), and for Γ_R = Γ(±i) it does not vanish even for ϑ_L¹⁵ (norm 1.1292). 288 trees vanish for every staircase (this term and the 8 trees of the realisation ζ_R = (1,i,i) among them); for staircases of powers of ϑ_L all 384 vanish | none | proved and computed (Proposition H.69; [`python/entry/b12factor.py`](python/entry/b12factor.py), [`python/entry/b3general.py`](python/entry/b3general.py); Lean `Block303.*`); 96 trees with odd staircase components; the paths of type 12 |
| Heisenberg staircases x(t) = ϑ_Lⁿ + t T_y ϑ_Lⁿ (translation in the theta group by a point of order n): 368 of the 384 trees vanish for every staircase (point classes at points of order two on B₁); the other 16 (Γ_R = Γ(−1), Γ(∓i), Γ(±i) on B₁, B₂, B₃) are t² C₂ + O(t³) with C₂ ≠ 0, leading factors 0.09819, 0.001956, 0.06337 — the first nonzero terms of C_q; on the exceptional divisor of the blow-up of the staircase space along the zero locus the block has rank 2, at the ϑ-power staircase rank 0 | none | computed (Proposition H.70, Remark H.71; [`python/entry/heisen.py`](python/entry/heisen.py); Lean `Heisenberg.*`); the bumps against im C₂ after the character projection; equivariance of the staircase |
| The Bhattacharjee reshuffle: exchanging B₂ and B₃ commutes with ℚ(i), carries the sector (3,0,3) to (3,3,0), and preserves θ_h exactly when h₂ = h₃, h₅ = h₆ (so for h = 1 and the non-split h = (3,1,1,1,1,1)); with p′ at the root the blocks have 19 968 and 18 176 trees but the same 384 configurations, matched one to one, over 144 realisations (4 fixed); the counts differ only through the order of the Künneth homotopy, so only (3,0,3) is evaluated and the bump system splits into even and odd halves. The Bhattacharjee bump-nullification test (Remark H.73) decides the first obstruction on the paths of type 8A at h = 1; on one curve the generator of μ₄ is the inverse discrete Fourier transform, so the character multiplicities are (⌊d/4⌋+1, ⌊(d+1)/4⌋, ⌊(d+2)/4⌋, ⌊(d−1)/4⌋). The test has not been run; no cancellation is claimed | none | proved; computed (Proposition H.72, Remark H.73; [`python/entry/reshuffle.py`](python/entry/reshuffle.py), [`python/entry/irotation.py`](python/entry/irotation.py)) |
| One gluing decides a component: the mirror-stamp condition (Ext^{<0} = 0, dim Ext²₊ = r₀, sector by sector) is Zariski open on the space of invariant twisting cochains, so one gluing with full-size minors, or the leading terms of the trees along one curve (the Heisenberg pencil), decides a whole component; it does not reach other forms θ_h or the spreading of algebraicity from CM points, which is (F2). The root p′ is implemented (dual cone and transposition): a chain map to 10⁻¹⁵, equal to p_ε on cohomology to 10⁻¹⁶ | none | proved (Lemma H.74, Remark H.75); computed ([`python/evaluator/test_root.py`](python/evaluator/test_root.py)); new mathematics, not formalised in Lean; the gluing or curve itself is not exhibited |
| The Bhattacharjee lock-and-dial construction: locks (flat Hodge classes, with integer and smooth faces; Weil locks with brand K, size n, form θ_h, N ≠ 0), openings, the dial (discrete settings D¹, gluings D²), master keys (mirror stamps), lamps and wires; openings add and multiply and are closed under correspondences; opening configurations are Zariski open; one master key lights a series (Thm 8.16); the lit lamps are the bases of countably many wires. What remains (Remark H.79): one problem for (F2), (D) a stamp at one fibre for every flat Hodge class of a polarised abelian family (the criterion for a flat class turns it into a wire); its Weil instance needs stamps only for split families in infinitely many sizes, by the proposition 'split (2n+2)-folds give all 2n-folds' (first open case: split eightfolds for ℚ(i), carrying every sixfold for ℚ(i), [−7] included), and its next instance is the Mumford exceptional classes; the statement is stronger than (F2); then (F3′) | none | proved (Definition H.77, Proposition H.78, Remark H.79); new mathematics, not formalised in Lean; closes no case by itself |
| The smooth face and the integer face of a Weil lock: for every imaginary quadratic field, every form and every point, a polarised Weil 2n-fold is the standard model after a ℂ-linear change of coordinates that keeps θ and rescales the Weil class, so the contraction ranks r_k (the ladder, its strata, the rank count r₂ = 7n² − 2n) depend only on n and the shape: (1,8,24,8,1), (1,12,57,112,57,12,1), (1,16,104,304,480,304,104,16,1), (1,20,165,640,1420,2004,1420,640,165,20,1) for n = 2,…,5. By Landherr’s theorem one family decides each discriminant class [−m]; over ℚ(i) the classes are m squarefree with primes ≡ 3 mod 4 (1, 3 settled; next 7), over ℚ(√−3) primes ≡ 2 mod 3 (1, 2 settled; next 5). Problem (3), the Mumford classes, is untouched | none | proved (Proposition H.80, Corollary H.81; [`python/smooth_face.py`](python/smooth_face.py); Lean `SmoothFace.*`); the master keys for m = 7 over ℚ(i) and m = 5 over ℚ(√−3) are not constructed |
| No p-torsion in the Weyl and monomial lattices (main paper Lemma C.18, Proposition C.19; first written in the companion note [`companion/root_prime_class7`](companion/root_prime_class7), now in the main paper): at every inert prime p ≥ 7 of ℚ(i) every element of a μ₄-twisted Weyl group (any rank; A_n with p ∤ n+1) or of a monomial reflection group has ℓ_p = 0, so these covers give only the split class and [−3]; what a group reaching [−7] must contain; on (18,2) of S₂₀ an untwisted point of order seven does not fit | none | proved (Lemma C.18, Proposition C.19; [`python/severn_next_class.py`](python/severn_next_class.py)); new mathematics, not formalised in Lean; the class [−7] is not reached |
| The root p′ on the block (3,0,3): it reaches H¹(O_Γ) on 15 872 + 3 328 + 768 trees; on the first such tree (B₃ factor p′(x₁ T h′(x₅ h′(x₆x₇)) x₈)) the H¹ part needs Γ_P = Γ_Q, has norm 0.0955 (Γ_R = Γ(1)) and 0.0078 (Γ_R = Γ(−1)) for random staircases and vanishes with the H⁰(N) part at the θ-power staircase (≤ 4·10⁻¹⁵) | none | computed (Remark H.73; [`python/evaluator/stage3/b3_prime_probe3.py`](python/evaluator/stage3/b3_prime_probe3.py)); the other trees and the Heisenberg pencil with p′ are open |
| The mirror of the lamp (main paper Section H.20): the Bhattacharjee mirror criterion holds for the lamp on S × B and on S × C × C^∨, the inversion of the abelian factor acting trivially on HT² and on even cohomology; the central unit u = e₁⋯e₆/10 of C⁺(T) reverses the Kuga–Satake class, as [i] reverses the Weil plane; the family of Witt index one moved to a Kummer point Km(E₀×E₀) (derived McKay model); the mirror matrix of the 32 transcendental pieces: Ext² = 30 112, of which 6560 symmetric against the target 514, symmetric gluings only from sign 0 to sign 1, one-dimensional between different lines; split lamp: 344 of 664 against 46 ([`python/lamp_mirror/`](python/lamp_mirror)) | Bridgeland–King–Reid, Buskin | proved; computed (whether a gluing reaches 514 is open) |
| The Hodge conjecture for every abelian variety follows from the Bhattacharjee stamp statement (BS): every flat Hodge class of a polarised abelian family with dense CM points has a stamp or a mirror stamp at one fibre; one stamp at one CM point makes the class algebraic on the whole family (main paper Theorem 1.2). (BS) is open | Proposition 4.4, Theorem H.83 of the paper | proved (the implication); (BS) open |
| What correspondences from abelian varieties can carry (main paper Proposition 4.9): (F3′) slides behind the abelian half exactly on the part of abelian type, through a lamp; no lamp reaches an irreducible part whose Mumford–Tate Lie algebra has a (−2,2) component, as for very general surfaces of degree ≥ 5 in P³ | Beauville (monodromy), André (Mumford–Tate groups) | proved |
| The rest of the lamp at the Kummer point: KS_{e_j}, j = 3..6, are monomial on the eight lines indexed by F₂³ (translations by 100, 010, 001, 111; entries in i·{±1, ±2, ±5, ±10}); κ₀ lives on 40 coordinate pairs; products within a line are two copies of the surface layer ([`python/lamp_mirror/lamp_ns.py`](python/lamp_mirror/lamp_ns.py)) | none | proved; computed |
| The μ₄-mirror of the split eightfolds over Q(i): [i] fixes the Weil class (i⁸ = 1); HT²(E₀⁸)^{μ₄} has dimension 64 and the target of a μ₄-symmetric stamp is 48 (invariant ladder 1, 48, 320, 48, 1); the 128 signed fourfolds have dim Ext²^{μ₄} = 11 008 ([`python/eightfold/`](python/eightfold)) | none | proved; computed |
| The root p′ along the Heisenberg pencil: on the first H¹-reading tree V(t) = t V₁ + O(t²), |V₁| = 3.00 (N) and 0.0921 (H¹) for Γ_R = Γ(1), 0.977 and 0.0300 for Γ_R = Γ(−1), rank one each ([`python/evaluator/stage3/b3_prime_heis.py`](python/evaluator/stage3/b3_prime_heis.py)) | none | computed (the other trees of the block remain) |
| The lamp lit at one point: for T = ⟨1,1,−1,−2,−5,−10⟩, at σ₀ = e₁ + ie₂ the K3 surface is related to Km(E₀×E₀) by an algebraic correspondence, C₀ is isogenous to E₀⁸, and the Kuga–Satake class is algebraic; the lamp stamp is sought among images of mixed complexes through a correspondence with E₀ × E₀ | Buskin, Huybrechts, Imai | proved (Proposition H.61); the stamp is not constructed |
| What a lamp stamp must contain: on S × C × C^∨ every line bundle is an exterior product (H¹(S, O) = 0), and every complex built from exterior products F ⊠ G has Chern character with no component in T(S) ⊗ H*(C × C^∨), where the Kuga–Satake class has one; so no complex of line bundles or exterior products is a lamp stamp, anywhere in the family. The candidates at σ₀ are images, under the Fourier–Mukai functor of a correspondence with A = E₀ × E₀, of complexes of line bundles on A × C₀ × C₀^∨ that use divisors mixing the factors | none | proved (Proposition H.62; counts in Lean `LampMust.lamp_counts`); the Ext groups of the candidates are not computed |
| The compact road: through every fibre of a family of Weil type passes a smooth complete curve of genus ≥ 2 that avoids the boundary of the Baily–Borel compactification (codimension m(2n − 1) ≥ 3), carries the whole monodromy and admits no circle action, no holomorphic vector field on the abelian scheme over it and no continuous family of translation circles; a stamp is a complex on which the 66 pairs of Hopf directions (6 translations, 6 flat circle bundles) go onto Ext² with exactly the 9 directions of the family going to zero, and the stamp condition is local to one fibre | Bertini, the Lefschetz theorem of Hamm–Lê and Goresky–MacPherson, Borel density, Griffiths' curvature | proved (Lemma I.2, Theorem I.4, Proposition I.5, Lemma I.6, Proposition I.7, Corollary I.8; counts in Lean `CompactRoad.boundary_codim`, `boundary_missed`, `genus_euler`, `hopf_dims`, `sixfold_hopf`, `mirror_counts`) |
| The mirror matrix decides a set of pieces: a symmetric gluing is a mirror stamp exactly when the ranks of its twisted differential take the values that the mirror matrix of the pieces fixes; the stamp locus is Zariski open and defined over a field of definition of the pieces, so a stamp from given pieces, if one exists, exists over the algebraic closure and is found by a Gröbner basis computation; at E₀⁶ the forty pieces of the two-twist target pass the matrix test, with the forced ranks 559 872, 12 255 489, 9 091 089, 1 574 611, 53 979 in degrees −5 to −1; the Euler characteristic does not see the ranks | Kadeishvili's homotopy transfer, the Nullstellensatz | proved (Theorem I.11, Corollary I.12; Lean `CompactRoad.euler_blind`, `forty_forced`, `forty_equations`); the structure constants along the chains are not computed |
| Stamps move along derived equivalences: an equivalence acts on the Hopf directions HT¹ = Lie(A × Â) through Orlov's isomorphism, preserves the contraction rank and the Ext algebra, and carries stamps (mirror stamps, for the Poincaré bundle) to stamps; a very general Weil fibre is derived equivalent only to isogenous fibres with the same field and discriminant | Orlov, Markman (Sect. 8.3) | proved (Proposition I.13, Remark I.14; Lean `CompactRoad.scale_norm`) |

The decisive inputs named above are published theorems, cited in the paper.
The statement (CM) on abelian varieties of CM type, announced in two unrefereed
manuscripts, enters only as a hypothesis, and the rows that use it say so. "Proved" refers to the paper; the Lean file checks the finite
arithmetic and the propositional logic of each row, not the algebraic geometry
(see [Scope](#scope)).

**Next cases.** The Hodge conjecture for the very general abelian variety is
equivalent to the closedness of the algebraic locus in every Shimura family,
which is the next case of the programme. For Weil classes on the very general
non-split Weil sixfold the next case is a Bhattacharjee bundle: a perfect
complex of polarised shape at a CM point with Ext<sup>&lt;0</sup> = 0 and
dim Ext² = r₀, or, for a complex symmetric under x ↦ −x, a Bhattacharjee mirror stamp
with dim Ext²₊ = r₀. Every explicit complex tested in the paper fails at least one of the tests, which are
in [`python/`](python) and in Sections 14 to 21 of the Lean file.

## Overview

The Lean file checks, in the kernel, the finite arithmetic and propositional
logic behind the paper: the closure graph of statements and its minimal sets,
dimension counts of the loci on which Weil classes are algebraic, the
polynomial identities of the Fricke and Dickson families, the intersection
numbers and isolated-block certificates at the CM point E₀⁶, the Gram matrices,
discriminants and Witt indices behind Floccari's theorem and the sixfold link,
the exterior algebra on E₀⁸, the contraction ranks of Markman's route, the
counts and inequalities of the Bhattacharjee route, and the mirror matrix and
mirror counts of the Bhattacharjee mirror stamps.

| | |
|---|---|
| Lean file | [`lean/HodgeClosure.lean`](lean/HodgeClosure.lean), 50 sections |
| Theorems | 360 |
| Definitions | 505 |
| Lines | about 4,100 |
| Theorems audited | 671 (all declarations in the `HodgeClosure` namespace, including auxiliary ones) |
| Axioms | `propext`, `Classical.choice`, `Quot.sound` only |
| Toolchain | Lean 4.24.0, no Mathlib |
| Julia | 54 check programs in [`julia/`](julia) |
| Python | 112 programs and 13 test files in [`python/`](python), including the surface evaluator in [`python/surface/`](python/surface), the equivariant ladder in [`python/eqladder/`](python/eqladder), the decisive terms in [`python/block/`](python/block) and the third surface factor in [`python/entry/`](python/entry) |

No file contains `sorry`, `admit`, a new `axiom`, `native_decide` or an
`@[implemented_by]` attribute. Finite enumerations are discharged by
`decide +kernel`, so every certificate is rechecked by the kernel.
[`Axioms.lean`](Axioms.lean) collects every theorem in the `HodgeClosure`
namespace and fails unless each depends only on the three standard axioms; its
output is [`axioms.txt`](axioms.txt).

## Building

Requirements: [elan](https://github.com/leanprover/elan). The toolchain
(Lean 4.24.0) is pinned in [`lean-toolchain`](lean-toolchain). The project
has no dependencies.

```
lake build
lake env lean Axioms.lean
```

On a four-core machine `lake build` takes about 8 minutes and the audit a few
seconds. The build finishes with no errors, and the audit prints the text of
[`axioms.txt`](axioms.txt). The same two steps run in GitHub Actions on every
push ([`.github/workflows/lean.yml`](.github/workflows/lean.yml)). The file
also checks on its own with `lean lean/HodgeClosure.lean`.

The Julia checks use only the standard library:

```
julia --startup-file=no julia/run_all.jl
```

The Python checks need `numpy`, `scipy` and `networkx`; each program states its
modes and running time in its header:

```
python3 python/towers.py
python3 python/towers3.py
python3 python/support.py example      # also: split32, nonsplit, glue
python3 python/gluing.py slope         # also: thick, three, koszul
python3 python/mirror.py               # the mirror matrix and the points of order two
```

The checks of Appendix C (discriminants of Galois covers, the local formula and the
supplier lattice of the G32 covers) are in [`checks/`](checks), with their own
[README](checks/README.md); they need `numpy`, and the supplier lattice needs `libgap`.

## Main results

Each row names a section of the Lean file, the statement it checks and its
main theorems.

| Section | Statement | Lean theorems |
|---|---|---|
| 1. Closure graph | With the implications proved in the paper and the literature as rules, the Hodge conjecture follows from exactly the minimal sets {F3}, {L, M}, {L, F3′}, {V, F3′}, {F2, F3′}, and from no proper subset of any of them | `hc_from_f2_f3p`, `hc_from_f3`, `hc_from_l_m`, `hc_from_l_f3p`, `hc_from_v_f3p`, `not_hc_from_*`, `minimal_sets_are` |
| 2. Dimension counts | Dimensions of the loci where Weil classes are known to be algebraic; the count 26 of the link theorem; the values r = (4 + ρ)n² − 2n | `prym_dims`, `product_locus`, `hodge_count`, `kunneth_count`, `r_values` |
| 3. Fricke families | Discriminants, roots, Euler numbers, Picard and transcendental ranks, multiplier signs for N = 5, 7 | `fricke_disc_5`, `fricke_disc_7`, `fricke_picard`, `fricke_transcendental`, `fricke_sign_cases` |
| 4. Dickson families | The Dickson identities of the cyclic cubic fields Q(ζ₇)⁺, Q(ζ₉)⁺ and the symplectic chain bound | `dickson7_identity`, `dickson9_identity`, `symplectic_chain_bound` |
| 5. The CM point E₀⁶ | Intersection numbers of the curves C_ζ; the signed sum of 32 threefolds equals 32(α + ᾱ); degrees of closed chains of two and three pieces | `curve_intersections`, `weil_sum_32`, `two_step_degree`, `three_step_chains` |
| 6. Isolated blocks at E₀⁶ | The isolated blocks of total degree two sum to 7213, 2605, 2605, 0, 0, 5325 at the six configurations (bitmask certificates) | `Isolated.iso_base35`, `Isolated.iso_familyA`, …, `Isolated.six_bundles_cycles` |
| 7. Arithmetic | r = 57, 48, 39, 30 at n = 3; trace forms of T_d; Nikulin's conditions; cubic discriminants | `r_values_n3`, `td_trace_forms`, `nikulin_conditions`, `cubic_discriminants` |
| 8. Floccari, Weil sixfolds, the link | Gram matrices, signatures, discriminants, Hasse invariants; 1484 of the 1980 forms have Witt index two; Hodge numbers of Z_K; Pohlmann's criterion; sextic discriminants | `rmopen_gram`, `rmopen_hasse`, `witt_count`, `zk_hodge_numbers`, `pohlmann_linear`, `sextic_discriminants` |
| 9. E₀⁸, K3 × K3, the γ link | Ωᵐ = m!·(generator) for m ≤ 4; kernel counts 484, 3668, 1876; step excess; the invariant counts of the γ link | `omega_power`, `cupkernel_counts`, `ll_excess`, `gamma_counts`, `kummer_graph` |
| 10. Markman's route | Contraction ranks 1, 6, 6, 1 and 1, 8, 12, 8, 1; forced dimensions are Serre-consistent only at n = 3; χ on 16Zα + 4Zβ; the acyclic collapsed configuration | `secant_ranks`, `serre_only_three`, `chi_lattice`, `collapsed_acyclic` |
| 11. The CM theorem in the graph | With the cited CM theorem, (AB) follows from closedness, and the new minimal sets | `CMGraph.ab_from_cm_cl`, `CMGraph.minimal_sets2`, `CMGraph.fermat_char_counts` |
| 12. Abelian varieties | Products and families from the proved nodes; density from the CM theorem; the bound t_min | `AbelianV9.prod_from_proved`, `AbelianV9.dense_from_cm`, `AbelianV9.tmin_small` |
| 13. The Bhattacharjee route | A Bhattacharjee bundle gives the Weil classes of the sixfold family; the targets r₀ | `Bhattacharjee.w6_from_bb`, `Bhattacharjee.r_target_values` |
| 14–16. Sink, survival, orbits | Entries into a sink of a cube; the survival inequality; orbit transport and the rank count | `SinkPiece.ch_U`, `Survival.survival_bound`, `Orbit.orbit_from_bb`, `Orbit.rank_count` |
| 17–18. Towers and supports | Riemann–Roch on three-level Pontryagin towers; the support bound | `Towers.rr_tower_tower`, `Support.support_bound` |
| 19–20. Non-split polarisation, negative degrees | Riemann–Roch at θ_h, h = (3,1,1,1,1,1); gluing moments; the twist of slope 3/2 is not exact; thickened threefolds | `NonSplit.rr_nonsplit`, `NonSplit.glue_chi`, `NegDeg.slope_not_exact`, `NegDeg.thick_counts` |
| 21. Bhattacharjee mirror stamps | Signs of x ↦ −x; units on the Weil plane; eigenvalues of the circulant P(t); Ext dimensions 224, 1344, 7456, 10624, … of the signed threefolds with mirror split 2784 + 4672; closed forms; row sums 87 and 280 or 12; even and odd sections; the mirror survival inequality; the mirror criterion | `Mirror.dims_signed`, `Mirror.plus_signed`, `Mirror.minus_signed`, `Mirror.closed_dims`, `Mirror.eigenvalues`, `Mirror.row_sums`, `Mirror.mirror_survival`, `Mirror.w6_from_mirror_stamp` |
| 22. Consequences | The implications of Section 9 as a closure graph, each conclusion from its premises and from no smaller set | `Consequences.from_ab`, `Consequences.from_cm`, `Consequences.from_f3p`, `Consequences.from_both` |
| 23. Cancellation | Sign table and Plücker terms of one threefold and its image under the units; order six through four line bundles; the words of the full matrix; closed forms for n ≤ 5; the Eisenstein χ | `Cancellation.iorbit_signs`, `Cancellation.six_four`, `Cancellation.word_totals`, `Cancellation.alln_table` |
| 24. Product | The factorisation reproduces the obstruction of each of the 64 threefolds; pure components vanish, mixed ones do not; the level rule | `Product.factor_matches_kappa`, `Product.pure_vanish_principal`, `Product.mixed_nonzero`, `Product.level_rule` |
| 25. Staircase | All 31 arrangements of eight contain the staircases; in the first remaining arrangement every staircase of length four runs from the first line bundle to the last; the counting step | `Staircase.all31_pass`, `Staircase.a8_stairs`, `Staircase.segment_count` |
| 26. Staircase cycle | Shifts of the displayed cycle; homotopies 1, 1, 2 on a path of length six | `StairCycle.example_cycle`, `StairCycle.placement` |
| 27. The Bhattacharjee ladder | χ = 41048 for the 260 pieces and −37392 for the example; Hom ≥ 20535; χ ≤ −20 for simple stamps; sixth powers modulo 64 and the residues of χ modulo 16; χ = −130 and −114 for the two targets | `Ladder.chi_values`, `Ladder.hom_bound`, `Ladder.simple_bound`, `Ladder.sixth_powers`, `Ladder.never_twelve` |
| 28. One twist | The excess of a passage through line bundles is at least 4 − r and vanishes only for a staircase of length five with costs (2,2) or (5,−1); the shifts s+2 and s+5; ten line bundles for both kinds; no staircase of length five in the first arrangement, eight from L⁰[0] to L¹⁵[4] in the second; the 32 threefolds, 16 at each value of c(ζ), and condition (S3) | `OneTwist.passage`, `OneTwist.shifts`, `OneTwist.ten`, `OneTwist.stairs_five`, `OneTwist.threefolds` |
| 29. Two twists | Cup products a·b = v, e·f = −v and the zero products in H⁴(E₀×E₀); the nineteen character sums for T₀ = {±1}³ vanish; the counts 4, 4, 12 and 384; raw degrees of the falling paths; eight staircases of length four from each of shifts 0 and 1 | `TwoTwist.products`, `TwoTwist.T0_split`, `TwoTwist.T0_counts`, `TwoTwist.falling_degrees`, `TwoTwist.stairs_four`, `TwoTwist.mc_signs` (signs solving the eight theta relations) |
| 30. Reciprocal and lamp | P, the entries of M = P⊗P⊗P, the eigenvalues and the mirror split are palindromic; ε_{abcd}ε_{cdab} = 1 and H₁H₂H₃H₄ = h₁h₂h₃h₄ (so τψτψ = h₁h₂h₃h₄); 1 and 5 are sums of two squares, 3 is not | `Reciprocal.palindromic`, `Reciprocal.split_palindromic`, `Reciprocal.double_transposition`, `Reciprocal.hprod`, `Reciprocal.norms`, `Reciprocal.clifford_examples` (the Hilbert symbols of the Witt-index-one examples), `Reciprocal.target_counts`, `Reciprocal.landau_identities`, `Reciprocal.surface_counts` |
| 31. One term | For each of the six kinds of closed path and each component, exactly one of the 42 × 81 decorated trees survives the degree, Ext and representative rules, and it is a comb (`OneTerm.trees_count`, `OneTerm.single`); the characters of μ₄ on sections with poles of order 0, 2, 3, 4, 5; 768 · 2 · 3 = 4,608 (`OneTerm.characters`, `OneTerm.count`) |
| 32. Surface factor | Dimensions on the fourfold cover: 3 entries with 2 classes, complements of dimension 2n for n = 3, …, 6, 399 − 361 = 38 falls (`SurfaceFactor.cover_dims`); the deck factors cancel since (2n+4m) + 2n = 4(n+m) (`SurfaceFactor.deck_constants`) |
| 33. Short paths | Raw degrees of the closed paths of excess zero of lengths 6, 7, 8, 12 (`ShortPaths.path_degrees`); on every path of length 6 or 7 every tree not killed by rule (a) splits off the holomorphic end at the root (`ShortPaths.root_split`) |
| 34. Lamp must | At σ₀: rank T(S₀) = 2, NS rank 20; the transcendental component of the Kuga–Satake class lives in a space of dimension 2 · 16 · 16 = 512; dim HT² = 22 + 496 = 518 and 518 − 4 = 514 (`LampMust.lamp_counts`) |
| 35. Root corners | The corners of the Koszul cone reached at the root through a line bundle (degree 1: (e→e), (f→e); degree 0: (f→e), (f→f)) and through a cone ((f→f) iff d ∈ {0, −1}, (e→e) iff d ∈ {0, 1}) (`RootCorners.corner_table`) |
| 36. Real structure | The rows of z + ζw in the coordinates ξ give real forms diag(4,0), diag(0,4), 2(1 ±1; ±1 1), M*M = 2I, and σ(z,w) = (w̄, z̄) preserves each Γ(ζ) (`RealStructure.forms`, `RealStructure.sigma_preserves`) |
| 37. Global matrix | Serre duality for every pair of surface pieces of the χ = −114 target (`GlobalMatrix.serre_surface`); the Euler sums 2048, 0, −2162 and −114 (`GlobalMatrix.blocks`); the Ext dimensions of the unglued sum in degrees −5 to 11, palindromic about 3, alternating sum −114, 47,016,101 in negative degrees (`GlobalMatrix.unglued_dims`); χ(Δγ, Δγ) = −114Δ² (`GlobalMatrix.scaled`) |
| 38. Pairs of curves | φ permutes the four curves (`PairsCurves.phi_orbit`); Γ(ζ)·Γ(ζ′) = |ζ′ − ζ|² (`PairsCurves.intersections`); the alternating sum of the determinants of the four bundles of the two-curve complex is −4 Γ·Γ′ for all pairs and |n| ≤ 30 (`PairsCurves.euler_terms`); the sizes 1596, 2880, 1292 at n = −19 and their invariant parts (`PairsCurves.sizes_stamp`); invariant dimensions det N/4 (`PairsCurves.descent_dims`); the sums of zeros that force the characteristic of O(Γ(±i)) (`PairsCurves.characteristic`) |
| 39. Innermost edge | The degree 2m of L^m on Γ_Q, the negativity of 2m + 2 that makes the point classes independent, the dimensions 2|m|, 6, 2, and the determinants of the bundles at the target twists (1596, 1444, 1152, 1024; invariant 288 − 256 = 32) and at the model twists (`Innermost.degrees`, `Innermost.stamp_sizes`, `Innermost.model_sizes`) |
| 40. Frequencies | The multiplicities of Proposition H.53 add up to the dimensions 6, 2n, 2, 4, 14, n² (`Frequencies.dimensions`); every residue modulo 4 is completed by an exit character (`Frequencies.exits_complete`); the entries of gap one miss u⁰ and u² (`Frequencies.entry_one_incomplete`); falls between different curves are odd (`Frequencies.falls_odd`) |
| 41. Magic mirror matrix | The substitutions 1 and −1 in d, r, o give P(t) and P(−t) (`Magic.specialisations`); the substitution i and the eigenvalues of P(t; i) in the Gaussian integers (`Magic.at_i`); the 64 sectors of Ext², adding up to 7456, with 2784 even and the invariant sector empty (`Magic.sector_sums`) |
| 42. Equivariant ladder | The ranks of the 64 sectors add up to the ladder (1, 12, 57, 112, 57, 12, 1) and the bounds U_ξ to −20 (`EqLadder.ladder_by_sector`); U_ξ vanishes when a coordinate is 1 and U_ξ = U_{(2,2,2)−ξ} (`EqLadder.zero_and_serre`); the values (`EqLadder.values`); the sums 32, −32, 28, −40 over G[2] and U₊ = 116, U₋ = −136 (`EqLadder.two_torsion_sums`); the Koszul sector values: total −114, Serre symmetric, 32 over the bound (`EqLadder.natural_fails`); the Gram matrix at ι as a product of surface entries (`EqLadder.gram6_entries`); the window forces χ_ι = 322 (`EqLadder.iota_forced`) |
| 43. Order-two twists | From the seven values χ_g of the witness, the eight coset sums 20, −36, −36, 28, −38, 28, 28, −108 meet the bounds with three equalities, and χ_ι = 322 (`EqTwist.witness_meets_bounds`); the seven windows |U_g − χ_g| ≤ 94 (`EqTwist.witness_windows`); ⋀²V has dimension 66, its sectors permuting (0,3,3) dimension 16 and those permuting (0,0,2) dimension 6, and the kernels 2 and 1 add up to 9 = 66 − 57 (`EqTwist.obstruction_sectors`) |
| 44. Decisive terms | The two trees reaching the block (3,3,0) on the path of length eight land in block degrees (1,1,0), with 2, 1, 3 and 1, 2, 3 homotopies on B₁, B₂, B₃ (`Decisive.decisive_degrees`) |
| 45. Third surface factor | The degree count on B₃, the four degenerate forms, the fall and step dimensions, the class dimensions 2, 6, 4, 4 and the split 120 + 105 of H⁰(L¹⁵) under the reflection (`B3Factor.b3_degree`, `B3Factor.reflection_split`) |
| 46. Block (3,0,3) | The census 8 · 48 = 384 trees and the surfaces that kill them, 192 + 96 + 96 (`Block303.census`) |
| 47. Heisenberg staircases | 368 + 16 = 384 trees and the orders 1 + 1 + 0 = 2 of the leading term (`Heisenberg.survivors`, `Heisenberg.leading_order`) |
| 48. Reshuffle | The exchange σ of B₂ and B₃ is an involution keeping the two blocks of coordinates, preserves θ_h exactly when h₂ = h₃ and h₅ = h₆ (`Reshuffle.preserves_iff`), with discriminants −1 and −3 in the two cases used, and carries the sector (3,0,3) to (3,3,0) (`Reshuffle.sectors`); the character multiplicities on one curve add up to d, split as J² requires and reproduce the Gauss sum (`Reshuffle.mult_trace`), and match the computed values for d ≤ 8 (`Reshuffle.mult_table`) |
| 49. Smooth face | The four ladders have 2n + 1 rungs, are symmetric, start 1, 4n and have r₂ = 7n² − 2n (`SmoothFace.ladder_shape`), each rung at most C(4n, k) (`SmoothFace.ladder_le_binom`); the discriminant class m(h) of θ_h over ℚ(i) and ℚ(√−3) (`SmoothFace.theta_classes`), unchanged under scaling (`SmoothFace.scale_invariant`), and the first classes 1, 3, 7, 11 and 1, 2, 5, 10 (`SmoothFace.first_classes`) |

All theorem names lie in the `HodgeClosure` namespace.

## Constructions

| Author | Construction | Lean | Paper |
|---|---|---|---|
| Deep Bhattacharjee | Bhattacharjee bundles and the Bhattacharjee route (gauge-bundle criterion) | `Bhattacharjee.w6_from_bb`, `Bhattacharjee.not_w6_from_proved`, `Bhattacharjee.r_target_sixfold` | Theorem 8.14 |
| Deep Bhattacharjee | Orbit transport of Bhattacharjee bundles | `Orbit.orbit_from_bb`, `Orbit.rank_count` | Theorem 8.17 |
| Deep Bhattacharjee | Pontryagin towers | `Towers.rr_line_tower`, `Towers.rr_tower_tower`, `Towers.page_values` | Proposition 8.18, Theorem 8.22 |
| Deep Bhattacharjee | The survival inequality and the two theta edges | `Survival.survival_bound`, `Survival.two_theta` | Theorem A.79 |
| Deep Bhattacharjee | The support bound | `Support.support_bound`, `Support.row_three` | Proposition 8.25 |
| Deep Bhattacharjee | Bhattacharjee mirror stamps and the mirror criterion | `Mirror.w6_from_mirror_stamp`, `Mirror.w6_from_symmetric_bundle`, `Mirror.no_w6_without_stamp`, `Mirror.injective_on_plus`, `Mirror.full_count_iff`, `Mirror.sigma_target_even`, `Mirror.ht2_even` | Definition 8.15, Theorem 8.16 |
| Deep Bhattacharjee | The symmetric deformation lemma | new mathematics, not formalised in Lean; proved in the paper | Lemma H.5 |
| Deep Bhattacharjee | The units on the Weil plane: only ±1 can be imposed over Q(i) | `Mirror.i_reverses_weil`, `Mirror.minus_one_fixes_weil`, `Mirror.eisenstein_units_fix_weil`, `Mirror.zeta6_order` | Lemma H.1 |
| Deep Bhattacharjee | The mirror matrix M(t) = P(t)⊗P(t)⊗P(t) of the signed threefolds and its spectrum | `Mirror.dims_signed`, `Mirror.plus_signed`, `Mirror.minus_signed`, `Mirror.closed_dims`, `Mirror.closed_trace`, `Mirror.closed_plus`, `Mirror.eigenvalues`, `Mirror.row_sums`, `Mirror.same_sign_odd`, `Mirror.diag_ext` | Proposition H.9, Theorem H.10, Table 18, Figure 25 |
| Deep Bhattacharjee | The fixed-point formula for the mirror Euler characteristic | `Mirror.chi_iota_signed`, `Mirror.sign_free_on_two_torsion`, `Mirror.partner_reverses_sign`, `Mirror.odd_zero_points`, `Mirror.chi_iota_260` | Lemma H.16 |
| Deep Bhattacharjee | Even and odd sections of the line-bundle pieces | `Mirror.even_odd_one_curve`, `Mirror.split_Lh`, `Mirror.split_L` | Lemma H.15 |
| Deep Bhattacharjee | The mirror survival inequality and the demands on a mirror stamp | `Mirror.mirror_survival`, `Mirror.demands`, `Mirror.five_orbits` | Theorem H.17, Proposition H.18 |
| Deep Bhattacharjee | One threefold and its image under the units: no polarised shape | `Cancellation.iorbit_signs`, `Cancellation.weil_odd_theta_even`, `Cancellation.pluecker_terms` | Proposition H.19 |
| Deep Bhattacharjee | Block degrees of the Künneth model and the order of the cancellation (order six, four line bundles) | `Cancellation.no_short_line_path`, `Cancellation.six_four`; the block-degree lemma is new mathematics, not formalised in Lean; proved in the paper | Lemma H.20, Proposition H.21 |
| Deep Bhattacharjee | The full matrix of words of the 32 signed threefolds | `Cancellation.word_counts`, `Cancellation.word_totals` | Tables 13–17 |
| Deep Bhattacharjee | The mirror matrix of the signed n-folds in every dimension; the Eisenstein mirror matrix | `Cancellation.alln_table`, `Cancellation.alln_chi`, `Cancellation.alln_matches_three`, `Cancellation.eisenstein_chi` | Theorem H.13, Remark H.14 |
| Deep Bhattacharjee | The consequences of AB, (CM), (F3′) and of both | `Consequences.from_ab`, `Consequences.from_cm`, `Consequences.from_f3p`, `Consequences.from_both`, `Consequences.ab_alone`, `Consequences.f3p_alone`, `Consequences.minimal_tate`, `Consequences.minimal_lefD`, `Consequences.from_ab_hilb_kummer` | Corollaries 9.1–9.5 |
| Deep Bhattacharjee | The first-order obstruction as a product of a twist and a translation; the nine first-order relations; twists keep the level | `Product.factor_matches_kappa`, `Product.pure_vanish_principal`, `Product.mixed_nonzero`, `Product.line_bundle_relation`, `Product.level_rule` | Lemma H.22, Propositions H.23, H.24, Remark H.25 |
| Deep Bhattacharjee | Staircases: the line bundles of a stamp contain disjoint staircases L^{l_1}[s], L^{l_2}[s+1], … with Σ(r−2) ≥ 2; the paths of length six in the two remaining arrangements of eight | `Staircase.all31_pass`, `Staircase.a8_stairs`, `Staircase.b8_long`, `Staircase.segment_count` | Corollary H.26 |
| Deep Bhattacharjee | The staircase condition on the admissible states of the fine model (all 165 and 269 pass; in the first open arrangement the threefolds sit on the runs L^{l8}→L^{l1} and L^{l4}→L^{l5}); the homotopies on a path of length six are shared 1, 1, 2 among the three surfaces | `StairCycle.example_cycle`, `StairCycle.placement`; the state count is computed by [`python/fine_staircase.py`](python/fine_staircase.py) | text after Corollary H.26 |
| Deep Bhattacharjee | The Bhattacharjee ladder: the evaluation map from ∧*(H¹(O) ⊕ H⁰(T)) into Ext*(E,E) is a ring map, and its ranks bound every Extᵏ; at E₀⁶ the bound is (1, 12, 57, 112, 57, 12, 1) | `Ladder.hom_bound`; the ranks are computed by [`python/ladder.py`](python/ladder.py) | Proposition H.27, Corollary H.28 |
| Deep Bhattacharjee | Simple stamps: χ ≤ −20, with equality iff Ext is minimal; the congruence that rules out χ = −20 for threefolds with rank-zero line bundles; the two target Chern characters | `Ladder.simple_bound`, `Ladder.sixth_powers`, `Ladder.never_twelve`, `Ladder.chi_values`; the search is [`python/stamp_targets.py`](python/stamp_targets.py) | Corollaries H.29, H.30 |
| Deep Bhattacharjee | One twist is not enough: the excess count with a common twist; the signed threefolds at one twist never glue with at most nine line bundles in five shifts | `OneTwist.passage`, `OneTwist.shifts`, `OneTwist.ten`, `OneTwist.stairs_five`, `OneTwist.threefolds`; the enumeration is [`python/one_twist.py`](python/one_twist.py) | Proposition H.31, Corollary H.32 |
| Deep Bhattacharjee | Two twists: the splits that keep the polarised shape, the falling paths and the two-twist target | `TwoTwist.products`, `TwoTwist.T0_split`, `TwoTwist.T0_counts`, `TwoTwist.falling_degrees`, `TwoTwist.stairs_four`; programs [`python/two_twists.py`](python/two_twists.py), [`python/falling_paths.py`](python/falling_paths.py) | Propositions H.33, H.34, Corollary H.35 |
| Deep Bhattacharjee | The Bhattacharjee mirror matrix and the Bhattacharjee reciprocal mirror (the reciprocal equals the mirror matrix by Serre duality); what carries the lamp (Clifford algebra); the target ranks 46 and 514 ([`python/lamp_witt_one.py`](python/lamp_witt_one.py)); the lamp: (F3′) at Picard number 16 reduced to one lamp stamp, the rational K3-type subspace, the target rank 46 | `Reciprocal.bhattacharjee_reciprocal_mirror`, `Reciprocal.palindromic`, `Reciprocal.split_palindromic`, `Reciprocal.double_transposition`, `Reciprocal.hprod`, `Reciprocal.norms`; [`python/lamp_rank.py`](python/lamp_rank.py) | Theorem H.11, Section H.17 |
| Deep Bhattacharjee | The Landau model and the triple products on E₀ (first layer of the order-six products) | `Reciprocal.landau_identities`; programs [`python/elliptic_landau.py`](python/elliptic_landau.py), [`python/elliptic_m3.py`](python/elliptic_m3.py) | Propositions H.38, H.39 |
| Deep Bhattacharjee | The surface layer on E₀ × E₀ with the curves Γ(ζ); the shape of the assembly; the lamp lit at one point and the start of the lamp stamp | `Reciprocal.surface_counts`, `Reciprocal.assembly_counts` | Propositions H.40, H.41, H.61 |
| Deep Bhattacharjee | One term on each falling path: theta-stable retractions and the single comb | `OneTerm.single`, `OneTerm.characters`; [`python/single_term.py`](python/single_term.py) | Lemma H.42, Proposition H.43 |
| Deep Bhattacharjee | The first surface factor, evaluated on the fourfold cover | `SurfaceFactor.cover_dims`, `SurfaceFactor.deck_constants`; [`python/surface/`](python/surface) | Proposition H.44 |
| Deep Bhattacharjee | The global matrix of the target: the mirror matrix extended to all forty pieces, equal to its reciprocal by Serre duality, with χ = −114 by blocks | `GlobalMatrix.serre_surface`, `GlobalMatrix.blocks`, `GlobalMatrix.unglued_dims`; [`python/global_matrix.py`](python/global_matrix.py) | Proposition H.36, Remark H.37 |
| Deep Bhattacharjee | The Bhattacharjee mirror criterion for the lamp and the Bhattacharjee mirror matrix of the lamp ([`python/lamp_mirror/`](python/lamp_mirror)) | new mathematics, not formalized in Lean; proved in the paper | Theorems H.90, H.93, Lemmas H.91, H.92, Remark H.94 |
| Deep Bhattacharjee | The Bhattacharjee stamp statement (BS) and the Hodge conjecture for abelian varieties from it; the μ₄-mirror of the split eightfolds | new mathematics, not formalized in Lean; proved in the paper | Theorem 1.2, Proposition H.82 |
| Deep Bhattacharjee | Pairs of curves and the Koszul complexes between two curves, with characteristics and descent | `PairsCurves.phi_orbit`, `PairsCurves.intersections`, `PairsCurves.euler_terms`, `PairsCurves.sizes_stamp`, `PairsCurves.descent_dims`, `PairsCurves.characteristic`; [`python/twocurve/`](python/twocurve) | Lemma H.50, Proposition H.51 |
| Deep Bhattacharjee | The corrected falls and the innermost edge on surfaces with curves in ratio ±i; m₂(fall, exit) as evaluation at the two intersection points | `Innermost.degrees`, `Innermost.stamp_sizes`, `Innermost.model_sizes`; [`python/twocurve/fall.py`](python/twocurve/fall.py) | Proposition H.52 |
| Deep Bhattacharjee | The frequency test (his interference picture): the μ₄ characters of exits, entries, falls and powers of ϑ, and the selection rule on the surviving terms | `Frequencies.dimensions`, `Frequencies.exits_complete`; [`python/twocurve/freq.py`](python/twocurve/freq.py) | Proposition H.53 |
| Deep Bhattacharjee | The Bhattacharjee magic mirror matrix M(t; ξ) and the cancellation matrix (his chessboard and symmetry-overload pictures); the drawings of the mirror matrix, the global matrix and the sectors | `Magic.specialisations`, `Magic.at_i`, `Magic.sector_sums`; [`python/twocurve/magic.py`](python/twocurve/magic.py) | Theorem H.54, Remark H.55, Figures 27–29 |
| Deep Bhattacharjee | The equivariant Bhattacharjee ladder and the equivariant test of the χ = −114 target | `EqLadder.ladder_by_sector`, `EqLadder.natural_fails`, `EqLadder.iota_forced`; [`python/eqladder/`](python/eqladder) | Proposition H.56, Lemma H.57, Theorem H.58, Remark H.59, Figure 30 |
| Deep Bhattacharjee | The order-two test for arbitrary twists; where the obstruction lives; the ladder and its bumps (his road-and-ladder picture, with row reduction deciding each bump) | `EqTwist.witness_meets_bounds`, `EqTwist.obstruction_sectors`; [`python/eqladder/walsh_exact.py`](python/eqladder/walsh_exact.py) | Theorem H.60, Proposition H.61, Remark H.62 |
| Deep Bhattacharjee | The rule of form degrees and corners; the model with flat directions; the third surface factor of one decisive term and its reflection rule | `B3Factor.b3_degree`, `B3Factor.fall_dim`, `B3Factor.reflection_split`; [`python/entry/`](python/entry), [`python/block/corners.py`](python/block/corners.py) | Propositions H.65–H.67, Remark H.68 |
| Deep Bhattacharjee | The factors on the other surfaces and the census of the block (3,0,3) | `Block303.census`, `Block303.parity_rule`; [`python/entry/b12factor.py`](python/entry/b12factor.py), [`python/entry/b3general.py`](python/entry/b3general.py) | Proposition H.69 |
| Deep Bhattacharjee | Heisenberg staircases and the blow-up of the space of staircases along the zero locus of the block (his global covering and resolution picture) | `Heisenberg.survivors`, `Heisenberg.leading_order`; [`python/entry/heisen.py`](python/entry/heisen.py) | Proposition H.70, Remark H.71 |
| Deep Bhattacharjee | The Bhattacharjee reshuffle of the blocks (3,0,3) and (3,3,0) and the Bhattacharjee bump-nullification test, with the frequencies of theta functions on one curve | `Reshuffle.preserves_iff`, `Reshuffle.sectors`, `Reshuffle.mult_trace`; [`python/entry/reshuffle.py`](python/entry/reshuffle.py), [`python/entry/irotation.py`](python/entry/irotation.py) | Proposition H.72, Remark H.73 |
| Deep Bhattacharjee | The Bhattacharjee lock-and-dial construction (his locks, dials, keys and lamps): the four faces of a lock, the dial of gluings, master keys, lamps and wires, with the commutative diagrams K⁰, K², the wire square and the master-key triangle | new mathematics, not formalised in Lean; proved in the paper | Definition H.77, Proposition H.78, Remark H.79 |
| Deep Bhattacharjee | The Monster Dial question: whether one master key per discriminant class opens every Weil lock of a given size; answered by the smooth face of every lock being the same | `SmoothFace.ladder_shape`, `SmoothFace.first_classes`; [`python/smooth_face.py`](python/smooth_face.py) | Proposition H.80, Corollary H.81 |
| Deep Bhattacharjee | The decisive terms on one path: the trees of the three decisive blocks and their surface factors; the second edge on B₃ | `Decisive.decisive_degrees`; [`python/block/`](python/block) | Proposition H.63, Remark H.64 |
| Deep Bhattacharjee | The local formula for the discriminant of a cover and the G32 covers | computed in [`checks/`](checks); proved in the paper | Lemma C.10, Proposition C.11 |

## Scope

Nothing in this repository formalises algebraic geometry. Hodge structures,
algebraic cycles, derived categories, Shimura varieties and the cited
theorems (Floccari, Markman) and the statement (CM) need machinery that no Lean
library provides yet. The Lean file checks the finite arithmetic and the
propositional logic that the proofs of the paper use; the Julia and Python
programs recompute every finite quantity used in the proofs. Every proved
statement of the paper has its proof in the paper; statements obtained by
enumeration are marked as such there.

## Layout

```
lean/
  HodgeClosure.lean         the Lean file, Sections 1 to 21
  lean-toolchain            toolchain for checking the file on its own
julia/
  run_all.jl                runs every check program
  *.jl                      52 check programs (lattices, CM points, chains, link)
python/
  towers.py, towers3.py     Pontryagin towers of one, two and three levels
  support.py                support bound, non-split polarisation, Koszul gluing
  gluing.py                 slope 3/2 twist, thickened threefolds, common twists
  mirror.py                 mirror matrix of the signed threefolds, points of order two
checks/
  README.md                 the checks of Appendix C and their results
  covers/*.py               discriminants of Galois covers, local lengths, validations
  covers/gap/               supplier lattice of the G32 datum (GAP through libgap), logs
assets/banner.svg           banner
Axioms.lean                 axiom audit and #print axioms
axioms.txt                  output of Axioms.lean
lakefile.toml               Lake project (library HodgeClosure, source in lean/)
lean-toolchain              Lean 4.24.0
.github/workflows/lean.yml  build and audit on every push
CITATION.cff                citation metadata
```

## Acknowledgements

The Bhattacharjee bundles and the Bhattacharjee route through them (the
gauge-bundle criterion, orbit transport, Pontryagin towers, gluing along cuts,
Hecke smearing and the reflection–doubling lift), and the Bhattacharjee mirror
stamps with the mirror criterion, the mirror matrix and the mirror survival
inequality, are due to Deep Bhattacharjee.
The project was organised in [Anaxia](https://github.com/anaxia-research/anaxia),
the research workspace of Deep Bhattacharjee, and its construction engine
[eBLLM](https://github.com/anaxia-research/eBLLM).

## Citation

```bibtex
@misc{Bhattacharjee2026Hodge,
  author       = {Bhattacharjee, Deep and Bhattacharya, Ushashi},
  title        = {Hodge Classes for All Abelian Varieties},
  year         = {2026},
  note         = {Preprint},
  url          = {https://github.com/anaxia-research/fermat-hodge-}
}
```

## Licence

MIT ([`LICENSE`](LICENSE)).
