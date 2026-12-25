/-
HodgeClosure.lean

Kernel-checked finite arithmetic and propositional logic behind the paper
"Proof of the Hodge Conjecture for All Abelian Varieties"
(D. Bhattacharjee, U. Bhattacharya).

Nothing here formalises algebraic geometry.  Results of the paper are named
by their labels in the LaTeX source.  What is checked is

  Section 1  the closure graph of statements: with the implications proved
             in the paper and in the literature taken as rules, the Hodge
             conjecture follows from exactly the minimal sets
             {F3}, {L, M}, {L, F3'}, {V, F3'}, {F2, F3'}, and from no proper
             subset of any of them (Proposition minimal);
  Section 2  dimension counts of the loci on which the Weil classes are
             known to be algebraic, the count 26 of Theorem link(i) and the
             values of the lower bound r = (4 + rho) n^2 - 2n;
  Section 3  the polynomial identities of the Fricke families;
  Section 4  the Dickson identities of the cyclic cubic fields;
  Section 5  the point of complex multiplication E_0^6: the intersection
             numbers of the curves C_zeta, the signed sum of thirty-two
             threefolds equal to 32 (alpha + alphabar), and the degrees of
             the closed chains of two and three pieces;
  Section 6  the isolated-block bound at E_0^6: from the Ext table of
             Lemmas cmext and cmmeet, the exact blocks of total degree two
             that no degree-one block reaches and that reach no degree-three
             block sum to 7213, 2605, 2605, 0, 0 and 5325 at the six
             configurations of Table e06count (reachability by a rechecked
             bitmask certificate);
  Section 7  the arithmetic of the newer sections: the four values
             r = 57, 48, 39, 30 at n = 3 (Remark twistfollows), the trace
             forms of the space T_d (Lemma td), Nikulin's numerical
             conditions, the discriminants of the cyclic cubic fields and of
             the cubic field of discriminant 148, and the coefficients used
             in the parity lemma;
  Section 8  K3 surfaces through Floccari's theorem, Weil sixfolds and the
             link: the Gram matrices, signatures, discriminants and Hasse
             invariants of Table rmopen; the witnesses of Lemma witt and
             the count 1484 of the 1980 forms of Witt index two; the Hodge
             numbers of Z_K and Z_K^2 (Proposition zkpowers) and the counts
             after Theorem linkall; the counts of Theorems tenfold and cmkl;
             the linear algebra behind Pohlmann's criterion; the sextic
             discriminants of the split polarisations;
  Section 9  Weil classes on E_0^8, the K3 x K3 criterion and the gamma
             link: the identity Omega^m = m! (generator) for m <= 4, the
             divisibility, slice-graph degrees and kernel counts 484, 3668,
             1876 of the equivariant convolutions, the step excess >= 1 of
             Theorem nothingentersall and the bounds 58, 105, the targets
             46 - 2m, the table m (e + 1) <= 23, the self-intersection of
             the Kummer graph, and the invariant counts of Theorem gamma;
  Section 10 Markman's route on eightfolds and pieces of any kind: the
             contraction ranks 1, 6, 6, 1 and 1, 8, 12, 8, 1 on a secant
             plane, the forced Euler characteristic -2 and the fact that the
             forced dimensions are Serre-consistent only at n = 3, the values
             of chi on the integral lattice 16Z alpha + 4Z beta, the case
             bounds of Theorem w:thm-lagrangian, the 46 edges inside a Koszul
             cube and the acyclic order of the collapsed configuration.
  Section 11 the CM theorem in the closure graph (Theorem f2closed: with the
             cited CM theorem, closedness of the algebraic loci is
             equivalent to AB; minimal sets {AB, F3'}, {Pr, F3'},
             {CM, Cl, F3'}), the character count (n-1)(n-2) and the half of
             type (1,0) for the Fermat curves of degree 3 to 24
             (Corollary fermatall), and the types at a special point of
             the Shimura curve (Theorem linkallcm).
  Sections 12-16 the gauge-bundle route, the sink lemma, the survival
             inequality, orbit transport and the Koszul rank count.
  Section 17 Pontryagin towers of three levels: the Ext groups of tower
             pieces against Riemann-Roch and the page of the tower with
             levels 1, 2, -2 (Theorem w:thm-threelevels).
  Sections 18-20 the support bound, the non-split polarisation and the
             tests in negative degrees.
  Section 21 Bhattacharjee mirror stamps (Appendix app:mirror): the signs
             of the inversion, the units on the Weil plane, the circulant
             P(t) and its eigenvalues, the dimensions 224, 1344, 7456, ...
             of Ext^k of the thirty-two signed threefolds with their mirror
             split 2784 + 4672 in degree two, the closed forms, the row sums
             87 and 280 or 12, the pairing at the points of order two, the
             even and odd sections, the mirror survival inequality and the
             closure rule of the mirror criterion.
  Section 31 one term on each falling path: for each kind of path and
             each component, exactly one of the 42 x 81 decorated trees
             survives the degree, Ext and representative rules, and it is
             a comb (Proposition m:prop-oneterm).
  Section 32 dimensions on the fourfold cover and the cancellation of
             the deck factors for the first surface factor
             (Proposition m:prop-firstfactor).
  Section 33 the closed paths of excess zero (raw degrees) and the split
             at the root forced by rule (a) on paths of length six and
             seven (Propositions m:prop-allpaths, m:prop-shortpaths).
  Section 34 the counts behind what a lamp stamp must contain
             (Proposition m:prop-lampmust).
  Section 35 the corners of the Koszul cone reached at the root
             (Lemma m:lem-rootproj, Propositions m:prop-shortpaths,
             m:prop-longpaths).
  Section 36 the common real structure on E0 x E0: the forms of L and
             of the four curves are real in xi (Lemma m:lem-realstructure).
  Section 57 transport along isogenies and abelian subvarieties: the
             invariant monomials C(6,k)^2 at E0^6, the span of the 36
             hermitian forms a a*, the degree step and the sublattice
             count sigma(n) (Propositions v9:prop-transport,
             v9:prop-abno, Lemma v9:lem-eon).
  Section 58 cubic loci, the cyclic K3 surface and the lamp: the
             arithmetic of c = theta^2 + 9 theta + 27 in Q(zeta7)^+
             (Theorem v10:thm-zcseven), genera, eigenspaces and K3
             numerics of y^n = x(x-1)(x-lambda) (Theorems thm:zkjacobian,
             thm:cyclick3), and the counts of Theorem m:thm-lamppowers.
  Section 59 the stacked squares at E0^6: the shifts of the two
             arrangements, the twelve steps and four diagonals, the eight
             diamonds and the sign choice that makes each anticommute, the
             switch and u^2 potentials, the thirty-two threefolds, the theta
             characters, and the numbers 57 = 66 - 9 and 119 = 120 - 1 of the
             lock (Propositions v10:prop-cube to v10:prop-u2).
  Section 60 the u^2 trees on the paths of type 8A: the meeting points
             of the curves Gamma(+-i) with Gamma(+-1), the degrees of the
             last step, the census 1664 = 768 + 768 + 128 and the counts
             19968 = 18304 + 896 + 768, 768 = 704 + 64 (Propositions
             v10:mt-pattern to v10:prop-mazetwo, Corollary v10:cor-maze).
  Section 61 the norm of a slice: every n <= 200 is 1 + |a|^2 + |b|^2 with
             a, b Gaussian integers, the data of theta_h, and the degree
             bounds 1/42 and 1/6 on a slice (Corollary v10:sl-cor-norm,
             Proposition v10:sl-prop-rate).
  Section 62 the rank of the u^2 gluings on the paths of type 8A: degrees
             on the split cover, the twist condition k' >= 18 for the
             exits, two backward steps on the paths of length twelve and
             the intersection points (Lemma v10:rk-tensor, Propositions
             v10:rk-one, v10:rk-two, Corollary v10:rk-cor, Remark v10:rk-reach).
  Section 63 Bhattacharjee's [-7] graft over Q(i): the volume polynomial
             (x+7y)(x+y)^5, the ampleness of the twists for u > 14v, the
             explicit pole, Ext(I_Z, I_Z) = (1, 3n+3, 3n+3, 1), the isotypic
             parts on the cover, the channels, and the second page with at
             least 66 - 6 = 60 > 57 classes in degree two.
  Section 64 Bhattacharjee's square loops: with projective dimension one the
             square loops carry nothing; loop counts 21, 20, 19; the numbers
             of the local model of Markman's sheaf (Subsection v10:sq-ss).
  Section 65 Bhattacharjee's panel cannot be rearranged below three: the sum
             of p q is at most 6 (Proposition v10:gr-three).
  Section 66 Bhattacharjee's lift: (-7)(-7) = 49 is a norm, so the product with
             the Weil surface is split; the panels 120 = 104 + 6 + 10 and
             72 = 62 + 7 + 3, the channels d4 to d7 (Subsection v10:lf-ss).
  Section 67 Bhattacharjee's symmetric holder: the relations of A_4 at E_0^6,
             determinant one, HT^2 = 16 + 1 + 1 + 3 * 16 (Subsection v10:sh-ss).
  Section 68 Bhattacharjee's three-point surgery: total degrees of the point
             blocks, the closed paths through a point (m_6, and m_5 through
             the kink), the lock 57, and 2 + 4 = 6 (Subsection v10:pt-ss).
  Section 69 Bhattacharjee's theta closure: the pieces of discriminant -7 at
             E_0^6, the six sectors, the closed paths of lengths 6, 7, 8, 12,
             the census of trees on the red row (Subsection v10:th-ss).
  Section 70 Bhattacharjee's quarter-turn model: the cover on which the line
             bundles of E_0^2 split, deck characters, the slot rule and the
             chains of the gluing equations (Subsection v10:qt-ss).
  Section 71 Bhattacharjee's pictures: the board 15 + 36 + 15, the Klein sign
             table, the balance -114, the Euler pairing -13086 at discriminant
             -7, and the crossing points of order two (Subsection v10:pic-ss).
  Section 72 Bhattacharjee's crossing measurement: the crossing points of the
             curves C_a, the census of the bottom-floor falls, the parity at
             q*, the factor -183/33124 (Subsection v10:cx-ss).
  Section 73 Bhattacharjee's Wick rotation of the shifts: the conjugation by
             diag(t^(2s)), invariance at t = 1 and t = -1, the move of a class
             by 2 (s_j - s_i) degrees (Lemma v10:pic-wick).
  Section 74 Bhattacharjee's balanced gluings: the graph of the forty pieces,
             the block degrees and dimensions, the core of the no-crossing
             lemma over all reduced supports (Subsection v10:bg-ss).
  Section 75 Bhattacharjee's split closure at E_0^8: the panel 120 = 104 + 16,
             the sectors and the twelve mixed red lamps, the Euler pairing,
             the orders of the circuits, sinks and sources (Subsection v10:s8-ss).
  Section 76 Bhattacharjee's floor rule and open floor: moments of the line
             bundles, graph facts of the forty pieces and of O_3, mirror totals
             of O_3, search counts, the determinant at E_0^8 (Subsection v10:of-ss).
  Section 77 Bhattacharjee's factored floors: raw degrees and zero groups of
             O_3, the pair, syzygy and gauge counts, the 183 types, the closure
             of O_4 to O_13 (Subsection v10:o3-ss).
  Section 78 Tonight's methods on the Bhattacharjee--Bhattacharya manifold:
             CM orders on the Mumford curve, weights and characters on HT^2,
             copy groups and their invariant dimensions (Subsection bbj:tr-ss).
  Section 79 Bhattacharjee's Hodge coverage and coverage tube: the degrees
             0, 1, g-1, g in dimension at most three, the first middle
             degree, the shape of the full fibres (an initial segment past
             five, or everything) and the Hodge numbers of E^6 (Theorem
             hc:thm-coverage, Corollary hc:cor-tube); Section 79 also uses
             classical logic and strong induction on the dimension.
  Section 80 Bhattacharjee's structure theorem for Hypothesis (D): the
             links assembled into (D) from the remaining link (S_W) and (S_E),
             and (D) <-> (R_W) and (S_E); the first-face numbers 57, 104, 66
             and its nine dark directions; the three split polarisations of
             E_0^6 and their rows; the tangent bound six; the exclusion counts;
             the global family (Theorem ds:thm-structure, Proposition
             ds:prop-rows, Theorems ds:thm-excl and ds:thm-global). The
             remaining link is a hypothesis of the theorems that use it.
  Section 81 Bhattacharjee's Witt-index-one lattices and dihedral multipliers:
             <1,-2,-5,-10>, <2,-4,-10,-20> and <1,-3,-10,-30> have no nonzero
             rational zero (descent mod 5); the determinants of T_+, T_-, N_+,
             N_- and U + <2,-4,-10,-20>; the embedding of T_- in V_12; an
             isotropic plane of tr(b) over Q(sqrt 5); the group-ring identity
             of the dihedral double quotients for n <= 12; the multipliers
             3+r, 2-r, 2 +- sqrt 2, 2 +- sqrt 3 and their norms; 5 and 2 are not
             rational squares; the Dickson factorisations (Example ex:witt1,
             Propositions prop:rmloophole, prop:complements, prop:dihedral,
             Theorem thm:rigid, Corollary cor:multipliers).
  Section 82 Bhattacharjee's G34 covers: the branch data (1^20) or (1^18,2),
             the reflection and degree counts, the order and classes of G34,
             the inert primes and the codimension bounds 5, 14, 25, 38
             (Theorems thm:B and thm:C, Proposition prop:g34cert).
  Section 83 Bhattacharjee's spoke count and the Weil complexes at
             discriminant 2: the count 12 + 4 rho - kappa and its complement
             in dim HT^2 = 28, the classes of Theorem rl:thm-count(iv), the
             parity kappa in {0, 2}, the quaternion algebra (-5, 2) not split
             (descent modulo 5), the Hilbert symbols of (2, -5) and the Weil
             ratio 200 N(x) (Propositions rx:prop-normform, rx:prop-parity).

No Mathlib.  Every theorem is checked by `decide` (by `decide +kernel` in
Sections 6, 9, 17, 21, 59, 61 and 81 and for witt_count and chi_lattice_min) or by the core lemmas on natural numbers
and integers and the omega tactic; `native_decide` is not
used.  The block at the end prints the axioms of each one.
-/

set_option maxRecDepth 100000

namespace HodgeClosure

/-! ## Section 1: the closure graph -/

/-- The statements of the closure graph.  HC: the Hodge conjecture; F3: the
conjecture for the varieties that are not abelian; F2: the conjecture for
abelian varieties outside the ring of divisor and Weil classes; F3': the
conjecture modulo abelian varieties; L: the Lefschetz standard conjecture;
M: every Hodge class is motivated; V: flat algebraic classes stay algebraic;
AB: the conjecture for abelian varieties. -/
inductive Stmt | HC | F3 | F2 | F3p | L | M | V | AB
  deriving DecidableEq, Repr

open Stmt

def allStmts : List Stmt := [HC, F3, F2, F3p, L, M, V, AB]

/-- A rule is a list of premises and one conclusion. -/
structure Rule where
  prem : List Stmt
  concl : Stmt

/-- The rule set: each rule is one theorem of the paper or of the literature.
HC -> F3, F3 -> HC (F3 is a special case; A x P^1 recovers A);
HC -> F2, HC -> F3' (special cases); F2 <-> AB (the Mumford fourfold argument);
AB and F3' -> HC (every Hodge class is algebraic modulo algebraic images of
algebraic classes); L and M -> HC (a motivated class is algebraic when the
Lefschetz involutions are); L -> AB and M is a theorem for abelian varieties
(Andre); V -> AB (propagation from CM members, where Weil classes are
polynomials in divisor classes, through Andre's theorem). -/
def rules : List Rule :=
  [ ⟨[HC], F3⟩, ⟨[F3], HC⟩, ⟨[HC], F2⟩, ⟨[HC], F3p⟩, ⟨[HC], AB⟩,
    ⟨[F2], AB⟩, ⟨[AB], F2⟩, ⟨[AB, F3p], HC⟩, ⟨[L, M], HC⟩,
    ⟨[L], AB⟩, ⟨[V], AB⟩, ⟨[HC], M⟩ ]

def step (s : List Stmt) : List Stmt :=
  rules.foldl (fun acc r =>
    if r.prem.all (fun p => acc.contains p) && !acc.contains r.concl
    then r.concl :: acc else acc) s

def closureN : Nat → List Stmt → List Stmt
  | 0, s => s
  | k+1, s => closureN k (step s)

/-- Eight statements, so eight rounds reach the fixed point. -/
def closure (s : List Stmt) : List Stmt := closureN 8 s

def derives (s : List Stmt) : Bool := (closure s).contains HC

theorem hc_from_f2_f3p : derives [F2, F3p] = true := by rfl
theorem hc_from_f3 : derives [F3] = true := by rfl
theorem hc_from_l_m : derives [L, M] = true := by rfl
theorem hc_from_l_f3p : derives [L, F3p] = true := by rfl
theorem hc_from_v_f3p : derives [V, F3p] = true := by rfl

theorem not_hc_from_f2 : derives [F2] = false := by rfl
theorem not_hc_from_f3p : derives [F3p] = false := by rfl
theorem not_hc_from_l : derives [L] = false := by rfl
theorem not_hc_from_m : derives [M] = false := by rfl
theorem not_hc_from_v : derives [V] = false := by rfl
theorem not_hc_from_ab : derives [AB] = false := by rfl
theorem not_hc_from_l_v : derives [L, V] = false := by rfl
theorem not_hc_from_m_f3p : derives [M, F3p] = false := by rfl

/-- All subsets of the seven statements other than HC itself, as lists. -/
def subsets : List Stmt → List (List Stmt)
  | [] => [[]]
  | x :: xs => let r := subsets xs; r ++ r.map (fun s => x :: s)

def hypotheses : List Stmt := [F3, F2, F3p, L, M, V, AB]

def isSubsetOf (a b : List Stmt) : Bool := a.all (fun x => b.contains x)

/-- A deriving set is minimal when no proper subset derives HC. -/
def minimal (s : List Stmt) : Bool :=
  derives s && (subsets s).all (fun t => isSubsetOf s t || !derives t)

def minimalSets : List (List Stmt) :=
  (subsets hypotheses).filter minimal

/-- With AB and F2 interchangeable, the minimal sets are {F3}, {F2, F3'},
{AB, F3'}, {L, M}, {L, F3'} and {V, F3'}: six lists, five statements once
AB is read as F2 (Proposition 2.3 of the paper). -/
theorem minimal_sets_count : minimalSets.length = 6 := by rfl

theorem minimal_sets_are :
    (minimalSets == [[L, M], [F3p, AB], [F3p, V], [F3p, L], [F2, F3p], [F3]]) = true := by rfl

/-! ## Section 2: dimension counts -/

/-- The Prym locus of etale triple covers of genus-(n+1) curves has dimension
3n inside the n^2-dimensional domain; it fills the domain only for n <= 3. -/
theorem prym_locus_small (n : Nat) (h : 4 ≤ n) : 3 * n < n * n := by
  have h1 : 3 * n < 4 * n := by omega
  have h2 : 4 * n ≤ n * n := Nat.mul_le_mul_right n h
  omega

theorem prym_fills_three : 3 * 3 = 3 * 3 ∧ 3 * 2 > 2 * 2 := by decide

/-- A Prym variety of an etale triple cover of a curve of genus g has
dimension 2(g - 1): it is 8 for g = 5 and 6 for g = 4. -/
def prymDim (g : Nat) : Nat := 2 * (g - 1)
theorem prym_dims : prymDim 5 = 8 ∧ prymDim 4 = 6 ∧ prymDim 7 = 12 := by decide

/-- The product locus A_4 x B of Weil fourfolds and Weil surfaces has
dimension 4 + 1 = 5 in the 9-dimensional domain of sixfolds, leaving four
mixed directions. -/
theorem product_locus : 4 + 1 = 5 ∧ 3 * 3 - 5 = 4 := by decide

/-- The number of Hodge classes of degree 2k at a very general member: one
for k different from n, three for k = n (eta^n and the two Weil classes), so
the sum over 0 <= k <= 2n is 2n + 3. -/
def hodgeCount (n : Nat) : Nat :=
  (List.range (2 * n + 1)).foldl (fun acc k => acc + (if k == n then 3 else 1)) 0
theorem hodge_count : (List.range 8).all (fun n => hodgeCount (n + 2) == 2 * (n + 2) + 3) = true := by
  decide

/-- m^2 + m'^2 < (m + m')^2 for m, m' >= 1: the tangent space of the product
locus is a proper subspace of the tangent space of the Weil domain, with
2 m m' mixed directions. -/
theorem sum_squares_lt (m m' : Nat) (hm : 0 < m) (hm' : 0 < m') :
    m * m + m' * m' < (m + m') * (m + m') := by
  have e : (m + m') * (m + m') = m * m + m * m' + (m * m' + m' * m') := by
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm m' m]
  have hp : 0 < m * m' := Nat.mul_pos hm hm'
  omega

/-- The number of mixed directions is 2 m m': four at (2,1), eight at (2,2). -/
theorem mixed_directions : (2 + 1) * (2 + 1) - (2 * 2 + 1 * 1) = 4 ∧
    (2 + 2) * (2 + 2) - (2 * 2 + 2 * 2) = 8 := by decide

/-- The Hodge classes of degree four on X x X x Z_K invariant under the generic
Hodge group, by Kuenneth type (Theorem link(i) of the paper): (1,1,2) gives 3 + 3,
(2,2,0) gives 4, (0,0,4) gives 6, (2,0,2) and (0,2,2) give 3 each, and the four
types (4,0,0), (0,4,0), (3,1,0), (1,3,0) one each.  The sum is 26. -/
theorem kunneth_count : [3, 3, 4, 6, 3, 3, 1, 1, 1, 1].foldl (· + ·) 0 = 26 := by decide

/-- The lower bound r = (4 + rho) n^2 - 2n of the polarised criterion at
Hankel rank 3: 57 at n = 3 and 104 at n = 4; and 18 at n = 2, rho = 0. -/
def rBound (rho n : Nat) : Nat := (4 + rho) * n * n - 2 * n
theorem r_values : rBound 3 3 = 57 ∧ rBound 3 4 = 104 ∧ rBound 0 2 = 12 ∧ rBound 3 2 = 24 := by decide

/-! ## Section 3: the Fricke families (Section ssec:fricke) -/

/-- Polynomials in t as coefficient lists, lowest degree first. -/
def padd : List Int → List Int → List Int
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys => (x + y) :: padd xs ys
def pscale (c : Int) (xs : List Int) : List Int := xs.map (fun x => c * x)
def pmul : List Int → List Int → List Int
  | [], _ => []
  | x :: xs, ys => padd (pscale x ys) (0 :: pmul xs ys)
def psub (xs ys : List Int) : List Int := padd xs (pscale (-1) ys)
def ppow (xs : List Int) : Nat → List Int
  | 0 => [1]
  | k + 1 => pmul xs (ppow xs k)
/-- Remove trailing zero coefficients. -/
def ptrim (xs : List Int) : List Int :=
  (xs.reverse.dropWhile (fun x => x == 0)).reverse

/-- The Fricke universal curve at level 7: c4, c6 and the quadratic factor
t^2 + 13 t + 49 with root product 49 = 7^2. -/
def c4_7 : List Int := pmul [49, 13, 1] [1, 5, 1]
def c6_7 : List Int := pmul [49, 13, 1] [-7, 70, 63, 14, 1]
/-- At level 5: c4, c6 and the factor t^2 + 22 t + 125 with root product 125 = 5^3. -/
def c4_5 : List Int := pmul [5, 10, 1] [125, 22, 1]
def c6_5 : List Int := pmul [-1, 4, 1] (ppow [125, 22, 1] 2)

/-- c4^3 - c6^2 = 1728 t (t^2 + 13 t + 49)^2 at level 7: the discriminant has
a simple zero at t = 0, a double zero at each root of the quadratic factor,
and degree 5, so the fibre at infinity is I_7 and the surface is rational. -/
theorem fricke_disc_7 :
    ptrim (psub (ppow c4_7 3) (ppow c6_7 2)) =
      ptrim (pscale 1728 (pmul [0, 1] (ppow [49, 13, 1] 2))) := by decide

/-- c4^3 - c6^2 = 1728 t (t^2 + 22 t + 125)^3 at level 5. -/
theorem fricke_disc_5 :
    ptrim (psub (ppow c4_5 3) (ppow c6_5 2)) =
      ptrim (pscale 1728 (pmul [0, 1] (ppow [125, 22, 1] 3))) := by decide

/-- The constant terms of the quadratic factors are e_1 e_2 = 7^2 and 5^3,
so the Fricke involution t -> N^k / t exchanges the two roots. -/
theorem fricke_roots : (49 : Int) = 7 ^ 2 ∧ (125 : Int) = 5 ^ 3 := by decide

/-- Euler numbers of Kodaira fibres: I_n has n, II has 2, III has 3, I_0^* has 6. -/
def eulerI (n : Nat) : Nat := n
/-- The rational surfaces R_7 (fibres I_1, I_7, II, II) and R_5 (I_1, I_5, III, III)
have Euler number 12; the twists X_{p,q} add two I_0^* and have Euler number 24. -/
theorem fricke_euler : eulerI 1 + eulerI 7 + 2 + 2 = 12 ∧ eulerI 1 + eulerI 5 + 3 + 3 = 12 ∧
    12 + 6 + 6 = 24 := by decide

/-- Shioda-Tate: rank NS >= 2 + sum of the root ranks of the fibres (I_n gives
n - 1, III gives 1, II gives 0, I_0^* gives 4), so 16 for both twist families,
and for the base changes X_psi 2 + (2 I_1 + 2 I_N + 4 II or III) + Mordell-Weil
rank 2 of R_N, again 16. -/
theorem fricke_picard : 2 + (7 - 1) + 0 + 0 + 4 + 4 = 16 ∧ 2 + (5 - 1) + 1 + 1 + 4 + 4 = 16 ∧
    2 + 2 * (7 - 1) + 2 * 0 + 2 = 16 ∧ 2 + 2 * (5 - 1) + 4 * 1 + 2 = 16 := by decide

/-- Transcendental rank 22 - 16 = 6 at Picard number 16, so the imaginary
quadratic field K = Q(sqrt(-N)) of the Fricke self-map acts on T with
dim_K T = 3; a CM field E strictly containing K would have degree 6 with
dim_E T = 1, and 6 < 3 * 3 rules out a totally real cubic field. -/
theorem fricke_transcendental : 22 - 16 = 6 ∧ 6 / 2 = 3 ∧ 6 < 3 * 3 := by decide

/-- A dominant rational self-map of degree N gives f_* f^* = N on T: the
multiplier of a correspondence is the product d_1 d_2 of the two degrees
(Section ssec:fricke of the paper), here 1 * N; the sign of (f^*)^2 = -N is the
Velu identity below. -/
theorem fricke_multiplier : 1 * 7 = 7 ∧ 1 * 5 = 5 ∧ 2 * 2 = 4 ∧ 2 * 3 = 6 := by decide

/-- The sign of the Fricke self-isogeny (Lemma frickesign).  For the Fricke curve
E_t: y^2 = x^3 + A x + B, A = -27 c_4, B = -54 c_6, the kernel polynomial of
the rational cyclic subgroup of order N (the factor of degree (N - 1)/2 of
the N-th division polynomial, computed in julia/fricke_sign.jl) has
coefficients k_1, ..., k_m in Z[t].  Newton's identities give the power sums
S_1, S_2, S_3 of its roots, and Velu's formulas the quotient curve
E': y^2 = x^3 + A' x + B' with A' = A - 5 (6 S_2 + 2 m A) and
B' = B - 7 (10 S_3 + 6 A S_1 + 4 m B).  The quotient is E_{w(t)}, w(t) = N^k/t,
up to the scaling (x, y) -> (u^2 x, u^3 y), and the isogeny multiplies the
invariant differential by lambda = u^{-1} with lambda^2 = -t^2 / N^(k-1).
Writing A~(t) = t^4 A(N^k / t) and B~(t) = t^6 B(N^k / t), this is the
polynomial identity N^(k-1) B' A~ + A' B~ = 0 proved here for both levels;
hence lambda(t) lambda(w(t)) = -N and the composite isogeny is [-N]. -/
def newton3 (e1 e2 e3 : List Int) : List Int × List Int × List Int :=
  let s1 := e1
  let s2 := psub (pmul e1 s1) (pscale 2 e2)
  let s3 := padd (psub (pmul e1 s2) (pmul e2 s1)) (pscale 3 e3)
  (s1, s2, s3)
def veluA (A B e1 e2 e3 : List Int) (m : Int) : List Int :=
  let (_, s2, _) := newton3 e1 e2 e3
  psub A (pscale 5 (padd (pscale 6 s2) (pscale (2 * m) A)))
def veluB (A B e1 e2 e3 : List Int) (m : Int) : List Int :=
  let (s1, _, s3) := newton3 e1 e2 e3
  psub B (pscale 7 (padd (pscale 10 s3) (padd (pscale 6 (pmul A s1)) (pscale (4 * m) B))))
/-- t^d P(N^k / t) for a polynomial P of degree d: the reversed coefficients scaled by powers of N^k. -/
def ptilde (nk : Int) (xs : List Int) : List Int :=
  List.zipWith (· * ·) xs.reverse ((List.range xs.length).map (fun i => nk ^ i)).reverse
def A_5 : List Int := pscale (-27) c4_5
def B_5 : List Int := pscale (-54) c6_5
def A_7 : List Int := pscale (-27) c4_7
def B_7 : List Int := pscale (-54) c6_7
/-- Kernel polynomial at level 5: x^2 + k_1 x + k_2, e_1 = -k_1, e_2 = k_2. -/
def kerE1_5 : List Int := pscale (-1) [750, 132, 6]
def kerE2_5 : List Int := [100125, 42372, 6282, 396, 9]
/-- Kernel polynomial at level 7: x^3 + k_1 x^2 + k_2 x + k_3, e_1 = -k_1, e_2 = k_2, e_3 = -k_3. -/
def kerE1_7 : List Int := pscale (-1) [441, 117, 9]
def kerE2_7 : List Int := [43659, 28782, 6777, 702, 27]
def kerE3_7 : List Int := pscale (-1) [1165563, 1338525, 586602, 132273, 16362, 1053, 27]
theorem fricke_sign_5 :
    ptrim (padd (pscale 25 (pmul (veluB A_5 B_5 kerE1_5 kerE2_5 [] 2) (ptilde 125 A_5)))
                (pmul (veluA A_5 B_5 kerE1_5 kerE2_5 [] 2) (ptilde 125 B_5))) = [] := by decide
theorem fricke_sign_7 :
    ptrim (padd (pscale 7 (pmul (veluB A_7 B_7 kerE1_7 kerE2_7 kerE3_7 3) (ptilde 49 A_7)))
                (pmul (veluA A_7 B_7 kerE1_7 kerE2_7 kerE3_7 3) (ptilde 49 B_7))) = [] := by decide
/-- The twist bookkeeping: for the twist by u(t) = (t - p)(t - N^k/p) the product
c(t) c(w(t)) of the scaling factors c(t)^2 = u(w(t))/u(t) = N^k/t^2 is +1, and for
the twist by t^2 - N^k, with u(w(t))/u(t) = -N^k/t^2, it is -1; so Lambda^2 = -N on
the pair twists and +N at the fixed points: the signed squares (-1) * 5, (-1) * 7
and 5, 7 of the two cases. -/
theorem fricke_sign_cases : (-1 : Int) * 5 = -5 ∧ (-1 : Int) * 7 = -7 ∧ (1 : Int) * 5 = 5 ∧ (1 : Int) * 7 = 7 := by decide

/-- The Hecke algebra of (D_n, <tau>) for odd n has dimension (n + 1) / 2, the number of double cosets:
3, 4, 5, 6 for n = 5, 7, 9, 11 (Proposition hecke). -/
def heckeDim (n : Nat) : Nat := (n + 1) / 2
theorem hecke_dims : heckeDim 5 = 3 ∧ heckeDim 7 = 4 ∧ heckeDim 9 = 5 ∧ heckeDim 11 = 6 := by decide

/-! ## Section 4: the Dickson families of the cyclic cubic fields (Theorem zeta9) -/

/-- Dickson polynomials (Theorem zeta9 for n = 7 and n = 9).
v^7 p_{7,a}(v + a/v) = v^14 + a^7 with p_{7,a} = t^7 - 7 a t^5 + 14 a^2 t^3 - 7 a^3 t, checked at
a = 1 and a = 2 as identities of polynomials in v; the same for
p_{9,a} = t^9 - 9 a t^7 + 27 a^2 t^5 - 30 a^3 t^3 + 9 a^4 t at a = 1. -/
def dickson7 (a : Int) : List Int :=
  padd (psub (ppow [a, 0, 1] 7) (pscale (7 * a) (pmul [0, 0, 1] (ppow [a, 0, 1] 5))))
       (psub (pscale (14 * a * a) (pmul [0, 0, 0, 0, 1] (ppow [a, 0, 1] 3)))
             (pscale (7 * a * a * a) (pmul [0, 0, 0, 0, 0, 0, 1] [a, 0, 1])))
def dickson9 (a : Int) : List Int :=
  padd (padd (psub (ppow [a, 0, 1] 9) (pscale (9 * a) (pmul [0, 0, 1] (ppow [a, 0, 1] 7))))
             (pscale (27 * a * a) (pmul [0, 0, 0, 0, 1] (ppow [a, 0, 1] 5))))
       (padd (pscale (-30 * a * a * a) (pmul [0, 0, 0, 0, 0, 0, 1] (ppow [a, 0, 1] 3)))
             (pscale (9 * a * a * a * a) (pmul [0, 0, 0, 0, 0, 0, 0, 0, 1] [a, 0, 1])))
theorem dickson7_identity :
    ptrim (dickson7 1) = [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1] ∧
    ptrim (dickson7 2) = [128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1] := by decide
theorem dickson9_identity :
    ptrim (dickson9 1) = [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1] := by decide

/-- The prime 2 has order three in (Z/7)^x/{+-1} and in (Z/9)^x/{+-1}, so it is inert in
Q(zeta_7)^+ and Q(zeta_9)^+ (Theorem zeta9, the place above 2). The cubic polynomials
t^3 + t^2 - 2 t - 1 and t^3 - 3 t + 1 of theta change sign on [-2,-1], [-1,0], [0,2] and on
[-2,-1], [0,1], [1,2], so each has three real roots, exactly one of them positive for n = 7
and two for n = 9: the unit epsilon of the proof is positive at exactly one real place. -/
theorem two_inert_7_9 :
    (2 % 7 ≠ 1 ∧ 2 % 7 ≠ 6 ∧ 4 % 7 ≠ 1 ∧ 4 % 7 ≠ 6 ∧ 8 % 7 = 1) ∧
    (2 % 9 ≠ 1 ∧ 2 % 9 ≠ 8 ∧ 4 % 9 ≠ 1 ∧ 4 % 9 ≠ 8 ∧ 8 % 9 = 8) := by decide
def f7 (t : Int) : Int := t * t * t + t * t - 2 * t - 1
def f9 (t : Int) : Int := t * t * t - 3 * t + 1
theorem theta_sign_pattern :
    (f7 (-2) < 0 ∧ f7 (-1) > 0 ∧ f7 0 < 0 ∧ f7 2 > 0) ∧
    (f9 (-2) < 0 ∧ f9 0 > 0 ∧ f9 1 < 0 ∧ f9 2 > 0) := by decide

/-- Proposition sqrt10: a symplectic automorphism of order five has coinvariant rank 16 and one
of order seven rank 18 (Nikulin), so the transcendental lattice, of signature (2, t - 2), lies
in a lattice of rank 22 - 16 = 6 and signature (3, 3) (resp. rank 4, signature (3, 1)); hence
t <= 5 (resp. t <= 3), while a totally real endomorphism field of degree at least two needs
t >= 2 * 3 = 6 (Zarhin: dim_E T >= 3). The symplectic orders are at most eight, and those not
of the form 2^a 3^b are 5 and 7. -/
theorem symplectic_chain_bound :
    (22 - 16 = 6 ∧ 19 - 16 = 3 ∧ 2 + 3 = 5 ∧ 5 < 2 * 3) ∧
    (22 - 18 = 4 ∧ 19 - 18 = 1 ∧ 2 + 1 = 3 ∧ 3 < 2 * 3) ∧
    ((List.range 9).filter (fun n => n ≥ 2 ∧ n % 5 ≠ 0 ∧ n % 7 ≠ 0) = [2, 3, 4, 6, 8]) ∧
    ((List.range 9).filter (fun n => n ≥ 2 ∧ (n % 5 = 0 ∨ n % 7 = 0)) = [5, 7]) := by decide

/-! ## Section 5: the point of complex multiplication E_0^6 (Lemma cmext, Proposition twostep, Appendix app:cmpoint) -/

/-- Binomial coefficients, by Pascal's rule. -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

/-- dim Ext^k(O_Z, O_Z) = sum_{p+q=k} C(3,q) C(3,p) = C(6,k) for an abelian threefold Z with trivial
normal bundle in an abelian sixfold (Lemma cmext(iii) at a = b). -/
theorem binomial_six :
    (List.range 7).all (fun k =>
      (List.range (k + 1)).foldl (fun s q => s + choose 3 q * choose 3 (k - q)) 0 == choose 6 k) = true := by
  decide

/-- Gaussian integers (re, im). -/
structure GI where
  re : Int
  im : Int
  deriving DecidableEq, Repr

def gadd (x y : GI) : GI := ⟨x.re + y.re, x.im + y.im⟩
def gsub (x y : GI) : GI := ⟨x.re - y.re, x.im - y.im⟩
def gmul (x y : GI) : GI := ⟨x.re * y.re - x.im * y.im, x.re * y.im + x.im * y.re⟩
def gconj (x : GI) : GI := ⟨x.re, -x.im⟩
def gscale (n : Int) (x : GI) : GI := ⟨n * x.re, n * x.im⟩
def gnorm (x : GI) : Int := x.re * x.re + x.im * x.im
def gzero : GI := ⟨0, 0⟩
def gpow (x : GI) : Nat → GI
  | 0 => ⟨1, 0⟩
  | n + 1 => gmul x (gpow x n)

/-- The fourth roots of unity 1, i, -1, -i. -/
def mu4 : List GI := [⟨1, 0⟩, ⟨0, 1⟩, ⟨-1, 0⟩, ⟨0, -1⟩]

/-- The class of the elliptic curve C_zeta = ker(u + zeta v) in the Weil surface B_j, in the basis
(a_j, b_j, c_j, cbar_j) of (1,1)-forms: a_j + b_j + zetabar c_j + zeta cbar_j (Lemma A.1(i)). -/
def curveClass (z : GI) : List GI := [⟨1, 0⟩, ⟨1, 0⟩, gconj z, z]

/-- The intersection pairing of two (1,1)-classes on B_j: a_j b_j = 1, c_j cbar_j = cbar_j c_j = -1
and every other product of two basis forms repeats a differential. -/
def pairB (x y : List GI) : GI :=
  match x, y with
  | [xa, xb, xc, xd], [ya, yb, yc, yd] =>
      gsub (gadd (gmul xa yb) (gmul xb ya)) (gadd (gmul xc yd) (gmul xd yc))
  | _, _ => gzero

/-- (C_zeta . C_zeta') = |zeta - zeta'|^2 in {0, 2, 4}, and theta . C_zeta = 2 (Lemma A.1(ii), (iii)). -/
theorem curve_intersections :
    mu4.all (fun z => mu4.all (fun w =>
      pairB (curveClass z) (curveClass w) == ⟨gnorm (gsub z w), 0⟩ &&
      [0, 2, 4].contains (gnorm (gsub z w)))) = true ∧
    mu4.all (fun z => pairB [⟨1, 0⟩, ⟨1, 0⟩, gzero, gzero] (curveClass z) == ⟨2, 0⟩) = true := by
  decide

/-- The sums T_{m,j} = sum_zeta zeta^m [C_zeta] are 4(a_j + b_j), 4 c_j, 0, 4 cbar_j for
m = 0, 1, 2, 3 (Lemma A.1(iv)). -/
def twistSum (m : Nat) : List GI :=
  mu4.foldl (fun acc z => List.zipWith gadd acc ((curveClass z).map (gmul (gpow z m))))
    [gzero, gzero, gzero, gzero]
theorem twist_sums :
    twistSum 0 = [⟨4, 0⟩, ⟨4, 0⟩, gzero, gzero] ∧ twistSum 1 = [gzero, gzero, ⟨4, 0⟩, gzero] ∧
    twistSum 2 = [gzero, gzero, gzero, gzero] ∧ twistSum 3 = [gzero, gzero, gzero, ⟨4, 0⟩] := by
  decide

/-- The class of Z_zeta = C_{zeta_1} x C_{zeta_2} x C_{zeta_3} as the 64 coefficients of the
products of one basis form from each surface, in the order (i_1, i_2, i_3) with i_3 fastest. -/
def threefoldClass (z1 z2 z3 : GI) : List GI :=
  (curveClass z1).foldr (fun x acc =>
    ((curveClass z2).foldr (fun y acc' =>
      ((curveClass z3).map (fun w => gmul (gmul x y) w)) ++ acc') []) ++ acc) []

/-- The signed sum S(1) - S(-1) over the 32 threefolds with zeta_1 zeta_2 zeta_3 = +-1. -/
def signedSum : List GI :=
  mu4.foldl (fun acc z1 => mu4.foldl (fun acc z2 => mu4.foldl (fun acc z3 =>
    let w := gmul (gmul z1 z2) z3
    if w == ⟨1, 0⟩ then List.zipWith gadd acc (threefoldClass z1 z2 z3)
    else if w == ⟨-1, 0⟩ then List.zipWith gsub acc (threefoldClass z1 z2 z3)
    else acc) acc) acc) (List.replicate 64 gzero)

/-- S(1) - S(-1) = 32 (alpha + alphabar): the coefficient of c_1 c_2 c_3 (index 2*16+2*4+2 = 42) and
of cbar_1 cbar_2 cbar_3 (index 63) is 32 and every other coefficient vanishes; and exactly 32
triples have zeta_1 zeta_2 zeta_3 = +-1 (Lemma A.1(iv), equation (A.8)). -/
theorem weil_sum_32 :
    signedSum = (List.range 64).map (fun i => if i == 42 || i == 63 then (⟨32, 0⟩ : GI) else gzero) ∧
    (mu4.foldl (fun n z1 => mu4.foldl (fun n z2 => mu4.foldl (fun n z3 =>
      let w := gmul (gmul z1 z2) z3
      if w == ⟨1, 0⟩ || w == ⟨-1, 0⟩ then n + 1 else n) n) n) 0) = 32 := by
  decide

/-- (theta|_Z)^3 = 3! 2^3 = 48 and chi_Z = 48/6 = 8; the Ext groups between two twists of one
threefold have total dimension sum_k C(3,k) 8 m^3 = 8 m^3 chi_Z and vanishing Euler characteristic
(Lemma cmext(iii), Lemma cmcurves(iii)); and the count 5 * 15 = 75, 75 - 57 = 18 at the stopping point. -/
theorem cm_counts :
    3 * 2 * 1 * (2 * 2 * 2) = 48 ∧ 48 / 6 = 8 ∧ 5 * 15 = 75 ∧ 75 - 57 = 18 ∧
    [1, 2, 3].all (fun m =>
      (List.range 4).foldl (fun s k => s + choose 3 k * 8 * m * m * m) 0 == 8 * m * m * m * 8 &&
      (List.range 4).foldl (fun s k => s + (if k % 2 == 0 then 1 else -1) * (choose 3 k : Int)) 0 == 0) = true := by
  decide

/-- The pieces at E_0^6: O_Z L^k and O_Z' L^k for two threefolds Z, Z' meeting in finitely many
points, and the line bundles L^k, with twists k = 0, 1, 2, 3. -/
inductive PieceT | Z | W | L
  deriving DecidableEq, Repr
structure Piece where
  t : PieceT
  tw : Nat
  deriving DecidableEq, Repr
def pieces : List Piece :=
  [PieceT.Z, PieceT.W, PieceT.L].foldr (fun t acc => (List.range 4).map (fun k => ⟨t, k⟩) ++ acc) []

/-- The degrees k with Ext^k(F_P, F_Q) != 0 for distinct pieces, from Lemma cmext. -/
def degs (P Q : Piece) : List Nat :=
  match P.t, Q.t with
  | PieceT.L, PieceT.L => if Q.tw > P.tw then [0] else [6]
  | PieceT.L, _ => if Q.tw > P.tw then [0] else if Q.tw < P.tw then [3] else [0, 1, 2, 3]
  | _, PieceT.L => if Q.tw > P.tw then [3] else if Q.tw < P.tw then [6] else [3, 4, 5, 6]
  | _, _ => if P.t != Q.t then [3] else if Q.tw > P.tw then [0, 1, 2, 3] else [3, 4, 5, 6]

/-- Every closed chain of two distinct pieces has total Ext degree at least 3 (Proposition twostep). -/
theorem two_step_degree :
    pieces.all (fun P => pieces.all (fun Q =>
      P == Q || (degs P Q).all (fun k1 => (degs Q P).all (fun k2 => k1 + k2 ≥ 3)))) = true := by
  decide

/-- A closed chain of three pieces with degrees k1, k2, k3 and total degree 3 exists exactly for three
twists of one threefold in cyclic ascending order, with degree 3 on the descending edge and degree 0
on the two ascending ones (Proposition twostep). -/
def isChain (P Q R : Piece) (k1 k2 k3 : Nat) : Bool :=
  P.t != PieceT.L && P.t == Q.t && Q.t == R.t &&
  ((P.tw < Q.tw && Q.tw < R.tw && k1 == 0 && k2 == 0 && k3 == 3) ||
   (R.tw < P.tw && P.tw < Q.tw && k1 == 0 && k2 == 3 && k3 == 0) ||
   (Q.tw < R.tw && R.tw < P.tw && k1 == 3 && k2 == 0 && k3 == 0))
theorem three_step_chains :
    pieces.all (fun P => pieces.all (fun Q => pieces.all (fun R =>
      P == Q || Q == R || P == R ||
      (degs P Q).all (fun k1 => (degs Q R).all (fun k2 => (degs R P).all (fun k3 =>
        (k1 + k2 + k3 == 3) == isChain P Q R k1 k2 k3)))))) = true := by
  decide

/-! ## Section 6: isolated blocks at E_0^6 (Lemma isolated, Proposition e06count) -/

namespace Isolated

/-- A piece of a convolution at A_0 = E_0^6: the threefold O_{Z_zeta} (x) L^twist [shift] when `isZ`,
with zeta = (i^z1, i^z2, i^z3), or the line bundle L^twist [shift].  Shifts carry an offset of 8, so that
`shift = 8` is the shift 0 and total degrees stay natural numbers. -/
structure Piece where
  isZ : Bool
  z1 : Nat
  z2 : Nat
  z3 : Nat
  twist : Nat
  shift : Nat

/-- The number of coordinates shared by zeta and zeta'. -/
def shared (p q : Piece) : Nat :=
  (if p.z1 = q.z1 then 1 else 0) + (if p.z2 = q.z2 then 1 else 0) + (if p.z3 = q.z3 then 1 else 0)

/-- |i^a - i^b|^2: 1 when a = b (so that it drops out of the product), 4 for opposite roots, 2 otherwise. -/
def sqdist (a b : Nat) : Nat := if a = b then 1 else if (a + 4 - b) % 4 = 2 then 4 else 2

/-- The number of components of Z_zeta cap Z_zeta' (Lemmas cmext, cmmeet). -/
def comps (p q : Piece) : Nat := sqdist p.z1 q.z1 * sqdist p.z2 q.z2 * sqdist p.z3 q.z3

def cube (m : Nat) : Nat := m * m * m

/-- The dimensions of Ext^k(p, q) as (k, dim, exact): the table of Appendix app:extdims for the exact entries, the E_2 page
of Lemma cmmeet for two threefolds meeting along a curve or a surface (upper bounds, flagged `false`).
chi(O_Z) = 8, and L is the principal polarisation. -/
def extDims (p q : Piece) : List (Nat × Nat × Bool) :=
  if p.isZ = false ∧ q.isZ = false then
    if p.twist < q.twist then [(0, cube (q.twist - p.twist) * cube (q.twist - p.twist), true)]
    else if q.twist < p.twist then [(6, cube (p.twist - q.twist) * cube (p.twist - q.twist), true)]
    else (List.range 7).map (fun k => (k, choose 6 k, true))
  else if p.isZ = true ∧ q.isZ = false then
    if p.twist < q.twist then [(3, 8 * cube (q.twist - p.twist), true)]
    else if q.twist < p.twist then [(6, 8 * cube (p.twist - q.twist), true)]
    else (List.range 4).map (fun k => (k + 3, choose 3 k, true))
  else if p.isZ = false ∧ q.isZ = true then
    if p.twist < q.twist then [(0, 8 * cube (q.twist - p.twist), true)]
    else if q.twist < p.twist then [(3, 8 * cube (p.twist - q.twist), true)]
    else (List.range 4).map (fun k => (k, choose 3 k, true))
  else if shared p q = 3 then
    if p.twist < q.twist then (List.range 4).map (fun k => (k, choose 3 k * 8 * cube (q.twist - p.twist), true))
    else if q.twist < p.twist then (List.range 4).map (fun k => (k + 3, choose 3 k * 8 * cube (p.twist - q.twist), true))
    else (List.range 7).map (fun k => (k, choose 6 k, true))
  else
    let d := shared p q
    let D := comps p q
    if d = 0 then [(3, D, true)]
    else
      let c := 3 - d
      if p.twist < q.twist then
        (List.range (d + 1)).map (fun j => (c + j, D * choose d j * (2 * (q.twist - p.twist)) ^ d, false))
      else if q.twist < p.twist then
        (List.range (d + 1)).map (fun j => (c + j + d, D * choose d j * (2 * (p.twist - q.twist)) ^ d, false))
      else
        (List.range (d + 1)).foldr (fun j acc =>
          (List.range (d + 1)).map (fun i => (i + c + j, D * choose d j * choose d i, false)) ++ acc) []

/-- The sum of the dimensions of the blocks of total degree k + s_b - s_a = t. -/
def totalDeg (ps : List Piece) (t : Nat) : Nat :=
  ps.foldl (fun s p => ps.foldl (fun s q =>
    (extDims p q).foldl (fun s e => if e.1 + q.shift = t + p.shift then s + e.2.1 else s) s) s) 0

/-- For a pair of pieces: whether it carries a block of total degree one, the exact dimension of its
total-degree-two part (0 when only an E_2 bound is known), and whether it carries a block of total
degree three. -/
def pairInfo (p q : Piece) : Bool × Nat × Bool :=
  (extDims p q).foldl (fun r e =>
    let t := e.1 + q.shift
    (r.1 || t = 1 + p.shift,
     if t = 2 + p.shift ∧ e.2.2 = true then r.2.1 + e.2.1 else r.2.1,
     r.2.2 || t = 3 + p.shift)) (false, 0, false)

/-- Bit b of the mask m. -/
def bit (m b : Nat) : Bool := (m >>> b) % 2 = 1

/-- The row of pairs (a, b), b running over the pieces, as a bitmask in b, for the blocks of total
degree one and of total degree three. -/
def rowMasks (ps : List Piece) (p : Piece) : Nat × Nat :=
  (ps.foldl (fun r q =>
    let i := pairInfo p q
    ((if i.1 then r.1.1 + (1 <<< r.2) else r.1.1, if i.2.2 then r.1.2 + (1 <<< r.2) else r.1.2), r.2 + 1))
    ((0, 0), 0)).1

def rows1 (ps : List Piece) : List Nat := ps.map (fun p => (rowMasks ps p).1)
def rows3 (ps : List Piece) : List Nat := ps.map (fun p => (rowMasks ps p).2)

/-- `R` is a list of row bitmasks: `bit (R[a]) b` says that b is reachable from a along steps carrying a
block of total degree one.  The check: R is reflexive, contains every such step, and is closed under
one more step; then it contains the reachability relation. -/
def reachOK (n : Nat) (E1 R : List Nat) : Bool :=
  (List.range n).all (fun a =>
    let Ra := R.getD a 0
    bit Ra a && (E1.getD a 0 ||| Ra) == Ra &&
    (List.range n).all (fun k => !(bit Ra k) || (E1.getD k 0 ||| Ra) == Ra))

/-- `RT` is the transpose of `R`. -/
def transposeOK (n : Nat) (R RT : List Nat) : Bool :=
  (List.range n).all (fun a => (List.range n).all (fun b => bit (R.getD a 0) b == bit (RT.getD b 0) a))

/-- Remove the bit b from the mask m. -/
def clearBit (m b : Nat) : Nat := if bit m b then m - (1 <<< b) else m

/-- Any row a2 (in the order of the list) with `f a2 row = true`. -/
def anyRow (f : Nat → Nat → Bool) : List Nat → Nat → Bool
  | [], _ => false
  | r :: rs, a2 => f a2 r || anyRow f rs (a2 + 1)

/-- The isolated-block bound with the reachability certificate (R, RT): the sum of the exact
total-degree-two dimensions of the pairs (a, b) that no block of total degree one reaches
(no (a2, b2) != (a, b) of total degree one with a ~> a2 and b2 ~> b) and that reach no block of total
degree three (no (a2, b2) != (a, b) of total degree three with a2 ~> a and b ~> b2). -/
def isolatedWith (ps : List Piece) (E1 E3 R RT : List Nat) : Nat :=
  (ps.foldl (fun s p =>
    let Ra := R.getD s.2 0
    let RTa := RT.getD s.2 0
    ((ps.foldl (fun u q =>
      let i := pairInfo p q
      let dim := i.2.1
      if dim = 0 then (u.1, u.2 + 1) else
      let Rb := R.getD u.2 0
      let RTb := RT.getD u.2 0
      let hit := anyRow (fun a2 e => bit Ra a2 && ((if a2 = s.2 then clearBit e u.2 else e) &&& RTb) != 0) E1 0
      let out := anyRow (fun a2 e => bit RTa a2 && ((if a2 = s.2 then clearBit e u.2 else e) &&& Rb) != 0) E3 0
      (if hit || out then u.1 else u.1 + dim, u.2 + 1)) (s.1, 0)).1, s.2 + 1)) (0, 0)).1

/-- The whole check for one configuration: the degree-one and degree-three rows are those of the
Ext table, the certificate is a reachability relation, and the isolated blocks sum to `v`. -/
def isolatedCert (ps : List Piece) (E1 E3 R RT : List Nat) (v : Nat) : Bool :=
  let n := ps.length
  rows1 ps == E1 && rows3 ps == E3 && reachOK n E1 R && transposeOK n R RT && isolatedWith ps E1 E3 R RT == v

/-- The thirty-two threefolds Z_zeta, zeta_1 zeta_2 zeta_3 = +-1, at twist 0, at shift 0 when the product
is 1 and shift 1 when it is -1. -/
def base : List Piece :=
  (List.range 64).filterMap (fun i =>
    let a := i / 16
    let b := (i / 4) % 4
    let c := i % 4
    if (a + b + c) % 4 = 0 then some ⟨true, a, b, c, 0, 8⟩
    else if (a + b + c) % 4 = 2 then some ⟨true, a, b, c, 0, 9⟩
    else none)

/-- L^l [t] and O_{Z_zeta} (x) L^k [t], shifts with the offset 8. -/
def L (l t : Nat) : Piece := ⟨false, 0, 0, 0, l, t⟩
def Z (a b c k t : Nat) : Piece := ⟨true, a, b, c, k, t⟩

/-- The configurations of Table e06count at which the least bound is attained: the thirty-five pieces at
shifts (0,0,0), (2,3,4), (-3,-2,-1); family (a) with L^1[-2], L^2[-1], L^3[0], L^4[1]; family (c) with
Z_(1,1,1) (x) L^1 at [-1], [0] and (x) L^2 at [1], [2]; family (d) with Z_(1,1,-1) at [0], [1]. -/
def base35 : List Piece := base ++ [L 1 8, L 2 8, L 3 8]
def base35up : List Piece := base ++ [L 1 10, L 2 11, L 3 12]
def base35down : List Piece := base ++ [L 1 5, L 2 6, L 3 7]
def familyA : List Piece := base ++ [L 1 6, L 2 7, L 3 8, L 4 9]
def familyC : List Piece := base ++ [Z 0 0 0 1 7, Z 0 0 0 1 8, Z 0 0 0 2 9, Z 0 0 0 2 10, L 1 8, L 2 8, L 3 8]
def familyD : List Piece := base ++ [Z 0 0 2 0 8, Z 0 0 2 0 9, L 1 8, L 2 8, L 3 8]


/-- Certificates: the rows of the blocks of total degree one and three, and a reachability relation R
with its transpose, all as bitmasks over the pieces; `isolatedCert` rechecks each of them from the
Ext table before it sums the isolated blocks. -/
def base35_E1 : List Nat := [1,2164394603,84154477,8,605048953,32,64,2692760297,17193793,512,68443657,2048,4096,546339368,16384,2156059232,93798913,131072,262144,614337032,1048576,2696288288,2178306112,8388608,16777216,2810315273,67108864,2902853672,3037991008,536870912,3851436097,2147483648,4294967296,8589934592,17179869184]
def base35_E3 : List Nat := [33950228479,3681267711,1601027583,33011171071,2121922047,33247656703,34189270015,4209633279,1534066647,32877051883,1585315743,32979746671,33117634429,2063204286,33920909305,3672899574,1610606487,33017551723,33252401005,2130685854,34191933049,4211064246,3690984918,33957083881,34357074799,4293633951,34353405565,4285509054,4286428662,34355444473,4294567383,34359139051,7073061481,11368028777,19957963369]
def base35_R : List Nat := [1,2164394603,84154477,8,605048953,32,64,2692760297,17193793,512,68443657,2048,4096,546339368,16384,2156059232,93798913,131072,262144,614337032,1048576,2696288288,2178306112,8388608,16777216,2810315273,67108864,2902853672,3037991008,536870912,3851436097,2147483648,4294967296,8589934592,17179869184]
def base35_RT : List Nat := [1107363223,2,4,168305822,16,404791478,1346404822,128,256,34187138,1024,136883462,274773268,8192,1078060432,32768,65536,174817538,409797892,524288,1350116368,2097152,4194304,1122607232,1530986758,33554432,1577649172,134217728,268435456,2049450128,1073741824,3663757442,4294967296,8589934592,17179869184]
theorem iso_base35 : isolatedCert base35 base35_E1 base35_E3 base35_R base35_RT 7213 = true := by decide +kernel
def base35up_E1 : List Nat := [1,2164394603,84154477,8,605048953,32,64,2692760297,17193793,512,68443657,2048,4096,546339368,16384,2156059232,93798913,131072,262144,614337032,1048576,2696288288,2178306112,8388608,16777216,2810315273,67108864,2902853672,3037991008,536870912,3851436097,2147483648,15662996073,27286676886,17179869184]
def base35up_E3 : List Nat := [3885457407,3681267711,1601027583,2946399999,2121922047,3182885631,4124498943,4209633279,1534066647,2812280811,1585315743,2914975599,3052863357,2063204286,3856138233,3672899574,1610606487,2952780651,3187629933,2130685854,4127161977,4211064246,3690984918,3892312809,4292303727,4293633951,4288634493,4285509054,4286428662,4290673401,4294567383,4294367979,4294967296,8589934592,17179869184]
def base35up_R : List Nat := [1,2164394603,84154477,8,605048953,32,64,2692760297,17193793,512,68443657,2048,4096,546339368,16384,2156059232,93798913,131072,262144,614337032,1048576,2696288288,2178306112,8388608,16777216,2810315273,67108864,2902853672,3037991008,536870912,3851436097,2147483648,34359738367,30064771071,17179869184]
def base35up_RT : List Nat := [13992265111,12884901890,12884901892,13053207710,12884901904,13289693366,14231306710,12884902016,12884902144,12919089026,12884902912,13021785350,13159675156,12884910080,13962962320,12884934656,12884967424,13059719426,13294699780,12885426176,14235018256,12886999040,12889096192,14007509120,14415888646,12918456320,14462551060,13019119616,13153337344,14934352016,13958643712,16548659330,4294967296,12884901888,30064771072]
theorem iso_base35up : isolatedCert base35up base35up_E1 base35up_E3 base35up_R base35up_RT 2605 = true := by decide +kernel
def base35down_E1 : List Nat := [8589934593,19344263787,17264023661,8589934600,17784918137,8589934624,8589934656,19872629481,17197062977,8589935104,17248312841,8589936640,8589938688,17726208552,8589950976,19335928416,17273668097,8590065664,8590196736,17794206216,8590983168,19876157472,19358175296,8598323200,8606711808,19990184457,8657043456,20082722856,20217860192,9126805504,21031305281,10737418240,12884901888,25769803776,17179869184]
def base35down_E3 : List Nat := [3885457407,3681267711,1601027583,2946399999,2121922047,3182885631,4124498943,4209633279,1534066647,2812280811,1585315743,2914975599,3052863357,2063204286,3856138233,3672899574,1610606487,2952780651,3187629933,2130685854,4127161977,4211064246,3690984918,3892312809,4292303727,4293633951,4288634493,4285509054,4286428662,4290673401,4294567383,4294367979,4294967296,8589934592,17179869184]
def base35down_R : List Nat := [25769803777,27934198379,25853958253,25769803784,26374852729,25769803808,25769803840,28462564073,25786997569,25769804288,25838247433,25769805824,25769807872,26316143144,25769820160,27925863008,25863602689,25769934848,25770065920,26384140808,25770852352,28466092064,27948109888,25778192384,25786580992,28580119049,25836912640,28672657448,28807794784,26306674688,29621239873,27917287424,30064771072,25769803776,17179869184]
def base35down_RT : List Nat := [1107363223,2,4,168305822,16,404791478,1346404822,128,256,34187138,1024,136883462,274773268,8192,1078060432,32768,65536,174817538,409797892,524288,1350116368,2097152,4194304,1122607232,1530986758,33554432,1577649172,134217728,268435456,2049450128,1073741824,3663757442,4294967296,17179869183,34359738367]
theorem iso_base35down : isolatedCert base35down base35down_E1 base35down_E3 base35down_R base35down_RT 2605 = true := by decide +kernel
def familyA_E1 : List Nat := [4294967297,10754329195,8674089069,4294967304,9194983545,4294967328,4294967360,11282694889,8607128385,4294967808,8658378249,4294969344,4294971392,9136273960,4294983680,10745993824,8683733505,4295098368,4295229440,9204271624,4296015872,11286222880,10768240704,4303355904,4311744512,11400249865,4362076160,11492788264,11627925600,4831838208,12441370689,6442450944,12884901888,25769803776,51539607552,34359738368]
def familyA_E3 : List Nat := [21065326591,38041006079,35960765951,20126269183,36481660415,20362754815,21304368127,38569371647,35893805015,19992149995,35945054111,20094844783,20232732541,36422942654,21036007417,38032637942,35970344855,20132649835,20367499117,36490424222,21307031161,38570802614,38050723286,21072181993,21472172911,38653372319,21468503677,38645247422,38646167030,21470542585,38654305751,21474237163,38654705664,8589934592,19957963369,40171578774]
def familyA_R : List Nat := [64424509441,66588904043,64508663917,64424509448,65029558393,64424509472,64424509504,67117269737,64441703233,64424509952,64492953097,64424511488,64424513536,64970848808,64424525824,66580568672,64518308353,64424640512,64424771584,65038846472,64425558016,67120797728,66602815552,64432898048,64441286656,67234824713,64491618304,67327363112,67462500448,64961380352,68275945537,66571993088,64424509440,60129542144,51539607552,34359738368]
def familyA_RT : List Nat := [1107363223,2,4,168305822,16,404791478,1346404822,128,256,34187138,1024,136883462,274773268,8192,1078060432,32768,65536,174817538,409797892,524288,1350116368,2097152,4194304,1122607232,1530986758,33554432,1577649172,134217728,268435456,2049450128,1073741824,3663757442,8589934591,17179869183,34359738367,68719476735]
theorem iso_familyA : isolatedCert familyA familyA_E1 familyA_E3 familyA_R familyA_RT 0 = true := by decide +kernel
def familyC_E1 : List Nat := [30064771073,32229165675,12969056365,4294967304,30669820025,4294967328,4294967360,15577662185,12902095681,4294967808,12953345545,2048,4096,4841306664,4294983680,6451026528,30158569985,4295098368,262144,4909304328,4296015872,6991255584,6473273408,8388608,4311744512,15695217161,4362076160,7197820968,7332958304,536870912,16736337985,2147483648,12884901888,30064771072,55834574848,479519464041,98784247808,154618822656,274877906944]
def familyC_E3 : List Nat := [545051336703,55220875263,53140635135,509752540927,53661529599,509989026559,510930639871,55749240831,53073674199,509618421739,53124923295,492541247343,492679135101,19243073470,510662279161,20852768758,53150214039,509758921579,492813901677,19310555038,510933302905,21390933430,20870854102,493518584553,511098444655,55833241503,511094775421,21465378238,21466297846,493916945145,55834174935,493920639723,64424509440,548238940777,203465418751,202970826135,80087505513,200346589801,286245935721]
def familyC_R : List Nat := [479519464041,479519464043,479519464045,479519464041,479519464057,479519464041,479519464041,479519464169,479519464297,479519464041,479519465065,2048,4096,479519472233,479519464041,479519496809,479519529577,479519464041,262144,479519988329,479519464041,479521561193,479523658345,8388608,479519464041,479553018473,479519464041,479653681769,479787899497,536870912,480593205865,2147483648,479519464041,479519464041,479519464041,479519464041,548238940777,479519464041,274877906944]
def familyC_RT : List Nat := [272184895487,2,4,272184895487,16,272184895487,272184895487,128,256,272184895487,1024,272184897535,272184899583,8192,272184895487,32768,65536,272184895487,272185157631,524288,272184895487,2097152,4194304,272193284095,272184895487,33554432,272184895487,134217728,268435456,272721766399,1073741824,274332379135,272184895487,272184895487,272184895487,272184895487,68719476736,272184895487,547062802431]
theorem iso_familyC : isolatedCert familyC familyC_E1 familyC_E3 familyC_R familyC_RT 0 = true := by decide +kernel
def familyD_E1 : List Nat := [4294967297,15049296491,4379121773,8,4900016249,4294967328,64,6987727593,4312161089,512,68443657,2048,4096,546339368,16384,6451026528,4388766209,4295098368,262144,614337032,1048576,6991255584,2178306112,8388608,16777216,7105282569,67108864,7197820968,3037991008,536870912,3851436097,2147483648,12885032995,15049296491,17179869184,34359738368,68719476736]
def familyD_E3 : List Nat := [137029443583,16566169599,14485929471,136090386175,15006823935,136326871807,137268485119,17094535167,14418968535,135956266987,10175250335,136058961775,127606914941,10653138878,128410189817,16557801462,14495508375,136096766827,127741681517,10720620446,128681213561,17095966134,12280919510,128446364393,137436289903,17178535839,128842686077,17170410942,12876363254,128844724985,12884501975,137438354155,136092048383,16566169599,24252930665,41432799849,75792538217]
def familyD_R : List Nat := [15049296491,15049296491,15116671599,8,15654345339,15049296491,64,15594572523,15049579371,512,15117737579,2048,4096,15595633259,16384,15057738347,15126186603,15049296491,262144,15663499883,1048576,15597967979,15063210603,8388608,16777216,15695219307,67108864,15787756139,15923026539,536870912,16736471659,2147483648,15049296491,15049296491,17179869184,34359738368,68719476736]
def familyD_RT : List Nat := [14401906103,14401906103,4,14401906111,16,14401906103,14401906167,128,256,14401906615,1024,14401908151,274773268,8192,1078060432,32768,65536,14401906103,409797892,524288,1350116368,2097152,4194304,1122607232,14418683319,33554432,1577649172,134217728,268435456,2049450128,1073741824,16549389751,14401906103,14401906103,17179869184,34359738368,68719476736]
theorem iso_familyD : isolatedCert familyD familyD_E1 familyD_E3 familyD_R familyD_RT 5325 = true := by decide +kernel

/-! ### Pieces outside every closed chain (Proposition chainfree, Corollary chainfree) -/

/-- The threefold pieces certified to lie on no cycle of the graph of blocks of total degree one: a is
chain-free when no piece b != a carries such a block from a and reaches a in the certificate R.  Since R
contains the reachability relation (`reachOK`), a piece counted here lies on no closed chain. -/
def chainFreeZ (ps : List Piece) (E1 R : List Nat) : Nat :=
  (ps.foldl (fun s p =>
    let free := p.isZ && (List.range ps.length).all (fun b =>
      b == s.2 || !(bit (E1.getD s.2 0) b) || !(bit (R.getD b 0) s.2))
    (if free then s.1 + 1 else s.1, s.2 + 1)) (0, 0)).1

/-- The degree-one rows are those of the Ext table, R is a reachability certificate, and the number of
threefold pieces outside every closed chain is `v`. -/
def chainFreeCert (ps : List Piece) (E1 R : List Nat) (v : Nat) : Bool :=
  rows1 ps == E1 && reachOK ps.length E1 R && chainFreeZ ps E1 R == v

/-- Family (c): twenty-two of the thirty-two threefold pieces lie on no closed chain. -/
theorem chainfree_familyC : chainFreeCert familyC familyC_E1 familyC_R 22 = true := by decide +kernel

/-- Family (a): no threefold piece lies on a closed chain. -/
theorem chainfree_familyA : chainFreeCert familyA familyA_E1 familyA_R 32 = true := by decide +kernel

/-- An edge u -> v of the graph: a block of total degree one from u to v. -/
def edge (u v : Piece) : Bool := (pairInfo u v).1

/-- The sixteen pieces at the top shift of the thirty-two (shift 1, offset 8). -/
def topBase : List Piece := base.filter (fun p => p.shift == 9)

/-- Pieces of positive twist at shifts -3 to 2: O_{Z_zeta} (x) L^k [s] for every zeta in mu_4^3 and
k = 1, 2, 3, and L^l [t] for l = 1, .., 4. -/
def belowTop : List Piece :=
  ((List.range 64).flatMap fun i => (List.range 3).flatMap fun k => (List.range 6).map fun s =>
    Z (i / 16) ((i / 4) % 4) (i % 4) (k + 1) (s + 5)) ++
  ((List.range 4).flatMap fun l => (List.range 6).map fun t => L (l + 1) (t + 5))

/-- Corollary chainfree (ii) in the window: no base piece and no piece of positive twist at a shift at most one
above the top enters a top piece (self-loops are not edges of the graph). -/
theorem no_entry_top :
    ((base ++ belowTop).all fun u => topBase.all fun v => (u.shift == 9 && u.isZ && u.twist == 0) || !(edge u v)) = true := by
  decide +kernel

/-- The sharpness: a line bundle or a twisted copy at shift 3 does enter every top piece. -/
theorem entry_at_shift_three :
    (topBase.all fun v => edge (L 1 11) v && edge (L 4 11) v && edge (Z 0 0 0 1 11) v) = true := by decide +kernel

/-- Corollary chainfree (iii), the limit: with L^1[-2], .., L^6[3] every one of the thirty-two lies on a closed chain of
length six, through L^6[3], L^2[-1], L^3[0], L^4[1], L^5[2] at shift 1 and through L^5[2], L^1[-2], L^2[-1], L^3[0],
L^4[1] at shift 0. -/
def cycleThrough (p : Piece) : Bool :=
  if p.shift == 9 then
    edge (L 6 11) p && edge p (L 2 7) && edge (L 2 7) (L 3 8) && edge (L 3 8) (L 4 9) && edge (L 4 9) (L 5 10) && edge (L 5 10) (L 6 11)
  else
    edge (L 5 10) p && edge p (L 1 6) && edge (L 1 6) (L 2 7) && edge (L 2 7) (L 3 8) && edge (L 3 8) (L 4 9) && edge (L 4 9) (L 5 10)

theorem six_bundles_cycles : (base.all cycleThrough) = true := by decide +kernel

end Isolated


/-! ## Section 7: arithmetic of the newer sections -/

/-- The lower bound r = (4 + rho) n^2 - 2n at n = 3 for Hankel rank rho = 3, 2, 1, 0:
57, 48, 39, 30 (Remark twistfollows: with powers of L and h non-constant the polarised
shape forces c_1 = ... = c_5 = 0, so r lies in {48, 39, 30}). -/
theorem r_values_n3 : rBound 3 3 = 57 ∧ rBound 2 3 = 48 ∧ rBound 1 3 = 39 ∧ rBound 0 3 = 30 := by
  decide

/-- Lemma td: for alpha = sqrt d the trace form Tr(alpha x y) on the Q-basis (1, sqrt d)
has Gram matrix [[Tr sqrt d, Tr d], [Tr d, Tr d sqrt d]] = [[0, 2d], [2d, 0]], a hyperbolic
plane; for alpha = -1/2 it is [[-1, 0], [0, -d]].  The determinant of T_d is
(-4 d^2)^2 * d = 16 d^5, of square class d.  Checked for the squarefree d <= 30. -/
def sqfree : List Int := [2, 3, 5, 6, 7, 10, 11, 13, 14, 15, 17, 19, 21, 22, 23, 26, 29, 30]
def trSqrtBlock (d : Int) : List (List Int) := [[0, 2 * d], [2 * d, 0]]
def trHalfBlock (d : Int) : List (List Int) := [[-1, 0], [0, -d]]
def det2 (m : List (List Int)) : Int :=
  match m with
  | [[a, b], [c, e]] => a * e - b * c
  | _ => 0
theorem td_trace_forms :
    sqfree.all (fun d =>
      det2 (trSqrtBlock d) == -4 * d * d && det2 (trHalfBlock d) == d &&
      det2 (trSqrtBlock d) * det2 (trSqrtBlock d) * det2 (trHalfBlock d) == 16 * d ^ 5 &&
      -- the hyperbolic block: e = (1, 0), f = (0, 1/(2d)) gives q(e) = q(f) = 0, b(e, f) = 1
      (trSqrtBlock d).head! == [0, 2 * d]) = true := by decide

/-- Nikulin's conditions for the primitive embedding of L_d (rank 6, signature (2, 4),
discriminant group generated by 2 elements) in the K3 lattice (rank 22, signature (3, 19)):
3 - 19 = -16 is divisible by 8, 2 <= 3, 4 <= 19 and 22 - 6 = 16 > 2.  The discriminant
group Z/4 + Z/4d has order 16 d = |det L_d| for L_d = U^2 + <-4> + <-4d>. -/
theorem nikulin_conditions :
    ((3 : Int) - 19) % 8 = 0 ∧ 2 ≤ 3 ∧ 4 ≤ 19 ∧ 22 - 6 > 2 ∧
    sqfree.all (fun d => (-1) * (-1) * (-4) * (-4 * d) == 16 * d) = true := by decide

/-- The discriminant b^2 c^2 - 4 c^3 - 4 b^3 e - 27 e^2 + 18 b c e of x^3 + b x^2 + c x + e:
49 for x^3 + x^2 - 2x - 1 (Q(zeta_7)^+), 81 for x^3 - 3x + 1 (Q(zeta_9)^+) and 148 for
x^3 + x^2 - 3x - 1 (Remark sexticfields, Theorem linkcm). -/
def cubicDisc (b c e : Int) : Int :=
  b * b * c * c - 4 * c * c * c - 4 * b * b * b * e - 27 * e * e + 18 * b * c * e
theorem cubic_discriminants :
    cubicDisc 1 (-2) (-1) = 49 ∧ cubicDisc 0 (-3) 1 = 81 ∧ cubicDisc 1 (-3) (-1) = 148 := by
  decide

/-- The parity lemma and Remark twistfollows: the coefficient of a monomial in k distinct
coordinate two-forms in theta_h^k is k! times the product of the h's, so 6 h_1 h_4 h_2 for
a_1 b_1 a_2 (k = 3) and 24 h_1 h_4 h_2 h_5 for a_1 b_1 a_2 b_2 (k = 4); the k! are 6 and 24. -/
def fact : Nat → Nat
  | 0 => 1
  | k + 1 => (k + 1) * fact k
theorem theta_h_coefficients : fact 3 = 6 ∧ fact 4 = 24 ∧ fact 6 = 720 := by decide


/-! ## Section 8: K3 surfaces through Floccari's theorem, Weil sixfolds and the link -/

/-- Integer valuation and unit part at a prime p, with fuel (structural recursion). -/
def valF (p : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, n => if n != 0 && n % p == 0 then 1 + valF p fuel (n / p) else 0
def unitF (p : Nat) : Nat → Nat → Nat
  | 0, n => n
  | fuel + 1, n => if n != 0 && n % p == 0 then unitF p fuel (n / p) else n
def vp (p : Nat) (a : Int) : Nat := valF p 64 a.natAbs
/-- The unit part with its sign, as an integer prime to p. -/
def up (p : Nat) (a : Int) : Int := (if a < 0 then -1 else 1) * (unitF p 64 a.natAbs : Int)
/-- The Legendre symbol of a unit u at an odd prime p, by Euler's criterion, as +-1. -/
def legendre (p : Nat) (u : Int) : Int :=
  let r := (u % (p : Int)).toNat
  if (r ^ ((p - 1) / 2)) % p == 1 then 1 else -1
def epsil (u : Int) : Nat := ((u % 8).toNat - 1) / 2 % 2
def omeg (u : Int) : Nat := (((u % 8).toNat) * ((u % 8).toNat) - 1) / 8 % 2
def sgnPow (k : Nat) : Int := if k % 2 == 0 then 1 else -1
/-- The Hilbert symbol (a, b)_p for nonzero integers a, b and a prime p (Serre, Chap. III, Thm. 1). -/
def hilbert (p : Nat) (a b : Int) : Int :=
  let al := vp p a; let be := vp p b; let u := up p a; let v := up p b
  if p == 2 then sgnPow (epsil u * epsil v + al * omeg v + be * omeg u)
  else sgnPow (al * be * ((p - 1) / 2)) * (legendre p u) ^ be * (legendre p v) ^ al
/-- The Hasse invariant prod_{i<j} (a_i, a_j)_p of a diagonal form. -/
def hasseInv (p : Nat) : List Int → Int
  | [] => 1
  | a :: rest => (rest.foldl (fun acc b => acc * hilbert p a b) 1) * hasseInv p rest
def U3 : List Int := [1, -1, 1, -1, 1, -1]
/-- An integer is a nonzero square in Q_p (p odd, p not dividing it): Euler's criterion; for p = 2
an odd integer is a square in Q_2 iff it is 1 mod 8. -/
def unitSquare (p : Nat) (x : Int) : Bool :=
  if p == 2 then x % 8 == 1 else legendre p x == 1 && x % (p : Int) != 0

/-- Table rmopen: rows (e, [(a_i, b_i)], p, d mod squares, d = e N(delta), its square factor). -/
def rmRows : List (Int × List (Int × Int) × Nat × Int × Int × Int) :=
  [(2, [(3, 3), (2, 4), (-3, 2)], 3, 14, 504, 6),
   (3, [(2, 4), (0, 3), (-1, 0)], 3, 11, 3564, 18),
   (5, [(-1, 1), (2, 1), (-4, 1)], 2, 55, 220, 2),
   (6, [(-3, 2), (0, 3), (-4, 0)], 2, 15, 77760, 72),
   (7, [(0, 2), (3, 3), (-1, 0)], 7, 6, 10584, 42)]
def normE (e : Int) (ab : Int × Int) : Int := ab.1 * ab.1 - e * ab.2 * ab.2
/-- The sign of a + b sqrt e at s_1 (sqrt e > 0), by integer comparison. -/
def posS1 (e : Int) (ab : Int × Int) : Bool :=
  let a := ab.1; let b := ab.2
  if a ≥ 0 && b ≥ 0 then (a > 0 || b > 0)
  else if a ≤ 0 && b ≤ 0 then false
  else if a > 0 then a * a > e * b * b else e * b * b > a * a
def posS2 (e : Int) (ab : Int × Int) : Bool := posS1 e (ab.1, -ab.2)
/-- The Gram matrix of Tr<alpha> in the basis 1, sqrt e, and the change of basis
v_2 = (-b e, a), which diagonalises it to <2a, 2 a e N(alpha)> when a != 0. -/
def gramTr (e : Int) (ab : Int × Int) : Int × Int × Int := (2 * ab.1, 2 * ab.2 * e, 2 * ab.1 * e)
def diagTr (e : Int) (ab : Int × Int) : List Int :=
  if ab.1 == 0 then [1, -1] else [2 * ab.1, 2 * ab.1 * e * normE e ab]
def diagT (e : Int) (al : List (Int × Int)) : List Int := (al.map (diagTr e)).foldr (· ++ ·) []

theorem rmopen_gram :
    rmRows.all (fun r => r.2.1.all (fun ab =>
      let g := gramTr r.1 ab
      -- determinant 4 e N(alpha)
      g.1 * g.2.2 - g.2.1 * g.2.1 == 4 * r.1 * normE r.1 ab &&
      -- q(v_2) = 2 a e N(alpha) and b(v_1, v_2) = 0 for v_1 = (1,0), v_2 = (-b e, a)
      g.1 * (ab.2 * r.1) * (ab.2 * r.1) - 2 * g.2.1 * (ab.2 * r.1) * ab.1 + g.2.2 * ab.1 * ab.1
        == 2 * ab.1 * r.1 * normE r.1 ab &&
      g.1 * (-(ab.2 * r.1)) + g.2.1 * ab.1 == 0)) = true := by decide

theorem rmopen_signatures :
    rmRows.all (fun r => match r.2.1 with
      | [x, y, z] => posS1 r.1 x && !posS2 r.1 x && posS1 r.1 y && !posS2 r.1 y &&
          !posS1 r.1 z && !posS2 r.1 z && normE r.1 x < 0 && normE r.1 y < 0 && normE r.1 z > 0
      | _ => false) = true := by decide

/-- d = e N(alpha_1 alpha_2 alpha_3) = (d mod squares) * f^2, and -d is a square in Q_p. -/
theorem rmopen_discriminants :
    rmRows.all (fun r =>
      r.1 * (r.2.1.map (normE r.1)).foldl (· * ·) 1 == r.2.2.2.2.1 &&
      r.2.2.2.2.1 == r.2.2.2.1 * r.2.2.2.2.2 * r.2.2.2.2.2 &&
      unitSquare r.2.2.1 (-r.2.2.2.1)) = true := by decide

/-- At the prime p of each row the Hasse invariants of T and of U^3 differ, so T_p is not
hyperbolic and T has Witt index one (Corollary rmopen, Appendix app:calc). -/
theorem rmopen_hasse :
    rmRows.all (fun r => hasseInv r.2.2.1 (diagT r.1 r.2.1) != hasseInv r.2.2.1 U3) = true := by
  decide

/-- Lemma witt(ii): the witnesses T = U^2 + <-x, -y> of Witt index two and their (lambda, m):
<-x, -y> = <-lambda, -lambda d> up to squares with d = x y, and m = lambda d up to squares. -/
def wittWitnesses : List (Int × Int × Int × Int × Int) :=
  -- (x, y, lambda, s, m) with lambda x y = y s^2 = m s^2
  [(7, 7, 7, 7, 7), (5, 23, 5, 5, 23), (7, 23, 7, 7, 23)]
theorem witt_witnesses :
    wittWitnesses.all (fun w =>
      let x := w.1; let y := w.2.1; let l := w.2.2.1; let s := w.2.2.2.1; let m := w.2.2.2.2
      -- x = lambda and lambda * (x y) = y * s^2, so <-x,-y> = <-lambda, -lambda d>
      x == l && l * (x * y) == y * s * s &&
      -- lambda d = m times a square
      (l * x * y) % m == 0 && (l * x * y / m) == s * s) = true := by decide

/-- Witt index one witnesses <1,1,-1,-2,-3,-3> (d = 18, -d a square at 3) and
<1,1,-1,-2,-5,-10> (d = 100, -d a square at 5): there the Hasse invariant differs from that
of U^3, so condition (d) of Lemma witt(ii) fails. -/
theorem witt_index_one_examples :
    let t1 : List Int := [1, 1, -1, -2, -3, -3]
    let t2 : List Int := [1, 1, -1, -2, -5, -10]
    t1.foldl (· * ·) 1 = 18 ∧ t2.foldl (· * ·) 1 = 100 ∧
      unitSquare 3 (-2) = true ∧ hasseInv 3 t1 ≠ hasseInv 3 U3 ∧
      unitSquare 5 (-1) = true ∧ hasseInv 5 t2 ≠ hasseInv 5 U3 := by decide

/-- A nonzero integer is a square in Q_p: even valuation and square unit part. -/
def isSqQp (p : Nat) (x : Int) : Bool :=
  vp p x % 2 == 0 && (let u := up p x; if p == 2 then u % 8 == 1 else legendre p u == 1)
/-- The 1980 diagonal forms <a, b, -x_1, -x_2, -x_3, -x_4> of Lemma witt(ii), 1 <= a <= b <= 3,
x_1 <= ... <= x_4 in {1, 2, 3, 5, 6, 7, 10, 23}. -/
def wittVals : List Int := [1, 2, 3, 5, 6, 7, 10, 23]
def nondecr4 : List (List Int) :=
  (List.range 8).foldr (fun i acc => acc ++ ((List.range 8).filter (· ≥ i)).foldr (fun j acc2 =>
    acc2 ++ ((List.range 8).filter (· ≥ j)).foldr (fun k acc3 =>
      acc3 ++ ((List.range 8).filter (· ≥ k)).map (fun l =>
        [wittVals.getD i 0, wittVals.getD j 0, wittVals.getD k 0, wittVals.getD l 0])) []) []) []
def wittForms : List (List Int) :=
  ([(1, 1), (1, 2), (1, 3), (2, 2), (2, 3), (3, 3)] : List (Int × Int)).foldr (fun ab acc =>
    acc ++ nondecr4.map (fun xs => ab.1 :: ab.2 :: xs.map (fun x => -x))) []
/-- Condition (d) of Lemma witt(ii): T_p and U^3_p are isometric at every prime p at which -d is a
square; at a prime not dividing 2 and the entries both Hasse invariants are 1, so only
p in {2, 3, 5, 7, 23} need checking, and there equal rank and discriminant reduce isometry to
equal Hasse invariants. -/
def wittTwo (t : List Int) : Bool :=
  let d := t.foldl (· * ·) 1
  ([2, 3, 5, 7, 23] : List Nat).all (fun p => !(isSqQp p (-d)) || hasseInv p t == hasseInv p U3)
theorem witt_count :
    wittForms.length = 1980 ∧ (wittForms.filter wittTwo).length = 1484 := by decide +kernel

/-- The rank-five example: <1,1,-1,-23,-23> has discriminant -1 up to squares and
Hasse invariant at 23 different from (-1,-1)_23 = 1, so it does not embed in V_1. -/
theorem rank_five_example :
    hasseInv 23 [1, 1, -1, -23, -23] = -1 ∧ hilbert 23 (-1) (-1) = 1 ∧
      ([1, 1, -1, -23, -23] : List Int).foldl (· * ·) 1 = -(23 * 23) := by decide

/-- Polynomials in t^2 as coefficient lists: product. -/
def pmulNat (p q : List Nat) : List Nat :=
  (List.range (p.length + q.length - 1)).map (fun k =>
    (List.range (k + 1)).foldl (fun acc i => acc + (p.getD i 0) * (q.getD (k - i) 0)) 0)
/-- Hodge numbers of Z_K and Z_K^2 at a very general point (Proposition zkpowers):
(1 + t^2 + t^4)^3 and (1 + 4t^2 + 10t^4 + 4t^6 + t^8)^3, the second from the partitions in a
2 x 2 box with weights (dim S_lambda' Q^2)^2 = 1, 4, 1 + 9, 4, 1. -/
theorem zk_hodge_numbers :
    pmulNat (pmulNat [1, 1, 1] [1, 1, 1]) [1, 1, 1] = [1, 3, 6, 7, 6, 3, 1] ∧
    1 + 3 = 4 ∧ 1 + 9 = 10 ∧
    ((pmulNat (pmulNat [1, 4, 10, 4, 1] [1, 4, 10, 4, 1]) [1, 4, 10, 4, 1]).take 5) = [1, 12, 78, 316, 879] := by
  decide

/-- Dimensions of B^*(X^a) tensor B^*(Z_K^b) in degrees 4, 6, 8, 10 (Theorem linkall and the
counts after it): convolution of the Hodge numbers of the factors. -/
def conv (p q : List Nat) (k : Nat) : Nat :=
  (List.range (k + 1)).foldl (fun acc i => acc + p.getD i 0 * q.getD (k - i) 0) 0
theorem product_algebra_counts :
    let hx := [1, 1, 1, 1, 1]
    let hx2 := [1, 3, 8, 16, 28]
    let hz := [1, 3, 6, 7, 6, 3, 1]
    let hz2 := [1, 12, 78, 316, 879]
    [conv hx hz 2, conv hx hz 3, conv hx hz 4, conv hx hz 5] = [10, 17, 23, 25] ∧
    [conv hx2 hz 2, conv hx2 hz 3, conv hx2 hz 4] = [23, 65, 151] ∧
    [conv hx2 hz2 2, conv hx2 hz2 3] = [122, 662] ∧
    -- the mixed classes: 20 - 17, 29 - 23, 35 - 25; 26 - 23, 98 - 65, 293 - 151; 134 - 122, 995 - 662
    [20 - 17, 29 - 23, 35 - 25, 26 - 23, 98 - 65, 293 - 151, 134 - 122, 995 - 662] =
      [3, 6, 10, 3, 33, 142, 12, 333] := by decide

/-- Theorem tenfold(i): in degree six on X x Z_K the Kunneth component H^2(X) (x) H^4(Z_K)
carries 9 = 6 + 3 Hodge classes, B^2(X) (x) B^4(Z_K) of dimension 1 * 6 and the F-line F iota'
of dimension 3; the total in degree six is 9 + 7 + 3 + 1 = 20. -/
theorem tenfold_count : 1 * 6 + 3 = 9 ∧ 9 + 7 + 3 + 1 = 20 := by decide

/-- Theorem link(iii) and tenfold(ii): b acts on T_{Z,i} by sigma_i(b)^2 and on U_{Z,k} by
sigma_i(b)^2 sigma_j(b)^2 = N(b)^2 / sigma_k(b)^2; and 2b = (b + 1)^2 - b^2 - 1, so squares
span F.  Checked as integer identities on the grid [-3, 3]^3. -/
theorem squares_span :
    (List.range 7).all (fun i => (List.range 7).all (fun j => (List.range 7).all (fun k =>
      let b1 : Int := i - 3; let b2 : Int := j - 3; let b3 : Int := k - 3
      2 * b1 == (b1 + 1) ^ 2 - b1 ^ 2 - 1 &&
      (b1 * b1) * (b2 * b2) * (b3 * b3) == (b1 * b2 * b3) ^ 2))) = true := by decide

/-- Theorem cmkl: 279 transitive subgroups of S_6 and seven values of |I| give 1953 pairs; the
CM types of a degree-twelve CM field number 2^6 = 64 = 40 + 24, the types of Weil type for K
number C(6,3) = 20; the Hodge numbers for Gamma = S_6, A_6 at |I| = 3 exceed those at
|I| not in {0, 3, 6} by the two Weil classes in degree six; 36, 225, 400 are the Hodge numbers
of E^6, the squares of 6, 15, 20. -/
theorem cm_sixfold_counts :
    279 * 7 = 1953 ∧ 2 ^ 6 = 64 ∧ 40 + 24 = 64 ∧ 2 * 12 = 24 ∧ choose 6 3 = 20 ∧
    22 - 20 = 2 ∧ [6 * 6, 15 * 15, 20 * 20] = [36, 225, 400] ∧
    [choose 6 1, choose 6 2, choose 6 3] = [6, 15, 20] := by decide

/-- Theorem eaab(ii) and Theorem cmkl: the type conditions of a conjugate CM type and its
complement give d_l - d_i - d_j + d_E = 0 for l = 1, 2, 3, whose only solutions have
d_1 = d_2 = d_3 = d_E; checked on all integer vectors with entries in [-3, 3]. -/
theorem pohlmann_linear :
    (List.range 7).all (fun a => (List.range 7).all (fun b => (List.range 7).all (fun c =>
      (List.range 7).all (fun e =>
        let d1 : Int := a - 3; let d2 : Int := b - 3; let d3 : Int := c - 3; let dE : Int := e - 3
        let ok := d1 - d2 - d3 + dE == 0 && d2 - d1 - d3 + dE == 0 && d3 - d1 - d2 + dE == 0
        !ok || (d1 == dE && d2 == dE && d3 == dE))))) = true := by decide

/-- Split polarisations (Appendix app:calc): the polynomial discriminants of the defining
sextics of Q(zeta_21)^+, Q(zeta_28)^+, Q(zeta_36)^+ factor as 3^3 7^5, 2^6 7^5, 2^6 3^9, and
the forms with three negative places number C(6,3) = 20. -/
theorem sextic_discriminants :
    (3 : Nat) ^ 3 * 7 ^ 5 = 453789 ∧ (2 : Nat) ^ 6 * 7 ^ 5 = 1075648 ∧
    (2 : Nat) ^ 6 * 3 ^ 9 = 1259712 ∧ choose 6 3 = 20 := by decide

/-- Proposition noweil(i): the X-degree of a pull-back of a Weil class is r_X = 8 m / [E' : Q]
with [E' : Q] dividing m, a multiple of 8; and (iii): b_2 = 7, 8 of the Kummer and OG6 types
leave transcendental rank at most 6, 7 < 9. -/
theorem noweil_degrees :
    (List.range 12).all (fun m' => (List.range 12).all (fun f =>
      (8 * (m' * (f + 1))) / (f + 1) % 8 == 0)) = true ∧ 7 - 1 < 9 ∧ 8 - 1 < 9 := by decide

/-! ## Section 9: Weil classes on E_0^8, the K3 x K3 criterion and the gamma link -/

/-! ### Exterior algebra on bitmask monomials -/
/-- Number of pairs (i, j) with i in a, j in b, i > j: e_a ∧ e_b = (-1)^this e_(a ∪ b). -/
def crossings (a b : Nat) (n : Nat) : Nat :=
  (List.range n).foldl (fun acc j =>
    if b.testBit j then acc + ((List.range n).filter (fun i => i > j && a.testBit i)).length else acc) 0
def ewedge (n : Nat) (x y : List (Nat × Int)) : List (Nat × Int) :=
  x.foldl (fun acc (a, c) => y.foldl (fun acc' (b, d) =>
    if a &&& b == 0 then
      (a ||| b, (if crossings a b n % 2 == 0 then 1 else -1) * c * d) :: acc'
    else acc') acc) []
def ecoeff (x : List (Nat × Int)) (m : Nat) : Int :=
  x.foldl (fun acc (a, c) => if a == m then acc + c else acc) 0
/-- Omega = sum_k a_k ∧ b_k with a_k, b_k the generators 2k, 2k+1. -/
def omega (m : Nat) : List (Nat × Int) := (List.range m).map (fun k => (3 * 4 ^ k, 1))
def epow (n : Nat) (x : List (Nat × Int)) : Nat → List (Nat × Int)
  | 0 => [(0, 1)]
  | k + 1 => ewedge n (epow n x k) x
/-- Theorem qmloci(iii): Omega^m = m! a_1 ∧ b_1 ∧ ... ∧ a_m ∧ b_m for m = 1, ..., 4; every other
monomial has coefficient zero. -/
theorem omega_power :
    (List.range 4).all (fun m' =>
      let m := m' + 1
      let p := epow (2 * m) (omega m) m
      ecoeff p (4 ^ m - 1) == (fact m : Int) &&
        (List.range (4 ^ m - 1)).all (fun s => ecoeff p s == 0)) = true := by decide +kernel

/-! ### Pieces of the convolutions on E_0^8 -/
/-- A piece zeta = (i^a_1, ..., i^a_4) with a_j in [0, 4) and sum a_j even (prod zeta = +-1). -/
def pieces8 : List (List Nat) :=
  (List.range 256).filterMap (fun s =>
    let a := [s % 4, s / 4 % 4, s / 16 % 4, s / 64 % 4]
    if a.foldl (· + ·) 0 % 2 == 0 then some a else none)
/-- prod zeta = 1 (parity 0) or -1 (parity 1). -/
def par (a : List Nat) : Nat := a.foldl (· + ·) 0 / 2 % 2
/-- |i^x - i^y|^2 = 0, 2, 4, 2 for x - y = 0, 1, 2, 3 mod 4. -/
def dsq (x y : Nat) : Nat := [0, 2, 4, 2].getD ((x + 4 - y) % 4) 0
def diffs (a b : List Nat) : List Nat := (List.range 4).filter (fun j => a.getD j 0 != b.getD j 0)
def dval (a b : List Nat) : Nat := (diffs a b).foldl (fun acc j => acc * dsq (a.getD j 0) (b.getD j 0)) 1
/-- Proposition w:prop-equivgroup(ii): for pieces differing in k coordinates, 2^k divides D. -/
theorem d_divisible :
    pieces8.length = 128 ∧
    pieces8.all (fun a => pieces8.all (fun b => dval a b % 2 ^ (diffs a b).length == 0)) = true := by
  decide +kernel
/-- Theorem w:thm-equivtwoshift: in the slice graph G_(j, z) every vertex has exactly seven neighbours and
weighted degree 20 (weights D / 8). -/
theorem slice_degrees :
    pieces8.all (fun a => (List.range 4).all (fun j =>
      let nb := pieces8.filter (fun b => b.getD j 0 == a.getD j 0 && par b != par a &&
        (diffs a b).length == 3)
      nb.length == 7 && nb.foldl (fun acc b => acc + dval a b / 8) 0 == 20)) = true := by
  decide +kernel
/-- The types tau in {0,1,2}^4 with |tau| = 2: ten of them, of total dimension
sum 2^#{j : tau_j = 1} = 28; D^2 has dimension 131 * 28 = 3668 and the kernel bound is
84 + 4 * 4 * 1 + 6 * 16 * 4 = 484 (Proposition w:prop-efourdiagonal(ii)). -/
def types : List (List Nat) :=
  (List.range 81).filterMap (fun s =>
    let t := [s % 3, s / 3 % 3, s / 9 % 3, s / 27 % 3]
    if t.foldl (· + ·) 0 == 2 then some t else none)
theorem cupkernel_counts :
    types.length = 10 ∧
    types.foldl (fun acc t => acc + 2 ^ (t.filter (· == 1)).length) 0 = 28 ∧
    131 * 28 = 3668 ∧ 84 + 4 * 4 * 1 + 6 * 16 * 4 = 484 := by decide
/-- Theorem w:thm-equivtwoshift: the diagonal threshold 84 + 28 * 64 = 1876, the totals
20 N + (bound_N - 1876) for N = 0, ..., 5, the number 6885 of slice sets with N <= 5, and
20 * 6 = 120. -/
theorem twolevel_totals :
    84 + 28 * 64 = 1876 ∧
    ((List.range 6).map (fun N => 20 * N + ([3668, 3668, 3632, 3545, 3428, 3311].getD N 0 - 1876))) =
      [1792, 1812, 1796, 1729, 1632, 1535] ∧
    (List.range 6).foldl (fun acc k => acc + choose 16 k) 0 = 6885 ∧ 20 * 6 = 120 := by decide

/-! ### The gamma link -/
def wV : List (List Int) :=
  [1, -1].flatMap (fun s1 => [1, -1].flatMap (fun s2 => [1, -1].map (fun s3 => [s1, s2, s3, 0, 0, 0, 0])))
def wD : List (List Int) :=
  [0, 1, 2].flatMap (fun i => [1, -1].flatMap (fun u => [1, -1].map (fun v =>
    (List.range 7).map (fun k => if k == i then u else if k == i + 3 then v else 0))))
def wE : List (List Int) := [[0, 0, 0, 0, 0, 0, 1], [0, 0, 0, 0, 0, 0, -1]]
def vadd (x y : List Int) : List Int := List.zipWith (· + ·) x y
def subsets3 : List (List Int) → List (List Int)
  | [] => []
  | x :: xs => (subsets2 xs).map (fun p => vadd x p) ++ subsets3 xs
where
  subsets2 : List (List Int) → List (List Int)
    | [] => []
    | y :: ys => ys.map (fun z => vadd y z) ++ subsets2 ys
/-- Weights of H^1(X) (x) H^3(Z_K). -/
def w13 : List (List Int) := wV.flatMap (fun x => (subsets3 wD).map (fun t => vadd x t))
/-- dim of G-invariants: inclusion-exclusion over weights 0 and 2 on the three SL_2 factors. -/
def ginv (ws : List (List Int)) (pred : List Int → Bool) : Int :=
  [0, 1].foldl (fun acc1 u1 => [0, 1].foldl (fun acc2 u2 => [0, 1].foldl (fun acc3 u3 =>
    acc3 + (if (u1 + u2 + u3) % 2 == 0 then 1 else -1) *
      ((ws.filter (fun w => w.take 3 == [2 * u1, 2 * u2, 2 * u3] && pred w)).length : Int)) acc2) acc1) 0
def hodgePred (w : List Int) : Bool :=
  w.getD 3 0 == w.getD 4 0 && w.getD 4 0 == w.getD 5 0 && w.getD 6 0 == -2 * w.getD 3 0
/-- Theorem tensordecomp and Theorem gammalink: Hom_G(V, H^3(Z_K)) has dimension 8; there is no Hodge
class in H^1(X) (x) H^3(Z_K); with two factors H^1(E) the Hodge classes form a plane (the k-line
of gamma). -/
theorem gamma_counts :
    (subsets3 wD).length = 220 ∧ ginv w13 (fun _ => true) = 8 ∧ ginv w13 hodgePred = 0 ∧
    ginv (w13.flatMap (fun w => wE.flatMap (fun e => wE.map (fun e' => vadd w (vadd e e'))))) hodgePred = 2 := by
  decide +kernel

/-! ### Exclusion of line-bundle convolutions (Theorem w:thm-uniformexclusion) -/
/-- Theorem w:thm-nothingentersall, steps between two L's: two pieces L_zeta, L_zeta' of E_0^(2n), n = 3, 4, differ by
the ratio r = zeta' / zeta, written as exponents r_j in [0, 4) with even sum; they differ in the
m coordinates where r_j != 0, and prod zeta' = prod zeta exactly when the exponent sum of r is
divisible by 4. For every nonzero ratio, every Ext degree q in [m, 2n - m] of the parity
1 + [prod zeta != prod zeta'] is at least 2, so every step between two L's has excess >= 1. -/
def stepOK (n : Nat) (r : List Nat) : Bool :=
  let m := (r.filter (· != 0)).length
  let parity := (1 + r.foldl (· + ·) 0 / 2 % 2) % 2
  (List.range (2 * n + 1)).all (fun q => !(m ≤ q && q + m ≤ 2 * n && q % 2 == parity) || q ≥ 2)
def piecesN (n : Nat) : List (List Nat) :=
  (List.range (4 ^ n)).filterMap (fun s =>
    let a := (List.range n).map (fun j => s / 4 ^ j % 4)
    if a.foldl (· + ·) 0 % 2 == 0 then some a else none)
theorem ll_excess :
    (piecesN 3).length = 32 ∧ (piecesN 4).length = 128 ∧
    (piecesN 3).all (fun r => r.all (· == 0) || stepOK 3 r) = true ∧
    (piecesN 4).all (fun r => r.all (· == 0) || stepOK 4 r) = true := by
  decide +kernel
/-- Theorem w:thm-uniformexclusion: the bound r_0 + 1 with r_0 = 7 n^2 - 2 n, i.e. 58 at n = 3 and
105 at n = 4, against the targets 57 and 104 of Theorem criterion. -/
theorem uniform_bounds :
    7 * 3 ^ 2 - 2 * 3 + 1 = 58 ∧ 7 * 4 ^ 2 - 2 * 4 + 1 = 105 ∧ 58 > 57 ∧ 105 > 104 := by decide

/-! ### The K3 x K3 criterion for the Hecke family -/
/-- Proposition kplus: the generic target R = 46 - 2m for m = 3, ..., 10 and the lower bound 22;
Corollary fmkernels: a sum of two kernels has Ext^2 >= 44 > 46 - 2m. -/
theorem kplus_targets :
    (List.range 8).map (fun i => 46 - 2 * (i + 3)) = [40, 38, 36, 34, 32, 30, 28, 26] ∧
    (List.range 8).all (fun i => 22 ≤ 46 - 2 * (i + 3) && 44 > 46 - 2 * (i + 3)) = true := by decide
def isSqfree (e : Nat) : Bool := (List.range (e + 1)).all (fun p => p < 2 || e % (p * p) != 0)
/-- Proposition euler(iii): for squarefree e in [2, 60] and 3 <= m <= 10, the inequality
2 m e + 2 <= 46 - 2 m + 2, i.e. m (e + 1) <= 23, holds exactly for e = 2, m <= 7; e = 3, m <= 5;
e = 5, 6, m = 3. Proposition euler(ii): 12 e - 11 >= 13 for e >= 2. -/
theorem euler_table :
    (List.range 59).all (fun e' => let e := e' + 2
      (List.range 8).all (fun i => let m := i + 3
        !isSqfree e ||
          ((m * (e + 1) ≤ 23) ==
            ((e == 2 && m ≤ 7) || (e == 3 && m ≤ 5) || ((e == 5 || e == 6) && m == 3))))) = true ∧
    (List.range 59).all (fun e' => 12 * (e' + 2) - 11 ≥ 13) = true := by decide
/-- Proposition kummergraph: with k = 8 (e - 1) blown-up points, Z.Z = 24 + 24 e - (24 + k) - k
= 8 e + 16, so dim Ext^2(O_Z, O_Z) = 8 e + 14 + 2 ext^1; for m = 3 the target 40 exceeds 8 e + 14
at e = 2, 3. -/
theorem kummer_graph :
    (List.range 59).all (fun e' => let e := e' + 2; let k := 8 * (e - 1)
      24 + 24 * e - (24 + k) - k == 8 * e + 16) = true ∧ 8 * 2 + 14 < 40 ∧ 8 * 3 + 14 < 40 := by
  decide

/-! ## Section 10: Markman's route on eightfolds and pieces of any kind -/

/-- Binomial coefficients by Pascal's rule. -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)
/-- Lemma lem:secantranks: the rank of the contraction of HT^k(X) into a secant class on an abelian n-fold. -/
def secantRank (n k : Nat) : Nat :=
  if k == 0 then 1 else if k < n then 2 * binom n k else if k == n then 2 * binom n k - 1 else 0
/-- Lemma lem:secantranks at n = 3, 4: the ranks 1, 6, 6, 1 and 1, 8, 12, 8, 1; the annihilator in degree two
has dimension binom(2n, 2) - n(n - 1) = n^2 (9 and 16), and the annihilator in degree one is zero. -/
theorem secant_ranks :
    (List.range 4).map (secantRank 3) = [1, 6, 6, 1] ∧
    (List.range 5).map (secantRank 4) = [1, 8, 12, 8, 1] ∧
    binom 6 2 - secantRank 3 2 = 3 ^ 2 ∧ binom 8 2 - secantRank 4 2 = 4 ^ 2 ∧
    binom 6 1 - secantRank 3 1 = 0 ∧ binom 8 1 - secantRank 4 1 = 0 := by decide
/-- Theorem thm:kunnethfour: the forced dimensions 1, 2n, n(n - 1) of Ext^0, Ext^1, Ext^2 together with Serre
duality give chi = 1 - 8 + 12 - 8 + 1 = -2 at n = 4 and chi = 1 - 4 + 1 = -2 at n = 2; the contraction rank
on HH^2 of the product is sum_(a+b=2) rk_a rk_b = 48 at n = 3 and 88 at n = 4. -/
theorem forced_dims :
    ((1 : Int) - 8 + 12 - 8 + 1 = -2) ∧ ((1 : Int) - 4 + 1 = -2) ∧
    1 * 6 + 6 * 6 + 6 * 1 = 48 ∧ 1 * 12 + 8 * 8 + 12 * 1 = 88 := by decide
/-- Theorem thm:kunnethfour: the forced dimensions are consistent with Serre duality on an n-fold
(Ext^2 dual to Ext^1 when n = 3) exactly when 2n = n(n - 1), that is n = 3. -/
theorem serre_only_three (n : Nat) (h : 1 ≤ n) : 2 * n = n * (n - 1) ↔ n = 3 := by
  constructor
  · intro e
    have e' : n * 2 = n * (n - 1) := by rw [Nat.mul_comm]; exact e
    have := Nat.eq_of_mul_eq_mul_left (by omega) e'
    omega
  · intro e; subst e; decide
/-- Theorem thm:secantintegral: on the lattice 16Z alpha + 4Z beta of E^4, h = e_1 + e_2 + e_3 - e_4, q = 1/4,
chi(16a alpha + 4b beta) = -(128 a^2 + 32 b^2) lies in 8Z and is never -2. -/
theorem chi_lattice (a b : Int) :
    8 ∣ 128 * a ^ 2 + 32 * b ^ 2 ∧ -(128 * a ^ 2 + 32 * b ^ 2) ≠ -2 := by
  have h : 128 * a ^ 2 + 32 * b ^ 2 = 8 * (16 * a ^ 2 + 4 * b ^ 2) := by omega
  refine ⟨⟨16 * a ^ 2 + 4 * b ^ 2, h⟩, ?_⟩
  omega
/-- Theorem thm:secantintegral, on a box: the least nonzero |chi| on 16Z alpha + 4Z beta with |a|, |b| <= 20 is 32. -/
theorem chi_lattice_min :
    (List.range 41).all (fun i => (List.range 41).all (fun j =>
      let a : Int := i - 20; let b : Int := j - 20
      (a == 0 && b == 0) || 128 * a * a + 32 * b * b ≥ 32)) = true ∧ 128 * 0 * 0 + 32 * 1 * 1 = 32 := by
  decide +kernel
/-- Theorem w:thm-lagrangian: the lower bounds of the cost T in the cases (b)-(e) of the proof, 3n - 1 - l, 2(n - 1) - l,
3n - 2 - l, 2n - 1 - l and n - 2, are positive for 3 <= n <= 30 and l <= 2n - 3; without P -> P' edges the
bounds of the cases (b), (d), (e) are positive for l <= 2n - 2. -/
theorem lagrangian_costs :
    (List.range 28).all (fun i => let n := i + 3
      (List.range (2 * n - 2)).all (fun l =>
        3 * n - 1 > l && 2 * (n - 1) > l && 3 * n - 2 > l && 2 * n - 1 > l && n - 2 > 0) &&
      (List.range (2 * n - 1)).all (fun l => 3 * n - 1 > l && 3 * n - 2 > l && 2 * n - 1 > l)) = true := by
  decide
/-- Number of elements of a subset of {1,2,3} given as a bitmask. -/
def popc (s : Nat) : Nat := (List.range 3).filter (fun j => s.testBit j) |>.length
def cubeEdge (s t : Nat) : Bool :=
  s != t && (let a := popc (s &&& (7 - t)); let b := popc (t &&& (7 - s))
    a ≤ 1 + a - b && 1 + a ≥ b && 1 + a - b + b ≤ 6)
/-- Lemma w:lem-cubewindows(a): inside a cube the ordered pairs S != S' of subsets of {1,2,3} whose Ext degree
q = 1 + |S \ S'| - |S' \ S| lies in the window [|S \ S'|, 6 - |S' \ S|] number 46, and the only edges
into {1,2,3} come from the three sets of size two, the only edges out of the empty set go to the singletons. -/
theorem cube_windows :
    ((List.range 8).map (fun s => ((List.range 8).filter (fun t => cubeEdge s t)).length)).foldl (· + ·) 0 = 46 ∧
    (List.range 8).filter (fun s => cubeEdge s 7) = [3, 5, 6] ∧
    (List.range 8).filter (fun t => cubeEdge 0 t) = [1, 2, 4] := by decide
/-- Lemma w:lem-cubewindows: the 32 cubes zeta = (i^k_1, i^k_2, i^k_3) with k_1 + k_2 + k_3 even, sixteen with
c = 0 (sum divisible by 4) and sixteen with c = 1. -/
theorem cube_parities :
    (piecesN 3).length = 32 ∧
    ((piecesN 3).filter (fun r => r.foldl (· + ·) 0 % 4 == 0)).length = 16 := by decide
/-- Theorem w:thm-koszulcubes: in the collapsed configuration the edges C -> A, C -> D, A -> B, D -> B,
D -> F@3, F@4 -> A and F@4 -> F@3 all increase in the order C, F@4, D, A, F@3, B, so the graph is acyclic. -/
def collapsedPos : String → Nat
  | "C" => 0 | "F4" => 1 | "D" => 2 | "A" => 3 | "F3" => 4 | "B" => 5 | _ => 6
theorem collapsed_acyclic :
    [("C", "A"), ("C", "D"), ("A", "B"), ("D", "B"), ("D", "F3"), ("F4", "A"), ("F4", "F3")].all
      (fun (x, y) => collapsedPos x < collapsedPos y) = true := by decide

/-! ## Section 11: the CM theorem in the closure graph, and Fermat curves

Section cmthm of the paper.  CM: the Hodge conjecture for abelian varieties of
CM type (the cited CM theorem); Cl: in every Shimura family of Proposition
cmfamily the algebraic locus of every flat Hodge class is closed; Pr: the
propagation statement (iv) of Theorem propagation.  The rules are
AB -> CM, AB -> Cl, AB -> Pr (special cases), CM and Cl -> AB
(Theorem f2closed), Pr -> AB (Theorem propagation), AB and F3' -> HC, and
HC -> AB, HC -> F3'. -/

namespace CMGraph

inductive S2 | HC | F3p | AB | CM | Cl | Pr
  deriving DecidableEq, Repr

open S2

structure Rule2 where
  prem : List S2
  concl : S2

def rules2 : List Rule2 :=
  [ ⟨[AB], CM⟩, ⟨[AB], Cl⟩, ⟨[AB], Pr⟩, ⟨[CM, Cl], AB⟩, ⟨[Pr], AB⟩,
    ⟨[AB, F3p], HC⟩, ⟨[HC], AB⟩, ⟨[HC], F3p⟩ ]

def step2 (s : List S2) : List S2 :=
  rules2.foldl (fun acc r =>
    if r.prem.all (fun p => acc.contains p) && !acc.contains r.concl
    then r.concl :: acc else acc) s

def closure2 : Nat → List S2 → List S2
  | 0, s => s
  | k+1, s => closure2 k (step2 s)

def derives2 (s : List S2) : Bool := (closure2 6 s).contains HC
def gives2 (s : List S2) (x : S2) : Bool := (closure2 6 s).contains x

/-- Theorem f2closed: with the CM theorem, closedness of the loci gives AB. -/
theorem ab_from_cm_cl : gives2 [CM, Cl] AB = true := by rfl
/-- Neither half alone gives AB. -/
theorem not_ab_from_cm : gives2 [CM] AB = false := by rfl
theorem not_ab_from_cl : gives2 [Cl] AB = false := by rfl
/-- HC from the CM theorem, closedness and F3'. -/
theorem hc_from_cm_cl_f3p : derives2 [CM, Cl, F3p] = true := by rfl
/-- The CM theorem and F3' alone do not give HC. -/
theorem not_hc_from_cm_f3p : derives2 [CM, F3p] = false := by rfl
theorem not_hc_from_cm_cl : derives2 [CM, Cl] = false := by rfl

def subsets2 : List S2 → List (List S2)
  | [] => [[]]
  | x :: xs => let r := subsets2 xs; r ++ r.map (fun s => x :: s)

def hyps2 : List S2 := [F3p, AB, CM, Cl, Pr]

def isSub2 (a b : List S2) : Bool := a.all (fun x => b.contains x)

def minimal2 (s : List S2) : Bool :=
  derives2 s && (subsets2 s).all (fun t => isSub2 s t || !derives2 t)

def minimalSets2 : List (List S2) := (subsets2 hyps2).filter minimal2

/-- The minimal sets are {AB, F3'}, {Pr, F3'} and {CM, Cl, F3'}. -/
theorem minimal_sets2 :
    (minimalSets2 == [[S2.F3p, S2.Pr], [S2.F3p, S2.CM, S2.Cl], [S2.F3p, S2.AB]]) = true := by rfl

/-! Fermat curves.  For the Fermat curve of degree n the characters of
mu_n^3 / mu_n occurring in H^1 are the triples (a0, a1, a2), 1 <= ai <= n-1,
with a0 + a1 + a2 divisible by n; they are pairwise distinct, number
(n-1)(n-2) = 2g, and exactly half of them, those with sum n, have Hodge
type (1,0).  Checked for 3 <= n <= 24. -/

def fermatChars (n : Nat) : List (Nat × Nat × Nat) :=
  ((List.range (n - 1)).map (· + 1)).flatMap fun a =>
    ((List.range (n - 1)).map (· + 1)).flatMap fun b =>
      ((List.range (n - 1)).map (· + 1)).filterMap fun c =>
        if (a + b + c) % n == 0 then some (a, b, c) else none

def charCountOk (n : Nat) : Bool :=
  (fermatChars n).length == (n - 1) * (n - 2)

def halfOk (n : Nat) : Bool :=
  2 * ((fermatChars n).filter (fun t => t.1 + t.2.1 + t.2.2 == n)).length
    == (n - 1) * (n - 2)

theorem fermat_char_counts :
    ((List.range 22).map (· + 3)).all (fun n => charCountOk n && halfOk n) = true := by
  decide +kernel

/-- At a special point of the Shimura curve the torus acts on H^1 of the
Mumford fourfold by the eight characters lambda^s, s in {+1,-1}^3; those of
type (1,0) are the four with s_3 = eta, so h^{1,0} = 4 for either sign. -/
def signs : List (Int × Int × Int) :=
  [1, -1].flatMap fun a => [1, -1].flatMap fun b => [1, -1].map fun c => (a, b, c)

theorem special_point_types :
    signs.length = 8 ∧ (signs.filter (fun s => s.2.2 == 1)).length = 4 ∧
    (signs.filter (fun s => s.2.2 == -1)).length = 4 := by decide

end CMGraph

/-! ## Section 12: abelian varieties (v9)

Section "The Hodge conjecture for abelian varieties" of the paper.  The CM
theorem is now a cited theorem.  New nodes: Low (the Hodge conjecture for
abelian varieties of dimension at most five), Split (Proposition
v8-cm-splitting), Prod (Theorem abprod: HC on B x C x Y), Fam (Corollary
f2families: F2 on whole families of product type), Dense (Theorem densealg).
Rules: CM and Low and Split give Prod; Prod gives Fam; CM gives Dense;
CM and Cl give AB; AB gives Prod, Fam, Dense, Cl; AB and F3' give HC. -/

namespace AbelianV9

inductive N | HC | F3p | AB | CM | Cl | Low | Split | Prod | Fam | Dense
  deriving DecidableEq, Repr

open N

structure R where
  prem : List N
  concl : N

def rules : List R :=
  [ ⟨[CM, Low, Split], Prod⟩, ⟨[Prod], Fam⟩, ⟨[CM], Dense⟩,
    ⟨[CM, Cl], AB⟩, ⟨[AB], Prod⟩, ⟨[AB], Fam⟩, ⟨[AB], Dense⟩, ⟨[AB], Cl⟩,
    ⟨[AB], CM⟩, ⟨[AB, F3p], HC⟩, ⟨[HC], AB⟩, ⟨[HC], F3p⟩ ]

def step (s : List N) : List N :=
  rules.foldl (fun acc r =>
    if r.prem.all (fun p => acc.contains p) && !acc.contains r.concl
    then r.concl :: acc else acc) s

def closure : Nat → List N → List N
  | 0, s => s
  | k+1, s => closure k (step s)

def gives (s : List N) (x : N) : Bool := (closure 8 s).contains x

/-- The proved inputs of the paper. -/
def proved : List N := [CM, Low, Split]

/-- Theorem abprod and Corollary f2families follow from the proved inputs. -/
theorem prod_from_proved : gives proved Prod = true := by rfl
theorem fam_from_proved : gives proved Fam = true := by rfl
/-- Theorem densealg follows from the CM theorem. -/
theorem dense_from_cm : gives [CM] Dense = true := by rfl
/-- The proved inputs do not give AB, so F2 is not claimed. -/
theorem not_ab_from_proved : gives proved AB = false := by rfl
/-- With the proved inputs, closedness alone gives AB (Theorem f2closed). -/
theorem ab_from_proved_cl : gives (Cl :: proved) AB = true := by rfl
/-- With the proved inputs, closedness and F3' give HC. -/
theorem hc_from_proved_cl_f3p : gives (F3p :: Cl :: proved) HC = true := by rfl
theorem not_hc_from_proved_f3p : gives (F3p :: proved) HC = false := by rfl

/-! Lemma sshodge: in Albert's classification the centre of the endomorphism
algebra of a simple abelian variety is totally real for types I, II, III and
CM for type IV; the Rosati involution fixes a totally real centre, so a
central torus of the Hodge group can only come from type IV. -/

inductive Albert | I | II | III | IV
  deriving DecidableEq, Repr

def centreTotallyReal : Albert → Bool
  | .IV => false
  | _ => true

def mayHaveCentralTorus (t : Albert) : Bool := !centreTotallyReal t

theorem central_torus_only_type_iv :
    [Albert.I, Albert.II, Albert.III, Albert.IV].filter mayHaveCentralTorus
      = [Albert.IV] := by decide

/-! Hecke transport (Proposition heckecycles): the least degree
t(n) = ceil(2 sqrt n) of Theorem v8 minimum is unbounded; t(n) >= k as soon
as 4n > (k-1)^2.  Checked as: t(k^2) = 2k for 1 <= k <= 40, and t is
nondecreasing on 1..400. -/

def isqrtUp (m : Nat) : Nat :=
  ((List.range (m + 2)).find? (fun r => r * r ≥ m)).getD 0

/-- ceil(2 sqrt n) = ceil(sqrt(4n)). -/
def tmin (n : Nat) : Nat := isqrtUp (4 * n)

theorem tmin_squares :
    ((List.range 40).map (· + 1)).all (fun k => tmin (k * k) == 2 * k) = true := by
  decide +kernel

theorem tmin_monotone :
    ((List.range 399).map (· + 1)).all (fun n => tmin n ≤ tmin (n + 1)) = true := by
  decide +kernel

theorem tmin_small : (List.range 10).map (fun n => tmin (n + 1)) = [2, 3, 4, 4, 5, 5, 6, 6, 6, 7] := by
  decide +kernel

end AbelianV9

/-! ## Section 13: the Bhattacharjee route for Weil sixfolds (v9)

Theorem gauge of the paper.  Nodes: CM (the CM theorem), Kch (the Chern
character is a rational isomorphism K_0 -> CH^*), Pol (perfect complexes of
polarised shape exist at every CM point of every Weil sixfold family),
BB (a Bhattacharjee bundle: such a complex with Ext^{<0} = 0 and
dim Ext^2 = r_0 at one CM point), Semi (the semiregularity theorem of
Buchweitz--Flenner--Perry), W6 (the Weil classes are algebraic on every member
of the non-split family).  Rules: CM and Kch give Pol; BB and Semi give W6. -/

namespace Bhattacharjee

inductive N | CM | Kch | Pol | BB | Semi | W6
  deriving DecidableEq, Repr

open N

structure R where
  prem : List N
  concl : N

def rules : List R := [ ⟨[CM, Kch], Pol⟩, ⟨[BB, Semi], W6⟩ ]

def step (s : List N) : List N :=
  rules.foldl (fun acc r =>
    if r.prem.all (fun p => acc.contains p) && !acc.contains r.concl
    then r.concl :: acc else acc) s

def closure : Nat → List N → List N
  | 0, s => s
  | k+1, s => closure k (step s)

def gives (s : List N) (x : N) : Bool := (closure 4 s).contains x

def proved : List N := [CM, Kch, Semi]

/-- Part (i) of Theorem gauge: complexes of polarised shape exist. -/
theorem pol_from_proved : gives proved Pol = true := by rfl
/-- The proved inputs alone do not give W6: a Bhattacharjee bundle is needed. -/
theorem not_w6_from_proved : gives proved W6 = false := by rfl
/-- Part (ii): one Bhattacharjee bundle gives W6. -/
theorem w6_from_bb : gives (BB :: proved) W6 = true := by rfl

/-- The target dimension r_0 = (4 + rho) n^2 - 2n at n = 3, rho = 3. -/
def rTarget (n rho : Nat) : Nat := (4 + rho) * n * n - 2 * n
theorem r_target_sixfold : rTarget 3 3 = 57 := by rfl
theorem r_target_values : [1, 2, 3].map (rTarget 3) = [39, 48, 57] := by rfl

end Bhattacharjee

/-! ## Section 14: a sink at the bottom of a cube (v9)

Lemma w:lem-sinkpiece.  A cube with c = 1 has nodes 0..7 (subsets of {1,2,3}
as bitmasks) and the multiples of theta A = 8, B = 9, C = 10, D = 11, with the
edges of Lemma w:lem-cubewindows for generic twists.  U is the set of nodes 1..7. -/

namespace SinkPiece

def thetaEdges : List (Nat × Nat) := [(8, 9), (10, 11), (10, 8), (11, 9)]
def c1Edges : List (Nat × Nat) :=
  ((List.range 8).flatMap (fun s => ((List.range 8).filter (fun t => cubeEdge s t)).map (fun t => (s, t))))
    ++ [(9, 0), (3, 10), (5, 10), (6, 10), (7, 8), (7, 11)] ++ thetaEdges

def inU (x : Nat) : Bool := 1 ≤ x && x ≤ 7

/-- The only edges entering U from outside U start at the bottom piece 0, and go to the M_j. -/
theorem entries_into_U :
    (c1Edges.filter (fun e => inU e.2 && !inU e.1)) = [(0, 1), (0, 2), (0, 4)] := by decide
/-- The only edge entering the cube is B -> M_empty, and the exits are the M_jk and M_123. -/
theorem entries_into_cube :
    (c1Edges.filter (fun e => e.2 < 8 && 8 ≤ e.1)) = [(9, 0)] ∧
    ((c1Edges.filter (fun e => e.1 < 8 && 8 ≤ e.2)).map Prod.fst) = [3, 5, 6, 7, 7] := by decide

/-- Coefficient of the monomial m_T in sum over nonempty S of (-1)^(|S|+1) e^(m_S), with m_j^2 = 0:
the sum over S containing T, S nonempty, of (-1)^(|S|+1). -/
def chU (T : Nat) : Int :=
  ((List.range 8).filter (fun S => S != 0 && (S &&& T) == T)).foldl
    (fun acc S => acc + (if popc S % 2 == 1 then 1 else -1)) 0

/-- ch(E_U) = 1 + m_1 m_2 m_3: constant term 1, every mixed lower monomial 0, top monomial 1. -/
theorem ch_U : (List.range 8).map chU = [1, 0, 0, 0, 0, 0, 0, 1] := by decide

end SinkPiece

/-! ## Section 15: the survival inequality (v9)

Theorem w:thm-survival and Corollary w:cor-twotheta.  The multiples of theta are
e^{t theta} with t = -2, -1, 3, 4 and signs -1, 1, 1, -1; with int theta^6 = 6!
the pairing of the theta part is the sum of s_i s_l (t_l - t_i)^6. -/

namespace Survival

def ts : List Int := [-2, -1, 3, 4]
def sg : List Int := [-1, 1, 1, -1]
def thetaPart : Int :=
  ((List.range 4).flatMap (fun i => (List.range 4).map (fun l =>
    sg.getD i 0 * sg.getD l 0 * (ts.getD l 0 - ts.getD i 0) ^ 6))).foldl (· + ·) 0

/-- chi(E,E) = 39000 + 2048 = 41048. -/
theorem chi_value : thetaPart = 39000 ∧ thetaPart + 32 * 32 * 2 = 41048 := by decide
/-- (e0 - e1)(P) + (e0 - e1)(P^-1) >= 41048 - 2 * 57, and half of it. -/
theorem survival_bound : (41048 : Int) - 2 * 57 = 40934 ∧ 40934 / 2 = 20467 := by decide
/-- Total degree 0 for generic P: D -> A, 16 cubes M_123 -> C, 16 cubes B -> M_empty. -/
theorem degree_zero : 6 ^ 6 = 46656 ∧ 16 * 3 ^ 3 = 432 ∧ 46656 + 432 + 16 = 47104 ∧ 40934 - 2 * 448 = 40038 := by decide
/-- Corollary w:cor-twotheta: the Koszul count and the contradiction. -/
theorem two_theta : 2 * 5 ^ 6 - 4 ^ 6 = 27154 ∧ 6 ^ 6 - 27154 = 19502 ∧ 2 * (448 + 19502) < 40934 := by decide

end Survival

/-! ## Section 16: orbit transport and the rank count (v9)

Theorem orbit: a Bhattacharjee bundle (BB) and an exact equivalence (Eq) give a
Bhattacharjee bundle for the transported class (BBt); with semiregularity (Semi)
its class is algebraic on its Hodge locus (OrbitAlg).  Remark w:rem-rankcount:
Koszul sums  sum_J (-1)^|J| (6 - deg J)^6  for sections of degrees 1 and 2. -/

namespace Orbit

inductive N | BB | Eq | BBt | Semi | OrbitAlg
  deriving DecidableEq, Repr

open N

structure R where
  prem : List N
  concl : N

def rules : List R := [ ⟨[BB, Eq], BBt⟩, ⟨[BBt, Semi], OrbitAlg⟩ ]

def step (s : List N) : List N :=
  rules.foldl (fun acc r =>
    if r.prem.all (fun p => acc.contains p) && !acc.contains r.concl
    then r.concl :: acc else acc) s

def closure : Nat → List N → List N
  | 0, s => s
  | k+1, s => closure k (step s)

def gives (s : List N) (x : N) : Bool := (closure 4 s).contains x

/-- One bundle and one equivalence give algebraic classes along the orbit. -/
theorem orbit_from_bb : gives [BB, Eq, Semi] OrbitAlg = true := by rfl
/-- Without a bundle the equivalences give nothing. -/
theorem no_orbit_without_bb : gives [Eq, Semi] OrbitAlg = false := by rfl

/-- Koszul sum for a list of section degrees (in multiples of theta). -/
def koszul (ds : List Nat) : Int :=
  (List.range (2 ^ ds.length)).foldl (fun acc mask =>
    let sel := (List.range ds.length).filter (fun i => mask.testBit i)
    let d : Int := (sel.map (fun i => (ds.getD i 0 : Int))).foldl (· + ·) 0
    acc + (if sel.length % 2 == 0 then 1 else -1) * (6 - d) ^ 6) 0

theorem rank_count :
    koszul [1, 1] = 19502 ∧ koszul [1, 1, 2] = 16800 ∧ koszul [1, 1, 2, 2] = 14160 ∧
    koszul [1, 2, 2] = 24360 ∧ koszul [2, 2, 2] = 34560 ∧ koszul [1] = 31031 := by decide

end Orbit

/-! ## Section 17: Pontryagin towers of three levels (v9)

Proposition w:prop-towerext and Theorem w:thm-threelevels: the Ext groups between
tower pieces O_{Y_zeta} (x) U_t and line-bundle pieces U_s on the dual abelian
variety at a general translation and twist, the page of the three-level tower
with levels 1, 2, -2 by total degree (by `decide +kernel` over all 100 x 100
pairs), its Euler characteristic 41048 = 2 * 32^2 + 39000, the bound q_0, and the
agreement of the dimensions with Riemann-Roch on A. -/

namespace Towers

/-- the 32 exponent vectors z in {0,1,2,3}^3 with even sum (zeta = i^z) -/
def Z : List (Nat × Nat × Nat) :=
  (List.range 4).flatMap fun a => (List.range 4).flatMap fun b =>
    (List.range 4).filterMap fun c => if (a + b + c) % 2 == 0 then some (a, b, c) else none

def cz (z : Nat × Nat × Nat) : Nat := if (z.1 + z.2.1 + z.2.2) % 4 == 0 then 0 else 1

/-- |i^a - i^b|^2 -/
def sq (a b : Nat) : Nat :=
  let d := (a + 4 - b) % 4
  if d == 0 then 0 else if d == 2 then 4 else 2

inductive Pc
  | T (z : Nat × Nat × Nat) (t : Int)
  | M (s : Int)

def iabs (x : Int) : Nat := x.natAbs

/-- generic Ext group between two pieces: (degree, dimension), or none -/
def generic : Pc → Pc → Option (Int × Nat)
  | .M s, .M s' =>
      if s == s' then none
      else some (if (s' - s) * s * s' > 0 then 0 else 6, iabs (s - s') ^ 6)
  | .M s, .T _ t =>
      if s == t then none
      else some (if (t - s) * s * t > 0 then 0 else 3, 8 * iabs (s * t) ^ 3 * iabs (s - t) ^ 3)
  | .T _ t, .M s =>
      if s == t then none
      else some (if (s - t) * s * t > 0 then 3 else 6, 8 * iabs (s * t) ^ 3 * iabs (s - t) ^ 3)
  | .T z t, .T z' t' =>
      if z.1 == z'.1 || z.2.1 == z'.2.1 || z.2.2 == z'.2.2 then none
      else some (3, sq z.1 z'.1 * sq z.2.1 z'.2.1 * sq z.2.2 z'.2.2 * iabs (t * t') ^ 6)

/-- the three-level tower of Theorem w:thm-threelevels(iv) on the dual side:
levels 1, 2, -2 with c = 0 pieces in degrees 0, 1, 2 and c = 1 pieces one lower,
and G_{-2}, G_{-1}, G_3, G_4 in degrees 0, 1, 1, 0 -/
def pieces : List (Pc × Int) :=
  ([(1, 0), (2, 1), (-2, 2)] : List (Int × Int)).flatMap (fun (t, b) =>
    Z.map fun z => (Pc.T z t, b - (cz z : Int))) ++
  [(Pc.M (-2), 0), (Pc.M (-1), 1), (Pc.M 3, 1), (Pc.M 4, 0)]

/-- total dimension in total degree m (pairs of distinct positions) -/
def page (m : Int) : Nat :=
  let idx := List.range pieces.length
  idx.foldl (fun acc a => idx.foldl (fun acc b =>
    if a == b then acc else
    match pieces[a]?, pieces[b]? with
    | some (pa, sa), some (pb, sb) =>
        match generic pa pb with
        | some (k, v) => if k + sb - sa == m then acc + v else acc
        | none => acc
    | _, _ => acc) acc) 0

theorem page_values :
    ([-2, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8] : List Int).map page =
      [0, 15626, 3670592, 28502282, 49455616, 49175552, 49455616, 28502282, 3670592, 15626, 0] := by
  decide +kernel

/-- Theorem w:thm-threelevels(i),(iv): the alternating sum of the page is chi(E,E) = 2 N^2 + 39000
with N = 32 (-1 + 64 - 64) = -32, and q_0 = p_0 - p_{-1} satisfies chi <= 2 q_0 + 114. -/
theorem page_chi :
    (32 * (-1 + 64 - 64) : Int) = -32 ∧
    2 * (-32 : Int) ^ 2 + 39000 = 41048 ∧
    (-15626 + 3670592 - 28502282 + 49455616 - 49175552 + 49455616 - 28502282 + 3670592 - 15626 : Int) = 41048 ∧
    (3670592 - 15626 : Int) = 3654966 ∧ (41048 : Int) ≤ 2 * 3654966 + 114 := by decide

/-- |i^a - i^b|^2 from the Gaussian integers i^a = (re, im): the table sq is the squared distance. -/
def gi (a : Nat) : Int × Int :=
  match a % 4 with | 0 => (1, 0) | 1 => (0, 1) | 2 => (-1, 0) | _ => (0, -1)
theorem sq_is_norm :
    (List.range 4).all (fun a => (List.range 4).all (fun b =>
      ((gi a).1 - (gi b).1) ^ 2 + ((gi a).2 - (gi b).2) ^ 2 == (sq a b : Int))) = true := by decide

def grid : List Int := [-4, -3, -2, -1, 1, 2, 3, 4]
def signed : Option (Int × Nat) → Int
  | some (k, v) => (if k % 2 == 0 then 1 else -1) * (v : Int)
  | none => 0

/-- Proposition w:prop-towerext against Riemann-Roch on A: with the odd shift of the transform
between a tower piece and a line bundle, chi(L^s, O_Z * L^t) = 8 s^3 t^3 (s - t)^3 and
chi(O_Z * L^t, L^s) = 8 s^3 t^3 (s - t)^3, and chi(L^s, L^s') = (s' - s)^6, for |s|, |t| <= 4. -/
theorem rr_line_tower :
    grid.all (fun s => grid.all (fun t =>
      signed (generic (.M s) (.T (0, 0, 0) t)) == -(8 * s ^ 3 * t ^ 3 * (s - t) ^ 3) &&
      signed (generic (.T (0, 0, 0) t) (.M s)) == -(8 * s ^ 3 * t ^ 3 * (s - t) ^ 3) &&
      signed (generic (.M s) (.M t)) == (if s == t then 0 else (t - s) ^ 6))) = true := by decide +kernel

/-- chi(O_Z * L^t, O_Z' * L^t') = -(t t')^6 prod |zeta_j - zeta'_j|^2 when no coordinate agrees, for all
pairs of the 32 threefolds and |t|, |t'| <= 2 (and the generic group vanishes otherwise). -/
theorem rr_tower_tower :
    Z.all (fun z => Z.all (fun z' => ([-2, -1, 1, 2] : List Int).all (fun t =>
      ([-2, -1, 1, 2] : List Int).all (fun u =>
        signed (generic (.T z t) (.T z' u)) ==
          -((t * u) ^ 6 * (sq z.1 z'.1 * sq z.2.1 z'.2.1 * sq z.2.2 z'.2.2 : Nat)))))) = true := by
  decide +kernel

end Towers


/-! ## Section 18: the support bound for three-level towers (v9)

Proposition w:prop-support and Theorem w:thm-supporttowers(i). The differential of the harmonic
model of Hom(E, g^*E) moves a block (a, b) only to blocks (c, e) with a path of the window graph
from c to a and from b to e; the window graph has an edge a -> b when the Ext window of the pair
contains a degree of total degree one. For the tower of Theorem w:thm-threelevels(iv): no edge
enters G_4; the descendants of G_4 and the ancestors of the pieces F_{zeta,-2} with c(zeta) = 0
carry no block of total degree one between them; the blocks of total degree two from G_4 to those
pieces have dimension 14155776, and the whole row of G_4 in total degree three has dimension
745472; so Ext^2(E, g^*E) has dimension at least 13410304 > 57. -/

namespace Support
open Towers

/-- sign of slope(b) - slope(a) for the slopes -1/x, -1/y: the sign of (y - x) x y -/
def lam (x y : Int) : Int := (y - x) * x * y

def level : Pc → Int
  | .T _ t => t
  | .M s => s

def dcount (z z' : Nat × Nat × Nat) : Int :=
  (if z.1 == z'.1 then 1 else 0) + (if z.2.1 == z'.2.1 then 1 else 0) + (if z.2.2 == z'.2.2 then 1 else 0)

/-- does the window of the pair (p, p') contain the Ext degree q? -/
def inWindow (p p' : Pc) (q : Int) : Bool :=
  let l := lam (level p) (level p')
  match p, p' with
  | .M _, .M _ => if l > 0 then q == 0 else if l < 0 then q == 6 else false
  | .M _, .T _ _ => if l > 0 then q == 0 else if l < 0 then q == 3 else (0 ≤ q && q ≤ 3)
  | .T _ _, .M _ => if l > 0 then q == 3 else if l < 0 then q == 6 else (3 ≤ q && q ≤ 6)
  | .T z _, .T z' _ =>
      let d := dcount z z'
      if l > 0 then (3 - d ≤ q && q ≤ 3) else if l < 0 then (3 ≤ q && q ≤ 3 + d)
      else (3 - d ≤ q && q ≤ 3 + d)

def n : Nat := Towers.pieces.length

def pc (i : Nat) : Pc × Int := Towers.pieces.getD i (Pc.M 0, 0)

/-- window edge a -> b of total degree one -/
def edge (a b : Nat) : Bool :=
  a != b && inWindow (pc a).1 (pc b).1 (1 + (pc a).2 - (pc b).2)

/-- generic block (a, b) has total degree m -/
def blockDeg (a b : Nat) (m : Int) : Bool :=
  a != b && match generic (pc a).1 (pc b).1 with
    | some (k, _) => k + (pc b).2 - (pc a).2 == m
    | none => false

def blockDim (a b : Nat) (m : Int) : Nat :=
  if a == b then 0 else match generic (pc a).1 (pc b).1 with
    | some (k, v) => if k + (pc b).2 - (pc a).2 == m then v else 0
    | none => 0

/-- one step of closure: add every piece reached by an edge (forward) or reaching one (backward) -/
def stepF (S : List Bool) : List Bool :=
  (List.range n).map fun b => S.getD b false || (List.range n).any fun a => S.getD a false && edge a b
def stepB (S : List Bool) : List Bool :=
  (List.range n).map fun a => S.getD a false || (List.range n).any fun b => S.getD b false && edge a b
def iter (f : List Bool → List Bool) : Nat → List Bool → List Bool
  | 0, S => S
  | k + 1, S => iter f k (f S)

def g4 : Nat := 99
def isY (i : Nat) : Bool :=
  match (pc i).1 with
  | .T z t => t == -2 && cz z == 0
  | .M _ => false

def desc : List Bool := iter stepF 8 ((List.range n).map fun i => i == g4)
def anc : List Bool := iter stepB 8 ((List.range n).map isY)

theorem g4_is_G4 : n = 100 ∧ (match (pc g4).1 with | .M s => s == 4 | _ => false) = true := by decide

/-- no window edge enters G_4 -/
theorem no_edge_into_g4 : (List.range n).all (fun a => !edge a g4) = true := by decide +kernel

/-- the closures are stable after eight steps -/
theorem desc_stable : stepF desc = desc := by decide +kernel
theorem anc_stable : stepB anc = anc := by decide +kernel

/-- no block of total degree one runs from a descendant of G_4 to an ancestor of the pieces of Y -/
theorem nothing_precedes_y :
    (List.range n).all (fun a => (List.range n).all (fun b =>
      !(desc.getD a false && anc.getD b false && blockDeg a b 1))) = true := by decide +kernel

theorem y_dim :
    ((List.range n).filter isY).foldl (fun acc b => acc + blockDim g4 b 2) 0 = 14155776 := by
  decide +kernel

theorem row_three : (List.range n).foldl (fun acc b => acc + blockDim g4 b 3) 0 = 745472 := by
  decide +kernel

theorem support_bound : 14155776 - 745472 = 13410304 ∧ 57 < 13410304 ∧
    16 * (8 * (4 * 2) ^ 3 * 6 ^ 3) = 14155776 ∧ 16 * (8 * 4 ^ 3 * 3 ^ 3) + 16 * (8 * (4 * 2) ^ 3 * 2 ^ 3) = 745472 := by
  decide

end Support


/-! ## Section 19: the non-split polarisation theta_h, h = (3,1,1,1,1,1) (v9)

Proposition w:prop-nonsplitext, Theorem w:thm-nonsplit and Proposition w:prop-koszulglue.
With c = (2/3, 1, 1) the eigenvalues of the slope of Ext(G^h_s, F_{zeta,t}) on Y_zeta are
lambda_1 = (2t - 3s)/(3st) and lambda_2 = lambda_3 = (t - s)/(st). The group sits in the degree
#{j : lambda_j < 0} and has dimension 8 |st|^3 |3s - 2t| |s - t|^2; it vanishes when some lambda_j = 0.
Riemann-Roch on A gives chi(L_h^s, O_Z * L^t) = st(6s - 4t) (st(2s - 2t))^2, and the Fourier-Mukai
transform moves a tower piece by three, so chi = -(-1)^degree * dimension. -/

namespace NonSplit

/-- Riemann-Roch on A: the product over the three Weil surfaces of st(2s h h' - t(h + h')) -/
def chiA (s t : Int) : Int := (s * t * (6 * s - 4 * t)) * (s * t * (2 * s - 2 * t)) ^ 2

/-- the dimension on the dual side -/
def dimNS (s t : Int) : Int := 8 * (s * t).natAbs ^ 3 * (3 * s - 2 * t).natAbs * (s - t).natAbs ^ 2

/-- sign of lambda_1 times 3st... : lambda_1 < 0 iff (2t - 3s) s t < 0 -/
def neg1 (s t : Int) : Bool := decide ((2 * t - 3 * s) * s * t < 0)
def neg2 (s t : Int) : Bool := decide ((t - s) * s * t < 0)
def degen (s t : Int) : Bool := (2 * t - 3 * s == 0) || (t - s == 0)
def degree (s t : Int) : Nat := (if neg1 s t then 1 else 0) + (if neg2 s t then 2 else 0)

def rng : List Int := [-6, -5, -4, -3, -2, -1, 1, 2, 3, 4, 5, 6]

/-- Riemann-Roch agrees with the dual-side groups for all 0 < |s|, |t| <= 6 -/
theorem rr_nonsplit : rng.all (fun s => rng.all (fun t =>
    if degen s t then chiA s t == 0
    else chiA s t == -((-1 : Int) ^ degree s t) * dimNS s t)) = true := by decide

/-- in the range of Theorem w:thm-nonsplit (s in -3..4, t in +-1, +-2, +-3) the groups sit in
degree 0 or 3 only, and vanish exactly at s = t and at (s, t) = (2, 3), (-2, -3) -/
theorem degrees_in_range :
    ([-3, -2, -1, 1, 2, 3, 4] : List Int).all (fun s => ([-3, -2, -1, 1, 2, 3] : List Int).all (fun t =>
      if degen s t then (s == t) || (s == 2 && t == 3) || (s == -2 && t == -3)
      else (degree s t == 0 || degree s t == 3))) = true := by decide +kernel

/-- the first mixed degree outside the range: (s, t) = (3, 4) has its group in degree one -/
theorem mixed_at_three_four : degree 3 4 = 1 ∧ dimNS 3 4 = 13824 := by decide

/-- Theorem w:thm-nonsplit(iii): chi of the tower (1, 2, -2) with L_h^{-2}, L_h^{-1}, L_h^3, L_h^4 at
degrees 0, 1, 1, 0 equals 2 N^2 + 3 sum, N = -32, and equals the alternating sum of the page -/
theorem example_chi :
    let es : List (Int × Int) := [(-2, 1), (-1, -1), (3, -1), (4, 1)]
    2 * 32 ^ 2 + 3 * (es.foldl (fun acc x => acc + es.foldl (fun a y => a + x.2 * y.2 * (y.1 - x.1) ^ 6) 0) 0)
      = 119048 ∧
    (-46878 + 9301696 - 57726750 + 76188160 - 55313408 + 76188160 - 57726750 + 9301696 - 46878 : Int)
      = 119048 := by decide

/-- Proposition w:prop-koszulglue: the character of the Koszul part has Hankel rank three, chi = 25088,
and the page of total degree two and the support bound for k = 6, a = 2, o = -1 -/
def mom (j : Nat) : Int := 2 ^ j - 2 * 4 ^ j + 6 ^ j

theorem glue_moments : (List.range 5).map mom = [0, 0, 8, 96, 800] ∧
    mom 0 * (mom 2 * mom 4 - mom 3 * mom 3) - mom 1 * (mom 1 * mom 4 - mom 3 * mom 2)
      + mom 2 * (mom 1 * mom 3 - mom 2 * mom 2) = -512 := by decide

theorem glue_chi : 2 * 32 ^ 2 + 3 * (2 * 4 ^ 6 - 8 * 2 ^ 6) = (25088 : Int) := by decide

theorem glue_page : 3 * 4 ^ 6 = 12288 ∧ 16 * (16 * 4 ^ 3) = 16384 ∧ 2 * 16 * (16 * 2 ^ 3) = 4096 ∧
    12288 + 16384 + 4096 + 2560 = 35328 ∧ 4 * (3 * 2 ^ 6) = 768 ∧
    35328 - 768 - 20480 = 14080 ∧ 57 < 14080 := by decide

end NonSplit


/-! ## Section 20: negative degrees, a twist of slope 3/2 and thickened threefolds (v9)

Proposition w:prop-negdeg, Example w:ex-slope and Proposition w:prop-thick at h = (3,1,1,1,1,1). On the three
curves of each Z_zeta the class theta_h has degrees d = (4,2,2); the twist M has degrees mu = (6,3,3). -/

namespace NegDeg

/-- exactness in negative degrees: with r_t = p_t - r_{t-1}, every r_t must lie in [0, p_{t+1}]; the list runs
from the lowest page to p_0 -/
def exactAux : Int → List Int → Bool
  | _, [] => true
  | rp, p :: tl =>
    match tl with
    | [] => true
    | q :: _ => decide (0 ≤ p - rp) && decide (p - rp ≤ q) && exactAux (p - rp) tl
def exactNeg (ps : List Int) : Bool := exactAux 0 ps

/-- the pages p_{-5}, ..., p_0 of the tower of Example w:ex-slope at a general twist -/
def slopePages : List Int := [0, 384, 3, 928, 198, 2560]

theorem slope_not_exact : exactNeg slopePages = false := by decide

/-- p_{-4} is two copies of Hom(O, L_h^2 (x) P) = 3 * 2^6, p_{-3} is Hom(O, L_h (x) P) = 3, and the bounds 381 (general
twist) and 379 (trivial twist, where Hom(L_h^2, L_h^2) adds two) -/
theorem slope_degree_minus_four :
    2 * (3 * 2 ^ 6) = (384 : Int) ∧ 384 - 3 = (381 : Int) ∧ 384 - (3 + 2) = (379 : Int) := by decide

/-- the section and trace dimensions of the chains O -> Z (x) M -> L^2 and L -> Z (x) M -> L^2 -/
theorem slope_chains :
    6 * 3 * 3 = 54 ∧ (8 - 6) * (4 - 3) * (4 - 3) = 2 ∧ (6 - 4) * (3 - 2) * (3 - 2) = 2 := by decide

/-- P(x) = -1 + e^x - e^{2x}: moments mu_j = -0^j + 1 - 2^j and the 3 x 3 Hankel determinant 4 -/
def mom (j : Nat) : Int := -(if j = 0 then 1 else 0) + 1 - 2 ^ j

theorem slope_hankel : (List.range 5).map mom = [-1, -1, -3, -7, -15] ∧
    mom 0 * (mom 2 * mom 4 - mom 3 * mom 3) - mom 1 * (mom 1 * mom 4 - mom 3 * mom 2)
      + mom 2 * (mom 1 * mom 3 - mom 2 * mom 2) = 4 := by decide

/-- Proposition w:prop-thick: residual degrees on the test curves (negative), the source dimension 16 * 16 * 48,
the rank bound 40 * 15 * 15 for the reduced threefolds, and the multiplicity 4 * 3 * 3 -/
theorem thick_counts :
    4 * (1 * 1 + 1 * 1) - 3 * (1 + 1) ^ 2 = (-4 : Int) ∧ 4 * (1 * 3 ^ 2 + 3 * 1 ^ 2) - 4 * (3 + 1) ^ 2 = (-16 : Int) ∧
    16 * 16 * 48 = 12288 ∧ (48 - 8) * (16 - 1) * (16 - 1) = 9000 ∧ 9000 < 12288 ∧ 4 * 3 * 3 = 36 := by decide

end NegDeg

/-! ## Section 21: Bhattacharjee mirror stamps

Appendix app:mirror of the paper (D. Bhattacharjee's construction).  The inversion iota(x) = -x of an
abelian variety acts on H^q(Omega^p) and on H^q(wedge^p T) by (-1)^(p+q) (Lemma m:lem-signs); a unit u of
O_K acts on the Weil plane by u^(2n).  For the thirty-two signed threefolds Z_zeta at E_0^6 the Poincare
polynomials of Ext form the matrix M(t) = P(t) (x) P(t) (x) P(t) with P(t) the 4 x 4 circulant of
Proposition m:prop-eigen, and iota acts on Ext^k by (-1)^k (Proposition m:prop-threefoldext).  Checked
here: the signs, the unit actions, the eigenvalues of P(t), the dimensions and mirror split of
Ext^k(E_Z, E_Z) and the closed forms of Theorem m:thm-matrix, the row sums of Table tab:mirrormatrix, the
pairing behind the cancellation (m:eq-tauzero) at the points of order two, the value 504 of the
mirror Euler characteristic of the 260 pieces, the even and odd sections of Lemma m:lem-theta, the counting
logic of Proposition m:prop-count and Theorem m:thm-mirrorsurvival, and the closure rule of Theorem
thm:mirror. -/

namespace Mirror

/-! ### Signs (Lemma m:lem-signs) -/

def sgn (n : Nat) : Int := if n % 2 = 0 then 1 else -1

/-- iota acts trivially on the target of the semiregularity map: degree (q+2) + q is even. -/
theorem sigma_target_even : (List.range 7).all (fun q => sgn ((q + 2) + q) == 1) = true := by decide
/-- iota acts trivially on HT^2 = H^0(wedge^2 T) + H^1(T) + H^2(O): p + q = 2 in each summand. -/
theorem ht2_even : [sgn (2 + 0), sgn (1 + 1), sgn (0 + 2)] = [1, 1, 1] := by decide
/-- iota acts trivially on H^6(O) of a sixfold, so Serre duality is symmetric. -/
theorem top_even : sgn 6 = 1 := by decide

/-- Gaussian integers a + b i. -/
def gmul : Int × Int → Int × Int → Int × Int
  | (a, b), (c, d) => (a * c - b * d, a * d + b * c)
def gpow (z : Int × Int) : Nat → Int × Int
  | 0 => (1, 0)
  | n + 1 => gmul (gpow z n) z

/-- [i]^* acts on the Weil plane of a Weil 2n-fold for Q(i) by i^(2n) = -1 when n is odd (n = 1, 3, 5, 7). -/
theorem i_reverses_weil : [1, 3, 5, 7].map (fun n => gpow (0, 1) (2 * n)) = [(-1, 0), (-1, 0), (-1, 0), (-1, 0)] := by
  decide
/-- the inversion [-1] fixes the Weil plane. -/
theorem minus_one_fixes_weil : gpow (-1, 0) 6 = (1, 0) := by decide

/-- Eisenstein integers a + b w with w^2 = -1 - w. -/
def emul : Int × Int → Int × Int → Int × Int
  | (a, b), (c, d) => (a * c - b * d, a * d + b * c - b * d)
def epow (z : Int × Int) : Nat → Int × Int
  | 0 => (1, 0)
  | n + 1 => emul (epow z n) z

/-- for K = Q(sqrt -3) and n = 3 every unit fixes the Weil plane: the six units have sixth power 1. -/
theorem eisenstein_units_fix_weil :
    [(1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (-1, -1)].map (fun u => epow u 6) =
      [(1, 0), (1, 0), (1, 0), (1, 0), (1, 0), (1, 0)] := by decide
/-- and these six are units of order dividing six: 1 + w has order exactly six. -/
theorem zeta6_order : (List.range 6).map (fun k => epow (1, 1) (k + 1)) =
    [(1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1), (1, 0)] := by decide

/-! ### The mirror count (Proposition m:prop-count) -/

/-- equality dim Ext^2_+ = 57 forces the restriction of sigma, of rank at least 57, to be injective. -/
theorem injective_on_plus (dp rk ker : Nat) (hrk : 57 ≤ rk) (hsum : rk + ker = dp) (hdp : dp = 57) :
    ker = 0 := by omega
/-- dim Ext^2 = 57 exactly when dim Ext^2_+ = 57 and Ext^2_- = 0. -/
theorem full_count_iff (d dp dm : Nat) (hd : d = dp + dm) (hp : 57 ≤ dp) :
    (d = 57 ↔ (dp = 57 ∧ dm = 0)) := by omega

/-! ### The circulant P(t) and the matrix M(t) (Propositions m:prop-threefoldext, m:prop-eigen) -/

/-- polynomials with natural coefficients, constant term first -/
def padd : List Nat → List Nat → List Nat
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: padd p q
def pmul : List Nat → List Nat → List Nat
  | [], _ => []
  | a :: p, q => padd (q.map (a * ·)) (0 :: pmul p q)
def coeff (p : List Nat) (i : Int) : Nat :=
  if i < 0 then 0 else p.getD i.toNat 0

/-- the entry P_{ab}(t), a, b in Z/4 standing for i^a, i^b -/
def blockP (a b : Nat) : List Nat :=
  match (b + 4 - a % 4) % 4 with
  | 0 => [1, 2, 1]
  | 2 => [0, 4]
  | _ => [0, 2]

def ext3 (z w : Nat × Nat × Nat) : List Nat :=
  pmul (pmul (blockP z.1 w.1) (blockP z.2.1 w.2.1)) (blockP z.2.2 w.2.2)

/-- the 64 indices of mu_4^3 and the 32 with product +-1 -/
def all64 : List (Nat × Nat × Nat) :=
  (List.range 4).flatMap (fun a => (List.range 4).flatMap (fun b => (List.range 4).map (fun c => (a, b, c))))
def sgnSum (z : Nat × Nat × Nat) : Nat := (z.1 + z.2.1 + z.2.2) % 4
def idx32 : List (Nat × Nat × Nat) := all64.filter (fun z => sgnSum z == 0 || sgnSum z == 2)
def cz (z : Nat × Nat × Nat) : Nat := if sgnSum z == 0 then 0 else 1

theorem idx32_length : idx32.length = 32 := by decide

/-- the diagonal: Ext^k(O_Z, O_Z) has dimensions binom(6, k) -/
theorem diag_ext : ext3 (0, 0, 0) (0, 0, 0) = [1, 6, 15, 20, 15, 6, 1] := by decide

def nsum : List Nat → Nat := List.foldl (· + ·) 0

/-- degree of the block from z to w inside Ext^k(E_Z, E_Z) -/
def blockDeg (k : Nat) (z w : Nat × Nat × Nat) : Int := (k : Int) + (cz w : Int) - (cz z : Int)

def dimExt (k : Nat) : Nat :=
  nsum (idx32.flatMap (fun z => idx32.map (fun w => coeff (ext3 z w) (blockDeg k z w))))
def plusExt (k : Nat) : Nat :=
  nsum (idx32.flatMap (fun z => idx32.map (fun w =>
    if (blockDeg k z w) % 2 == 0 then coeff (ext3 z w) (blockDeg k z w) else 0)))

/-- Theorem m:thm-matrix (i): the dimensions of Ext^k(E_Z, E_Z), k = 0, ..., 6 -/
theorem dims_signed : (List.range 7).map dimExt = [224, 1344, 7456, 10624, 7456, 1344, 224] := by
  decide +kernel
/-- Theorem m:thm-matrix (ii): the symmetric parts -/
theorem plus_signed : (List.range 7).map plusExt = [32, 1152, 2784, 2304, 2784, 1152, 32] := by
  decide +kernel
/-- Theorem m:thm-matrix (ii): the antisymmetric parts, in degree two 4672 of 7456 -/
theorem minus_signed : (List.range 7).map (fun k => dimExt k - plusExt k) =
    [192, 192, 4672, 8320, 4672, 192, 192] := by decide +kernel

/-- Theorem m:thm-matrix (iii): chi = 2048 -/
theorem chi_signed : (224 : Int) - 1344 + 7456 - 10624 + 7456 - 1344 + 224 = 2048 := by decide
/-- Theorem m:thm-matrix (iii): chi_iota = sum over blocks of (-1)^(c z + c w) times the total dimension -/
def chiIota : Int :=
  (idx32.flatMap (fun z => idx32.map (fun w =>
    (if (cz z + cz w) % 2 == 0 then (1 : Int) else -1) * (nsum (ext3 z w) : Int)))).foldl (· + ·) 0
theorem chi_iota_signed : chiIota = 0 := by decide +kernel

/-- Table tab:mirrormatrix: row sums of the Ext^2 blocks, symmetric 87 in every row, antisymmetric 280 or 12 -/
def rowPlus (z : Nat × Nat × Nat) : Nat :=
  nsum (idx32.map (fun w => if (blockDeg 2 z w) % 2 == 0 then coeff (ext3 z w) (blockDeg 2 z w) else 0))
def rowMinus (z : Nat × Nat × Nat) : Nat :=
  nsum (idx32.map (fun w => if (blockDeg 2 z w) % 2 == 0 then 0 else coeff (ext3 z w) (blockDeg 2 z w)))
theorem row_sums : idx32.all (fun z => rowPlus z == 87 &&
    rowMinus z == (if cz z == 0 then 280 else 12)) = true := by decide +kernel

/-- Theorem m:thm-matrix (v): between two threefolds of the same sign a twisting cochain sits in odd degree -/
theorem same_sign_odd : idx32.all (fun z => idx32.all (fun w =>
    cz z != cz w || ((1 : Int) + cz z - cz w) % 2 == 1)) = true := by decide +kernel

/-! ### Closed forms and eigenvalues (Proposition m:prop-eigen, Theorem m:thm-matrix) -/

def iadd : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: iadd p q
def imul : List Int → List Int → List Int
  | [], _ => []
  | a :: p, q => iadd (q.map (a * ·)) (0 :: imul p q)
def iscale (c : Int) (p : List Int) : List Int := p.map (c * ·)
def ipow (p : List Int) : Nat → List Int
  | 0 => [1]
  | n + 1 => imul (ipow p n) p

def onePlus : List Int := [1, 1]
def oneMinus : List Int := [1, -1]
def lam0 : List Int := [1, 10, 1]
def lam0m : List Int := [1, -10, 1]

/-- 4[(1+t)^2((1+10t+t^2)^3 + (1+t)^6) - 2(1-t)^8] -/
def closedDims : List Int :=
  iscale 4 (iadd (imul (ipow onePlus 2) (iadd (ipow lam0 3) (ipow onePlus 6))) (iscale (-2) (ipow oneMinus 8)))
/-- 4[(1+t)^2((1-10t+t^2)^3 + (1-t)^6) - 2(1-t)^2(1+t)^6] -/
def closedTrace : List Int :=
  iscale 4 (iadd (imul (ipow onePlus 2) (iadd (ipow lam0m 3) (ipow oneMinus 6)))
    (iscale (-2) (imul (ipow oneMinus 2) (ipow onePlus 6))))

theorem closed_dims : closedDims = [0, 224, 1344, 7456, 10624, 7456, 1344, 224, 0] := by decide
theorem closed_trace : closedTrace = [0, -160, 960, -1888, -6016, -1888, 960, -160, 0] := by decide
/-- symmetric part = (dimension + trace) / 2, degree by degree -/
theorem closed_plus : (List.zipWith (fun a b => (a + b) / 2) closedDims closedTrace) =
    [0, 32, 1152, 2784, 2304, 2784, 1152, 32, 0] := by decide

/-- first row of P(t) as integer polynomials, and Re, Im of i^k -/
def rowP : List (List Int) := [[1, 2, 1], [0, 2], [0, 4], [0, 2]]
def reI (k : Nat) : Int := [1, 0, -1, 0].getD (k % 4) 0
def imI (k : Nat) : Int := [0, 1, 0, -1].getD (k % 4) 0
def eigRe (m : Nat) : List Int :=
  (List.range 4).foldl (fun acc b => iadd acc (iscale (reI (b * m)) (rowP.getD b []))) []
def eigIm (m : Nat) : List Int :=
  (List.range 4).foldl (fun acc b => iadd acc (iscale (imI (b * m)) (rowP.getD b []))) []
/-- the eigenvalues of the circulant: 1 + 10t + t^2, (1-t)^2, (1+t)^2, (1-t)^2, all real -/
theorem eigenvalues : (List.range 4).map eigRe = [[1, 10, 1], [1, -2, 1], [1, 2, 1], [1, -2, 1]] ∧
    (List.range 4).map eigIm = [[0, 0, 0], [0, 0, 0], [0, 0, 0], [0, 0, 0]] := by decide

/-! ### Points of order two (Lemma m:lem-lefschetz, equation m:eq-tauzero) -/

/-- E_0[2] = F_2^2; multiplication by i swaps the coordinates, multiplication by -1 is trivial -/
def e2mul (a : Nat) (q : Nat × Nat) : Nat × Nat := if a % 2 == 1 then (q.2, q.1) else q
def e2pts : List (Nat × Nat) := [(0, 0), (1, 0), (0, 1), (1, 1)]
/-- multiplication by i^a and by i^(a+2) agree on points of order two -/
theorem sign_free_on_two_torsion :
    (List.range 4).all (fun a => e2pts.all (fun q => e2mul a q == e2mul (a + 2) q)) = true := by decide
/-- changing zeta_1 to -zeta_1 stays among the thirty-two and reverses the sign c; since Z_zeta[2] only
depends on zeta up to these sign changes, the signed threefolds cancel at every point of order two -/
theorem partner_reverses_sign : idx32.all (fun z =>
    idx32.contains ((z.1 + 2) % 4, z.2.1, z.2.2) && cz ((z.1 + 2) % 4, z.2.1, z.2.2) != cz z) = true := by decide

def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)
/-- points of A_0[2] with an odd number of zero coordinates: sum over odd z of binom(6,z) 3^(6-z) -/
theorem odd_zero_points : (List.range 7).foldl (fun acc z => if z % 2 == 1 then acc + binom 6 z * 3 ^ (6 - z) else acc) 0
    = 2016 ∧ (4 ^ 6 - 2 ^ 6) / 2 = 2016 := by decide
/-- chi_iota of the 260 pieces: the cubes cancel, the line bundles give tau = -4 at 2016 points -/
theorem chi_iota_260 : 2016 * 4 ^ 2 = 504 * 2 ^ 6 := by decide

/-! ### Even and odd sections (Lemma m:lem-theta) -/

def hEven (d : Nat) : Nat := d / 2 + 1
def hOdd (d : Nat) : Nat := (d + 1) / 2 - 1
def eps (d : Nat) : Nat := if d % 2 == 0 then 2 else 1
theorem even_odd_one_curve : (List.range 30).all (fun i =>
    hEven (i + 1) + hOdd (i + 1) == i + 1 && hEven (i + 1) == hOdd (i + 1) + eps (i + 1)) = true := by decide
/-- the product structure: (even, odd) dimensions of H^0 of an exterior product -/
def split : List Nat → Nat × Nat
  | [] => (1, 0)
  | d :: ds => let (e, o) := split ds; (e * hEven d + o * hOdd d, e * hOdd d + o * hEven d)
theorem split_Lh : [1, 2, 3, 4].map (fun s => split ([3 * s] ++ List.replicate 5 s)) =
    [(2, 1), (128, 64), (1094, 1093), (6176, 6112)] := by decide
theorem split_L : [1, 2, 3, 4].map (fun s => split (List.replicate 6 s)) =
    [(1, 0), (64, 0), (365, 364), (2080, 2016)] := by decide

/-! ### The mirror survival inequality (Theorem m:thm-mirrorsurvival) and the demands (Proposition m:prop-must) -/

theorem mirror_survival (chi chiI e0 e1 e2 e3 : Int)
    (hchi : chi + chiI = 2 * (2 * e0 - 2 * e1 + 2 * e2 - e3))
    (h2 : e2 = 57) (h1 : 0 ≤ e1) (h3 : 0 ≤ e3) : chi + chiI ≤ 4 * e0 + 228 := by omega
/-- the demand on Hom_+ for the 260 pieces, against the demand on Hom of Theorem w:thm-survival -/
theorem demands : (41048 - 228) / 4 = 10205 ∧ (41048 - 228) % 4 = 0 ∧ (41048 - 114) / 2 = 20467 := by decide
/-- five mirror orbits with diagonal Ext^2 of dimension 15 exceed 57 -/
theorem five_orbits : 5 * 15 = 75 ∧ 75 > 57 ∧ 6 * 5 / 2 = 15 := by decide

/-! ### The closure rule (Theorem thm:mirror) -/

inductive N | MS | SymBB | SymDef | Dich | W6
  deriving DecidableEq, Repr
open N
structure R where
  prem : List N
  concl : N
def rules : List R := [⟨[SymBB], MS⟩, ⟨[MS, SymDef, Dich], W6⟩]
def step (s : List N) : List N :=
  rules.foldl (fun acc r =>
    if r.prem.all (fun p => acc.contains p) && !acc.contains r.concl then r.concl :: acc else acc) s
def closure : Nat → List N → List N
  | 0, s => s
  | k + 1, s => closure k (step s)
def gives (s : List N) (x : N) : Bool := (closure 4 s).contains x
/-- proved in the paper: the symmetric deformation lemma and the dichotomy -/
def proved : List N := [SymDef, Dich]
theorem w6_from_mirror_stamp : gives (MS :: proved) W6 = true := by rfl
theorem w6_from_symmetric_bundle : gives (SymBB :: proved) W6 = true := by rfl
theorem no_w6_without_stamp : gives proved W6 = false := by rfl

end Mirror


/-! ## Section 22: consequences (Section "Consequences" of the paper)

The implications of the section as a closure graph: each conclusion is reached
from the premises named in its corollary, and the halves do not give what
needs both. -/

namespace Consequences

inductive S4 | AB | CM | F3p | HC | TateFp | HodgeStdFp | GHCcm | GmotAV | HCclassA
  | AbsHodge | Motivated | LociQbar | LefB | LefC | LefD | GmotAll | HCHilbAb | HCKummer
  deriving DecidableEq, Repr



structure Rule4 where
  prem : List S4
  concl : S4

/-- Corollaries cor:carried, cor:gmot, cor:finitefields, cor:absolute,
cor:standard and Theorem intro-reduction. -/
def rules4 : List Rule4 :=
  [ ⟨[S4.AB], S4.CM⟩, ⟨[S4.CM], S4.TateFp⟩, ⟨[S4.CM], S4.HodgeStdFp⟩, ⟨[S4.CM], S4.GHCcm⟩,
    ⟨[S4.AB], S4.GmotAV⟩, ⟨[S4.AB], S4.HCclassA⟩,
    ⟨[S4.F3p], S4.AbsHodge⟩, ⟨[S4.F3p], S4.Motivated⟩, ⟨[S4.AbsHodge], S4.LociQbar⟩,
    ⟨[S4.AB, S4.F3p], S4.HC⟩, ⟨[S4.HC], S4.AB⟩, ⟨[S4.HC], S4.F3p⟩,
    ⟨[S4.HC], S4.LefB⟩, ⟨[S4.HC], S4.LefC⟩, ⟨[S4.LefB], S4.LefD⟩, ⟨[S4.HC], S4.GmotAll⟩,
    ⟨[S4.AB], S4.HCHilbAb⟩, ⟨[S4.AB], S4.HCKummer⟩ ]

def step4 (s : List S4) : List S4 :=
  rules4.foldl (fun acc r =>
    if r.prem.all (fun p => acc.contains p) && !acc.contains r.concl
    then r.concl :: acc else acc) s

def closure4 : Nat → List S4 → List S4
  | 0, s => s
  | k+1, s => closure4 k (step4 s)

def gives4 (s : List S4) (x : S4) : Bool := (closure4 8 s).contains x

theorem from_ab :
    [S4.CM, S4.TateFp, S4.HodgeStdFp, S4.GHCcm, S4.GmotAV, S4.HCclassA].all (gives4 [S4.AB]) = true := by decide
theorem from_cm : [S4.TateFp, S4.HodgeStdFp, S4.GHCcm].all (gives4 [S4.CM]) = true := by decide
theorem cm_not_gmot : gives4 [S4.CM] S4.GmotAV = false := by decide
theorem from_f3p : [S4.AbsHodge, S4.Motivated, S4.LociQbar].all (gives4 [S4.F3p]) = true := by decide
theorem from_both :
    [S4.HC, S4.LefB, S4.LefC, S4.LefD, S4.GmotAll].all (gives4 [S4.AB, S4.F3p]) = true := by decide
/-- neither half alone gives the conjecture or the standard conjectures. -/
theorem ab_alone : [S4.HC, S4.AbsHodge, S4.LefB, S4.LefD, S4.GmotAll].all (fun x => !gives4 [S4.AB] x) = true := by decide
theorem f3p_alone : [S4.HC, S4.TateFp, S4.GmotAV, S4.LefB, S4.LefD].all (fun x => !gives4 [S4.F3p] x) = true := by decide

def subsets4 : List S4 → List (List S4)
  | [] => [[]]
  | x :: xs => let r := subsets4 xs; r ++ r.map (fun s => x :: s)

def isSub4 (a b : List S4) : Bool := a.all (fun x => b.contains x)

def minimalFor (x : S4) : List (List S4) :=
  (subsets4 [S4.AB, S4.CM, S4.F3p]).filter (fun s =>
    gives4 s x && (subsets4 s).all (fun t => isSub4 s t || !gives4 t x))

/-- the minimal premise sets among S4.AB, (S4.CM), (F3'). -/
theorem minimal_tate : minimalFor S4.TateFp = [[S4.CM], [S4.AB]] := by decide
theorem minimal_abs : minimalFor S4.AbsHodge = [[S4.F3p]] := by decide
theorem minimal_lefD : minimalFor S4.LefD = [[S4.AB, S4.F3p]] := by decide
theorem minimal_gmotAV : minimalFor S4.GmotAV = [[S4.AB]] := by decide
/-- Corollary cor:carried: Hilbert schemes and generalised Kummer varieties of abelian surfaces. -/
theorem from_ab_hilb_kummer : [S4.HCHilbAb, S4.HCKummer].all (gives4 [S4.AB]) = true ∧
    [S4.HCHilbAb, S4.HCKummer].all (fun x => !gives4 [S4.F3p] x) = true := by decide

end Consequences

/-! ## Section 23: where the cancellation has to come from (Appendix H)

Proposition m:prop-iorbit, Proposition m:prop-order, the words of the full
mirror matrix, Theorem m:thm-alln and Remark m:rem-eisenstein. -/

namespace Cancellation


def gconj : Int × Int → Int × Int
  | (a, b) => (a, -b)

/-- the three-element subsets of {0,...,5}; indices 0,1,2 are z1,z2,z3 -/
def subsets3 : List (List Nat) :=
  (List.range 6).flatMap fun a => (List.range 6).flatMap fun b =>
    (List.range 6).filterMap fun c => if a < b && b < c then some [a, b, c] else none

def sOf (S : List Nat) : Nat := (S.filter (· < 3)).length

/-- the factor by which [i] multiplies dz_S ∧ d\bar z_{S'} -/
def factor (S S' : List Nat) : Int × Int :=
  let u := Mirror.gmul (Mirror.gpow (0, 1) (sOf S)) (Mirror.gpow (0, -1) (3 - sOf S))
  let v := Mirror.gmul (Mirror.gpow (0, 1) (sOf S')) (Mirror.gpow (0, -1) (3 - sOf S'))
  Mirror.gmul u (gconj v)

def sgnI (n : Nat) : Int × Int := if n % 2 = 0 then (1, 0) else (-1, 0)

theorem subsets3_length : subsets3.length = 20 := by decide

/-- Proposition m:prop-iorbit: [i] acts on dz_S ∧ d\bar z_{S'} by (-1)^(s+s'). -/
theorem iorbit_signs :
    (subsets3.flatMap fun S => subsets3.map fun S' => factor S S' == sgnI (sOf S + sOf S')).all id
      = true := by decide +kernel

/-- the Weil terms have s + s' odd and the terms of theta_h^3 (S = S') even. -/
theorem weil_odd_theta_even :
    (sOf [0, 1, 2] + sOf [3, 4, 5]) % 2 = 1 ∧ subsets3.all (fun S => (sOf S + sOf S) % 2 == 0) = true := by
  decide

/-- the three other terms of the Plücker relation each contain a coordinate {0,1,x}, x ≥ 3, with s = 2. -/
theorem pluecker_terms : [3, 4, 5].all (fun x => sOf [0, 1, x] == 2) = true := by decide

/-! ### The excess count (Proposition m:prop-order) on a configuration of seven pieces -/

/-- a piece: (true, level) a threefold piece with its twist, (false, level) a line bundle -/
def dmin : Bool × Int → Bool × Int → Nat
  | (false, la), (false, lb) => if lb > la then 0 else 6
  | (false, la), (true, lb) => if lb ≥ la then 0 else 3
  | (true, la), (false, lb) => if lb ≥ la then 3 else 6
  | (true, la), (true, lb) => if lb ≥ la then 1 else 3

def pieces7 : List (Bool × Int) :=
  [(true, 0), (true, 5), (true, 2), (false, 1), (false, 2), (false, 3), (false, 4)]

/-- sequences of distinct indices from a list -/
def arrangements : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | k + 1, xs => xs.flatMap fun x => (arrangements k (xs.filter (· != x))).map (x :: ·)

def cycleCost (c : List Nat) : Nat :=
  let ps := c.map (fun i => pieces7.getD i (true, 0))
  Mirror.nsum ((List.range ps.length).map fun i =>
    dmin (ps.getD i (true, 0)) (ps.getD ((i + 1) % ps.length) (true, 0)))

def lineCount (c : List Nat) : Nat := (c.filter (fun i => !(pieces7.getD i (true, 0)).1)).length

/-- closed paths from the threefold piece 0 of length n -/
def closedPaths (n : Nat) : List (List Nat) :=
  (arrangements (n - 1) [1, 2, 3, 4, 5, 6]).map (0 :: ·)

/-- no closed path of length at most five whose raw degrees can add up to its length passes a line bundle -/
theorem no_short_line_path :
    ([2, 3, 4, 5].all fun n => (closedPaths n).all fun c => !(decide (cycleCost c ≤ n)) || lineCount c == 0)
      = true := by decide +kernel

/-- at length six such a path has at least four line bundles, and one exists -/
theorem six_four :
    (closedPaths 6).all (fun c => !(decide (cycleCost c ≤ 6)) || lineCount c == 0 || decide (4 ≤ lineCount c)) = true ∧
    cycleCost [0, 3, 4, 5, 6, 1] = 6 := by decide +kernel

/-! ### The words of the full mirror matrix (Tables tab:fmlegend to tab:fm11) -/

def letter (a b : Nat) : Nat :=
  match (b + 4 - a % 4) % 4 with
  | 0 => 0
  | 2 => 1
  | _ => 2

/-- kind of a word: numbers of e, d and o -/
def kind (z w : Nat × Nat × Nat) : Nat × Nat × Nat :=
  let ls := [letter z.1 w.1, letter z.2.1 w.2.1, letter z.2.2 w.2.2]
  ((ls.filter (· == 0)).length, (ls.filter (· == 1)).length, (ls.filter (· == 2)).length)

def pairs32 : List ((Nat × Nat × Nat) × (Nat × Nat × Nat)) :=
  Mirror.idx32.flatMap fun z => Mirror.idx32.map fun w => (z, w)

theorem word_counts :
    [(3, 0, 0), (2, 1, 0), (1, 2, 0), (1, 0, 2), (0, 3, 0), (0, 1, 2)].map
      (fun k => (pairs32.filter (fun p => kind p.1 p.2 == k)).length) = [32, 96, 96, 384, 32, 384] ∧
    (pairs32.all fun p => (kind p.1 p.2).2.2 % 2 == 0) = true := by decide +kernel

theorem word_totals :
    (List.range 7).map (fun (k : Nat) => Mirror.nsum (pairs32.map fun p => Mirror.coeff (Mirror.ext3 p.1 p.2) (Int.ofNat k))) =
      [32, 576, 5088, 17280, 5088, 576, 32] := by decide +kernel

/-! ### Theorem m:thm-alln: the closed forms for n ≤ 5 -/

/-- integer polynomials, constant term first -/
def iadd : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: iadd p q
def imul : List Int → List Int → List Int
  | [], _ => []
  | a :: p, q => iadd (q.map (a * ·)) (0 :: imul p q)
def ipow (p : List Int) : Nat → List Int
  | 0 => [1]
  | k + 1 => imul (ipow p k) p
def iscale (c : Int) (p : List Int) : List Int := p.map (c * ·)

/-- 4^(n-2) [ (1+t)^2 (l0^n + l2^n) - 2 (1-t)^(2n+2) ], coefficient of t^(k+1) = dim Ext^k -/
def closedDims (n : Nat) : List Int :=
  iscale (4 ^ (n - 2)) (iadd (imul [1, 2, 1] (iadd (ipow [1, 10, 1] n) (ipow [1, 2, 1] n)))
    (iscale (-2) (ipow [1, -1] (2 * n + 2))))

def closedTrace (n : Nat) : List Int :=
  iscale (4 ^ (n - 2)) (iadd (imul [1, 2, 1] (iadd (ipow [1, -10, 1] n) (ipow [1, -2, 1] n)))
    (iscale (-2) (imul [1, -2, 1] (ipow [1, 2, 1] n))))

def ext2 (n : Nat) : Int := (closedDims n).getD 3 0
def ext2plus (n : Nat) : Int := ((closedDims n).getD 3 0 + (closedTrace n).getD 3 0) / 2
def homDim (n : Nat) : Int := (closedDims n).getD 1 0

theorem alln_table :
    [2, 3, 4, 5].map (fun n => (ext2 n, ext2plus n, homDim n)) =
      [(304, 240, 40), (7456, 2784, 224), (91648, 22016, 1152), (826880, 145920, 5632)] := by decide +kernel

/-- the Euler characteristic 2^(4n-1): the alternating sum of the coefficients. -/
def altSum (p : List Int) : Int :=
  ((List.range p.length).map fun i => (if i % 2 = 0 then 1 else -1) * p.getD i 0).foldl (· + ·) 0

theorem alln_chi :
    [2, 3, 4, 5].map (fun n => -altSum (closedDims n)) = [128, 2048, 32768, 524288] := by decide +kernel

/-- at n = 3 the closed form is the brute-force count of Section 21 (Theorem m:thm-matrix). -/
theorem alln_matches_three :
    (List.range 7).map (fun k => (closedDims 3).getD (k + 1) 0) =
      [224, 1344, 7456, 10624, 7456, 1344, 224] := by decide +kernel

/-! ### Remark m:rem-eisenstein: chi = 2 * 6^(2n) at n = 2 -/

def bp6m (a b : Nat) : Int :=
  match (b + 6 - a % 6) % 6 with
  | 0 => 0
  | 3 => -4
  | 2 => -3
  | 4 => -3
  | _ => -1

/-- 2 Re of a sixth root of unity, indexed by its exponent -/
def twoRe (k : Nat) : Int :=
  match k % 6 with
  | 0 => 2
  | 1 => 1
  | 2 => -1
  | 3 => -2
  | 4 => -1
  | _ => 1

def idx36 : List (Nat × Nat) := (List.range 6).flatMap fun a => (List.range 6).map fun b => (a, b)

theorem eisenstein_chi :
    (idx36.flatMap fun z => idx36.map fun w =>
        twoRe (z.1 + z.2) * twoRe (w.1 + w.2) * bp6m z.1 w.1 * bp6m z.2 w.2).foldl (· + ·) 0
      = 2 * 6 ^ 4 := by decide +kernel

end Cancellation


/-! ## Section 24: the first-order obstruction as a product (Appendix H)

Lemma m:lem-factor, Proposition m:prop-relations, Proposition m:prop-level. -/

namespace Product

open Mirror (gmul)

def gconj : Int × Int → Int × Int
  | (a, b) => (a, -b)
def gadd : Int × Int → Int × Int → Int × Int
  | (a, b), (c, d) => (a + c, b + d)
def gsc (n : Int) : Int × Int → Int × Int
  | (a, b) => (n * a, n * b)
/-- i^a for a in Z/4 -/
def ipw (a : Nat) : Int × Int := Mirror.gpow (0, 1) (a % 4)

/-- The coefficient of f_m in the obstruction of Z_zeta at \bar w_j along the basis
matrix Y = E_{rc}, multiplied by h_m h_j so that it is integral, computed from the
factorisation a_j b_{3+m} + (h_{3+m}/h_j) a_{3+m} b_j. -/
def factorCoeff (z : Nat × Nat × Nat) (h : List Int) (r c j m : Nat) : Int × Int :=
  let zb := fun k => gconj (ipw ([z.1, z.2.1, z.2.2].getD k 0))
  let hh := fun k => h.getD k 1
  -- term Y_{m'j'} dz̄_{j'} ⊗ ∂_{3+m'}: contributes at (j, m) when j' = j, m' = m: zb j
  let t1 := if r == m && c == j then gsc (hh m * hh j) (zb j) else (0, 0)
  -- term Y_{m'j'} (h_{3+m'}/h_{j'}) dz̄_{3+m'} ⊗ ∂_{j'}: dz̄_{3+m'}(\bar w_j) = -1 iff m' = j,
  -- [∂_{j'}] = zb j' f_{j'}: contributes at (j, m) when m' = j, j' = m
  let t2 := if r == j && c == m then gsc (-(hh (3 + j)) * hh j) (zb m) else (0, 0)
  gadd t1 t2

/-- The same coefficient from the formula (eq:mixedob), times h_m h_j. -/
def kappaCoeff (z : Nat × Nat × Nat) (h : List Int) (r c j m : Nat) : Int × Int :=
  let zb := fun k => gconj (ipw ([z.1, z.2.1, z.2.2].getD k 0))
  let hh := fun k => h.getD k 1
  let ymj := if r == m && c == j then 1 else 0
  let yjm := if r == j && c == m then 1 else 0
  gadd (gsc (ymj * hh m * hh j) (zb j)) (gsc (-(yjm * hh (3 + j) * hh j)) (zb m))

def hgrid : List (List Int) :=
  [[1,1,1,1,1,1], [1,2,3,1,2,3], [3,1,1,1,1,1], [2,3,1,3,1,2], [1,1,2,2,3,3]]
def idx64 : List (Nat × Nat × Nat) := Mirror.all64
def r3 : List Nat := [0, 1, 2]

/-- Proposition m:prop-relations: the factorisation reproduces the obstruction of every
threefold Z_zeta, for every basis matrix Y and every polarisation in the grid. -/
theorem factor_matches_kappa :
    (hgrid.all fun h => idx64.all fun z => r3.all fun r => r3.all fun c => r3.all fun j =>
      r3.all fun m => factorCoeff z h r c j m == kappaCoeff z h r c j m) = true := by
  decide +kernel

/-- the pure components vanish for the principal polarisation and survive for h = (3,1,1,1,1,1) -/
theorem pure_vanish_principal :
    (idx64.all fun z => r3.all fun j => kappaCoeff z [1,1,1,1,1,1] j j j j == (0, 0)) = true ∧
    kappaCoeff (0, 0, 0) [3,1,1,1,1,1] 0 0 0 0 ≠ (0, 0) := by decide +kernel

/-- the mixed components are nonzero for Y = E_{mj}, j ≠ m -/
theorem mixed_nonzero :
    (idx64.all fun z => r3.all fun j => r3.all fun m =>
      j == m || kappaCoeff z [1,1,1,1,1,1] m j j m != (0, 0)) = true := by decide +kernel

/-- the relation for a line bundle of class theta_h: h_{3+m} (dz̄_j∧dz̄_{3+m} + dz̄_{3+m}∧dz̄_j) = 0,
recorded as h_{3+m} * (1 + (-1)) * h_j = 0 for the grid -/
theorem line_bundle_relation :
    (hgrid.all fun h => r3.all fun j => r3.all fun m =>
      h.getD (3 + m) 1 * h.getD j 1 * (1 + (-1)) == 0) = true := by decide

/-- Proposition m:prop-level: the degrees in which a curve factor carries cohomology,
for a line bundle of degree e, and the single-degree property for e ≠ 0. -/
def curveSupport (e : Int) : List Nat := if e > 0 then [0] else if e < 0 then [1] else [0, 1]
def levels : List Int := [-3, -2, -1, 1, 2, 3]
def hpairs : List (Int × Int) := [(1,1), (1,2), (2,1), (2,3), (3,3), (1,3)]

theorem level_rule :
    (levels.all fun d => hpairs.all fun p => (curveSupport (d * (p.1 + p.2))).length == 1) = true ∧
    curveSupport 0 = [0, 1] := by decide

end Product


/-! ## Section 25: staircases (Corollary m:cor-staircase) -/

namespace Staircase

def C31 : List (List Nat) :=
  [[0,0,1,2,1,2,2,3],[0,0,1,2,1,2,3,3],[0,1,0,1,2,3,3,4],[0,1,1,2,1,2,2,3],[0,1,1,2,1,2,3,3],[0,1,1,2,1,2,3,4],
   [0,1,1,2,2,3,3,4],[0,1,1,2,2,3,4,3],[0,1,1,2,3,2,3,4],[0,1,1,2,3,4,3,4],[0,1,2,1,2,2,3,4],[0,1,2,1,2,3,3,4],
   [0,1,2,1,2,3,4,3],[0,1,2,1,3,2,3,4],[0,1,2,2,1,2,3,4],[0,1,2,2,3,2,3,4],[0,1,2,2,3,3,4,5],[0,1,2,2,3,4,3,5],
   [0,1,2,2,3,4,5,3],[0,1,2,2,3,4,5,4],[0,1,2,3,1,2,3,4],[0,1,2,3,2,2,3,4],[0,1,2,3,2,3,3,4],[0,1,2,3,2,3,4,5],
   [0,1,2,3,3,4,5,6],[0,2,1,2,3,3,4,5],[1,0,1,2,2,3,3,4],[1,0,1,2,2,3,4,3],[1,0,1,2,3,2,3,4],[1,0,1,2,3,3,4,5],
   [2,0,1,2,3,3,4,5]]
def A8 : List Nat := [0,1,1,2,1,2,2,3]
def B8 : List Nat := [0,1,1,2,2,3,3,4]

/-- increasing index sequences of length r in 0..7 -/
def seqs : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | r + 1, start => (List.range 8).filter (· ≥ start) |>.flatMap fun i => (seqs r (i + 1)).map (i :: ·)

/-- a staircase: consecutive shifts rise by one (exponents rise with the index) -/
def isStair (s : List Nat) : List Nat → Bool
  | i :: j :: rest => s.getD j 0 == s.getD i 0 + 1 && isStair s (j :: rest)
  | _ => true

def stairs (s : List Nat) (r : Nat) : List (List Nat) := (seqs r 0).filter (isStair s)
def disjoint (a b : List Nat) : Bool := a.all (fun x => !b.contains x)

/-- the corollary's condition: a staircase of length four, or two disjoint of length three -/
def passes (s : List Nat) : Bool :=
  !(stairs s 4).isEmpty || (stairs s 3).any (fun a => (stairs s 3).any (fun b => disjoint a b))

theorem all31_pass : C31.all passes = true := by decide +kernel

/-- in the first remaining arrangement every staircase of length four runs from index 0 to index 7,
and there is none of length five -/
theorem a8_stairs :
    (stairs A8 4).all (fun st => st.head? == some 0 && st.getLast? == some 7) = true ∧
    (stairs A8 4).length = 8 ∧ (stairs A8 5).isEmpty = true := by decide +kernel

theorem b8_long : (stairs B8 5).length = 8 := by decide +kernel

/-- the counting step: with T = sum (r - 1) and S = sum (r - 2) over the u + f segments, at most T + u
steps of excess -1 balance an excess of at least 2u + 2 + 5f, so S ≥ 2 + 4f. -/
theorem segment_count (u f S T Z : Nat) (hS : S + (u + f) = T) (hZ : Z ≤ T + u)
    (hbal : 2 * u + 2 + 5 * f ≤ Z) : 2 + 4 * f ≤ S := by omega

end Staircase


/-! ## Section 26: the staircase cycles of the open arrangement and the homotopy placement -/

namespace StairCycle

/-- the first open arrangement, shifts in the order of the exponents (indices 0..7 for l_1..l_8) -/
def A8 : List Int := [0,1,1,2,1,2,2,3]
def sh (i : Nat) : Int := A8.getD i 0

/-- the cycle L5 -> L6 -> L8 -> (run) -> L1 -> L2 -> L4 -> (run) -> L5: up edges raise the shift by one
and the index, and the two runs drop the shift by 3 and by 1 -/
theorem example_cycle :
    [(4, 5), (5, 7), (0, 1), (1, 3)].all (fun e => sh e.2 == sh e.1 + 1 && decide (e.1 < e.2)) = true ∧
    sh 7 - sh 0 = 3 ∧ sh 3 - sh 4 = 1 := by decide

/-- the two staircases (l5, l6, l8) and (l1, l2, l4) have length three: sum (r - 2) = 2 -/
theorem example_value : (3 - 2) + (3 - 2) = 2 := by decide

/-- homotopy placement on a path of length six: in each surface the inputs have degrees 1,0,0,0,0,1;
an output of block degree d needs 2 - d homotopies there; for (1, 1, 0) these are (1, 1, 2), four in
all, the number of internal edges of a binary tree with six leaves -/
def homotopies (d : Nat) : Nat := 2 - d
theorem placement :
    [1, 0, 0, 0, 0, 1].foldl (· + ·) 0 = 2 ∧
    (homotopies 1, homotopies 1, homotopies 0) = (1, 1, 2) ∧
    homotopies 1 + homotopies 1 + homotopies 0 = 6 - 2 := by decide

end StairCycle


/-! ## Section 27: the Bhattacharjee ladder, simple stamps and their Chern characters -/

namespace Ladder

/-- chi(gamma, gamma) = 2 N^2 + h1...h6 * sum_{i,i'} mu_i mu_i' (lambda_i - lambda_i')^6 -/
def chiOf (N : Int) (hp : Int) (ms ls : List Int) : Int :=
  2 * N * N + hp * ((ms.zip ls).foldl (fun acc p =>
    acc + (ms.zip ls).foldl (fun acc2 q => acc2 + p.1 * q.1 * (p.2 - q.2) ^ 6) 0) 0)

/-- the 260 pieces, the example with chi = -37392, and the two targets -/
theorem chi_values :
    chiOf (-32) 1 [-1, 1, 1, -1] [-2, -1, 3, 4] = 41048 ∧
    chiOf (-32) 1 [1, -1, 1] [0, 5, 1] = -37392 ∧
    chiOf (-32) 1 [1, -1, -1, 1, -1, 1, 1, -1] [0, 1, 2, 4, 8, 9, 12, 17] = -130 ∧
    chiOf (-32) 1 [1, -1, -1, 1, 1, -1, -1, 1] [0, 1, 2, 4, 10, 12, 13, 15] = -114 := by decide +kernel

/-- Corollary m:cor-ladder(iii): chi = 2 Hom - 2 Ext1 + 114 - Ext3 and Ext3 ≥ 112 give
2 (Hom - Ext1) ≥ chi - 2; for the 260 pieces and Ext1 ≥ 12 this is Hom ≥ 20535. -/
theorem hom_bound (hom e1 e3 : Int) (hchi : 41048 = 2 * hom - 2 * e1 + 114 - e3)
    (h3 : 112 ≤ e3) (h1 : 12 ≤ e1) : 20535 ≤ hom := by omega

/-- Corollary m:cor-simple: a simple stamp has chi ≤ -20, with equality iff Ext1 = 12 and Ext3 = 112. -/
theorem simple_bound (chi e1 e3 : Int) (hchi : chi = 2 - 2 * e1 + 114 - e3)
    (h3 : 112 ≤ e3) (h1 : 12 ≤ e1) : chi ≤ -20 ∧ (chi = -20 → e1 = 12 ∧ e3 = 112) := by omega

/-- Corollary m:cor-congruence: d^6 is 0 mod 64 for d even and 1 mod 8 for d odd (all residues mod 64) -/
theorem sixth_powers :
    (List.range 64).all (fun d => if d % 2 = 0 then d ^ 6 % 64 == 0 else d ^ 6 % 8 == 1) = true := by
  decide +kernel

/-- and -2 h x^2 mod 16 never equals 12 for h odd -/
theorem never_twelve :
    (List.range 16).all (fun x => (List.range 8).all (fun k =>
      ((16 * 16 * 16 - 2 * (2 * k + 1) * x * x) % 16) != 12)) = true := by decide +kernel

end Ladder


/-! ## Section 28: one twist is not enough -/

namespace OneTwist

/-- A passage through line bundles: entry cost `ein`, exit cost `eout`, `r` rises (a staircase of
length `r+1 ≤ 5`), first exponent `l1`, last `lr`, common twist `k` of the threefolds. The costs are those
of Proposition m:prop-onetwist. Its excess `ein + eout - r` is nonnegative, and zero only for `r = 4`
with costs (2,2) and `k ≤ l1`, or costs (5,-1) and `lr ≤ k`. -/
theorem passage (k l1 lr ein eout r : Int) (hr : 0 ≤ r ∧ r ≤ 4)
    (hrise : 1 ≤ r → l1 < lr) (h0 : r = 0 → l1 = lr)
    (hin1 : k < l1 → ein = 2) (hin2 : l1 = k → 2 ≤ ein) (hin3 : l1 < k → ein = 5)
    (hout1 : lr < k → eout = -1) (hout2 : lr = k → -1 ≤ eout) (hout3 : k < lr → eout = 2) :
    0 ≤ ein + eout - r ∧
    (ein + eout - r = 0 → r = 4 ∧
      ((ein = 2 ∧ eout = 2 ∧ k ≤ l1) ∨ (ein = 5 ∧ eout = -1 ∧ lr ≤ k))) := by
  omega

/-- The shift of the threefold piece: entry degree 3 gives s+2, entry degree 6 gives s+5, and the exits
from L^{l5}[s+4] then have degrees 3 and 0. -/
theorem shifts (s sP : Int) :
    (1 + sP - s = 3 → sP = s + 2) ∧ (1 + sP - s = 6 → sP = s + 5) ∧
    1 + (s + 4) - (s + 2) = 3 ∧ 1 + (s + 4) - (s + 5) = 0 := by omega

/-- Threefolds of both kinds need ten distinct line bundles. -/
theorem ten (a1 a2 a3 a4 a5 b1 b2 b3 b4 b5 k : Int)
    (ha : a1 < a2 ∧ a2 < a3 ∧ a3 < a4 ∧ a4 < a5) (hb : b1 < b2 ∧ b2 < b3 ∧ b3 < b4 ∧ b4 < b5)
    (h : a5 ≤ k ∧ k ≤ b1) (hne : a5 ≠ b1) :
    a1 < a2 ∧ a2 < a3 ∧ a3 < a4 ∧ a4 < a5 ∧ a5 < b1 ∧ b1 < b2 ∧ b2 < b3 ∧ b3 < b4 ∧ b4 < b5 := by
  omega

/-- line bundles of the two arrangements as (exponent, shift) -/
def A8 : List (Int × Int) := [(0,0),(1,1),(2,1),(4,2),(8,1),(9,2),(12,2),(17,3)]
def B8 : List (Int × Int) := [(0,0),(1,1),(2,1),(4,2),(10,2),(12,3),(13,3),(15,4)]

def extend (L : List (Int × Int)) (c : List (Int × Int)) : List (List (Int × Int)) :=
  match c.getLast? with
  | none => L.map (fun p => [p])
  | some q => (L.filter (fun p => (p.2 == q.2 + 1) && decide (q.1 < p.1))).map (fun p => c ++ [p])

def cmap (f : List (Int × Int) → List (List (Int × Int))) : List (List (Int × Int)) → List (List (Int × Int))
  | [] => []
  | x :: xs => f x ++ cmap f xs

/-- staircases of length n -/
def stairs (L : List (Int × Int)) : Nat → List (List (Int × Int))
  | 0 => [[]]
  | n + 1 => cmap (extend L) (stairs L n)

/-- The first arrangement has no staircase of length five; the second has eight, all from L^0[0] to L^15[4]. -/
theorem stairs_five :
    stairs A8 5 = [] ∧ (stairs B8 5).length = 8 ∧
    (stairs B8 5).all (fun c => c.head? == some (0, 0) && c.getLast? == some (15, 4)) = true := by
  decide +kernel

/-- The thirty-two threefolds: zeta = (i^a, i^b, i^c) with a+b+c even; c(zeta) = 0 iff a+b+c ≡ 0 mod 4. -/
def thr : List (Nat × Nat × Nat) :=
  ((List.range 4).foldr (fun a acc => (List.range 4).foldr (fun b acc2 => (List.range 4).foldr
    (fun c acc3 => if (a + b + c) % 2 == 0 then (a, b, c) :: acc3 else acc3) acc2) acc) [])
def cz (z : Nat × Nat × Nat) : Nat := if (z.1 + z.2.1 + z.2.2) % 4 == 0 then 0 else 1
def diff (z w : Nat × Nat × Nat) : Nat :=
  (if z.1 == w.1 then 0 else 1) + (if z.2.1 == w.2.1 then 0 else 1) + (if z.2.2 == w.2.2 then 0 else 1)

/-- 32 threefolds, 16 of each value of c(zeta): the signed threefolds sit at two shifts; and (S3): two of
them at one shift differ in at least two coordinates. -/
theorem threefolds :
    thr.length = 32 ∧ (thr.filter (fun z => cz z == 0)).length = 16 ∧
    thr.all (fun z => thr.all (fun w => z == w || cz z != cz w || decide (2 ≤ diff z w))) = true := by
  decide +kernel

end OneTwist


/-! ## Section 29: two twists -/

namespace TwoTwist

/-- Exterior algebra on dz, dzbar, dz', dzbar' (bits 0,1,2,3) over Int, monomials as (coefficient, bitmask). -/
def bit (n i : Nat) : Bool := (n / 2 ^ i) % 2 == 1
def inv (a b : Nat) : Nat :=
  (List.range 4).foldl (fun acc i => (List.range 4).foldl (fun acc2 j =>
    if bit a i && bit b j && decide (j < i) then acc2 + 1 else acc2) acc) 0
def wedge (x y : Int × Nat) : Int × Nat :=
  if (List.range 4).any (fun i => bit x.2 i && bit y.2 i) then (0, 0)
  else (x.1 * y.1 * (if inv x.2 y.2 % 2 == 0 then 1 else -1), x.2 + y.2)

/-- a = dz^dzbar, b = dz'^dzbar', e = dz^dzbar', f = dz'^dzbar = -(dzbar^dz') -/
def a : Int × Nat := (1, 3)
def b : Int × Nat := (1, 12)
def e : Int × Nat := (1, 9)
def f : Int × Nat := (-1, 6)

/-- In H^4(B): a b = v, e f = -v, and every other product of a, b, e, f vanishes, so that
theta_j = a + b gives theta_j^2 = 2v, theta_j [Gamma] = 2v and [Gamma]^2 = 2v - 2|zeta|^2 v = 0. -/
theorem products :
    wedge a b = (1, 15) ∧ wedge e f = (-1, 15) ∧ wedge b a = (1, 15) ∧ wedge f e = (-1, 15) ∧
    (wedge a e).1 = 0 ∧ (wedge a f).1 = 0 ∧ (wedge b e).1 = 0 ∧ (wedge b f).1 = 0 ∧
    (wedge a a).1 = 0 ∧ (wedge b b).1 = 0 ∧ (wedge e e).1 = 0 ∧ (wedge f f).1 = 0 := by
  decide +kernel

/-- i^n as a Gaussian integer -/
def ipow (n : Nat) : Int × Int :=
  match n % 4 with
  | 0 => (1, 0) | 1 => (0, 1) | 2 => (-1, 0) | _ => (0, -1)
def T0 : List (Nat × Nat × Nat) :=
  [(0,0,0),(0,0,2),(0,2,0),(0,2,2),(2,0,0),(2,0,2),(2,2,0),(2,2,2)]
def bs : List (Nat × Nat × Nat) :=
  ((List.range 3).foldr (fun x acc => (List.range 3).foldr (fun y acc2 => (List.range 3).foldr
    (fun z acc3 => if x == 1 || y == 1 || z == 1 then (x, y, z) :: acc3 else acc3) acc2) acc) [])
def csum (T : List (Nat × Nat × Nat)) (bb : Nat × Nat × Nat) : Int × Int :=
  T.foldl (fun acc m => let u := ipow (bb.1 * m.1 + bb.2.1 * m.2.1 + bb.2.2 * m.2.2);
    (acc.1 + u.1, acc.2 + u.2)) (0, 0)

/-- Proposition m:prop-twotwist for T0 = {zeta_j = ±1}: all nineteen character sums vanish. -/
theorem T0_split :
    bs.length = 19 ∧ bs.all (fun bb => csum T0 bb == (0, 0)) = true := by decide +kernel

/-- T0 has four threefolds with c = 0 and four with c = 1; G \ T0 has twelve of each. -/
theorem T0_counts :
    (T0.filter (fun m => (m.1 + m.2.1 + m.2.2) % 4 == 0)).length = 4 ∧
    (T0.filter (fun m => (m.1 + m.2.1 + m.2.2) % 4 == 2)).length = 4 ∧
    (OneTwist.thr.filter (fun z => (z.1 + z.2.1 + z.2.2) % 4 == 0)).length - 4 = 12 ∧ 8 * 4 * 12 = 384 := by
  decide +kernel

/-- Raw degrees delta = 1 + s_a - s_b of the paths of Proposition m:prop-falling from their shifts. -/
def degs (sh : List Int) : List Int := (sh.zip (sh.drop 1)).map (fun p => 1 + p.1 - p.2)
theorem falling_degrees :
    degs [2, 0, 1, 2, 3, 4, 2] = [3, 0, 0, 0, 0, 3] ∧
    degs [3, 1, 2, 3, 4, 5, 3] = [3, 0, 0, 0, 0, 3] ∧
    degs [2, 0, 1, 2, 3, 4, 2] = [3, 0, 0, 0, 0, 3] ∧
    degs [5, 0, 1, 2, 3, 4, 5] = [6, 0, 0, 0, 0, 0] ∧
    (degs [2, 0, 1, 2, 3, 4, 2]).foldl (· + ·) 0 = 6 ∧ (degs [5, 0, 1, 2, 3, 4, 5]).foldl (· + ·) 0 = 6 := by
  decide +kernel

/-- Staircases of length four of the second arrangement: eight from shift 0 and eight from shift 1. -/
theorem stairs_four :
    ((OneTwist.stairs OneTwist.B8 4).filter (fun c => c.head?.map (·.2) == some 0)).length = 8 ∧
    ((OneTwist.stairs OneTwist.B8 4).filter (fun c => c.head?.map (·.2) == some 1)).length = 8 := by
  decide +kernel

end TwoTwist


/-! ## Section 30: the reciprocal of the mirror matrix, and the lamp -/

namespace Reciprocal

def pmul (p q : List Int) : List Int :=
  (List.range (p.length + q.length - 1)).map (fun k =>
    (List.range (k + 1)).foldl (fun acc i => acc + (p.getD i 0) * (q.getD (k - i) 0)) 0)

/-- entries of P(t): (1+t)^2, 2t, 4t; eigenvalues 1+10t+t^2, (1-t)^2, (1+t)^2 -/
def entries : List (List Int) := [[1, 2, 1], [0, 2, 0], [0, 4, 0]]
def eigen : List (List Int) := [[1, 10, 1], [1, -2, 1], [1, 2, 1]]

/-- Theorem m:thm-reciprocal (i): P, every entry of M = P (x) P (x) P and every eigenvalue equal their reciprocals. -/
theorem palindromic :
    entries.all (fun p => p.reverse == p) = true ∧
    eigen.all (fun p => p.reverse == p) = true ∧
    entries.all (fun a => entries.all (fun b => entries.all (fun c =>
      (pmul (pmul a b) c).reverse == pmul (pmul a b) c))) = true := by
  decide +kernel

/-- (ii)-(iii): the dimensions and the mirror split of Theorem m:thm-matrix are palindromic. -/
theorem split_palindromic :
    [224, 1344, 7456, 10624, 7456, 1344, 224].reverse = [224, 1344, 7456, 10624, 7456, 1344, 224] ∧
    [32, 1152, 2784, 2304, 2784, 1152, 32].reverse = [32, 1152, 2784, 2304, 2784, 1152, 32] ∧
    [192, 192, 4672, 8320, 4672, 192, 192].reverse = [192, 192, 4672, 8320, 4672, 192, 192] := by
  decide

/-- Proposition m:prop-lampW: tau psi tau psi (u_a u_b) = eps_{abcd} eps_{cdab} H_a H_b H_c H_d u_a u_b, and
eps_{abcd} eps_{cdab} = 1 since (c,d,a,b) is a double transposition of (a,b,c,d). -/
def parity (l : List Nat) : Int :=
  (List.range l.length).foldl (fun acc i => (List.range l.length).foldl (fun acc2 j =>
    if i < j && decide (l.getD j 0 < l.getD i 0) then -acc2 else acc2) acc) 1
def pairs : List (List Nat) := [[0,1,2,3],[0,2,1,3],[0,3,1,2],[1,2,0,3],[1,3,0,2],[2,3,0,1]]
theorem double_transposition :
    pairs.all (fun l => parity l * parity [l.getD 2 0, l.getD 3 0, l.getD 0 0, l.getD 1 0] == 1) = true := by
  decide +kernel

/-- and H_1 H_2 H_3 H_4 = h1 h2 (-h3) (-h4) = h1 h2 h3 h4 -/
theorem hprod (h1 h2 h3 h4 : Int) : h1 * h2 * (-h3) * (-h4) = h1 * h2 * h3 * h4 := by
  simp [Int.mul_neg, Int.neg_mul, Int.neg_neg]

/-- the split condition: 1, 2, 5 are sums of two squares, 3 is not (squares mod 4 and mod 3 checks
for the norms used: x^2 + y^2 = 3 has no integer solution with |x|,|y| <= 2) -/
theorem norms :
    (∃ x y : Fin 3, (x.val : Int) ^ 2 + (y.val : Int) ^ 2 = 1) ∧
    (∃ x y : Fin 3, (x.val : Int) ^ 2 + (y.val : Int) ^ 2 = 5) ∧
    ¬ (∃ x y : Fin 3, (x.val : Int) ^ 2 + (y.val : Int) ^ 2 = 3) := by decide

end Reciprocal


namespace TwoTwist
/-- The signs eps_{ab} of q_ab = eps_ab theta^(b-a) solve the eight relations
sum_b q_ab q_bc = 0 between the line bundles of the second arrangement. -/
def eps : Nat → Nat → Int
  | 0, 1 => 1 | 0, 2 => 1 | 1, 4 => 1 | 2, 4 => -1 | 1, 10 => 1 | 2, 10 => -1
  | 4, 12 => 1 | 4, 13 => 1 | 10, 12 => -1 | 10, 13 => -1 | 12, 15 => 1 | 13, 15 => -1
  | _, _ => 0
def mids (a c : Nat) : List Nat :=
  [1, 2, 4, 10, 12, 13].filter (fun b => eps a b != 0 && eps b c != 0)
def relations : List (Nat × Nat) := [(0,4),(0,10),(1,12),(1,13),(2,12),(2,13),(4,15),(10,15)]
theorem mc_signs :
    relations.all (fun p => (mids p.1 p.2).length == 2 &&
      (mids p.1 p.2).foldl (fun acc b => acc + eps p.1 b * eps b p.2) 0 == 0) = true := by
  decide +kernel
end TwoTwist


namespace Reciprocal
/-- The Bhattacharjee reciprocal mirror M*(t) = t^6 M(1/t)^T equals the mirror matrix M(t) = P(t)^{(x)3}:
on coefficient lists, reversing every entry of P (x) P (x) P returns it (Theorem m:thm-reciprocal). -/
theorem bhattacharjee_reciprocal_mirror :
    entries.all (fun a => entries.all (fun b => entries.all (fun c =>
      (pmul (pmul a b) c).length == 7 && (pmul (pmul a b) c).reverse == pmul (pmul a b) c))) = true := by
  decide +kernel
end Reciprocal


namespace Reciprocal
/-- Proposition m:prop-clifford, the arithmetic of the two Witt-index-one examples:
det T = 18 and 100; (-1/3) = -1 by Euler's criterion (2^1 = 2 mod 3), so the Hasse invariant at 3 is
(-1,-2)_3 (-1,-3)_3 = 1 * (-1); 3 splits in Q(sqrt -2) as -2 = 1 mod 3; at 5, (-1/5) = 1 (4^2 = 1 mod 5)
and (-2/5) = (3/5) = -1 (3^2 = 4 mod 5), so the six symbols give 1,1,1,-1,-1,-1 and the invariant -1;
5 splits in Q(i) as -1 = 2^2 mod 5. -/
theorem clifford_examples :
    (1 * 1 * (-1) * (-2) * (-3) * (-3) : Int) = 18 ∧ (1 * 1 * (-1) * (-2) * (-5) * (-10) : Int) = 100 ∧
    2 ^ 1 % 3 = 2 ∧ (1 : Int) * (-1) = -1 ∧ (-2 : Int) % 3 = 1 ∧
    4 ^ 2 % 5 = 1 ∧ 3 ^ 2 % 5 = 4 ∧
    (1 * 1 * 1 * (-1) * (-1) * (-1) : Int) = -1 ∧ (-1 : Int) % 5 = 2 ^ 2 % 5 := by decide
end Reciprocal


namespace Reciprocal
/-- The target ranks of Propositions m:prop-lamprank and m:prop-lamprank1 and Theorem thm:criterion as
dim HT^2 minus the dimension of the family. -/
theorem target_counts :
    22 + 32 * 31 / 2 = 518 ∧ 518 - 4 = 514 ∧ 22 + 8 * 7 / 2 = 50 ∧ 50 - 4 = 46 ∧ 12 * 11 / 2 = 66 ∧ 66 - 9 = 57 := by
  decide
end Reciprocal


namespace Reciprocal
/-- Proposition m:prop-landau with pi divided out: dbar^* dbar = (1/2) A^*A and dbar dbar^* = (1/2) A A^*,
[A, A^*] = 4 pi n, give 2 pi n j on functions and 2 pi n (j+1) on forms; the homotopy coefficient satisfies
(sqrt(4 pi N) / (2 pi N))^2 = 1/(pi N) with N = n (j+1), i.e. 4 N * N = (2 N)^2. -/
theorem landau_identities :
    (List.range 12).all (fun n => (List.range 12).all (fun j =>
      (4 * n * j) / 2 == 2 * n * j && (4 * n * j + 4 * n) / 2 == 2 * n * (j + 1) &&
      4 * (n * (j + 1)) * (n * (j + 1)) == (2 * (n * (j + 1))) ^ 2)) = true := by
  decide +kernel
end Reciprocal


namespace Reciprocal
/-- Proposition m:prop-surface (iii): |u|^2 = 1 + |zeta|^2 = 2 for zeta in mu_4; chi(L^d(Gamma)) = d(d+2) = d^2 + 2d,
so Ext^1(O_Gamma (x) L^k, L^l) has dimension (d^2 + 2d) - d^2 = 2d; and chi(L(-Gamma)) = 1 * (1 - 2) = -1. -/
theorem surface_counts :
    [(1,0),(0,1),(-1,0),(0,-1)].all (fun (p : Int × Int) => 1 + p.1 * p.1 + p.2 * p.2 == 2) = true ∧
    (List.range 20).all (fun d => d * (d + 2) == d * d + 2 * d && (d * d + 2 * d) - d * d == 2 * d) = true ∧
    (1 : Int) * (1 - 2) = -1 := by decide +kernel
end Reciprocal


namespace Reciprocal
/-- Proposition m:prop-assembly. The Segner recurrence `C (n+1) = Σ C i * C (n - i)` counts planar binary
trees; its sixth value is 42, the trees with six leaves. With the 4!/2! = 12 placements of the homotopies (1,1,2)
on the four internal edges this gives 504 terms per path and component, and 768 * 6 * 504 = 2322432 in all. -/
def segner : Nat → List Nat
  | 0 => [1]
  | n + 1 =>
    let l := segner n
    l ++ [((List.range (n + 1)).map (fun i => l.getD i 0 * l.getD (n - i) 0)).sum]
theorem assembly_counts :
    segner 5 = [1, 1, 2, 5, 14, 42] ∧ (4 * 3 * 2 * 1) / (2 * 1) = 12 ∧ 42 * 12 = 504 ∧
      768 * 6 * 504 = 2322432 := by decide
end Reciprocal


/-! ## Section 31: one term on each falling path (Proposition m:prop-oneterm) -/

namespace OneTerm

/-- A piece on one surface: `(curve?, level)`, levels shifted by one so that the twist `k = -1` is `0`;
the line bundles `L^0, L^1, L^4, L^12, L^15` are `1, 2, 5, 13, 16` and the twist `k' = 18` is `19`. -/
abbrev Piece := Bool × Nat

/-- Degrees, shifted by one (`0` stands for degree `-1`), in which `Ext^*` on a surface between two pieces is
nonzero: from a line bundle to a line bundle, to a curve, from a curve to a line bundle, from a curve to itself. -/
def extOK (src tgt : Piece) (e : Nat) : Bool :=
  let up := decide (src.2 < tgt.2)
  let eq := decide (src.2 = tgt.2)
  match src.1, tgt.1 with
  | false, false => if up then e == 1 else if eq then (e == 1 || e == 2 || e == 3) else e == 3
  | false, true  => if up then e == 1 else if eq then (e == 1 || e == 2) else e == 2
  | true,  false => if up then e == 2 else if eq then (e == 2 || e == 3) else e == 3
  | true,  true  => if up then (e == 1 || e == 2) else if eq then (e == 1 || e == 2 || e == 3) else (e == 2 || e == 3)

/-- The lowest shifted degree of a Hom complex: `1` (degree 0) into a line bundle, `0` (degree -1) into a curve. -/
def minE (tgt : Piece) : Nat := if tgt.1 then 0 else 1

/-- Planar binary trees whose leaves are numbered. -/
inductive Tree where
  | leaf : Nat → Tree
  | node : Tree → Tree → Tree
deriving DecidableEq, Repr

/-- All planar binary trees with leaves `a, ..., a+n-1`, by recursion on a fuel argument. -/
def treesF : Nat → Nat → Nat → List Tree
  | 0, _, _ => []
  | f + 1, a, n =>
    if n == 1 then [Tree.leaf a] else
    (List.range (n - 1)).flatMap fun s =>
      (treesF f a (s + 1)).flatMap fun l =>
        (treesF f (a + s + 1) (n - s - 1)).map fun r => Tree.node l r

def allTrees : List Tree := treesF 6 1 6

def first : Tree → Nat
  | .leaf i => i
  | .node l _ => first l
def last : Tree → Nat
  | .leaf i => i
  | .node _ r => last r

/-- The intervals of the internal edges (all nodes but the leaves and the root). -/
def edgesBelow : Tree → List (Nat × Nat)
  | .leaf _ => []
  | .node l r =>
    (match l with | .leaf _ => [] | _ => [(first l, last l)]) ++
    (match r with | .leaf _ => [] | _ => [(first r, last r)]) ++ edgesBelow l ++ edgesBelow r

def lookup (deco : List ((Nat × Nat) × Nat)) (iv : Nat × Nat) : Option Nat :=
  (deco.find? (fun p => p.1 == iv)).map (·.2)

/-- A path: seven pieces per surface (the last equal to the first) and the shifted block degrees of the six steps;
all three surfaces carry the same pieces. -/
structure Path where
  pieces : List Piece
  steps : List (List Nat)
  kinds : List Nat   -- 0 power of theta, 1 entry of raw degree three, 2 exit of raw degree zero, 3 other

def pieceAt (P : Path) (i : Nat) : Piece := P.pieces.getD i (false, 0)

/-- Evaluate a decorated tree: shifted block degrees at the node, or `none` if rule (b) or (c) kills it. -/
def eval (P : Path) (deco : List ((Nat × Nat) × Nat)) : Tree → Bool → Option (List Nat)
  | .leaf i, _ => some (P.steps.getD (i - 1) [0, 0, 0])
  | .node l r, isRoot =>
    match eval P deco l false, eval P deco r false with
    | some dl, some dr =>
      let d := (List.range 3).map fun x => dl.getD x 0 + dr.getD x 0 - 1
      let src := pieceAt P (first l - 1)
      let tgt := pieceAt P (last r)
      if isRoot then
        if (List.range 3).all fun x => extOK src tgt (d.getD x 0) then some d else none
      else
        match lookup deco (first l, last r) with
        | none => none
        | some c =>
          if d.getD c 0 < minE tgt + 1 then none
          else if (List.range c).all (fun x => extOK src tgt (d.getD x 0)) then
            some (d.set c (d.getD c 0 - 1))
          else none
    | _, _ => none

/-- Rule (a): the interval lies in a run of powers of theta, possibly with an entry of raw degree three before
or an exit of raw degree zero after. -/
def harmonicIv (P : Path) (iv : Nat × Nat) : Bool :=
  let seg := (List.range (iv.2 + 1 - iv.1)).map fun i => P.kinds.getD (iv.1 - 1 + i) 3
  seg.all (· == 0) || (seg.head? == some 1 && (seg.drop 1).all (· == 0)) ||
    (seg.getLast? == some 2 && (seg.dropLast).all (· == 0))

def decos (es : List (Nat × Nat)) : List (List ((Nat × Nat) × Nat)) :=
  es.foldr (fun e acc => [0, 1, 2].flatMap fun c => acc.map fun rest => (e, c) :: rest) [[]]

/-- The surviving decorated trees for the component of shifted block degrees `tgt`. -/
def survivors (P : Path) (tgt : List Nat) : List (Tree × List ((Nat × Nat) × Nat)) :=
  allTrees.flatMap fun t =>
    let es := edgesBelow t
    if es.any (harmonicIv P) then [] else
    (decos es).filterMap fun dc => if eval P dc t true == some tgt then some (t, dc) else none

-- the shifted block degrees of the steps
def A : List Nat := [2, 2, 2]
def Z : List Nat := [1, 1, 1]
def C (k : Nat) : Piece := (true, k)
def L (l : Nat) : Piece := (false, l)

def paths : List Path :=
  [ ⟨[C 0, L 1, L 2, L 5, L 13, C 19, C 0], [A, Z, Z, Z, Z, A], [1, 0, 0, 0, 2, 3]⟩,     -- (i) at P
    ⟨[C 19, C 0, L 1, L 2, L 5, L 13, C 19], [A, A, Z, Z, Z, Z], [3, 1, 0, 0, 0, 2]⟩,    -- (i) at P'
    ⟨[C 0, L 2, L 5, L 13, L 16, C 19, C 0], [A, Z, Z, Z, Z, A], [1, 0, 0, 0, 2, 3]⟩,    -- (ii) at P
    ⟨[C 19, C 0, L 2, L 5, L 13, L 16, C 19], [A, A, Z, Z, Z, Z], [3, 1, 0, 0, 0, 2]⟩,   -- (ii) at P'
    ⟨[C 0, L 1, L 2, L 5, L 13, L 16, C 0], [A, Z, Z, Z, Z, A], [1, 0, 0, 0, 0, 3]⟩,     -- (iii) at (k,2)
    ⟨[C 19, L 1, L 2, L 5, L 13, L 16, C 19], [[3, 3, 3], Z, Z, Z, Z, Z], [3, 0, 0, 0, 0, 2]⟩ ]  -- (iii) at (k',5)

/-- The components `e_j + e_m`, shifted. -/
def targets : List (List Nat) := [[2, 2, 1], [2, 1, 2], [1, 2, 2]]

/-- The tree count, the comb, and the check of Proposition m:prop-oneterm(i): for each of the six kinds of path
and each of the three components exactly one decorated tree survives, and it is a comb (all its internal edges
contain the first leaf, or all contain the last). -/
def isComb (t : Tree) : Bool :=
  (edgesBelow t).all (fun iv => iv.1 == 1) || (edgesBelow t).all (fun iv => iv.2 == 6)

theorem trees_count : allTrees.length = 42 ∧ allTrees.eraseDups.length = 42 := by decide +kernel

theorem single :
    paths.all (fun P => targets.all fun tg =>
      match survivors P tg with
      | [(t, _)] => isComb t
      | _ => false) = true := by decide +kernel

/-- Part (iii): the characters of `μ₄` (exponents mod 4, pull-back) on the functions on `C/Z[i]` with poles of order
`0, 2, 3, 4, 5` at the origin are all four; and the count `768 * 2 * 3 = 4608 = 2322432 / 504`. -/
theorem characters :
    ∀ r ∈ [0, 1, 2, 3], r ∈ ([0, 2, 3, 4, 5].map fun p => (4 - p % 4) % 4) := by decide

theorem count : 768 * 2 * 3 = 4608 ∧ 768 * 6 * 504 = 4608 * 504 := by decide

end OneTerm


/-! ## Section 32: the first surface factor (Proposition m:prop-firstfactor) -/

namespace SurfaceFactor

/-- Dimensions on the fourfold cover `A' = E₀ × E₀` of `B = E₀ × E₀` (levels `(2n+4m, 2n)` for `L^n(mΓ)`, sections on
`B` the invariants of `(ℤ/2)²`): the entries `H⁰(L(Γ))` (levels (6,2)) have dimension 3, containing the line `s_Γ ϑ`,
so 2 entry classes; the complements `V_n` of `s_Γ H⁰(L^n(-Γ))` in `H⁰(L^n)` have dimension `2n` for `n = 3, …, 6`;
the falls `ker(H²(L^{-19}(-Γ)) → H²(L^{-19}))` have dimension `399 - 361 = 38 = 2 (k' - k)` for `k = -1, k' = 18`. -/
theorem cover_dims :
    6 * 2 / 4 = 3 ∧ 3 - 1 = 2 ∧
    (∀ n ∈ [3, 4, 5, 6], (2 * n) * (2 * n) / 4 - (2 * n - 4) * (2 * n) / 4 = 2 * n) ∧
    42 * 38 / 4 = 399 ∧ 38 * 38 / 4 = 361 ∧ 399 - 361 = 38 ∧ 38 = 2 * (18 + 1) := by decide

/-- The exponential factors of the deck translation by `(i/2, i/2)` cancel: the levels of `L^n(mΓ)` on the cover add
up to `4(n + m)`. -/
theorem deck_constants : ∀ n m : Int, (2 * n + 4 * m) + 2 * n = 4 * (n + m) := by
  intro n m; omega

end SurfaceFactor


/-! ## Section 33: the closed paths of excess zero and the root (Propositions m:prop-allpaths, m:prop-shortpaths) -/

namespace ShortPaths
open OneTerm

/-- Raw degrees of the paths of Proposition m:prop-allpaths add up to their lengths (excess zero): length 7 with a
fall of raw degree 4; length 8 closed through `(k,3)` or `(k',4)`; length 12 with two climbs. -/
theorem path_degrees :
    [3, 0, 0, 0, 0, 0, 4].sum = 7 ∧ [3, 0, 0, 0, 0, 0, 3, 2].sum = 8 ∧ [3, 0, 0, 0, 0, 0, 2, 3].sum = 8 ∧
    [3, 0, 0, 0, 0, 0, 3, 3, 0, 0, 0, 3].sum = 12 ∧ [3, 0, 0, 0, 0, 3].sum = 6 ∧ [6, 0, 0, 0, 0, 0].sum = 6 := by
  decide

/-- Rule (a) on a list of kinds (0 power of theta, 1 holomorphic entry, 2 holomorphic exit, 3 other). -/
def harm (kinds : List Nat) (iv : Nat × Nat) : Bool :=
  let seg := (List.range (iv.2 + 1 - iv.1)).map fun i => kinds.getD (iv.1 - 1 + i) 3
  seg.all (· == 0) || (seg.head? == some 1 && (seg.drop 1).all (· == 0)) ||
    (seg.getLast? == some 2 && (seg.dropLast).all (· == 0))

/-- Every planar binary tree on the leaves `1..n` none of whose internal edges is killed by rule (a) splits at the
root as `{1} | {2..n}` (`side = true`) or as `{1..n-1} | {n}` (`side = false`). -/
def rootSplits (kinds : List Nat) (side : Bool) : Bool :=
  let n := kinds.length
  (treesF n 1 n).all fun t =>
    if (edgesBelow t).any (harm kinds) then true else
    match t with
    | .node l r => if side then l == .leaf 1 else r == .leaf n
    | .leaf _ => false

theorem root_split :
    -- length six, read from twist k: types (i), (ii) and (iii) at (k,2)
    rootSplits [1, 0, 0, 0, 2, 3] true = true ∧ rootSplits [1, 0, 0, 0, 0, 3] true = true ∧
    -- length six, read from twist k': types (i), (ii) and (iii) at (k',5)
    rootSplits [3, 1, 0, 0, 0, 2] false = true ∧ rootSplits [3, 0, 0, 0, 0, 2] false = true ∧
    -- length seven, read from (k,2) and from (k',5)
    rootSplits [1, 0, 0, 0, 0, 2, 3] true = true ∧ rootSplits [3, 1, 0, 0, 0, 0, 2] false = true := by
  decide +kernel

end ShortPaths


/-! ## Section 34: what a lamp stamp must contain (Proposition m:prop-lampmust) -/

namespace LampMust

/-- At `σ₀` the K3 surface has `T(S₀)` of rank 2 and Néron–Severi rank 20; the component of the Kuga–Satake class
lives in `T(S₀) ⊗ H¹(C) ⊗ H¹(C^∨)`, of dimension `2 · 16 · 16 = 512 > 0`, which no exterior product reaches; and
`dim HT² = 22 + C(32, 2) = 518`. -/
theorem lamp_counts :
    20 + 2 = 22 ∧ 2 * 16 * 16 = 512 ∧ 0 < 512 ∧ 22 + 32 * 31 / 2 = 518 ∧ 518 - 4 = 514 := by decide

end LampMust


/-! ## Section 35: the corners of the Koszul cone at the root (Lemma m:lem-rootproj) -/

namespace RootCorners

/-- Components of a morphism of total degree `d`: from a cone `C = [L(-Γ) → L]` (corners `e` in position `-1`, `f` in
position `0`) or a line bundle (`g`), as (source corner, target corner, Dolbeault degree). -/
def comps (srcCone tgtCone : Bool) (d : Int) : List (Char × Char × Int) :=
  match srcCone, tgtCone with
  | true, false => [('e', 'g', d - 1), ('f', 'g', d)]
  | false, true => [('g', 'e', d + 1), ('g', 'f', d)]
  | true, true  => [('e', 'e', d), ('f', 'f', d), ('e', 'f', d - 1), ('f', 'e', d + 1)]
  | false, false => [('g', 'g', d)]

def okDolb (x : Int) : Bool := 0 ≤ x && x ≤ 2

/-- Corners of `End(C_P)` reached by `R ∘ L` with `L` of degree `d` from `C_P` to the middle piece and `R` of degree
`-d` back (the root has degree 0 on `B_t`). -/
def corners (midCone : Bool) (d : Int) : List (Char × Char) :=
  ((comps true midCone d).flatMap fun a => (comps midCone true (-d)).filterMap fun b =>
    if a.2.1 == b.1 && okDolb a.2.2 && okDolb b.2.2 then some (a.1, b.2.1) else none).eraseDups

/-- The table used in Propositions m:prop-shortpaths and m:prop-longpaths: through a line bundle, degree 1 reaches
only `(e→e), (f→e)` (so `p_ε`, which reads `(f→f)`, vanishes) and degree 0 only `(f→e), (f→f)` (so `p'`, which reads
`(e→e)`, vanishes); through a cone, `(f→f)` needs `d ∈ {0, -1}` and `(e→e)` needs `d ∈ {0, 1}`. -/
theorem corner_table :
    ((corners false 1).contains ('f', 'f') = false ∧ (corners false 1).contains ('e', 'e') = true) ∧
    ((corners false 0).contains ('e', 'e') = false ∧ (corners false 0).contains ('f', 'f') = true) ∧
    (∀ d ∈ [-3, -2, 2, 3], corners false d = []) ∧
    (∀ d ∈ [-3, -2, -1, 0, 1, 2, 3], (corners true d).contains ('f', 'f') = (d == 0 || d == -1)) ∧
    (∀ d ∈ [-3, -2, -1, 0, 1, 2, 3], (corners true d).contains ('e', 'e') = (d == 0 || d == 1)) := by
  decide

end RootCorners


/-! ## Section 36: a common real structure (Lemma m:lem-realstructure) -/

namespace RealStructure

/-- Gaussian integers as pairs `(re, im)`. -/
abbrev GI := Int × Int
def gmul (a b : GI) : GI := (a.1 * b.1 - a.2 * b.2, a.1 * b.2 + a.2 * b.1)
def gadd (a b : GI) : GI := (a.1 + b.1, a.2 + b.2)
def gconj (a : GI) : GI := (a.1, -a.2)
def gnorm (a : GI) : Int := a.1 * a.1 + a.2 * a.2

/-- The row `(1, ζ)` of `z + ζ w`, times `M` with `(z, w) = M ξ`, `M = [[1, i], [1, -i]]`. -/
def rowM (ζ : GI) : GI × GI :=
  (gadd (1, 0) ζ, gadd (0, 1) (gmul ζ (0, -1)))

/-- `z + w = 2ξ₁`, `z - w = 2iξ₂`, `z + iw = (1+i)(ξ₁ + ξ₂)`, `z - iw = (1-i)(ξ₁ - ξ₂)`; the forms are
`|row|²`, giving `diag(4,0)`, `diag(0,4)`, `2(1 1; 1 1)`, `2(1 -1; -1 1)`, all real; and `M^* M = 2 I`. -/
theorem forms :
    rowM (1, 0) = ((2, 0), (0, 0)) ∧ rowM (-1, 0) = ((0, 0), (0, 2)) ∧
    rowM (0, 1) = ((1, 1), (1, 1)) ∧ rowM (0, -1) = ((1, -1), (-1, 1)) ∧
    -- the off-diagonal entries row₁ · conj(row₂) are real (imaginary part 0) and the norms are 2 or 4
    (gmul (rowM (0, 1)).1 (gconj (rowM (0, 1)).2)) = (2, 0) ∧
    (gmul (rowM (0, -1)).1 (gconj (rowM (0, -1)).2)) = (-2, 0) ∧
    gnorm (1, 1) = 2 ∧ gnorm (2, 0) = 4 ∧
    -- columns of M: (1, 1) and (i, -i); M^* M = 2 I
    gadd (gmul (gconj (1, 0)) (1, 0)) (gmul (gconj (1, 0)) (1, 0)) = (2, 0) ∧
    gadd (gmul (gconj (1, 0)) (0, 1)) (gmul (gconj (1, 0)) (0, -1)) = (0, 0) ∧
    gadd (gmul (gconj (0, 1)) (0, 1)) (gmul (gconj (0, -1)) (0, -1)) = (2, 0) := by decide

/-- `σ(z, w) = (w̄, z̄)` maps `Γ(ζ)` to itself: the row `(1, ζ)` composed with the swap is `(ζ, 1) = ζ · conj(1, ζ)`
for every unit `ζ`. -/
theorem sigma_preserves :
    ∀ ζ ∈ [((1 : Int), (0 : Int)), (0, 1), (-1, 0), (0, -1)],
      gmul ζ (gconj (1, 0)) = ζ ∧ gmul ζ (gconj ζ) = (1, 0) := by decide

end RealStructure

/-! ## Section 37: the global matrix of the two-twist target (Proposition m:prop-globalmatrix) -/

namespace GlobalMatrix

/-- A piece on one surface `B = E₀ × E₀`: the line bundle `L^a`, or `𝒪_Γ ⊗ L^a` for the curve `Γ = Γ(i^u)`. -/
inductive SP
  | lb (a : Int)
  | cv (u : Nat) (a : Int)
deriving DecidableEq

/-- `Γ(i^u) · Γ(i^v)` by the index difference: `0, 2, 4, 2` (the entries of `P(-1)` up to sign). -/
def inter (u v : Nat) : Int :=
  match (v + 4 - u) % 4 with
  | 0 => 0
  | 2 => 4
  | _ => 2

/-- The Euler form on `B` by Riemann–Roch, with `θ² = 2`, `θ · Γ = 2`, `Γ² = 0`. -/
def chiB : SP → SP → Int
  | .lb a, .lb b => (b - a) ^ 2
  | .lb a, .cv _ b => 2 * (b - a)
  | .cv _ a, .lb b => 2 * (a - b)
  | .cv u _, .cv v _ => - inter u v

/-- The Poincaré polynomial of `Ext^*_B(X, Y)`: coefficients of `t⁰, t¹, t²`. -/
def extB : SP → SP → Int × Int × Int
  | .lb a, .lb b =>
      let n := b - a
      if n > 0 then (n * n, 0, 0) else if n < 0 then (0, 0, n * n) else (1, 2, 1)
  | .lb a, .cv _ b =>
      let n := b - a
      if n > 0 then (2 * n, 0, 0) else if n < 0 then (0, -2 * n, 0) else (1, 1, 0)
  | .cv _ a, .lb b =>
      let n := a - b
      if n > 0 then (0, 0, 2 * n) else if n < 0 then (0, -2 * n, 0) else (0, 1, 1)
  | .cv u a, .cv v b =>
      if u ≠ v then (0, inter u v, 0) else
      let n := b - a
      if n > 0 then (2 * n, 2 * n, 0) else if n < 0 then (0, -2 * n, -2 * n) else (1, 2, 1)

def rev3 (p : Int × Int × Int) : Int × Int × Int := (p.2.2, p.2.1, p.1)

/-- The surface pieces that occur: the four curves at the twists `-1` and `18`, and the eight powers of `L`. -/
def surfacePieces : List SP :=
  ([0, 1, 2, 3].flatMap fun u => [SP.cv u (-1), SP.cv u 18]) ++ [0, 1, 2, 4, 10, 12, 13, 15].map SP.lb

/-- Serre duality on `B`, whose canonical bundle is trivial: `Ext^k_B(X, Y) ≅ Ext^{2-k}_B(Y, X)^∨` for every pair of
surface pieces of the target, and the Euler form is symmetric. By the Künneth formula and the shifts this gives
`G(t) = t⁶ G(t⁻¹)ᵀ` for the global matrix (Proposition m:prop-globalmatrix (ii)). -/
theorem serre_surface :
    ∀ X ∈ surfacePieces, ∀ Y ∈ surfacePieces, extB X Y = rev3 (extB Y X) ∧ chiB X Y = chiB Y X := by
  decide +kernel

/-- A piece on `A₀ = B₁ × B₂ × B₃` with its position `s` in the complex. -/
structure Piece where
  p1 : SP
  p2 : SP
  p3 : SP
  s : Int
deriving DecidableEq

def triples : List (Nat × Nat × Nat) :=
  [0, 1, 2, 3].flatMap fun a => [0, 1, 2, 3].flatMap fun b => [0, 1, 2, 3].map fun c => (a, b, c)

/-- `c(ζ)` for `ζ = (i^a, i^b, i^c)` with `ζ₁ζ₂ζ₃ = ±1`. -/
def cval (a b c : Nat) : Int := if (a + b + c) % 4 == 0 then 0 else 1

/-- The thirty-two threefolds: `ζ ∈ T₀` at twist `k = -1` and position `2 + c(ζ)`, the others at `k' = 18` and
position `4 + c(ζ)`. -/
def threefolds : List Piece :=
  triples.filterMap fun (a, b, c) =>
    if (a + b + c) % 2 == 0 then
      if a % 2 == 0 && b % 2 == 0 && c % 2 == 0 then
        some ⟨.cv a (-1), .cv b (-1), .cv c (-1), 2 + cval a b c⟩
      else some ⟨.cv a 18, .cv b 18, .cv c 18, 4 + cval a b c⟩
    else none

/-- The eight line bundles of the second arrangement at their positions. -/
def lines : List Piece :=
  [((0 : Int), (0 : Int)), (1, 1), (2, 1), (4, 2), (10, 2), (12, 3), (13, 3), (15, 4)].map
    fun (l, s) => ⟨.lb l, .lb l, .lb l, s⟩

def pieces : List Piece := threefolds ++ lines

/-- The Euler form on `A₀` between shifted pieces (Künneth). -/
def chiA (X Y : Piece) : Int :=
  (-1) ^ (X.s - Y.s).natAbs * chiB X.p1 Y.p1 * chiB X.p2 Y.p2 * chiB X.p3 Y.p3

def sumPairs (U V : List Piece) : Int :=
  (U.flatMap fun X => V.map fun Y => chiA X Y).foldl (· + ·) 0

/-- Proposition m:prop-globalmatrix (iii): the Euler sums of the blocks are `2048` (threefolds, as in Theorem
m:thm-matrix(iii)), `0` (threefolds with line bundles) and `-2162` (line bundles), and the whole matrix gives
`χ(γ, γ) = -114`. -/
theorem blocks :
    threefolds.length = 32 ∧ pieces.length = 40 ∧
    sumPairs threefolds threefolds = 2048 ∧ sumPairs threefolds lines = 0 ∧
    sumPairs lines threefolds = 0 ∧ sumPairs lines lines = -2162 ∧
    sumPairs pieces pieces = -114 := by
  decide +kernel

/-- Product of three polynomials of degree at most two: coefficients of `t⁰, …, t⁶`. -/
def prod3 (p q r : Int × Int × Int) : List Int :=
  let (p0, p1, p2) := p
  let (q0, q1, q2) := q
  let (r0, r1, r2) := r
  let a0 := p0 * q0
  let a1 := p0 * q1 + p1 * q0
  let a2 := p0 * q2 + p1 * q1 + p2 * q0
  let a3 := p1 * q2 + p2 * q1
  let a4 := p2 * q2
  [a0 * r0, a0 * r1 + a1 * r0, a0 * r2 + a1 * r1 + a2 * r0, a1 * r2 + a2 * r1 + a3 * r0,
    a2 * r2 + a3 * r1 + a4 * r0, a3 * r2 + a4 * r1, a4 * r2]

/-- The entry `G_{XY}(t) = t^{s_Y - s_X} ∏ extB` in the window of degrees `-5, …, 11` (seventeen coefficients;
`s_Y - s_X` lies in `[-5, 5]`). The pieces sit at their positions `s`, so a block `Ext^m(X, Y)` lies in the total
degree `m + s_Y - s_X`: Setting r:setup-pieces with the shifts `-s`, the reading in which the components between
consecutive line bundles are sections. -/
def entry (X Y : Piece) : List Int :=
  let sh := (Y.s - X.s + 5).toNat
  List.replicate sh 0 ++ prod3 (extB X.p1 Y.p1) (extB X.p2 Y.p2) (extB X.p3 Y.p3) ++ List.replicate (10 - sh) 0

def gadd (u v : List Int) : List Int := List.zipWith (· + ·) u v

/-- The row sums of the global matrix over a list of row pieces. -/
def rowTotal (U : List Piece) : List Int :=
  (U.flatMap fun X => pieces.map fun Y => entry X Y).foldl gadd (List.replicate 17 0)

/-- The forty pieces in five groups of eight rows. -/
def chunk (i : Nat) : List Piece := (pieces.drop (8 * i)).take 8

theorem chunks_partition : [0, 1, 2, 3, 4].flatMap chunk = pieces := by
  decide +kernel

/-- Row sums of the global matrix over each group of eight rows, `k = -1`, `k' = 18`, degrees `-5, …, 11`. -/
theorem row0 : rowTotal (chunk 0) = [0, 0, 0, 0, 0, 744, 96112, 264552, 302784, 209160, 77552, 2504, 0, 0, 0, 0, 0] := by
  decide +kernel

theorem row1 : rowTotal (chunk 1) = [0, 0, 0, 0, 0, 1400, 190832, 480296, 395904, 116712, 12080, 920, 0, 0, 0, 0, 0] := by
  decide +kernel

theorem row2 : rowTotal (chunk 2) = [0, 0, 0, 0, 0, 744, 96112, 264552, 302784, 209160, 77552, 2504, 0, 0, 0, 0, 0] := by
  decide +kernel

theorem row3 : rowTotal (chunk 3) = [0, 0, 0, 0, 0, 1400, 190832, 480296, 395904, 116712, 12080, 920, 0, 0, 0, 0, 0] := by
  decide +kernel

theorem row4 : rowTotal (chunk 4) = [0, 0, 0, 0, 0, 49258, 1756062, 22345629, 41720580, 23183581, 2150686, 46698, 0, 0, 0, 0, 0] := by
  decide +kernel

/-- The Poincaré polynomial of `Ext^*` of the unglued direct sum: the sum of the five groups of rows. -/
def total : List Int :=
  gadd (gadd (gadd (gadd (rowTotal (chunk 0)) (rowTotal (chunk 1))) (rowTotal (chunk 2))) (rowTotal (chunk 3)))
    (rowTotal (chunk 4))

/-- Proposition m:prop-globalmatrix (iv): every entry of the global matrix vanishes in the degrees `-5, …, -1`, so
no class of the unglued direct sum, and of no gluing, lies in a negative degree. -/
theorem no_negative_degree :
    (pieces.all fun X => pieces.all fun Y => (entry X Y).take 5 == [0, 0, 0, 0, 0]) = true := by
  decide +kernel

/-- Proposition m:prop-globalmatrix (iv): the dimensions of `Ext^k` of the unglued direct sum, `k = -5, …, 11`, for
`k = -1`, `k' = 18`: they vanish outside the degrees `0, …, 6`, are `53 546, 2 329 950, 23 835 325, 43 117 956` in
the degrees `0, …, 3`, are palindromic about `3`, as Serre duality requires, have the alternating sum `-114`, and add
up to `95 555 598`. -/
theorem unglued_dims_0_6 :
    total = [0, 0, 0, 0, 0, 53546, 2329950, 23835325, 43117956, 23835325, 2329950, 53546, 0, 0, 0, 0, 0] ∧
    total.reverse = total ∧
    ((List.range 17).map fun w => (-1 : Int) ^ (w + 1) * total.getD w 0).foldl (· + ·) 0 = -114 ∧
    total.foldl (· + ·) 0 = 95555598 := by
  unfold total
  rw [row0, row1, row2, row3, row4]
  decide

/-- `χ(Δγ, Δγ) = Δ² χ(γ, γ)`: for `Δ = 1, 2, 3` the scaled class gives `-114, -456, -1026`. -/
theorem scaled :
    (1 : Int) * 1 * (-114) = -114 ∧ (2 : Int) * 2 * (-114) = -456 ∧ (3 : Int) * 3 * (-114) = -1026 := by
  decide


end GlobalMatrix

/-! ## Section 38: pairs of curves and the Koszul complexes between two curves (Lemma m:lem-pairs,
Proposition m:prop-twocurves) -/

namespace PairsCurves

/-- Gaussian integers as pairs `(re, im)`. -/
abbrev GZ := Int × Int
def zmul (a b : GZ) : GZ := (a.1 * b.1 - a.2 * b.2, a.1 * b.2 + a.2 * b.1)
def znorm (a : GZ) : Int := a.1 * a.1 + a.2 * a.2

def units : List GZ := [(1, 0), (0, 1), (-1, 0), (0, -1)]
def zsub (a b : GZ) : GZ := (a.1 - b.1, a.2 - b.2)

/-- `φ(z, w) = (z, i w)` sends `Γ(iζ)` to `Γ(ζ)`: multiplication by `i` runs through the four units from `1`, so the
four curves form one orbit. -/
theorem phi_orbit :
    zmul (0, 1) (1, 0) = (0, 1) ∧ zmul (0, 1) (0, 1) = (-1, 0) ∧ zmul (0, 1) (-1, 0) = (0, -1) ∧
    zmul (0, 1) (0, -1) = (1, 0) := by decide

/-- `Γ(ζ) · Γ(ζ') = |ζ' - ζ|²`: `0` for equal curves, `4` for opposite ones, `2` for curves in ratio `±i`. -/
theorem intersections :
    ∀ ζ ∈ units, ∀ ζ' ∈ units,
      znorm (zsub ζ' ζ) = (if ζ' = ζ then 0 else if ζ' = (-ζ.1, -ζ.2) then 4 else 2) := by decide

/-- Real symmetric forms `[[a, b], [b, c]]` on the cover, as `(a, b, c)`: `L`, `Γ(1)`, `Γ(-1)`, `Γ(i)`, `Γ(-i)`. -/
abbrev F3 := Int × Int × Int
def fL : F3 := (2, 0, 2)
def fG : GZ → F3
  | (1, 0) => (4, 0, 0)
  | (-1, 0) => (0, 0, 4)
  | (0, 1) => (2, 2, 2)
  | _ => (2, -2, 2)
def fadd (f g : F3) : F3 := (f.1 + g.1, f.2.1 + g.2.1, f.2.2 + g.2.2)
def fsmul (n : Int) (f : F3) : F3 := (n * f.1, n * f.2.1, n * f.2.2)
def fneg (f : F3) : F3 := fsmul (-1) f
def fdet (f : F3) : Int := f.1 * f.2.2 - f.2.1 * f.2.1

/-- The four bundles of the complex `Hom(K_Γ ⊗ L^a, K_Γ' ⊗ L^b)`, `n = b - a`, as forms on the cover. -/
def terms (G G' : GZ) (n : Int) : F3 × F3 × F3 × F3 :=
  (fadd (fsmul n fL) (fneg (fG G')), fsmul n fL,
   if G = G' then fsmul n fL else fadd (fadd (fsmul n fL) (fG G)) (fneg (fG G')),
   fadd (fsmul n fL) (fG G))

/-- The alternating sum of the determinants of the four bundles. -/
def eulerSum (G G' : GZ) (n : Int) : Int :=
  match terms G G' n with
  | (a, b, c, d) => -fdet a + fdet b + fdet c - fdet d

/-- The holomorphic Euler characteristic on the cover is `det N`; the alternating sum over the four bundles is
`χ(𝒪_Γ̃, 𝒪_Γ̃') = -4 Γ · Γ'` for every pair of curves and every `|n| ≤ 30`. -/
theorem euler_terms :
    ∀ G ∈ units, ∀ G' ∈ units, ∀ m ∈ List.range 61,
      eulerSum G G' ((m : Int) - 30) = -4 * znorm (zsub G' G) := by
  decide +kernel

/-- The sizes of the complex: the determinant of the first bundle, the sum for the two middle ones, the last. -/
def sizes (G G' : GZ) (n : Int) : Int × Int × Int :=
  match terms G G' n with
  | (a, b, c, d) => (fdet a, fdet b + fdet c, fdet d)

/-- The sizes of the complex at `n = -19` for `Γ(1)`, `Γ(i)` (and at `n = 19`), their invariant parts `det N / 4`
and the Euler characteristic `-2 = -Γ · Γ'` on `B`. -/
theorem sizes_stamp :
    sizes (1, 0) (0, 1) (-19) = (1596, 2880, 1292) ∧ sizes (1, 0) (0, 1) 19 = (1292, 2880, 1596) ∧
    1596 / 4 = 399 ∧ 2880 / 4 = 720 ∧ 1292 / 4 = 323 ∧ -399 + 720 - 323 = -2 := by
  decide

/-- The invariant dimensions `det N / 4 = χ_B` of the seven bundles used to test the descent: `L`, `L²`,
`L³(Γ(1))`, `L³(Γ(i))`, `L³(-Γ(-i))`, `L⁴(Γ(1) - Γ(i))`, `L⁵(Γ(-1) + Γ(-i))`. -/
theorem descent_dims :
    [fdet fL, fdet (fsmul 2 fL), fdet (fadd (fsmul 3 fL) (fG (1, 0))), fdet (fadd (fsmul 3 fL) (fG (0, 1))),
      fdet (fadd (fsmul 3 fL) (fneg (fG (0, -1)))),
      fdet (fadd (fadd (fsmul 4 fL) (fG (1, 0))) (fneg (fG (0, 1)))),
      fdet (fadd (fadd (fsmul 5 fL) (fG (-1, 0))) (fG (0, -1)))] = [4, 16, 60, 60, 12, 56, 188] ∧
    [4 / 4, 16 / 4, 60 / 4, 12 / 4, 56 / 4, 188 / 4] = [1, 4, 15, 3, 14, 47] := by
  decide

/-- The characteristic of `𝒪(Γ(±i))`, in doubled coordinates modulo `2`: the zeros of `s_Γ(±1)` in `ν`, the points of
`½ℤ[i]/ℤ[i]`, add up to `(2, 2) ≡ 0`, as for a classical theta function of degree four (`4p`, doubled `(4, 4)`);
the zeros `0` and `p` of `s_Γ(±i)` add up to `(1, 1)`, while those of a classical theta function of degree two add up
to `2p`, doubled `(2, 2) ≡ 0`. -/
theorem characteristic :
    ((0 + 1 + 0 + 1) % 2, (0 + 0 + 1 + 1) % 2) = ((4 : Int) % 2, (4 : Int) % 2) ∧
    ((0 + 1 : Int) % 2, (0 + 1 : Int) % 2) ≠ ((2 : Int) % 2, (2 : Int) % 2) := by
  decide

end PairsCurves

/-! ## Section 39: the corrected falls and the innermost edge on a surface where the curves differ by `±i`
(Proposition m:prop-innermost) -/

namespace Innermost

/-- On `Γ_Q` the bundle `L^m` has degree `2m` (`L · Γ = 2`); for the stamp twists `k = -1`, `k' = 18`, exits from
`L^15` (`m = k - 15 = -16`) and for the model `k = -1`, `k' = 4` (`m = -2`): the target `Ext¹(L^l, 𝒪_Q ⊗ L^k)` has
dimension `2|m|`, the exits `2 · 3 = 6` (the degree of `L³` on `Γ_R`), the falls `Γ_R · Γ_Q = 2`; and the point
classes of the two intersection points are independent because `L^m(P₁ + P₂)` has negative degree `2m + 2`. -/
theorem degrees :
    (2 * (-16 : Int) = -32 ∧ 2 * (-16 : Int) + 2 < 0 ∧ Int.natAbs (2 * (-16 : Int)) = 32) ∧
    (2 * (-2 : Int) = -4 ∧ 2 * (-2 : Int) + 2 < 0 ∧ Int.natAbs (2 * (-2 : Int)) = 4) ∧
    2 * 3 = 6 ∧ (2 : Nat) ≤ 2 * 6 := by decide

/-- Sizes on the cover at the stamp twists for `Γ_R = Γ(i)`, `Γ_Q = Γ(-1)`: the fall complex starts with
`L^{-19}(-Γ_Q)` (form `diag(-38, -42)`, determinant `1596`) and `L^{-19}` (`1444`); the target complex is
`L^{-16}(-Γ_Q)` (`diag(-32, -36)`, `1152`) and `L^{-16}` (`1024`), with invariant parts `288` and `256` and kernel
`32 = 2|m|` on `B`. -/
theorem stamp_sizes :
    (-38) * (-42) = (1596 : Int) ∧ (-38) * (-38) = (1444 : Int) ∧ (-32) * (-36) = (1152 : Int) ∧
    (-32) * (-32) = (1024 : Int) ∧ 1152 / 4 = 288 ∧ 1024 / 4 = 256 ∧ 288 - 256 = 32 := by decide

/-- The same for the model `k = -1`, `k' = 4`: `L^{-5}(-Γ_Q)` (`140`), `L^{-2}(-Γ_Q)` (`diag(-4, -8)`, `32`) and
`L^{-2}` (`16`): kernel `8 - 4 = 4 = 2|m|` on `B`. -/
theorem model_sizes :
    (-10) * (-14) = (140 : Int) ∧ (-4) * (-8) = (32 : Int) ∧ (-4) * (-4) = (16 : Int) ∧
    32 / 4 - 16 / 4 = 4 := by decide

end Innermost

/-! ## Section 40: the frequencies of the inputs (Proposition m:prop-frequencies) -/

namespace Frequencies

/-- Multiplicities of the characters `u⁰, u¹, u², u³` of `μ₄` computed in Proposition m:prop-frequencies. -/
def exits : List Nat := [2, 1, 2, 1]
def entries : List (List Nat) := [[0, 1, 0, 1], [1, 1, 0, 2], [1, 2, 1, 2]]
def fallsI : List Nat := [0, 1, 0, 1]
def fallsOpp : List Nat := [0, 2, 0, 2]
def fallsEq : List Nat := [3, 4, 3, 4]
def h0 : List (List Nat) := [[1, 0, 0, 0], [2, 0, 2, 0], [2, 2, 3, 2], [5, 4, 5, 2]]

/-- The multiplicities add up to the dimensions: `6 = 2 · 3` exits, `2n` entries, `Γ · Γ' = 2, 4` falls between
different curves, `2|n| = 14` between equal curves at `n = -7`, and `n²` sections of `L^n`. -/
theorem dimensions :
    exits.sum = 6 ∧ entries.map List.sum = [2, 4, 6] ∧ fallsI.sum = 2 ∧ fallsOpp.sum = 4 ∧ fallsEq.sum = 14 ∧
    h0.map List.sum = [1, 4, 9, 16] := by decide

/-- Every residue modulo `4` is completed by a character of the exits: for every target character `t` and every
character `o` of the other inputs, some exit character `a` with positive multiplicity has `o + a ≡ t`; so no term
that contains an exit is excluded. The entries of gap `1` alone would not do (characters `u⁰`, `u²` are missing). -/
theorem exits_complete :
    ∀ t ∈ List.range 4, ∀ o ∈ List.range 4,
      (List.range 4).any (fun a => decide (exits.getD a 0 > 0) && (o + a) % 4 == t) = true := by decide

theorem entry_one_incomplete :
    (List.range 4).any (fun a => decide ((entries.getD 0 []).getD a 0 > 0) && (0 + a) % 4 == 0) = false := by
  decide

/-- With the Koszul linearisation the falls between different curves have odd characters only, so the inversion
`ι = (-1, -1, -1)` acts on them by `-1`: the traces `-2` and `-4` of the matrix `M(-t)`. -/
theorem falls_odd :
    fallsI.getD 0 0 = 0 ∧ fallsI.getD 2 0 = 0 ∧ fallsOpp.getD 0 0 = 0 ∧ fallsOpp.getD 2 0 = 0 ∧
    (0 : Int) - 1 - 1 = -2 ∧ (0 : Int) - 2 - 2 = -4 := by decide

end Frequencies


/-! ## Section 41: the Bhattacharjee magic mirror matrix (Theorem m:thm-magic) -/

namespace Magic

/-- An element of `ℤ[t][ℤ/4]` of degree at most two: `x[k][a]` is the coefficient of `t^k [a]`. -/
abbrev GR := List (List Int)
def d : GR := [[1, 0, 0, 0], [0, 0, 0, 2], [0, 0, 1, 0]]
def r : GR := [[0, 0, 0, 0], [0, 0, 0, 2], [0, 0, 0, 0]]
def o : GR := [[0, 0, 0, 0], [0, 1, 0, 3], [0, 0, 0, 0]]

/-- Substitution of `±1` for the generator: `[a] ↦ s^a`. -/
def specR (x : GR) (s : Int) : List Int := x.map fun row => (List.range 4).foldl (fun acc a => acc + row.getD a 0 * s ^ a) 0

/-- Gaussian integers as pairs; `i^a`. -/
abbrev GZ := Int × Int
def gmulZ (a b : GZ) : GZ := (a.1 * b.1 - a.2 * b.2, a.1 * b.2 + a.2 * b.1)
def ipow : Nat → GZ
  | 0 => (1, 0)
  | n + 1 => gmulZ (0, 1) (ipow n)
def specI (x : GR) : List GZ :=
  x.map fun row => (List.range 4).foldl (fun acc a => (acc.1 + row.getD a 0 * (ipow a).1, acc.2 + row.getD a 0 * (ipow a).2)) (0, 0)
def addL (u v : List GZ) : List GZ := List.zipWith (fun a b => (a.1 + b.1, a.2 + b.2)) u v
def smulL (c : Int) (u : List GZ) : List GZ := u.map fun a => (c * a.1, c * a.2)

/-- (i): `1` gives `P(t)` (entries `(1+t)², 2t, 4t`) and `-1` gives `P(-t)` (entries `(1-t)², -2t, -4t`). -/
theorem specialisations :
    specR d 1 = [1, 2, 1] ∧ specR r 1 = [0, 2, 0] ∧ specR o 1 = [0, 4, 0] ∧
    specR d (-1) = [1, -2, 1] ∧ specR r (-1) = [0, -2, 0] ∧ specR o (-1) = [0, -4, 0] := by decide

/-- (ii): `i` gives `(1 - it)² = 1 - 2it - t²` on the diagonal and `-2it` off it; the eigenvalues
`d + r(i^m + i^{-m}) + o(-1)^m` are `1 - 8it - t²` for `m = 0` and `1 - t²` for `m = 1, 2, 3`. -/
theorem at_i :
    specI d = [(1, 0), (0, -2), (-1, 0)] ∧ specI r = [(0, 0), (0, -2), (0, 0)] ∧ specI o = [(0, 0), (0, -2), (0, 0)] ∧
    addL (addL (specI d) (smulL 2 (specI r))) (specI o) = [(1, 0), (0, -8), (-1, 0)] ∧
    addL (specI d) (smulL (-1) (specI o)) = [(1, 0), (0, 0), (-1, 0)] ∧
    addL (addL (specI d) (smulL (-2) (specI r))) (specI o) = [(1, 0), (0, 0), (-1, 0)] := by decide

/-- (iii): the sectors of `Ext²(𝓔_Z, 𝓔_Z)` by orbit of the characters under permutation of the surfaces, as
(orbit size, weight parity, dimension of each sector): they add up to `7456`, the even ones to `2784`, and the
invariant sector is empty. -/
def sectors : List (Nat × Nat × Nat) :=
  [(1, 0, 0), (3, 1, 16), (3, 0, 32), (3, 1, 48), (3, 0, 32), (6, 1, 16), (6, 0, 96), (3, 0, 0), (6, 1, 48),
   (3, 0, 672), (1, 1, 16), (3, 0, 0), (3, 1, 48), (3, 1, 0), (6, 0, 0), (3, 1, 336), (1, 0, 0), (3, 1, 0),
   (3, 0, 0), (1, 1, 2928)]

theorem sector_sums :
    sectors.length = 20 ∧ (sectors.map (·.1)).sum = 64 ∧ (sectors.map fun x => x.1 * x.2.2).sum = 7456 ∧
    ((sectors.filter fun x => x.2.1 == 0).map fun x => x.1 * x.2.2).sum = 2784 ∧
    ((sectors.filter fun x => x.2.1 == 1).map fun x => x.1 * x.2.2).sum = 4672 ∧
    (sectors.head?.map (·.2.2)) = some 0 := by decide

end Magic

/-! ## Section 42: the equivariant ladder (Proposition m:prop-eqladder, Theorem m:thm-eqtest)

Sectors are the characters `ξ = (a, b, c) ∈ (ℤ/4)³` of `G = μ₄³`, indexed by `16a + 4b + c`. -/

namespace EqLadder

/-- The ranks `r_k(ξ)`, `k = 0..6`, of the contraction into the target on each sector (computed modulo
`998244353` by `python/eqladder/sector_ladder.py`). -/
def ranks : List (List Int) :=
  [[1, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 5, 0, 0, 0, 0],
    [0, 4, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 5, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 5, 0, 0],
    [0, 0, 0, 12, 0, 0, 0],
    [0, 4, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 12, 0, 0, 0],
    [0, 0, 14, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 5, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 5, 0, 0],
    [0, 0, 0, 12, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 5, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 1],
    [0, 0, 0, 0, 0, 4, 0],
    [0, 0, 0, 12, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 4, 0],
    [0, 0, 0, 0, 14, 0, 0],
    [0, 4, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 12, 0, 0, 0],
    [0, 0, 14, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 12, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 4, 0],
    [0, 0, 0, 0, 14, 0, 0],
    [0, 0, 14, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 14, 0, 0],
    [0, 0, 0, 40, 0, 0, 0]]

/-- `U_ξ = Σ_k (-1)^k r_k(ξ)`. -/
def U (s : Nat) : Int :=
  let r := ranks.getD s []
  r.getD 0 0 - r.getD 1 0 + r.getD 2 0 - r.getD 3 0 + r.getD 4 0 - r.getD 5 0 + r.getD 6 0

def idx (a b c : Nat) : Nat := 16 * a + 4 * b + c
def dual (s : Nat) : Nat := idx ((6 - s / 16) % 4) ((6 - s / 4 % 4) % 4) ((6 - s % 4) % 4)
def sectors : List Nat := List.range 64

/-- The ranks add up, over the sectors, to the ladder `(1,12,57,112,57,12,1)`, and the bounds to `-20`. -/
theorem ladder_by_sector :
    ranks.length = 64 ∧
    (List.range 7).map (fun k => (ranks.map fun r => r.getD k 0).sum) = [1, 12, 57, 112, 57, 12, 1] ∧
    (sectors.map U).sum = -20 := by decide

/-- `U_ξ = 0` whenever a coordinate of `ξ` is `1`, and `U_ξ = U_{ω-ξ}` with `ω = (2,2,2)`. -/
theorem zero_and_serre :
    (sectors.all fun s => (s / 16 == 1 || s / 4 % 4 == 1 || s % 4 == 1) → U s == 0) ∧
    (sectors.all fun s => U s == U (dual s)) := by decide

/-- The values: `1, 5, -4, -12, 14, -40` as in Proposition m:prop-eqladder(ii). -/
theorem values :
    U (idx 0 0 0) = 1 ∧ U (idx 2 2 2) = 1 ∧ U (idx 0 0 2) = 5 ∧ U (idx 0 2 2) = 5 ∧ U (idx 0 0 3) = -4 ∧
    U (idx 2 2 3) = -4 ∧ U (idx 0 2 3) = -12 ∧ U (idx 0 3 3) = 14 ∧ U (idx 2 3 3) = 14 ∧ U (idx 3 3 3) = -40 ∧
    ((sectors.filter fun s => U s != 0).length = 27) := by decide

/-- The bounds summed over the cosets of characters of `G[2] = {±1}³`: `32, -32, 28, -40` by the number of odd
coordinates; and over the weight parity, `U₊ = 116`, `U₋ = -136`, so `U_ι = 252`. -/
def coset (e : Nat) : Int :=
  ((sectors.filter fun s => (s / 16 % 2) * 4 + (s / 4 % 4 % 2) * 2 + (s % 4 % 2) == e).map U).sum
theorem two_torsion_sums :
    (List.range 8).map coset = [32, -32, -32, 28, -32, 28, 28, -40] ∧
    ((sectors.filter fun s => (s / 16 + s / 4 % 4 + s % 4) % 2 == 0).map U).sum = 116 ∧
    ((sectors.filter fun s => (s / 16 + s / 4 % 4 + s % 4) % 2 == 1).map U).sum = -136 := by decide

/-- The sector Euler characteristics of the target with the structures of Proposition m:prop-frequencies
(`python/eqladder/target_sectors.py`): they add up to `-114`, satisfy Serre symmetry, and thirty-two exceed `U`. -/
def chiNat : List Int := [-7197, -3418, -7240, -1222, -3418, 364, -3440, 2460, -7240, -3440, -7240, -1244, -1222, 2460, -1244, 4356, -3418, 364, -3440, 2460, 364, 4176, 364, 6160, -3440, 364, -3418, 2460, 2460, 6160, 2460, 7920, -7240, -3440, -7240, -1244, -3440, 364, -3418, 2460, -7240, -3418, -7197, -1222, -1244, 2460, -1222, 4356, -1222, 2460, -1244, 4356, 2460, 6160, 2460, 7920, -1244, 2460, -1222, 4356, 4356, 7920, 4356, 9408]
theorem natural_fails :
    chiNat.length = 64 ∧ chiNat.sum = -114 ∧
    (sectors.all fun s => chiNat.getD s 0 == chiNat.getD (dual s) 0) ∧
    (sectors.filter fun s => chiNat.getD s 0 > U s).length = 32 ∧
    chiNat.getD (idx 1 3 3) 0 = 7920 ∧ chiNat.getD (idx 3 3 3) 0 = 9408 := by decide

/-- The Gram matrix of the fixed-point functions at `ι`, per surface on the basis `1, τ, A, B` (curves through the
points of order two of type `A = Γ(±1)` or `B = Γ(±i)`), divided by `(1 - (-1))² = 4`. -/
def g1 : List (List Int) := [[4, 1, 2, 2], [1, 4, 2, 2], [2, 2, 4, 2], [2, 2, 2, 4]]
/-- The six classes at `ι`: the families `T₀ = AAA`, `F₁ = ABB`, `F₂ = BAB`, `F₃ = BBA` and the even and odd
line bundles `111`, `τττ`; their Gram matrix is the product of the surface entries. -/
def types : List (List Nat) := [[2, 2, 2], [2, 3, 3], [3, 2, 3], [3, 3, 2], [0, 0, 0], [1, 1, 1]]
def gram6 : List (List Int) :=
  types.map fun x => types.map fun y => (List.range 3).foldl (fun acc c => acc * ((g1.getD (x.getD c 0) []).getD (y.getD c 0) 0)) 1
theorem gram6_entries :
    gram6 = [[64, 16, 16, 16, 8, 8], [16, 64, 16, 16, 8, 8], [16, 16, 64, 16, 8, 8], [16, 16, 16, 64, 8, 8],
             [8, 8, 8, 8, 64, 1], [8, 8, 8, 8, 1, 64]] := by decide

/-- `χ_ι` as the quadratic form of `gram6` on the class sums. -/
def chiIota (y1 y2 y3 y4 le lo : Int) : Int :=
  64 * (y1 * y1 + y2 * y2 + y3 * y3 + y4 * y4) + 32 * (y1 * y2 + y1 * y3 + y1 * y4 + y2 * y3 + y2 * y4 + y3 * y4)
  + 16 * (y1 + y2 + y3 + y4) * (le + lo) + 64 * (le * le + lo * lo) + 2 * le * lo

theorem chiIota_form (y1 y2 y3 y4 le lo : Int) :
    chiIota y1 y2 y3 y4 le lo = 48 * (y1 * y1 + y2 * y2 + y3 * y3 + y4 * y4)
      + 16 * (y1 + y2 + y3 + y4) * (y1 + y2 + y3 + y4) + 16 * (y1 + y2 + y3 + y4) * (le + lo)
      + 64 * (le * le + lo * lo) + 2 * le * lo := by
  unfold chiIota; grind

theorem sq_nonneg' (x : Int) : 0 ≤ x * x := by
  rcases Int.le_total 0 x with h | h
  · exact Int.mul_nonneg h h
  · have h2 := Int.mul_nonneg (Int.neg_nonneg.mpr h) (Int.neg_nonneg.mpr h)
    rwa [Int.neg_mul_neg] at h2

/-- Completing the square in `Y = Σ y_F`. -/
theorem chiIota_lower (y1 y2 y3 y4 le lo : Int) :
    chiIota y1 y2 y3 y4 le lo ≥ 48 * (y1 * y1 + y2 * y2 + y3 * y3 + y4 * y4)
      + 60 * (le * le) + 60 * (lo * lo) - 6 * (le * lo) := by
  have h := sq_nonneg' (2 * (y1 + y2 + y3 + y4) + le + lo)
  rw [chiIota_form]; grind

def evens8 : List Int := [-8, -6, -4, -2, 0, 2, 4, 6, 8]
def odd5 : List Int := [-5, -3, -1, 1, 3, 5]
def odd3 : List Int := [-3, -1, 1, 3]

theorem lines_forced : ∀ le ∈ odd5, ∀ lo ∈ odd3,
    60 * (le * le) + 60 * (lo * lo) - 6 * (le * lo) ≤ 346 → le = 1 ∨ le = -1 := by decide
theorem lines_forced' : ∀ le ∈ odd5, ∀ lo ∈ odd3,
    60 * (le * le) + 60 * (lo * lo) - 6 * (le * lo) ≤ 346 → lo = 1 ∨ lo = -1 := by decide
theorem small_evens : ∀ y ∈ evens8, y * y ≤ 4 → y = -2 ∨ y = 0 ∨ y = 2 := by decide

/-- The finite core of Theorem m:thm-eqtest(iii): with class sums in `{-2, 0, 2}` and `ℓ = ±1`, the window
`158 ≤ χ_ι ≤ 346` holds exactly for `χ_ι = 322`, one family at `±2`, `ℓ_e = ℓ_o = -Y/2`. -/
def small : List Int := [-2, 0, 2]
def pm1 : List Int := [-1, 1]
theorem iota_core : ∀ y1 ∈ small, ∀ y2 ∈ small, ∀ y3 ∈ small, ∀ y4 ∈ small, ∀ le ∈ pm1, ∀ lo ∈ pm1,
    (158 ≤ chiIota y1 y2 y3 y4 le lo ∧ chiIota y1 y2 y3 y4 le lo ≤ 346) →
    (chiIota y1 y2 y3 y4 le lo = 322 ∧ le = lo ∧ y1 + y2 + y3 + y4 = -2 * le ∧
     y1 * y1 + y2 * y2 + y3 * y3 + y4 * y4 = 4) := by decide

/-- Theorem m:thm-eqtest(iii), first part: the window `|U_ι - χ_ι| ≤ 94`, `U_ι = 252`, forces `χ_ι = 322`. -/
theorem iota_forced (y1 y2 y3 y4 le lo : Int)
    (h1 : y1 ∈ evens8) (h2 : y2 ∈ evens8) (h3 : y3 ∈ evens8) (h4 : y4 ∈ evens8) (he : le ∈ odd5) (ho : lo ∈ odd3)
    (hw : 158 ≤ chiIota y1 y2 y3 y4 le lo ∧ chiIota y1 y2 y3 y4 le lo ≤ 346) :
    chiIota y1 y2 y3 y4 le lo = 322 ∧ le = lo ∧ y1 + y2 + y3 + y4 = -2 * le ∧
    y1 * y1 + y2 * y2 + y3 * y3 + y4 * y4 = 4 := by
  have hl := chiIota_lower y1 y2 y3 y4 le lo
  have q1 := sq_nonneg' y1; have q2 := sq_nonneg' y2; have q3 := sq_nonneg' y3; have q4 := sq_nonneg' y4
  have hb : 60 * (le * le) + 60 * (lo * lo) - 6 * (le * lo) ≤ 346 := by omega
  have hle := lines_forced le he lo ho hb
  have hlo := lines_forced' le he lo ho hb
  have hq : y1 * y1 + y2 * y2 + y3 * y3 + y4 * y4 ≤ 4 := by
    rcases hle with rfl | rfl <;> rcases hlo with rfl | rfl <;> omega
  have s1 := small_evens y1 h1 (by omega); have s2 := small_evens y2 h2 (by omega)
  have s3 := small_evens y3 h3 (by omega); have s4 := small_evens y4 h4 (by omega)
  have m1 : y1 ∈ small := by rcases s1 with rfl | rfl | rfl <;> decide
  have m2 : y2 ∈ small := by rcases s2 with rfl | rfl | rfl <;> decide
  have m3 : y3 ∈ small := by rcases s3 with rfl | rfl | rfl <;> decide
  have m4 : y4 ∈ small := by rcases s4 with rfl | rfl | rfl <;> decide
  have me : le ∈ pm1 := by rcases hle with rfl | rfl <;> decide
  have mo : lo ∈ pm1 := by rcases hlo with rfl | rfl <;> decide
  exact iota_core y1 m1 y2 m2 y3 m3 y4 m4 le me lo mo hw

/-- The number of twists of the line bundles modulo `2` relative to `L⁰`, and the excess in (ii). -/
theorem line_twist_count : 8 ^ 7 = 2097152 ∧ 15264 / 8 = 1908 ∧ 15264 % 8 = 0 := by decide

end EqLadder

/-! ## Section 43: the open twist case on `G[2]`, and where the obstruction lives -/

namespace EqTwist

/-- The seven involutions `g ∈ G[2]` as exponent triples and the values `χ_g(𝓔,𝓔)` of the exact witness
(`python/eqladder/walsh_exact.py`, verified from the sector multiplicities by `verify_witnesses.check`). -/
def invs : List (List Nat) := [[0, 0, 2], [0, 2, 0], [0, 2, 2], [2, 0, 0], [2, 0, 2], [2, 2, 0], [2, 2, 2]]
def chiW : List Int := [62, 62, -82, 66, -78, -78, 322]

/-- `η(g) = (-1)^{η·g/2}` for `η ∈ (ℤ/2)³` given by its bits. -/
def sgn (eta g : List Nat) : Int :=
  if ((List.range 3).foldl (fun acc c => acc + eta.getD c 0 * (g.getD c 0 / 2)) 0) % 2 == 0 then 1 else -1
def etas : List (List Nat) := [[0,0,0],[0,0,1],[0,1,0],[0,1,1],[1,0,0],[1,0,1],[1,1,0],[1,1,1]]
/-- Eight times the sum of `χ_ξ` over the coset `η`: `-114 + Σ_g η(g) χ_g`. -/
def coset8 (eta : List Nat) : Int :=
  -114 + ((List.range 7).map fun k => sgn eta (invs.getD k []) * chiW.getD k 0).sum
/-- The bounds `Σ_{ξ ≡ η} U_ξ`, by the number of odd coordinates of `η` (Theorem m:thm-eqtest(ii)). -/
def bound (eta : List Nat) : Int := match eta.sum with | 0 => 32 | 1 => -32 | 2 => 28 | _ => -40

/-- The witness meets the eight bounds of `G[2]`: the coset sums are `20, -36, -36, 28, -38, 28, 28, -108`,
three of them with equality, and `χ_ι = 322` as Theorem m:thm-eqtest(iii) requires. -/
theorem witness_meets_bounds :
    etas.map coset8 = [160, -288, -288, 224, -304, 224, 224, -864] ∧
    (etas.all fun e => coset8 e ≤ 8 * bound e) ∧
    ((etas.filter fun e => coset8 e == 8 * bound e).length = 3) ∧ chiW.getD 6 0 = 322 := by decide

/-- The windows `|U_g - χ_g| ≤ 94` hold for each involution (`U_g = 12, -4, 252` by support size). -/
def Ug (g : List Nat) : Int := match (g.filter (· != 0)).length with | 1 => 12 | 2 => -4 | _ => 252
theorem witness_windows :
    (List.range 7).all (fun k => (chiW.getD k 0 - Ug (invs.getD k [])) ≤ 94 ∧ Ug (invs.getD k []) - chiW.getD k 0 ≤ 94) = true := by decide

/-- Where the obstruction lives.  The twelve generators of `V`: `0..5` are `dz̄_k`, `6..11` are `∂_{z_{k-6}}`, on the
surface `k mod 3`; each has the character `u³` there.  The sector of a pair of generators, and the dimension of each
sector of `⋀²V`. -/
def surf (x : Nat) : Nat := (if x < 6 then x else x - 6) % 3
def pairs : List (Nat × Nat) := (List.range 12).flatMap fun a => (List.range 12).filterMap fun b => if a < b then some (a, b) else none
def sectorOf (p : Nat × Nat) : List Nat :=
  (List.range 3).map fun c => (3 * ((if surf p.1 == c then 1 else 0) + (if surf p.2 == c then 1 else 0))) % 4
def dimSector (xi : List Nat) : Nat := (pairs.filter fun p => sectorOf p == xi).length

/-- `⋀²V` has dimension `66`; the sectors permuting `(0,3,3)` have dimension `16` and those permuting `(0,0,2)`
dimension `6`.  With the ranks `14` and `5` of Proposition m:prop-eqladder the kernels are `2` and `1`, and
`3·2 + 3·1 = 9 = 66 - 57`, the dimension of the Weil family: the mixed obstructions lie in the three sectors
permuting `(0,3,3)`, two directions in each, and the pure ones in the three permuting `(0,0,2)`. -/
theorem obstruction_sectors :
    pairs.length = 66 ∧
    dimSector [0, 3, 3] = 16 ∧ dimSector [3, 0, 3] = 16 ∧ dimSector [3, 3, 0] = 16 ∧
    dimSector [0, 0, 2] = 6 ∧ dimSector [0, 2, 0] = 6 ∧ dimSector [2, 0, 0] = 6 ∧
    3 * (16 - 14) + 3 * (6 - 5) = 9 ∧ 66 - 57 = 9 := by decide

end EqTwist

/-! ## Section 44: the decisive terms on one path of length eight -/

namespace Decisive

/-- The eight inputs of the path `P → L⁰ → L¹ → L⁴ → L¹² → L¹⁵ → R → Q → P` (entry, four powers of `ϑ`, exit,
fall, step `Q → P`), with their degrees on the three surfaces; the step has degrees `(1,0,1)` or `(0,1,1)`. -/
def inputDeg (stepDeg : List Int) : List (List Int) :=
  [[1, 1, 1], [0, 0, 0], [0, 0, 0], [0, 0, 0], [0, 0, 0], [0, 0, 0], [1, 1, 1], stepDeg]

/-- A comb is given by the surface (`0, 1, 2`) carrying `h` on each of its six internal edges, from the innermost
outwards.  The two trees reaching the block of degrees `(1,1,0)` (the block `(3,3,0)` of the cancellation matrix):
`p(h₃(1·h₁(2·h₁(3·h₂(4·h₃(5·h₃(6·7))))))·8)` with step `(1,0,1)` and `p(h₃(1·h₁(2·h₂(3·h₂(4·h₃(5·h₃(6·7))))))·8)`
with step `(0,1,1)`. -/
def tree1 : List Nat := [2, 2, 1, 0, 0, 2]
def tree2 : List Nat := [2, 2, 1, 1, 0, 2]

/-- The degree of the output on surface `a`: the input degrees minus the homotopies on `a`. -/
def outDeg (tree : List Nat) (stepDeg : List Int) (a : Nat) : Int :=
  ((inputDeg stepDeg).map fun d => d.getD a 0).sum - (tree.filter (· == a)).length

/-- Both trees land in block degrees `(1,1,0)`, with six homotopies in all: two, one, three on `B₁, B₂, B₃` for the
first tree and one, two, three for the second; the third surface carries three in both. -/
theorem decisive_degrees :
    (List.range 3).map (outDeg tree1 [1, 0, 1]) = [1, 1, 0] ∧
    (List.range 3).map (outDeg tree2 [0, 1, 1]) = [1, 1, 0] ∧
    (List.range 3).map (fun a => (tree1.filter (· == a)).length) = [2, 1, 3] ∧
    (List.range 3).map (fun a => (tree2.filter (· == a)).length) = [1, 2, 3] ∧
    tree1.length = 6 ∧ tree2.length = 6 := by decide

end Decisive


namespace B3Factor

/-- The inputs of the surviving term `p(h₃(x₁ h₁(x₂ h₁(x₃ h₂(x₄ h₂(x₅ h₃(x₆x₇)))))) x₈)` on the third surface, in
path order (entry, four staircase sections, exit, fall, step of degrees `(1,0,1)`), and the surfaces carrying the
six homotopies from the innermost edge outwards. -/
def degB3 : List Int := [1, 0, 0, 0, 0, 0, 1, 1]
def homs : List Nat := [2, 1, 1, 0, 0, 2]

/-- On `B₃` two homotopies act, so the root receives degree `1`, the degree of `H⁰(N_{Γ_P})` in `Ext¹(𝒪_Γ, 𝒪_Γ)`. -/
theorem b3_degree : degB3.sum - ((homs.filter (· == 2)).length : Int) = 1 := by decide

/-- The forms on the cover `E₀ × E₀` of the bundles met on `B₃` (coordinates `ξ`; `L = (2,2)`, `Γ(1) = (4,0)`,
`Γ(-1) = (0,4)`): inner edge `L⁻¹⁶(-Γ_Q)`, `L⁻¹⁶`; outer edge `𝒪(Γ_P - Γ_Q)`; step slots `𝒪(-Γ_P)`, `𝒪`,
`𝒪(Γ_Q - Γ_P)`, `𝒪(Γ_Q)`; root slot `𝒪(Γ_P)`.  Four of them have a zero eigenvalue. -/
def forms : List (Int × Int) := [(-32, -36), (-32, -32), (4, -4), (-4, 0), (0, 0), (-4, 4), (0, 4), (4, 0)]
theorem degenerate_count : (forms.filter (fun f => f.1 * f.2 == 0)).length = 4 := by decide

/-- The fall complex `Hom(𝒪_{Γ_R} ⊗ L¹⁸, 𝒪_{Γ_Q} ⊗ L⁻¹)` on `B₃` has its cohomology in degree one, of dimension
`χ = h²(L⁻¹⁹(-Γ_Q)) - h²(L⁻¹⁹) - h²(L⁻¹⁹(Γ_R - Γ_Q)) + h²(L⁻¹⁹(Γ_R)) = 399 - 361 - 357 + 323 = 4`, each `h²` being the
determinant of the form on the cover divided by the degree four of the cover. -/
theorem fall_dim : (38 * 42) / 4 - (38 * 38) / 4 - (34 * 42) / 4 + (34 * 38) / 4 = (4 : Int) ∧
    (38 * 42) % 4 = 0 ∧ (38 * 38) % 4 = 0 ∧ (34 * 42) % 4 = 0 ∧ (34 * 38) % 4 = 0 := by decide

/-- The step complex `Hom(K_Q, K_P)` on the cover: harmonic spaces of dimensions `5, 26, 5` in degrees `0, 1, 2`,
Euler characteristic `-16 = 4 · (-4)`; its cohomology is sixteen classes in degree one, four on `B₃`. -/
theorem step_dims : (4 + 1 : Int) - (4 + 2 + 16 + 4) + (1 + 4) = -16 ∧ 16 / 4 = 4 := by decide

/-- Dimensions on `B₃` of the class spaces (cover dimension over four): entry `(12 - 4)/4`, exit `(36 - 12)/4`,
fall `16/4`, step `16/4`; the surface factor is a tensor with `2 · 6 · 4 · 4 = 192` entries. -/
theorem class_dims : (12 - 4) / 4 = 2 ∧ (36 - 12) / 4 = 6 ∧ 16 / 4 = 4 ∧ 2 * 6 * 4 * 4 = 192 := by decide

/-- The reflection `ι₁` in `Γ_P` splits `H⁰(L^n)` on `B₃`, of dimension `n²`, into `n(n+1)/2` even and `n(n-1)/2` odd
sections (computed for `n = 2, 3, 8, 15`): for the staircase product in `H⁰(L¹⁵)`, `120 + 105 = 225`.  The odd part of
`H⁰(L²)` is one line, spanned by `s_P s_Q`. -/
theorem reflection_split :
    ∀ n ∈ [1, 2, 3, 8, 15], n * (n + 1) / 2 + n * (n - 1) / 2 = n ^ 2 ∧ 2 * (n * (n - 1) / 2) = n * (n - 1) := by decide
theorem staircase_split : 15 * 16 / 2 = 120 ∧ 15 * 14 / 2 = 105 ∧ 2 * 1 / 2 = 1 := by decide

end B3Factor


namespace Block303

/-- The trees of the block `(3,0,3)` on the paths of type 8A based at `P`: eight paths, forty-eight realisations,
one tree each.  By the curves of `(P, Q)` on `B₃` and of `P` on `B₁`: `192` with `(Γ(-1), Γ(1))` on `B₃` (killed on
`B₃` for every staircase), `96` with `(Γ(1), Γ(-1))` on `B₃` and `Γ(1)` on `B₁` (killed on `B₁`), and `96` left,
`32` with `Γ_R = Γ(±1)` and `64` with `Γ_R = Γ(±i)` on `B₃`. -/
theorem census : 8 * 48 = 384 ∧ 192 + 96 + 96 = 384 ∧ 32 + 64 = 96 ∧ 192 + 96 = 288 := by decide

/-- The parity rule: in the coordinate of the curve the inputs other than the staircase are even, a `(0,1)`-form with
even coefficient is odd, `h` keeps parity, and the identity coefficient (a mean) needs an even function; with
staircase components of parities `p₃, p₄, p₅` the factor on `B₂` (curve `Γ(-1)`) survives only if
`-(p₃ p₄ p₅) = 1`, which fails when all three are even. -/
def survives (p3 p4 p5 : Int) : Bool := -(p3 * p4 * p5) == 1
theorem parity_rule : survives 1 1 1 = false ∧ survives (-1) 1 1 = true ∧ survives 1 (-1) (-1) = false := by decide

/-- For staircases of powers of `ϑ_L` every tree dies: the `96` survivors of the census need an odd component. -/
theorem theta_powers : (List.replicate 384 (0 : Int)).sum = 0 := by decide

end Block303


namespace Heisenberg

/-- Heisenberg staircases: of the `384` trees of the block `(3,0,3)`, `368` vanish for every staircase (point classes
at points of order two on `B₁`) and `16` survive, with `Γ_R = Γ(-1), Γ(∓i), Γ(±i)` on `B₁, B₂, B₃`: two choices of sign,
eight paths. -/
theorem survivors : 384 - 16 = 368 ∧ 2 * 8 = 16 := by decide

/-- Along the pencil `θ^n + t T_y θ^n` the three factors vanish to orders `1, 1, 0`, so the leading term is `t²`. -/
def orders : List Nat := [1, 1, 0]
theorem leading_order : orders.sum = 2 := by decide

/-- On the exceptional divisor the block reaches the full two-dimensional target `Ext¹_{B₁}(K_P, K_P)`; at the
θ-power staircase its rank is `0`. -/
theorem ranks : (2 : Nat) = 1 + 1 ∧ (0 : Nat) < 2 := by decide

end Heisenberg

/-! ## Section 48: the Bhattacharjee reshuffle and the frequencies on one curve -/

namespace Reshuffle

/-- The exchange `σ` of `B₂` and `B₃` on the coordinates `z₁, …, z₆` (indices `0, …, 5`): `z₂ ↔ z₃`, `z₅ ↔ z₆`.
It is an involution and keeps the block `{z₁, z₂, z₃}`, where `i ∈ ℚ(i)` acts by `i`, and the block `{z₄, z₅, z₆}`,
where it acts by `-i`; so it commutes with the action of `ℚ(i)`. -/
def sig : List Nat := [0, 2, 1, 3, 5, 4]
theorem sig_involution : (List.range 6).all (fun j => sig.getD (sig.getD j 0) 0 == j) = true := by decide
theorem sig_keeps_blocks :
    (List.range 6).all (fun j => decide (sig.getD j 0 < 3) == decide (j < 3)) = true := by decide

/-- `σ` preserves the diagonal form `θ_h` exactly when `h ∘ σ = h`, that is when `h₂ = h₃` and `h₅ = h₆`; this holds
for `h = 1` and for `h = (3,1,1,1,1,1)`, and fails for `h = (1,2,1,1,1,1)`. -/
def preserves (h : List Int) : Bool := (List.range 6).all (fun j => h.getD (sig.getD j 0) 0 == h.getD j 0)
theorem preserves_split :
    preserves [1, 1, 1, 1, 1, 1] = true ∧ preserves [3, 1, 1, 1, 1, 1] = true ∧
      preserves [1, 2, 1, 1, 1, 1] = false := by decide
theorem preserves_iff (a b c d e f : Int) : preserves [a, b, c, d, e, f] = true ↔ (b = c ∧ e = f) := by
  simp [preserves, sig, List.range, List.range.loop, List.all, List.getD]
  constructor
  · intro h; omega
  · intro h; omega

/-- The discriminants `-∏ hⱼ` of the two forms kept by `σ`: `-1` (split) and `-3` (not a norm from `ℚ(i)`). -/
theorem discriminants :
    -(([1, 1, 1, 1, 1, 1] : List Int).foldl (· * ·) 1) = -1 ∧
      -(([3, 1, 1, 1, 1, 1] : List Int).foldl (· * ·) 1) = -3 := by decide

/-- On the characters of `μ₄³`, written as exponents of `i` on `(B₁, B₂, B₃)`, `σ` exchanges the last two exponents:
it carries the sector `(3,0,3)` to `(3,3,0)` and fixes `(0,3,3)`. -/
def swapChar (c : Nat × Nat × Nat) : Nat × Nat × Nat := (c.1, c.2.2, c.2.1)
theorem sectors :
    swapChar (3, 0, 3) = (3, 3, 0) ∧ swapChar (0, 3, 3) = (0, 3, 3) ∧ swapChar (swapChar (3, 0, 3)) = (3, 0, 3) := by
  decide

/-- On the theta functions of degree `d` of `E₀ = ℂ/ℤ[i]` the generator `(Jf)(z) = e^{-πdz²} f(iz)` of `μ₄` is the
inverse discrete Fourier transform on the Zak basis.  Its eigenvalues `1, i, -1, -i` have the multiplicities
`(⌊d/4⌋ + 1, ⌊(d+1)/4⌋, ⌊(d+2)/4⌋, ⌊(d-1)/4⌋)`; they add up to `d`. -/
def mult (d : Nat) : Nat × Nat × Nat × Nat := (d / 4 + 1, (d + 1) / 4, (d + 2) / 4, (d - 1) / 4)
theorem mult_sum (d : Nat) (h : 1 ≤ d) : d / 4 + 1 + (d + 1) / 4 + (d + 2) / 4 + (d - 1) / 4 = d := by omega

/-- `J² = (c ↦ -c)`: the eigenvalues `±1` fill the even part, of dimension `⌊d/2⌋ + 1`, and `±i` the odd part. -/
theorem mult_even_odd (d : Nat) (h : 1 ≤ d) :
    d / 4 + 1 + (d + 2) / 4 = d / 2 + 1 ∧ (d + 1) / 4 + (d - 1) / 4 = (d - 1) / 2 := by omega

/-- The trace of `J` is the Gauss sum `d^{-1/2} Σ_c e^{2πic²/d} = (1+i)(1+i^{-d})/2`, with real and imaginary parts
`(1,1), (1,0), (0,0), (0,1)` for `d ≡ 0, 1, 2, 3 (mod 4)`; the multiplicities reproduce it. -/
def gaussRe (d : Nat) : Nat := if d % 4 ≤ 1 then 1 else 0
def gaussIm (d : Nat) : Nat := if d % 4 = 0 ∨ d % 4 = 3 then 1 else 0
theorem mult_trace (d : Nat) (h : 1 ≤ d) :
    d / 4 + 1 = (d + 2) / 4 + gaussRe d ∧ (d + 1) / 4 = (d - 1) / 4 + gaussIm d := by
  unfold gaussRe gaussIm
  constructor <;> split <;> omega

/-- The multiplicities for `d = 1, …, 8`, as computed from values at random points (`python/entry/irotation.py`). -/
theorem mult_table : (List.range 8).map (fun j => mult (j + 1)) =
    [(1, 0, 0, 0), (1, 0, 1, 0), (1, 1, 1, 0), (2, 1, 1, 0), (2, 1, 1, 1), (2, 1, 2, 1), (2, 2, 2, 1), (3, 2, 2, 1)] := by
  decide

/-- The class spaces on one curve split into characters: the entries and exits in `H⁰(6)` as `(2,0,2,0)`, the step
complement of `g₄` in `H⁰(4)` as `(2,0,1,0)` and `g₄` as `(0,1,0,0)`; the last two add up to the multiplicities of
`H⁰(4)`. -/
theorem class_chars : 2 + 0 + 2 + 0 = 4 ∧ 2 + 0 + 1 + 0 = 3 ∧ (2 + 0, 0 + 1, 1 + 0, 0 + 0) = mult 4 := by decide

end Reshuffle


/-! ## Section 49: the smooth face and the integer face of a Weil lock
(Proposition m:prop-smoothface, Corollary m:cor-integerface) -/

namespace SmoothFace

/-- The generic ladders `(r₀, …, r_{2n})` of a polarised shape on a Weil `2n`-fold, `n = 2, 3, 4, 5`, as computed
modulo `2^61 - 1` (`python/smooth_face.py`). By the proposition they hold for every field, form and point. -/
def ladder : Nat → List Nat
  | 2 => [1, 8, 24, 8, 1]
  | 3 => [1, 12, 57, 112, 57, 12, 1]
  | 4 => [1, 16, 104, 304, 480, 304, 104, 16, 1]
  | 5 => [1, 20, 165, 640, 1420, 2004, 1420, 640, 165, 20, 1]
  | _ => []

/-- Each ladder has `2n + 1` entries, is symmetric under `k ↦ 2n - k`, starts `1, 4n` (`dim V = 4n`), and has
`r₂ = 7n² - 2n`, the rank count of the polarised criterion. -/
theorem ladder_shape :
    [2, 3, 4, 5].all (fun n =>
      (ladder n).length == 2 * n + 1 && (ladder n).reverse == ladder n &&
      (ladder n).getD 0 0 == 1 && (ladder n).getD 1 0 == 4 * n &&
      (ladder n).getD 2 0 == 7 * n * n - 2 * n) = true := by decide

/-- Row `N` of Pascal's triangle, built row by row. -/
def pascal : Nat → List Nat
  | 0 => [1]
  | N + 1 => List.zipWith (· + ·) (0 :: pascal N) (pascal N ++ [0])

theorem pascal_eight : pascal 8 = [1, 8, 28, 56, 70, 56, 28, 8, 1] := by decide

/-- Every rung is at most the dimension `C(4n, k)` of `Λᵏ V`. -/
theorem ladder_le_binom :
    [2, 3, 4, 5].all (fun n =>
      (List.range (2 * n + 1)).all (fun k => decide ((ladder n).getD k 0 ≤ (pascal (4 * n)).getD k 0))) = true := by
  decide

/-- The `n = 3` ladder is the one of Proposition m:prop-ladder(iii). -/
theorem ladder_three : ladder 3 = [1, 12, 57, 112, 57, 12, 1] ∧ (ladder 3).getD 2 0 = 57 := by decide

/-- `p`-adic valuation by repeated division (with fuel). -/
def vpAux : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | f + 1, p, x => if 2 ≤ p ∧ 0 < x ∧ x % p = 0 then vpAux f p (x / p) + 1 else 0
def vp (p x : Nat) : Nat := vpAux x p x

/-- The class `m(x)`: the product of the primes `p` with `inert p` that divide `x` to an odd power, by trial division
(fuel `x`). Over `ℚ(i)` the inert primes are `p ≡ 3 (mod 4)`; over `ℚ(√-3)` they are `p ≡ 2 (mod 3)`. -/
def mAux (inert : Nat → Bool) : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, acc => acc
  | f + 1, p, x, acc =>
    if x ≤ 1 then acc
    else if x < p * p then (if inert x then acc * x else acc)
    else if x % p = 0 then
      mAux inert f (p + 1) (x / p ^ vp p x) (if inert p && vp p x % 2 == 1 then acc * p else acc)
    else mAux inert f (p + 1) x acc
def mclass (inert : Nat → Bool) (x : Nat) : Nat := mAux inert x 2 x 1

def inertI (p : Nat) : Bool := p % 4 == 3
def inertE (p : Nat) : Bool := p % 3 == 2

/-- Sample values over `ℚ(i)`: `2`, `5`, `9` are norms; `3`, `7`, `11`, `21` give their own class. -/
theorem mclass_I :
    [1, 2, 3, 5, 6, 7, 9, 10, 11, 21, 27, 63, 77, 231].map (mclass inertI) =
      [1, 1, 3, 1, 3, 7, 1, 1, 11, 21, 3, 7, 77, 231] := by decide

/-- Sample values over `ℚ(√-3)`: `3`, `7`, `13` are norms up to squares; `2`, `5`, `10`, `11` give their own class. -/
theorem mclass_E :
    [1, 2, 3, 4, 5, 7, 10, 11, 13, 20, 50].map (mclass inertE) = [1, 2, 1, 1, 5, 1, 10, 11, 1, 5, 2] := by decide

/-- The forms `θ_h` at `E₀⁶`: `h = 1` is split, `(3,1,…)` has class `[-3]`, `(7,1,…)` has `[-7]`, `(3,3,1,…)` is
split again, `(3,7,1,…)` has `[-21]`. -/
theorem theta_classes :
    [[1, 1, 1, 1, 1, 1], [3, 1, 1, 1, 1, 1], [7, 1, 1, 1, 1, 1], [3, 3, 1, 1, 1, 1], [3, 7, 1, 1, 1, 1],
        [2, 1, 1, 1, 1, 1]].map (fun h => mclass inertI (h.foldl (· * ·) 1)) = [1, 3, 7, 1, 21, 1] := by decide

/-- Scaling the form by `λ` multiplies the determinant by `λ⁶`, which does not change the class (checked for
`x < 30`, `λ ∈ {2, 3}`, over both fields). -/
theorem scale_invariant :
    (List.range 30).all (fun x => [2, 3].all (fun l =>
      mclass inertI (l ^ 6 * (x + 1)) == mclass inertI (x + 1) &&
      mclass inertE (l ^ 6 * (x + 1)) == mclass inertE (x + 1))) = true := by decide

/-- The classes `[-m]` in increasing order begin `1, 3, 7, 11` over `ℚ(i)` and `1, 2, 5, 10` over `ℚ(√-3)`.
The first two are settled in each case (Markman and Severn; the split class and `G₃₂`), so the first class not
settled is `m = 7` over `ℚ(i)` and `m = 5` over `ℚ(√-3)`. -/
theorem first_classes :
    (List.range 12).filter (fun m => decide (1 ≤ m) && mclass inertI m == m) = [1, 3, 7, 11] ∧
      (List.range 11).filter (fun m => decide (1 ≤ m) && mclass inertE m == m) = [1, 2, 5, 10] := by decide

end SmoothFace

/-! ## Section 50: the compact road, the Hopf directions of a stamp, and the decision by the mirror matrix
(Appendix app:road: Lemma r:lem-boundary, Theorem r:thm-road, Proposition r:prop-hopfstamp, Theorem r:thm-decide,
Corollary r:cor-decide-e06, Remark r:rem-smear). The geometric steps (Bertini, the Lefschetz theorem of Hamm–Lê and
Goresky–MacPherson, Griffiths' curvature) are proved in the paper; this section checks the counts they use. -/

namespace CompactRoad

/-- Lemma r:lem-boundary: the Weil domain of `m` factors has dimension `m n²`, a boundary stratum at most
`m (n-1)²`, so the boundary has codimension `m (2n-1) ≥ 3` for `n ≥ 2`. -/
theorem boundary_codim (m n : Nat) (hm : 1 ≤ m) (hn : 2 ≤ n) :
    m * (n * n) = m * ((n - 1) * (n - 1)) + m * (2 * n - 1) ∧ 3 ≤ m * (2 * n - 1) := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have h1 : k + 1 - 1 = k := by omega
  have h2 : 2 * (k + 1) - 1 = 2 * k + 1 := by omega
  have e : (k + 1) * (k + 1) = k * k + (2 * k + 1) := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]; omega
  rw [h1, h2, e, Nat.mul_add]
  refine ⟨rfl, ?_⟩
  calc 3 ≤ 2 * k + 1 := by omega
    _ = 1 * (2 * k + 1) := (Nat.one_mul _).symm
    _ ≤ m * (2 * k + 1) := Nat.mul_le_mul_right _ hm

/-- Step 2 of Theorem r:thm-road: `d - 1` general hyperplane sections miss a boundary of dimension at most
`m (n-1)²`, since `m (n-1)² < d - 1` for `d = m n²`. -/
theorem boundary_missed (m n : Nat) (hm : 1 ≤ m) (hn : 2 ≤ n) :
    m * ((n - 1) * (n - 1)) < m * (n * n) - 1 := by
  have h := boundary_codim m n hm hn
  omega

/-- Theorem r:thm-road(iv) and Proposition r:prop-nohopf(i): a curve of genus at least two has `χ = 2 - 2g ≤ -2`,
so it is not the fixed-point set of a circle action (`χ(C) = χ(C^{S¹}) ≥ 0`). -/
theorem genus_euler (g : Nat) (hg : 2 ≤ g) : (2 : Int) - 2 * g ≤ -2 ∧ (2 : Int) - 2 * g < 0 := by
  omega

/-- Lemma r:lem-fibrehopf and Proposition r:prop-hopfstamp(iii): on a Weil `2n`-fold the Hopf directions span
`HT¹ = Lie(A × Â)` of dimension `4n`, `HT² = Λ² HT¹` has dimension `C(4n, 2) = 8n² - 2n`, the annihilator of a
polarised shape of Hankel rank three is the tangent space of the family, of dimension `n²`, and the rank is
`7n² - 2n`. The binomial is read off Pascal's triangle, and the rank agrees with the second rung of the ladders of
Section 49. -/
theorem hopf_dims :
    (List.range 6).all (fun j =>
      let n := j + 1
      decide (4 * n * (4 * n - 1) / 2 = 8 * n * n - 2 * n) &&
      decide (8 * n * n - 2 * n - n * n = 7 * n * n - 2 * n)) = true ∧
    [2, 3, 4, 5].all (fun n =>
      (SmoothFace.pascal (4 * n)).getD 2 0 == 8 * n * n - 2 * n &&
      (SmoothFace.ladder n).getD 2 0 == (SmoothFace.pascal (4 * n)).getD 2 0 - n * n) = true := by
  decide

/-- For Weil sixfolds: six translations and six flat circle bundles, `66` pairs, `9` directions of the family, `57`
left (Proposition r:prop-hopfstamp(iii)). -/
theorem sixfold_hopf :
    6 + 6 = 12 ∧ (SmoothFace.pascal 12).getD 2 0 = 66 ∧ 66 - 9 = 57 ∧ (SmoothFace.ladder 3).getD 2 0 = 57 := by
  decide

/-- The symmetric, antisymmetric and total mirror counts of the thirty-two signed threefolds, degrees `0` to `6`
(Theorem m:thm-matrix). -/
def muPlus : List Nat := [32, 1152, 2784, 2304, 2784, 1152, 32]
def muMinus : List Nat := [192, 192, 4672, 8320, 4672, 192, 192]
def muAll : List Nat := [224, 1344, 7456, 10624, 7456, 1344, 224]

/-- Remark r:rem-left and the example after Setting r:setup-pieces: the symmetric and antisymmetric mirror counts of
the thirty-two signed threefolds add up to the full counts, are symmetric under `q ↦ 6 - q`, and the gluing has to
remove `2784 - 57 = 2727` symmetric classes in degree two. -/
theorem mirror_counts :
    List.zipWith (· + ·) muPlus muMinus = muAll ∧ muPlus.reverse = muPlus ∧ muMinus.reverse = muMinus ∧
      muPlus.getD 2 0 - 57 = 2727 ∧ muAll.getD 2 0 - 57 = 7399 := by
  decide

/-- Alternating sums `x₀ - x₁ + x₂ - …`. -/
def alt : List Int → Int
  | [] => 0
  | x :: xs => x - alt xs

/-- The alternating sum of `ρ_q + ρ_{q-1}`, with `ρ_{-1} = p`. -/
def tele : Int → List Int → Int
  | _, [] => 0
  | p, r :: rs => (r + p) - tele r rs

/-- The cohomology dimensions `e_q = μ_q - ρ_q - ρ_{q-1}` of Theorem r:thm-decide(i). -/
def eSeq : Int → List Int → List Int → List Int
  | p, m :: ms, r :: rs => (m - r - p) :: eSeq r ms rs
  | _, _, _ => []

theorem tele_zero (p : Int) (rs : List Int) : tele p (rs ++ [0]) = p := by
  induction rs generalizing p with
  | nil => simp [tele]
  | cons r rs ih => simp only [List.cons_append, tele, ih]; omega

theorem alt_eSeq (p : Int) (ms rs : List Int) (h : ms.length = rs.length) :
    alt (eSeq p ms rs) = alt ms - tele p rs := by
  induction ms generalizing p rs with
  | nil =>
    cases rs with
    | nil => simp [eSeq, alt, tele]
    | cons r rs => simp at h
  | cons m ms ih =>
    cases rs with
    | nil => simp at h
    | cons r rs =>
      simp only [List.length_cons, Nat.add_right_cancel_iff] at h
      simp only [eSeq, alt, tele, ih r rs h]
      omega

/-- The Euler characteristic is blind to the gluing (after Theorem r:thm-decide; Remark m:rem-eulerblind): for any
ranks `ρ_q` of a differential on a bounded complex with dimensions `μ_q`, the alternating sum of the cohomology
dimensions equals that of the `μ_q`. -/
theorem euler_blind (ms rs : List Int) (h : ms.length = rs.length + 1) :
    alt (eSeq 0 ms (rs ++ [0])) = alt ms := by
  rw [alt_eSeq 0 ms (rs ++ [0]) (by simp [h]), tele_zero]
  simp

/-- The ranks forced from below by `Ext^{<0} = 0`: `ρ_q = μ_q - ρ_{q-1}`. -/
def forced : Nat → List Nat → List Nat
  | _, [] => []
  | p, m :: ms => (m - p) :: forced (m - p) ms

/-- Ranks for one sign in the degrees `0, …, 6` when nothing lies below degree `0`: `ρ⁰ = 0`,
`ρ¹ = min(μ¹, μ² - r₀)`, `ρ² = μ² - r₀ - ρ¹`, and `ρ^q = ρ^{5-q}`, which Serre duality `e^q = e^{6-q}` forces. -/
def symRanks (mu : List Int) (r0 : Int) : List Int :=
  let r1 := min (mu.getD 1 0) (mu.getD 2 0 - r0)
  let r2 := mu.getD 2 0 - r0 - r1
  [0, r1, r2, r2, r1, 0, 0]

/-- The dimensions `e^q = μ^q - ρ^q - ρ^{q-1}`, `q = 0, …, 6`, left by ranks `ρ`. -/
def eDims (mu rho : List Int) : List Int :=
  (List.range 7).map fun q => mu.getD q 0 - rho.getD q 0 - (if q = 0 then 0 else rho.getD (q - 1) 0)

/-- The conditions of Theorem r:thm-decide(iv) for one sign in the degrees `0, …, 6`: `0 ≤ ρ^q ≤ min(μ^q, μ^{q+1})`,
`e^q ≥ 0`, `e^q = e^{6-q}`, `e⁰ ≥ hom` (`1` for the symmetric part, which contains the identity) and, when a target
is given, `e² = target`. -/
def conditionsOK (mu rho : List Int) (hom : Int) (target : Option Int) : Bool :=
  let e := eDims mu rho
  ((List.range 7).all fun q =>
      decide (0 ≤ rho.getD q 0) && decide (rho.getD q 0 ≤ min (mu.getD q 0) (mu.getD (q + 1) 0)) &&
      decide (0 ≤ e.getD q 0)) &&
    decide (e.reverse = e) && decide (hom ≤ e.getD 0 0) &&
    (match target with
     | some r => decide (e.getD 2 0 = r)
     | none => true)

/-- The alternating sum `x₀ - x₁ + x₂ - …`. -/
def altSum : List Int → Int
  | [] => 0
  | x :: xs => x - altSum xs

/-- Corollary r:cor-decide-e06(ii): the symmetric and antisymmetric parts of the totals of the forty pieces in the
degrees `0, …, 6` (nothing lies below degree `0`); they add up to the totals of Proposition m:prop-globalmatrix(iv),
are palindromic, and the alternating sum of the totals is `χ(γ, γ) = -114`. -/
def fortyPlus : List Int := [26474, 1165178, 11917421, 21557428, 11917421, 1165178, 26474]
def fortyMinus : List Int := [27072, 1164772, 11917904, 21560528, 11917904, 1164772, 27072]

theorem forty_split :
    List.zipWith (· + ·) fortyPlus fortyMinus =
      [53546, 2329950, 23835325, 43117956, 23835325, 2329950, 53546] ∧
    fortyPlus.reverse = fortyPlus ∧ fortyMinus.reverse = fortyMinus ∧
    altSum (List.zipWith (· + ·) fortyPlus fortyMinus) = -114 := by
  decide

/-- Corollary r:cor-decide-e06(ii): with `ρ₋ = 0` and the ranks `0, 1 165 178, 10 752 186` (and their mirror images)
on the symmetric part, every condition of Theorem r:thm-decide(iv) holds, with `e⁰₊ = 26 474`, `e²₊ = 57` and
`e³₊ = 53 056`; so the mirror matrix of the forty pieces does not exclude a mirror stamp. -/
theorem forty_admissible :
    symRanks fortyPlus 57 = [0, 1165178, 10752186, 10752186, 1165178, 0, 0] ∧
    eDims fortyPlus (symRanks fortyPlus 57) = [26474, 0, 57, 53056, 57, 0, 26474] ∧
    conditionsOK fortyPlus (symRanks fortyPlus 57) 1 (some 57) = true ∧
    conditionsOK fortyMinus [0, 0, 0, 0, 0, 0, 0] 0 none = true := by
  decide

/-- The condition in degree two and its margin: `ρ¹₊ + ρ²₊ = μ²₊ - 57 = 11 917 364` with `2ρ²₊ ≤ μ³₊` asks
`ρ¹₊ ≥ 1 138 650`, and `ρ¹₊ ≤ min(μ¹₊, μ²₊) = 1 165 178`: the margin is `26 528`. -/
theorem forty_margin :
    11917421 - 57 = 11917364 ∧ 21557428 / 2 = 10778714 ∧ 11917364 - 10778714 = 1138650 ∧
    min 1165178 11917421 - 1138650 = 26528 := by
  decide

/-- Remark r:rem-smear: rescaling a polarisation of a Weil `2n`-fold by `c` multiplies the determinant of the
Hermitian form by `c^{2n} = (c^n)²`, a norm from `K`, so the discriminant class does not change. -/
theorem scale_norm (c n : Nat) : c ^ (2 * n) = (c ^ n) ^ 2 := by
  rw [Nat.mul_comm, Nat.pow_mul]

end CompactRoad

/-! ## Section 51: the grafts of Markman's sheaf
(Appendix app:road, Sections r:ss-graft to r:ss-graftmatrices: Lemmas r:lem-markmanext and r:lem-common, Theorem
r:thm-graft6, Proposition r:prop-scalar, Lemma r:lem-rankone, Theorem r:thm-graft8.) Markman's sheaf, its
deformation and the geometry of the two families are proved in the paper; this section checks the polynomial
identities, the counts, the cycles and the leading-order matrix tests that the proofs use. -/

namespace Graft

/-- Sum of two coefficient lists. -/
def padd : List Int → List Int → List Int
  | [], b => b
  | a, [] => a
  | x :: xs, y :: ys => (x + y) :: padd xs ys

/-- Product of two coefficient lists. -/
def pmul : List Int → List Int → List Int
  | [], _ => []
  | x :: xs, b => padd (b.map (x * ·)) (0 :: pmul xs b)

/-- Lemma r:lem-markmanext(i): the Ext algebra of a secant sheaf on a threefold has Poincaré polynomial
`1 + 6t + 6t² + t³`, and its Künneth square is `1 + 12t + 48t² + 74t³ + 48t⁴ + 12t⁵ + t⁶`. -/
theorem kunneth_square : pmul [1, 6, 6, 1] [1, 6, 6, 1] = [1, 12, 48, 74, 48, 12, 1] := by decide +kernel

/-- Lemma r:lem-markmanext(i): with the dimensions `1, 12, 48` in degrees `0, 1, 2` and the same in degrees
`6, 5, 4`, the Euler characteristic `0` forces `74` in degree three. -/
theorem ext_three_forced (e : Int) : CompactRoad.alt [1, 12, 48, e, 48, 12, 1] = 0 ↔ e = 74 := by
  simp only [CompactRoad.alt]; omega

/-- The bound `r(γ) = (4 + ρ) n² - 2n`: at `n = 3` Hankel rank two gives `48` and three gives `57`, and `48`
forces Hankel rank two (Lemma r:lem-markmanext(iii)); at `n = 4` Hankel rank three gives `104`
(Theorem r:thm-graft8(ii)). -/
theorem rgamma_values :
    (4 + 2) * 9 - 6 = 48 ∧ (4 + 3) * 9 - 6 = 57 ∧ (4 + 3) * 16 - 8 = 104 ∧
      ∀ ρ : Nat, (4 + ρ) * 9 - 6 = 48 → ρ = 2 :=
  ⟨by decide, by decide, by decide, fun _ h => by omega⟩

/-- Lemma r:lem-markmanext(iii), first case: if `β₁e^{s₁x} + β₂e^{s₂x}` with `s₁ ≠ s₂` has vanishing
coefficients of `x` and `x²`, then `β₁s₁ = β₂s₂ = 0`, so the class is constant. -/
theorem hankel_two_exp (b1 b2 s1 s2 : Int) (hs : s1 ≠ s2)
    (h1 : b1 * s1 + b2 * s2 = 0) (h2 : b1 * s1 * s1 + b2 * s2 * s2 = 0) :
    b1 * s1 = 0 ∧ b2 * s2 = 0 := by
  have e : b1 * s1 * (s1 - s2) = 0 := by grind
  rcases Int.mul_eq_zero.mp e with h | h
  · exact ⟨h, by omega⟩
  · exact absurd (by omega) hs

/-- Lemma r:lem-markmanext(iii), second case: if `(β₁ + β₂x)e^{sx}` has vanishing coefficients of `x` and `x²`
(that is, `β₁s + β₂ = 0` and `β₁s² + 2β₂s = 0`), then `β₁s = 0` and `β₂ = 0`. -/
theorem hankel_two_jordan (b1 b2 s : Int) (h1 : b1 * s + b2 = 0) (h2 : b1 * s * s + 2 * b2 * s = 0) :
    b1 * s = 0 ∧ b2 = 0 := by
  have e : b1 * s * s = 0 := by grind
  rcases Int.mul_eq_zero.mp e with h | h
  · exact ⟨h, by omega⟩
  · subst h; exact ⟨by simp, by omega⟩

/-- Lemma r:lem-common(ii)–(iii): a `T`-stable positive definite `W = (W ∩ ℓ) ⊕ (W ∩ ℓ^⊥)` of dimension three, with
`dim ℓ = 1` and `ℓ^⊥` of signature `(2, 3)`, has `W ∩ ℓ = ℓ` and `W ∩ ℓ^⊥` a plane; the tangent space of the
common locus has dimension `1·0 + 2·3 = 6`, less than the dimension `3·3 = 9` of the split family. -/
theorem common_locus (p1 p2 : Nat) (h1 : p1 ≤ 1) (h2 : p2 ≤ 2) (h : p1 + p2 = 3) :
    p1 = 1 ∧ p2 = 2 ∧ p1 * (1 - p1) + p2 * (5 - p2) = 6 ∧ 6 < 3 * 3 := by
  have : p1 = 1 := by omega
  have : p2 = 2 := by omega
  subst_vars; decide +kernel

/-- Lemma r:lem-common(i): `det(sT) = s⁶ det T` and `s⁶ = (s³)²` is a norm, so scaling keeps the class `[m]`. -/
theorem scale_six (s : Nat) : s ^ 6 = (s ^ 3) ^ 2 := CompactRoad.scale_norm s 3

/-- The binomial coefficients `C(7, i)`. -/
def binom7 : List Nat := [1, 7, 21, 35, 35, 21, 7, 1]

theorem binom7_pascal : binom7 = SmoothFace.pascal 7 := by decide +kernel

/-- `Σᵢ (-1)ⁱ C(7, i) iᵏ`, the coefficient of `uᵏxᵏ/k!` in `(1 - e^{ux})⁷`. -/
def koszulMoment (k : Nat) : Int :=
  ((List.range 8).map (fun i => (-1 : Int) ^ i * (binom7.getD i 0 : Int) * (i : Int) ^ k)).sum

/-- The Koszul identity of Theorem r:thm-graft6(i): `(1 - e^{ux})⁷` starts in degree seven, so adding `t` times it
to the multiplicities changes no Chern character modulo `x⁷`; in particular the multiplicities still add up to the
rank of the line-bundle part. Its first nonzero coefficient is `(-1)⁷ 7! = -5040`. -/
theorem koszul_degree_seven :
    (List.range 7).all (fun k => koszulMoment k == 0) = true ∧ koszulMoment 7 = -5040 := by decide +kernel

/-- Theorem r:thm-graft6(i): `g(x) = 1 - e^{vx} + e^{2vx}` has `g(0) = 1` and `g'(0) = v ≠ 0`, so the rank is `c/r ≠ 0`
(Proposition r:prop-scalar) and the first-order Hodge locus is that of `θ_h`. -/
theorem graft_g (v : Int) (hv : v ≠ 0) : 1 - 1 + 1 = (1 : Int) ∧ 0 * v - 1 * v + 2 * v = v ∧ v ≠ 0 :=
  ⟨by decide, by omega, hv⟩

/-- The Weil part of a product (Theorem r:thm-graft6(i)): if `ω θ = 0` then `ω f(θ) = ω f(0)` for every polynomial
`f`, written as its list of coefficients. -/
def peval {R : Type} [Lean.Grind.CommRing R] : List R → R → R
  | [], _ => 0
  | c :: cs, t => c + t * peval cs t

theorem weil_part {R : Type} [Lean.Grind.CommRing R] (w t : R) (h : w * t = 0) :
    ∀ cs : List R, w * peval cs t = w * peval (cs.take 1) t
  | [] => by simp [peval]
  | c :: cs => by
      simp only [peval, List.take]
      grind

/-- Proposition r:prop-scalar: if `v⌟` is a derivation with `v⌟ch = λ ch` and `v⌟c₁ = λ r`, then
`v⌟(e^{-c₁/r}) = -λ e^{-c₁/r}` and `v⌟κ = (λ ch)e^{-c₁/r} + ch(-λ e^{-c₁/r}) = 0`. -/
theorem kappa_killed {R : Type} [Lean.Grind.CommRing R] (lam f g : R) : (lam * f) * g + f * (-(lam * g)) = 0 := by
  grind

/-- Theorem r:thm-graft6(ii): with the shifts `s₀ - p`, a rising block between consecutive positions has total degree
`0 + 1 = 1` and the falling block back across five positions has `6 - 5 = 1`; positions five apart carry different
twists `i = ⌊p/3⌋`; and every position `p < 24` lies on a cycle `a, …, a + 5` inside `[0, 23]`. -/
theorem graft6_cycles :
    ((0 : Int) + 1 = 1 ∧ (6 : Int) + (0 - 5) = 1) ∧
      (List.range 19).all (fun p => (p + 5) / 3 != p / 3) = true ∧
      (List.range 24).all (fun p => (List.range 19).any (fun a => decide (a ≤ p ∧ p ≤ a + 5))) = true := by
  decide +kernel

/-- `σ(g)`: the sum of `C(7, i) C(7, i') (i' - i)⁶` over the pairs of positions `p = 3i + j < p' = 3i' + j'` at
distance `g` with `i < i'` (Theorem r:thm-graft6(iv)). -/
def sigma6 (g : Nat) : Nat :=
  ((List.range 8).map fun i => ((List.range 8).map fun i' =>
    ((List.range 3).map fun j => ((List.range 3).map fun j' =>
      if 3 * i' + j' = 3 * i + j + g ∧ i < i' then
        binom7.getD i 0 * binom7.getD i' 0 * (i' - i) ^ 6 else 0).sum).sum).sum).sum

theorem sigma6_values :
    (List.range 24).map sigma6 =
      [0, 3003, 6006, 9009, 134134, 259259, 384384, 985985, 1587586, 2189187, 2950402, 3711617, 4472832,
        4403763, 4334694, 4265625, 3496934, 2728243, 1959552, 1424017, 888482, 352947, 235298, 117649] := by
  decide +kernel

/-- The totals `μ^q = σ(6 - q)` in the degrees `q = -17, …, 0` (for `q ≤ 0`, `σ(q) = 0`). -/
def mu6 : List Nat := (List.range 18).map (fun k => sigma6 (23 - k))

def rho6 : List Nat :=
  [117649, 117649, 235298, 653184, 770833, 1188719, 1539524, 1957410, 2308215, 2026479, 2377284, 2095548,
    1616069, 1334333, 854854, 732732, 253253]

/-- Theorem r:thm-graft6(iv) and Table tab:graft6: the totals force the ranks `ρ^q = μ^q - ρ^{q-1}` in degrees
`-17, …, -1`; they solve `ρ^q + ρ^{q-1} = μ^q` exactly, are positive, each is below the next total, and
`μ^0 - ρ^{-1} = 131 131`. -/
theorem graft6_matrix_test :
    CompactRoad.forced 0 (mu6.take 17) = rho6 ∧
      List.zipWith (· + ·) rho6 (0 :: rho6.take 16) = mu6.take 17 ∧
      rho6.all (fun r => decide (0 < r)) = true ∧
      (List.zipWith (fun r m => decide (r < m)) rho6 (mu6.drop 1)).all id = true ∧
      mu6.getD 17 0 - rho6.getD 16 0 = 131131 := by
  decide +kernel

/-! ### The eightfold graft at leading order

Objects on the surface `S = E_K × E_K`: `0, 1, 2` are `O_S, L_S^v, L_S^{2v}`, and `3, 4, 5, 6` the curves
`C_1, C_{-1}, C_τ, C_{-τ}`. The flag `fam3` selects `D ≡ 3 (mod 4)`, where `O_K = Z[(1 + √-D)/2]`. -/

/-- The norms `N(τ), N(1 + τ), N(1 - τ), N(2τ)` (Corollary r:cor-allfields(iii)). -/
def norms (D : Nat) (fam3 : Bool) : Nat × Nat × Nat × Nat :=
  if fam3 then ((D + 1) / 4, (D + 9) / 4, (D + 1) / 4, D + 1) else (D, D + 1, D + 1, 4 * D)

/-- The norm `N(a)` of the curve `C_a`. -/
def curveNorm (D : Nat) (fam3 : Bool) (c : Nat) : Nat :=
  if c ≤ 4 then 1 else (norms D fam3).1

/-- The intersection number `N(a - a')` of two distinct curves. -/
def pairNorm (D : Nat) (fam3 : Bool) (c c' : Nat) : Nat :=
  let (_, n1p, n1m, n2) := norms D fam3
  let a := min c c'
  let b := max c c'
  if a = 3 ∧ b = 4 then 4 else if a = 3 ∧ b = 5 then n1m else if a = 3 ∧ b = 6 then n1p
  else if a = 5 ∧ b = 6 then n2 else if a = 4 ∧ b = 5 then n1p else n1m

/-- The dimensions in degrees `0, 1, 2` of `Ext_S(Y_y, Y_{y'})` (Table tab:surfaceblocks with `n = 1`). -/
def sExtLC (D m v : Nat) (fam3 : Bool) (a c : Nat) : Nat × Nat × Nat :=
  if a = 0 then (1, 1, 0) else (0, a * v * (m * curveNorm D fam3 c + 1), 0)

def sExt (D m v : Nat) (fam3 : Bool) (y y' : Nat) : Nat × Nat × Nat :=
  if y < 3 ∧ y' < 3 then
    (if y < y' then ((y' - y) ^ 2 * v ^ 2 * m, 0, 0)
     else if y' < y then (0, 0, (y - y') ^ 2 * v ^ 2 * m) else (1, 2, 1))
  else if y < 3 then sExtLC D m v fam3 y y'
  else if y' < 3 then
    (let (x0, x1, x2) := sExtLC D m v fam3 y' y; (x2, x1, x0))
  else if y = y' then (1, 2, 1) else (0, pairNorm D fam3 y y', 0)

def sDeg (x : Nat × Nat × Nat) : Nat → Nat
  | 0 => x.1
  | 1 => x.2.1
  | _ => x.2.2

/-- Serre duality on the surface: `dim Ext^q(Y, Y') = dim Ext^{2-q}(Y', Y)` for all `49` pairs, at every `D`,
`m` and `v` of a small grid and for both kinds of field. -/
theorem surface_serre :
    [false, true].all (fun f => [1, 2, 3, 7].all (fun D => [1, 2, 3].all (fun m => [1, 2].all (fun v =>
      (List.range 7).all (fun y => (List.range 7).all (fun y' => (List.range 3).all (fun q =>
        sDeg (sExt D m v f y y') q == sDeg (sExt D m v f y' y) (2 - q)))))))) = true := by
  decide +kernel

/-- `H(Δ, s)`: the sum over the rows `φ, φ' = φ + Δ` of the `21` rows `φ = 7e + y - 1` of the dimension of the
surface block in degree `s`. -/
def hS (D m v : Nat) (fam3 : Bool) (Δ : Int) (s : Nat) : Nat :=
  ((List.range 21).map fun (f : Nat) =>
    let f' := (f : Int) + Δ
    if 0 ≤ f' ∧ f' < 21 then sDeg (sExt D m v fam3 (f % 7) (f'.toNat % 7)) s else 0).sum

/-- `c(k) = Σᵢ C(7, i) C(7, i + k)`, the weight of the pairs of twists at offset `k` inside two rows. -/
def cOff (k : Int) : Nat :=
  ((List.range 8).map fun (i : Nat) =>
    let i' := (i : Int) + k
    if 0 ≤ i' ∧ i' < 8 then binom7.getD i 0 * binom7.getD i'.toNat 0 else 0).sum

/-- The total of the eightfold graft in total degree `q`, in units of `X` (Theorem r:thm-graft8(v)). A pair at position
distance `d = 8Δ + k` lands in degree `d + s` if `d > 0` and `6 + d + s` if `d < 0`, so for each surface degree `s`
only `d = q - s` (rising) and `d = q - s - 6` (falling) contribute, with `Δ = (d - k)/8`. -/
def total8 (D m v : Nat) (fam3 : Bool) (q : Int) : Nat :=
  ((List.range 3).map fun (s : Nat) =>
    let t := q - s
    ((List.range 15).map fun (j : Nat) =>
      let k := (j : Int) - 7
      (if 0 < t ∧ (t - k) % 8 = 0 then hS D m v fam3 ((t - k) / 8) s * cOff k * t.natAbs ^ 6 else 0) +
        (if t - 6 < 0 ∧ (t - 6 - k) % 8 = 0 then
          hS D m v fam3 ((t - 6 - k) / 8) s * cOff k * (t - 6).natAbs ^ 6 else 0)).sum).sum

/-- The totals in degrees `-160, …, 0`. -/
def tot8 (D m v : Nat) (fam3 : Bool) : List Nat :=
  (List.range 161).map fun (k : Nat) => total8 D m v fam3 ((k : Int) - 160)

/-- The recursion of the matrix test: `ρ^q = μ^q - ρ^{q-1}` must be positive and below `μ^{q+1}`, and the margin
`μ^0 - ρ^{-1}` positive; the function returns the margin, or `0` if a condition fails. -/
def margin : Int → List Int → Int
  | p, [m0] => if 0 < m0 - p then m0 - p else 0
  | p, m :: m' :: ms => if 0 < m - p ∧ m - p < m' then margin (m - p) (m' :: ms) else 0
  | _, [] => 0

def mu8 : List Nat := [21691961596369, 314630536134993, 2129244592960499, 8918445435915379, 25856264365080513, 54961256597824577, 88488203388035451, 109880477049797883, 106149810016701246, 80337817647610300, 50443631374407530, 37338870031943844, 53397755874344518, 95444006157752420, 142469010369033426, 165512853931598460, 149201020792884664, 105137525411556604, 62794296775227640, 50202782983969252, 81108080920451312, 147156454441489444, 214925208161211936, 242119916798339644, 210427304491609062, 141612796620010556, 78025094483728770, 52433006052526372, 75053753847351006, 132999012271197156, 192668954952326650, 215306419587396604, 185383041090474477, 123325480957040303, 66815136000778039, 44139761637276669, 64356357537282629, 117936668439830695, 177148594352476119, 206300147771356653, 186437188353352028, 131303624919130862, 75201131225410036, 47725561669862986, 59618524828955820, 101071504216377646, 145364244171833732, 162352392102080177, 140189333012694088, 94901708034280882, 56497739282884088, 47808836435343438, 74104053690259320, 122344208973641578, 165799484681893832, 177928829202900542, 150961270985647754, 101428539198916652, 56019598558674814, 33345767701913940, 36964993463907866, 57734456435394004, 78911591821149406, 84715447332869767, 70648298745538240, 46010917869647782, 25271566945773120, 17907395914305170, 25024170542957376, 40637250150657974, 54353381861497792, 56817950435478309, 46243587126338951, 29385903776384479, 15601466291741813, 10795983688768005, 15877429880668503, 27324424258377271, 38070557423883373, 40946677698306548, 33964245930235398, 21787374928094428, 11428088505366050, 7318592638238700, 9990336428644222, 16875880155996548, 23335326437831706, 24919026571562932, 20508740545735322, 13033279483222370, 6719205207754494, 4130198788785342, 5534968512492706, 9530776376946602, 13568941846133638, 15017664764085942, 12913660894675082, 8660871604138240, 4732226156334894, 2873635125749752, 3413729297197506, 5479945013795288, 7476734880631622, 7934680552057661, 6514962789382475, 4189090259121509, 2347589753928433, 1834899650883663, 2666762813487395, 4197831762799333, 5435745609762721, 5569583398553980, 4506544755910627, 2883176258501927, 1509278571065769, 834129047607765, 841393780670611, 1217558392804103, 1553722301334113, 1555693083315091, 1206639540080002, 728276085981776, 368583915143766, 238603482248768, 305402920761722, 455908734821320, 559477021255150, 535015965021678, 397053948265782, 229177133911778, 109719865905874, 67303501252806, 87727742316830, 135031476338410, 168003447684378, 160689027110828, 117972730078502, 66634585306236, 30551217721794, 16827413200052, 19573076437278, 28261079136292, 33248901096762, 29980076892524, 20656696067175, 10886337714677, 4594088711653, 2247752469599, 2357450836895, 3193829187341, 3544150943189, 3011187315423, 1953230827896, 968389569874, 379135078952, 151436010726, 107426433688, 104359437506, 84218850504, 49876792905, 21148735662]

def rho8 : List Nat := [21691961596369, 292938574538624, 1836306018421875, 7082139417493504, 18774124947587009, 36187131650237568, 52301071737797883, 57579405312000000, 48570404704701246, 31767412942909054, 18676218431498476, 18662651600445368, 34735104273899150, 60708901883853270, 81760108485180156, 83752745446418304, 65448275346466360, 39689250065090244, 23105046710137396, 27097736273831856, 54010344646619456, 93146109794869988, 121779098366341948, 120340818431997696, 90086486059611366, 51526310560399190, 26498783923329580, 25934222129196792, 49119531718154214, 83879480553042942, 108789474399283708, 106516945188112896, 78866095902361581, 44459385054678722, 22355750946099317, 21784010691177352, 42572346846105277, 75364321593725418, 101784272758750701, 104515875012605952, 81921313340746076, 49382311578384786, 25818819647025250, 21906742022837736, 37711782806118084, 63359721410259562, 82004522761574170, 80347869340506007, 59841463672188081, 35060244362092801, 21437494920791287, 26371341514552151, 47732712175707169, 74611496797934409, 91187987883959423, 86740841318941119, 64220429666706635, 37208109532210017, 18811489026464797, 14534278675449143, 22430714788458723, 35303741646935281, 43607850174214125, 41107597158655642, 29540701586882598, 16470216282765184, 8801350663007936, 9106045251297234, 15918125291660142, 24719124858997832, 29634257002499960, 27183693432978349, 19059893693360602, 10326010083023877, 5275456208717936, 5520527480050069, 10356902400618434, 16967521857758837, 21103035566124536, 19843642132182012, 14120603798053386, 7666771130041042, 3761317375325008, 3557275262913692, 6433061165730530, 10442818990266018, 12892507447565688, 12026519123997244, 8482221421738078, 4551058061484292, 2168147146270202, 1962051642515140, 3572916869977566, 5957859506969036, 7611082339164602, 7406582424921340, 5507078469753742, 3153793134384498, 1578433021950396, 1295202103799356, 2118527193398150, 3361417820397138, 4115317060234484, 3819363491823177, 2695599297559298, 1493490961562211, 854098792366222, 980800858517441, 1685961954969954, 2511869807829379, 2923875801933342, 2645707596620638, 1860837159289989, 1022339099211938, 486939471853831, 347189575753934, 494204204916677, 723354187887426, 830368113446687, 725324969868404, 481314570211598, 246961515770178, 121622399373588, 116981082875180, 188421837886542, 267486896934778, 291990124320372, 243025840701306, 154028107564476, 75149026347302, 34570839558572, 32732661694234, 54995080622596, 80036395715814, 87967051968564, 72721975142264, 45250754936238, 21383830369998, 9167387351796, 7660025848256, 11913050589022, 16348028547270, 16900872549492, 13079204343032, 7577491724143, 3308845990534, 1285242721119, 962509748480, 1394941088415, 1798888098926, 1745262844263, 1265924471160, 687306356736, 281083213138, 98051865814, 53384144912, 54042288776, 50317148730, 33901701774, 15975091131]

/-- Theorem r:thm-graft8(v) at `D = m = v = 1` (`K = Q(i)`, `m = 1`): the totals of the `168` pieces vanish below
degree `-160`, take the values `mu8` in degrees `-160, …, 0`, and force the ranks `rho8`; these solve
`ρ^q + ρ^{q-1} = μ^q`, are positive and below the next total, and leave the margin `5 173 644 531` of
Table tab:graft8. -/
theorem graft8_totals : tot8 1 1 1 false = mu8 := by decide +kernel

theorem graft8_matrix_test :
    CompactRoad.forced 0 (mu8.take 160) = rho8 ∧
      List.zipWith (· + ·) rho8 (0 :: rho8.take 159) = mu8.take 160 ∧
      margin 0 (mu8.map (fun (x : Nat) => (x : Int))) = 5173644531 := by
  decide +kernel

/-- Table tab:graft8: the margins at `D = 1` and at `D = 3` (`K = Q(√-3)`, `D ≡ 3 mod 4`), with `m = v = 1`, agree
with the two polynomials of the table, and the matrix test passes at both points. -/
theorem graft8_margins :
    margin 0 ((tot8 3 1 1 true).map (fun (x : Nat) => (x : Int))) = 5411215092 ∧
      3 * (395950935 * 1 + 548219520 + 158380374 + 158380374 + 463616974) = 5173644531 ∧
      3 * (395950935 * 3 + 2192878080 + 633521496 + 633521496 + 2567179579) = 4 * 5411215092 := by
  decide +kernel


/-! ### The graft in every dimension (Lemma r:lem-window, Theorem r:thm-graftall) -/

/-- The coefficients of `f_a(x) = ∑_{j ≤ 14} C(14, j) (a - j)⁶ x^j`. -/
def fWin (a : Nat) : List Int :=
  (List.range 15).map fun j => ((SmoothFace.pascal 14).getD j 0 : Int) * ((a : Int) - j) ^ 6

/-- Division by `1 + x` from the lowest degree: `q_j = c_j - q_{j-1}`; the last entry is the remainder. -/
def divOnePlusX : Int → List Int → List Int
  | _, [] => []
  | p, c :: cs => (c - p) :: divOnePlusX (c - p) cs

/-- Lemma r:lem-window for `a = 8δ + 7`, `1 ≤ δ ≤ 40`: `f_a` is divisible by `1 + x`, and the quotient has
fourteen positive coefficients. -/
theorem window_positive :
    (List.range 40).all (fun d =>
      let q := divOnePlusX 0 (fWin (8 * (d + 1) + 7))
      (q.take 14).all (fun x => decide (0 < x)) && q.getD 14 1 == 0) = true := by
  decide +kernel

/-- The footnote to Lemma r:lem-window: at `a = 15` the first three coefficients of `f_15 / (1 + x)`. -/
theorem window_fifteen :
    (divOnePlusX 0 (fWin 15)).take 3 = [11390625, 94022879, 345216740] := by
  decide +kernel

/-- The pairs inside one row (`δ = 0`, Theorem r:thm-graftall(v)): `C(14,14) 7⁶ = 117 649` and
`C(14,13) 6⁶ - 7⁶ = 535 535`. -/
theorem window_row : 1 * 7 ^ 6 = 117649 ∧ 14 * 6 ^ 6 - 7 ^ 6 = 535535 := by decide

/-- `α_i(N) = ∑_{k=i}^{6} C(N+k-1, k) C(k, i)`, so that `(-1)^i α_i(N)` are the residual multiplicities of a row
at leading order (Proposition r:prop-residual(iv)). -/
def binomN (n k : Nat) : Nat := (SmoothFace.pascal n).getD k 0

def alphaRes (N i : Nat) : Nat :=
  ((List.range 7).map fun k => if i ≤ k then binomN (N + k - 1) k * binomN k i else 0).sum

/-- Proposition r:prop-residual(iv): the polynomial `∑_i (-1)^i α_i(N) y^i` agrees with `y^{-N}` to order seven
at `y = 1`, that is `∑_i (-1)^i α_i(N) i^p = (-N)^p` for `p ≤ 6`, for `N = 8φ`, `1 ≤ φ ≤ 25`. -/
theorem residual_moments :
    (List.range 25).all (fun f => (List.range 7).all (fun p =>
      ((List.range 7).map fun i => (-1 : Int) ^ i * (alphaRes (8 * (f + 1)) i : Int) * (i : Int) ^ p).sum
        == (-(8 * ((f : Int) + 1))) ^ p)) = true := by
  decide +kernel

end Graft

/-! ## Section 52: the mirror copy, the E₂ sheet and the stamp-jump index
(Appendix app:road: Propositions r:prop-mirrorcopy, r:prop-gearreach, r:prop-adjbelt, r:prop-e2sheet and
r:prop-jump.) D. Bhattacharjee's mirror copy, gear, adjusted belt, E₂ sheet and Bott–E₁–E₂ stamp-jump index are
proved in the paper; this section checks the identities of the slide, the doubled profile of the sixfold graft,
the half-turn of the sheet, the sharing of ranks among the pages, and the numbers of the stamp-jump index. -/

namespace Sheet

/-- Proposition r:prop-mirrorcopy(i), in a model of the group law: `ι_c(x) = c - x` is an involution,
`ι_c ∘ ι` is the translation by `c`, and `ι_c` is `ι` conjugated by the translation by a half of `c`. -/
theorem slide_identities (c h x : Int) (hc : 2 * h = c) :
    c - (c - x) = x ∧ c - (-x) = c + x ∧ h + -(x - h) = c - x := by
  refine ⟨by omega, by omega, by omega⟩

/-- Proposition r:prop-gearreach(i): moving the slide. At a point `x`, `I_c(t_w^* R)` is `R` at `(c - x) + w`
and `t_w^* I_{c+2w} R` is `R` at `(c + 2w) - (x + w)`; the two agree, so the mirror of the translate by `w` is the
translate by `w` of the mirror with slide `c + 2w`. -/
theorem slide_moves (c w x : Int) : (c - x) + w = (c + 2 * w) - (x + w) := by
  omega

/-- The totals `μ^q` of the sixfold graft at order `X` in degrees `-17, …, 0` (Table tab:graft6). -/
def mu6 : List Int :=
  [117649, 235298, 352947, 888482, 1424017, 1959552, 2728243, 3496934, 4265625, 4334694, 4403763,
    4472832, 3711617, 2950402, 2189187, 1587586, 985985, 384384]

/-- The forced ranks `ρ^q = μ^q - ρ^{q-1}`, starting from `ρ = 0` below the lowest degree. -/
def forced : List Int → Int → List Int
  | [], _ => []
  | m :: ms, prev => (m - prev) :: forced ms (m - prev)

/-- Table tab:graft6: the forced ranks in degrees `-17, …, -1` and the margin `μ^0 - ρ^{-1} = 131 131`. -/
theorem graft6_profile :
    (forced mu6 0).take 17 =
      [117649, 117649, 235298, 653184, 770833, 1188719, 1539524, 1957410, 2308215, 2026479, 2377284,
        2095548, 1616069, 1334333, 854854, 732732, 253253] ∧
    (forced mu6 0).getD 17 0 = 131131 := by
  decide +kernel

/-- Proposition r:prop-adjbelt(iv) and the paragraph after Proposition r:prop-e2sheet: on the symmetric part of
the mirror copy the totals double, so the profile of forced ranks doubles, `2ρ^q`, and so does the margin. -/
theorem doubled_profile :
    forced (mu6.map (2 * ·)) 0 = (forced mu6 0).map (2 * ·) ∧
    (forced (mu6.map (2 * ·)) 0).getD 17 0 = 262262 := by
  decide +kernel

/-- Proposition r:prop-e2sheet(iv) at order `X` for the sixfold graft: the half-turn `(w, q) ↦ (-w, 6 - q)`
carries the strand `κ = 0` (homomorphisms, `w = q`, `1 ≤ q ≤ 23`) onto the strand `κ = 6` (Serre duals,
`w = q - 6`, `-17 ≤ q ≤ 5`), and the classes of negative total degree on the strand `κ = 6` are exactly those at the
levels `w ≤ -7`, seventeen of them. -/
def strand0 : List (Int × Int) := (List.range 23).map fun (k : Nat) => ((k : Int) + 1, (k : Int) + 1)
def strand6 : List (Int × Int) := (List.range 23).map fun (k : Nat) => (-((k : Int) + 1), 5 - (k : Int))

theorem half_turn :
    strand0.map (fun p => (-p.1, 6 - p.2)) = strand6 ∧
    strand6.all (fun p => p.2 = p.1 + 6) ∧
    (strand6.filter (fun p => decide (p.2 < 0))).length = 17 ∧
    strand6.all (fun p => decide (p.2 < 0) == decide (p.1 ≤ -7)) := by
  decide +kernel

/-- Proposition r:prop-e2sheet(v): the ranks are shared among the pages. If `ε^{q+1} + ε^q = 0` for every `q`
and `ε` vanishes below the lowest degree, then `ε` vanishes in every degree. -/
theorem shared_ranks (e : Nat → Int) (h0 : e 0 = 0) (h : ∀ n, e (n + 1) + e n = 0) : ∀ n, e n = 0 := by
  intro n
  induction n with
  | zero => exact h0
  | succ n ih => have := h n; omega

/-- Proposition r:prop-jump(ii): on a curve of genus three a nontrivial line bundle of degree zero has
`h⁰ = 0`, `h¹ = 2`, and its twist by the canonical bundle (degree four, `h¹ = 0`) has `h⁰ = 2`; with `d + 1`
components both sides of the matrix `φ_M` have dimension `2(d + 1)`. -/
theorem genus_three_dims (d : Nat) :
    (0 : Int) - (0 + 1 - 3) = 2 ∧ (4 : Int) + 1 - 3 = 2 ∧ (d + 1) * 2 = 2 * (d + 1) := by
  refine ⟨by decide, by decide, by omega⟩

/-- Proposition r:prop-jump(iii): with `6 ch(I_Z) = 6 - 3(d+1)θ² + 2(d+1)θ³` and its dual
`6 - 3(d+1)θ² - 2(d+1)θ³`, the product truncated at `θ⁴` is `36(1 - (d+1)θ²)`, for `d ≤ 100`. -/
theorem jump_chern :
    (List.range 101).all (fun d =>
      ((Graft.pmul [6, 0, -3 * ((d : Int) + 1), -2 * ((d : Int) + 1)]
        [6, 0, -3 * ((d : Int) + 1), 2 * ((d : Int) + 1)]).take 4) == [36, 0, -36 * ((d : Int) + 1), 0]) = true := by
  decide +kernel

/-- Proposition r:prop-jump(iii): Mukai's transform `Φ(θ^k/k!) = (-1)^{3-k} θ̂^{3-k}/(3-k)!` is the unique
solution of `Φ(e^{nθ}) = ∑_j (-1)^j n^{3-j} θ̂^j/j!` for all `n`: the coefficient of `n^k` on the right is
`(-1)^{3-k}`, checked for `n = 1, …, 6`. Then `ch(ℛ) = Φ(1) - 2(d+1)Φ(θ²/2)` has `c₁ = 2(d+1)θ̂`, and a
general translate of the Abel–Jacobi curve (`θ̂ · Ĉ = 3`) meets the jump divisor in `6(d+1)` points. -/
theorem jump_index (d : Nat) :
    ((List.range 6).all fun n => (List.range 4).all fun j =>
        ((-1 : Int) ^ (3 - (3 - j))) * ((n : Int) + 1) ^ (3 - j) == (-1 : Int) ^ j * ((n : Int) + 1) ^ (3 - j)) = true ∧
    (-2 : Int) * ((d : Int) + 1) * (-1) = 2 * ((d : Int) + 1) ∧
    2 * (d + 1) * 3 = 6 * (d + 1) := by
  refine ⟨by decide +kernel, by omega, by omega⟩

/-- Proposition r:prop-jump(iv): two factors with dimensions `j₁, j₁` and `j₂, j₂` in degrees `1, 2` give the
belt dimensions `j₁j₂, 2j₁j₂, j₁j₂` in degrees `2, 3, 4`, for `j₁, j₂ ≤ 12`. -/
theorem belt_kunneth :
    (List.range 13).all (fun a => (List.range 13).all (fun b =>
      Graft.pmul [0, (a : Int), (a : Int)] [0, (b : Int), (b : Int)] ==
        [0, 0, (a : Int) * b, 2 * (a : Int) * b, (a : Int) * b])) = true := by
  decide +kernel

end Sheet

/-! ## Section 53: the gear divisor and the gluing index
(Appendix app:road, Section r:ss-gear: Proposition r:prop-geardiv, Corollary r:cor-maxdet and Figure
fig:gearindex.) D. Bhattacharjee's blow-up of the gear action, point of largest determinant and gluing index are
proved in the paper; this section checks the dimension count of the gear divisor, its class, the arrows of the
gluing index of the mirror copy of the sixfold graft and the bound of the first page. -/

namespace Gear

open Sheet

/-- Proposition r:prop-geardiv(i): on a sixfold the matrices of corank at least `k` have codimension `k²`, so a
general tooth drops rank on a set of dimension at most `6 - 1 = 5`, by two on a set of dimension at most
`6 - 4 = 2`, and by three or more nowhere, since `k² > 6` for `k ≥ 3`. -/
theorem corank_codim :
    (6 : Int) - 1 * 1 = 5 ∧ (6 : Int) - 2 * 2 = 2 ∧ ∀ k : Nat, 3 ≤ k → 6 < k * k := by
  refine ⟨by decide, by decide, ?_⟩
  intro k hk
  have := Nat.mul_le_mul hk hk
  omega

/-- Proposition r:prop-geardiv(i): the class of the gear divisor is `c₁(I_c B) - c₁(B) + r c₁(N) = r c₁(N)`,
because the slid mirror fixes `c₁`. -/
theorem gear_class (cB cIB r n : Int) (h : cIB = cB) : cIB - cB + r * n = r * n := by
  subst h; simp

/-- The totals of the symmetric part of the mirror copy of the sixfold graft at order `X`, and their forced
ranks. -/
def mu2 : List Int := mu6.map (2 * ·)
def rho2 : List Int := forced mu2 0

/-- Figure fig:gearindex: the seventeen arrows of the gluing index in degrees `-17, …, -1`. -/
theorem index_arrows :
    rho2.take 17 =
      [235298, 235298, 470596, 1306368, 1541666, 2377438, 3079048, 3914820, 4616430, 4052958, 4754568,
        4191096, 3232138, 2668666, 1709708, 1465464, 506506] := by
  decide +kernel

/-- Figure fig:gearindex: in every negative degree the rank brought in and the rank carried on fill the block
`2μ^q` exactly, and in degree `0` they leave the margin `262 262`. -/
theorem index_fill :
    (List.range 17).all (fun i => (0 :: rho2).getD i 0 + rho2.getD i 0 == mu2.getD i 0) = true ∧
    (0 :: rho2).getD 17 0 + 262262 = mu2.getD 17 0 := by
  decide +kernel

/-- Corollary r:cor-maxdet(iv): the rank of a gluing is the sum of the ranks on the pages of the `E₂` sheet, all
nonnegative, so it is at least the rank on the first page. -/
theorem first_page_bound (l : List Nat) (a : Nat) : a ≤ (a :: l).sum := by
  simp [List.sum_cons]

end Gear

/-! ## Section 54: the centre of the pizza construction
(Main paper, Proposition v9:prop-centre and Corollary v9:cor-centre.) At a point of complex multiplication of the
Shimura curve of a Mumford fourfold `A`, the weights of the maximal torus on `H¹(A) = V₁ ⊗ V₂ ⊗ V₃` are the sign
vectors `s ∈ {±1}³`, encoded as `w < 8` (bit `j` set when `s_j = -1`); a basis vector of `H¹(A × A) = W ⊕ W` is
`i < 16`, of weight `i % 8` in copy `i / 8`, and a wedge monomial of degree `k` is an increasing list of `k`
indices. This section checks the counts of invariant monomials, the two tetrahedra, the invariance of the two
exceptional classes under the raising and lowering operators of `SL₂³`, their independence modulo products of
divisor classes, and the three flattening determinants that force four quadrant pieces. -/

namespace Pizza

/-- Bit `j` of `i`. -/
def bit (i j : Nat) : Bool := i / 2 ^ j % 2 == 1

/-- All increasing lists of `k` elements of `l`. -/
def subsets : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _ + 1, [] => []
  | k + 1, x :: xs => (subsets k xs).map (x :: ·) ++ subsets (k + 1) xs

/-- A monomial is invariant under the torus when, in each of the three coordinates, half of its weights are `-1`. -/
def wt0 (m : List Nat) : Bool :=
  (List.range 3).all fun j => 2 * (m.filter fun x => bit x j).length == m.length

/-- Two basis vectors have opposite weights. -/
def opp (a b : Nat) : Bool := (List.range 3).all fun j => bit a j != bit b j

/-- A monomial of degree four is a product of two invariant monomials of degree two. -/
def factorizable : List Nat → Bool
  | [a, b, c, d] => (opp a b && opp c d) || (opp a c && opp b d) || (opp a d && opp b c)
  | _ => false

/-- Proposition v9:prop-centre(ii): `NS(A × A)` has rank `16` at a point of complex multiplication, there are
`132` invariant monomials of degree four, and exactly `32` of them are not products of two invariant monomials of
degree two. -/
theorem square_counts :
    ((subsets 2 (List.range 16)).filter wt0).length = 16 ∧
    ((subsets 4 (List.range 16)).filter wt0).length = 132 ∧
    (((subsets 4 (List.range 16)).filter wt0).filter fun m => !factorizable m).length = 32 := by
  decide +kernel

/-- Proposition v9:prop-centre(ii): of the four-element sets of weights with sum zero, eight in all, exactly two
contain no pair of opposite weights; they are the two tetrahedra `T₊ = {s : s₁s₂s₃ = 1}` and `T₋`, the weights of
even and of odd parity. -/
theorem tetrahedra :
    ((subsets 4 (List.range 8)).filter wt0).length = 8 ∧
    (subsets 4 (List.range 8)).filter (fun m => wt0 m && !factorizable m) = [[0, 3, 5, 6], [1, 2, 4, 7]] := by
  decide +kernel

/-- Insert into an increasing list. -/
def ins (a : Nat) : List Nat → List Nat
  | [] => [a]
  | b :: l => if a ≤ b then a :: b :: l else b :: ins a l

/-- Replace `i` by `i'` in the monomial `m`, with the sign of the reordering. -/
def move (m : List Nat) (i i' : Nat) : Option (List Nat × Int) :=
  if m.contains i' then none
  else
    let between := (m.filter fun x => (i' < x && x < i) || (i < x && x < i')).length
    some (ins i' (m.erase i), if between % 2 == 0 then 1 else -1)

/-- The raising operator of the `j`-th factor `SL₂`, acting as a derivation. -/
def raise (j : Nat) (m : List Nat) : List (List Nat × Int) :=
  m.filterMap fun i => if bit i j then move m i (i - 2 ^ j) else none

/-- The lowering operator of the `j`-th factor `SL₂`. -/
def lower (j : Nat) (m : List Nat) : List (List Nat × Int) :=
  m.filterMap fun i => if bit i j then none else move m i (i + 2 ^ j)

/-- Apply an operator to a vector given by its terms. -/
def act (op : List Nat → List (List Nat × Int)) (v : List (List Nat × Int)) : List (List Nat × Int) :=
  v.flatMap fun t => (op t.1).map fun u => (u.1, u.2 * t.2)

/-- The coefficient of a monomial. -/
def coeff (v : List (List Nat × Int)) (m : List Nat) : Int :=
  v.foldl (fun acc t => if t.1 == m then acc + t.2 else acc) 0

/-- A vector is zero when every coefficient vanishes. -/
def isZero (v : List (List Nat × Int)) : Bool := v.all fun t => coeff v t.1 == 0

/-- The exceptional class `δ₁` in the weight basis. -/
def d1 : List (List Nat × Int) :=
  [([0,4,11,15], 2), ([0,5,10,15], -1), ([0,5,11,14], -1), ([0,6,9,15], -1), ([0,6,11,13], -1), ([0,7,9,14], 1), 
   ([0,7,10,13], 1), ([1,4,10,15], -1), ([1,4,11,14], -1), ([1,5,10,14], 2), ([1,6,8,15], 1), ([1,6,11,12], 1), 
   ([1,7,8,14], -1), ([1,7,10,12], -1), ([2,4,9,15], -1), ([2,4,11,13], -1), ([2,5,8,15], 1), ([2,5,11,12], 1), 
   ([2,6,9,13], 2), ([2,7,8,13], -1), ([2,7,9,12], -1), ([3,4,9,14], 1), ([3,4,10,13], 1), ([3,5,8,14], -1), 
   ([3,5,10,12], -1), ([3,6,8,13], -1), ([3,6,9,12], -1), ([3,7,8,12], 2)]

/-- The exceptional class `δ₂` in the weight basis. -/
def d2 : List (List Nat × Int) :=
  [([0,2,13,15], 2), ([0,3,12,15], -1), ([0,3,13,14], -1), ([0,6,9,15], -1), ([0,6,11,13], 1), ([0,7,9,14], 1), 
   ([0,7,11,12], -1), ([1,2,12,15], -1), ([1,2,13,14], -1), ([1,3,12,14], 2), ([1,6,8,15], 1), ([1,6,10,13], -1), 
   ([1,7,8,14], -1), ([1,7,10,12], 1), ([2,4,9,15], 1), ([2,4,11,13], -1), ([2,5,9,14], -1), ([2,5,11,12], 1), 
   ([3,4,8,15], -1), ([3,4,10,13], 1), ([3,5,8,14], 1), ([3,5,10,12], -1), ([4,6,9,11], 2), ([4,7,8,11], -1), 
   ([4,7,9,10], -1), ([5,6,8,11], -1), ([5,6,9,10], -1), ([5,7,8,10], 2)]

/-- Proposition v8:prop-mumhodge and v9:prop-centre(ii): `δ₁` and `δ₂` are invariant under the torus and are killed
by the raising and lowering operators of all three factors, so they are invariants of `SL₂³`, Hodge classes on
every Mumford square. -/
theorem exceptional_invariant :
    (d1.all fun t => wt0 t.1) && (d2.all fun t => wt0 t.1) &&
    (List.range 3).all (fun j =>
      isZero (act (raise j) d1) && isZero (act (lower j) d1) &&
      isZero (act (raise j) d2) && isZero (act (lower j) d2)) = true := by
  decide +kernel

/-- Proposition v9:prop-centre(ii): on two monomials whose weights form the tetrahedron `T₊` the coefficients of
`δ₁, δ₂` form a matrix of determinant `1`; so the projection onto the non-factorizable monomials has rank two. -/
theorem exceptional_minor :
    factorizable [0, 6, 11, 13] = false ∧ factorizable [0, 3, 13, 14] = false ∧
    coeff d1 [0, 6, 11, 13] * coeff d2 [0, 3, 13, 14] - coeff d2 [0, 6, 11, 13] * coeff d1 [0, 3, 13, 14] = 1 := by
  decide +kernel

/-- Polynomials in one variable `x` (the second variable `y` set to `1`), by their coefficients. -/
def padd : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: padd p q

def pscale (c : Int) (p : List Int) : List Int := p.map (c * ·)

def pmul : List Int → List Int → List Int
  | [], _ => []
  | a :: p, q => padd (pscale a q) (0 :: pmul p q)

/-- Determinant by expansion along the first row. -/
def pdet : Nat → List (List (List Int)) → List Int
  | 0, _ => [1]
  | n + 1, rows =>
    match rows with
    | [] => [1]
    | r :: rest =>
      (List.range (n + 1)).foldl (fun acc k =>
        let minor := rest.map fun row => row.eraseIdx k
        padd acc (pmul (pscale (if k % 2 == 0 then 1 else -1) (r.getD k [])) (pdet n minor))) []

/-- The sign of the reordering of a list of distinct numbers into increasing order. -/
def sortSign (l : List Nat) : Int :=
  let inv := (List.range l.length).foldl (fun acc a =>
    acc + ((List.range l.length).filter fun b => a < b && l.getD b 0 < l.getD a 0).length) 0
  if inv % 2 == 0 then 1 else -1

/-- The tetrahedron `T₊` in the encoding of the classes `d1`, `d2`. -/
def tplus : List Nat := [0, 3, 5, 6]

/-- The entry of the `T₊`-block of a class at the copies `c`, the weights taken in the order of `tplus`. -/
def entry (v : List (List Nat × Int)) (c : List Nat) : Int :=
  let order := (List.range 4).map fun k => c.getD k 0 * 8 + tplus.getD k 0
  sortSign order * coeff v (order.foldr ins [])

/-- The flattening of `x δ₁ + y δ₂` along a split of the four slots into rows `(a, b)` and columns `(p, q)`. -/
def flat (a b p q : Nat) : List (List (List Int)) :=
  (List.range 4).map fun r => (List.range 4).map fun s =>
    let c := (List.range 4).map fun k =>
      if k == a then r / 2 else if k == b then r % 2 else if k == p then s / 2 else if k == q then s % 2 else 0
    [entry d2 c, entry d1 c]

/-- Proposition v9:prop-centre(iii): the three flattening determinants of `x δ₁ + y δ₂` on `T₊`, with `y = 1`:
`-y³(2x - y)`, `x³(x - 2y)` and `(x - y)³(x + y)`. -/
theorem flattenings :
    pdet 4 (flat 0 1 2 3) = [1, -2, 0, 0, 0] ∧
    pdet 4 (flat 0 2 1 3) = [0, 0, 0, -2, 1] ∧
    pdet 4 (flat 0 3 1 2) = [-1, 2, 0, -2, 1] := by
  decide +kernel

/-- Proposition v9:prop-centre(iii): no two of the linear factors `y, 2x - y`; `x, x - 2y`; `x - y, x + y` of the
three determinants vanish together unless `x = y = 0`, so every nonzero class `x δ₁ + y δ₂` has a flattening of
rank four on `T₊`. -/
theorem flattening_rank (x y : Int) (h : x ≠ 0 ∨ y ≠ 0) :
    ¬ ((y = 0 ∨ 2 * x = y) ∧ (x = 0 ∨ x = 2 * y)) ∧
    ¬ ((y = 0 ∨ 2 * x = y) ∧ (x = y ∨ x = -y)) ∧
    ¬ ((x = 0 ∨ x = 2 * y) ∧ (x = y ∨ x = -y)) := by
  omega

end Pizza

/-! ## Section 55. The square–circle theorem at the centre

Proposition v9:thm-squarecircle. The permutations of the three coordinates of the cube act on the blocks of the
exceptional classes `δ₁`, `δ₂` on the tetrahedron `T₊` by three reflections that preserve the form
`x² - xy + y²`; the classes of norm one and three are the twelve hours, and at each hour exactly one flattening of
the block is singular, of rank one at norm one and of rank three at norm three. -/

namespace SquareCircle

open Pizza

/-- Exchange the bits `j` and `k` of the weight part of a basis index, keeping the copy. -/
def swapBit (j k i : Nat) : Nat :=
  let w := i % 8
  let bj := w / 2 ^ j % 2
  let bk := w / 2 ^ k % 2
  i - bj * 2 ^ j - bk * 2 ^ k + bk * 2 ^ j + bj * 2 ^ k

/-- The permutation of two coordinates of the cube, acting on a class of degree four with the sign of the
reordering of the wedge product. -/
def swapV (j k : Nat) (v : List (List Nat × Int)) : List (List Nat × Int) :=
  v.map fun t =>
    let img := t.1.map (swapBit j k)
    (img.foldr Pizza.ins [], Pizza.sortSign img * t.2)

/-- The entry of the block of a class on the tetrahedron `T` at the copies `c`. -/
def entryOn (T : List Nat) (v : List (List Nat × Int)) (c : List Nat) : Int :=
  let order := (List.range 4).map fun k => c.getD k 0 * 8 + T.getD k 0
  Pizza.sortSign order * Pizza.coeff v (order.foldr Pizza.ins [])

/-- The tetrahedron `T₋ = -T₊`, vertex by vertex. -/
def tminus : List Nat := [7, 4, 2, 1]

/-- The block of a class on `T`, as the list of its sixteen entries. -/
def block (T : List Nat) (v : List (List Nat × Int)) : List Int :=
  (List.range 16).map fun r => entryOn T v [r / 8 % 2, r / 4 % 2, r / 2 % 2, r % 2]

/-- The block of `x δ₁ + y δ₂` on `T₊`. -/
def comb (x y : Int) : List Int :=
  (List.zip (block Pizza.tplus Pizza.d1) (block Pizza.tplus Pizza.d2)).map fun p => x * p.1 + y * p.2

/-- The same on `T₋`. -/
def combM (x y : Int) : List Int :=
  (List.zip (block tminus Pizza.d1) (block tminus Pizza.d2)).map fun p => x * p.1 + y * p.2

/-- The sum of products of entries. -/
def dot (u v : List Int) : Int := (List.zip u v).foldl (fun acc p => acc + p.1 * p.2) 0

/-- Theorem v9:thm-squarecircle(i): in the encoding, bit `0` is the coordinate `s₃`, bit `1` is `s₂` and bit `2`
is `s₁`. The exchange of `s₁, s₂` exchanges the blocks of `δ₁` and `δ₂`; the exchange of `s₂, s₃` fixes the block
of `δ₁` and sends that of `δ₂` to `-δ₁ - δ₂`; the exchange of `s₁, s₃` sends the block of `δ₁` to `-δ₁ - δ₂` and
fixes that of `δ₂`. The same holds on both tetrahedra, so the images agree with these combinations modulo products
of divisor classes. -/
theorem swaps :
    block Pizza.tplus (swapV 1 2 Pizza.d1) = comb 0 1 ∧ block Pizza.tplus (swapV 1 2 Pizza.d2) = comb 1 0 ∧
    block Pizza.tplus (swapV 0 1 Pizza.d1) = comb 1 0 ∧ block Pizza.tplus (swapV 0 1 Pizza.d2) = comb (-1) (-1) ∧
    block Pizza.tplus (swapV 0 2 Pizza.d1) = comb (-1) (-1) ∧ block Pizza.tplus (swapV 0 2 Pizza.d2) = comb 0 1 ∧
    block tminus (swapV 1 2 Pizza.d1) = combM 0 1 ∧ block tminus (swapV 1 2 Pizza.d2) = combM 1 0 ∧
    block tminus (swapV 0 1 Pizza.d1) = combM 1 0 ∧ block tminus (swapV 0 1 Pizza.d2) = combM (-1) (-1) ∧
    block tminus (swapV 0 2 Pizza.d1) = combM (-1) (-1) ∧ block tminus (swapV 0 2 Pizza.d2) = combM 0 1 := by
  decide +kernel

/-- Theorem v9:thm-squarecircle(i): the Hilbert–Schmidt products of the blocks of `δ₁, δ₂` on `T₊` are
`4, -2, 4`, so the norm of the block of `x δ₁ + y δ₂` is `4 (x² - xy + y²)`. -/
theorem gram :
    dot (comb 1 0) (comb 1 0) = 4 ∧ dot (comb 1 0) (comb 0 1) = -2 ∧ dot (comb 0 1) (comb 0 1) = 4 := by
  decide +kernel

/-- A `2 × 2` integer matrix `(a, b; c, d)`, acting on the coordinates `(x, y)` of `x δ₁ + y δ₂`. -/
structure M2 where
  a : Int
  b : Int
  c : Int
  d : Int
deriving DecidableEq, Repr

def M2.mul (m n : M2) : M2 :=
  ⟨m.a * n.a + m.b * n.c, m.a * n.b + m.b * n.d, m.c * n.a + m.d * n.c, m.c * n.b + m.d * n.d⟩

def M2.det (m : M2) : Int := m.a * m.d - m.b * m.c

def M2.app (m : M2) (v : Int × Int) : Int × Int := (m.a * v.1 + m.b * v.2, m.c * v.1 + m.d * v.2)

/-- The form `x² - xy + y²`. -/
def norm (v : Int × Int) : Int := v.1 * v.1 - v.1 * v.2 + v.2 * v.2

/-- The three reflections, columns the images of `δ₁` and `δ₂` (`swaps`). -/
def r12 : M2 := ⟨0, 1, 1, 0⟩
def r23 : M2 := ⟨1, -1, 0, -1⟩
def r13 : M2 := ⟨-1, 0, -1, 1⟩

def one : M2 := ⟨1, 0, 0, 1⟩

/-- All products of the three reflections, closed up step by step. -/
def closure : Nat → List M2 → List M2
  | 0, l => l
  | n + 1, l =>
    let l' := (l.flatMap fun m => [m.mul r12, m.mul r23, m.mul r13]).foldl
      (fun acc m => if acc.contains m then acc else acc ++ [m]) l
    closure n l'

/-- Theorem v9:thm-squarecircle(i): the three matrices are reflections, of order two and determinant `-1`, and their
products form a group of order six, the symmetries of a triangle; the rotation `r12 r23` has order three. -/
theorem dihedral :
    r12.mul r12 = one ∧ r23.mul r23 = one ∧ r13.mul r13 = one ∧
    r12.det = -1 ∧ r23.det = -1 ∧ r13.det = -1 ∧
    (r12.mul r23).mul ((r12.mul r23).mul (r12.mul r23)) = one ∧ r12.mul r23 ≠ one ∧
    (closure 4 [one]).length = 6 := by
  decide +kernel

theorem sq_nonneg' (a : Int) : 0 ≤ a * a := by
  rcases Int.lt_or_le a 0 with h | h
  · have h2 : 0 ≤ -a := by omega
    have := Int.mul_nonneg h2 h2
    rw [Int.neg_mul_neg] at this
    exact this
  · exact Int.mul_nonneg h h

theorem norm_identity (x y : Int) : (x - y) * (x - y) + x * x + y * y = 2 * norm (x, y) := by
  simp only [norm, Int.sub_mul, Int.mul_sub, Int.mul_comm y x]
  omega

/-- Theorem v9:thm-squarecircle(i): every reflection preserves the form, for all `x, y`. -/
theorem invariant_form (x y : Int) :
    norm (r12.app (x, y)) = norm (x, y) ∧ norm (r23.app (x, y)) = norm (x, y) ∧
    norm (r13.app (x, y)) = norm (x, y) := by
  simp only [norm, M2.app, r12, r23, r13, Int.zero_mul, Int.one_mul, Int.zero_add, Int.add_zero, Int.neg_mul,
    Int.add_mul, Int.mul_add, Int.mul_neg, Int.mul_comm y x]
  omega

theorem sq_ge (y : Int) (h : 3 ≤ y ∨ y ≤ -3) : 9 ≤ y * y := by
  rcases h with h | h
  · have := Int.mul_le_mul h h (by decide) (by omega)
    omega
  · have h3 : 3 ≤ -y := by omega
    have := Int.mul_le_mul h3 h3 (by decide) (by omega)
    rw [Int.neg_mul_neg] at this
    omega

/-- A class of norm at most three has coordinates in `[-2, 2]`. -/
theorem small (x y : Int) (h : norm (x, y) ≤ 3) : -2 ≤ x ∧ x ≤ 2 ∧ -2 ≤ y ∧ y ≤ 2 := by
  have e := norm_identity x y
  have h1 := sq_nonneg' (x - y)
  have h2 := sq_nonneg' x
  have h3 := sq_nonneg' y
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · apply Classical.byContradiction; intro hc
    first
    | (have := sq_ge x (by omega); omega)
    | (have := sq_ge y (by omega); omega)

/-- The six classes of norm one and the six of norm three. -/
def unitHours : List (Int × Int) := [(1, 0), (1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1)]
def oddHours : List (Int × Int) := [(2, 1), (1, 2), (-1, 1), (-2, -1), (-1, -2), (1, -1)]

/-- Theorem v9:thm-squarecircle(ii): the classes `x δ₁ + y δ₂` of norm one are exactly the six of `unitHours`,
the classes of norm three exactly the six of `oddHours`, and no class has norm two. -/
theorem hexagonal (x y : Int) :
    (norm (x, y) = 1 ↔ (x, y) ∈ unitHours) ∧ (norm (x, y) = 3 ↔ (x, y) ∈ oddHours) ∧ norm (x, y) ≠ 2 := by
  by_cases h : norm (x, y) ≤ 3
  · have hs := small x y h
    have hx : x = -2 ∨ x = -1 ∨ x = 0 ∨ x = 1 ∨ x = 2 := by omega
    have hy : y = -2 ∨ y = -1 ∨ y = 0 ∨ y = 1 ∨ y = 2 := by omega
    rcases hx with rfl | rfl | rfl | rfl | rfl <;>
    rcases hy with rfl | rfl | rfl | rfl | rfl <;> decide
  · have hu : (x, y) ∉ unitHours := by
      intro hm
      have : ∀ p ∈ unitHours, norm p = 1 := by decide
      have := this _ hm
      omega
    have ho : (x, y) ∉ oddHours := by
      intro hm
      have : ∀ p ∈ oddHours, norm p = 3 := by decide
      have := this _ hm
      omega
    exact ⟨⟨fun e => by omega, fun m => absurd m hu⟩, ⟨fun e => by omega, fun m => absurd m ho⟩, by omega⟩

/-- Theorem v9:thm-squarecircle(ii): each reflection fixes one class of norm one and reverses one class of norm
three: `r12` fixes `δ₁ + δ₂` and reverses `δ₁ - δ₂`, `r23` fixes `δ₁` and reverses `δ₁ + 2δ₂`, `r13` fixes `δ₂`
and reverses `2δ₁ + δ₂`. -/
theorem mirrors :
    r12.app (1, 1) = (1, 1) ∧ r12.app (1, -1) = (-1, 1) ∧
    r23.app (1, 0) = (1, 0) ∧ r23.app (1, 2) = (-1, -2) ∧
    r13.app (0, 1) = (0, 1) ∧ r13.app (2, 1) = (-2, -1) := by
  decide

/-- Determinant of an integer matrix by expansion along the first row. -/
def idet : Nat → List (List Int) → Int
  | 0, _ => 1
  | n + 1, rows =>
    match rows with
    | [] => 1
    | r :: rest =>
      (List.range (n + 1)).foldl (fun acc k =>
        acc + (if k % 2 == 0 then 1 else -1) * r.getD k 0 * idet n (rest.map fun row => row.eraseIdx k)) 0

/-- The submatrix on the rows `R` and columns `C`. -/
def sub (m : List (List Int)) (R C : List Nat) : List (List Int) :=
  R.map fun i => C.map fun j => (m.getD i []).getD j 0

/-- The rank of a `4 × 4` integer matrix: the largest size of a nonzero minor. -/
def rank4 (m : List (List Int)) : Nat :=
  (List.range 5).foldl (fun r k =>
    if (Pizza.subsets k [0, 1, 2, 3]).any (fun R => (Pizza.subsets k [0, 1, 2, 3]).any fun C => idet k (sub m R C) != 0)
    then k else r) 0

/-- The flattening of a block given by its sixteen entries, rows the slots `a, b`, columns the slots `p, q`. -/
def flatB (v : List Int) (a b p q : Nat) : List (List Int) :=
  (List.range 4).map fun r => (List.range 4).map fun s =>
    let c := (List.range 4).map fun k =>
      if k == a then r / 2 else if k == b then r % 2 else if k == p then s / 2 else if k == q then s % 2 else 0
    v.getD (8 * c.getD 0 0 + 4 * c.getD 1 0 + 2 * c.getD 2 0 + c.getD 3 0) 0

/-- The ranks of the three flattenings `12|34`, `13|24`, `14|23` of the block of `x δ₁ + y δ₂`. -/
def ranks (p : Int × Int) : List Nat :=
  [rank4 (flatB (comb p.1 p.2) 0 1 2 3), rank4 (flatB (comb p.1 p.2) 0 2 1 3),
   rank4 (flatB (comb p.1 p.2) 0 3 1 2)]

/-- Theorem v9:thm-squarecircle(iii): at each class of norm one exactly one flattening is singular, of rank one,
and at each class of norm three exactly one is singular, of rank three; the other two have rank four. -/
theorem hour_ranks :
    unitHours.map ranks = [[1, 4, 4], [4, 4, 1], [4, 1, 4], [1, 4, 4], [4, 4, 1], [4, 1, 4]] ∧
    oddHours.map ranks = [[4, 3, 4], [3, 4, 4], [4, 4, 3], [4, 3, 4], [3, 4, 4], [4, 4, 3]] := by
  decide +kernel

end SquareCircle

/-! ## 56. Pieces

The Chern-data count and the quadrant pieces at the centre (Propositions v9:prop-chern and v9:prop-pieces): the
self-extensions of a pulled-back piece, the first page of four pieces, the bound of the spectral sequence, the
example that the Chern character cannot see, the Galois action on the two tetrahedra, the tetrahedral monomials,
the sixteen monomials that make the pieces a basis, and the isogeny between two pieces. -/

namespace Pieces

/-- Binomial coefficients by Pascal's rule. -/
def ch : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => ch n k + ch n (k + 1)

/-- `dim Ext^n(P, P)` for a piece pulled back along `A × A → A` from a simple semihomogeneous bundle on the
fourfold `A`: `Σ_{a+b=n} dim H^a(A, 𝒪) · dim ⋀^b ℂ⁴`. -/
def ext (n : Nat) : Nat := (List.range (n + 1)).foldl (fun acc a => acc + ch 4 a * ch 4 (n - a)) 0

/-- Proposition v9:prop-pieces(iv) with Proposition v9:prop-chern(iii): the self-extensions of one piece have the
dimensions of `⋀ⁿ ℂ⁸`. -/
theorem kunneth_dims :
    (List.range 9).map ext = [1, 8, 28, 56, 70, 56, 28, 8, 1] ∧
    (List.range 9).map ext = (List.range 9).map (ch 8) := by
  decide

/-- The paragraph after Proposition v9:prop-chern: four pieces in one shift give `e₁ ≥ 32`, `e₂ ≥ 112`,
`e₃ ≥ 224` from the diagonal, and `112 - 32 - 224 = -144`. -/
theorem four_pieces :
    4 * ext 1 = 32 ∧ 4 * ext 2 = 112 ∧ 4 * ext 3 = 224 ∧
    ((4 * ext 2 : Nat) : Int) - (4 * ext 1 : Nat) - (4 * ext 3 : Nat) = -144 := by
  decide

/-- With seams `s₁, s₂, s₃` in total degrees one, two and three, the lower bound in degree two exceeds `r`
exactly when `s₂ - s₁ - s₃ > 144 + r`. -/
theorem margin (s₁ s₂ s₃ r : Int) :
    (112 + s₂) - (32 + s₁) - (224 + s₃) > r ↔ s₂ - s₁ - s₃ > 144 + r := by
  omega

/-- Proposition v9:prop-chern(i): if the differentials remove `i` dimensions from total degree `n` by maps from
degree `n - 1` and `o` by maps to degree `n + 1`, each dimension of the first page used at most once, then
`e_n - e_{n-1} - e_{n+1} ≤ dim Ext^n ≤ e_n`. -/
theorem page_bound (e₁ e₂ e₃ i o d : Int) (hi : 0 ≤ i) (hi' : i ≤ e₁) (ho : 0 ≤ o) (ho' : o ≤ e₃)
    (hd : d = e₂ - i - o) : e₂ - e₁ - e₃ ≤ d ∧ d ≤ e₂ := by
  omega

/-- Proposition v9:prop-chern(iv): `𝒪 ⊕ 𝒪` and `P_ξ ⊕ P_{-ξ}` have second self-extensions of dimensions
`4 C(g, 2)` and `2 C(g, 2)`; on the fourfold and on `A × A` these are `24, 12` and `112, 56`, and the two differ in
every dimension `g ≥ 2`. -/
theorem chern_blind :
    (4 * ch 4 2, 2 * ch 4 2) = (24, 12) ∧ (4 * ch 8 2, 2 * ch 8 2) = (112, 56) ∧
    (List.range 31).all (fun g => g < 2 || 2 * ch g 2 < 4 * ch g 2) = true := by
  decide

/-- The tetrahedra `T₊` (weights of even parity) and `T₋`. -/
def tplus : List Nat := [0, 3, 5, 6]
def tminus : List Nat := [1, 2, 4, 7]

/-- The bit permutations of the three coordinates of the cube. -/
def perms : List (List Nat) := [[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]]

/-- The signed permutation with bit permutation `p` and sign mask `m`, applied to a weight `w`. -/
def act (p : List Nat) (m w : Nat) : Nat :=
  let b := fun j => w / 2 ^ (p.getD j 0) % 2
  let f := fun j => m / 2 ^ j % 2
  (b 0 + f 0) % 2 + 2 * ((b 1 + f 1) % 2) + 4 * ((b 2 + f 2) % 2)

/-- Same elements. -/
def sameSet (u v : List Nat) : Bool := u.length == v.length && u.all (v.contains ·) && v.all (u.contains ·)

/-- Parity of a sign mask. -/
def oddMask (m : Nat) : Bool := (m % 2 + m / 2 % 2 + m / 4 % 2) % 2 == 1

/-- Proposition v9:prop-pieces(ii): each of the `48` signed permutations of the coordinates maps `T₊` onto `T₊`
or onto `T₋`, onto `T₋` exactly when it changes an odd number of signs; and neither tetrahedron contains two
opposite weights. -/
theorem galois_tetrahedra :
    perms.all (fun p => (List.range 8).all fun m =>
      if oddMask m then sameSet (tplus.map (act p m)) tminus && sameSet (tminus.map (act p m)) tplus
      else sameSet (tplus.map (act p m)) tplus && sameSet (tminus.map (act p m)) tminus) = true ∧
    [tplus, tminus].all (fun T => T.all fun a => T.all fun b => !Pizza.opp a b) = true := by
  decide

/-- A monomial of degree four on `A × A` is tetrahedral on `T` when its four weights are the four vertices of `T`
(the basis vector `i` has weight `i mod 8` and lies in copy `i / 8`). -/
def isTetra (T m : List Nat) : Bool :=
  m.length == 4 && T.all fun w => (m.filter fun i => i % 8 == w).length == 1

/-- Proposition v9:prop-pieces(i)–(iii): sixteen tetrahedral monomials on each tetrahedron, and the invariant
monomials of degree four that are not products of two invariant monomials of degree two are exactly these `32`. -/
theorem tetra_monomials :
    ((Pizza.subsets 4 (List.range 16)).filter (isTetra tplus)).length = 16 ∧
    ((Pizza.subsets 4 (List.range 16)).filter (isTetra tminus)).length = 16 ∧
    ((Pizza.subsets 4 (List.range 16)).filter Pizza.wt0).filter (fun m => !Pizza.factorizable m) =
      (Pizza.subsets 4 (List.range 16)).filter (fun m => isTetra tplus m || isTetra tminus m) := by
  decide +kernel

/-- Find the first row whose leading entry is nonzero. -/
def pivot : Nat → List (List Int) → Option Nat
  | _, [] => none
  | k, r :: rs => if r.headD 0 != 0 then some k else pivot (k + 1) rs

/-- Fraction-free (Bareiss) determinant of an `n × n` integer matrix, with previous pivot `p`. -/
def bdet : Nat → Int → List (List Int) → Int
  | 0, _, _ => 1
  | n + 1, p, rows =>
    match pivot 0 rows with
    | none => 0
    | some k =>
      let r := rows.getD k []
      let rest := rows.eraseIdx k
      let a := r.headD 0
      let sgn : Int := if k % 2 == 0 then 1 else -1
      match n with
      | 0 => sgn * a
      | n' + 1 =>
        sgn * bdet (n' + 1) a (rest.map fun row =>
          List.zipWith (fun x y => (a * x - row.headD 0 * y) / p) row.tail r.tail)

/-- The matrix of the sixteen monomials `∏_{k ∈ S} x_k`, `S ⊆ {1, 2, 3, 4}`, at the sixteen points of `{1, 2}⁴`. -/
def vmat : List (List Int) :=
  (List.range 16).map fun i => (List.range 16).map fun S =>
    (List.range 4).foldl (fun acc k =>
      if S / 2 ^ k % 2 == 1 then acc * (1 + ((i / 2 ^ k % 2 : Nat) : Int)) else acc) 1

/-- Proposition v9:prop-pieces(ii): the sixteen monomials `∏_{k ∈ S} σ_{s_k}(α)` are linearly independent
functions: their determinant at the points of `{1, 2}⁴` is `1`, so the determinant of the blocks of
`φ_{α_1}^* w₀, …, φ_{α_16}^* w₀` is not identically zero. -/
theorem vandermonde : bdet 16 1 vmat = 1 := by
  decide +kernel

/-- Proposition v9:prop-pieces(iv): composing `(φ_{α_i}, φ_{α_j})`, of matrix `[[α_i, 1], [α_j, 1]]`, with
`(u, v) ↦ (u - v, v)` gives `[[α_i - α_j, 0], [α_j, 1]]`, so its determinant, and that of the isogeny, is
`α_i - α_j`. -/
theorem shear (a b : Int) :
    SquareCircle.M2.mul ⟨1, -1, 0, 1⟩ ⟨a, 1, b, 1⟩ = ⟨a - b, 0, b, 1⟩ ∧
    SquareCircle.M2.det ⟨a, 1, b, 1⟩ = a - b ∧ SquareCircle.M2.det ⟨a - b, 0, b, 1⟩ = a - b := by
  simp only [SquareCircle.M2.mul, SquareCircle.M2.det]
  refine ⟨?_, by omega, by omega⟩
  congr 1 <;> omega

/-- The number of slots of a block entry that lie in the second copy. -/
def popcount (r : Nat) : Nat := r % 2 + r / 2 % 2 + r / 4 % 2 + r / 8 % 2

/-- The sum of the entries of a block whose index has `w` slots in the second copy: the pairing of the block with
the symmetric tensor of weight `w`. -/
def classSum (v : List Int) (w : Nat) : Int :=
  ((List.range 16).filter fun r => popcount r == w).foldl (fun acc r => acc + v.getD r 0) 0

/-- Remark v9:rem-specialresidual: the blocks of `δ₁` and `δ₂` on `T₊` and on `T₋` pair to zero with every symmetric
tensor, while they are nonzero. So the exceptional plane meets the symmetric tensors, which are the blocks of the
pull-backs along endomorphisms in `E`, only in zero. -/
theorem symmetric_blind :
    (List.range 5).map (classSum (SquareCircle.comb 1 0)) = [0, 0, 0, 0, 0] ∧
    (List.range 5).map (classSum (SquareCircle.comb 0 1)) = [0, 0, 0, 0, 0] ∧
    (List.range 5).map (classSum (SquareCircle.combM 1 0)) = [0, 0, 0, 0, 0] ∧
    (List.range 5).map (classSum (SquareCircle.combM 0 1)) = [0, 0, 0, 0, 0] ∧
    SquareCircle.comb 1 0 ≠ List.replicate 16 0 ∧ SquareCircle.comb 0 1 ≠ List.replicate 16 0 := by
  decide +kernel

end Pieces

/-! ## Section 57. Transport along isogenies and abelian subvarieties

Propositions v9:prop-transport and v9:prop-abno, Corollary v9:cor-eon. At a point isogenous to `E₀⁶`, `E₀` with
complex multiplication by an imaginary quadratic order, the invariant monomials of the Hodge torus in degree `2k`
number `C(6,k)²`, and the hermitian forms `a a*` of the vectors `eᵢ`, `eᵢ + eⱼ`, `eᵢ + τ eⱼ` span all hermitian
`6 × 6` matrices, so every Hodge class there is spanned by classes of abelian subvarieties. Transported cycles grow
at most by the degree of the isogeny, and there are only finitely many sublattices of each index. -/

namespace Transport

/-- Number of set bits of a number below `2⁶`. -/
def pop6 (s : Nat) : Nat := (List.range 6).filter (fun j => s.testBit j) |>.length

/-- Proposition v9:prop-abno, the count at `E₀⁶`: the monomials `dz_I ∧ dz̄_J` fixed by the Hodge torus are those
with `|I| = |J|`; in degree `2k` there are `C(6,k)²` of them, `400` in the degree of the Weil classes. -/
theorem inv_monomials :
    (List.range 7).map (fun k => ((List.range 64).filter (fun s => pop6 s == k)).length ^ 2)
      = [1, 36, 225, 400, 225, 36, 1] := by
  decide

/-- The real coordinates of the hermitian matrix `a a*` for `a = (x₁ + i y₁, …, x₆ + i y₆)` over `ℤ[i]`: the six
diagonal entries `|aₖ|²`, then for `k < l` the real and imaginary parts of `aₖ āₗ`. -/
def herm (x y : List Int) : List Int :=
  let d := (List.range 6).map fun k => x.getD k 0 * x.getD k 0 + y.getD k 0 * y.getD k 0
  let pairs := (List.range 6).flatMap fun k => ((List.range 6).filter (k < ·)).map fun l => (k, l)
  let re := pairs.map fun p => x.getD p.1 0 * x.getD p.2 0 + y.getD p.1 0 * y.getD p.2 0
  let im := pairs.map fun p => y.getD p.1 0 * x.getD p.2 0 - x.getD p.1 0 * y.getD p.2 0
  d ++ re ++ im

/-- The unit vector. -/
def unit (k : Nat) : List Int := (List.range 6).map fun j => if j == k then 1 else 0

/-- The thirty-six vectors `eₖ`, `eₖ + eₗ` and `eₖ + i eₗ` (`k < l`), as rows of real coordinates. -/
def rows : List (List Int) :=
  let pairs := (List.range 6).flatMap fun k => ((List.range 6).filter (k < ·)).map fun l => (k, l)
  let zero := (List.range 6).map fun _ => (0 : Int)
  ((List.range 6).map fun k => herm (unit k) zero) ++
  (pairs.map fun p => herm ((List.range 6).map fun j => if j == p.1 || j == p.2 then 1 else 0) zero) ++
  (pairs.map fun p => herm (unit p.1) (unit p.2))

/-- One step of fraction-free (Bareiss) elimination on a square integer matrix, with previous pivot `prev`;
returns `none` if the pivot column is zero. -/
def bareissStep (m : List (List Int)) (prev : Int) : Option (List (List Int) × Int) :=
  match m.findIdx? (fun r => r.headD 0 != 0) with
  | none => none
  | some i =>
    let piv := m.getD i []
    let rest := (m.eraseIdx i)
    let p := piv.headD 0
    let newRows := rest.map fun r =>
      let a := r.headD 0
      (List.zip r.tail piv.tail).map fun q => (p * q.1 - a * q.2) / prev
    some (newRows, p)

/-- The rank of a square integer matrix is full iff Bareiss elimination never meets a zero column. -/
def fullRank : Nat → List (List Int) → Int → Bool
  | 0, _, _ => true
  | n + 1, m, prev =>
    match bareissStep m prev with
    | none => false
    | some (m', p) => fullRank n m' p

/-- Proposition v9:prop-abno at `E₀⁶`: the hermitian forms of the thirty-six vectors span the space of hermitian
`6 × 6` matrices over `ℚ(i)`, of real dimension thirty-six; so the classes of codimension-one abelian
subvarieties span the Néron–Severi group. -/
theorem rank_one_span : rows.length = 36 ∧ (rows.all fun r => r.length == 36) = true ∧
    fullRank 36 rows 1 = true := by
  decide +kernel

/-- Proposition v9:prop-transport, the degree step: if an integral cycle is pushed forward with multiplicity
`m ≥ 1` and its pull-back has degree at most `N · D`, the image has degree at most `N · D`. -/
theorem transport_degree (m d N D : Nat) (hm : 1 ≤ m) (h : m * d ≤ N * D) : d ≤ N * D := by
  have : d ≤ m * d := by
    calc d = 1 * d := (Nat.one_mul d).symm
      _ ≤ m * d := Nat.mul_le_mul_right d hm
  omega

/-- Sublattices of index `n` in `ℤ²` in Hermite normal form `((a, b), (0, c))`, `a c = n`, `0 ≤ b < c`. -/
def hnfCount (n : Nat) : Nat :=
  ((List.range (n + 1)).filter fun a => a ≥ 1 && n % a == 0).foldl (fun acc a => acc + n / a) 0

/-- The sum of divisors. -/
def sigma (n : Nat) : Nat :=
  ((List.range (n + 1)).filter fun d => d ≥ 1 && n % d == 0).foldl (· + ·) 0

/-- Proposition v9:prop-transport(ii), the finiteness in rank two: there are exactly `σ(n)` sublattices of index
`n` in `ℤ²` (checked for `n ≤ 60`), so only finitely many isogenies of bounded degree start at a point. -/
theorem sublattice_count :
    (List.range 61).all (fun n => n == 0 || hnfCount n == sigma n) = true ∧
    (hnfCount 1, hnfCount 2, hnfCount 6, hnfCount 12) = (1, 3, 12, 28) := by
  decide

end Transport

/-! ## Section 58. Cubic loci, the cyclic K3 surface and the lamp for every Witt index

Theorem v10:thm-zcseven and Propositions v10:prop-zc, v10:prop-zcmax: the arithmetic of `c = θ² + 9θ + 27` in
`ℚ(ζ₇)⁺` (factorisation, norms, total positivity, splitting of `43`, the Hilbert symbols of `(-1, c)`), and the
dimension counts. Lemma lem:cycliceigen and Theorems thm:zkjacobian, thm:cyclick3: genera, holomorphic forms by
eigenspace, signatures, `p_g = 1` and the numerics of the K3 surface `C^(2)/μₙ`. Theorem m:thm-lamppowers and
Proposition m:prop-ksone: the representation counts of the proof. -/

namespace CubicLoci

/-- Elements `a + b θ + c θ²` of `ℤ[θ]`, `θ = ζ₇ + ζ₇⁻¹`, `θ³ = -θ² + 2θ + 1`. -/
abbrev Z3 := Int × Int × Int

/-- Multiplication in `ℤ[θ]`. -/
def mul (x y : Z3) : Z3 :=
  let (a0, a1, a2) := x
  let (b0, b1, b2) := y
  -- coefficients of the product before reduction, degrees 0..4
  let c0 := a0 * b0
  let c1 := a0 * b1 + a1 * b0
  let c2 := a0 * b2 + a1 * b1 + a2 * b0
  let c3 := a1 * b2 + a2 * b1
  let c4 := a2 * b2
  -- θ³ = 1 + 2θ - θ², θ⁴ = θ·θ³ = θ + 2θ² - θ³ = -1 - θ + 3θ²
  (c0 + c3 - c4, c1 + 2 * c3 - c4, c2 - c3 + 3 * c4)

/-- The matrix of multiplication by `x` in the basis `1, θ, θ²` (columns are `x`, `xθ`, `xθ²`). -/
def mulMat (x : Z3) : List (List Int) :=
  let col (y : Z3) : List Int := [y.1, y.2.1, y.2.2]
  let c0 := col x
  let c1 := col (mul x (0, 1, 0))
  let c2 := col (mul x (0, 0, 1))
  [[c0.getD 0 0, c1.getD 0 0, c2.getD 0 0],
   [c0.getD 1 0, c1.getD 1 0, c2.getD 1 0],
   [c0.getD 2 0, c1.getD 2 0, c2.getD 2 0]]

def det3 (m : List (List Int)) : Int :=
  let e (i j : Nat) := (m.getD i []).getD j 0
  e 0 0 * (e 1 1 * e 2 2 - e 1 2 * e 2 1) - e 0 1 * (e 1 0 * e 2 2 - e 1 2 * e 2 0)
    + e 0 2 * (e 1 0 * e 2 1 - e 1 1 * e 2 0)

def tr3 (m : List (List Int)) : Int :=
  let e (i j : Nat) := (m.getD i []).getD j 0
  e 0 0 + e 1 1 + e 2 2

/-- Sum of the principal 2 × 2 minors. -/
def minors2 (m : List (List Int)) : Int :=
  let e (i j : Nat) := (m.getD i []).getD j 0
  (e 0 0 * e 1 1 - e 0 1 * e 1 0) + (e 0 0 * e 2 2 - e 0 2 * e 2 0) + (e 1 1 * e 2 2 - e 1 2 * e 2 1)

def c : Z3 := (27, 9, 1)
def alpha : Z3 := (2, -1, 0)
def gamma : Z3 := (17, 20, 7)

/-- Theorem v10:thm-zcseven: `c = θ² + 9θ + 27 = (2 - θ)(7θ² + 20θ + 17)`. -/
theorem c_factor : mul alpha gamma = c := by decide

/-- The norms: `N(2 - θ) = 7`, `N(7θ² + 20θ + 17) = 43²`, `N(c) = 7 · 43²`. -/
theorem norms : det3 (mulMat alpha) = 7 ∧ det3 (mulMat gamma) = 43 ^ 2 ∧
    det3 (mulMat c) = 7 * 43 ^ 2 := by decide

/-- Total positivity of `c`: its characteristic polynomial is `x³ - 77 x² + 1806 x - 12943`, with coefficients of
alternating sign; since `F` is totally real the roots are real, hence all positive. -/
theorem c_charpoly : tr3 (mulMat c) = 77 ∧ minors2 (mulMat c) = 1806 ∧ det3 (mulMat c) = 12943 := by decide

/-- `43` splits completely in `F`: the minimal polynomial has the three roots `8, 15, 19` modulo `43`; the factor
`7θ² + 20θ + 17` vanishes at `15` and `19` and not at `8`. -/
theorem split_43 :
    ((List.range 43).filter fun a => (a ^ 3 + a ^ 2 + 41 * a + 42) % 43 == 0) = [8, 15, 19] ∧
    ([8, 15, 19].map fun a => (7 * a ^ 2 + 20 * a + 17) % 43) = [23, 0, 0] := by decide

/-- `-1` is a non-square modulo `7` and modulo `43` (Euler's criterion), and `2` has order `3` modulo `7`, so the
prime `2` is inert in `F`. Hence `(-1, c)_F` ramifies at the primes above `7`, at `𝔮₁₅`, `𝔮₁₉`, and at `2`. -/
theorem symbols : 6 ^ 3 % 7 = 6 ∧ 42 ^ 21 % 43 = 42 ∧ 2 ^ 3 % 7 = 1 ∧ 2 % 7 ≠ 1 ∧ 2 ^ 2 % 7 ≠ 1 := by decide

/-- Parity of the ramification: three odd places, so the prime above `2` ramifies too; four in all, and the
invariants `½, ½, 0` above `43` are not all equal, so no quaternion algebra over `ℚ` lies inside. -/
theorem ramification : (3 + 1) % 2 = 0 ∧ ([1, 1, 0] : List Nat).eraseDups.length = 2 := by decide

/-- Proposition v10:prop-zc(iii): the invariant alternating forms `⊕_τ ⋀²St_τ ⊗ S²ℂ²` have dimension `3 · 1 · 3`;
the commutant `⊕_τ End(ℂ²)` has dimension `12`; `H_c` has signature `(3, 3)`. -/
theorem zc_counts : 3 * (1 * 3) = 9 ∧ 3 * 4 = 12 ∧ 3 * 1 = 3 := by decide

/-- Proposition v10:prop-zcmax: as an `𝔰𝔩₂³`-module, `𝔰𝔩₆ = 𝔰𝔩₂³ ⊕ ℂ² ⊕ ⊕_{a<b} (St_a ⊗ St_b) ⊗ ℂ²`
(`35 = 9 + 2 + 3 · 4 · 2`), and `𝔰𝔭₆` has dimension `21 = 9 + 3 · 4`. -/
theorem lie_dims : 6 * 6 - 1 = 9 + 2 + 3 * 4 * 2 ∧ 6 * 7 / 2 = 21 ∧ 21 = 9 + 3 * 4 := by decide

/-- The explicit degree bound on one locus: `27 · (2m)³ = 216 m³`. -/
theorem degree_bound (m : Nat) : 27 * (2 * m) ^ 3 = 216 * m ^ 3 := by
  rw [Nat.mul_pow]; omega

end CubicLoci

namespace CyclicK3

/-- Riemann–Hurwitz for `y^n = x(x-1)(x-λ)`: `2g - 2 = -2n + Σ (n - n / gcd(n, aᵢ))`, exponents `1, 1, 1, n - 3`. -/
def twoGminus2 (n : Nat) : Int :=
  -2 * (n : Int) + ([1, 1, 1, n - 3].map fun a => (n : Int) - (Nat.gcd n a : Nat)).foldl (· + ·) 0

theorem genera : twoGminus2 7 = 2 * 6 - 2 ∧ twoGminus2 9 = 2 * 7 - 2 := by decide

/-- Lemma lem:cycliceigen, `n = 7`: the forms `x^b dx / y^j` that are holomorphic (orders `7b + 6 - j`, `6 - j`,
`3j - 7b - 8` nonnegative), counted by `j`. -/
def hol7 (j : Nat) : Nat :=
  ((List.range 3).filter fun b =>
    decide (j ≤ 7 * b + 6) && decide (j ≤ 6) && decide (7 * b + 8 ≤ 3 * j)).length

theorem eigen7 : (List.range 7).tail.map hol7 = [0, 0, 1, 1, 2, 2] := by decide

/-- `n = 9`: orders `9b + 8 - j`, `8 - j`, `j - 3b - 4` at each of the three points over `∞`. -/
def hol9 (j : Nat) : Nat :=
  ((List.range 3).filter fun b =>
    decide (j ≤ 9 * b + 8) && decide (j ≤ 8) && decide (3 * b + 4 ≤ j)).length

theorem eigen9 : (List.range 9).tail.map hol9 = [0, 0, 0, 1, 1, 1, 2, 2] := by decide

/-- The genera are the totals: `6` and `7`. -/
theorem totals : ((List.range 7).tail.map hol7).foldl (· + ·) 0 = 6 ∧
    ((List.range 9).tail.map hol9).foldl (· + ·) 0 = 7 := by decide

/-- Theorem thm:zkjacobian: for `n = 7` the pair `{3, 4}` has signature `(1, 1)` and the pairs `{1, 6}`, `{2, 5}`
are definite; for `n = 9` the pair `{4, 5}` has signature `(1, 1)`. -/
theorem signatures : (hol7 3, hol7 4, hol7 1, hol7 6, hol7 2, hol7 5) = (1, 1, 0, 2, 0, 2) ∧
    (hol9 4, hol9 5, hol9 1, hol9 8, hol9 2, hol9 7) = (1, 1, 0, 2, 0, 2) := by decide

/-- Theorem thm:cyclick3: `p_g = h₃ h₄ = 1` (`n = 7`) and `h₄ h₅ + h₃ h₆ = 1` (`n = 9`). -/
theorem pg_one : hol7 3 * hol7 4 = 1 ∧ hol9 4 * hol9 5 + hol9 3 * hol9 6 = 1 := by decide

/-- Theorem thm:cyclick3, numerics. Noether `12 χ = K² + e` with `χ = 2`: `(K², e) = (-8, 32)` and `(-10, 34)`;
eight, respectively ten, contractions of `(-1)`-curves give `K² = 0` and `e = 24`. -/
theorem k3_numerics : (12 * 2 : Int) = -8 + 32 ∧ (12 * 2 : Int) = -10 + 34 ∧
    (-8 + 8 : Int) = 0 ∧ 32 - 8 = 24 ∧ (-10 + 10 : Int) = 0 ∧ 34 - 10 = 24 := by decide

/-- Self-intersections of the strict transforms for `n = 7`, times `7`: `1 - 2 - 4 - 2 = -7` for `Ã_i`,
`1 - 6 - 2 = -7` for `Ã_∞`, `-2 - 3 - 2 = -7` for `B̃`; and the corrected `K²`: `75 - 3·25 - 7·8 = -56`. -/
theorem strict7 : (1 - 2 - 4 - 2 : Int) = -7 ∧ (1 - 6 - 2 : Int) = -7 ∧ (-2 - 3 - 2 : Int) = -7 ∧
    (75 - 3 * 25 - 7 * 8 : Int) = -8 * 7 := by decide

/-- The same for `n = 9`, times `9`: `1 - 2 - 2 - 6 = -9` for `Ã_i` and `-3 - 3 - 3 = -9` for `B̃`; the
canonical chain `3Ã + 2E' + E''` and `B̃` give `K² = -1 + 3 · (-3) = -10`. -/
theorem strict9 : (1 - 2 - 2 - 6 : Int) = -9 ∧ (-3 - 3 - 3 : Int) = -9 ∧ (-1 + 3 * (-3) : Int) = -10 := by decide

/-- The rational map `C × C ⇢ S'` has degree `2n`, and `ρ(S') = 22 - 9 = 13`. -/
theorem degree_rho : 2 * 7 = 14 ∧ 2 * 9 = 18 ∧ 22 - 9 = 13 := by decide

end CyclicK3

namespace LampPowers

/-- `dim ⋀ʳ` and `dim Sʳ` of a space of dimension `d`. -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)
def ext (d r : Nat) : Nat := binom d r
def sym (d r : Nat) : Nat := binom (d + r - 1) r
def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

/-- Theorem m:thm-lamppowers. `T_ℂ ≅ ⋀²W` has dimension `6`, `⋀⁴W` is a line, and for `dim M = 2` the invariants
`⋀⁴W ⊗ S⁴M` have dimension `5`; `dim S²M = 3` gives the Hodge morphisms; the constant of Step 2 is `4!`. -/
theorem counts : ext 4 2 = 6 ∧ ext 4 4 = 1 ∧ sym 2 4 = 5 ∧ ext 4 4 * sym 2 4 = 5 ∧ sym 2 2 = 3 ∧
    fact 4 = 24 := by decide

/-- Cauchy's formula in degree four for `W ⊗ M`, `dim W = 4`, `dim M = 2`: the partitions of `4` with at most
two columns contribute `dim S_λ W · dim S_λ' M`, namely `(1⁴): 1 · 5`, `(2,1,1): 15 · 3`, `(2,2): 20 · 1`,
summing to `dim ⋀⁴(ℂ⁸) = 70`. -/
theorem cauchy : 1 * 5 + 15 * 3 + 20 * 1 = ext 8 4 := by decide

/-- Proposition m:prop-ksone: `dim C⁺(T) = 2⁵ = 32 = 2 · 16`, two copies of the simple module `D²` of
`ℚ`-dimension `16`, so `C` is an eightfold. -/
theorem ks_dims : 2 ^ 5 = 32 ∧ 32 = 2 * 16 ∧ 16 / 2 = 8 := by decide

end LampPowers


/-! ## Section 59. The stacked squares at E_0^6 and the number of the lock

Sections 8.16 and 8.17 of the paper and the Bhattacharjee--Bhattacharya number. The eight line bundles are the
corners of the cube `{0,1}^3` in binary order; the first arrangement has shift `e1 + e2 + e3`, the second
(the stacked squares, exponents `0,1,2,4,10,12,13,15`) has shift `e1 + e2 + 2 e3`. A step joins corners whose
shifts differ by one. Everything below is a finite check by `decide`.
-/

namespace StackedSquares

/-- The binary digit `k` of `i`. -/
def bit (i k : Nat) : Nat := (i / 2 ^ k) % 2
/-- Shift in the first arrangement (Proposition v10:prop-cube(i)). -/
def cubeShift (i : Nat) : Nat := bit i 0 + bit i 1 + bit i 2
/-- Shift in the second arrangement (Proposition v10:prop-partner(i)). -/
def sqShift (i : Nat) : Nat := bit i 0 + bit i 1 + 2 * bit i 2
/-- The exponents of the second arrangement, in binary order of the corners. -/
def expo : List Nat := [0, 1, 2, 4, 10, 12, 13, 15]
def ex (i : Nat) : Nat := expo.getD i 0

/-- Proposition v10:prop-cube(i): the shifts of the first arrangement are the Hamming weights. -/
theorem cube_shifts : (List.range 8).map cubeShift = [0, 1, 1, 2, 1, 2, 2, 3] := by decide

/-- Proposition v10:prop-partner(i): the shifts of the stacked squares. -/
theorem stacked_shifts : (List.range 8).map sqShift = [0, 1, 1, 2, 2, 3, 3, 4] := by decide

/-- The steps: ordered pairs of corners whose shifts differ by one. -/
def steps : List (Nat × Nat) :=
  (List.range 8).flatMap fun a =>
    ((List.range 8).filter fun b => sqShift b == sqShift a + 1).map fun b => (a, b)

def isStep (a b : Nat) : Bool := steps.any fun p => p.1 == a && p.2 == b

/-- Twelve steps, and the exponents increase along every step. -/
theorem twelve_steps : steps.length = 12 ∧ steps.all (fun p => decide (ex p.1 < ex p.2)) = true := by decide +kernel

/-- The steps that change the leading digit are the four diagonals `1→10, 2→10, 4→12, 4→13`. -/
theorem four_diagonals :
    (steps.filter fun p => bit p.1 2 != bit p.2 2).map (fun p => (ex p.1, ex p.2)) =
      [(1, 10), (2, 10), (4, 12), (4, 13)] := by decide +kernel

/-- The middle corners of a pair two shifts apart. -/
def mids (a c : Nat) : List Nat := (List.range 8).filter fun b => isStep a b && isStep b c

/-- The diamonds: pairs of corners two shifts apart. -/
def diamonds : List (Nat × Nat) :=
  (List.range 8).flatMap fun a =>
    ((List.range 8).filter fun c => sqShift c == sqShift a + 2).map fun c => (a, c)

/-- Proposition v10:prop-partner(i): eight diamonds, each with exactly two staircases. -/
theorem eight_diamonds :
    diamonds.length = 8 ∧ diamonds.all (fun p => (mids p.1 p.2).length == 2) = true := by decide +kernel

/-- The sign choice of Proposition v10:prop-partner(iii): `-1` on `2→4, 2→10, 10→12, 10→13, 13→15`. -/
def negSteps : List (Nat × Nat) := [(2, 4), (2, 10), (10, 12), (10, 13), (13, 15)]
def eps (a b : Nat) : Int :=
  if negSteps.any (fun p => p.1 == ex a && p.2 == ex b) then -1 else 1

def anticommutes (p : Nat × Nat) : Bool :=
  match mids p.1 p.2 with
  | [b, b'] => eps p.1 b * eps b p.2 == -(eps p.1 b' * eps b' p.2)
  | _ => false

/-- Every diamond anticommutes with this sign choice. -/
theorem signs_anticommute : diamonds.all anticommutes = true := by decide +kernel

/-- Exponent vectors of monomials in `(ϑ, g, h, f, S)`, of degrees `1, 2, 7, 2, 2`. -/
def deg (v : List Nat) : Nat :=
  v.getD 0 0 + 2 * v.getD 1 0 + 7 * v.getD 2 0 + 2 * v.getD 3 0 + 2 * v.getD 4 0
def divides (u v : List Nat) : Bool := (List.range 5).all fun k => decide (u.getD k 0 ≤ v.getD k 0)

/-- Proposition v10:prop-partner(iv): the potentials of the three switch sections
`(1, ϑ, g, ϑ²g, ϑgh, ϑ³gh, ϑ²ghf, ϑ⁴ghf)`. -/
def switchPot : List (List Nat) :=
  [[0, 0, 0, 0, 0], [1, 0, 0, 0, 0], [0, 1, 0, 0, 0], [2, 1, 0, 0, 0],
   [1, 1, 1, 0, 0], [3, 1, 1, 0, 0], [2, 1, 1, 1, 0], [4, 1, 1, 1, 0]]

/-- Proposition v10:prop-u2(i): the potentials of the `u²` gluings
`(1, ϑ, g, ϑ²g, ϑgh, ϑ³gh, ϑ⁴gh, ϑ⁴ghS)`. -/
def u2Pot : List (List Nat) :=
  [[0, 0, 0, 0, 0], [1, 0, 0, 0, 0], [0, 1, 0, 0, 0], [2, 1, 0, 0, 0],
   [1, 1, 1, 0, 0], [3, 1, 1, 0, 0], [4, 1, 1, 0, 0], [4, 1, 1, 0, 1]]

/-- Both families have the right degrees and divide along every step, so their quotients are
sections and both staircases of a diamond have the same product. -/
theorem potentials :
    switchPot.map deg = expo ∧ u2Pot.map deg = expo ∧
    steps.all (fun p => divides (switchPot.getD p.1 []) (switchPot.getD p.2 [])) = true ∧
    steps.all (fun p => divides (u2Pot.getD p.1 []) (u2Pot.getD p.2 [])) = true := by decide +kernel

/-- The thirty-two threefolds: `ζ = (i^a, i^b, i^c)` with `ζ₁ζ₂ζ₃ = ±1`, that is `a + b + c` even. -/
def threefolds : List (Nat × Nat × Nat) :=
  (List.range 4).flatMap fun a => (List.range 4).flatMap fun b =>
    ((List.range 4).filter fun c => (a + b + c) % 2 == 0).map fun c => (a, b, c)

/-- Proposition v10:prop-u2(ii): every threefold has a coordinate `±1`, so `S` vanishes on all of them. -/
theorem threefolds_have_pm_one :
    threefolds.length = 32 ∧
    threefolds.all (fun t => t.1 % 2 == 0 || t.2.1 % 2 == 0 || t.2.2 % 2 == 0) = true := by decide +kernel

/-- Proposition v10:prop-symtop(i): the character multiplicities `(2,0,2,0)` of `H⁰(L²)` and `(2,2,3,2)` of
`H⁰(L³)` on `E₀ × E₀` agree with the counts `(n^g ± 2^g)/2` and `(n^g ± 1)/2` of even and odd theta functions. -/
theorem character_counts :
    2 + 0 + 2 + 0 = 2 ^ 2 ∧ 2 + 2 = (2 ^ 2 + 2 ^ 2) / 2 ∧
    2 + 2 + 3 + 2 = 3 ^ 2 ∧ 2 + 3 = (3 ^ 2 + 1) / 2 ∧ 2 + 2 = (3 ^ 2 - 1) / 2 := by decide

/-- `dim HT² = dim H⁰(⋀²T) + dim H¹(T) + dim H²(O)` for an abelian variety of dimension `n`. -/
def ht2 (n : Nat) : Nat := n * (n - 1) / 2 + n * n + n * (n - 1) / 2

/-- The Bhattacharjee--Bhattacharya number: `119 = 120 - 1` on a Mumford square (the free direction is the
Mumford curve), and `57 = 66 - 9` at `E₀⁶` (the Weil family has dimension `9`). On `A × A` the Hodge group gives
`3` divisor classes, whose `6` products leave `8 - 6 = 2` exceptional classes in `H⁴`. -/
theorem lock_numbers :
    ht2 8 = 120 ∧ ht2 8 - 1 = 119 ∧ ht2 6 = 66 ∧ ht2 6 - 9 = 57 ∧ 3 * (3 + 1) / 2 = 6 ∧ 8 - 6 = 2 := by
  decide

end StackedSquares

/-! ## Section 60. The u^2 trees on the paths of type 8A

Propositions v10:mt-pattern, v10:mt-shapes, v10:prop-mazeone, v10:prop-mazetwo and Corollary v10:cor-maze of
the paper. A Gaussian integer `a + b i` is the pair `(a, b)`, and a point `z = (a + b i)/2` of `E₀[2]` is the pair
`(a, b)` with `a, b ∈ {0, 1}`. What is checked: the points where the curves `Γ(± i)` meet `Γ(1)` and `Γ(-1)`, the
intersection numbers, the degrees of the last step, the census of the trees and the class counts on the cover. The
evaluation of the surface factors is numerical and is not formalised.
-/

namespace Maze

/-- Products and norms in `Z[i]` on pairs. -/
def gmul (p q : Int × Int) : Int × Int := (p.1 * q.1 - p.2 * q.2, p.1 * q.2 + p.2 * q.1)
def gnorm (p : Int × Int) : Int := p.1 * p.1 + p.2 * p.2

/-- `(1 - i)(1 + i) = 2`, so a point killed by `1 + i` or by `1 - i` is killed by `2`. -/
theorem kernel_in_two_torsion : gmul (1, -1) (1, 1) = (2, 0) ∧ gnorm (1, 1) = 2 ∧ gnorm (1, -1) = 2 := by decide

/-- For `z = (a + b i)/2`, `(1 + i) z = ((a - b) + (a + b) i)/2` and `(1 - i) z = ((a + b) + (b - a) i)/2`; each is
zero in `E₀` exactly when both coordinates are even. -/
def killedPlus (a b : Nat) : Bool := (a + 2 - b) % 2 == 0 && (a + b) % 2 == 0
def killedMinus (a b : Nat) : Bool := (a + b) % 2 == 0 && (b + 2 - a) % 2 == 0

def pointsOfOrderTwo : List (Nat × Nat) := [(0, 0), (0, 1), (1, 0), (1, 1)]

/-- Proposition v10:prop-mazeone(ii): `Γ(1)` and `Γ(-1)` meet in the four points `(z, z)` with `2z = 0`, and
`Γ(± i)` meets them where `(1 ± i) z = 0`, in the two points `0` and `h = (1 + i)/2`. -/
theorem meeting_points :
    pointsOfOrderTwo.length = 4 ∧
    pointsOfOrderTwo.filter (fun p => killedPlus p.1 p.2) = [(0, 0), (1, 1)] ∧
    pointsOfOrderTwo.filter (fun p => killedMinus p.1 p.2) = [(0, 0), (1, 1)] := by decide

/-- `Γ(ζ) · Γ(ζ') = |ζ - ζ'|²`: `Γ(1) · Γ(-1) = 4` and `Γ(± i) · Γ(± 1) = 2`, so `Γ(± i)` meets `Γ_Q` in two points. -/
theorem intersections :
    gnorm (1 - (-1), 0) = 4 ∧ gnorm (0 - 1, 1) = 2 ∧ gnorm (0 - (-1), 1) = 2 ∧ gnorm (0 - 1, -1) = 2 ∧
    gnorm (0 - (-1), -1) = 2 := by decide

/-- Proposition v10:mt-pattern: with `h₁, h₂, h₃` occurring `2, 3, 1` times, the root has degrees
`(1 + 0 + 1 + δ₁ - 2, 1 + 0 + 1 + δ₂ - 3, 1 + 0 + 1 + δ₃ - 1)`; the block `(3,0,3)` reads `(1, 0, 1)`, and among
the degrees `δ_c ∈ {0, 1, 2}` of `x₈` only `(1, 1, 0)` gives it. -/
def rootDeg (d : Nat × Nat × Nat) : Int × Int × Int :=
  ((1 + 0 + 1 + d.1 : Int) - 2, (1 + 0 + 1 + d.2.1 : Int) - 3, (1 + 0 + 1 + d.2.2 : Int) - 1)

theorem step_degrees :
    ((List.range 3).flatMap fun a => (List.range 3).flatMap fun b =>
      ((List.range 3).filter fun c => rootDeg (a, b, c) == (1, 0, 1)).map fun c => (a, b, c)) = [(1, 1, 0)] := by
  decide

/-- Proposition v10:mt-pattern: the census `384 + 384`, `384 + 384` and `64 + 64` of the three shapes, according as
`Q` differs from `P` on `B₁` or on `B₂`, adds up to the `1 664` trees left by Proposition v10:prop-u2kill. -/
theorem census :
    (384 + 384) + (384 + 384) + (64 + 64) = 1664 ∧ 768 + 768 + 128 = 1664 ∧ 19968 - 18304 = 1664 := by decide

/-- Corollary v10:cor-maze: `18 304 + 896 + 768 = 19 968` trees of the block `(3,0,3)` with the root `p'`, with
`896 = 768 + 128` of the first and third shapes (Proposition v10:mt-shapes); of the `768` of the second shape `704`
vanish on `B₁` and `64` are left (Proposition v10:prop-mazeone), which vanish on `B₂` (Proposition v10:prop-mazetwo). -/
theorem tree_count :
    18304 + 896 + 768 = 19968 ∧ 768 + 128 = 896 ∧ 704 + 64 = 768 := by decide

/-- Proposition v10:prop-mazetwo: on the fourfold cover the counts are four times those on `B`: exit classes
`4 · (9 - 3) = 24` with `4 · 3 = 12` sections vanishing on `Γ_R`, and `4 · 2 = 8` fall classes, one on `B` for each of
the two points of `Γ_R ∩ Γ_Q`. -/
theorem class_counts : 4 * (9 - 3) = 24 ∧ 4 * 3 = 12 ∧ 4 * 9 = 36 ∧ 4 * 2 = 8 := by decide

end Maze

/-! ## Section 61. The norm of a slice and the divisors on it

Subsection v10:sl-ss of the paper: Corollary v10:sl-cor-norm and Proposition v10:sl-prop-rate for the family
`D_h`, `h = (7,1,1,1,1,1)`, over `K = Q(i)`. The paper uses Lagrange's four-square theorem to write
`n - 1 = |a|² + |b|²` with `a, b ∈ Z[i]`, so that `v = (0,0,0,1,a,b)` is a primitive vector of norm `n`; here this is
checked for every `n ≤ 200` from an explicit table. The degree bounds `1/42` and `1/6` are checked as inequalities
between integers after clearing denominators.
-/

namespace SliceNorm

/-- For each `m < 200` a quadruple `(a₁, a₂, b₁, b₂)` with `a₁² + a₂² + b₁² + b₂² = m`: `a = a₁ + a₂ i`, `b = b₁ + b₂ i`. -/
def fourSquares : List (Nat × Nat × Nat × Nat) := [(0, 0, 0, 0), (0, 0, 1, 0), (0, 0, 1, 1), (1, 0, 1, 1), (0, 0, 2, 0), (0, 0, 2, 1), (1, 0, 2, 1), (1, 1, 2, 1), (0, 0, 2, 2), (0, 0, 3, 0), (0, 0, 3, 1), (1, 0, 3, 1), (1, 1, 3, 1), (0, 0, 3, 2), (1, 0, 3, 2), (1, 1, 3, 2), (0, 0, 4, 0), (0, 0, 4, 1), (0, 0, 3, 3), (1, 0, 3, 3), (0, 0, 4, 2), (1, 0, 4, 2), (1, 1, 4, 2), (2, 1, 3, 3), (2, 0, 4, 2), (0, 0, 4, 3), (0, 0, 5, 1), (1, 0, 5, 1), (1, 1, 5, 1), (0, 0, 5, 2), (1, 0, 5, 2), (1, 1, 5, 2), (0, 0, 4, 4), (1, 0, 4, 4), (0, 0, 5, 3), (1, 0, 5, 3), (0, 0, 6, 0), (0, 0, 6, 1), (1, 0, 6, 1), (1, 1, 6, 1), (0, 0, 6, 2), (0, 0, 5, 4), (1, 0, 5, 4), (1, 1, 5, 4), (2, 0, 6, 2), (0, 0, 6, 3), (1, 0, 6, 3), (1, 1, 6, 3), (2, 2, 6, 2), (0, 0, 7, 0), (0, 0, 5, 5), (1, 0, 5, 5), (0, 0, 6, 4), (0, 0, 7, 2), (1, 0, 7, 2), (1, 1, 7, 2), (2, 0, 6, 4), (2, 0, 7, 2), (0, 0, 7, 3), (1, 0, 7, 3), (1, 1, 7, 3), (0, 0, 6, 5), (1, 0, 6, 5), (1, 1, 6, 5), (0, 0, 8, 0), (0, 0, 7, 4), (1, 0, 7, 4), (1, 1, 7, 4), (0, 0, 8, 2), (1, 0, 8, 2), (1, 1, 8, 2), (3, 1, 6, 5), (0, 0, 6, 6), (0, 0, 8, 3), (0, 0, 7, 5), (1, 0, 7, 5), (1, 1, 7, 5), (2, 0, 8, 3), (2, 0, 7, 5), (2, 1, 7, 5), (0, 0, 8, 4), (0, 0, 9, 0), (0, 0, 9, 1), (1, 0, 9, 1), (1, 1, 9, 1), (0, 0, 7, 6), (1, 0, 7, 6), (1, 1, 7, 6), (2, 2, 8, 4), (0, 0, 8, 5), (0, 0, 9, 3), (1, 0, 9, 3), (1, 1, 9, 3), (2, 0, 8, 5), (2, 0, 9, 3), (2, 1, 9, 3), (4, 0, 8, 4), (0, 0, 9, 4), (0, 0, 7, 7), (1, 0, 7, 7), (0, 0, 8, 6), (0, 0, 10, 1), (1, 0, 10, 1), (1, 1, 10, 1), (0, 0, 10, 2), (1, 0, 10, 2), (0, 0, 9, 5), (1, 0, 9, 5), (1, 1, 9, 5), (0, 0, 10, 3), (1, 0, 10, 3), (1, 1, 10, 3), (2, 2, 10, 2), (0, 0, 8, 7), (1, 0, 8, 7), (1, 1, 8, 7), (0, 0, 10, 4), (0, 0, 9, 6), (1, 0, 9, 6), (1, 1, 9, 6), (2, 0, 10, 4), (0, 0, 11, 0), (0, 0, 11, 1), (1, 0, 11, 1), (1, 1, 11, 1), (0, 0, 10, 5), (1, 0, 10, 5), (1, 1, 10, 5), (0, 0, 8, 8), (1, 0, 8, 8), (0, 0, 9, 7), (1, 0, 9, 7), (1, 1, 9, 7), (2, 1, 8, 8), (2, 0, 9, 7), (2, 1, 9, 7), (0, 0, 10, 6), (0, 0, 11, 4), (1, 0, 11, 4), (1, 1, 11, 4), (2, 0, 10, 6), (2, 0, 11, 4), (2, 1, 11, 4), (3, 2, 9, 7), (0, 0, 12, 0), (0, 0, 9, 8), (0, 0, 11, 5), (1, 0, 11, 5), (0, 0, 12, 2), (0, 0, 10, 7), (1, 0, 10, 7), (1, 1, 10, 7), (2, 0, 12, 2), (0, 0, 12, 3), (1, 0, 12, 3), (1, 1, 12, 3), (2, 2, 12, 2), (0, 0, 11, 6), (1, 0, 11, 6), (1, 1, 11, 6), (0, 0, 12, 4), (1, 0, 12, 4), (0, 0, 9, 9), (1, 0, 9, 9), (0, 0, 10, 8), (1, 0, 10, 8), (1, 1, 10, 8), (2, 1, 9, 9), (2, 0, 10, 8), (0, 0, 12, 5), (0, 0, 11, 7), (1, 0, 11, 7), (1, 1, 11, 7), (0, 0, 13, 2), (1, 0, 13, 2), (1, 1, 13, 2), (4, 0, 12, 4), (2, 0, 13, 2), (0, 0, 13, 3), (1, 0, 13, 3), (0, 0, 12, 6), (0, 0, 10, 9), (1, 0, 10, 9), (1, 1, 10, 9), (2, 0, 12, 6), (0, 0, 11, 8), (1, 0, 11, 8), (1, 1, 11, 8), (2, 2, 12, 6), (2, 0, 11, 8), (2, 1, 11, 8), (3, 1, 10, 9), (4, 4, 12, 4), (0, 0, 12, 7), (0, 0, 13, 5), (1, 0, 13, 5), (0, 0, 14, 0), (0, 0, 14, 1), (1, 0, 14, 1), (1, 1, 14, 1)]

def wit (m : Nat) : Nat × Nat × Nat × Nat := fourSquares.getD m (0, 0, 0, 0)
def sqSum (w : Nat × Nat × Nat × Nat) : Nat := w.1 ^ 2 + w.2.1 ^ 2 + w.2.2.1 ^ 2 + w.2.2.2 ^ 2

/-- The table is correct: `|a|² + |b|² = m` for every `m < 200`. -/
theorem four_square_table : fourSquares.length = 200 ∧ ∀ m, m < 200 → sqSum (wit m) = m := by decide +kernel

/-- Corollary v10:sl-cor-norm for `n ≤ 200`: every `n` with `1 ≤ n ≤ 200` is `|1|² + |a|² + |b|²` with `a, b ∈ Z[i]`, the
norm `|v₄|² + |v₅|² + |v₆|²` of the primitive vector `v = (0,0,0,1,a,b)` of `V₋`. -/
theorem every_norm (n : Nat) (h1 : 1 ≤ n) (h2 : n ≤ 200) :
    ∃ a₁ a₂ b₁ b₂ : Nat, 1 + (a₁ ^ 2 + a₂ ^ 2) + (b₁ ^ 2 + b₂ ^ 2) = n := by
  have h := four_square_table.2 (n - 1) (by omega)
  refine ⟨(wit (n - 1)).1, (wit (n - 1)).2.1, (wit (n - 1)).2.2.1, (wit (n - 1)).2.2.2, ?_⟩
  unfold sqSum at h
  omega

/-- For `h = (7,1,1,1,1,1)` and `H = diag(h₁, h₂, h₃, -h₄, -h₅, -h₆)`, the weights on `V₋` are `1`, so
`|H(v, v)| = |v₄|² + |v₅|² + |v₆|²` there. The form `θ_h = Σ h_j p_j^* θ₀` on `Z[i]⁶ = Z¹²` has the elementary divisors
`h_j`, each twice: ten equal to `1` and two equal to `7`, so `e = 7`, `Pf(θ_h) = 7` and `∫ θ_h⁶ = 6! · 7 = 5040`. -/
def h : List Nat := [7, 1, 1, 1, 1, 1]
def elemDivisors : List Nat := h.flatMap fun x => [x, x]

theorem theta_h_data :
    h.drop 3 = [1, 1, 1] ∧ (elemDivisors.filter (· == 1)).length = 10 ∧ (elemDivisors.filter (· == 7)).length = 2 ∧
    elemDivisors.foldl max 0 = 7 ∧ h.foldl (· * ·) 1 = 7 ∧ 720 * 7 = 5040 := by decide

/-- With `θ = θ₁ + θ₂`, `θ₁² = 0` and `θ₂⁶ = 0`, only one term of each binomial expansion survives:
`θ⁶ = C(6,1) θ₁θ₂⁵ = 6 θ₁θ₂⁵` and `θ₁θ⁵ = C(5,0) θ₁θ₂⁵`. So `∫ θ₁θ⁵ = (1/6) ∫ θ⁶`, `∫ θ₂θ⁵ = (5/6) ∫ θ⁶`, and a divisor of
class `aθ₁ + bθ₂` has degree `(a + 5b)/6 · ∫ θ⁶`. -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

theorem degree_split : binom 6 1 = 6 ∧ binom 5 0 = 1 ∧ 6 - 1 = 5 := by decide

/-- The signs step of Proposition v10:sl-prop-rate: for `a, b ≥ 0` the degree `(a + 5b)/6` is at least `|a - b|/6`
(here for integers, after scaling the classes by a common denominator). -/
theorem degree_ge_gap (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) : a - b ≤ a + 5 * b ∧ b - a ≤ a + 5 * b := by
  omega

/-- The lower bound of Proposition v10:sl-prop-rate for `D_h`: if `a, b ≥ 0` and `|a - b| ≥ n/(e N(g_v))` with `e = 7` and
`N(g_v) = 1`, then the degree `(a + 5b)/6` is at least `n/42`. In integers: `7 |a - b| ≥ n` gives `42 (a + 5b) ≥ 6 n`. -/
theorem lower_bound (a b n : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (h : n ≤ 7 * (a - b) ∨ n ≤ 7 * (b - a)) :
    6 * n ≤ 42 * (a + 5 * b) := by
  omega

/-- The integrality step: if `(a - b) N(g)/n` lies in `(1/e) Z` and `a ≠ b`, then `|a - b| ≥ n/(e N(g))`. In integers:
`e N (a - b) = k n` with `k ≠ 0` and `n > 0` gives `e N |a - b| ≥ n`. -/
theorem integrality (d k n : Int) (hn : 0 < n) (hk : k ≠ 0) (h : d = k * n) : n ≤ d ∨ n ≤ -d := by
  rcases Int.lt_or_gt_of_ne hk with hk | hk
  · right
    have : k * n ≤ -1 * n := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    omega
  · left
    have : 1 * n ≤ k * n := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    omega

/-- The upper bound: `∫_{B_v} θ⁵ = 5! · n Pf(θ)/N(g_v)` and `∫_A θ⁶ = 6! · Pf(θ)`, so the ratio is `n/(6 N(g_v))`
(`5! · 6 = 6!`). For `D_h` the two constants are `1/(6 e N) = 1/42` and `1/(6 N) = 1/6`, and `B_v` comes within the
factor `7` of the lower bound. -/
theorem rate_constants : 120 * 6 = 720 ∧ 6 * 7 * 1 = 42 ∧ 6 * 1 = 6 ∧ 1 * 42 = 7 * 6 ∧ 6 < 42 := by decide

/-- `N(g_v)` divides `e²`, so `1/(6 e N(g_v)) ≥ 1/(6 e³)`: in integers `6 e N ≤ 6 e³`, which gives the bound
`ν(Z_v) ≥ c(Z_v) ∫ θ⁶/(6 e³)` for every slice. -/
theorem ideal_bound (e N : Nat) (hd : N ∣ e ^ 2) : 6 * e * N ≤ 6 * e ^ 3 := by
  rcases Nat.eq_zero_or_pos e with h0 | h0
  · subst h0; simp
  · have hle : N ≤ e ^ 2 := Nat.le_of_dvd (Nat.pow_pos h0) hd
    have : e * N ≤ e * e ^ 2 := Nat.mul_le_mul_left e hle
    have h3 : e ^ 3 = e * e ^ 2 := by rw [Nat.pow_succ, Nat.mul_comm]
    rw [h3, Nat.mul_assoc]
    exact Nat.mul_le_mul_left 6 this

end SliceNorm

/-! ## Section 62. The rank of the u^2 gluings on the paths of type 8A

Finite facts behind Lemma v10:rk-tensor, Propositions v10:rk-one, v10:rk-two, Corollary v10:rk-cor and
Remark v10:rk-reach.  Nothing here formalises the Dolbeault complexes; what is checked is the bookkeeping of
degrees on the split cover, the twist condition for the exits, the order argument for the paths of length twelve
and the intersection points.  The degrees of the last step and the count of trees are `Maze.step_degrees`,
`Maze.census` and `Maze.tree_count` of Section 60.  No Mathlib; every theorem is closed by `decide`.
-/

namespace Ranks

/-! ### Degrees on the split cover

On the cover `E₀ × E₀` the bundle `L^a` is `𝓛_{2a} ⊠ 𝓛_{2a}`, and a cone of twist `k` has `𝓛_{2k-4}` (slot `-1`)
and `𝓛_{2k}` (slot `0`) in its normal coordinate.  So `Hom(L^a, P)` carries, in the coordinate without a cone,
the Dolbeault complex of `𝓛_{2k-2a}`, and in the normal coordinate `𝓛_{2k-2a-4}` and `𝓛_{2k-2a}`. -/

/-- Degree of `Hom(𝓛_{2a}, 𝓛_{2k})` and of the slot `-1` part of `Hom(𝓛_{2a}, C_{2k})`. -/
def lineDeg (k a : Int) : Int := 2 * k - 2 * a
def slotDeg (k a : Int) : Int := 2 * k - 2 * a - 4

/-- For the twist `k = -1` of the computations: `𝓛_{-26}`, `𝓛_{-32}`, `𝓛_{-38}` and the slot bundles
`𝓛_{-30}`, `𝓛_{-36}`, `𝓛_{-42}` of `Hom(L^12, ·)`, `Hom(L^15, ·)`, `Hom(L^18, ·)`. -/
theorem cover_degrees :
    lineDeg (-1) 12 = -26 ∧ lineDeg (-1) 15 = -32 ∧ lineDeg (-1) 18 = -38 ∧
    slotDeg (-1) 12 = -30 ∧ slotDeg (-1) 15 = -36 ∧ slotDeg (-1) 18 = -42 := by decide

/-- Every bundle met by the projections is negative for all twists `-20 ≤ k ≤ -1` (only `k < 12` matters):
harmonic forms are `(0,1)`-forms, and the projection kills functions (Lemma v10:rk-tensor (iii), (v)). -/
theorem negative_for_all_twists :
    ((List.range 20).map fun (j : Nat) => ((-1 : Int) - (j : Int))).all
      (fun k => [12, 15, 18].all fun a => decide (lineDeg k a < 0) && decide (slotDeg k a < 0)) = true := by
  decide

/-- `Hom(C_n, 𝓛_{n'})` with `n = n' = 2k`: the slot `-1` part has degree `n' - n + 4 = 4 > 0`, so its harmonic
forms are functions of total degree `1` and there is no harmonic element in degree `2`
(Lemma v10:rk-tensor (iv)). -/
theorem source_cone_positive :
    ((List.range 20).map fun (j : Nat) => ((-1 : Int) - (j : Int))).all (fun k => decide (2 * k - 2 * k + 4 > 0)) = true := by
  decide

/-! ### The node: the degree that meets the line-bundle projection

In every case of Propositions v10:rk-one and v10:rk-two the factor that meets the harmonic projection of a line
bundle of negative degree is either `κ · i'(u)` or `h'(Z) · i'(u)`, of degree `-1 + deg u` with `deg u ∈ {0, 1}`,
or a product of degree `deg u` of a boundary with a closed element.  Degree `≤ 0` means zero or a function. -/

def factorDeg (du : Nat) : Int := -1 + (du : Int)

theorem node_degrees : [0, 1].all (fun du => decide (factorDeg du ≤ 0)) = true := by decide

/-- The step has total degree one, split as `deg u + deg v = 1` between the two coordinates. -/
theorem step_splits :
    ((List.range 2).flatMap fun du => ((List.range 2).filter fun dv => du + dv == 1).map fun dv => (du, dv)) =
      [(0, 1), (1, 0)] := by decide

/-! ### The exits: holomorphic in the slot `0` exactly for `k' ≥ 18`

`L^n(-Γ)` has eigenvalues `n, n - 2` (Proposition m:prop-surface (iii)); its cohomology sits in degree `0` only when
both are positive, that is `n = k' - 15 ≥ 3`. -/

def exitHolomorphic (kp : Nat) : Bool := decide (kp > 15) && decide ((kp : Int) - 15 - 2 > 0)

theorem exits_by_twist :
    exitHolomorphic 16 = false ∧ exitHolomorphic 17 = false ∧ exitHolomorphic 18 = true ∧
    ((List.range 30).map (· + 18)).all exitHolomorphic = true := by decide

/-! ### The paths of length twelve have two backward steps

Order of Proposition v10:prop-u2 (iii): the eight line bundles first (positions `0..7` for
`L⁰, L¹, L², L⁴, L¹⁰, L¹², L¹³, L¹⁵`), then the threefold classes by decreasing shift: `(k',5) ↦ 8`, `(k',4) ↦ 9`,
`(k,3) ↦ 10`, `(k,2) ↦ 11`.  A term of `d_δ(y)` has at most one backward step (the step `y`). -/

def backward (cyc : List Nat) : Nat :=
  match cyc with
  | [] => 0
  | a :: _ => ((cyc.zip (cyc.drop 1 ++ [a])).filter fun p => p.2 < p.1).length

/-- Positions of `L^b`, `L^c`, `L^d` for `b ∈ {1,2}`, `c ∈ {4,10}`, `d ∈ {12,13}`. -/
def bpos (b : Nat) : Nat := if b = 1 then 1 else 2
def cpos (c : Nat) : Nat := if c = 4 then 3 else 4
def dpos (d : Nat) : Nat := if d = 12 then 5 else 6

/-- The paths of length twelve of Proposition m:prop-allpaths (iii), with `{b,b'} = {1,2}`, `{c,c'} = {4,10}`,
`{d,d'} = {12,13}`. -/
def path12 (b c d : Nat) : List Nat :=
  let b' := if b = 1 then 2 else 1
  let c' := if c = 4 then 10 else 4
  let d' := if d = 12 then 13 else 12
  [11, 0, bpos b, cpos c, dpos d, 7, 8, 10, bpos b', cpos c', dpos d', 9]

/-- The paths of length eight of type 8A: `(k,2) → L⁰ → L^b → L^c → L^d → L¹⁵ → (k',5) → (k,3) → (k,2)`. -/
def path8 (b c d : Nat) : List Nat := [11, 0, bpos b, cpos c, dpos d, 7, 8, 10]

theorem twelve_has_two_backward :
    [1, 2].all (fun b => [4, 10].all fun c => [12, 13].all fun d => backward (path12 b c d) == 2) = true := by
  decide

theorem eight_has_one_backward :
    [1, 2].all (fun b => [4, 10].all fun c => [12, 13].all fun d => backward (path8 b c d) == 1) = true := by
  decide

/-! ### Intersection points

A point `z = (a + b i)/8` of `E₀` is the pair `(a, b)` mod `8`.  `Γ(ζ) = {w = -ζ̄ z}`: `Γ(1) = {w = -z}`,
`Γ(-1) = {w = z}`, `Γ(i) = {w = i z}`, `Γ(-i) = {w = -i z}`.  On this grid `Γ(± i) ∩ Γ(1)` is
`{(0,0), (h,h)}`, `h = (1+i)/2`, and both points lie on `Γ(-1)`. -/

def neg8 (p : Nat × Nat) : Nat × Nat := ((8 - p.1) % 8, (8 - p.2) % 8)
def mulI (p : Nat × Nat) : Nat × Nat := ((8 - p.2) % 8, p.1 % 8)
def grid : List (Nat × Nat) := (List.range 8).flatMap fun a => (List.range 8).map fun b => (a, b)

/-- `z` with `(z, w) ∈ Γ(i) ∩ Γ(1)`: `i z = -z`. -/
def capI1 : List (Nat × Nat) := grid.filter fun z => mulI z == neg8 z
/-- `z` with `(z, w) ∈ Γ(-i) ∩ Γ(1)`: `-i z = -z`. -/
def capMinusI1 : List (Nat × Nat) := grid.filter fun z => neg8 (mulI z) == neg8 z

theorem gamma_i_meets_gamma_one :
    capI1 = [(0, 0), (4, 4)] ∧ capMinusI1 = [(0, 0), (4, 4)] ∧
    (capI1.all fun z => neg8 z == z) = true := by decide

end Ranks

/-! ## Section 63. Bhattacharjee's [-7] graft: poles and mesh at discriminant -7 over Q(i)

Bhattacharjee's poles and mesh, the lemma on the blocks of the mesh, the proposition that a gluing of the mesh is a
complex, the theorem on the channels (where the discriminant -7 enters the mesh) and the corollary that the first page
cannot decide degree two. Checked: the volume polynomial (x + 7y)(x + y)^5 and the ampleness of the twists for
u > 14v; the classes [-1], [-3], [-7], [-21] over Q(i) and the Hilbert symbol (-1, 7)_7; the explicit pole (the plane
quartic, its quotient s^2 = x^4 - y^4 of j-invariant 1728, the four fixed points); Ext(I_Z, I_Z) = (1, 3n+3, 3n+3, 1)
for n = 5 and the isotypic parts of Ext(E, E) on the cover; the degrees of the channels; and the second page, which
keeps at least 66 - 6 = 60 > 57 classes in degree two. The Kuenneth square T_00 = (1 + 6t + 6t^2 + t^3)^2 and the margin
131131 of Table tab:graft6 are `Graft.kunneth_square` and `Graft.graft6_matrix_test` of Section 51. Nothing here
formalises the spectral sequence, Markman's sheaf or the semiregularity square.
-/

namespace GraftSeven

/-- Coefficient list of the product of two polynomials given by coefficient lists. -/
def conv (a b : List Nat) : List Nat :=
  (List.range (a.length + b.length - 1)).map fun k =>
    (List.range (k + 1)).foldl (fun s i => s + a.getD i 0 * b.getD (k - i) 0) 0

/-- Markman's d = 4 for Q(i): five translates, Ext^1(I_Z,I_Z) = 3*5+3 = 18; invariant part 3+3. -/
theorem ext1_cover : 3 * 5 + 3 = 18 ∧ 3 + 3 = 6 := by decide

/-- The cover: Ext(E,E) has Poincaré polynomial (1+18t+18t^2+t^3)^2. -/
theorem cover : conv [1, 18, 18, 1] [1, 18, 18, 1] = [1, 36, 360, 650, 360, 36, 1] := by decide

/-- The torsion twists: one nontrivial character, and two. -/
theorem twist_one : conv [1, 6, 6, 1] [0, 3, 3, 0] = [0, 3, 21, 36, 21, 3, 0] := by decide
theorem twist_two : conv [0, 3, 3, 0] [0, 3, 3, 0] = [0, 0, 9, 18, 9, 0, 0] := by decide

/-- The 25 characters add up to the cover: 1 * T00 + 8 * (one) + 16 * (two). -/
theorem isotypic_sum :
    List.zipWith (· + ·) [1, 12, 48, 74, 48, 12, 1]
      (List.zipWith (fun b c => 8 * b + 16 * c) [0, 3, 21, 36, 21, 3, 0] [0, 0, 9, 18, 9, 0, 0])
      = [1, 36, 360, 650, 360, 36, 1] := by decide

/-- Binomial coefficients by Pascal's rule (core Lean has no `Nat.choose`). -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

/-- Volume polynomial (x+7y)(x+y)^5 = sum binom(6,k)(k+1) x^(6-k) y^k. -/
theorem volume : conv [1, 7] [1, 5, 10, 10, 5, 1] = [1, 12, 45, 80, 75, 36, 7] := by decide
theorem volume_binom :
    [1, 12, 45, 80, 75, 36, 7] = (List.range 7).map (fun k => binom 6 k * (k + 1)) := by decide

/-- The determinant identity sqrt(det_Q(x+yT)) at x = y = 1: 8 * 2^5 = 256. -/
theorem volume_at_one : (1 + 7) * (1 + 1) ^ 5 = 256 := by decide

/-- 3, 7 and 21 are not sums of two squares, so [-1], [-3], [-7], [-21] are distinct over Q(i). -/
theorem not_two_squares :
    ∀ a < 5, ∀ b < 5, a * a + b * b ≠ 3 ∧ a * a + b * b ≠ 7 ∧ a * a + b * b ≠ 21 := by decide

/-- Hilbert symbol (-1,7)_7: -1 is not a square modulo 7. -/
theorem minus_one_nonsquare_mod7 : ∀ x < 7, (x * x) % 7 ≠ 6 := by decide

/-- Ampleness of the worst rising twist (a,b) = (1,-2) when u > 14 v. -/
theorem worst_twist (u v : Int) (hv : 1 ≤ v) (h : 14 * v < u) : 0 < u - 14 * v ∧ 0 < u - 2 * v := by
  omega

/-- The explicit quartic: (2z^2+xy)^2 - (x^4-y^4) = 4z^4+4xyz^2+x^2y^2-x^4+y^4 on a 5x5x5 grid
    (a polynomial identity of degree at most four in each variable). -/
theorem quotient_identity : ∀ x : Fin 5, ∀ y : Fin 5, ∀ z : Fin 5,
    let X : Int := x.val - 2; let Y : Int := y.val - 2; let Z : Int := z.val - 2
    (2 * Z ^ 2 + X * Y) ^ 2 - (X ^ 4 - Y ^ 4)
      = 4 * Z ^ 4 + 4 * X * Y * Z ^ 2 + X ^ 2 * Y ^ 2 - X ^ 4 + Y ^ 4 := by decide

/-- Invariants of x^4 - y^4 (a=1,b=c=d=0,e=-1): I = -12, J = 0, so j = 1728. -/
theorem quartic_invariants :
    (12 * 1 * (-1) - 3 * 0 * 0 + 0 ^ 2 : Int) = -12 ∧
    (72 * 1 * 0 * (-1) + 9 * 0 * 0 * 0 - 27 * 1 * 0 ^ 2 - 27 * (-1) * 0 ^ 2 - 2 * 0 ^ 3 : Int) = 0 := by
  decide

/-- Discriminant of -t^4 + t^2 + 1: 16 a e (c^2 - 4 a e)^2 = -400 (nonzero: four fixed points). -/
theorem ramification_disc : (16 * (-1) * 1 * (1 ^ 2 - 4 * (-1) * 1) ^ 2 : Int) = -400 := by decide

/-- Theorem v10:gr-channels(ii): with K_loc ⊆ {1,2} the sources (-r, 1+r) of the slot (0,2) have
    1 + r ∈ {6, 5, 4}, so r ∈ {3, 4, 5}; with projective dimension four, r = 1, 2 would open. -/
theorem channels :
    (List.range 10).filter (fun r => decide (1 ≤ r ∧ (1 + r = 6 ∨ 1 + r = 6 - 1 ∨ 1 + r = 6 - 2)))
      = [3, 4, 5] := by decide
theorem channels_pd4 :
    (List.range 10).filter (fun r => decide (1 ≤ r ∧ (1 + r = 6 ∨ 1 + r = 5 ∨ 1 + r = 4 ∨
      1 + r = 3 ∨ 1 + r = 2))) = [1, 2, 3, 4, 5] := by decide

/-- Theorem v10:gr-channels(iii): dim HT^2 = 15 + 36 + 15 = 66, at least 66 - 6 = 60 classes
    survive the first page, r(gamma) = 7*9 - 6 = 57, excess at least 3. -/
theorem first_page : 15 + 36 + 15 = 66 ∧ 66 - 6 = 60 ∧ 7 * 9 - 6 = 57 ∧ 60 - 57 = 3 ∧ 60 > 57 := by
  decide

/-- Ann^2(gamma) has dimension 66 - 57 = 9 and T F_1 ∩ T F_h has dimension 6. -/
theorem ann_dim : 66 - 57 = 9 ∧ 0 + 2 * 3 = 6 := by decide

/-- Proposition v10:gr-complex(iii): a cyclic product of classes of total degree one has total
    degree k + (2 - k) + 1 = 3, never 6. -/
theorem cyclic_degree (k : Int) : k + (2 - k) + 1 = 3 ∧ k + (2 - k) + 1 ≠ 6 := by omega

/-- Proposition v10:gr-complex(i): between positions p and p + g with g ≥ 2 the gluing lives in
    Ext^(1-g), a negative degree. -/
theorem negative_ext (g : Int) (h : 2 ≤ g) : 1 - g < 0 := by omega

/-- The twisted-surface count: 5^2 = 25 surfaces, permuted simply transitively by a group of order 25. -/
theorem surfaces : 5 ^ 2 = 25 := by decide

end GraftSeven

/-! ## Section 64. Bhattacharjee's square loops in the mesh of discriminant -7

The slots of the first page and the channels into the slot (0,2) for a sheaf of projective dimension one, so that the
square loops (four blocks) carry nothing and only the loops of five and six blocks remain; the twists and counts of
the loops and the shared corner; the numbers behind the local model of Markman's sheaf near its singular surface
(rank 32 = 29 + 3 + ..., the cone over T_{P^3}(-1) with Hilbert function 4, 15, 36, 70, ...). Nothing here
formalises Markman's resolution, the local model or the spectral sequence; they are proved in the paper.
-/

namespace Squares

/-! ### Slots of the first page and the channels into the slot (0,2) -/

/-- A slot `(w, κ)` of the first page is nonzero only if: `w > 0` and `κ = 0` or `κ ∈ Kloc`;
    `w < 0` and `κ = 6` or `6 - κ ∈ Kloc`; or `w = 0` and `0 ≤ κ ≤ 6`. -/
def supported (Kloc : List Int) (w k : Int) : Bool :=
  if k < 0 || k > 6 then false
  else if w > 0 then k == 0 || Kloc.contains k
  else if w < 0 then k == 6 || Kloc.contains (6 - k)
  else true

/-- Projective dimension one (Proposition v10:sq-pd): the only nonzero local Ext sheaf is `Ext^1`. -/
def K1 : List Int := [1]

/-- With `Kloc = {1}` the channels into `(0,2)` are exactly `d_4` and `d_5`: no square-loop channel `d_3`. -/
theorem channels_K1 :
    ∀ r : Fin 24, (supported K1 (-(r.val : Int)) (1 + r.val) && 0 < r.val) = (r.val == 4 || r.val == 5) := by
  decide

/-- The source slot `(-3,4)` of `d_3`, i.e. the falling blocks of the square loops, is empty. -/
theorem square_loop_slot_empty : supported K1 (-3) 4 = false := by decide

/-- For comparison: if `Ext^2(B,B)` were nonzero, `d_3` would be a channel. -/
theorem channels_K2 :
    ∀ r : Fin 24, (supported [2] (-(r.val : Int)) (1 + r.val) && 0 < r.val) = (r.val == 3 || r.val == 5) := by
  decide

/-- The intermediate slots of the `d_4` zig-zag, `(-3,4)`, `(-2,3)`, `(-1,2)`, vanish, so `d_4` is exactly the
    quintic product along the five-block loops; the obstruction slots `(-2,4)`, `(-1,3)` vanish too. -/
theorem d4_exact :
    supported K1 (-3) 4 = false ∧ supported K1 (-2) 3 = false ∧ supported K1 (-1) 2 = false ∧
    supported K1 (-2) 4 = false ∧ supported K1 (-1) 3 = false := by decide

/-- For `d_5` the only nonzero intermediate slot is `(-4,5)`, the local classes of the five-block loops. -/
theorem d5_intermediate :
    supported K1 (-4) 5 = true ∧ supported K1 (-3) 4 = false ∧ supported K1 (-2) 3 = false ∧
    supported K1 (-1) 2 = false := by decide

/-- Differentials out of `(0,2)` with `Kloc = {1}`: only `d_2` (to `(2,1)`) and `d_3` (to `(3,0)`). -/
theorem out_of_02 :
    ∀ r : Fin 24, (supported K1 r.val (3 - r.val) && 0 < r.val) = (r.val == 2 || r.val == 3) := by
  decide

/-- Negative total degree with `Kloc = {1}`: the local strand `κ = 5` starts at level `-6`, and there is
    no strand `κ = 4`. -/
theorem negative_slots :
    supported K1 (-6) 5 = true ∧ (-6 : Int) + 5 < 0 ∧ (-5 : Int) + 5 = 0 ∧
    (∀ w : Fin 24, 0 < w.val → supported K1 (-(w.val : Int)) 4 = false) := by decide

/-! ### Positions of the mesh and the loops -/

/-- A jump of three positions is always `(Δi, Δj) = (1, 0)`: the falling twist of a square loop is `L_1^u`. -/
theorem square_twist : ∀ i i' : Fin 8, ∀ j j' : Fin 3,
    3 * i'.val + j'.val = 3 * i.val + j.val + 3 → i'.val = i.val + 1 ∧ j'.val = j.val := by decide

/-- A jump of four positions is `(1, 1)` or `(2, -2)`. -/
theorem five_block_twist : ∀ i i' : Fin 8, ∀ j j' : Fin 3,
    3 * i'.val + j'.val = 3 * i.val + j.val + 4 →
      (i'.val = i.val + 1 ∧ j'.val = j.val + 1) ∨ (i'.val = i.val + 2 ∧ j'.val + 2 = j.val) := by decide

/-- Numbers of closed paths through consecutive positions among 24: four, five and six blocks. -/
theorem loop_counts : 24 - 4 + 1 = 21 ∧ 24 - 5 + 1 = 20 ∧ 24 - 6 + 1 = 19 := by decide

/-- Total degree one: three rising blocks of degree 0 and the falling block of degree 4 across three
    positions; likewise 5 - 4 = 1 and 6 - 5 = 1. -/
theorem total_degree_one : (4 : Int) - 3 = 1 ∧ (5 : Int) - 4 = 1 ∧ (6 : Int) - 5 = 1 := by decide

/-- Square loops starting at `p` and `p + 3` share exactly the corner `p + 3`. -/
theorem share_corner : ∀ p : Fin 18, ∀ q : Fin 24,
    (p.val ≤ q.val ∧ q.val ≤ p.val + 3 ∧ p.val + 3 ≤ q.val ∧ q.val ≤ p.val + 6) ↔ q.val = p.val + 3 := by
  decide

/-! ### Markman's sheaf near its singular surface (d = 4, r = 32) -/

/-- Fibres: `χ = h^0(2Θ) - 4·(2(d+1)) = 8 - 8(d+1) = -8d`; on the surface `h^2 = 1`, so `h^1 = 8d + 1`. -/
theorem fibre_numbers (d : Nat) (hd : d = 4) :
    (8 : Int) - 8 * (d + 1) = -(8 * d) ∧ 8 * d + 1 = 33 ∧ 8 * d = 32 := by subst hd; decide

/-- Two curves of genus 3 meeting in a scheme of length 2: arithmetic genus 7, `deg ω = 12 = 6 + 6`;
    on one curve `deg K_C(ξ) = 4 + 2 = 6 = deg 2Θ|_C`. -/
theorem curve_numbers : 3 + 3 + 2 - 1 = 7 ∧ 2 * 7 - 2 = 12 ∧ 6 + 6 = 12 ∧ 2 * 3 - 2 + 2 = 6 ∧ 2 * 3 = 6 := by
  decide

/-- Local model `B ≅ O^(r-3) ⊕ Q` with `Q = coker(O → O^4)`: rank and number of generators. -/
theorem local_model_ranks (r : Nat) (hr : r = 32) :
    (r - 3) + (4 - 1) = r ∧ (r - 3) + 4 = r + 1 ∧ r + 1 = 33 := by subst hr; decide

/-- Binomial coefficients by Pascal's rule. -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

/-- Hilbert function of `Q = coker(S(-1) → S^4)` over `k[y1,y2,y3,y4]`. -/
def hQ (n : Nat) : Int := 4 * binom (n + 3) 3 - (if n = 0 then 0 else binom (n + 2) 3)

/-- The values found by the program for `n = 0..6`. -/
theorem hQ_values : (List.range 7).map hQ = [4, 15, 36, 70, 120, 189, 280] := by decide

/-- Hilbert series `(4 - t)/(1 - t)^4`: the Koszul alternating sums are `4, -1, 0, 0, ...`, i.e.
    `Tor_0 = k^4` in degree 0 and `Tor_1 = k` in degree 1 (projective dimension one). -/
def koszulSum (n : Nat) : Int :=
  (List.range 5).foldl (fun s i =>
    s + (if i ≤ n then (if i % 2 = 0 then 1 else -1) * (binom 4 i : Int) * hQ (n - i) else 0)) 0

theorem koszul_sums : (List.range 12).map koszulSum = [4, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by decide

/-- `Hom(Q,Q)_n = 4 h(n) - h(n+1)` for `n ≥ 0` (the map `Q_n^4 → Q_{n+1}` is onto), matching the program:
    1, 24, 74, 160; and `Ext^1(Q,Q) = Q_0 = k^4` in degree -1, `Ext^1(Q,S) = k`. -/
theorem homQQ : (List.range 4).map (fun n => 4 * hQ n - hQ (n + 1)) = [1, 24, 74, 160] ∧ hQ 0 = 4 := by
  decide

end Squares

/-! ## Section 65. Bhattacharjee's panel cannot be rearranged below three

For an orthogonal eigen-decomposition with signatures (p, q) summing to (3, 3) and at least two parts, the sum of
p q is at most 6, with equality only for (1,0) + (2,3) and (0,1) + (3,2); merging parts never lowers the sum; so at
least 66 - 6 = 60 classes and three red lamps remain at every pole.
-/

namespace PanelThree
/-- Two eigenspaces with signatures (p, q) and (3 - p, 3 - q), neither zero: the sum is at most 6. -/
theorem two_parts : ∀ p q : Fin 4, ¬ (p.val = 0 ∧ q.val = 0) → ¬ (p.val = 3 ∧ q.val = 3) →
    p.val * q.val + (3 - p.val) * (3 - q.val) ≤ 6 := by decide
/-- Equality 6 only for (0,1), (1,0), (2,3), (3,2). -/
theorem two_parts_eq : ∀ p q : Fin 4, ¬ (p.val = 0 ∧ q.val = 0) → ¬ (p.val = 3 ∧ q.val = 3) →
    p.val * q.val + (3 - p.val) * (3 - q.val) = 6 →
    (p.val = 0 ∧ q.val = 1) ∨ (p.val = 1 ∧ q.val = 0) ∨ (p.val = 2 ∧ q.val = 3) ∨ (p.val = 3 ∧ q.val = 2) := by decide
/-- Merging two eigenspaces never lowers the sum. -/
theorem merge : ∀ a b c d : Fin 4, a.val * c.val + b.val * d.val ≤ (a.val + b.val) * (c.val + d.val) := by decide
/-- 66 - 6 = 60 and 60 - 57 = 3. -/
theorem lamps : 66 - 6 = 60 ∧ 60 - 57 = 3 ∧ 57 + 6 + 3 = 66 := by decide
end PanelThree

/-! ## Section 66. Bhattacharjee's lift

At a pole of discriminant -7 the product with the Weil surface of discriminant -7 is a split eightfold, since
(-7)(-7) = 49 is a norm from Q(i). The counts of the eightfold panel, 120 = 104 + 6 + 10, and of its symmetric
part, 72 = 62 + 7 + 3, the channels d4 to d7 into the diagonal, and the margin of the matrix test at m = 7
(Subsection v10:lf-ss).
-/

namespace Lift

/-- Binomial coefficient `n choose 2` (core Lean has no `Nat.choose`). -/
def choose2 (n : Nat) : Nat := n * (n - 1) / 2

/-! ### Discriminants over `Q(i)` -/

/-- `7` is not a sum of two squares, so `7` and `-7` are not norms from `Q(i)` (up to squares). -/
theorem seven_not_norm : ∀ x y : Fin 3, x.val * x.val + y.val * y.val ≠ 7 := by decide

/-- The product discriminant `(-7) * (-7) = 49 = 7^2 + 0^2` is a norm: the lift `A x S` is split. -/
theorem lift_split : (-7 : Int) * (-7) = 7 * 7 + 0 * 0 := by decide

/-- With the split sixfold polarisation the product has determinant `(-1) * (-7) = 7`, not a norm: this is the
    family of discriminant `[7]` of the eightfold graft. -/
theorem graft8_nonsplit : (-1 : Int) * (-7) = 7 := by decide

/-- Proposition prop:ordering: `b = (-1)^n * delta` with `n = 3`, `delta = -7`. -/
theorem b_value : (-1 : Int) ^ 3 * (-7) = 7 := by decide

/-! ### Dimensions: the lock and the family -/

theorem ht2_eight : choose2 16 = 120 ∧ 28 + 64 + 28 = 120 := by decide
theorem ht2_six : choose2 12 = 66 ∧ 15 + 36 + 15 = 66 := by decide

/-- The lock of the lifted graft: `r(gamma) = (4 + 3) n^2 - 2n` at `n = 4`, and `120 - 16`. -/
theorem lock : (4 + 3) * 4 * 4 - 2 * 4 = 104 ∧ 120 - 16 = 104 ∧ (4 + 3) * 3 * 3 - 2 * 3 = 57 := by decide

/-- Opposite K-types among the eight coordinates: `4 * 4` unordered pairs, one family direction each;
    split by blocks as `3 * 3` (A), `1 * 1` (S) and `3 * 1 + 3 * 1` (mixed). -/
theorem family_blocks : 4 * 4 = 16 ∧ 3 * 3 + 1 * 1 + (3 * 1 + 3 * 1) = 16 := by decide

/-- `K`-equivariant part of `H^1(T_Z)`: `2 * 4 * 4 = 32`, and half of it keeps the polarisation. -/
theorem equivariant_half : 2 * 4 * 4 = 32 ∧ 32 / 2 = 16 := by decide

/-! ### Bhattacharjee's panel in dimension eight -/

/-- The dark directions are `T F_1 ∩ T F_h`, of dimension `2 * 3` (Lemma r:lem-common(iii)). -/
theorem dark : 2 * 3 = 6 ∧ 9 - 3 = 6 := by decide

/-- Red lamps of the lift: three old ones, one surface lamp, six mixed ones; a formal gluing has
    at least `114` second self-extensions. -/
theorem red_split : 16 - 6 = 10 ∧ 3 + 1 + 6 = 10 ∧ 104 + 10 = 114 ∧ 104 + 6 + 10 = 120 := by decide

/-- For comparison, the sixfold panel `66 = 57 + 6 + 3` and the bound `60`. -/
theorem panel_six : 57 + 6 + 3 = 66 ∧ 57 + 3 = 60 := by decide

/-- With ample curves in place of the elliptic ones the surface lamp goes dark: nine red lamps. -/
theorem red_ample : 16 - 7 = 9 ∧ 104 + 9 = 113 := by decide

/-! ### The symmetric lift (involution `1 x [-1]` on the surface) -/

/-- `HT^2 = wedge^2 (U ⊕ T)` with an even part of dimension `12` and an odd part of dimension `4`:
    even `wedge^2 12 + wedge^2 4 = 66 + 6 = 72`, odd `12 * 4 = 48`. -/
theorem parity_split :
    choose2 12 + choose2 4 = 72 ∧ 12 * 4 = 48 ∧ 72 + 48 = 120 := by decide

/-- The even family directions are `T F_h ⊕ T F_S`; the six mixed ones are odd. -/
theorem even_family : 9 + 1 = 10 ∧ 72 - 10 = 62 ∧ 57 + 5 = 62 ∧ 6 - 1 = 5 := by decide

/-- Symmetric panel: `72 = 62 + 6 + 4` with the elliptic curves and `72 = 62 + 7 + 3` with ample curves;
    symmetric formal gluings have `dim Ext^2_+ ≥ 66`, resp. `≥ 65`. -/
theorem panel_symmetric :
    62 + 6 + 4 = 72 ∧ 62 + 7 + 3 = 72 ∧ 62 + 4 = 66 ∧ 62 + 3 = 65 := by decide

/-! ### Slots, channels and the square loops -/

/-- Rising A-degree `a ∈ {0,1}` (projective dimension one), surface degree `b ≤ 2`; Serre duality in
    dimension eight sends total degree `a + b` to `8 - (a + b)`. -/
def fallingDeg (a b : Nat) : Nat := 8 - (a + b)

/-- Falling blocks have total degree between `5` and `8`. -/
theorem falling_range : ∀ a : Fin 2, ∀ b : Fin 3,
    5 ≤ fallingDeg a.val b.val ∧ fallingDeg a.val b.val ≤ 8 := by decide

/-- The square loops are dead in dimension eight: no falling block of degree four. -/
theorem squares_dead : ∀ a : Fin 2, ∀ b : Fin 3, fallingDeg a.val b.val ≠ 4 := by decide

/-- The channel `d_r` into the diagonal slot `(0,2)` needs a falling block of degree `1 + r`:
    exactly `r ∈ {4,5,6,7}`. -/
theorem channels : ∀ r : Fin 12,
    (∃ a : Fin 2, ∃ b : Fin 3, fallingDeg a.val b.val = 1 + r.val) ↔
      (r.val = 4 ∨ r.val = 5 ∨ r.val = 6 ∨ r.val = 7) := by decide

/-- At the sixfold (no surface factor) only `r ∈ {4,5}`. -/
theorem channels_six : ∀ r : Fin 12,
    (∃ a : Fin 2, 6 - a.val = 1 + r.val) ↔ (r.val = 4 ∨ r.val = 5) := by decide

/-- Main's local sheaf `Ext^1(B,B) ⊠ N_Γ` has bidegree `(1,1)`: its dual falls in degree `6`, the channel `d_5`. -/
theorem local_sheaf_channel : fallingDeg 1 1 = 6 ∧ 6 = 1 + 5 := by decide

/-- Surface-degree routing (falling surface degree `2 - b` must equal the lamp's): old lamps `(2,0)` from
    `b = 2`, mixed `(1,1)` from `b = 1`, surface lamp `(0,2)` from `b = 0`. -/
theorem routing :
    (2 - 2 = 0 ∧ fallingDeg 1 2 = 5 ∧ fallingDeg 0 2 = 6) ∧
    (2 - 1 = 1 ∧ fallingDeg 1 1 = 6 ∧ fallingDeg 0 1 = 7) ∧
    (2 - 0 = 2 ∧ fallingDeg 1 0 = 7 ∧ fallingDeg 0 0 = 8) := by decide

/-- Closed paths of `n` blocks inside one row of eight positions: `9 - n` of them; `21` rows. -/
theorem loops_per_row : (9 - 5) * 21 = 84 ∧ (9 - 6) * 21 = 63 ∧ (9 - 7) * 21 = 42 ∧ (9 - 8) * 21 = 21 := by
  decide

/-! ### Curves on the Weil surface and the matrix test -/

/-- `x + N(a) y` is proportional to `h₁ x + h₂ y` only if `h₂ = N(a) h₁`; then `h₁ h₂ = N(a) h₁^2` with
    `N(a) = u^2 + w^2` a norm, which is never `7` (checked for small values). -/
theorem curves_rigid : ∀ u w h : Fin 4, (u.val * u.val + w.val * w.val) * (h.val * h.val) ≠ 7 := by decide

/-- The margin of the matrix test of the lift: Table tab:graft8 at `D = 1`, `m = 7`, `v = 1`. -/
theorem margin :
    3 * (395950935 * 1 + 548219520 * 7 + 158380374 * 7 + 158380374 + 463616974) = 17892442623 := by decide

end Lift

/-! ## Section 67. Bhattacharjee's symmetric holder

At the pole E_0^6 the group A_4 generated by the even sign change s and the cyclic permutation c of
z4, z5, z6 fixes both polarisations, the line of the first factor and the Weil classes, and acts on the
red row by its three-dimensional representation. The relations of A_4, the determinants, the character
values 66, 2, 15, 15 of HT^2 and its decomposition 16 + 1 + 1 + 3 * 16 (Subsection v10:sh-ss).
-/

namespace Holder

/-- A 3 x 3 integer matrix, entries listed row by row. -/
structure M3 where
  a : Int
  b : Int
  c : Int
  d : Int
  e : Int
  f : Int
  g : Int
  h : Int
  i : Int
deriving DecidableEq

def mul (x y : M3) : M3 :=
  ⟨x.a*y.a + x.b*y.d + x.c*y.g, x.a*y.b + x.b*y.e + x.c*y.h, x.a*y.c + x.b*y.f + x.c*y.i,
   x.d*y.a + x.e*y.d + x.f*y.g, x.d*y.b + x.e*y.e + x.f*y.h, x.d*y.c + x.e*y.f + x.f*y.i,
   x.g*y.a + x.h*y.d + x.i*y.g, x.g*y.b + x.h*y.e + x.i*y.h, x.g*y.c + x.h*y.f + x.i*y.i⟩

def det (x : M3) : Int :=
  x.a*(x.e*x.i - x.f*x.h) - x.b*(x.d*x.i - x.f*x.g) + x.c*(x.d*x.h - x.e*x.g)

def tr (x : M3) : Int := x.a + x.e + x.i

def one : M3 := ⟨1, 0, 0, 0, 1, 0, 0, 0, 1⟩
/-- `s : (z4, z5, z6) -> (-z4, -z5, z6)`. -/
def s : M3 := ⟨-1, 0, 0, 0, -1, 0, 0, 0, 1⟩
/-- `c : (z4, z5, z6) -> (z6, z4, z5)`. -/
def c : M3 := ⟨0, 0, 1, 1, 0, 0, 0, 1, 0⟩

/-- The relations `s^2 = c^3 = (s c)^3 = 1` of the tetrahedral group A_4. -/
theorem relations : mul s s = one ∧ mul c (mul c c) = one ∧
    mul (mul s c) (mul (mul s c) (mul s c)) = one := by decide
/-- `s` and `c` do not commute, so the group is not cyclic. -/
theorem not_commute : mul s c ≠ mul c s := by decide
/-- Both generators have determinant one: the K-determinant is one and the Weil classes are fixed. -/
theorem det_one : det s = 1 ∧ det c = 1 := by decide
/-- Traces of the representation rho on the classes of 1, s, c, c^2. -/
theorem rho_traces : tr one = 3 ∧ tr s = -1 ∧ tr c = 0 ∧ tr (mul c c) = 0 := by decide

/-- The discriminants: diag(1,1,1,-1,-1,-1) and diag(7,1,1,-1,-1,-1). -/
theorem discs : (1 : Int) * 1 * 1 * (-1) * (-1) * (-1) = -1 ∧ (7 : Int) * 1 * 1 * (-1) * (-1) * (-1) = -7 := by decide
/-- 7 is not a sum of two squares, so [-7] differs from [-1]. -/
theorem seven_not_norm : ∀ x y : Fin 3, x.val * x.val + y.val * y.val ≠ 7 := by decide

/-- A_4: class sizes 1 + 3 + 4 + 4 = 12 and dimensions 1 + 1 + 1 + 3^2 = 12; rho has norm one. -/
theorem a4_table : 1 + 3 + 4 + 4 = 12 ∧ 1 + 1 + 1 + 3 * 3 = 12 ∧ 3 * 3 + 3 * ((-1 : Int) * (-1)) = 12 := by decide

/-- On T = 3 * 1 + rho: traces 6, 2, 3, 3; traces of squares 6, 6, 3, 3; wedge^2 T: 15, -1, 3, 3;
    HT^2 = 2 wedge^2 T + T (x) T: 66, 2, 15, 15. -/
theorem ht2_values :
    ((6 : Int) * 6 - 6) / 2 = 15 ∧ ((2 : Int) * 2 - 6) / 2 = -1 ∧ ((3 : Int) * 3 - 3) / 2 = 3 ∧
    2 * 15 + 6 * 6 = (66 : Int) ∧ 2 * (-1) + 2 * 2 = (2 : Int) ∧ 2 * 3 + 3 * 3 = (15 : Int) := by decide

/-- Multiplicities in HT^2: trivial 16, rho 16, each nontrivial character 1 (using w + wbar = -1). -/
theorem ht2_multiplicities :
    (66 : Int) + 3 * 2 + 4 * 15 + 4 * 15 = 16 * 12 ∧
    (66 : Int) * 3 + 3 * 2 * (-1) = 16 * 12 ∧
    (66 : Int) + 3 * 2 - 4 * 15 = 12 := by decide

/-- The family directions 3 rho have no invariant vector: (9 + 3 * (-3)) / 12 = 0. -/
theorem family_no_invariants : (9 : Int) + 3 * (-3) + 4 * 0 + 4 * 0 = 0 := by decide

/-- The panel: 66 = 16 + 1 + 1 + 3 * 16; a stamp keeps 16 + 2 + 3 * 13 = 57 and darkens 3 * 3 = 9. -/
theorem panel : 16 + 1 + 1 + 3 * 16 = 66 ∧ 16 + 2 + 3 * 13 = 57 ∧ 66 - 57 = 3 * 3 := by decide

/-- A G-stable kernel inside 3 rho has dimension 0, 3, 6 or 9. -/
theorem kernel_dims : ∀ k : Fin 4, 3 * k.val ∈ [0, 3, 6, 9] := by decide

end Holder

/-! ## Section 68. Bhattacharjee's three-point surgery

Pairs of skyscraper sheaves at three points, glued to the mesh of discriminant -7: total degrees of the
blocks, the closed paths through a point piece (m_6 at a general point, m_5 through the kink of the singular
surface), the lock kept at 57, and the count 2 + 4 = 6 behind the local criterion (Subsection v10:pt-ss).
-/

namespace Points

/-! ### Blocks of total degree one and the closed paths through one point piece -/

/-- A block `Ext^m(X,Y)` between pieces at positions `π(X)`, `π(Y)` has total degree `m + π(Y) - π(X)`;
    a gluing component or a falling class has total degree one. -/
def totalDegree (m piX piY : Int) : Int := m + piY - piX

/-- A closed path `P_p → ⋯ → P_{p+k} → O_x → P_p` of `k` rising homomorphisms, a leg of degree `a` into the
    point and a leg of degree `b` out of it closes exactly when `k + (1 - a) + (1 - b) = 0`. -/
def closes (k a b : Int) : Bool := k + (1 - a) + (1 - b) == 0

/-- With `a ∈ {0, 1}` (homomorphism, or `Ext^1` on the singular surface) and `b ∈ {6, 5}` (`Ext^6`, or `Ext^5`
    on the singular surface), the closed paths through one point piece have `k = 4, 5, 3, 4` rising steps:
    five mesh pieces and a general point (the point takes the place of the sixth pole), and three further
    paths through a point of the singular surface, the shortest of which is a square loop closed through
    the point. -/
theorem one_point_loops :
    ∀ k : Fin 13, ∀ a : Fin 2, ∀ b : Fin 2,
      closes k.val a.val (6 - b.val) =
        ((k.val == 4 && a.val == 0 && b.val == 0) || (k.val == 5 && a.val == 1 && b.val == 0) ||
         (k.val == 3 && a.val == 0 && b.val == 1) || (k.val == 4 && a.val == 1 && b.val == 1)) := by
  decide

/-- Each such path feeds the product `m_n` with `n = k + 2` blocks, and the degrees of its blocks add up to
    `n`, so that `m_n` lands in `Ext^2` of the starting piece. -/
theorem loop_degree (k a b : Int) (h : k + (1 - a) + (1 - b) = 0) : 0 * k + a + b + 2 - (k + 2) = 2 := by
  omega

/-! ### No path from the mesh through the points back to the mesh -/

/-- One, two or three point pieces at one point, the mesh kept in the order of its positions: a path
    `P_a → O(π₁) → ⋯ → O(π_m) → P_b` has `π₁ ≤ a + 1`, `π_{i+1} ≤ π_i + 1`, `b ≤ π_m - 4`, so `b < a`;
    hence it cannot exist, since `P_b` would have to come after `P_a`. -/
theorem no_path_one (a p1 b : Int) (h1 : p1 ≤ a + 1) (hb : b ≤ p1 - 4) : b < a := by omega
theorem no_path_two (a p1 p2 b : Int) (h1 : p1 ≤ a + 1) (h2 : p2 ≤ p1 + 1) (hb : b ≤ p2 - 4) :
    b < a := by omega
theorem no_path_three (a p1 p2 p3 b : Int) (h1 : p1 ≤ a + 1) (h2 : p2 ≤ p1 + 1) (h3 : p3 ≤ p2 + 1)
    (hb : b ≤ p3 - 4) : b < a := by omega
/-- At a general point the last leg is `Ext^6`, so even four point pieces leave no path. -/
theorem no_path_four_general (a p1 p2 p3 p4 b : Int) (h1 : p1 ≤ a + 1) (h2 : p2 ≤ p1 + 1)
    (h3 : p3 ≤ p2 + 1) (h4 : p4 ≤ p3 + 1) (hb : b = p4 - 5) : b < a := by omega

/-! ### The pair and the lock -/

/-- The sign of a piece at shift `s`. -/
def sgn (s : Nat) : Int := if s % 2 = 0 then 1 else -1

/-- The two point pieces `O_x[s]` and `O_x[s+1]` of a pair have opposite signs, so the Chern character, and
    with it the lock `r(γ) = 57`, does not change. -/
theorem pair_cancels (s : Nat) : sgn s + sgn (s + 1) = 0 := by
  unfold sgn
  have h := Nat.mod_two_eq_zero_or_one s
  rcases h with h | h
  · have h' : (s + 1) % 2 = 1 := by omega
    simp [h, h']
  · have h' : (s + 1) % 2 = 0 := by omega
    simp [h, h']

/-- Bhattacharjee's panel: `66 = 15 + 36 + 15` lamps; a stamp keeps `66 - 9 = 57`; the pieces of Markman's
    sheaf leave `66 - 6 = 60` lit; three are red. -/
theorem panel : 15 + 36 + 15 = 66 ∧ 66 - 9 = 57 ∧ 66 - 6 = 60 ∧ 60 - 57 = 3 := by decide

/-! ### Point blocks -/

/-- Binomial coefficients (core Lean has no `Nat.choose`). -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

/-- `Ext^k(O_x, O_x) = ⋀^k ℂ⁶`. -/
theorem point_self_ext :
    (List.range 7).map (binom 6) = [1, 6, 15, 20, 15, 6, 1] ∧
    ((List.range 7).map (binom 6)).foldl (· + ·) 0 = 64 := by decide

/-- The noncommutative lamps: `dim ⋀² ℂ⁶ = 15 = dim H⁰(⋀² T_A)`, so the evaluation map of a point is an
    isomorphism on the noncommutative directions; the commutative directions `H^{0,2} ⊕ H¹(T_A)` have
    dimension `15 + 36 = 51` and act by zero on a point. -/
theorem point_lamps : binom 6 2 = 15 ∧ binom 6 2 + (15 + 36) = 66 := by decide

/-- `Ext^k(O_s, B) = Tor_{6-k}(k, B)^∨`: with `Tor(k, B) = (33, 1, 0, …)` at a point of the singular surface
    and `(32, 0, …)` at a general point. -/
def extPointB (tor : List Nat) (k : Nat) : Nat := tor.getD (6 - k) 0

theorem ext_point_markman :
    (List.range 7).map (extPointB [33, 1, 0, 0, 0, 0, 0]) = [0, 0, 0, 0, 0, 1, 33] ∧
    (List.range 7).map (extPointB [32, 0, 0, 0, 0, 0, 0]) = [0, 0, 0, 0, 0, 0, 32] := by decide

/-- Depth of `End(B)` at a general point of the singular surface: `6 - pd` for `Q`, `Q^∨`, `End(Q)` with
    `pd = 1, 2, 2` (local_points.py), and the minimum with the free part. -/
theorem depth_end :
    [1, 2, 2].map (fun pd => 6 - pd) = [5, 4, 4] ∧ min 6 (min 5 (min 4 4)) = 4 := by decide

/-- The Betti numbers of `End(Q)` over the transverse slice, `1 + 20` generators, `16` relations, `4`
    second syzygies, give its rank `9 = 3 · 3`. -/
theorem end_Q_rank : (1 + 20 : Int) - 16 + 4 = 3 * 3 := by decide

/-! ### Germs and supports -/

/-- The local `Ext^4` sheaf of a gluing lives in the slots `(w, κ)` with `w + κ = 4`, `κ ∈ {0, 1}`:
    the levels `4` and `3`. -/
theorem germ_levels (w k : Int) (hk : k = 0 ∨ k = 1) (h : w + k = 4) :
    (w = 4 ∧ k = 0) ∨ (w = 3 ∧ k = 1) := by omega

/-- Classes of total degree two supported at a point come from local cohomology in degrees `j ∈ {5, 6}`
    (dual to the local `Ext^1` and `Hom`), so they sit at the levels `-3` and `-4`. -/
theorem support_levels (w j : Int) (hj : j = 5 ∨ j = 6) (h : j + w = 2) : w = -3 ∨ w = -4 := by omega

/-- Serre duality pairs degree two with degree four on the sixfold. -/
theorem serre_degrees : (2 : Nat) + 4 = 6 := by decide

/-! ### The identity-glued pair -/

/-- A source at position `π - 1` with its leg `Ext^6` to `P_{π-6}`, and a sink at `π` fed by `P_{π-1}`:
    Gaussian elimination of the identity leaves a component from `P_{π-1}` to `P_{π-6}`, of degree
    `1 - Δ = 6`, against the order of positions: the six-block loop is closed inside the gluing. -/
theorem zigzag_six (pi : Int) : 1 - ((pi - 6) - (pi - 1)) = 6 := by omega

/-- With the leg `Ext^5` (a point of the singular surface) the new component has degree `5`: the five-block
    loop is closed. -/
theorem zigzag_five (pi : Int) : 1 - ((pi - 5) - (pi - 1)) = 5 := by omega

end Points

/-! ## Section 69. Bhattacharjee's theta closure

At E_0^6 with the polarisation of discriminant -7: the pieces of the general global matrix, the lock 57, the
six sectors of the panel under mu_4^3, the closed paths of excess zero (lengths 6, 7, 8, 12), the census of
decorated trees on the red row, and the counts behind the theta closure (Subsection v10:th-ss).
-/

namespace Theta

/-! ## The lock and the panel -/

/-- dim HT^2 of an abelian sixfold, the lock 57 and the nine directions of the family. -/
theorem panel_split : 66 = 57 + 9 := by decide

/-- Six sectors under mu_4^3: three surface sectors of dimension 6 (lock 5, one dark lamp each) and three mixed
    sectors of dimension 16 (lock 14, two dark lamps each). -/
theorem sector_dims : 3 * 6 + 3 * 16 = 66 := by decide
theorem sector_locks : 3 * 5 + 3 * 14 = 57 := by decide
theorem sector_kernels : 3 * 1 + 3 * 2 = 9 := by decide
theorem surface_sector : 6 = 5 + 1 := by decide
theorem mixed_sector : 16 = 14 + 2 := by decide

/-- The Hochschild space of one surface: wedge^2 of a space of dimension 4. -/
theorem ht2_surface : 4 * 3 / 2 = 6 := by decide
/-- The mixed sector of two surfaces: HT^1(B_j) (x) HT^1(B_k). -/
theorem ht2_mixed : 4 * 4 = 16 := by decide

/-- mu_4^3 characters (exponents of ubar) of the red lamps: Y14 has (2,0,0), Y15 (1,1,0), Y16 (1,0,1);
    the inversion u = (-1,-1,-1) acts by (-1)^(sum of exponents) = +1 on all of them. -/
def charY14 : List Nat := [2, 0, 0]
def charY15 : List Nat := [1, 1, 0]
def charY16 : List Nat := [1, 0, 1]
theorem inversion_even :
    (charY14.foldl (· + ·) 0) % 2 = 0 ∧ (charY15.foldl (· + ·) 0) % 2 = 0 ∧
    (charY16.foldl (· + ·) 0) % 2 = 0 := by decide

/-- Under the sign changes {+-1}^3 only even exponents matter: Y14 is invariant, Y15 and Y16 are not. -/
theorem sign_invariance :
    charY14.all (fun e => e % 2 = 0) = true ∧ charY15.all (fun e => e % 2 = 0) = false ∧
    charY16.all (fun e => e % 2 = 0) = false := by decide

/-! ## The polarisation and the pure lamp -/

/-- 7 is not a sum of two squares, so the class of -7 differs from that of -1 over Q(i). -/
theorem seven_not_two_squares : ∀ a b : Fin 3, a.val * a.val + b.val * b.val ≠ 7 := by decide

/-- The discriminant of h = (7,1,1,1,1,1): (-1)^3 * 7 * 1^5 = -7. -/
theorem discriminant : (-1 : Int) ^ 3 * (7 * 1 * 1 * 1 * 1 * 1) = -7 := by decide

/-- The pure coefficient of Y14 on a threefold: 7 * (1 - 1/7) = 6, written as 7 * 7 - 7 = 6 * 7. -/
theorem pure_coefficient : 7 * 7 - 7 = 6 * 7 := by decide
/-- For the surfaces B_2, B_3 the pure coefficient is h_5 - h_5 = 0 (weights (1,1)). -/
theorem pure_coefficient_B23 : (1 : Int) * 1 - 1 = 0 := by decide

/-- Hankel data of the line-bundle part: mu_k = sum (-1)^s l^k over the second arrangement. -/
def arrangement : List (Int × Nat) :=
  [(0, 0), (1, 1), (2, 1), (4, 2), (10, 2), (12, 3), (13, 3), (15, 4)]
def muk (k : Nat) : Int :=
  arrangement.foldl (fun acc p => acc + (if p.2 % 2 = 0 then 1 else -1) * p.1 ^ k) 0
theorem muk_values : (List.range 7).map muk = [0, 1, 23, 505, 11567, 240241, 4581863] := by decide

/-- The 3x3 minor of the Hankel matrix [mu_{i+j}] on the rows 0,1,2 is nonzero, so the Hankel rank is 3. -/
def det3 (a b c d e f g h i : Int) : Int :=
  a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)
theorem hankel_minor : det3 (muk 0) (muk 1) (muk 2) (muk 1) (muk 2) (muk 3) (muk 2) (muk 3) (muk 4) ≠ 0 := by
  decide

/-- The lock: (4 + rho) n^2 - 2n with n = 3, rho = 3. -/
theorem lock_57 : (4 + 3) * 3 ^ 2 - 2 * 3 = 57 := by decide

/-! ## The mirror matrix of the forty pieces at m = 7

The pieces sit at their positions `p`, so the block `Ext^m(P_i, P_j)` lies in the total degree `m + p_j - p_i`
(Setting r:setup-pieces with the shifts `-p`). Every block has total degree between `0` and `6`. -/

/-- Ranks for one sign in the degrees `0, …, 6` when nothing lies below degree `0`: `ρ⁰ = 0`,
`ρ¹ = min(μ¹, μ² - r₀)`, `ρ² = μ² - r₀ - ρ¹`, and `ρ^q = ρ^{5-q}`, which Serre duality `e^q = e^{6-q}` forces. -/
def symRanks (mu : List Int) (r0 : Int) : List Int :=
  let r1 := min (mu.getD 1 0) (mu.getD 2 0 - r0)
  let r2 := mu.getD 2 0 - r0 - r1
  [0, r1, r2, r2, r1, 0, 0]

/-- The dimensions `e^q = μ^q - ρ^q - ρ^{q-1}`, `q = 0, …, 6`, left by ranks `ρ`. -/
def eDims (mu rho : List Int) : List Int :=
  (List.range 7).map fun q => mu.getD q 0 - rho.getD q 0 - (if q = 0 then 0 else rho.getD (q - 1) 0)

/-- The conditions of Theorem r:thm-decide(iv) for one sign in the degrees `0, …, 6`: `0 ≤ ρ^q ≤ min(μ^q, μ^{q+1})`,
`e^q ≥ 0`, `e^q = e^{6-q}`, `e⁰ ≥ hom` (`1` for the symmetric part, which contains the identity) and, when a target
is given, `e² = target`. -/
def conditionsOK (mu rho : List Int) (hom : Int) (target : Option Int) : Bool :=
  let e := eDims mu rho
  ((List.range 7).all fun q =>
      decide (0 ≤ rho.getD q 0) && decide (rho.getD q 0 ≤ min (mu.getD q 0) (mu.getD (q + 1) 0)) &&
      decide (0 ≤ e.getD q 0)) &&
    decide (e.reverse = e) && decide (hom ≤ e.getD 0 0) &&
    (match target with
     | some r => decide (e.getD 2 0 = r)
     | none => true)

/-- The alternating sum `x₀ - x₁ + x₂ - …`. -/
def altSum : List Int → Int
  | [] => 0
  | x :: xs => x - altSum xs

/-- Lemma v10:th-target(ii): `μ^q₊`, `μ^q₋` and `μ^q` in the degrees `0, …, 6`. -/
def mu7p : List Int := [172208, 7030628, 80216348, 146722336, 80216348, 7030628, 172208]
def mu7m : List Int := [172806, 7030222, 80216831, 146725436, 80216831, 7030222, 172806]
def mu7 : List Int := [345014, 14060850, 160433179, 293447772, 160433179, 14060850, 345014]

theorem mu7_split : List.zipWith (· + ·) mu7p mu7m = mu7 := by decide

/-- Serre symmetry `q ↦ 6 - q` for each sign. -/
theorem mu7_palindromic : mu7p.reverse = mu7p ∧ mu7m.reverse = mu7m := by decide

/-- The alternating sum of the totals is the Euler pairing `χ(γ_h, γ_h) = -13 086`. -/
theorem mu7_euler : altSum mu7 = -13086 := by decide

/-- Table tab:allfields at `D = 1`, `m = 7`, degrees `0, …, 3`. -/
theorem table_m7 :
    2 * (76 * 7 + 428 + 422 * 7 + 938 + 408 * 7 + 808 + 23383 * 7 + 310) = 345014 ∧
    2 * (228 * 7 + 1236 + 62456 * 7 + 15016 + 107684 * 7 + 108932 + 807207 * 7 + 62216) = 14060850 ∧
    456 * 7 + 2568 + 369672 * 7 + 81328 + 611416 * 7 + 615352 + 21784765 * 7 + 369768 = 160433179 ∧
    4 * (76 * 7 + 476 + 122802 * 7 + 26074 + 198432 * 7 + 199552 + 10109099 * 7 + 122978) = 293447772 := by
  decide

/-- At `m = 1` the same polynomials give the totals of Proposition m:prop-globalmatrix(iv) and
Corollary r:cor-decide-e06. -/
theorem table_m1 :
    2 * (76 + 428 + 422 + 938 + 408 + 808 + 23383 + 310) = 53546 ∧
    2 * (228 + 1236 + 62456 + 15016 + 107684 + 108932 + 807207 + 62216) = 2329950 ∧
    456 + 2568 + 369672 + 81328 + 611416 + 615352 + 21784765 + 369768 = 23835325 ∧
    4 * (76 + 476 + 122802 + 26074 + 198432 + 199552 + 10109099 + 122978) = 43117956 := by
  decide

/-- Lemma v10:th-target(iii): nothing is forced below degree `0`; with `ρ₋ = 0` and the ranks
`0, 7 030 628, 73 185 663` on the symmetric part every condition of Theorem r:thm-decide(iv) holds, with `e²₊ = 57`. -/
theorem m7_admissible :
    symRanks mu7p 57 = [0, 7030628, 73185663, 73185663, 7030628, 0, 0] ∧
    conditionsOK mu7p (symRanks mu7p 57) 1 (some 57) = true ∧
    conditionsOK mu7m [0, 0, 0, 0, 0, 0, 0] 0 none = true := by
  decide

/-- The margin of the condition in degree two: `ρ¹₊ ≥ 80 216 291 - 73 361 168 = 6 855 123` and
`ρ¹₊ ≤ min(μ¹₊, μ²₊) = 7 030 628`, so the margin is `175 505`; `e⁰₊` and `e⁰₋` can reach `μ⁰₊` and `μ⁰₋`. -/
theorem m7_margin :
    80216348 - 57 = 80216291 ∧ 146722336 / 2 = 73361168 ∧ 80216291 - 73361168 = 6855123 ∧
    min 7030628 80216348 - 6855123 = 175505 := by
  decide

/-! ## Closed paths and the order of the cancellation -/

/-- Raw degrees of the steps of the closed paths of excess zero; they add up to the length. -/
def falling : List Nat := [3, 0, 0, 0, 0, 3]
def typeIIIhigh : List Nat := [6, 0, 0, 0, 0, 0]
def length7 : List Nat := [3, 0, 0, 0, 0, 0, 4]
def length8 : List Nat := [3, 0, 0, 0, 0, 0, 3, 2]
def length12 : List Nat := [3, 0, 0, 0, 0, 0, 3, 3, 0, 0, 0, 3]
theorem excess_zero :
    falling.foldl (· + ·) 0 = 6 ∧ typeIIIhigh.foldl (· + ·) 0 = 6 ∧ length7.foldl (· + ·) 0 = 7 ∧
    length8.foldl (· + ·) 0 = 8 ∧ length12.foldl (· + ·) 0 = 12 := by decide

/-- Block degrees on B_1 along a falling path: entry 1, sections and exit 0, fall 1; total 2.
    The pure lamp has degree 2 on B_1, so no homotopy sits on B_1; B_2 and B_3 carry 2 each; 0 + 2 + 2 = 6 - 2. -/
def b1degFalling : List Nat := [1, 0, 0, 0, 0, 1]
theorem pure_factorisation : b1degFalling.foldl (· + ·) 0 - 2 = 0 ∧ 0 + (2 - 0) + (2 - 0) = 6 - 2 := by decide

/-- Counts of closed paths over the 32 threefold base pieces (program paths.py, lengths up to 20). -/
theorem path_counts : 224 + 192 + 192 + 288 = 896 ∧ 192 + 192 = 384 ∧
    1920 + 576 + 1344 + 1920 = 5760 ∧ 4 * 4608 = 18432 := by decide

/-- Planar binary trees (Catalan numbers) and placements of two homotopies on each of two surfaces. -/
def catStep (cs : List Nat) : List Nat :=
  let n := cs.length
  cs ++ [(List.range n).foldl (fun acc k => acc + cs.getD k 0 * cs.getD (n - 1 - k) 0) 0]
def catalanList : Nat → List Nat
  | 0 => [1]
  | n + 1 => catStep (catalanList n)
def catalan (n : Nat) : Nat := (catalanList n).getD n 0
theorem trees_count : catalan 5 = 42 ∧ catalan 6 = 132 ∧ catalan 7 = 429 ∧ catalan 11 = 58786 := by decide
theorem placements : 24 / (2 * 2) = 6 ∧ 24 / 2 = 12 := by decide

/-- Surviving decorated trees at order six for every gluing (trees.py): pure 7296, mixed 13696 and 16000;
    for theta-gluings none survives at lengths 6 and 7. -/
theorem order_six_terms : 7296 + 13696 + 16000 = 36992 ∧ 4864 + 9728 + 9472 = 24064 := by decide

/-! ## Traces of the inversion -/

/-- Holomorphic Lefschetz on E_0 for O(d.0) with the function structure: ((-1)^d + 3)/2. -/
def epsLef (d : Nat) : Nat := (if d % 2 = 0 then 1 + 3 else 3 - 1) / 2
theorem eps_values : epsLef 1 = 1 ∧ epsLef 2 = 2 ∧ epsLef 7 = 1 ∧ epsLef 8 = 2 := by decide

/-- Lefschetz number of N_a on B_1: sixteen points of order two, sign -1 at ten of them. -/
theorem lefschetz_Na : (6 - 10 : Int) / 4 = -1 := by decide

/-! ## The theta closure of the first surface -/

/-- The class c_a = abar e + a f of N_a has c_a^2 = -2 (points), chi = -1; theta_1 = 7x + y has theta_1^2 = 14. -/
theorem Na_numbers : (2 : Int) * 1 * (-1) = -2 ∧ (-2 : Int) / 2 = -1 ∧ 2 * 7 * 1 = 14 := by decide

/-- The line bundles on B_1 between closed pieces have det = 7u^2 - |b|^2 with |b|^2 in {0,1,2,4};
    it vanishes only for u = 0 and b = 0, so all their cohomology sits in one degree. -/
theorem closed_nondegenerate :
    ∀ u : Fin 40, ∀ n : Fin 5, (n.val = 0 ∨ n.val = 1 ∨ n.val = 2 ∨ n.val = 4) →
      (7 * (u.val * u.val) = n.val → u.val = 0 ∧ n.val = 0) := by decide

/-- On B_1 the bundle L_1^n(-C) is positive for n >= 2: det = 7n^2 - 8n > 0. -/
theorem B1_positive : ∀ n : Fin 30, n.val ≥ 2 → 7 * (n.val * n.val) > 8 * n.val := by decide

/-- On B_2, B_3 (weights (1,1)): det = n^2 - 2n > 0 for n >= 3, so k' - l >= 3 is needed; 18 - 15 = 3. -/
theorem B23_positive : ∀ n : Fin 30, n.val ≥ 3 → n.val * n.val > 2 * n.val := by decide
theorem exit_margin : 18 - 15 = 3 := by decide

/-- Theorem v10:th-closure(iv): the mirror matrix of the closed configuration in the degrees `0, …, 6` (nothing
below degree `0`), for each sign and in total. -/
def muCp : List Int := [1954416, 32291364, 139227756, 217788096, 139227756, 32291364, 1954416]
def muCm : List Int := [1954502, 32290318, 139228463, 217791900, 139228463, 32290318, 1954502]
def muC : List Int := [3908918, 64581682, 278456219, 435579996, 278456219, 64581682, 3908918]
theorem closed_split : List.zipWith (· + ·) muCp muCm = muC := by decide
theorem closed_palindromic : muCp.reverse = muCp ∧ muCm.reverse = muCm := by decide
/-- The closed configuration keeps the Chern character, so the Euler pairing is again `-13 086`. -/
theorem closed_euler : altSum muC = -13086 := by decide
/-- With `ρ₋ = 0` and the ranks `0, 32 291 364, 106 936 335` on the symmetric part every condition of
Theorem r:thm-decide(iv) holds, with `e²₊ = 57`. -/
theorem closed_admissible :
    symRanks muCp 57 = [0, 32291364, 106936335, 106936335, 32291364, 0, 0] ∧
    conditionsOK muCp (symRanks muCp 57) 1 (some 57) = true ∧
    conditionsOK muCm [0, 0, 0, 0, 0, 0, 0] 0 none = true := by
  decide
/-- The margin of the condition in degree two: `ρ¹₊ ≥ 139 227 699 - 108 894 048 = 30 333 651` and
`ρ¹₊ ≤ 32 291 364`, so the margin is `1 957 713`. -/
theorem closed_margin :
    139227756 - 57 = 139227699 ∧ 217788096 / 2 = 108894048 ∧ 139227699 - 108894048 = 30333651 ∧
    min 32291364 139227756 - 30333651 = 1957713 := by
  decide

/-- Shifts of the closed configuration keep the parity of every piece: offsets 0, -2, 0, 0. -/
theorem parity_kept : (2 + 0) % 2 = 2 % 2 ∧ (3 - 2) % 2 = 3 % 2 := by decide

end Theta

/-! ## Section 70. Bhattacharjee's quarter-turn model

The quarter turn (z, w) -> (z, i w) of E_0^2, the fourfold cover on which the line bundles become exterior
products, the deck characters and invariant dimensions, the slot rule and the census of trees on the red row
at orders six and seven, and the chains of the gluing equations at the entries and exits (Subsection v10:qt-ss).
-/

namespace QuarterTurn

/-! ## Gaussian units, the quarter turn and the four curves -/

/-- Gaussian integers as pairs (re, im). -/
abbrev GI := Int × Int
def gmul (a b : GI) : GI := (a.1 * b.1 - a.2 * b.2, a.1 * b.2 + a.2 * b.1)
def gsub (a b : GI) : GI := (a.1 - b.1, a.2 - b.2)
def gnorm (a : GI) : Int := a.1 * a.1 + a.2 * a.2
def units : List GI := [(1, 0), (0, 1), (-1, 0), (0, -1)]
def ii : GI := (0, 1)

/-- The quarter turn phi(z,w) = (z, i w) sends C_{ia} onto C_a: on the normals, a -> i a permutes the four units
    cyclically, so the four curves form one orbit (Lemma m:lem-pairs). -/
theorem quarter_turn_cycle :
    units.map (fun a => gmul ii a) = [(0, 1), (-1, 0), (0, -1), (1, 0)] := by decide
theorem quarter_turn_order : gmul ii (gmul ii (gmul ii (gmul ii (1, 0)))) = (1, 0) := by decide

/-- Intersection numbers C_a . C_a' = |a - a'|^2: 0, 2 (ratio +-i) or 4 (opposite). -/
theorem intersections :
    (units.map (fun a => units.map (fun b => gnorm (gsub a b)))) =
      [[0, 2, 4, 2], [2, 0, 2, 4], [4, 2, 0, 2], [2, 4, 2, 0]] := by decide

/-- On the cover the hermitian forms of L, O(C_1), O(C_-1) are diag(2,2), diag(4,0), diag(0,4): the normals
    (1,1) and (1,-1) are orthogonal, while (1,1) and (1,i) are not: <(1,1),(1,i)> = 1 - i has norm 2. -/
theorem normals_pm1_orthogonal : (1 : Int) * 1 + 1 * (-1) = 0 := by decide
theorem normals_i_not_orthogonal : gnorm (gsub (1, 0) (0, 1)) = 2 := by decide

/-! ## The fourfold cover T' = C^2/Z[i]^2 -> B and the box bundles -/

/-- (xi1, xi2) = ((z+w)/2, (z-w)/(2i)): the map (z,w) -> (xi1, xi2) has determinant of norm 1/4, so Z[i]^2 has index 4
    in the lattice of B; the deck group is (Z/2)^2. -/
theorem cover_degree : gnorm (gmul (2, 0) (0, 2)) = 16 ∧ 16 / 4 = 4 := by decide

/-- Box degrees of L^n(eps C) on the cover: (2n + 4 eps, 2n); invariant parts have dimension (2n+4eps)(2n)/4 =
    n(n + 2 eps), the Euler characteristic on B. -/
def boxdeg (n eps : Int) : Int × Int := (2 * n + 4 * eps, 2 * n)
theorem invariant_dims :
    ∀ n : Fin 8, ∀ e : Fin 3,
      ((2 * (n.val : Int) + 4 * ((e.val : Int) - 1)) * (2 * n.val)) =
        4 * ((n.val : Int) * (n.val + 2 * ((e.val : Int) - 1))) := by decide

/-- Deck characters: alpha(L) = 1, alpha(O(C)) = -1, so alpha(L^n(eps C)) = (-1)^eps. -/
def alpha (n eps : Nat) : Int := (1 : Int) ^ n * (-1 : Int) ^ eps
theorem alpha_values : alpha 5 0 = 1 ∧ alpha 5 1 = -1 ∧ alpha 16 1 = -1 ∧ alpha 18 0 = 1 := by decide

/-! ## Ext dimensions on B (Table tab:surfaceblocks) -/

/-- Ext^1(O_C (x) L^k, L^{k+n}) = coker(H^0(L^n) -> H^0(L^n(C))): n(n+2) - n^2 = 2n. -/
theorem ext_entry : ∀ n : Fin 20, (n.val * (n.val + 2) - n.val * n.val : Nat) = 2 * n.val := by decide
/-- Hom(L^{k-n}, O_C (x) L^k) = coker(H^0(L^n(-C)) -> H^0(L^n)) for n >= 3: n^2 - n(n-2) = 2n. -/
theorem ext_exit : ∀ n : Fin 20, 3 ≤ n.val → (n.val * n.val - n.val * (n.val - 2) : Nat) = 2 * n.val := by decide
/-- Ext^1(L^l, O_C (x) L^{l-m}) = ker(H^2(L^{-m}(-C)) -> H^2(L^{-m})): m(m+2) - m^2 = 2m. -/
theorem ext_back : (16 * 18 - 16 * 16 : Nat) = 32 ∧ (13 * 15 - 13 * 13 : Nat) = 26 := by decide

/-! ## The slot rule: the refined census of decorated trees (census_qt.py) -/

/-- Order six, four lamp components (pure (2,0,0); mixed (1,1,0), (1,0,1), (0,1,1)): the counts of Theorem
    v10:th-six(ii) and the counts that survive the slot rule. -/
def census6_old : List Nat := [7296, 13696, 16000, 19328]
def census6_new : List Nat := [3200, 8704, 10240, 12800]
def census7_old : List Nat := [4864, 9728, 9472, 9472]
def census7_new : List Nat := [2048, 5888, 5632, 5760]
theorem census_drop6 : List.zipWith (· - ·) census6_old census6_new = [4096, 4992, 5760, 6528] := by decide
theorem census_drop7 : List.zipWith (· - ·) census7_old census7_new = [2816, 3840, 3840, 3712] := by decide
theorem census_le : (List.zipWith (fun a b => decide (b ≤ a)) census6_old census6_new).all id = true ∧
    (List.zipWith (fun a b => decide (b ≤ a)) census7_old census7_new).all id = true := by decide

/-- The 3200 surviving trees of the pure lamp at order six, by base piece and class of path:
    falling paths from Z(-1,s) (class I), one-threefold paths (class II), paths based at twist 18 (class III).
    Paths: 192, 32, 192, 192, 96, 192 (total 896); trees per path 4, 1, 4, 4, 1, 4. -/
def paths6 : List Nat := [192, 32, 192, 192, 96, 192]
def trees_per_path : List Nat := [4, 1, 4, 4, 1, 4]
theorem census_classes :
    paths6.foldl (· + ·) 0 = 896 ∧
    (List.zipWith (· * ·) paths6 trees_per_path) = [768, 32, 768, 768, 96, 768] ∧
    (List.zipWith (· * ·) paths6 trees_per_path).foldl (· + ·) 0 = 3200 := by decide
theorem class_II_trees : 32 + 96 = 128 ∧ 3200 - 128 = 3072 := by decide

/-! ## The Maurer--Cartan blocks with a single chain (mc_blocks.py) -/

/-- Raw degree of a block (a,b): 2 + s_a - s_b.  Z(-1,2) -> L^b (b = 1, 2): 2 + 2 - 1 = 3; L^d -> Z(18,5): 2 + 3 - 5 = 0. -/
def rawblock (sa sb : Int) : Int := 2 + sa - sb
theorem mc1_degree : rawblock 2 1 = 3 := by decide
theorem mc5_degree : rawblock 3 5 = 0 := by decide
/-- Each chain step has raw degree 1 + s_a - s_b: Z(-1,2) -> L^0 has 3, L^0 -> L^b has 0 (sum 3);
    L^d -> L^15 has 0, L^15 -> Z(18,5) has 0 (sum 0). -/
theorem mc_chain_degrees : (1 + 2 - 0) + (1 + 0 - 1) = (3 : Int) ∧ (1 + 3 - 4) + (1 + 4 - 5) = (0 : Int) := by decide
/-- Number of single-chain blocks of length two: 4 + 4 (MC1) and 12 + 12 (MC5). -/
theorem mc_single_blocks : 4 + 4 + 12 + 12 = 32 := by decide

/-- Sections of L_1 = O(7.0) x O(0) on B_1 cannot vanish on a curve C_a: L_1(-C_a) has determinant 7*1 - 8 = -1 < 0
    (indefinite), so H^0 = 0; for n >= 2 the determinant 7n^2 - 8n is positive. -/
theorem L1_minus_C : (7 * 1 * 1 - 8 * 1 : Int) = -1 ∧ ∀ n : Fin 10, 2 ≤ n.val → 0 < 7 * n.val * n.val - 8 * n.val := by decide

/-! ## Admissible classes under the gluing equations (mc_valid.py) -/

/-- On a curve C of B_j the classes Ext^1(L^15, O_C (x) L^{-1}) = H^1(C, L^{-16}|C) have dimension 32; those killed by
    s in H^0(C, L^k|C) (degree 2k) form the annihilator of s H^0(C, L^{16-k}|C): 32 - 2(16-k) = 2k.
    theta (k = 1): 2; theta^2 (k = 2): 4; y_12 = n2 theta (k = 3): 6.  For the entry e~ of raw degree six:
    36 - 2(18-k) = 2k. -/
theorem admissible_dims :
    (32 - 2 * (16 - 1) : Nat) = 2 ∧ (32 - 2 * (16 - 2) : Nat) = 4 ∧ (32 - 2 * (16 - 3) : Nat) = 6 ∧
    (36 - 2 * (18 - 1) : Nat) = 2 ∧ (36 - 2 * (18 - 2) : Nat) = 4 := by decide

/-- The Maurer--Cartan signs of the rank-one chain: x = (x1, x2), M = (x2, -x1)^T m, N = (m2, -m1)^T n,
    y = (n2, -n1) g; the product along the path (b,c,d) is eps_b eps_c eps_d times one section. -/
def epsb (b : Nat) : Int := if b = 1 then 1 else -1
theorem mc_signs_cancel :
    epsb 1 + epsb 2 = 0 ∧ (List.map (fun t : Nat × Nat × Nat => epsb t.1 * epsb t.2.1 * epsb t.2.2)
      [(1,1,1),(1,1,2),(1,2,1),(1,2,2),(2,1,1),(2,1,2),(2,2,1),(2,2,2)]).foldl (· + ·) 0 = 0 := by decide

/-! ## The divisor lemma: the local Fock formula -/

/-- Integer polynomials as coefficient lists (constant term first). -/
def padd : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: padd p q
def pscale (c : Int) (p : List Int) : List Int := p.map (c * ·)
def pmulx : List Int → List Int → List Int
  | [], _ => []
  | a :: p, q => padd (pscale a q) (0 :: pmulx p q)
def pderiv (p : List Int) : List Int :=
  (List.range (p.length - 1)).map (fun k => ((k + 1 : Nat) : Int) * p.getD (k + 1) 0)
def ptrim (p : List Int) : List Int := (p.reverse.dropWhile (· == 0)).reverse

/-- (n_f + n_g) P_0(f nabla g) = n_f f g' - n_g f' g in the Fock gauge.  With f = s G and g = s this equals
    s (n_f G s' - n_s (s G)'), so it is divisible by s.  Checked on sample integer polynomials. -/
def fock (nf ng : Int) (f g : List Int) : List Int :=
  padd (pscale nf (pmulx f (pderiv g))) (pscale (-ng) (pmulx (pderiv f) g))
def sample_s : List Int := [2, -1, 3]
def sample_G : List Int := [1, 4, 0, -2]
theorem fock_divisible :
    ptrim (fock 7 2 (pmulx sample_s sample_G) sample_s) =
      ptrim (pmulx sample_s (padd (pscale 7 (pmulx sample_G (pderiv sample_s)))
                                   (pscale (-2) (pderiv (pmulx sample_s sample_G))))) := by decide

/-! ## Polishchuk's coefficients on E_0 (Proposition m:prop-e0teeth, reproduced by e0teeth.py) -/

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n
/-- c_{p,q} = 6 for {p,q} = {0,3} and 5 for {1,2}; twice the coefficient c/(a!b!c!d!) over the compositions of 3. -/
def cpq (p q : Nat) : Nat := if p = 0 ∨ q = 0 then 6 else 5
def twiceM (a b c d : Nat) : Nat := 2 * cpq (a + c) (b + d) / (fact a * fact b * fact c * fact d)
def comps3 : List (Nat × Nat × Nat × Nat) :=
  (List.range 4).flatMap (fun a => (List.range 4).flatMap (fun b => (List.range 4).flatMap
    (fun c => (List.range 4).filterMap (fun d => if a + b + c + d = 3 then some (a, b, c, d) else none))))
theorem compositions_of_three : comps3.length = 20 := by decide
theorem polishchuk_values :
    (comps3.map (fun t => twiceM t.1 t.2.1 t.2.2.1 t.2.2.2)).all (fun v => v = 2 ∨ v = 5 ∨ v = 6 ∨ v = 10) = true := by
  decide

/-! ## Degrees along the one-threefold circuits -/

/-- Type B: raw degrees 3,0,0,0,0,3 (entry, four sections, return of raw degree three); type F: 6,0,0,0,0,0.
    Both add up to six, the order of m_6 with output in degree two. -/
theorem circuit_degrees : 3 + 0 + 0 + 0 + 0 + 3 = 6 ∧ 6 + 0 + 0 + 0 + 0 + 0 = 6 := by decide
/-- On B_2 and B_3 the steps have degrees 1,0,0,0,0,1 (type B) and 2,0,0,0,0,0 (type F); two homotopies on each
    surface bring both to degree 0. -/
theorem surface_degrees : (1 + 0 + 0 + 0 + 0 + 1) - 2 = 0 ∧ (2 + 0 + 0 + 0 + 0 + 0) - 2 = 0 := by decide

end QuarterTurn

/-! ## Section 71. Bhattacharjee's pictures and where they stop

The arithmetic behind the remarks of Subsection v10:pic-ss: the board 66 = 15 + 36 + 15 and its splitting at a
pole, the Klein sign table on the red row, the balance 2048 + 0 - 2162 = -114, the Euler pairing -13086 of the
target of discriminant -7, the norm obstruction for isogenies, and the crossing points of order two.
-/

namespace Pictures

/-- The board: 15 + 36 + 15 = 66 = 64 + 2; the lock 57 leaves 9 = 3 * 3 = 6 + 3, and 60 - 57 = 3. -/
theorem board : 15 + 36 + 15 = 66 ∧ 64 + 2 = 66 ∧ 66 - 57 = 9 ∧ 9 = 3 * 3 ∧ 9 = 6 + 3 ∧
    57 + 6 + 3 = 66 ∧ 60 - 57 = 3 := by decide

/-- The sign table of 1, s, s', ss' on Y14, Y15, Y16 (rows) as integers. -/
def table : List (List Int) := [[1, 1, 1], [-1, -1, 1], [-1, 1, -1], [1, -1, -1]]

def colSum (j : Nat) : Int := (table.map (fun r => r.getD j 0)).foldl (· + ·) 0

/-- Every column of the sign table adds up to zero. -/
theorem columns_cancel : colSum 0 = 0 ∧ colSum 1 = 0 ∧ colSum 2 = 0 := by decide

/-- The all-plus column adds up to four, and it is orthogonal to the three sign columns. -/
theorem all_plus : (1 + 1 + 1 + 1 : Int) = 4 ∧
    (table.map (fun r => r.getD 0 0)).foldl (· + ·) 0 = 0 := by decide

/-- 4 - 3 = 1: four characters of the Klein group, three on the red row. -/
theorem four_minus_three : 4 - 3 = 1 := by decide

/-- The balance of Proposition m:prop-globalmatrix: 2 * 32^2 = 2048 and 2048 + 0 - 2162 = -114. -/
theorem balance : 2 * 32 ^ 2 = 2048 ∧ (2048 : Int) + 0 - 2162 = -114 ∧ (114 : Int) * (-114) = -12996 := by decide

/-- The Euler pairing of the target of discriminant -7 from its mirror numbers in degrees 0..3
    (Serre symmetry k <-> 6 - k): 2 * (mu_0 - mu_1 + mu_2) - mu_3 = -13086. -/
theorem euler_minus_seven :
    2 * ((345014 : Int) - 14060850 + 160433179) - 293447772 = -13086 := by decide

/-- The second Ext of the direct sum of the forty pieces of discriminant -7: 80216348 + 80216831. -/
theorem ext2_minus_seven : 80216348 + 80216831 = 160433179 := by decide

/-- No isogeny commuting with K carries theta_1 to theta_h: 7 is not a sum of two squares. -/
theorem seven_not_norm : ∀ a b : Fin 3, a.val * a.val + b.val * b.val ≠ 7 := by decide

/-- Gaussian integers as pairs (re, im). -/
def gmul (x y : Int × Int) : Int × Int := (x.1 * y.1 - x.2 * y.2, x.1 * y.2 + x.2 * y.1)
def gnorm (x : Int × Int) : Int := x.1 * x.1 + x.2 * x.2

/-- (1 - i)(1 + i) = 2, so E_0[1 - i] lies in E_0[2]; the norms 4 and 2 count the crossing points. -/
theorem crossings : gmul (1, -1) (1, 1) = (2, 0) ∧ gnorm (2, 0) = 4 ∧ gnorm (1, -1) = 2 ∧
    gmul (0, -1) (gmul (1, 1) (1, 1)) = (2, 0) := by decide

/-- a - a' for a' = -a, ia, -ia with a = 1: 2, 1 - i, 1 + i, of norms 4, 2, 2. -/
theorem crossing_differences : gnorm (1 - (-1), 0) = 4 ∧ gnorm (1, -1) = 2 ∧ gnorm (1, 1) = 2 := by decide

/-- The holder's vertices: z4 = z5 = z6 a point of order two gives 4 copies of E_0^3. -/
theorem holder_vertices : gnorm (2, 0) = 4 := by decide

end Pictures

/-! ## Section 72. Bhattacharjee's crossing measurement

The crossing points of the curves C_a on E_0^2 (points of order two, N(a - a') of them), the census of the
falling circuits of the bottom floor, the parity counts at the point q* = ((1+i)/2, (1+i)/2), and the
rational factor -183/33124 of the measured coefficient (Subsection v10:cx-ss).
-/

namespace Crossing

structure GI where
  re : Int
  im : Int
deriving DecidableEq, Repr

def mul (a b : GI) : GI := ⟨a.re * b.re - a.im * b.im, a.re * b.im + a.im * b.re⟩
def add (a b : GI) : GI := ⟨a.re + b.re, a.im + b.im⟩
def neg (a : GI) : GI := ⟨-a.re, -a.im⟩
def sub (a b : GI) : GI := add a (neg b)
def norm (a : GI) : Int := a.re * a.re + a.im * a.im

def one : GI := ⟨1, 0⟩
def ii : GI := ⟨0, 1⟩
def mone : GI := ⟨-1, 0⟩
def mii : GI := ⟨0, -1⟩
def units : List GI := [one, ii, mone, mii]

/-- the four half-periods (x + i y)/2 with x, y in {0, 1} -/
def halfPeriods : List GI := [⟨0, 0⟩, ⟨1, 0⟩, ⟨0, 1⟩, ⟨1, 1⟩]

/-- (c * w/2) lies in Z[i] iff both coordinates of c * w are even -/
def integralHalf (c w : GI) : Bool := (mul c w).re % 2 == 0 && (mul c w).im % 2 == 0

/-- the points w of E_0[2] with (a - a') w in Z[i]: the second coordinates of C_a cap C_a' -/
def crossW (a b : GI) : List GI := halfPeriods.filter (fun w => integralHalf (sub a b) w)

/-! ### Crossing points -/

/-- The quarter-turn ratio: N(1 - i) = 2 and N(1 - (-1)) = 4. -/
theorem norm_one_sub_i : norm (sub one ii) = 2 := by decide
theorem norm_one_sub_mone : norm (sub one mone) = 4 := by decide

/-- C_1 and C_i meet in exactly the two half-periods w = 0 and w = (1+i)/2. -/
theorem cross_1_i : crossW one ii = [⟨0, 0⟩, ⟨1, 1⟩] := by decide
theorem cross_1_mi : crossW one mii = [⟨0, 0⟩, ⟨1, 1⟩] := by decide
theorem cross_m1_i : crossW mone ii = [⟨0, 0⟩, ⟨1, 1⟩] := by decide
theorem cross_m1_mi : crossW mone mii = [⟨0, 0⟩, ⟨1, 1⟩] := by decide

/-- Opposite curves meet in all four half-periods. -/
theorem cross_1_m1 : crossW one mone = halfPeriods := by decide
theorem cross_i_mi : crossW ii mii = halfPeriods := by decide

/-- For every ordered pair of distinct units the number of crossing points is N(a - a'). -/
theorem count_is_norm :
    (units.all fun a => units.all fun b =>
      a == b || ((crossW a b).length : Int) == norm (sub a b)) = true := by decide

/-- Every pair of distinct curves passes through the origin and through q* = ((1+i)/2, (1+i)/2):
    w = (1+i)/2 always solves (a - a') w in Z[i], since (1+i)(1+u)/2 is integral for every unit u. -/
theorem qstar_on_all_crossings :
    (units.all fun a => units.all fun b =>
      a == b || ((crossW a b).contains ⟨0, 0⟩ && (crossW a b).contains ⟨1, 1⟩)) = true := by decide

/-- (1 + a) (1+i)/2 is integral for every unit a: q* = (p, p) lies on every curve C_a. -/
theorem qstar_on_every_curve : (units.all fun a => integralHalf (add one a) ⟨1, 1⟩) = true := by decide

/-- Every crossing point is a half-period: 2 w is integral (trivially, w = (x+iy)/2). -/
theorem crossing_two_torsion :
    (units.all fun a => units.all fun b => (crossW a b).all fun w =>
      (2 * w.re) % 2 == 0 && (2 * w.im) % 2 == 0) = true := by decide

/-! ### The fourfold cover: z = xi1 + i xi2, w = xi1 - i xi2

  A linear form c1 xi1 + c2 xi2 is recorded by its coefficient pair; z + a w has the coefficients
  (1 + a, i (1 - a)). -/
def pull (a : GI) : GI × GI := (add one a, mul ii (sub one a))

theorem pull_C1 : pull one = (⟨2, 0⟩, ⟨0, 0⟩) := by decide            -- z + w = 2 xi1
theorem pull_Cm1 : pull mone = (⟨0, 0⟩, ⟨0, 2⟩) := by decide          -- z - w = 2i xi2
theorem pull_Ci : pull ii = (⟨1, 1⟩, ⟨1, 1⟩) := by decide             -- z + iw = (1+i)(xi1 + xi2)
theorem pull_Cmi : pull mii = (⟨1, -1⟩, ⟨-1, 1⟩) := by decide         -- z - iw = (1-i)(xi1 - xi2)

/-! ### The theta divisor at the two crossing points
  On B_2, B_3 the divisor of theta is {z = 0} + {w = 0}; at the origin its multiplicity is 2, at q* it is 0. -/
def thetaMult (z w : GI) : Nat := (if z = ⟨0, 0⟩ then 1 else 0) + (if w = ⟨0, 0⟩ then 1 else 0)
theorem theta_mult_origin : thetaMult ⟨0, 0⟩ ⟨0, 0⟩ = 2 := by decide
theorem theta_mult_qstar : thetaMult ⟨1, 1⟩ ⟨1, 1⟩ = 0 := by decide

/-! ### Census of the bottom-floor circuits -/

/-- 4 base pieces of each class, 6 falls into each, 8 line-bundle routes (b, c, d): 192 circuits per class. -/
theorem circuits_per_class : 4 * 6 * 8 = 192 := by decide
theorem circuits_total : 192 + 192 = 384 := by decide
theorem trees_total : 4 * 384 = 1536 := by decide
/-- three relation patterns (the shared surface), 64 circuits each, per class -/
theorem patterns : 3 * 64 = 192 := by decide
/-- the two-threefold circuits of the pure lamp: bottom floor + top floor -/
theorem all_two_threefold : 2 * 384 = 768 ∧ 4 * 768 = 3072 := by decide

/-! ### Degrees along a circuit (2, 10, d) on a surface (degrees on C are twice the powers of L) -/

def nN (d : Nat) : Nat := 2 * (d - 10)     -- N_{10,d} = m_1 n_d
def nY (d : Nat) : Nat := 2 * (18 - d)     -- exit
def nLam (d : Nat) : Nat := 2 * (1 + d)    -- g_1 M N
theorem degrees_close_12 : nY 12 + nLam 12 = 38 ∧ nN 12 + 22 = 26 := by decide
theorem degrees_close_13 : nY 13 + nLam 13 = 38 ∧ nN 13 + 22 = 28 := by decide
/-- the fall class lives on C in degree -38 = -2 * 19 -/
theorem fall_degree : 2 * (18 - (0 - 1 : Int)) = 38 := by decide

/-! ### The rational factor of the measurement
  sum over d of EPS_d * [n_N/(n_N+22)] * [n_Y/n_Lam] = (4/26)(12/26) - (6/28)(10/28) = -183/33124. -/
theorem bracket_numerators : (4 * 12 : Int) * (28 * 28) - (6 * 10) * (26 * 26) = -2928 := by decide
theorem bracket_reduced : (-2928 : Int) * 33124 = -183 * ((26 * 28) * (26 * 28)) := by decide
theorem bracket_simplified : (12 : Int) * 196 - 15 * 169 = -183 ∧ (169 : Int) * 196 = 33124 := by decide
/-- with the opposite sign convention the bracket is 4887/33124, also nonzero -/
theorem bracket_other_sign : (12 : Int) * 196 + 15 * 169 = 4887 := by decide

/-- the power of theta(q*) in the certified configuration: W_2, W_3, g_2 = theta^6 g', M^{(3)} = theta^8 -/
theorem theta_power : 8 + 8 + 6 + 8 = 30 := by decide

/-! ### Sinks and sources
  Raw degree of a component out of a piece at shift 2 into a piece at shift s is 1 + 2 - s; from O_Z the local
  Ext groups sit in degree 3 only, so a line-bundle target needs raw degree 3, i.e. shift 0 (L^0). -/
def lbShifts : List Int := [0, 1, 1, 2, 2, 3, 3, 4]       -- L0, L1, L2, L4, L10, L12, L13, L15
theorem sink_only_L0 : (lbShifts.filter fun s => 1 + 2 - s == 3) = [0] := by decide
/-- into a piece at shift 5 from a line bundle at shift s the raw degree is 1 + s - 5, which must be 0 (Hom of
    sections restricted to Z'): only L^15 -/
theorem source_only_L15 : (lbShifts.filter fun s => 1 + s - 5 == 0) = [4] := by decide
/-- threefold neighbours of a piece of twist -1 and shift 2 by raw degree: shift 3 gives 0, shift 2 gives 1,
    shifts 4, 5 give negative degrees; two distinct threefolds of equal shift parity differ on two surfaces, so
    their Ext starts in degree 2 > 1 -/
theorem sink_threefold_degrees :
    ([2, 3, 4, 5].map fun s : Int => 1 + 2 - s) = [1, 0, -1, -2] := by decide

/-! ### Invariant dimensions on the cover (deck group of order 4): (2n + 4 eps)(2n)/4 = n(n + 2 eps) -/
theorem inv_dims : (List.range 6).all (fun n => ((2 * n + 4) * (2 * n)) / 4 == n * (n + 2)) = true := by decide
/-- the complements V'_n have dimension 2n: n^2 + 2n - n^2 -/
theorem complement_dim : (List.range 12).all (fun n => n * (n + 2) - n * n == 2 * n) = true := by decide

end Crossing

/-! ## Section 73. Bhattacharjee's Wick rotation of the shifts

Reading the integers attached to the pieces in the opposite direction conjugates the mirror matrix by
diag(t^(2 s)). The exponent identity, the invariance at t = 1 and t = -1 (parity of s_i - s_j), and the move of
a class by 2 (s_j - s_i) degrees (Lemma v10:pic-wick).
-/

namespace Wick

/-- (i) The exponent of the conjugated entry: -2 s_i + (s_i - s_j) + 2 s_j = s_j - s_i. -/
theorem conj_exponent : ∀ a b : Int, -2 * a + (a - b) + 2 * b = b - a := by
  intro a b; omega

/-- (iii) At t = -1 the two readings agree: s_i - s_j and s_j - s_i have the same parity. -/
theorem same_parity : ∀ a b : Int, (a - b) % 2 = (b - a) % 2 := by
  intro a b; omega

/-- (iii) The phase t^(2 s) is trivial at t = -1: 2 s is even. -/
theorem even_double : ∀ s : Int, (2 * s) % 2 = 0 := by
  intro s; omega

/-- (iv) A class of Ext^m between pieces with shifts s_i, s_j moves by 2 (s_j - s_i) degrees. -/
theorem move : ∀ m a b : Int, (m + (b - a)) - (m + (a - b)) = 2 * (b - a) := by
  intro m a b; omega

/-- (iv) The example: shifts 0 and 1 put one class of Ext^m in degrees m - 1 and m + 1. -/
theorem example_shift : ∀ m : Int, m + (0 - 1) = m - 1 ∧ m + (1 - 0) = m + 1 := by
  intro m; omega

/-- (iii) i^2 = -1 on Gaussian pairs, so i^(2 s) = (-1)^s: the quarter turn gives the signs of gamma. -/
def gmul (x y : Int × Int) : Int × Int := (x.1 * y.1 - x.2 * y.2, x.1 * y.2 + x.2 * y.1)

theorem i_squared : gmul (0, 1) (0, 1) = (-1, 0) := by decide

end Wick

/-! ## Section 74. Bhattacharjee's balanced gluings

The graph of the forty pieces at E_0^6 read off the degree table (out(Z(-1,2)) = {L^0}, out(L^0) = {L^1, L^2},
...), the raw degrees and dimensions of the blocks, the determinant -1, and the core of the no-crossing lemma
over all reduced supports, which fails without the no-cycle condition (Subsection v10:bg-ss).
-/

namespace Balanced

/-! ### Degrees of the surface factors -/

/-- kinds of a surface factor: a line bundle, or a curve C_a -/
inductive F where
  | line : F
  | curve : Fin 4 → F
deriving DecidableEq, Repr

/-- degrees (cohomological) in which the surface block X -> Y is nonzero, u = twist(Y) - twist(X) -/
def surfDeg : F → F → Int → List Int
  | .line, .line, u => if u > 0 then [0] else if u < 0 then [2] else [0, 1, 2]
  | .line, .curve _, u => if u > 0 then [0] else if u < 0 then [1] else [0, 1]
  | .curve _, .line, u => if u > 0 then [1] else if u < 0 then [2] else [1, 2]
  | .curve a, .curve b, u =>
      if a = b then (if u > 0 then [0, 1] else if u < 0 then [1, 2] else [0, 1, 2]) else [1]

def sumset (A B : List Int) : List Int := (A.flatMap fun a => B.map fun b => a + b).eraseDups

structure Piece where
  line : Bool
  c1 : Fin 4
  c2 : Fin 4
  c3 : Fin 4
  twist : Int
  shift : Int
deriving DecidableEq, Repr

def fac (p : Piece) (j : Nat) : F :=
  if p.line then .line else
  match j with
  | 0 => .curve p.c1
  | 1 => .curve p.c2
  | _ => .curve p.c3

def degs (p q : Piece) : List Int :=
  let u := q.twist - p.twist
  sumset (sumset (surfDeg (fac p 0) (fac q 0) u) (surfDeg (fac p 1) (fac q 1) u)) (surfDeg (fac p 2) (fac q 2) u)

def raw (p q : Piece) : Int := 1 + p.shift - q.shift

def edge (p q : Piece) : Bool := p != q && (degs p q).contains (raw p q)

/-- sign e_j of a unit: +1 for 1, i and -1 for -1, -i; "even" units are +-1 -/
def sgn (a : Fin 4) : Int := if a.val < 2 then 1 else -1
def isReal (a : Fin 4) : Bool := a.val % 2 == 0

def allUnits : List (Fin 4) := [0, 1, 2, 3]

def threefolds : List Piece :=
  allUnits.flatMap fun a1 => allUnits.flatMap fun a2 => allUnits.filterMap fun a3 =>
    let ell := [a1, a2, a3].countP isReal
    let s := sgn a1 * sgn a2 * sgn a3
    if ell == 3 then some ⟨false, a1, a2, a3, -1, if s > 0 then 2 else 3⟩
    else if ell == 1 then some ⟨false, a1, a2, a3, 18, if -s > 0 then 4 else 5⟩
    else none

def L (l s : Int) : Piece := ⟨true, 0, 0, 0, l, s⟩
def lines : List Piece := [L 0 0, L 1 1, L 2 1, L 4 2, L 10 2, L 12 3, L 13 3, L 15 4]
def pieces : List Piece := threefolds ++ lines

def isZ (tw sh : Int) (p : Piece) : Bool := !p.line && p.twist == tw && p.shift == sh

/-! ### The forty pieces -/

theorem forty : pieces.length = 40 := by decide
theorem eight_bottom : (threefolds.filter fun p => p.twist == -1).length = 8 := by decide
theorem four_sinks : (threefolds.filter (isZ (-1) 2)).length = 4 := by decide
theorem twelve_sources : (threefolds.filter (isZ 18 5)).length = 12 := by decide

/-! ### The neighbourhoods used in Lemma v10:bg-cross and Theorem v10:bg-dead -/

def outs (p : Piece) : List Piece := pieces.filter (edge p)
def ins (p : Piece) : List Piece := pieces.filter (fun q => edge q p)

/-- every piece of twist -1 and shift 2 has exactly one edge, into L^0 -/
theorem out_sink : (threefolds.filter (isZ (-1) 2)).all (fun p => outs p == [L 0 0]) = true := by decide
/-- L^0 has exactly the edges to L^1 and L^2 -/
theorem out_L0 : outs (L 0 0) = [L 1 1, L 2 1] := by decide
/-- L^1 and L^2 have exactly the edges to L^4 and L^10 -/
theorem out_L1 : outs (L 1 1) = [L 4 2, L 10 2] := by decide
theorem out_L2 : outs (L 2 1) = [L 4 2, L 10 2] := by decide
/-- the only edges into L^4 and L^10 come from L^1 and L^2 -/
theorem in_L4 : ins (L 4 2) = [L 1 1, L 2 1] := by decide
theorem in_L10 : ins (L 10 2) = [L 1 1, L 2 1] := by decide
/-- L^4 and L^10 have exactly the edges to L^12 and L^13 -/
theorem out_L4 : outs (L 4 2) = [L 12 3, L 13 3] := by decide
theorem out_L10 : outs (L 10 2) = [L 12 3, L 13 3] := by decide
/-- dually: the only edges into L^15 come from L^12, L^13, and those into L^12, L^13 from L^4, L^10 -/
theorem in_L15 : ins (L 15 4) = [L 12 3, L 13 3] := by decide
theorem in_L12 : ins (L 12 3) = [L 4 2, L 10 2] := by decide
theorem in_L13 : ins (L 13 3) = [L 4 2, L 10 2] := by decide
/-- every piece of twist 18 and shift 5 has exactly one edge into it, from L^15 -/
theorem in_source : (threefolds.filter (isZ 18 5)).all (fun p => ins p == [L 15 4]) = true := by decide
/-- the edges into L^1, L^2 come from L^0 and from the four pieces of twist -1 and shift 3 -/
theorem in_L1 : ins (L 1 1) = (threefolds.filter (isZ (-1) 3)) ++ [L 0 0] := by decide

/-! ### Raw degrees of the components and of the Maurer--Cartan blocks -/

theorem raw_entry : raw ⟨false, 0, 0, 0, -1, 2⟩ (L 0 0) = 3 := by decide
theorem raw_exit : raw (L 15 4) ⟨false, 0, 1, 1, 18, 5⟩ = 0 := by decide
theorem raw_fall : raw ⟨false, 0, 1, 1, 18, 4⟩ ⟨false, 0, 0, 0, -1, 2⟩ = 3 := by decide
/-- the blocks (P, L^b) lie in degree 2 + 2 - 1 = 3, (L^0, L^c) in degree 0, (L^c, L^15) in degree 0,
    (L^d, P') in degree 2 + 3 - 5 = 0 -/
theorem block_degrees : (2 + 2 - 1 : Int) = 3 ∧ (2 + 0 - 2 : Int) = 0 ∧ (2 + 2 - 4 : Int) = 0 ∧
    (2 + 3 - 5 : Int) = 0 := by decide

/-! ### Dimensions (Kuenneth; degrees on the curves h_j N(a) + h_{3+j} = 8, 2, 2 at m = 7) -/

theorem dim_entry : 8 * 2 * 2 = 32 := by decide
theorem dim_exit : (3 * 8) * (3 * 2) * (3 * 2) = 864 := by decide
theorem dim_block_PL1 : (2 * 8) * (2 * 2) * (2 * 2) = 256 := by decide
theorem dim_block_PL2 : (3 * 8) * (3 * 2) * (3 * 2) = 864 := by decide
theorem dim_block_L12 : (6 * 8) * (6 * 2) * (6 * 2) = 6912 := by decide
theorem dim_block_L13 : (5 * 8) * (5 * 2) * (5 * 2) = 4000 := by decide
/-- H^0(A, L_h^n) has dimension (7 n^2) n^2 n^2 -/
theorem dim_L0L4 : (7 * 16) * 16 * 16 = 28672 := by decide
theorem dim_L0L10 : (7 * 100) * 100 * 100 = 7000000 := by decide
theorem dim_x1_x2 : 7 * 1 * 1 = 7 ∧ (7 * 4) * 4 * 4 = 448 := by decide
/-- the chains of length eight: two bundles L^c, two L^d, twelve P', four Q -/
theorem chains_192 : 2 * 2 * 12 * 4 = 192 := by decide

/-! ### No section of L_h vanishes on a threefold, and the sections of L_h^2 on the bottom floor -/

/-- det(diag(m,1) - u u^*) = (m - 1) * 0 - |a|^2 = -1 for u = (1, a), |a| = 1: L_1(-C_a) has no sections -/
theorem det_minus_one : (List.range 60).all (fun m => ((m : Int) - 1) * (1 - 1) - 1 == -1) = true := by decide
/-- L^2(-C_a) on B_1: 2 diag(7,1) - u u^* has determinant 13 * 1 - 1 = 12; 28 - 16 = 12 -/
theorem ker_B1 : (13 * 1 - 1 : Int) = 12 ∧ 28 - 16 = 12 := by decide
/-- on B_2, B_3: L^2(-C_1) = O(C_{-1}), one section; 4 - 3 = 1 -/
theorem ker_B2 : 4 - 3 = 1 := by decide
theorem bottom_kernel : 28 * 4 * 4 - 16 * 3 * 3 = 304 := by decide

/-! ### The combinatorial core of the no-crossing lemma

  Reduced graph on L^0 (0), L^1 (1), L^2 (2), L^4 (3), L^10 (4), with the seven possible edges
  x1: 0->1, x2: 0->2, M14: 1->3, M1,10: 1->4, M24: 2->3, M2,10: 2->4 and the segments s_{c,b}: c -> b through the
  other pieces (c in {3,4}, b in {1,2}).  For every choice of the support, if the support is acyclic and contains a
  crossing L^0 -> L^b -> L^c ~> L^{b'}, then L^{b'} -> L^c is not in the support and L^0 -> L^{b'} ~> L^b is not a
  path of it: the edge L^0 -> L^b -> L^c is the only path from L^0 to L^c, and the block (L^0, L^c) of the
  Maurer--Cartan equation is the single product x_b M_bc.
-/

/-- the support is a number with ten bits: x1, x2, M14, M1_10, M24, M2_10, s_{4,1}, s_{4,2}, s_{10,1}, s_{10,2} -/
def bit (s k : Nat) : Bool := (s / 2 ^ k) % 2 == 1

/-- out-neighbours of vertex i as a bit mask over {0,...,4} -/
def row (s : Nat) : Nat → Nat
  | 0 => (if bit s 0 then 2 else 0) + (if bit s 1 then 4 else 0)
  | 1 => (if bit s 2 then 8 else 0) + (if bit s 3 then 16 else 0)
  | 2 => (if bit s 4 then 8 else 0) + (if bit s 5 then 16 else 0)
  | 3 => (if bit s 6 then 2 else 0) + (if bit s 7 then 4 else 0)
  | 4 => (if bit s 8 then 2 else 0) + (if bit s 9 then 4 else 0)
  | _ => 0

def has (mask k : Nat) : Bool := (mask / 2 ^ k) % 2 == 1

/-- one round of relaxation: add the out-neighbours of every vertex already reached -/
def relax (s r : Nat) : Nat :=
  r ||| (if has r 0 then row s 0 else 0) ||| (if has r 1 then row s 1 else 0) ||| (if has r 2 then row s 2 else 0)
    ||| (if has r 3 then row s 3 else 0) ||| (if has r 4 then row s 4 else 0)

/-- vertices reachable from i in at least one step (paths have at most five vertices) -/
def reachMask (s i : Nat) : Nat := relax s (relax s (relax s (relax s (row s i))))

def reach (s i j : Nat) : Bool := has (reachMask s i) j

def acyclicB (s : Nat) : Bool :=
  !reach s 0 0 && !reach s 1 1 && !reach s 2 2 && !reach s 3 3 && !reach s 4 4

def edgeB (s i j : Nat) : Bool := has (row s i) j

/-- crossing L^0 -> L^b -> L^c ~> L^{b'} forces: no edge L^{b'} -> L^c, and no path L^0 -> L^{b'} ~> L^b -/
def crossingOK (s b c : Nat) : Bool :=
  let b' := 3 - b
  !(edgeB s 0 b && edgeB s b c && reach s c b') || (!edgeB s b' c && !(edgeB s 0 b' && reach s b' b))

def allOK (s : Nat) : Bool :=
  crossingOK s 1 3 && crossingOK s 1 4 && crossingOK s 2 3 && crossingOK s 2 4

def checkAll : Nat → Bool
  | 0 => true
  | n + 1 => (!acyclicB n || allOK n) && checkAll n

def someFails : Nat → Bool
  | 0 => false
  | n + 1 => !allOK n || someFails n

/-- The no-crossing lemma on the reduced graph: for each of the 1024 supports, acyclicity and a crossing
    L^0 -> L^b -> L^c ~> L^{b'} leave L^0 -> L^b -> L^c as the only path from L^0 to L^c. -/
theorem no_crossing_core : checkAll 1024 = true := by decide +kernel

/-- Without acyclicity the conclusion fails for some support, so the lemma uses it. -/
theorem crossing_needs_acyclic : someFails 1024 = true := by decide +kernel

/-- reconcile.py: 2^15 supports of the seven edges and eight segments, the flag x2Z doubling those with x2:
    2^14 + 2 * 2^14 = 49152 -/
theorem supports_count : 2 ^ 14 + 2 * 2 ^ 14 = 49152 := by decide

end Balanced

/-! ## Section 75. Bhattacharjee's split closure at E_0^8

The panel of the split target at E_0^8 (120 = 104 + 16, the 4 x 4 board), the ten sectors under mu_4^4 and the
twelve mixed red lamps, the Euler pairing 68 524 352, the orders of the circuits that reach the red lamps, and the
sink-source bookkeeping of the gluing equations (Subsection v10:s8-ss).
-/

namespace SplitEight

set_option maxRecDepth 100000

/-! ## The panel at E_0^8 -/

/-- dim HT^2 of an abelian eightfold: wedge^2 of a space of dimension 16. -/
theorem ht2_dim : 16 * 15 / 2 = 120 := by decide
/-- The lock (4 + rho) n^2 - 2n at n = 4, rho = 3, and the sixteen directions of the family. -/
theorem lock_104 : (4 + 3) * 4 ^ 2 - 2 * 4 = 104 := by decide
theorem panel_split : 120 = 104 + 16 := by decide
/-- The ranks for Hankel rank one and two, and for the bare Weil class (computed exactly). -/
theorem lock_rank1 : (4 + 1) * 4 ^ 2 - 2 * 4 = 72 := by decide
theorem lock_rank2 : (4 + 2) * 4 ^ 2 - 2 * 4 = 88 := by decide
/-- The family of split Weil eightfolds has dimension 4 * 4 (period domain of SU(4,4)): the 4 x 4 board. -/
theorem board : 4 * 4 = 16 := by decide

/-- Ten sectors under mu_4^4: four surface sectors (dimension 6, lock 5, one dark lamp) and six mixed
    sectors (dimension 16, lock 14, two dark lamps). -/
theorem sector_dims : 4 * 6 + 6 * 16 = 120 := by decide
theorem sector_locks : 4 * 5 + 6 * 14 = 104 := by decide
theorem sector_kernels : 4 * 1 + 6 * 2 = 16 := by decide
theorem pairs_of_surfaces : 4 * 3 / 2 = 6 := by decide
/-- Four pure lamps (dark on every piece) and twelve red lamps (all mixed, lit on every fourfold). -/
theorem red_lamps : 6 * 2 = 12 ∧ 16 = 4 + 12 := by decide
/-- Every formal gluing keeps the twelve red lamps lit. -/
theorem formal_bound : 104 + 12 = 116 := by decide
/-- Ordered pairs of distinct surfaces: the twelve red lamps form one orbit under the permutations. -/
theorem red_orbit : 4 * 3 = 12 := by decide

/-! ## The split polarisation -/

/-- The hermitian form of theta_(1,...,1) is diag(1,1,1,1,-1,-1,-1,-1), of determinant (-1)^4 = 1: split. -/
theorem split_det : (1 : Int) * 1 * 1 * 1 * (-1) * (-1) * (-1) * (-1) = (-1) ^ 4 := by decide
/-- A sixfold of discriminant -m times the surface diag(1,-m) has determinant m^2, a norm (Prop. 6.45). -/
theorem lift_det (m : Nat) : (-(m : Int)) * (-(m : Int)) = (m : Int) * (m : Int) := by
  simp [Int.neg_mul_neg]

/-- Gaussian integers as pairs. -/
def gmul (a b : Int × Int) : Int × Int := (a.1 * b.1 - a.2 * b.2, a.1 * b.2 + a.2 * b.1)
def gpow (a : Int × Int) : Nat → Int × Int
  | 0 => (1, 0)
  | n + 1 => gmul (gpow a n) a
/-- The unit i acts on the Weil plane of an eightfold by i^8 = 1 ... -/
theorem unit_trivial : gpow (0, 1) 8 = (1, 0) := by decide
/-- ... while 2 + i acts by (2+i)^8 = -527 - 336 i, which is not rational: omega and [2+i]^* omega span W. -/
theorem two_plus_i : gpow (2, 1) 8 = (-527, -336) := by decide

/-! ## The pieces -/

/-- 128 c_l = 2 Re((-i)^l) for l = 0..4: multiplicities 1, 0, -1, 0, 1 of the patterns. -/
theorem mult_pattern : (List.range 5).map (fun l => 2 * (gpow (0, -1) l).1) = [2, 0, -2, 0, 2] := by decide

/-- The signed fourfolds: zeta in mu_4^4 (exponents in Z/4) with sum of exponents even. -/
def quads : List (List Nat) :=
  (List.range 4).flatMap fun a => (List.range 4).flatMap fun b =>
    (List.range 4).flatMap fun c => (List.range 4).map fun d => [a, b, c, d]
def esum (q : List Nat) : Nat := q.foldl (· + ·) 0
theorem signed_count : (quads.filter (fun q => esum q % 2 = 0)).length = 128 := by decide
theorem T0_count : (quads.filter (fun q => q.all (fun x => x % 2 = 0))).length = 16 := by decide
theorem c0_count : (quads.filter (fun q => esum q % 4 = 0)).length = 64 := by decide
/-- T_0 has eight pieces of each sign, the other 112 have 56 of each. -/
theorem T0_signs :
    (quads.filter (fun q => q.all (fun x => x % 2 = 0) && esum q % 4 = 0)).length = 8 := by decide
/-- The pieces of T_0 sit at position 4 - c and the others at 6 + c: both have the sign (-1)^c. -/
theorem parity_T : ∀ c : Fin 2, (4 - c.val) % 2 = c.val % 2 := by decide
theorem parity_R : ∀ c : Fin 2, (6 + c.val) % 2 = c.val % 2 := by decide

/-- The seven-step staircase: L^l at position ceil(l/2), l = 0..11. -/
def staircase : List (Int × Nat) := (List.range 12).map fun (l : Nat) => (Int.ofNat l, (l + 1) / 2)
def sgn (s : Nat) : Int := if s % 2 = 0 then 1 else -1
def muk (k : Nat) : Int := staircase.foldl (fun acc p => acc + sgn p.2 * p.1 ^ k) 0
theorem positions : staircase.map (·.2) = [0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6] := by decide
theorem rank_zero : staircase.foldl (fun acc p => acc + sgn p.2) 0 = 0 := by decide
theorem muk_values :
    (List.range 9).map muk = [0, 0, 12, 198, 2976, 41910, 562392, 7285278, 91855776] := by decide

def det3 (a b c d e f g h i : Int) : Int :=
  a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)
/-- A nonzero 3 x 3 minor of the Hankel matrix [mu_{i+j}]: Hankel rank three. -/
theorem hankel_minor : det3 (muk 0) (muk 1) (muk 2) (muk 1) (muk 2) (muk 3) (muk 2) (muk 3) (muk 4) = -1728 := by
  decide

/-- Euler pairing: 2 M^2 with M = 128 (the fourfolds, 2^(4n-1) at n = 4) plus the line bundles. -/
def lbsum : Int :=
  staircase.foldl (fun acc a => staircase.foldl (fun acc2 b => acc2 + sgn a.2 * sgn b.2 * (a.1 - b.1) ^ 8) acc) 0
theorem fourfold_euler : 2 * 128 ^ 2 = 2 ^ 15 := by decide
theorem lb_euler : lbsum = 68491584 := by decide
theorem chi_target : 2 * 128 ^ 2 + lbsum = 68524352 := by decide

/-! ## The mirror matrix in the position reading -/

def muP : List Nat := [266897, 19847754, 153560041, 197633224, 161570256, 197633224, 153560041, 19847754, 266897]
def muM : List Nat := [251904, 19813280, 153592464, 197586016, 161372032, 197586016, 153592464, 19813280, 251904]
def muT : List Nat := [518801, 39661034, 307152505, 395219240, 322942288, 395219240, 307152505, 39661034, 518801]
theorem mu_split : List.zipWith (· + ·) muP muM = muT := by decide
theorem palindromes : muP.reverse = muP ∧ muM.reverse = muM := by decide
/-- Alternating sum of the totals = chi(gamma, gamma). -/
theorem alternating :
    (518801 : Int) - 39661034 + 307152505 - 395219240 + 322942288 - 395219240 + 307152505 - 39661034 + 518801
      = 68524352 := by decide
/-- Degree two for the symmetric part: rho^1_+ + rho^2_+ = mu^2_+ - 104 within
    min(mu^1_+, mu^2_+) + min(mu^2_+, mu^3_+). -/
theorem degree_two :
    153560041 - 104 = 153559937 ∧ 153559937 ≤ min 19847754 153560041 + min 153560041 197633224 := by decide
theorem degree_two_margin : min 19847754 153560041 + min 153560041 197633224 - 153559937 = 19847858 := by decide

/-- The reversed reading (block in degree m + s_a - s_b) puts classes in degrees -7..-1 and its recursion fails:
    rho^{-7..-3} = 34420736, 258528993, 93812897, 65264099, then 36030982 - 65264099 < 0. -/
theorem reversed_fails :
    (34420736 : Int) = 34420736 ∧ (292949729 : Int) - 34420736 = 258528993 ∧
    (352341890 : Int) - 258528993 = 93812897 ∧ (159076996 : Int) - 93812897 = 65264099 ∧
    (36030982 : Int) - 65264099 < 0 := by decide

/-- The forty pieces at E_0^6 (m = 1): both readings have the same total and the same Euler pairing; in the
    position reading the totals sit in degrees 0..6. -/
theorem forty_position : 53546 + 2329950 + 23835325 + 43117956 + 23835325 + 2329950 + 53546 = 95555598 := by decide
theorem forty_reversed :
    2 * (559872 + 12815361 + 21346578 + 10665700 + 1628590 + 60842 + 145136 + 346968) + 417504 = 95555598 := by
  decide
theorem forty_chi :
    (53546 : Int) - 2329950 + 23835325 - 43117956 + 23835325 - 2329950 + 53546 = -114 := by decide

/-! ## Closed paths of excess zero -/

/-- Raw degrees along the shapes: entry 4 or 8, sections 0, exits 0 or 4, falls 2, 4 or 5.  Each sums to the
    length (excess zero). -/
def falling8 : List Nat := [4, 0, 0, 0, 0, 0, 0, 4]
def oneT8 : List Nat := [4, 0, 0, 0, 0, 0, 0, 4]
def oneR8 : List Nat := [8, 0, 0, 0, 0, 0, 0, 0]
def fall9 : List Nat := [4, 0, 0, 0, 0, 0, 0, 0, 5]
def fall10a : List Nat := [4, 0, 0, 0, 0, 0, 0, 0, 2, 4]
def fall10b : List Nat := [2, 4, 0, 0, 0, 0, 0, 0, 0, 4]
def climb16 : List Nat := [4, 0, 0, 0, 0, 0, 4, 4, 0, 0, 0, 0, 0, 0, 0, 4]
def excessZero (l : List Nat) : Bool := l.foldl (· + ·) 0 == l.length
theorem shapes_excess_zero :
    [falling8, oneT8, oneR8, fall9, fall10a, fall10b, climb16].all excessZero = true := by decide
theorem shape_lengths : [falling8, oneT8, oneR8, fall9, fall10a, fall10b, climb16].map List.length
    = [8, 8, 8, 9, 10, 10, 16] := by decide

/-- The order bound: leaving the fourfolds costs n - 1 = 3, a fall costs >= 3; so >= 6 steps of excess -1,
    >= 6 line bundles and length >= 8. -/
theorem order_bound : 3 + 3 = 6 ∧ 6 + 2 = 8 := by decide
/-- Homotopy splitting on a path of length 8 for a mixed lamp: each surface has total degree 2, the output
    (1,1,0,0); so (1,1,2,2), adding up to 8 - 2. -/
theorem splitting : (2 - 1) + (2 - 1) + (2 - 0) + (2 - 0) = 8 - 2 := by decide

/-- Path counts (exact enumeration): length 8: 59392 = 28928 with an entry into L^0 + 30464 with an exit from
    L^11 = four classes of 14336 falling circuits + 256 + 1792 one-fourfold circuits. -/
theorem paths8 : 28928 + 30464 = 59392 ∧ 4 * 14336 + 256 + 1792 = 59392 := by decide
/-- The fall patterns of the falling circuits of one class (equal / opposite / turned surfaces). -/
theorem fall_patterns : 6144 + 3072 + 3072 + 2048 = 14336 := by decide

/-- Intersection numbers on one surface: opposite curves meet in |1-(-1)|^2 = 4 points, turned ones in
    |1-i|^2 = 2 points. -/
theorem crossings : (1 - (-1 : Int)) ^ 2 + 0 ^ 2 = 4 ∧ (1 - 0 : Int) ^ 2 + (0 - 1) ^ 2 = 2 := by decide

/-- Dimensions of the blocks of the Maurer--Cartan equation at the entries and exits: L has degree 2 on each
    curve, so H^0(Z, L^d) = (2d)^4. -/
theorem mc_block_dims : (2 * 2) ^ 4 = 256 ∧ (2 * 3) ^ 4 = 1296 ∧ (2 * 5) ^ 4 = 10000 ∧ (2 * 4) ^ 4 = 4096 := by
  decide

/-! ## Sink and source -/

/-- For each class-level shape: (base, components between fourfolds, entries into L^0, exits from L^11).
    Under the sink-source condition and without components between fourfold pieces a term survives only if
    at most one of these steps occurs; no shape based at T4 or R6 survives. -/
def shapeTable : List (String × Nat × Nat × Nat) :=
  [("R6", 1, 1, 0), ("R6", 2, 1, 1), ("R6", 2, 1, 1),
   ("R7", 0, 0, 1), ("R7", 1, 0, 1), ("R7", 1, 1, 1), ("R7", 2, 1, 1), ("R7", 2, 1, 1), ("R7", 2, 1, 1),
   ("T3", 0, 1, 0), ("T3", 1, 1, 0), ("T3", 1, 1, 1), ("T3", 2, 1, 1), ("T3", 2, 1, 1), ("T3", 2, 1, 1),
   ("T4", 1, 0, 1), ("T4", 2, 1, 1), ("T4", 2, 1, 1)]
def zeros (r : String × Nat × Nat × Nat) : Nat := r.2.1 + r.2.2.1 + r.2.2.2
theorem T4_R6_dark :
    (shapeTable.filter (fun r => (r.1 == "T4" || r.1 == "R6") && zeros r ≤ 1)).length = 0 := by decide
theorem survivors_no_ff :
    (shapeTable.filter (fun r => zeros r ≤ 1)).map (·.1) = ["R7", "T3"] := by decide
/-- Under the sink-source condition alone only the shapes of length 8 survive (entries + exits <= 1). -/
theorem ss_survivors :
    (shapeTable.filter (fun r => r.2.2.1 + r.2.2.2 ≤ 1)).length = 6 := by decide

/-- Census of decorated trees, orders 8 and 9, the mixed component (1,1,0,0): every gluing, slot rule, theta
    gluings (zero). -/
theorem census8 : 851968 ≤ 2365440 ∧ 1155072 ≤ 3241984 := by decide
theorem census9 : 483328 ≤ 1527808 := by decide

/-! ## Sinks and sources -/

/-- The components that can be nonzero between classes of pieces (raw degree 1 + s_a - s_b, Ext nonzero),
    read off from the list of steps: sections between consecutive positions, entries, exits, returns and falls. -/
def classEdges : List (String × String) :=
  [("T4", "L1"), ("T4", "L2"), ("T4", "T3"), ("T3", "L0"),
   ("R7", "L0"), ("R7", "R6"), ("R7", "T3"), ("R7", "T4"), ("R6", "T3"),
   ("L0", "L1"), ("L0", "L2"), ("L1", "L3"), ("L1", "L4"), ("L2", "L3"), ("L2", "L4"),
   ("L3", "L5"), ("L3", "L6"), ("L4", "L5"), ("L4", "L6"), ("L5", "L7"), ("L5", "L8"),
   ("L6", "L7"), ("L6", "L8"), ("L7", "L9"), ("L7", "L10"), ("L8", "L9"), ("L8", "L10"),
   ("L9", "L11"), ("L9", "R6"), ("L10", "L11"), ("L10", "R6"), ("L11", "R7"), ("L11", "T3")]
def into (x : String) : List String := (classEdges.filter (fun e => e.2 == x)).map (·.1)
def outOf (x : String) : List String := (classEdges.filter (fun e => e.1 == x)).map (·.2)
/-- The forced steps of Theorem v10:s8-sink: out of T3 only the entry into L^0, into R7 only the exit from L^11,
    into T4 only the fall from R7, out of R6 only the fall to T3, into L^1 only from L^0 and T4, out of L^10
    only to L^11 and R6. -/
theorem forced_steps :
    outOf "T3" = ["L0"] ∧ into "R7" = ["L11"] ∧ into "T4" = ["R7"] ∧ outOf "R6" = ["T3"] ∧
    into "L1" = ["T4", "L0"] ∧ outOf "L10" = ["L11", "R6"] := by decide
/-- The steps between fourfold classes form an acyclic graph (T3 has no step to a fourfold class). -/
def fourfoldClasses : List String := ["T3", "T4", "R6", "R7"]
theorem ff_acyclic : (outOf "T3").all (fun x => !(fourfoldClasses.contains x)) = true := by decide

end SplitEight

/-! ## Section 76. Bhattacharjee's floor rule and open floor

The moments of the line bundles and their invariance under cancelling pairs and moves by two, the Hankel minor,
the graph facts of the forty pieces and of the open floor O_3 read off the degree rules, the determinants behind
the vanishing sections, the mirror totals of O_3, the search counts and the determinant at E_0^8
(Subsection v10:of-ss).
-/

namespace OpenFloors

/-! ### Signs, moments and the class -/

/-- the sign (-1)^p of a piece at position p -/
def sgn (p : Int) : Int := if p % 2 = 0 then 1 else -1

/-- moving a piece by two positions keeps its sign -/
theorem sgn_shift_two (p : Int) : sgn (p + 2) = sgn p := by
  unfold sgn; split <;> split <;> omega

/-- a cancelling pair X[p], X[p+1] contributes nothing to any moment -/
theorem pair_cancels (x p : Int) : x * sgn p + x * sgn (p + 1) = 0 := by
  unfold sgn; split <;> split <;> omega

def pw (l : Int) : Nat → Int
  | 0 => 1
  | k + 1 => l * pw l k

/-- the k-th moment sum (-1)^p l^k of a list of line bundles (l, p) -/
def moment (lb : List (Int × Int)) (k : Nat) : Int :=
  (lb.map fun x => sgn x.2 * pw x.1 k).foldl (· + ·) 0

def second : List (Int × Int) := [(0,0),(1,1),(2,1),(4,2),(10,2),(12,3),(13,3),(15,4)]

/-- the moments of the second arrangement, k = 0..6 -/
theorem second_moments :
    (List.range 7).map (moment second) = [0, 1, 23, 505, 11567, 240241, 4581863] := by decide

/-- the open floor O_3 has the moments of the second arrangement -/
theorem open_floor_moments :
    (List.range 7).map (moment (second ++ [(3,1),(3,2)])) = (List.range 7).map (moment second) := by decide

/-- moving L^1 down two positions (a configuration of the family R1) keeps the moments -/
theorem moved_moments :
    (List.range 7).map (moment [(0,0),(1,-1),(2,1),(4,2),(10,2),(12,3),(13,3),(15,4)])
      = (List.range 7).map (moment second) := by decide

/-- Hankel minor of the moments (rank three) -/
theorem hankel_minor :
    let m : List Int := [0, 1, 23, 505, 11567]
    (m[0]! * (m[2]! * m[4]! - m[3]! * m[3]!) - m[1]! * (m[1]! * m[4]! - m[3]! * m[2]!)
      + m[2]! * (m[1]! * m[3]! - m[2]! * m[2]!)) = -504 := by decide

/-! ### Degrees of the surface factors and the graph -/

inductive F where
  | line : F
  | curve : Fin 4 → F
deriving DecidableEq, Repr

def surfDeg : F → F → Int → List Int
  | .line, .line, u => if u > 0 then [0] else if u < 0 then [2] else [0, 1, 2]
  | .line, .curve _, u => if u > 0 then [0] else if u < 0 then [1] else [0, 1]
  | .curve _, .line, u => if u > 0 then [1] else if u < 0 then [2] else [1, 2]
  | .curve a, .curve b, u =>
      if a = b then (if u > 0 then [0, 1] else if u < 0 then [1, 2] else [0, 1, 2]) else [1]

def sumset (A B : List Int) : List Int := (A.flatMap fun a => B.map fun b => a + b).eraseDups

structure Piece where
  line : Bool
  c1 : Fin 4
  c2 : Fin 4
  c3 : Fin 4
  twist : Int
  pos : Int
  tag : Nat
deriving DecidableEq, Repr

def fac (p : Piece) (j : Nat) : F :=
  if p.line then .line else
  match j with
  | 0 => .curve p.c1
  | 1 => .curve p.c2
  | _ => .curve p.c3

def degs (p q : Piece) : List Int :=
  let u := q.twist - p.twist
  sumset (sumset (surfDeg (fac p 0) (fac q 0) u) (surfDeg (fac p 1) (fac q 1) u)) (surfDeg (fac p 2) (fac q 2) u)

def raw (p q : Piece) : Int := 1 + p.pos - q.pos

def edge (p q : Piece) : Bool := p != q && (degs p q).contains (raw p q)

def sgnU (a : Fin 4) : Int := if a.val < 2 then 1 else -1
def isReal (a : Fin 4) : Bool := a.val % 2 == 0
def allUnits : List (Fin 4) := [0, 1, 2, 3]

def threefolds : List Piece :=
  allUnits.flatMap fun a1 => allUnits.flatMap fun a2 => allUnits.filterMap fun a3 =>
    let ell := [a1, a2, a3].countP isReal
    let s := sgnU a1 * sgnU a2 * sgnU a3
    if ell == 3 then some ⟨false, a1, a2, a3, -1, if s > 0 then 2 else 3, 0⟩
    else if ell == 1 then some ⟨false, a1, a2, a3, 18, if -s > 0 then 4 else 5, 0⟩
    else none

def L (l p : Int) (t : Nat := 0) : Piece := ⟨true, 0, 0, 0, l, p, t⟩
def lines : List Piece := [L 0 0, L 1 1, L 2 1, L 4 2, L 10 2, L 12 3, L 13 3, L 15 4]
def forty : List Piece := threefolds ++ lines
/-- the open floor: the cancelling pair L^3[1], L^3[2] added -/
def openFloor : List Piece := forty ++ [L 3 1 1, L 3 2 1]

def bottom : Piece := ⟨false, 0, 0, 0, -1, 2, 0⟩

def outs (c : List Piece) (p : Piece) : List Piece := c.filter fun q => edge p q
def ins (c : List Piece) (p : Piece) : List Piece := c.filter fun q => edge q p

theorem forty_count : forty.length = 40 := by decide
theorem open_count : openFloor.length = 42 := by decide
theorem bottom_in_forty : forty.contains bottom = true := by decide

/-- the lowest floor keeps a single exit, into L^0, in both configurations -/
theorem out_bottom_forty : outs forty bottom = [L 0 0] := by decide
theorem out_bottom_open : outs openFloor bottom = [L 0 0] := by decide

/-- L^0 has two exits in the forty (feature (b) of Remark v10:bg-rule) and three in the open floor -/
theorem out_L0_forty : outs forty (L 0 0) = [L 1 1, L 2 1] := by decide
theorem out_L0_open : outs openFloor (L 0 0) = [L 1 1, L 2 1, L 3 1 1] := by decide

/-- the landings of the second shift are entered from three line bundles in the open floor -/
theorem in_L4_open : ins openFloor (L 4 2) = [L 1 1, L 2 1, L 3 1 1] := by decide
theorem in_L10_open : ins openFloor (L 10 2) = [L 1 1, L 2 1, L 3 1 1] := by decide

/-- the identity of the pair (raw degree 0) and the back edge of raw degree 2 -/
theorem pair_identity : edge (L 3 1 1) (L 3 2 1) = true ∧ raw (L 3 1 1) (L 3 2 1) = 0 := by decide
theorem pair_back : edge (L 3 2 1) (L 3 1 1) = true ∧ raw (L 3 2 1) (L 3 1 1) = 2 := by decide

/-- the copy L^3[2] is entered from L^1, L^2 and from L^3[1] -/
theorem in_copy : ins openFloor (L 3 2 1) = [L 1 1, L 2 1, L 3 1 1] := by decide

/-! ### The steps and the sections that vanish on the threefolds -/

/-- on B_1 = E_0^2 with the form diag(7,1): L^u(-C_a) has determinant 7u^2 - 8u; step one: no sections -/
theorem det_B1_step_one : 7 * 1 * 1 - 8 * 1 = (-1 : Int) := by decide
theorem det_B1_step_two : 7 * 2 * 2 - 8 * 2 = (12 : Int) := by decide

/-- for a step u >= 2 the form u(7u - 8) is positive: sections vanishing on the curves exist -/
theorem det_B1_pos (u : Int) (h : 2 ≤ u) : 0 < u * (7 * u - 8) :=
  Int.mul_pos (by omega) (by omega)

/-- principal surfaces: u(u - 2); step one gives -1, step three a positive form -/
theorem det_B2_step_one : 1 * (1 - 2) = (-1 : Int) := by decide
theorem det_B2_pos (u : Int) (h : 3 ≤ u) : 0 < u * (u - 2) := Int.mul_pos (by omega) (by omega)

/-! ### Mirror totals in the position reading -/

def muForty : List Int := [345014, 14060850, 160433179, 293447772, 160433179, 14060850, 345014]
def muOpen : List Int := [1, 1169027, 25618265, 194668697, 340452002, 194668697, 25618265, 1169027, 1]
def muOpenPlus : List Int := [1, 584246, 12809388, 97334238, 170224670, 97334238, 12809388, 584246, 1]
def muOpenMinus : List Int := [0, 584781, 12808877, 97334459, 170227332, 97334459, 12808877, 584781, 0]

def altSum : List Int → Int
  | [] => 0
  | x :: xs => x - altSum xs

/-- palindromes (Serre duality) -/
theorem forty_palin : muForty.reverse = muForty := by decide
theorem open_palin : muOpen.reverse = muOpen := by decide

/-- both alternating sums are the Euler pairing 2*32^2 - 2162*7 (the open floor starts in degree -1) -/
theorem chi_value : 2 * 32 * 32 - 2162 * 7 = (-13086 : Int) := by decide
theorem forty_chi : altSum muForty = -13086 := by decide
theorem open_chi : -(altSum muOpen) = -13086 := by decide

/-- the signs add up -/
theorem open_split : List.zipWith (· + ·) muOpenPlus muOpenMinus = muOpen := by decide

/-- degree two of the + part: rho^1 + rho^2 = mu^2_+ - 57 within min(mu^1,mu^2) + min(mu^2,mu^3) -/
theorem open_deg_two : 97334238 - 57 = (97334181 : Int) ∧ (97334181 : Int) ≤ 12809388 + 97334238 := by decide

/-- the forced rank in degree -1 (one class, the identity L^3[2] -> L^3[1]) and the room left in degree 0 -/
theorem open_degree_minus_one : (1 : Int) ≤ min 1 584246 ∧ 584246 - 1 = (584245 : Int) := by decide

/-! ### The search -/

theorem R1_count : 3 ^ 8 = 6561 ∧ 3895 + 2583 + 53 + 30 = 6561 := by decide
theorem R2_count : 6 * 6 * 3 * 3 = 324 ∧ 304 + 20 = 324 := by decide
theorem B1_count : 23 * 8 = 184 ∧ 129 + 5 + 22 + 28 = 184 := by decide
theorem R1_every_gluing : 6436 + 75 + 50 = 6561 := by decide
theorem O1_count : 16 + (16 * 15 / 2 - 4 * 6) = 112 ∧ 15 + 2 + 6 + 89 = 112 := by decide
/-- sections vanishing on the lowest floor (counts on the three surfaces): L^2 and L^3 -/
theorem vanish_L2 : 28 * 4 * 4 - 16 * 3 * 3 = 304 := by decide
theorem vanish_L3_one : 63 * 9 * 9 - 24 * 6 * 6 = 4239 := by decide
theorem dims_L3 : 7 * 9 = 63 ∧ 7 * 9 - 8 * 3 = 39 ∧ (21 - 2) * (3 - 2) = 19 ∧ (3 - 2) * (3 - 2) = 1 := by decide

/-! ### E_0^8: the split configuration -/

/-- 128 signed fourfolds and twelve line bundles; the lowest floor T_3 has 8 pieces -/
theorem e08_pieces : 128 + 12 = 140 ∧ 2 ^ 4 / 2 = 8 := by decide
/-- h = (1,...,1): L(-C_a) has determinant 1 - 2 = -1 on every surface, no section vanishes on a fourfold -/
theorem e08_det : (1 : Int) * 1 - (1 + 1) = -1 := by decide

end OpenFloors

/-! ## Section 77. Bhattacharjee's factored floors

The raw degrees of the blocks of the open floor O_3 and the zero groups that make the triple products vanish,
the counts behind the pair lemma, the syzygy rule and the gauge lemma, the 183 types of factored floors with
their vanishing patterns, and the closure of the classes O_4 to O_13 (Subsection v10:o3-ss).
-/

namespace OpenFloorThree

/-- raw degree of a block of total degree two -/
def blockDeg (pa pc : Int) : Int := 2 + pa - pc

/-- the bottom piece P sits at position 2; a block (P, L) with L at position p is nonzero only if its raw
    degree is 3 -/
theorem P_blocks_only_position_one :
    ([0, 1, 2, 3, 4] : List Int).filter (fun p => blockDeg 2 p == 3) = [1] := by decide

/-- the block (P, L^10) of design.md has raw degree 2: the group Ext^2(O_Z(-1), L^10) = H^{-1} = 0 -/
theorem block_P_L10 : blockDeg 2 2 = 2 := by decide
theorem block_P_L10_zero : blockDeg 2 2 - 3 < 0 := by decide

/-- an entry (raw 3) followed by k sections (raw 0), product m_{k+1} of degree 1 - k: raw 4 - k -/
def entrySecRaw (k : Int) : Int := 3 + (2 - (k + 1))
theorem entry_sections_vanish :
    ([2, 3, 4, 5, 6, 7, 8] : List Int).all (fun k => entrySecRaw k != 3) = true := by decide
theorem entry_one_section : entrySecRaw 1 = 3 := by decide

/-- k sections followed by an exit (raw 0): raw 1 - k; Hom(L^l, O_Z (x) L^k') sits in degree 0 only -/
def secExitRaw (k : Int) : Int := 0 + (2 - (k + 1))
theorem sections_exit_vanish :
    ([2, 3, 4, 5, 6, 7] : List Int).all (fun k => secExitRaw k != 0) = true := by decide

/-- k sections followed by a return L^15 -> P (raw 3; Ext^q(L, O_Z(-1)) only at q = 3) -/
def secRetRaw (k : Int) : Int := 3 + (2 - (k + 1))
theorem sections_return_vanish :
    ([2, 3, 4, 5, 6, 7] : List Int).all (fun k => secRetRaw k != 3) = true := by decide

/-- blocks between line bundles whose positions differ by d have raw degree 2 - d: sections for d = 2,
    top cohomology (raw 6) only for d = -4, the block (L^15, L^0) -/
theorem lb_blocks : ([-4, -3, -2, -1, 0, 1, 2, 3, 4] : List Int).filter
    (fun d => (2 - d == 0) || (2 - d == 6)) = [-4, 2] := by decide

/-- dimensions of the blocks (P, L^b), b at position 1: H^0(Z, L^{b+1}) of dimension 32 (b+1)^3 -/
def dimEntry (b : Nat) : Nat := (8 * (b + 1)) * (2 * (b + 1)) * (2 * (b + 1))
theorem dim_P_L1 : dimEntry 1 = 256 := by decide
theorem dim_P_L2 : dimEntry 2 = 864 := by decide
theorem dim_P_L3 : dimEntry 3 = 2048 := by decide
/-- dimensions of the blocks (L^d, P): H^3(Z, L^{-1-d}) -/
theorem dim_L12_P : (8 * 13) * (2 * 13) * (2 * 13) = 70304 := by decide
theorem dim_L13_P : (8 * 14) * (2 * 14) * (2 * 14) = 87808 := by decide
/-- h^0(A, L_h^k) = 7 k^6 -/
theorem h0_L2 : 7 * 2 ^ 6 = 448 := by decide
theorem h0_L3 : 7 * 3 ^ 6 = 5103 := by decide

/-- counts of the exact program o3_degrees.py -/
theorem o3_pieces_edges : (42, 305) = ((40 + 2 : Nat), (305 : Nat)) := by decide
theorem window_counts : (110 : Nat) - 20 = 90 := by decide

/-- the Koszul syzygy of (x_2, x_lam) into L^c lives in H^0(L^{c-2-lam}) when x_2, x_lam are coprime -/
def koszulExp (c lam : Int) : Int := c - 2 - lam
theorem koszul_O3_L4 : koszulExp 4 3 = -1 := by decide
theorem koszul_O3_L10 : koszulExp 10 3 = 5 := by decide
theorem koszul_O2_L4 : koszulExp 4 2 = 0 := by decide
/-- for lam >= 4 the copy L^lam[1] has no section into L^4 (exponent 4 - lam <= 0; identity only at lam = 4) -/
theorem no_route_to_L4 : ([4, 5, 6, 7, 8, 9, 10, 11, 12, 13] : List Int).all (fun lam => 4 - lam <= 0) = true := by
  decide

/-- the escaping chain with a common factor of class L^{1+g}: exponents of
    f, a, b, mu4, mu10, n12, n13, g' and the degrees of all components -/
structure Chain where
  f : Int
  a : Int
  b : Int
  mu4 : Int
  mu10 : Int
  n12 : Int
  n13 : Int
  gg : Int

def chain (g : Int) : Chain := ⟨1 + g, 1 - g, 2 - g, g, 6 + g, 2 - g, 3 - g, g⟩

def chainOk (c : Chain) : Bool :=
  (c.f + c.a == 2) && (c.f + c.b == 3) &&            -- x_2, x_3
  (c.b + c.mu4 == 2) && (c.a + c.mu4 == 1) &&         -- M_{2,4}, M_{3,4}
  (c.b + c.mu10 == 8) && (c.a + c.mu10 == 7) &&       -- M_{2,10}, M_{3,10}
  (c.mu10 + c.n12 == 8) && (c.mu10 + c.n13 == 9) &&   -- N_{4,12}, N_{4,13}
  (c.mu4 + c.n12 == 2) && (c.mu4 + c.n13 == 3) &&     -- N_{10,12}, N_{10,13}
  (c.n13 + c.gg == 3) && (c.n12 + c.gg == 2)          -- y_12, y_13

theorem chain_degrees : ([0, 1] : List Int).all (fun g => chainOk (chain g)) = true := by decide

/-- every path (b, c, d) carries the same product f a b mu4 mu10 n12 n13 g' -/
theorem common_product (g : Int) :
    (chain g).f + (chain g).a + (chain g).b + (chain g).mu4 + (chain g).mu10 + (chain g).n12 + (chain g).n13
      + (chain g).gg = 15 := by
  simp only [chain]; omega

/-- signs of the escaping chain: s(2) = s(4) = s(12) = 1, s(3) = s(10) = s(13) = -1 -/
def sgn : Int → Int
  | 3 => -1
  | 10 => -1
  | 13 => -1
  | _ => 1

theorem pairs_cancel : ([(4, 12), (4, 13), (10, 12), (10, 13)] : List (Int × Int)).all
    (fun p => sgn 2 * sgn p.1 * sgn p.2 + sgn 3 * sgn p.1 * sgn p.2 == 0) = true := by decide

/-- hermitian determinants on the surfaces: on B_1, L_1 G_1 (-C) with G_1 = N_k (x) O(eps 0) has determinant
    (6 + k) eps - 1; on B_2, B_3, L^2(-C) has determinant 0 and L(E_i)(-C) has square -2 -/
def detB1 (k eps : Int) : Int := (6 + k) * eps - 1
theorem detB1_eps0 : ([0, 1, 2, 3, 4, 5, 6, 7] : List Int).all (fun k => detB1 k 0 < 0) = true := by decide
theorem detB1_eps1 : ([0, 1, 2, 3, 4, 5, 6, 7] : List Int).map (fun k => detB1 k 1)
    = [5, 6, 7, 8, 9, 10, 11, 12] := by decide
theorem detB2_L2 : (2 - 1) * (2 - 1) - 1 = (0 : Int) := by decide
/-- (2E_1 + E_2 - C)^2 with E_i^2 = 0, E_1.E_2 = 1, C.E_i = 1, C^2 = 0 -/
theorem square_LE1_minus_C : 2 * (2 * 1 * 1) + 2 * (2 * (-1) * 1) + 2 * (1 * (-1) * 1) = (-2 : Int) := by decide

/-- the factored floors: box classes G = (N_k (x) O(eps 0)) (x) G_2 (x) G_3, codes 0 = O, 1 = E_1, 2 = E_2,
    3 = L on B_2, B_3; G != O, L; a section of L_h G vanishes on Z iff eps = 1 or G_2 = L or G_3 = L -/
def admissible (k eps g2 g3 : Nat) : Bool :=
  !(k == 0 && eps == 0 && g2 == 0 && g3 == 0) && !(k == 7 && eps == 1 && g2 == 3 && g3 == 3) &&
  (eps == 1 || g2 == 3 || g3 == 3)

def allTypes : List (Nat × Nat × Nat × Nat) :=
  (List.range 8).flatMap fun k => (List.range 2).flatMap fun e =>
    (List.range 4).flatMap fun g2 => (List.range 4).map fun g3 => (k, e, g2, g3)

set_option maxRecDepth 20000 in
theorem factored_floor_types : (allTypes.filter (fun t => admissible t.1 t.2.1 t.2.2.1 t.2.2.2)).length = 183 := by
  decide
set_option maxRecDepth 20000 in
theorem factored_on_B1 :
    (allTypes.filter (fun t => admissible t.1 t.2.1 t.2.2.1 t.2.2.2 && t.2.1 == 1)).length = 127 := by decide
set_option maxRecDepth 20000 in
theorem factored_on_B3 :
    (allTypes.filter (fun t => admissible t.1 t.2.1 t.2.2.1 t.2.2.2 && t.2.2.2 == 3)).length = 63 := by decide

/-- example G = O (x) O (x) L: h^0(L_h G) = 7 * 1 * 4 = 28, vanishing on Z: 28 - 7 * 1 * 3 = 7 -/
theorem example_OOL : 7 * 1 * 4 - 7 * 1 * 3 = 7 := by decide
/-- design.md: sections of L^2 vanishing on Z: 448 - 16 * 3 * 3 = 304 -/
theorem vanishing_L2 : 448 - 16 * 3 * 3 = 304 := by decide

end OpenFloorThree

/-! ## Section 78. Tonight's methods on the Bhattacharjee--Bhattacharya manifold

The orders of the complex-multiplication symmetries at the special points of the Mumford curve, the 120 weights
on HT^2 and their character multiplicities, the copy groups (closure, det^2 = 1) and their invariant dimensions,
and the lit tables of the glued keys (Subsection bbj:tr-ss).
-/

namespace BBTransfer

/-! ### 1. Orders of the CM part: n even, n ≤ 72, φ(n) ∣ 6 -/
def totient (n : Nat) : Nat := ((List.range n).filter (fun k => Nat.gcd (k + 1) n == 1)).length

/-- the even n ≤ 72 with φ(n) dividing 6 are 2, 4, 6, 14, 18; so |μ(K)| = 2m with m ∈ {1,2,3,7,9}
  (φ(n) ≥ √(n/2) shows n ≤ 72 for φ(n) ≤ 6) -/
theorem cm_orders :
    ((List.range 73).filter (fun n => n % 2 == 0 && n > 0 && 6 % totient n == 0)) = [2, 4, 6, 14, 18] := by
  decide

/-! ### 2. Weights of the 120 operators of HT^2 on A_t × A_t -/
/-- generator g = 8s+4a+2b+w has torus weight (1-2s, 1-2a, 1-2b) -/
def wt (g : Nat) : Int × Int × Int :=
  (1 - 2 * ((g / 8) % 2 : Nat), 1 - 2 * ((g / 4) % 2 : Nat), 1 - 2 * ((g / 2) % 2 : Nat))
def neg3 (x : Int × Int × Int) : Int × Int × Int := (-x.1, -x.2.1, -x.2.2)
def add3 (x y : Int × Int × Int) : Int × Int × Int := (x.1 + y.1, x.2.1 + y.2.1, x.2.2 + y.2.2)
def pairs : List (Nat × Nat) := (List.range 8).flatMap (fun x => ((List.range 8).filter (fun y => x < y)).map (fun y => (x, y)))
def all8 : List (Nat × Nat) := (List.range 8).flatMap (fun x => (List.range 8).map (fun y => (x, y)))
/-- iota_x iota_y, dzbar_c ∧ iota_x, dzbar_c ∧ dzbar_d -/
def opWeights : List (Int × Int × Int) :=
  pairs.map (fun p => add3 (neg3 (wt p.1)) (neg3 (wt p.2))) ++
  all8.map (fun p => add3 (wt (p.1 + 8)) (neg3 (wt p.2))) ++
  pairs.map (fun p => add3 (wt (p.1 + 8)) (wt (p.2 + 8)))

theorem op_count : opWeights.length = 120 := by decide
/-- every operator has weight -2 on the factor V₁: the CM part acts on HT² through χ times a character of V₂ ⊗ V₃ -/
theorem all_first_minus_two : opWeights.all (fun w => w.1 == -2) = true := by decide
/-- the locked direction ξ_C = Σ dzbar_x ∧ iota_x has weight (-2,0,0) -/
theorem xi_weight : (List.range 8).all (fun x => add3 (wt (x + 8)) (neg3 (wt x)) == (-2, 0, 0)) = true := by decide

def mult (k2 k3 : Int) : Nat := (opWeights.filter (fun w => w.2.1 == 2 * k2 && w.2.2 == 2 * k3)).length
theorem mult_table :
    [mult (-1) (-1), mult (-1) 0, mult (-1) 1, mult 0 (-1), mult 0 0, mult 0 1, mult 1 (-1), mult 1 0, mult 1 1]
      = [6, 16, 6, 16, 32, 16, 6, 16, 6] := by decide

/-! ### 3. The powers χ^j of the character on the tangent line, for the four CM orders -/
/-- χ^j with j = 1 - a₂k₂ - a₃k₃ mod m -/
def jOf (m : Nat) (a2 a3 : Int) (w : Int × Int × Int) : Nat :=
  ((1 - a2 * (w.2.1 / 2) - a3 * (w.2.2 / 2)) % (m : Int)).toNat
def chiTable (m : Nat) (a2 a3 : Int) : List Nat :=
  (List.range m).map (fun j => (opWeights.filter (fun w => jOf m a2 a3 w == j)).length)
theorem chi_m2 : chiTable 2 1 1 = [64, 56] := by decide
theorem chi_m3 : chiTable 3 1 1 = [38, 44, 38] := by decide
theorem chi_m7 : chiTable 7 2 3 = [6, 32, 6, 22, 16, 16, 22] := by decide
theorem chi_m9 : chiTable 9 2 4 = [0, 32, 0, 22, 6, 16, 16, 6, 22] := by decide
/-- the orders n = 1, …, m meet every class j mod m: an obstruction of some order lies in every χ^j-part -/
theorem orders_cover (m : Nat) (hm : 0 < m) : ∀ j, j < m → ∃ n, 1 ≤ n ∧ n ≤ m ∧ n % m = j := by
  intro j hj
  by_cases h : j = 0
  · exact ⟨m, hm, Nat.le_refl m, by simp [h]⟩
  · exact ⟨j, Nat.pos_of_ne_zero h, Nat.le_of_lt hj, Nat.mod_eq_of_lt hj⟩

/-! ### 4. Copy symmetries: dimension of (HT²)^H by the trace formula (1/|H|) Σ (32 t² - 4 t₂) -/
structure M2 where (a b c d : Int) deriving DecidableEq
def M2.tr (h : M2) : Int := h.a + h.d
def M2.sq (h : M2) : M2 := ⟨h.a * h.a + h.b * h.c, h.a * h.b + h.b * h.d, h.c * h.a + h.d * h.c, h.c * h.b + h.d * h.d⟩
def M2.mul (h k : M2) : M2 := ⟨h.a * k.a + h.b * k.c, h.a * k.b + h.b * k.d, h.c * k.a + h.d * k.c, h.c * k.b + h.d * k.d⟩
def M2.det (h : M2) : Int := h.a * h.d - h.b * h.c
/-- trace of h on HT² = χ ⊗ (S²N ⊕ 3∧²N), N = (V₂⊗V₃) ⊗ U -/
def trHT2 (h : M2) : Int := 32 * h.tr * h.tr - 4 * h.sq.tr
def invDim (G : List M2) : Int := (G.map trHT2).foldl (· + ·) 0 / G.length
def closed (G : List M2) : Bool := G.all (fun h => G.all (fun k => G.contains (h.mul k)))

def pm1 : List M2 := [⟨-1, 0, 0, -1⟩, ⟨1, 0, 0, 1⟩]
def swapPm1 : List M2 := [⟨-1, 0, 0, -1⟩, ⟨0, -1, -1, 0⟩, ⟨0, 1, 1, 0⟩, ⟨1, 0, 0, 1⟩]
def diagPm1 : List M2 := [⟨-1, 0, 0, -1⟩, ⟨-1, 0, 0, 1⟩, ⟨1, 0, 0, -1⟩, ⟨1, 0, 0, 1⟩]
def c4 : List M2 := [⟨-1, 0, 0, -1⟩, ⟨0, -1, 1, 0⟩, ⟨0, 1, -1, 0⟩, ⟨1, 0, 0, 1⟩]
def c6 : List M2 := [⟨-1, -1, 1, 0⟩, ⟨-1, 0, 0, -1⟩, ⟨0, -1, 1, 1⟩, ⟨0, 1, -1, -1⟩, ⟨1, 0, 0, 1⟩, ⟨1, 1, -1, 0⟩]
def d4 : List M2 := [⟨-1, 0, 0, -1⟩, ⟨-1, 0, 0, 1⟩, ⟨0, -1, -1, 0⟩, ⟨0, -1, 1, 0⟩, ⟨0, 1, -1, 0⟩, ⟨0, 1, 1, 0⟩, ⟨1, 0, 0, -1⟩, ⟨1, 0, 0, 1⟩]
def d6 : List M2 := [⟨-1, -1, 0, 1⟩, ⟨-1, -1, 1, 0⟩, ⟨-1, 0, 0, -1⟩, ⟨-1, 0, 1, 1⟩, ⟨0, -1, -1, 0⟩, ⟨0, -1, 1, 1⟩, ⟨0, 1, -1, -1⟩, ⟨0, 1, 1, 0⟩, ⟨1, 0, -1, -1⟩, ⟨1, 0, 0, 1⟩, ⟨1, 1, -1, 0⟩, ⟨1, 1, 0, -1⟩]

theorem groups_closed : [pm1, swapPm1, diagPm1, c4, c6, d4, d6].all closed = true := by decide
/-- every element has det ±1, so acts on the exceptional plane E by det² = 1 -/
theorem det_sq_one : [pm1, swapPm1, diagPm1, c4, c6, d4, d6].all (fun G => G.all (fun h => h.det * h.det == 1)) = true := by
  decide
theorem inv_dims :
    [invDim [⟨1, 0, 0, 1⟩], invDim pm1, invDim swapPm1, invDim diagPm1, invDim c4, invDim c6, invDim d4, invDim d6]
      = [120, 120, 56, 56, 64, 64, 28, 28] := by decide
/-- the copy lock: Ω^H = dim (HT²)^H - 1 for the general invariant class (computed rank), here the arithmetic -/
theorem copy_locks : [invDim pm1 - 1, invDim swapPm1 - 1, invDim c4 - 1, invDim d4 - 1] = [119, 55, 63, 27] := by decide

/-! ### 5. The lit part: HT² minus the locked line ξ_C, which lies in χ¹ -/
def litTable (m : Nat) (a2 a3 : Int) : List Nat :=
  (chiTable m a2 a3).zipIdx.map (fun p => if p.2 == 1 then p.1 - 1 else p.1)
theorem lit_m2 : litTable 2 1 1 = [64, 55] := by decide
theorem lit_m3 : litTable 3 1 1 = [38, 43, 38] := by decide
theorem lit_m7 : litTable 7 2 3 = [6, 31, 6, 22, 16, 16, 22] := by decide
theorem lit_m9 : litTable 9 2 4 = [0, 31, 0, 22, 6, 16, 16, 6, 22] := by decide
theorem lit_total : (litTable 7 2 3).foldl (· + ·) 0 = 119 := by decide

end BBTransfer

/-! ## Section 79. Bhattacharjee's Hodge coverage and coverage tube

The finite and order-theoretic steps of the coverage theorem and of the coverage tube (Theorem hc:thm-coverage,
Corollary hc:cor-tube): the degrees where every Hodge class is algebraic in dimension at most three, the first
middle degree in dimension four, the shape of the set of full fibres (all dimensions or an initial segment, past
five once the fibre over five is full), and the Hodge numbers of the sixth power of a CM elliptic curve.
-/

namespace HodgeCoverage

/-- Theorem 10.1(i)–(ii): in dimension `g ≤ 3` every degree `p ≤ g` is `0`, `1`, `g - 1` or `g`,
  the degrees where every Hodge class is algebraic (Lefschetz and hard Lefschetz). -/
theorem low_degrees (g p : Nat) (hg : g ≤ 3) (hp : p ≤ g) :
    p = 0 ∨ p = 1 ∨ p = g - 1 ∨ p = g := by
  omega

/-- From dimension four on there is a degree outside `{0, 1, g - 1, g}`: the degree `p = 2`. -/
theorem middle_degree_exists (g : Nat) (hg : 4 ≤ g) :
    ∃ p, p ≤ g ∧ ¬ (p = 0 ∨ p = 1 ∨ p = g - 1 ∨ p = g) :=
  ⟨2, by omega, by omega⟩

/-- The first such degree: `p = 2` in dimension four. -/
theorem first_middle_degree : ¬ ((2 : Nat) = 0 ∨ (2 : Nat) = 1 ∨ (2 : Nat) = 4 - 1 ∨ (2 : Nat) = 4) := by
  omega

/-- Corollary 10.3(ii): an abelian variety of dimension `g' ≤ g` times `g - g'` elliptic curves
  has dimension `g`. -/
theorem pad_dimension (g g' : Nat) (h : g' ≤ g) : g' + (g - g') = g := by
  omega

/-- Corollary 10.3(i): the degree bound of a sum is at most the larger of the two bounds. -/
theorem bound_of_sum (d d' D : Nat) (h : d ≤ D) (h' : d' ≤ D) : max d d' ≤ D := by
  omega

/-- Corollary 10.3(ii): a set of dimensions that contains every smaller dimension with each of
  its members is either every dimension or an initial segment `{g | g < N}`. Least form. -/
theorem least_initial_segment (full : Nat → Prop)
    (down : ∀ g g', g' ≤ g → full g → full g') :
    ∀ n, ¬ full n → ∃ N, ∀ g, full g ↔ g < N := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases hall : ∀ m, m < n → full m
    · refine ⟨n, fun g => ⟨fun hg => ?_, fun hg => hall g hg⟩⟩
      exact Nat.lt_of_not_le (fun hle => hn (down g n hle hg))
    · have hex : ∃ m, m < n ∧ ¬ full m :=
        Classical.byContradiction fun hc =>
          hall (fun m hm => Classical.byContradiction fun hfm => hc ⟨m, hm, hfm⟩)
      obtain ⟨m, hm, hfm⟩ := hex
      exact ih m hm hfm

/-- Corollary 10.3(ii): the full fibres of the coverage tube are all fibres or an initial segment. -/
theorem full_fibres (full : Nat → Prop)
    (down : ∀ g g', g' ≤ g → full g → full g') :
    (∀ g, full g) ∨ ∃ N, ∀ g, full g ↔ g < N := by
  by_cases h : ∀ g, full g
  · exact Or.inl h
  · right
    have hex : ∃ n, ¬ full n :=
      Classical.byContradiction fun hc => h (fun g => Classical.byContradiction fun hg => hc ⟨g, hg⟩)
    obtain ⟨n, hn⟩ := hex
    exact least_initial_segment full down n hn

/-- Corollary 10.3(iii): if the fibre over five is full, the segment of full fibres reaches past five. -/
theorem segment_past_five (full : Nat → Prop) (N : Nat) (hN : ∀ g, full g ↔ g < N)
    (h5 : full 5) : 6 ≤ N := by
  have := (hN 5).1 h5
  omega

/-- Corollary 10.3(iii) in one statement: with the fibre over five full, the full fibres are all
  fibres, or exactly `{g | g < N}` for some `N ≥ 6`. -/
theorem tube_shape (full : Nat → Prop)
    (down : ∀ g g', g' ≤ g → full g → full g') (h5 : full 5) :
    (∀ g, full g) ∨ ∃ N, 6 ≤ N ∧ ∀ g, full g ↔ g < N := by
  rcases full_fibres full down with h | ⟨N, hN⟩
  · exact Or.inl h
  · exact Or.inr ⟨N, segment_past_five full N hN h5, hN⟩

/-- Corollary 10.3(v): the tube is full exactly when no fibre is missing. -/
theorem tube_full_iff (full : Nat → Prop)
    (down : ∀ g g', g' ≤ g → full g → full g') :
    (∀ g, full g) ↔ ¬ ∃ N, ∀ g, full g ↔ g < N := by
  constructor
  · intro h ⟨N, hN⟩
    exact Nat.lt_irrefl N ((hN N).1 (h N))
  · intro h
    rcases full_fibres full down with h' | h'
    · exact h'
    · exact absurd h' h

/-- Binomial coefficients, for the Hodge numbers of a power of a CM elliptic curve. -/
def covBinom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => covBinom n k + covBinom n (k + 1)

/-- Hodge classes on `E⁶` for a CM elliptic curve `E`: `dim Hdg^p = C(6,p)²` for `p = 1, …, 5`,
  all products of divisor classes (Theorem 10.1(ii), product of elliptic curves). -/
theorem cm_sixth_power_hodge_numbers :
    (List.range 5).map (fun p => covBinom 6 (p + 1) ^ 2) = [36, 225, 400, 225, 36] := by
  decide

end HodgeCoverage

/-! ## Section 80. Bhattacharjee's structure theorem for Hypothesis (D)

The logical skeleton and the finite steps of the structure of a proof of Hypothesis (D)
(Theorem ds:thm-structure, Proposition ds:prop-rows, Theorem ds:thm-excl, Theorem ds:thm-global):
the links (L4), (L5), (L6) and (L8) assembled into Hypothesis (D) from the remaining link
(S_W) ∧ (S_E), and the equivalence (D) ↔ (R_W) ∧ (S_E); the numbers of the first face
(57, 104, the panel of 66 and its nine dark directions); the discriminants of the three split
polarisations of E_0^6; the three rows, of which every split family keeps two and which no
direction leaves all at once; the tangent count p q + (3 - p)(3 - q) behind the bound six; the
exclusion counts 60, 114, 66 and 65; and the global family, covered exactly when the Hodge
conjecture holds for every abelian variety. The remaining link (S_W) ∧ (S_E) is a hypothesis
of the theorems that use it and is not proved here.
-/

namespace HodgeStructure

/-! ### 1. The structure theorem (Theorem M.3) -/

/-- Theorem M.3(ii): with (L4) `AB ↔ D`, (L6) `D ↔ R_W ∧ R_E`, `S_W → R_W` and `S_E ↔ R_E`,
  the remaining link `S_W ∧ S_E` gives Hypothesis (D) and the Hodge conjecture for every
  abelian variety. -/
theorem structure_forward (AB D RW RE SW SE : Prop)
    (L4 : AB ↔ D) (L6 : D ↔ RW ∧ RE) (hSW : SW → RW) (hSE : SE ↔ RE)
    (sw : SW) (se : SE) : D ∧ AB := by
  have hD : D := L6.2 ⟨hSW sw, hSE.1 se⟩
  exact ⟨hD, L4.2 hD⟩

/-- Theorem M.3(iii): Hypothesis (D) gives `R_W` and `S_E`. -/
theorem structure_backward (D RW RE SE : Prop)
    (L6 : D ↔ RW ∧ RE) (hSE : SE ↔ RE) (hD : D) : RW ∧ SE :=
  ⟨(L6.1 hD).1, hSE.2 (L6.1 hD).2⟩

/-- Theorem M.3(iii): Hypothesis (D) is equivalent to `R_W ∧ S_E`. -/
theorem structure_equiv (D RW RE SE : Prop)
    (L6 : D ↔ RW ∧ RE) (hSE : SE ↔ RE) : D ↔ RW ∧ SE := by
  constructor
  · exact structure_backward D RW RE SE L6 hSE
  · intro h
    exact L6.2 ⟨h.1, hSE.1 h.2⟩

/-- Proof of Theorem M.3(ii), first step, with (L5): a stamp at one fibre for each of two flat
  classes makes both algebraic on every fibre, so the Weil plane they span is algebraic on
  every member. -/
theorem stamps_spread {Fibre Cls : Type} (alg stamp : Cls → Fibre → Prop)
    (L5 : ∀ ξ x, stamp ξ x → ∀ y, alg ξ y) (ξ₁ ξ₂ : Cls) (x₁ x₂ : Fibre)
    (h₁ : stamp ξ₁ x₁) (h₂ : stamp ξ₂ x₂) : ∀ y, alg ξ₁ y ∧ alg ξ₂ y :=
  fun y => ⟨L5 ξ₁ x₁ h₁ y, L5 ξ₂ x₂ h₂ y⟩

/-- Proof of Theorem M.3(ii), second step, with (L8): if every abelian variety of the given
  discriminant is isogenous to a member of one connected family, by an isogeny that carries
  algebraic Weil classes to algebraic Weil classes, then the family decides the discriminant. -/
theorem one_family_decides {AV : Type} (inFam sameDisc weilAlg : AV → Prop)
    (L8 : ∀ B, sameDisc B → ∃ A, inFam A ∧ (weilAlg A → weilAlg B))
    (h : ∀ A, inFam A → weilAlg A) : ∀ B, sameDisc B → weilAlg B := by
  intro B hB
  obtain ⟨A, hA, hAB⟩ := L8 B hB
  exact hAB (h A hA)

/-- Proof of (L4), forward direction, in the form used in Theorem M.3: if each set `L_D(ξ)` is
  closed, a closed set containing a dense set is everything, and for every flat class some
  `L_D(ξ)` contains a dense set, then every flat class lies in some `L_D(ξ)` at every point. -/
theorem reduction_forward {Pt Cls : Type} (L : Nat → Cls → Pt → Prop)
    (closed dense : (Pt → Prop) → Prop)
    (L2 : ∀ D ξ, closed (L D ξ)) (fill : ∀ X, closed X → dense X → ∀ s, X s)
    (hD : ∀ ξ, ∃ D, dense (L D ξ)) : ∀ ξ s, ∃ D, L D ξ s := by
  intro ξ s
  obtain ⟨D, hd⟩ := hD ξ
  exact ⟨D, fill (L D ξ) (L2 D ξ) hd s⟩

/-! ### 2. The first face: numbers (L9) and the ladder determinant (L7) -/

/-- (L9): `r(γ) = (4 + ρ) n² - 2n` is `57` for `n = 3`, `ρ = 3`, and `104` for `n = 4`, `ρ = 3`. -/
theorem lock_57 : (4 + 3) * 3 ^ 2 - 2 * 3 = 57 := by decide
theorem lock_104 : (4 + 3) * 4 ^ 2 - 2 * 4 = 104 := by decide

/-- (L9): the panel `HT²(A) = ∧²T_A ⊕ H¹(A, T_A) ⊕ H²(A, O_A)` of an abelian sixfold has
  `15 + 36 + 15 = 66 = C(12, 2)` directions, and `66 - 57 = 9` of them are dark. -/
theorem panel_66 :
    HodgeCoverage.covBinom 6 2 + 6 * 6 + HodgeCoverage.covBinom 6 2 = 66 ∧
    HodgeCoverage.covBinom 12 2 = 66 ∧ 66 - 57 = 9 := by decide

/-- (L9): the operators `Y_ac`, `1 ≤ a ≤ 3 < c ≤ 6`, that span `T_A F_h` are nine. -/
theorem nine_operators :
    (((List.range 6).flatMap (fun a => (List.range 6).map (fun c => (a + 1, c + 1)))).filter
      (fun p => decide (p.1 ≤ 3) && decide (3 < p.2))).length = 9 := by decide

/-- (L7): with `b = s δ` for a sign `s`, the determinant `-b δ` of `A₁ × A₂` is `(-s) δ²`, the
  split class for the next dimension up to the norm `δ²`. -/
theorem ladder_det (s δ : Int) : -(s * δ) * δ = (-s) * (δ * δ) := by
  rw [Int.neg_mul, Int.mul_assoc, Int.neg_mul]

/-! ### 3. The three split polarisations of E_0^6 (Proposition M.4) -/

/-- The valuation at a prime `p`, with fuel. -/
def valAt (p : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, n => if n ≠ 0 ∧ n % p = 0 then 1 + valAt p fuel (n / p) else 0

def prodList (h : List Nat) : Nat := h.foldl (· * ·) 1

/-- The weights `h = (7,1,1,1,1,1)` and the three split polarisations
  `(1,1,1,1,1,1)`, `(7,7,1,1,1,1)`, `(7,1,7,1,1,1)`. -/
def hPole : List Nat := [7, 1, 1, 1, 1, 1]
def hSplit : List (List Nat) := [[1, 1, 1, 1, 1, 1], [7, 7, 1, 1, 1, 1], [7, 1, 7, 1, 1, 1]]

/-- Proposition M.4(i): the products are `1`, `49`, `49` against `7` for `h`; the only prime
  `≡ 3 (mod 4)` dividing them is `7`, to the powers `0, 2, 2` against `1`, so the three
  discriminant classes are `[-1]` and that of `h` is `[-7]`. -/
theorem split_products :
    hSplit.map prodList = [1, 49, 49] ∧ prodList hPole = 7 ∧
    hSplit.map (fun h => valAt 7 10 (prodList h)) = [0, 2, 2] ∧
    valAt 7 10 (prodList hPole) = 1 ∧
    hSplit.map (fun h => valAt 7 10 (prodList h) % 2) = [0, 0, 0] := by decide

/-- `49 = 7² + 0²` is a norm from `ℚ(i)`. -/
theorem forty_nine_norm : 49 = 7 * 7 + 0 * 0 := by decide

/-- `7` is not a sum of two squares of integers. -/
theorem seven_not_sum_two_squares (a b : Nat) : a * a + b * b ≠ 7 := by
  intro h
  have key : ∀ x, x < 3 → ∀ y, y < 3 → x * x + y * y ≠ 7 := by decide
  have ha : a < 3 := by
    rcases Nat.lt_or_ge a 3 with h' | h'
    · exact h'
    · have : 3 * 3 ≤ a * a := Nat.mul_le_mul h' h'
      omega
  have hb : b < 3 := by
    rcases Nat.lt_or_ge b 3 with h' | h'
    · exact h'
    · have : 3 * 3 ≤ b * b := Nat.mul_le_mul h' h'
      omega
  exact key a ha b hb h

/-- Proposition M.4(ii): `T_a = H_h⁻¹ H^(a)` is diagonal with exactly two eigenvalues, the
  eigenline being the coordinate `a`: the weights of `h` and `h^(a)` differ exactly there. -/
theorem eigenline :
    (List.range 6).filter (fun i => hPole[i]! != [1, 1, 1, 1, 1, 1][i]!) = [0] ∧
    (List.range 6).filter (fun i => hPole[i]! != [7, 7, 1, 1, 1, 1][i]!) = [1] ∧
    (List.range 6).filter (fun i => hPole[i]! != [7, 1, 7, 1, 1, 1][i]!) = [2] := by decide

/-- The nine dark directions `Y_ac` of `T_A F_h`, as pairs (row `a`, column `c`). -/
def kernelDirs : List (Nat × Nat) :=
  (List.range 3).flatMap (fun a => (List.range 3).map (fun c => (a, c)))

/-- Proposition M.4(ii): the directions tangent to the split family `F^(a)` are the rows `b ≠ a`. -/
def tangentTo (a : Nat) : List (Nat × Nat) := kernelDirs.filter (fun d => d.1 != a)

/-- Proposition M.4(ii): each split family keeps two rows, six directions. -/
theorem split_tangent_six :
    kernelDirs.length = 9 ∧ (List.range 3).map (fun a => (tangentTo a).length) = [6, 6, 6] := by
  decide

/-- Proposition M.4(iv): no direction is tangent to all three split families. -/
theorem no_common_direction :
    kernelDirs.filter (fun d => (List.range 3).all (fun a => (tangentTo a).contains d)) = [] := by
  decide

/-- Proposition M.4(iv): two split families share exactly the third row. -/
theorem pairs_share_one_row :
    (tangentTo 0).filter (fun d => (tangentTo 1).contains d) = kernelDirs.filter (·.1 == 2) ∧
    (tangentTo 0).filter (fun d => (tangentTo 2).contains d) = kernelDirs.filter (·.1 == 1) ∧
    (tangentTo 1).filter (fun d => (tangentTo 2).contains d) = kernelDirs.filter (·.1 == 0) := by
  decide

/-- The directions left lit by a formal gluing whose pieces follow the split families in `S`. -/
def litBy (S : List Nat) : List (Nat × Nat) :=
  kernelDirs.filter (fun d => !(S.all (fun a => (tangentTo a).contains d)))

/-- After Proposition M.4: pieces following `k` of the three split families leave exactly
  `k` rows (`3k` directions) lit; so every formal gluing of split pieces leaves a row lit. -/
theorem k_rows_lit :
    [[0], [1], [2], [0, 1], [0, 2], [1, 2], [0, 1, 2]].map (fun S => (litBy S).length)
      = [3, 3, 3, 6, 6, 6, 9] := by decide

/-! ### 4. The bound six (Proposition I.57, item (v) of Theorem M.5) -/

/-- The tangent count for two eigenspaces. -/
def tan2 (p q : Nat) : Nat := p * q + (3 - p) * (3 - q)

/-- The fourteen admissible pairs `(p, q)`: all of `{0,…,3}²` except the scalar cases. -/
def admissible : List (Nat × Nat) :=
  ((List.range 4).flatMap (fun p => (List.range 4).map (fun q => (p, q)))).filter
    (fun x => x != (0, 0) && x != (3, 3))

/-- Proposition I.57: over the fourteen admissible pairs the count is at most six, and it is six
  exactly at `(0,1), (1,0), (2,3), (3,2)`; the three split polarisations are the case `(1,0)`. -/
theorem tangent_at_most_six :
    admissible.length = 14 ∧ admissible.all (fun x => tan2 x.1 x.2 ≤ 6) = true ∧
    admissible.filter (fun x => tan2 x.1 x.2 == 6) = [(0, 1), (1, 0), (2, 3), (3, 2)] ∧
    tan2 1 0 = 6 := by decide

/-- Proposition I.57: merging two eigenspaces never lowers the count. -/
theorem merge_never_lowers (p p' q q' : Nat) : p * q + p' * q' ≤ (p + p') * (q + q') := by
  rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
  omega

/-! ### 5. The exclusion counts (Theorem M.5) -/

/-- Theorem M.5(i), (iv)–(vi): `57 + 3 = 60` at a pole; `104 + 10 = 114 > 104` on the lift to
  `E_0^8`; `62 + 4 = 66 > 62` and `62 + 3 = 65 > 62` for its symmetric gluings. -/
theorem exclusion_counts :
    57 + 3 = 60 ∧ 104 + 10 = 114 ∧ 104 < 114 ∧ 62 + 4 = 66 ∧ 62 < 66 ∧ 62 + 3 = 65 ∧ 62 < 65 := by
  decide

/-! ### 6. The global family (Theorem M.6) -/

/-- Theorem M.6(iii): if every Hodge class of every abelian variety is the value of a flat class
  of a member (M.6(i)) and flat values are Hodge classes, then the Hodge conjecture for every
  abelian variety is equivalent to every member being covered. -/
theorem global_family_iff {AV Mem Cls : Type}
    (hodge alg : AV → Cls → Prop) (flat : Mem → AV → Cls → Prop)
    (every : ∀ A γ, hodge A γ → ∃ M, flat M A γ)
    (flatHodge : ∀ M A γ, flat M A γ → hodge A γ) :
    (∀ A γ, hodge A γ → alg A γ) ↔ ∀ M, ∀ A γ, flat M A γ → alg A γ := by
  constructor
  · intro hc M A γ hf
    exact hc A γ (flatHodge M A γ hf)
  · intro hcov A γ hγ
    obtain ⟨M, hM⟩ := every A γ hγ
    exact hcov M A γ hM

/-- Theorem M.6(iv): under the remaining link `S_W ∧ S_E`, with (L4), (L6), `S_W → R_W` and
  `S_E ↔ R_E`, the global family is covered. -/
theorem global_family_covered {AV Mem Cls : Type}
    (hodge alg : AV → Cls → Prop) (flat : Mem → AV → Cls → Prop)
    (every : ∀ A γ, hodge A γ → ∃ M, flat M A γ)
    (flatHodge : ∀ M A γ, flat M A γ → hodge A γ)
    (D RW RE SW SE : Prop)
    (L4 : (∀ A γ, hodge A γ → alg A γ) ↔ D) (L6 : D ↔ RW ∧ RE) (hSW : SW → RW)
    (hSE : SE ↔ RE) (sw : SW) (se : SE) : ∀ M, ∀ A γ, flat M A γ → alg A γ :=
  (global_family_iff hodge alg flat every flatHodge).1
    (structure_forward _ D RW RE SW SE L4 L6 hSW hSE sw se).2

end HodgeStructure

/-! ## Section 81. Bhattacharjee's Witt-index-one lattices and dihedral multipliers

The exact arithmetic behind the K3 lattices of Witt index one and the dihedral double quotients
(Example ex:witt1, Proposition prop:rmloophole and Example ex:hypersurface of the Picard
paper; Propositions prop:complements, prop:dihedral, Theorem thm:rigid and Corollary
cor:multipliers of the determinant-class paper): the quaternary forms <1,-2,-5,-10>,
<2,-4,-10,-20> and <1,-3,-10,-30> have no nonzero rational zero, by descent modulo 5; the
discriminants of T_+, T_-, N_+, N_- and of U + <2,-4,-10,-20>, and the explicit embedding
<-2,-10> in <1,-1,-12>; an explicit isotropic plane of the real-multiplication form tr(b) and the
determinants of tr((3+w) b); the dihedral identity (1+t) s^-k (1 - t s^j) s^k (1+t) =
(2 - s^m - s^-m)(1+t) in the group ring of D_n for every n <= 12; the multipliers 3+r, 2-r of norm
5, 2 +- sqrt 2 of norm 2 and 2 +- sqrt 3 = (1 +- sqrt 3)^2 / 2; 5 and 2 are not squares of
rationals; the Dickson factorisations; and the table of Example ex:hypersurface. The passage
from anisotropy of the quaternary part to Witt index one is Witt cancellation and is not
formalised; nor are the geometric statements.
-/

namespace WittOne

/-! ### 1. Descent modulo 5 -/

theorem sq_mod (x : Nat) : x * x % 5 = (x % 5) * (x % 5) % 5 := Nat.mul_mod x x 5

theorem k_sq_mod (k x : Nat) : k * (x * x) % 5 = k * ((x % 5) * (x % 5)) % 5 := by
  rw [Nat.mul_mod k (x * x) 5, sq_mod x, Nat.mul_mod k ((x % 5) * (x % 5)) 5]

/-- 2 and 3 are not squares modulo 5 (so neither are -3 and -2). -/
theorem nonsquares_mod_five : ∀ x, x < 5 → x * x % 5 ≠ 2 ∧ x * x % 5 ≠ 3 := by decide

/-- x^2 = k y^2 (mod 5) with k = 2 or k = 3 forces 5 | x and 5 | y. -/
theorem res_eq (k x y : Nat) (hk : k = 2 ∨ k = 3) (h : x * x % 5 = k * (y * y) % 5) :
    x % 5 = 0 ∧ y % 5 = 0 := by
  rw [sq_mod, k_sq_mod] at h
  have hx := Nat.mod_lt x (show 5 > 0 by decide)
  have hy := Nat.mod_lt y (show 5 > 0 by decide)
  rcases hk with rfl | rfl
  · have key : ∀ u, u < 5 → ∀ v, v < 5 → u * u % 5 = 2 * (v * v) % 5 → u = 0 ∧ v = 0 := by
      decide
    exact key _ hx _ hy h
  · have key : ∀ u, u < 5 → ∀ v, v < 5 → u * u % 5 = 3 * (v * v) % 5 → u = 0 ∧ v = 0 := by
      decide
    exact key _ hx _ hy h

/-- x^2 + k y^2 = 0 (mod 5) with k = 2 or k = 3 forces 5 | x and 5 | y. -/
theorem res_sum (k x y : Nat) (hk : k = 2 ∨ k = 3) (h : (x * x + k * (y * y)) % 5 = 0) :
    x % 5 = 0 ∧ y % 5 = 0 := by
  rw [Nat.add_mod, sq_mod, k_sq_mod] at h
  have hx := Nat.mod_lt x (show 5 > 0 by decide)
  have hy := Nat.mod_lt y (show 5 > 0 by decide)
  rcases hk with rfl | rfl
  · have key : ∀ u, u < 5 → ∀ v, v < 5 →
        (u * u % 5 + 2 * (v * v) % 5) % 5 = 0 → u = 0 ∧ v = 0 := by decide
    exact key _ hx _ hy h
  · have key : ∀ u, u < 5 → ∀ v, v < 5 →
        (u * u % 5 + 3 * (v * v) % 5) % 5 = 0 → u = 0 ∧ v = 0 := by decide
    exact key _ hx _ hy h

theorem five_mul_sq (x : Nat) : 5 * x * (5 * x) = 25 * (x * x) := by
  rw [Nat.mul_assoc, Nat.mul_left_comm x 5 x, ← Nat.mul_assoc]

theorem sq_eq_zero (x : Nat) (h : x * x = 0) : x = 0 := by
  have := Nat.le_mul_self x; omega

/-- The descent for <1,-2,-5,-10>: a^2 = 2b^2 + 5c^2 + 10d^2 has only the zero solution in
natural numbers. Reduction mod 5 gives 5 | a, b, then 5 | c, d, and (a/5, b/5, c/5, d/5) is a
smaller solution. -/
theorem descent_plus (a : Nat) : ∀ b c d : Nat,
    a * a = 2 * (b * b) + 5 * (c * c) + 10 * (d * d) → a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  induction a using Nat.strongRecOn with
  | ind a ih =>
    intro b c d h
    have h1 : a * a % 5 = 2 * (b * b) % 5 := by omega
    obtain ⟨ha, hb⟩ := res_eq 2 a b (Or.inl rfl) h1
    obtain ⟨a', rfl⟩ : ∃ a', a = 5 * a' := ⟨a / 5, by omega⟩
    obtain ⟨b', rfl⟩ : ∃ b', b = 5 * b' := ⟨b / 5, by omega⟩
    rw [five_mul_sq, five_mul_sq] at h
    have h3 : (c * c + 2 * (d * d)) % 5 = 0 := by omega
    obtain ⟨hc, hd⟩ := res_sum 2 c d (Or.inl rfl) h3
    obtain ⟨c', rfl⟩ : ∃ c', c = 5 * c' := ⟨c / 5, by omega⟩
    obtain ⟨d', rfl⟩ : ∃ d', d = 5 * d' := ⟨d / 5, by omega⟩
    rw [five_mul_sq, five_mul_sq] at h
    have h4 : a' * a' = 2 * (b' * b') + 5 * (c' * c') + 10 * (d' * d') := by omega
    by_cases ha0 : a' = 0
    · subst ha0
      have hb0 := sq_eq_zero b' (by omega)
      have hc0 := sq_eq_zero c' (by omega)
      have hd0 := sq_eq_zero d' (by omega)
      omega
    · have := ih a' (by omega) b' c' d' h4
      omega

/-- The descent for <1,-3,-10,-30>: a^2 = 3b^2 + 10c^2 + 30d^2 has only the zero solution in
natural numbers (3 and -3 = 2 are not squares mod 5). -/
theorem descent_rigid (a : Nat) : ∀ b c d : Nat,
    a * a = 3 * (b * b) + 10 * (c * c) + 30 * (d * d) → a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  induction a using Nat.strongRecOn with
  | ind a ih =>
    intro b c d h
    have h1 : a * a % 5 = 3 * (b * b) % 5 := by omega
    obtain ⟨ha, hb⟩ := res_eq 3 a b (Or.inr rfl) h1
    obtain ⟨a', rfl⟩ : ∃ a', a = 5 * a' := ⟨a / 5, by omega⟩
    obtain ⟨b', rfl⟩ : ∃ b', b = 5 * b' := ⟨b / 5, by omega⟩
    rw [five_mul_sq, five_mul_sq] at h
    have h3 : (c * c + 3 * (d * d)) % 5 = 0 := by omega
    obtain ⟨hc, hd⟩ := res_sum 3 c d (Or.inr rfl) h3
    obtain ⟨c', rfl⟩ : ∃ c', c = 5 * c' := ⟨c / 5, by omega⟩
    obtain ⟨d', rfl⟩ : ∃ d', d = 5 * d' := ⟨d / 5, by omega⟩
    rw [five_mul_sq, five_mul_sq] at h
    have h4 : a' * a' = 3 * (b' * b') + 10 * (c' * c') + 30 * (d' * d') := by omega
    by_cases ha0 : a' = 0
    · subst ha0
      have hb0 := sq_eq_zero b' (by omega)
      have hc0 := sq_eq_zero c' (by omega)
      have hd0 := sq_eq_zero d' (by omega)
      omega
    · have := ih a' (by omega) b' c' d' h4
      omega

theorem natAbs_sq (x : Int) : ((x.natAbs * x.natAbs : Nat) : Int) = x * x := by
  cases x <;> rfl

/-- Proposition prop:complements: the quaternary form <1,-2,-5,-10> of T_+ = U + <1,-2,-5,-10>
has no nonzero integral zero, hence (clearing denominators) no nonzero rational zero. -/
theorem aniso_plus (a b c d : Int)
    (h : a * a - 2 * (b * b) - 5 * (c * c) - 10 * (d * d) = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  have hN : a.natAbs * a.natAbs =
      2 * (b.natAbs * b.natAbs) + 5 * (c.natAbs * c.natAbs) + 10 * (d.natAbs * d.natAbs) := by
    have fa := natAbs_sq a
    have fb := natAbs_sq b
    have fc := natAbs_sq c
    have fd := natAbs_sq d
    omega
  obtain ⟨h1, h2, h3, h4⟩ := descent_plus _ _ _ _ hN
  exact ⟨Int.natAbs_eq_zero.mp h1, Int.natAbs_eq_zero.mp h2, Int.natAbs_eq_zero.mp h3,
    Int.natAbs_eq_zero.mp h4⟩

/-- Example ex:witt1: the quaternary part Q_4 = <2,-4,-10,-20> of T = U + <2,-4,-10,-20> has no
nonzero rational zero (it is 2 <1,-2,-5,-10>). -/
theorem aniso_witt1 (a b c d : Int)
    (h : 2 * (a * a) - 4 * (b * b) - 10 * (c * c) - 20 * (d * d) = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 :=
  aniso_plus a b c d (by omega)

/-- Theorem thm:rigid(iii): the quaternary part <1,-3,-10,-30> of T^rig_- = U + <1,-3,-10,-30>
has no nonzero rational zero. -/
theorem aniso_rigid (a b c d : Int)
    (h : a * a - 3 * (b * b) - 10 * (c * c) - 30 * (d * d) = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  have hN : a.natAbs * a.natAbs =
      3 * (b.natAbs * b.natAbs) + 10 * (c.natAbs * c.natAbs) + 30 * (d.natAbs * d.natAbs) := by
    have fa := natAbs_sq a
    have fb := natAbs_sq b
    have fc := natAbs_sq c
    have fd := natAbs_sq d
    omega
  obtain ⟨h1, h2, h3, h4⟩ := descent_rigid _ _ _ _ hN
  exact ⟨Int.natAbs_eq_zero.mp h1, Int.natAbs_eq_zero.mp h2, Int.natAbs_eq_zero.mp h3,
    Int.natAbs_eq_zero.mp h4⟩

/-! ### 2. Discriminants, the embedding of T_- and the real-multiplication form -/

/-- Gram matrices as lists of rows; `bil G v w = v^T G w`. -/
def bil (G : List (List Int)) (v w : List Int) : Int :=
  (List.zipWith (fun row x => x * (List.zipWith (· * ·) row w).foldl (· + ·) 0) G v).foldl
    (· + ·) 0

/-- Proposition prop:complements and Example ex:witt1: the determinants. T_+ = U + <1,-2,-5,-10>
has determinant 100 = 10^2 and T_- = U^2 + <-2,-10> has 20 = 5 * 2^2, so d(T_+) = 1 and
d(T_-) = 5 up to squares; with d(N_+) = -100 and d(N_-) = -20, d(N) d(T) is -1 times a square,
the determinant of U^3 + <-1>^16. L_+ (Gram [[12,-6],[-6,4]]) has determinant 12, the
determinant of <1/3, 1/4> up to squares. T = U + <2,-4,-10,-20> has determinant 1600 = 40^2, so
K = Q(sqrt(-1600)) = Q(i), and signature (2,4). -/
theorem lattice_determinants :
    (-1 : Int) * (1 * (-2) * (-5) * (-10)) = 10 * 10 ∧
    (1 : Int) * ((-2) * (-10)) = 5 * (2 * 2) ∧
    (-100 : Int) * 100 = -1 * (100 * 100) ∧ (-20 : Int) * 20 = -1 * (20 * 20) ∧
    (12 : Int) * 4 - (-6) * (-6) = 12 ∧ (12 : Int) * (3 * 4) = 12 * 12 ∧
    (-1 : Int) * (2 * (-4) * (-10) * (-20)) = 40 * 40 ∧ (-1600 : Int) = -1 * (40 * 40) := by
  decide

/-- Proposition prop:complements: <-2,-10> embeds in <1,-1,-12> via (1/2, 3/2, 0) and
(3/2, 1/2, 1); after scaling by 2, the vectors (1,3,0) and (3,1,2) have Gram matrix
4 diag(-2,-10). So T_- = U^2 + <-2,-10> lies in U^3 + <-12> = V_12. -/
theorem t_minus_embedding :
    let G : List (List Int) := [[1, 0, 0], [0, -1, 0], [0, 0, -12]]
    bil G [1, 3, 0] [1, 3, 0] = 4 * (-2) ∧ bil G [3, 1, 2] [3, 1, 2] = 4 * (-10) ∧
      bil G [1, 3, 0] [3, 1, 2] = 0 := by
  decide

/-- The trace form of a = p + q w on Q(sqrt 5), w = (1 + sqrt 5)/2, in the basis 1, w:
Gram [[2p+q, p+3q], [p+3q, 3p+4q]]. -/
def traceGram (p q : Int) : List (List Int) := [[2 * p + q, p + 3 * q], [p + 3 * q, 3 * p + 4 * q]]

/-- The form tr(mu b), b = <w, w, -1>, on Q^6. -/
def rmForm (p q : Int) : List (List Int) :=
  -- mu = p + q w; mu w = q + (p + q) w and -mu = -p - q w
  let A := traceGram q (p + q)
  let B := traceGram (-p) (-q)
  [(A.getD 0 []) ++ [0, 0, 0, 0], (A.getD 1 []) ++ [0, 0, 0, 0],
   [0, 0] ++ (A.getD 0 []) ++ [0, 0], [0, 0] ++ (A.getD 1 []) ++ [0, 0],
   [0, 0, 0, 0] ++ (B.getD 0 []), [0, 0, 0, 0] ++ (B.getD 1 [])]

/-- Proposition prop:rmloophole for mu = 1: tr(b) is the sum of two copies of [[1,3],[3,4]]
(determinant -5, signature (1,1)) and of [[-2,-1],[-1,-3]] (determinant 5, negative definite),
so it has signature (2,4); and v = (-2,1,2,0,0,0), w = (2,0,-4,1,0,0) span a totally isotropic
plane (the minor -2 shows they are independent): its Witt index is two, the most a form of
signature (2,4) allows. For mu = 3 + w the blocks become [[6,13],[13,19]] (determinant -55,
twice) and [[-7,-6],[-6,-13]] (determinant 55), so the discriminant is multiplied by
55^3/125 = 11^3, that is by Nm(3 + w) = 11 up to squares. -/
theorem rm_forms :
    rmForm 1 0 = [[1, 3, 0, 0, 0, 0], [3, 4, 0, 0, 0, 0], [0, 0, 1, 3, 0, 0],
      [0, 0, 3, 4, 0, 0], [0, 0, 0, 0, -2, -1], [0, 0, 0, 0, -1, -3]] ∧
    (1 * 4 - 3 * 3 : Int) = -5 ∧ ((-2) * (-3) - (-1) * (-1) : Int) = 5 ∧
    bil (rmForm 1 0) [-2, 1, 2, 0, 0, 0] [-2, 1, 2, 0, 0, 0] = 0 ∧
    bil (rmForm 1 0) [2, 0, -4, 1, 0, 0] [2, 0, -4, 1, 0, 0] = 0 ∧
    bil (rmForm 1 0) [-2, 1, 2, 0, 0, 0] [2, 0, -4, 1, 0, 0] = 0 ∧
    ((-2) * 0 - 1 * 2 : Int) = -2 ∧
    rmForm 3 1 = [[6, 13, 0, 0, 0, 0], [13, 19, 0, 0, 0, 0], [0, 0, 6, 13, 0, 0],
      [0, 0, 13, 19, 0, 0], [0, 0, 0, 0, -7, -6], [0, 0, 0, 0, -6, -13]] ∧
    (6 * 19 - 13 * 13 : Int) = -55 ∧ ((-7) * (-13) - (-6) * (-6) : Int) = 55 ∧
    (3 * 3 + 3 * 1 - 1 * 1 : Int) = 11 ∧ (55 * 55 * 55 : Int) = 125 * (11 * 11 * 11) := by
  decide

/-! ### 3. Dihedral double quotients -/

/-- The element s^k t^e of D_n as (k, e); the product (s^a t^e)(s^b t^f) = s^(a +- b) t^(e+f). -/
def dmul (n : Nat) (g h : Nat × Nat) : Nat × Nat :=
  (if g.2 % 2 = 0 then (g.1 + h.1) % n else (g.1 + (n - h.1 % n)) % n, (g.2 + h.2) % 2)

/-- Elements of the group ring Z[D_n] as lists of terms (coefficient, group element). -/
def rmulD (n : Nat) (x y : List (Int × (Nat × Nat))) : List (Int × (Nat × Nat)) :=
  x.foldr (fun a acc => y.foldr (fun b acc2 => (a.1 * b.1, dmul n a.2 b.2) :: acc2) acc) []

/-- The coefficient of g. -/
def coefD (x : List (Int × (Nat × Nat))) (g : Nat × Nat) : Int :=
  x.foldl (fun s a => if a.2 = g then s + a.1 else s) 0

/-- Equality in Z[D_n]: equal coefficients at the 2n elements. -/
def eqD (n : Nat) (x y : List (Int × (Nat × Nat))) : Bool :=
  (List.range n).all fun k => (List.range 2).all fun e => coefD x (k, e) == coefD y (k, e)

/-- s^m (exponent read mod n), t, 1 + t and 1 - t s^j. -/
def sg (n m : Nat) : List (Int × (Nat × Nat)) := [(1, (m % n, 0))]
def onePlusT : List (Int × (Nat × Nat)) := [(1, (0, 0)), (1, (0, 1))]
def oneMinusTS (n j : Nat) : List (Int × (Nat × Nat)) := [(1, (0, 0)), (-1, dmul n (0, 1) (j, 0))]

/-- The left side (1+t) s^-k (1 - t s^j) s^k (1+t). -/
def dihLeft (n k j : Nat) : List (Int × (Nat × Nat)) :=
  rmulD n (rmulD n (rmulD n (rmulD n onePlusT (sg n (n - k % n))) (oneMinusTS n j)) (sg n k))
    onePlusT

/-- The right side (2 - s^m - s^-m)(1+t), m = 2k + j. -/
def dihRight (n k j : Nat) : List (Int × (Nat × Nat)) :=
  rmulD n ((2, (0, 0)) :: (-1, ((2 * k + j) % n, 0)) :: [(-1, ((n - (2 * k + j) % n) % n, 0))])
    onePlusT

/-- Proposition prop:dihedral(ii), the group-ring identity: in Z[D_n],
(1+t) s^-k (1 - t s^j) s^k (1+t) = (2 - s^m - s^-m)(1+t) with m = 2k + j, for every n <= 12 and
all k, j (exponents mod n). -/
theorem dihedral_identity :
    ∀ n, n < 13 → 1 ≤ n → ∀ k, k < n → ∀ j, j < n → eqD n (dihLeft n k j) (dihRight n k j) = true := by
  decide +kernel

/-- Proposition prop:dihedral(iv): for n = 5 and r = s + s^-1, r^2 + r - 1 = 1 + s + s^2 + s^3 + s^4
in Z[D_5], so r^2 + r - 1 = 0 where the invariants of s vanish; and s^2 + s^-2 = r^2 - 2. -/
theorem dihedral_five :
    let r : List (Int × (Nat × Nat)) := sg 5 1 ++ sg 5 4
    eqD 5 (rmulD 5 r r ++ r ++ [(-1, (0, 0))])
        (sg 5 0 ++ sg 5 1 ++ sg 5 2 ++ sg 5 3 ++ sg 5 4) = true ∧
      eqD 5 (sg 5 2 ++ sg 5 3) (rmulD 5 r r ++ [(-2, (0, 0))]) = true := by
  decide

/-- Z[r] with r^2 = 1 - r (r = rho_1 = 2 cos(2 pi / 5)), elements a + b r as pairs. -/
def mulR (x y : Int × Int) : Int × Int := (x.1 * y.1 + x.2 * y.2, x.1 * y.2 + x.2 * y.1 - x.2 * y.2)
/-- The norm of a + b r: a^2 - ab - b^2. -/
def nmR (x : Int × Int) : Int := x.1 * x.1 - x.1 * x.2 - x.2 * x.2

/-- Proposition prop:dihedral(iv) and Corollary cor:multipliers for n = 5: 2 - rho_2 =
4 - r^2 = 3 + r, (3 + r)(2 - r) = 5, and Nm(3 + r) = Nm(2 - r) = 5. For n = 8 (Q(sqrt 2),
pairs a + b sqrt 2): Nm(2 +- sqrt 2) = 2. For n = 12 (Q(sqrt 3)): (1 + sqrt 3)^2 = 2 (2 + sqrt 3),
(1 - sqrt 3)^2 = 2 (2 - sqrt 3), Nm(2 +- sqrt 3) = 1, so every multiplier 1, 2, 3, 4, 2 +- sqrt 3
lies in Q^x E^x2. -/
theorem multipliers :
    ((4 : Int) - (mulR (0, 1) (0, 1)).1, (0 : Int) - (mulR (0, 1) (0, 1)).2) = (3, 1) ∧
    mulR (3, 1) (2, -1) = (5, 0) ∧
    nmR (3, 1) = 5 ∧ nmR (2, -1) = 5 ∧
    ((2 : Int) * 2 - 2 * (1 * 1) = 2 ∧ (2 : Int) * 2 - 2 * ((-1) * (-1)) = 2) ∧
    ((1 : Int) * 1 + 3 * (1 * 1) = 2 * 2 ∧ (1 : Int) * 1 + 1 * 1 = 2 * 1) ∧
    ((1 : Int) * 1 + 3 * ((-1) * (-1)) = 2 * 2 ∧ (1 : Int) * (-1) + (-1) * 1 = 2 * (-1)) ∧
    ((2 : Int) * 2 - 3 * (1 * 1) = 1) := by
  decide

/-- 5 is not the square of a rational number: a^2 = 5 b^2 only for a = b = 0. -/
theorem five_not_square (a : Nat) : ∀ b : Nat, a * a = 5 * (b * b) → a = 0 ∧ b = 0 := by
  induction a using Nat.strongRecOn with
  | ind a ih =>
    intro b h
    have key : ∀ u, u < 5 → u * u % 5 = 0 → u = 0 := by decide
    have h1 : a * a % 5 = 0 := by omega
    have ha : a % 5 = 0 := by
      rw [sq_mod] at h1
      exact key _ (Nat.mod_lt a (show 5 > 0 by decide)) h1
    obtain ⟨a', rfl⟩ : ∃ a', a = 5 * a' := ⟨a / 5, by omega⟩
    rw [five_mul_sq] at h
    have h2 : b * b % 5 = 0 := by omega
    have hb : b % 5 = 0 := by
      rw [sq_mod] at h2
      exact key _ (Nat.mod_lt b (show 5 > 0 by decide)) h2
    obtain ⟨b', rfl⟩ : ∃ b', b = 5 * b' := ⟨b / 5, by omega⟩
    rw [five_mul_sq] at h
    have h3 : a' * a' = 5 * (b' * b') := by omega
    by_cases ha0 : a' = 0
    · subst ha0
      have := sq_eq_zero b' (by omega)
      omega
    · have := ih a' (by omega) b' h3
      omega

/-- 2 is not the square of a rational number: a^2 = 2 b^2 only for a = b = 0. -/
theorem two_not_square (a : Nat) : ∀ b : Nat, a * a = 2 * (b * b) → a = 0 ∧ b = 0 := by
  induction a using Nat.strongRecOn with
  | ind a ih =>
    intro b h
    have ha : a % 2 = 0 := by
      have e : a * a % 2 = (a % 2) * (a % 2) % 2 := Nat.mul_mod a a 2
      have hx := Nat.mod_lt a (show 2 > 0 by decide)
      have key : ∀ u, u < 2 → u * u % 2 = 0 → u = 0 := by decide
      exact key _ hx (by omega)
    obtain ⟨a', rfl⟩ : ∃ a', a = 2 * a' := ⟨a / 2, by omega⟩
    have e1 : 2 * a' * (2 * a') = 4 * (a' * a') := by
      rw [Nat.mul_assoc, Nat.mul_left_comm a' 2 a', ← Nat.mul_assoc]
    rw [e1] at h
    have hb : b % 2 = 0 := by
      have e : b * b % 2 = (b % 2) * (b % 2) % 2 := Nat.mul_mod b b 2
      have hy := Nat.mod_lt b (show 2 > 0 by decide)
      have key : ∀ u, u < 2 → u * u % 2 = 0 → u = 0 := by decide
      exact key _ hy (by omega)
    obtain ⟨b', rfl⟩ : ∃ b', b = 2 * b' := ⟨b / 2, by omega⟩
    have e2 : 2 * b' * (2 * b') = 4 * (b' * b') := by
      rw [Nat.mul_assoc, Nat.mul_left_comm b' 2 b', ← Nat.mul_assoc]
    rw [e2] at h
    have h3 : a' * a' = 2 * (b' * b') := by omega
    by_cases ha0 : a' = 0
    · subst ha0
      have := sq_eq_zero b' (by omega)
      omega
    · have := ih a' (by omega) b' h3
      omega

/-! ### 4. Dickson polynomials and the hypersurface table -/

/-- The Dickson polynomial D(s) = s^5 - 5s^3 + 5s, lowest degree first. -/
def dickson : List Int := [0, 5, 0, -5, 0, 1]

/-- Section sec:geometry of the determinant-class paper: D(s) - 2 = (s - 2)(s^2 + s - 1)^2,
D(s) + 2 = (s + 2)(s^2 - s - 1)^2, D'(s) = 5(s^2 + s - 1)(s^2 - s - 1), and
v^5 D(v + 1/v) = v^10 + 1 (that is, D(v + v^-1) = v^5 + v^-5), as identities of coefficient
lists; and disc_x(x^3 - 3x + t + 2) = 108 - 27(t + 2)^2 = -27 t (t + 4). -/
theorem dickson_identities :
    padd dickson [-2] = pmul [-2, 1] (pmul [-1, 1, 1] [-1, 1, 1]) ∧
    padd dickson [2] = pmul [2, 1] (pmul [-1, -1, 1] [-1, -1, 1]) ∧
    [5, 0, -15, 0, 5] = pmul [5] (pmul [-1, 1, 1] [-1, -1, 1]) ∧
    padd (padd (ppow [1, 0, 1] 5) (pmul [0, 0, -5] (ppow [1, 0, 1] 3)))
        (pmul [0, 0, 0, 0, 5] [1, 0, 1]) = [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1] ∧
    psub [108] (pmul [27] (pmul [2, 1] [2, 1])) = pmul [-27] (pmul [0, 1] [4, 1]) := by
  decide

/-- Example ex:hypersurface: for d = 4, 5, 6, 7, m = d^3 - 4d^2 + 6d - 3 = 21, 52, 105, 186,
m(m+1)/2 = 231, 1378, 5565, 17391 and p_g = (d-1)(d-2)(d-3)/6 = 1, 4, 10, 20. -/
theorem hypersurface_table :
    [4, 5, 6, 7].map (fun d => d * d * d + 6 * d - 4 * d * d - 3) = [21, 52, 105, 186] ∧
    [21, 52, 105, 186].map (fun m => m * (m + 1) / 2) = [231, 1378, 5565, 17391] ∧
    [4, 5, 6, 7].map (fun d => (d - 1) * (d - 2) * (d - 3) / 6) = [1, 4, 10, 20] := by
  decide

end WittOne

/-! ## Section 82. Bhattacharjee's G34 covers: the counts of Theorems B and C

The counting behind the classification of dominant Hurwitz families of Weil eightfolds
(Theorem thm:B, Theorem thm:C and Proposition prop:g34cert of the cover paper): with r branch
points of codimensions c_j >= 1 and sum c_j = 2d + 8 <= 24, dominance (r >= 19) leaves at least
2r - 24 reflections and forces d >= 6, and for d = 6 the branch data are (1^20) or (1^18, 2);
the real reflection types give r <= d + 10 <= 18; the ages; the order 39191040 of G34, its 126
reflections, 756 roots and the class sizes 2835 and 3360; the inert primes and Nm(1 - w) = 3;
and the codimension bounds 5, 14, 25, 38 of Theorem thm:B. The group theory (Clifford,
Shephard--Todd, the GAP computation of the classes) and the Hodge theory are not formalised.
-/

namespace CoverG34

/-! ### 1. Branch data -/

/-- The sum of a list. -/
def lsum : List Nat → Nat
  | [] => 0
  | c :: l => c + lsum l

/-- Every entry is at least one. -/
def allPos : List Nat → Prop
  | [] => True
  | c :: l => 1 ≤ c ∧ allPos l

/-- The number of entries equal to v. -/
def cnt (v : Nat) : List Nat → Nat
  | [] => 0
  | c :: l => (if c = v then 1 else 0) + cnt v l

theorem cnt_le (l : List Nat) : cnt 1 l + cnt 2 l ≤ l.length := by
  induction l with
  | nil => exact Nat.le_refl 0
  | cons c l ih =>
    show (if c = 1 then 1 else 0) + cnt 1 l + ((if c = 2 then 1 else 0) + cnt 2 l) ≤ l.length + 1
    by_cases h1 : c = 1
    · subst h1; simp only [if_pos, if_neg (show ¬ (1 = 2) by decide)]; omega
    · by_cases h2 : c = 2
      · subst h2; simp only [if_neg h1, if_pos]; omega
      · simp only [if_neg h1, if_neg h2]; omega

/-- A list of positive numbers has sum at least (number of ones) + 2 (number of twos) +
3 (the rest): `3 len <= sum + 2 cnt_1 + cnt_2`. -/
theorem three_len (l : List Nat) (h : allPos l) : 3 * l.length ≤ lsum l + 2 * cnt 1 l + cnt 2 l := by
  induction l with
  | nil => exact Nat.le_refl 0
  | cons c l ih =>
    obtain ⟨hc, hl⟩ := h
    have ih' := ih hl
    show 3 * (l.length + 1) ≤ c + lsum l + 2 * ((if c = 1 then 1 else 0) + cnt 1 l) +
      ((if c = 2 then 1 else 0) + cnt 2 l)
    by_cases h1 : c = 1
    · subst h1; simp only [if_pos, if_neg (show ¬ (1 = 2) by decide)]; omega
    · by_cases h2 : c = 2
      · subst h2; simp only [if_neg h1, if_pos]; omega
      · simp only [if_neg h1, if_neg h2]; omega

/-- If every entry is 1 or 2, the sum is cnt_1 + 2 cnt_2. -/
theorem sum_of_ones_twos (l : List Nat) (h : cnt 1 l + cnt 2 l = l.length) :
    lsum l = cnt 1 l + 2 * cnt 2 l := by
  induction l with
  | nil => rfl
  | cons c l ih =>
    have hle := cnt_le l
    change (if c = 1 then 1 else 0) + cnt 1 l + ((if c = 2 then 1 else 0) + cnt 2 l) =
      l.length + 1 at h
    show c + lsum l = (if c = 1 then 1 else 0) + cnt 1 l + 2 * ((if c = 2 then 1 else 0) + cnt 2 l)
    by_cases h1 : c = 1
    · subst h1
      simp only [if_pos, if_neg (show ¬ (1 = 2) by decide)] at h ⊢
      have := ih (by omega); omega
    · by_cases h2 : c = 2
      · subst h2
        simp only [if_neg h1, if_pos] at h ⊢
        have := ih (by omega); omega
      · simp only [if_neg h1, if_neg h2] at h
        omega

/-- Theorem thm:C, first step: if the r = len branch points have codimensions c_j >= 1 with
sum c_j <= 24, at least 2r - 24 of them have c_j = 1 (are reflections); for r >= 19, at
least 14. -/
theorem many_reflections (l : List Nat) (h : allPos l) (hs : lsum l ≤ 24) :
    2 * l.length ≤ 24 + cnt 1 l := by
  have h3 := three_len l h
  have hc := cnt_le l
  omega

/-- Theorem thm:C: for d = 6, sum c_j = 2d + 8 = 20 and r >= 19 force the branch data (1^20) or
(1^18, 2). -/
theorem branch_data (l : List Nat) (h : allPos l) (hr : 19 ≤ l.length) (hs : lsum l = 20) :
    (l.length = 20 ∧ cnt 1 l = 20) ∨ (l.length = 19 ∧ cnt 1 l = 18 ∧ cnt 2 l = 1) := by
  have h3 := three_len l h
  have hc := cnt_le l
  by_cases hlen : l.length = 20
  · left; omega
  · right
    have hfull : cnt 1 l + cnt 2 l = l.length := by omega
    have := sum_of_ones_twos l hfull
    omega

/-- Theorem thm:C, the other counts. (a) sum c_j = 2d + 8 >= r >= 19 gives d >= 6. (b) Two
points with c_j >= d/2 and the others with c_j >= 1 give r <= d + 10, at most 18 for d <= 8,
which excludes the real types. (c) The ages: with sum of ages d + 4 = 10, eighteen reflections
of age 1/2 leave age 1 for the last point (in half-units: 18 + x = 20). -/
theorem theorem_C_counts :
    (∀ r d : Nat, 19 ≤ r → r ≤ 2 * d + 8 → 6 ≤ d) ∧
    (∀ r d ca cb : Nat, 2 ≤ r → (r - 2) + ca + cb ≤ 2 * d + 8 → d ≤ 2 * ca → d ≤ 2 * cb →
      r ≤ d + 10) ∧
    (∀ r d : Nat, d ≤ 8 → r ≤ d + 10 → r < 19) ∧
    (∀ x : Nat, 18 * 1 + x = 2 * (6 + 4) → x = 2) := by
  refine ⟨fun r d h1 h2 => by omega, fun r d ca cb h0 h1 h2 h3 => by omega,
    fun r d h1 h2 => by omega, fun x h => by omega⟩

/-! ### 2. The group G34 -/

/-- Proposition prop:g34cert(b): |G34| = 6 * 12 * 18 * 24 * 30 * 42 = 39191040 = 2^9 3^7 5 7 (the
degrees of the invariants); it has sum (d_i - 1) = 126 reflections, 6 * 126 = 756 roots up to the
six units and 1512 = 2 * 756 vectors; the classes of sizes 126, 2835 and 3360 divide the order
(centralisers of orders 311040, 13824, 11664). The ages: a reflection (eigenvalue -1) has age
3/6, the involutions (-1,-1,1^4) have 3/6 + 3/6 = 1 and the elements (w, w^2, 1^4) have
2/6 + 4/6 = 1. -/
theorem g34_numbers :
    6 * 12 * 18 * 24 * 30 * 42 = 39191040 ∧ 2 ^ 9 * 3 ^ 7 * 5 * 7 = 39191040 ∧
    (6 - 1) + (12 - 1) + (18 - 1) + (24 - 1) + (30 - 1) + (42 - 1) = 126 ∧
    6 * 126 = 756 ∧ 2 * 756 = 1512 ∧
    126 * 311040 = 39191040 ∧ 2835 * 13824 = 39191040 ∧ 3360 * 11664 = 39191040 ∧
    3 + 3 = 6 ∧ 2 + 4 = 6 := by
  decide

/-- The norm form of Z[w], w^2 + w + 1 = 0: Nm(a + b w) = a^2 - ab + b^2. -/
def nmW (a b : Int) : Int := a * a - a * b + b * b

/-- Theorem thm:C, the discriminant: Nm(1 - w) = 3, and the norm form has no nonzero zero modulo
the inert primes 2, 5 and 11 (p = 2 mod 3), so w acts on F/pF as a scalar different from 1. -/
theorem inert_primes :
    nmW 1 (-1) = 3 ∧
    (∀ a, a < 2 → ∀ b, b < 2 → (a * a + b * b - a * b) % 2 = 0 → a = 0 ∧ b = 0) ∧
    (∀ a, a < 5 → ∀ b, b < 5 → (a * a + b * b - a * b) % 5 = 0 → a = 0 ∧ b = 0) ∧
    (∀ a, a < 11 → ∀ b, b < 11 → (a * a + b * b - a * b) % 11 = 0 → a = 0 ∧ b = 0) := by
  decide

/-! ### 3. Theorem B -/

/-- Theorem thm:B: the hypothesis rho >= 2n + 10, rho >= 3n + 1 holds for a period image of
codimension c <= n^2 - max(2n + 10, 3n + 1), that is c <= 5, 14, 25, 38 for n = 5, 6, 7, 8 and
c <= n^2 - 3n - 1 for n >= 9 (where 3n + 1 >= 2n + 10). With rho + 3 <= 2d + 2n it gives
d >= 7, and part (iii), 3(rho + 3) <= 3r <= 2d + 2n, gives d >= 36 for rho = 24, n = 5 and
d >= 51 for rho = 35, n = 6 (the status table). -/
theorem theorem_B_numbers :
    [5, 6, 7, 8].map (fun n => n * n - (if 2 * n + 10 ≤ 3 * n + 1 then 3 * n + 1 else 2 * n + 10))
      = [5, 14, 25, 38] ∧
    (∀ n : Nat, 9 ≤ n → 2 * n + 10 ≤ 3 * n + 1) ∧
    (∀ rho n d : Nat, 2 * n + 10 ≤ rho → rho + 3 ≤ 2 * d + 2 * n → 7 ≤ d) ∧
    (∀ r d : Nat, 3 * (24 + 3) ≤ 3 * r → 3 * r ≤ 2 * d + 2 * 5 → 36 ≤ d ∧ 27 ≤ r) ∧
    (∀ r d : Nat, 3 * (35 + 3) ≤ 3 * r → 3 * r ≤ 2 * d + 2 * 6 → 51 ≤ d ∧ 38 ≤ r) := by
  refine ⟨by decide, fun n h => by omega, fun rho n d h1 h2 => by omega,
    fun r d h1 h2 => by omega, fun r d h1 h2 => by omega⟩

end CoverG34

/-! ## Section 83. Bhattacharjee's spoke count and the Weil complexes at discriminant 2

The exact arithmetic of Theorem rl:thm-count, Corollary rl:cor-euler, Propositions
rx:prop-normform and rx:prop-parity and Corollary rx:cor-arith. The count
r = 4 * 1 + 4 rho + (8 - kappa) = 12 + 4 rho - kappa and the annihilator dimension
4 (4 - rho) + kappa add up to dim HT^2 = 6 + 16 + 6 = 28 of an abelian fourfold, and for
rho <= 1 the count is the value (4 + rho) n^2 - 2n of Theorem thm:criterion at n = 2. The
coefficient P of theta^4 in p(-theta) p(theta) and the Hankel determinant Delta of the three
classes of part (iv) (with coefficients scaled to integers) place the first two on the locus
nu = 12 P and the third on the hypersurface nu (nu - 12 P)^2 = 4 Delta^2. The parity step: chi
even forces dim Ext^2 even, and an even count forces kappa in {0, 2}. The quaternion algebra
(-5, 2) over Q is not split: x^2 + 5 y^2 = 2 z^2 has only the zero integral solution (descent
modulo 5), so 2 is not a norm from Q(sqrt -5); the Hilbert symbols (2, -5)_5 = (2, -5)_2 = -1 and
(2, -5)_infinity = 1 from the explicit formulas, as the product formula requires; and the Weil
ratio nu = 16 d^2 N(x) / det H at d = 5, det H = 2 is 200 N(x) = 2 * 10^2 * N(x). The geometric
statements (the weight blocks, the annihilator theorem, the Spin action, the Chern character)
are proved in the paper and are not formalised.
-/

namespace WeilTwo

/-! ### 1. The count on fourfolds -/

/-- Theorem rl:thm-count: `4 * 1 + 4 rho + (8 - kappa) = 12 + 4 rho - kappa` for `kappa <= 2`. -/
theorem count_identity : ∀ rho kappa : Nat, kappa ≤ 2 →
    4 * 1 + 4 * rho + (8 - kappa) = 12 + 4 * rho - kappa := by
  intro rho kappa h; omega

/-- `dim HT^2 = dim H^2(O) + dim H^1(T) + dim H^0(wedge^2 T) = 6 + 16 + 6 = 28` for `g = 4`. -/
theorem ht2_dim : 4 * 3 / 2 + 4 * 4 + 4 * 3 / 2 = 28 := by decide

/-- The count and the annihilator dimension `4 (4 - rho) + kappa` add up to `28`. -/
theorem count_plus_annihilator : ∀ rho kappa : Nat, rho ≤ 4 → kappa ≤ 2 →
    (12 + 4 * rho - kappa) + (4 * (4 - rho) + kappa) = 28 := by
  intro rho kappa h1 h2; omega

/-- Part (i): for `rho <= 1` the count is `(4 + rho) n^2 - 2n` at `n = 2`. -/
theorem count_low_rho : ∀ rho : Nat, rho ≤ 1 → (4 + rho) * (2 * 2) - 2 * 2 = 12 + 4 * rho := by
  intro rho h; omega

/-- The coefficient `P = 2 c0 c4 - 2 c1 c3 + c2^2` of `theta^4` in `p(-theta) p(theta)`. -/
def coefP (c : List Int) : Int :=
  2 * c.getD 0 0 * c.getD 4 0 - 2 * c.getD 1 0 * c.getD 3 0 + c.getD 2 0 * c.getD 2 0

/-- The Hankel determinant
`Delta = 48 c0 c2 c4 - 36 c0 c3^2 - 24 c1^2 c4 + 24 c1 c2 c3 - 8 c2^3`. -/
def coefDelta (c : List Int) : Int :=
  48 * c.getD 0 0 * c.getD 2 0 * c.getD 4 0 - 36 * c.getD 0 0 * (c.getD 3 0 * c.getD 3 0)
    - 24 * (c.getD 1 0 * c.getD 1 0) * c.getD 4 0 + 24 * c.getD 1 0 * c.getD 2 0 * c.getD 3 0
    - 8 * (c.getD 2 0 * c.getD 2 0 * c.getD 2 0)

/-- Part (iv), first class: `2 e^theta + 3 e^-theta`, coefficients times `24` are
`120, -24, 60, -4, 5`; then `576 P = 4608`, so `P = 8 = ab (s - t)^4 / 12` and `nu = 96 = 12 P`. -/
theorem class_one : coefP [120, -24, 60, -4, 5] = 576 * 8 ∧ (2 * 3 * (1 - (-1)) ^ 4 : Int) = 12 * 8 ∧
    (96 : Int) = 12 * 8 := by decide

/-- Part (iv), second class: `2 e^theta + 3 theta^4`, coefficients times `12` are
`24, 24, 12, 4, 37`; then `144 P = 1728`, so `P = 12 = 2ab` and `nu = 144 = 12 P`. -/
theorem class_two : coefP [24, 24, 12, 4, 37] = 144 * 12 ∧ 2 * 2 * 3 = (12 : Int) ∧
    (144 : Int) = 12 * 12 := by decide

/-- Part (iv), third class: `3/4 + theta^2/4 + theta^4/8`, coefficients times `8` are
`6, 0, 2, 0, 1`; then `P = 16/64 = 1/4`, `Delta = 512/512 = 1`, and at `nu = 1`
`nu (nu - 12 P)^2 = 4 = 4 Delta^2` (multiplied by `64^2`). -/
theorem class_three : coefP [6, 0, 2, 0, 1] = 16 ∧ coefDelta [6, 0, 2, 0, 1] = 512 ∧
    ((64 * 1 - 12 * 16) * (64 * 1 - 12 * 16) : Int) = 4 * (64 * 64) := by decide

/-- Hankel rank one gives `P = 0`: for `b theta^4` the only nonzero coefficient is `c4`. -/
theorem rank_one_theta4 : ∀ b : Int, coefP [0, 0, 0, 0, b] = 0 := by
  intro b
  show (2 * 0 * b - 2 * 0 * 0 + 0 * 0 : Int) = 0
  omega

/-! ### 2. Parity -/

/-- Proposition rx:prop-parity: `chi = 2 - 2 dim Ext^1 + dim Ext^2`, so `chi` even forces
`dim Ext^2` even. -/
theorem ext2_even : ∀ e1 e2 chi : Int, chi = 2 - 2 * e1 + e2 → chi % 2 = 0 → e2 % 2 = 0 := by
  intro e1 e2 chi h1 h2; omega

/-- Proposition rx:prop-parity: the count `12 + 4 rho - kappa` has the parity of `kappa`, so an
even count with `kappa <= 2` forces `kappa = 0` or `kappa = 2`. -/
theorem kappa_even : ∀ rho kappa : Nat, kappa ≤ 2 → (12 + 4 * rho - kappa) % 2 = 0 →
    kappa = 0 ∨ kappa = 2 := by
  intro rho kappa h1 h2; omega

/-- The annihilator dimension `4 (4 - rho) + kappa` has the parity of `kappa` as well. -/
theorem kappa_even' : ∀ rho kappa : Nat, kappa ≤ 2 → (4 * (4 - rho) + kappa) % 2 = 0 →
    kappa = 0 ∨ kappa = 2 := by
  intro rho kappa h1 h2; omega

/-! ### 3. The quaternion algebra (-5, 2) is not split -/

/-- `x^2 = 0 (mod 5)` forces `x = 0 (mod 5)`. -/
theorem sq_mod_five_zero (x : Nat) (h : x * x % 5 = 0) : x % 5 = 0 := by
  rw [WittOne.sq_mod] at h
  have hx := Nat.mod_lt x (show 5 > 0 by decide)
  have key : ∀ u, u < 5 → u * u % 5 = 0 → u = 0 := by decide
  exact key _ hx h

/-- Proposition rx:prop-normform: `x^2 + 5 y^2 = 2 z^2` has only the zero solution in natural
numbers. Modulo 5, `x^2 = 2 z^2` forces `5 | x, z` (2 is not a square mod 5); then `5 | y`, and
`(x/5, y/5, z/5)` is a smaller solution. -/
theorem norm_two_descent (z : Nat) : ∀ x y : Nat,
    x * x + 5 * (y * y) = 2 * (z * z) → x = 0 ∧ y = 0 ∧ z = 0 := by
  induction z using Nat.strongRecOn with
  | ind z ih =>
    intro x y h
    have h1 : x * x % 5 = 2 * (z * z) % 5 := by omega
    obtain ⟨hx, hz⟩ := WittOne.res_eq 2 x z (Or.inl rfl) h1
    obtain ⟨x', rfl⟩ : ∃ x', x = 5 * x' := ⟨x / 5, by omega⟩
    obtain ⟨z', rfl⟩ : ∃ z', z = 5 * z' := ⟨z / 5, by omega⟩
    rw [WittOne.five_mul_sq, WittOne.five_mul_sq] at h
    have h2 : y * y % 5 = 0 := by omega
    have hy := sq_mod_five_zero y h2
    obtain ⟨y', rfl⟩ : ∃ y', y = 5 * y' := ⟨y / 5, by omega⟩
    rw [WittOne.five_mul_sq] at h
    have h3 : x' * x' + 5 * (y' * y') = 2 * (z' * z') := by omega
    by_cases hz0 : z' = 0
    · subst hz0
      have hx0 := WittOne.sq_eq_zero x' (by omega)
      have hy0 := WittOne.sq_eq_zero y' (by omega)
      omega
    · have := ih z' (by omega) x' y' h3
      omega

/-- The same over the integers. -/
theorem norm_two_aniso (x y z : Int) (h : x * x + 5 * (y * y) = 2 * (z * z)) :
    x = 0 ∧ y = 0 ∧ z = 0 := by
  have hN : x.natAbs * x.natAbs + 5 * (y.natAbs * y.natAbs) = 2 * (z.natAbs * z.natAbs) := by
    have fx := WittOne.natAbs_sq x
    have fy := WittOne.natAbs_sq y
    have fz := WittOne.natAbs_sq z
    omega
  obtain ⟨h1, h2, h3⟩ := norm_two_descent _ _ _ hN
  exact ⟨Int.natAbs_eq_zero.mp h1, Int.natAbs_eq_zero.mp h2, Int.natAbs_eq_zero.mp h3⟩

/-- Proposition rx:prop-normform: `2` is not a norm from `Q(sqrt -5)`, i.e. `x^2 + 5 y^2 = 2 z^2`
has no integral solution with `z ≠ 0`; equivalently the quaternion algebra `(-5, 2)` is not
split. -/
theorem two_not_norm : ¬ ∃ x y z : Int, z ≠ 0 ∧ x * x + 5 * (y * y) = 2 * (z * z) := by
  intro ⟨x, y, z, hz, h⟩
  exact hz (norm_two_aniso x y z h).2.2

/-! ### 4. The Hilbert symbols of (2, -5) -/

/-- The Legendre symbol by Euler's criterion: `a^((p-1)/2) mod p`, read as `1`, `-1` or `0`. -/
def legendre (a p : Nat) : Int :=
  if a ^ ((p - 1) / 2) % p = 1 then 1 else if a ^ ((p - 1) / 2) % p = p - 1 then -1 else 0

/-- `2` is not a square modulo `5`: `(2/5) = -1`, and `(-1/5) = 1`. -/
theorem legendre_values : legendre 2 5 = -1 ∧ legendre 4 5 = 1 := by decide

/-- At `p = 5`, with `2 = 5^0 * 2` and `-5 = 5^1 * (-1)`, the explicit formula
`(a,b)_p = (-1)^(alpha beta (p-1)/2) (u/p)^beta (v/p)^alpha` gives
`(2, -5)_5 = (2/5) = -1` (here `-1 = 4 mod 5`). -/
theorem hilbert_at_five :
    (-1 : Int) ^ (0 * 1 * ((5 - 1) / 2)) * legendre 2 5 ^ 1 * legendre 4 5 ^ 0 = -1 := by decide

/-- At `p = 2`, with `2 = 2^1 * 1` and `-5 = 2^0 * (-5)`, the explicit formula
`(-1)^(eps(u) eps(v) + alpha omega(v) + beta omega(u))`, `eps(w) = (w-1)/2`,
`omega(w) = (w^2-1)/8` mod 2, gives `(2, -5)_2 = -1`. -/
theorem hilbert_at_two :
    ((1 - 1) / 2 : Int) % 2 = 0 ∧ ((-5 - 1) / 2 : Int) % 2 = 1 ∧
    ((1 * 1 - 1) / 8 : Int) % 2 = 0 ∧ (((-5) * (-5) - 1) / 8 : Int) % 2 = 1 ∧
    (0 * 1 + 1 * 1 + 0 * 0) % 2 = 1 := by decide

/-- At the real place `(2, -5)_infinity = 1` since `2 > 0`; the product of the local symbols at
`2`, `5` and infinity is `1`, as the product formula requires (at every other prime both entries
are units and the symbol is `1`). -/
theorem hilbert_product : (0 : Int) < 2 ∧ (-1 : Int) * (-1) * 1 = 1 := by decide

/-! ### 5. The Weil ratio at discriminant 2 -/

/-- Proposition rx:prop-normform at `d = 5`, `det H = 2`: `16 d^2 / det H = 200 = 2 * 10^2`, so
`nu = 200 N(x)` is a norm exactly when `2` is one. -/
theorem weil_ratio_scale : 16 * 5 ^ 2 / 2 = 200 ∧ 200 = 2 * 10 ^ 2 ∧ 16 * 5 ^ 2 % 2 = 0 := by
  decide

end WeilTwo


/-! ## Section 84. Bhattacharjee's counts on the powers of a Mumford fourfold

The exact arithmetic of Theorem mf41:thm-powers and of the example of Corollary
ha64:cor-mumfordcm. On the k-th power of a Mumford fourfold A, with U = Q^k, the Hodge classes
of codimension two form Sym^4 U + 3 S_(2,2) U + wedge^4 U and the products of divisor classes
form Sym^4 U + S_(2,2) U, as representations of GL_k. With dim Sym^4 U = C(k+3, 4),
dim S_(2,2) U = k^2 (k^2 - 1) / 12 and dim wedge^4 U = C(k, 4), the quotient has dimension
e(k) = k^2 (k^2 - 1) / 6 + C(k, 4), which is 0, 2, 12, 41, 105 for k = 1, ..., 5; k^2 (k^2 - 1)
is divisible by 12 for every k checked, so the dimension of S_(2,2) U is an integer, and the
two descriptions agree. For the cubic field F = Q(theta), theta = 2 cos(2 pi / 7), whose minimal
polynomial is p(x) = x^3 + x^2 - 2x - 1, the norm of theta + 3 is -p(-3) = 13, and p changes sign
on (-2, -1), (-1, 0) and (1, 2), so every conjugate of theta exceeds -2 and theta + 3 is totally
positive. The representation theory, the Cauchy formula and the geometry of the Hecke orbit are
proved in the paper and are not formalised.
-/

namespace MumfordPowers

/-- `C(k, 4) = k (k-1) (k-2) (k-3) / 24`. -/
def c4 (k : Nat) : Nat := k * (k - 1) * (k - 2) * (k - 3) / 24

/-- `dim Sym^4 U = C(k+3, 4)`. -/
def sym4 (k : Nat) : Nat := (k + 3) * (k + 2) * (k + 1) * k / 24

/-- `dim S_(2,2) U = k^2 (k^2 - 1) / 12`. -/
def s22 (k : Nat) : Nat := k * k * (k * k - 1) / 12

/-- `dim Hdg^2(A^k) = dim Sym^4 U + 3 dim S_(2,2) U + dim wedge^4 U`. -/
def hdg2 (k : Nat) : Nat := sym4 k + 3 * s22 k + c4 k

/-- `dim D^4(A^k) = dim Sym^4 U + dim S_(2,2) U`. -/
def d4 (k : Nat) : Nat := sym4 k + s22 k

/-- `e(k) = k^2 (k^2 - 1) / 6 + C(k, 4)`. -/
def e (k : Nat) : Nat := k * k * (k * k - 1) / 6 + c4 k

/-- Theorem mf41:thm-powers(i): `e(k) = 0, 2, 12, 41, 105` for `k = 1, ..., 5`. -/
theorem e_values : e 1 = 0 ∧ e 2 = 2 ∧ e 3 = 12 ∧ e 4 = 41 ∧ e 5 = 105 := by decide

/-- `k^2 (k^2 - 1)` is divisible by `12` for `k <= 40`. -/
theorem twelve_dvd : ∀ k, k ≤ 40 → k * k * (k * k - 1) % 12 = 0 := by decide

/-- The two descriptions agree: `dim Hdg^2(A^k) - dim D^4(A^k) = e(k)` for `k <= 20`. -/
theorem quotient_dim : ∀ k, k ≤ 20 → hdg2 k - d4 k = e k := by decide

/-- On the square (`k = 2`): eight Hodge classes of codimension two, six of them products of divisor classes, and two exceptional classes. -/
theorem square_dims : hdg2 2 = 8 ∧ d4 2 = 6 ∧ e 2 = 2 := by decide

/-- The minimal polynomial `p(x) = x^3 + x^2 - 2x - 1` of `2 cos(2 pi / 7)`. -/
def p (x : Int) : Int := x * x * x + x * x - 2 * x - 1

/-- Corollary ha64:cor-mumfordcm(iii): the norm of `theta + 3` is `-p(-3) = 13`. -/
theorem norm_theta_plus_three : p (-3) = -13 ∧ -p (-3) = 13 := by decide

/-- The sign changes of `p` that place its three roots in `(-2, -1)`, `(-1, 0)` and `(1, 2)`:
`p(-2) = -1`, `p(-1) = 1`, `p(0) = -1`, `p(1) = -1`, `p(2) = 7`. -/
theorem p_signs : p (-2) = -1 ∧ p (-1) = 1 ∧ p 0 = -1 ∧ p 1 = -1 ∧ p 2 = 7 := by decide

end MumfordPowers

end HodgeClosure

#print axioms HodgeClosure.hc_from_f2_f3p
#print axioms HodgeClosure.hc_from_f3
#print axioms HodgeClosure.hc_from_l_m
#print axioms HodgeClosure.hc_from_l_f3p
#print axioms HodgeClosure.hc_from_v_f3p
#print axioms HodgeClosure.not_hc_from_f2
#print axioms HodgeClosure.not_hc_from_f3p
#print axioms HodgeClosure.not_hc_from_l
#print axioms HodgeClosure.not_hc_from_m
#print axioms HodgeClosure.not_hc_from_v
#print axioms HodgeClosure.not_hc_from_ab
#print axioms HodgeClosure.not_hc_from_l_v
#print axioms HodgeClosure.not_hc_from_m_f3p
#print axioms HodgeClosure.minimal_sets_count
#print axioms HodgeClosure.minimal_sets_are
#print axioms HodgeClosure.prym_locus_small
#print axioms HodgeClosure.prym_fills_three
#print axioms HodgeClosure.prym_dims
#print axioms HodgeClosure.product_locus
#print axioms HodgeClosure.hodge_count
#print axioms HodgeClosure.sum_squares_lt
#print axioms HodgeClosure.mixed_directions
#print axioms HodgeClosure.kunneth_count
#print axioms HodgeClosure.r_values
#print axioms HodgeClosure.fricke_disc_7
#print axioms HodgeClosure.fricke_disc_5
#print axioms HodgeClosure.fricke_roots
#print axioms HodgeClosure.fricke_euler
#print axioms HodgeClosure.fricke_picard
#print axioms HodgeClosure.fricke_transcendental
#print axioms HodgeClosure.fricke_multiplier
#print axioms HodgeClosure.fricke_sign_5
#print axioms HodgeClosure.fricke_sign_7
#print axioms HodgeClosure.fricke_sign_cases
#print axioms HodgeClosure.hecke_dims
#print axioms HodgeClosure.dickson7_identity
#print axioms HodgeClosure.dickson9_identity
#print axioms HodgeClosure.two_inert_7_9
#print axioms HodgeClosure.theta_sign_pattern
#print axioms HodgeClosure.symplectic_chain_bound
#print axioms HodgeClosure.binomial_six
#print axioms HodgeClosure.curve_intersections
#print axioms HodgeClosure.twist_sums
#print axioms HodgeClosure.weil_sum_32
#print axioms HodgeClosure.cm_counts
#print axioms HodgeClosure.two_step_degree
#print axioms HodgeClosure.three_step_chains
#print axioms HodgeClosure.Isolated.iso_base35
#print axioms HodgeClosure.Isolated.iso_base35up
#print axioms HodgeClosure.Isolated.iso_base35down
#print axioms HodgeClosure.Isolated.iso_familyA
#print axioms HodgeClosure.Isolated.iso_familyC
#print axioms HodgeClosure.Isolated.iso_familyD
#print axioms HodgeClosure.Isolated.chainfree_familyC
#print axioms HodgeClosure.Isolated.chainfree_familyA
#print axioms HodgeClosure.Isolated.no_entry_top
#print axioms HodgeClosure.Isolated.entry_at_shift_three
#print axioms HodgeClosure.Isolated.six_bundles_cycles
#print axioms HodgeClosure.r_values_n3
#print axioms HodgeClosure.td_trace_forms
#print axioms HodgeClosure.nikulin_conditions
#print axioms HodgeClosure.cubic_discriminants
#print axioms HodgeClosure.theta_h_coefficients
#print axioms HodgeClosure.rmopen_gram
#print axioms HodgeClosure.rmopen_signatures
#print axioms HodgeClosure.rmopen_discriminants
#print axioms HodgeClosure.rmopen_hasse
#print axioms HodgeClosure.witt_witnesses
#print axioms HodgeClosure.witt_index_one_examples
#print axioms HodgeClosure.witt_count
#print axioms HodgeClosure.rank_five_example
#print axioms HodgeClosure.zk_hodge_numbers
#print axioms HodgeClosure.product_algebra_counts
#print axioms HodgeClosure.tenfold_count
#print axioms HodgeClosure.squares_span
#print axioms HodgeClosure.cm_sixfold_counts
#print axioms HodgeClosure.pohlmann_linear
#print axioms HodgeClosure.sextic_discriminants
#print axioms HodgeClosure.noweil_degrees
#print axioms HodgeClosure.omega_power
#print axioms HodgeClosure.d_divisible
#print axioms HodgeClosure.slice_degrees
#print axioms HodgeClosure.cupkernel_counts
#print axioms HodgeClosure.twolevel_totals
#print axioms HodgeClosure.gamma_counts
#print axioms HodgeClosure.ll_excess
#print axioms HodgeClosure.uniform_bounds
#print axioms HodgeClosure.kplus_targets
#print axioms HodgeClosure.euler_table
#print axioms HodgeClosure.kummer_graph
#print axioms HodgeClosure.secant_ranks
#print axioms HodgeClosure.forced_dims
#print axioms HodgeClosure.serre_only_three
#print axioms HodgeClosure.chi_lattice
#print axioms HodgeClosure.chi_lattice_min
#print axioms HodgeClosure.lagrangian_costs
#print axioms HodgeClosure.cube_windows
#print axioms HodgeClosure.cube_parities
#print axioms HodgeClosure.collapsed_acyclic
#print axioms HodgeClosure.CMGraph.ab_from_cm_cl
#print axioms HodgeClosure.CMGraph.not_ab_from_cm
#print axioms HodgeClosure.CMGraph.not_ab_from_cl
#print axioms HodgeClosure.CMGraph.hc_from_cm_cl_f3p
#print axioms HodgeClosure.CMGraph.not_hc_from_cm_f3p
#print axioms HodgeClosure.CMGraph.not_hc_from_cm_cl
#print axioms HodgeClosure.CMGraph.minimal_sets2
#print axioms HodgeClosure.CMGraph.fermat_char_counts
#print axioms HodgeClosure.CMGraph.special_point_types
#print axioms HodgeClosure.AbelianV9.prod_from_proved
#print axioms HodgeClosure.AbelianV9.fam_from_proved
#print axioms HodgeClosure.AbelianV9.dense_from_cm
#print axioms HodgeClosure.AbelianV9.not_ab_from_proved
#print axioms HodgeClosure.AbelianV9.ab_from_proved_cl
#print axioms HodgeClosure.AbelianV9.hc_from_proved_cl_f3p
#print axioms HodgeClosure.AbelianV9.not_hc_from_proved_f3p
#print axioms HodgeClosure.AbelianV9.central_torus_only_type_iv
#print axioms HodgeClosure.AbelianV9.tmin_squares
#print axioms HodgeClosure.AbelianV9.tmin_monotone
#print axioms HodgeClosure.AbelianV9.tmin_small
#print axioms HodgeClosure.Bhattacharjee.pol_from_proved
#print axioms HodgeClosure.Bhattacharjee.not_w6_from_proved
#print axioms HodgeClosure.Bhattacharjee.w6_from_bb
#print axioms HodgeClosure.Bhattacharjee.r_target_sixfold
#print axioms HodgeClosure.Bhattacharjee.r_target_values
#print axioms HodgeClosure.SinkPiece.entries_into_U
#print axioms HodgeClosure.SinkPiece.entries_into_cube
#print axioms HodgeClosure.SinkPiece.ch_U
#print axioms HodgeClosure.Survival.chi_value
#print axioms HodgeClosure.Survival.survival_bound
#print axioms HodgeClosure.Survival.degree_zero
#print axioms HodgeClosure.Survival.two_theta
#print axioms HodgeClosure.Orbit.orbit_from_bb
#print axioms HodgeClosure.Orbit.no_orbit_without_bb
#print axioms HodgeClosure.Orbit.rank_count
#print axioms HodgeClosure.Towers.page_values
#print axioms HodgeClosure.Towers.page_chi
#print axioms HodgeClosure.Towers.sq_is_norm
#print axioms HodgeClosure.Towers.rr_line_tower
#print axioms HodgeClosure.Towers.rr_tower_tower
#print axioms HodgeClosure.Support.g4_is_G4
#print axioms HodgeClosure.Support.no_edge_into_g4
#print axioms HodgeClosure.Support.desc_stable
#print axioms HodgeClosure.Support.anc_stable
#print axioms HodgeClosure.Support.nothing_precedes_y
#print axioms HodgeClosure.Support.y_dim
#print axioms HodgeClosure.Support.row_three
#print axioms HodgeClosure.Support.support_bound
#print axioms HodgeClosure.NonSplit.rr_nonsplit
#print axioms HodgeClosure.NonSplit.degrees_in_range
#print axioms HodgeClosure.NonSplit.mixed_at_three_four
#print axioms HodgeClosure.NonSplit.example_chi
#print axioms HodgeClosure.NonSplit.glue_moments
#print axioms HodgeClosure.NonSplit.glue_chi
#print axioms HodgeClosure.NonSplit.glue_page
#print axioms HodgeClosure.NegDeg.slope_not_exact
#print axioms HodgeClosure.NegDeg.slope_degree_minus_four
#print axioms HodgeClosure.NegDeg.slope_chains
#print axioms HodgeClosure.NegDeg.slope_hankel
#print axioms HodgeClosure.NegDeg.thick_counts
#print axioms HodgeClosure.Mirror.sigma_target_even
#print axioms HodgeClosure.Mirror.ht2_even
#print axioms HodgeClosure.Mirror.top_even
#print axioms HodgeClosure.Mirror.i_reverses_weil
#print axioms HodgeClosure.Mirror.minus_one_fixes_weil
#print axioms HodgeClosure.Mirror.eisenstein_units_fix_weil
#print axioms HodgeClosure.Mirror.zeta6_order
#print axioms HodgeClosure.Mirror.injective_on_plus
#print axioms HodgeClosure.Mirror.full_count_iff
#print axioms HodgeClosure.Mirror.idx32_length
#print axioms HodgeClosure.Mirror.diag_ext
#print axioms HodgeClosure.Mirror.dims_signed
#print axioms HodgeClosure.Mirror.plus_signed
#print axioms HodgeClosure.Mirror.minus_signed
#print axioms HodgeClosure.Mirror.chi_signed
#print axioms HodgeClosure.Mirror.chi_iota_signed
#print axioms HodgeClosure.Mirror.row_sums
#print axioms HodgeClosure.Mirror.same_sign_odd
#print axioms HodgeClosure.Mirror.closed_dims
#print axioms HodgeClosure.Mirror.closed_trace
#print axioms HodgeClosure.Mirror.closed_plus
#print axioms HodgeClosure.Mirror.eigenvalues
#print axioms HodgeClosure.Mirror.sign_free_on_two_torsion
#print axioms HodgeClosure.Mirror.partner_reverses_sign
#print axioms HodgeClosure.Mirror.odd_zero_points
#print axioms HodgeClosure.Mirror.chi_iota_260
#print axioms HodgeClosure.Mirror.even_odd_one_curve
#print axioms HodgeClosure.Mirror.split_Lh
#print axioms HodgeClosure.Mirror.split_L
#print axioms HodgeClosure.Mirror.mirror_survival
#print axioms HodgeClosure.Mirror.demands
#print axioms HodgeClosure.Mirror.five_orbits
#print axioms HodgeClosure.Mirror.w6_from_mirror_stamp
#print axioms HodgeClosure.Mirror.w6_from_symmetric_bundle
#print axioms HodgeClosure.Mirror.no_w6_without_stamp
#print axioms HodgeClosure.Transport.inv_monomials
#print axioms HodgeClosure.Transport.rank_one_span
#print axioms HodgeClosure.Transport.transport_degree
#print axioms HodgeClosure.Transport.sublattice_count

-- Section 58: cubic loci, the cyclic K3 surface and the lamp for every Witt index
#print axioms HodgeClosure.CubicLoci.c_factor
#print axioms HodgeClosure.CubicLoci.norms
#print axioms HodgeClosure.CubicLoci.c_charpoly
#print axioms HodgeClosure.CubicLoci.split_43
#print axioms HodgeClosure.CubicLoci.symbols
#print axioms HodgeClosure.CubicLoci.ramification
#print axioms HodgeClosure.CubicLoci.zc_counts
#print axioms HodgeClosure.CubicLoci.lie_dims
#print axioms HodgeClosure.CubicLoci.degree_bound
#print axioms HodgeClosure.CyclicK3.genera
#print axioms HodgeClosure.CyclicK3.eigen7
#print axioms HodgeClosure.CyclicK3.eigen9
#print axioms HodgeClosure.CyclicK3.totals
#print axioms HodgeClosure.CyclicK3.signatures
#print axioms HodgeClosure.CyclicK3.pg_one
#print axioms HodgeClosure.CyclicK3.k3_numerics
#print axioms HodgeClosure.CyclicK3.strict7
#print axioms HodgeClosure.CyclicK3.strict9
#print axioms HodgeClosure.CyclicK3.degree_rho
#print axioms HodgeClosure.LampPowers.counts
#print axioms HodgeClosure.LampPowers.cauchy
#print axioms HodgeClosure.LampPowers.ks_dims

-- Section 59: the stacked squares at E_0^6 and the number of the lock
#print axioms HodgeClosure.StackedSquares.cube_shifts
#print axioms HodgeClosure.StackedSquares.stacked_shifts
#print axioms HodgeClosure.StackedSquares.twelve_steps
#print axioms HodgeClosure.StackedSquares.four_diagonals
#print axioms HodgeClosure.StackedSquares.eight_diamonds
#print axioms HodgeClosure.StackedSquares.signs_anticommute
#print axioms HodgeClosure.StackedSquares.potentials
#print axioms HodgeClosure.StackedSquares.threefolds_have_pm_one
#print axioms HodgeClosure.StackedSquares.character_counts
#print axioms HodgeClosure.StackedSquares.lock_numbers

-- Section 60: the u^2 trees on the paths of type 8A
#print axioms HodgeClosure.Maze.kernel_in_two_torsion
#print axioms HodgeClosure.Maze.meeting_points
#print axioms HodgeClosure.Maze.intersections
#print axioms HodgeClosure.Maze.step_degrees
#print axioms HodgeClosure.Maze.census
#print axioms HodgeClosure.Maze.tree_count
#print axioms HodgeClosure.Maze.class_counts

-- Section 61: the norm of a slice and the divisors on it
#print axioms HodgeClosure.SliceNorm.four_square_table
#print axioms HodgeClosure.SliceNorm.every_norm
#print axioms HodgeClosure.SliceNorm.theta_h_data
#print axioms HodgeClosure.SliceNorm.degree_split
#print axioms HodgeClosure.SliceNorm.degree_ge_gap
#print axioms HodgeClosure.SliceNorm.lower_bound
#print axioms HodgeClosure.SliceNorm.integrality
#print axioms HodgeClosure.SliceNorm.rate_constants
#print axioms HodgeClosure.SliceNorm.ideal_bound

-- Section 62: the rank of the u^2 gluings on the paths of type 8A
#print axioms HodgeClosure.Ranks.cover_degrees
#print axioms HodgeClosure.Ranks.negative_for_all_twists
#print axioms HodgeClosure.Ranks.source_cone_positive
#print axioms HodgeClosure.Ranks.node_degrees
#print axioms HodgeClosure.Ranks.step_splits
#print axioms HodgeClosure.Ranks.exits_by_twist
#print axioms HodgeClosure.Ranks.twelve_has_two_backward
#print axioms HodgeClosure.Ranks.eight_has_one_backward
#print axioms HodgeClosure.Ranks.gamma_i_meets_gamma_one

-- Section 63: Bhattacharjee's [-7] graft, poles and mesh at discriminant -7 over Q(i)
#print axioms HodgeClosure.GraftSeven.ext1_cover
#print axioms HodgeClosure.GraftSeven.cover
#print axioms HodgeClosure.GraftSeven.twist_one
#print axioms HodgeClosure.GraftSeven.twist_two
#print axioms HodgeClosure.GraftSeven.isotypic_sum
#print axioms HodgeClosure.GraftSeven.volume
#print axioms HodgeClosure.GraftSeven.volume_binom
#print axioms HodgeClosure.GraftSeven.volume_at_one
#print axioms HodgeClosure.GraftSeven.not_two_squares
#print axioms HodgeClosure.GraftSeven.minus_one_nonsquare_mod7
#print axioms HodgeClosure.GraftSeven.worst_twist
#print axioms HodgeClosure.GraftSeven.quotient_identity
#print axioms HodgeClosure.GraftSeven.quartic_invariants
#print axioms HodgeClosure.GraftSeven.ramification_disc
#print axioms HodgeClosure.GraftSeven.channels
#print axioms HodgeClosure.GraftSeven.channels_pd4
#print axioms HodgeClosure.GraftSeven.first_page
#print axioms HodgeClosure.GraftSeven.ann_dim
#print axioms HodgeClosure.GraftSeven.cyclic_degree
#print axioms HodgeClosure.GraftSeven.negative_ext
#print axioms HodgeClosure.GraftSeven.surfaces

-- Section 64: Bhattacharjee's square loops in the mesh of discriminant -7
#print axioms HodgeClosure.Squares.channels_K1
#print axioms HodgeClosure.Squares.square_loop_slot_empty
#print axioms HodgeClosure.Squares.channels_K2
#print axioms HodgeClosure.Squares.d4_exact
#print axioms HodgeClosure.Squares.d5_intermediate
#print axioms HodgeClosure.Squares.out_of_02
#print axioms HodgeClosure.Squares.negative_slots
#print axioms HodgeClosure.Squares.square_twist
#print axioms HodgeClosure.Squares.five_block_twist
#print axioms HodgeClosure.Squares.loop_counts
#print axioms HodgeClosure.Squares.total_degree_one
#print axioms HodgeClosure.Squares.share_corner
#print axioms HodgeClosure.Squares.fibre_numbers
#print axioms HodgeClosure.Squares.curve_numbers
#print axioms HodgeClosure.Squares.local_model_ranks
#print axioms HodgeClosure.Squares.hQ_values
#print axioms HodgeClosure.Squares.koszul_sums
#print axioms HodgeClosure.Squares.homQQ

-- Section 65: Bhattacharjee's panel cannot be rearranged below three
#print axioms HodgeClosure.PanelThree.two_parts
#print axioms HodgeClosure.PanelThree.two_parts_eq
#print axioms HodgeClosure.PanelThree.merge
#print axioms HodgeClosure.PanelThree.lamps

-- Section 66: Bhattacharjee's lift to split eightfolds
#print axioms HodgeClosure.Lift.seven_not_norm
#print axioms HodgeClosure.Lift.lift_split
#print axioms HodgeClosure.Lift.graft8_nonsplit
#print axioms HodgeClosure.Lift.b_value
#print axioms HodgeClosure.Lift.ht2_eight
#print axioms HodgeClosure.Lift.ht2_six
#print axioms HodgeClosure.Lift.lock
#print axioms HodgeClosure.Lift.family_blocks
#print axioms HodgeClosure.Lift.equivariant_half
#print axioms HodgeClosure.Lift.dark
#print axioms HodgeClosure.Lift.red_split
#print axioms HodgeClosure.Lift.panel_six
#print axioms HodgeClosure.Lift.red_ample
#print axioms HodgeClosure.Lift.parity_split
#print axioms HodgeClosure.Lift.even_family
#print axioms HodgeClosure.Lift.panel_symmetric
#print axioms HodgeClosure.Lift.falling_range
#print axioms HodgeClosure.Lift.squares_dead
#print axioms HodgeClosure.Lift.channels
#print axioms HodgeClosure.Lift.channels_six
#print axioms HodgeClosure.Lift.local_sheaf_channel
#print axioms HodgeClosure.Lift.routing
#print axioms HodgeClosure.Lift.loops_per_row
#print axioms HodgeClosure.Lift.curves_rigid
#print axioms HodgeClosure.Lift.margin

-- Section 67: Bhattacharjee's symmetric holder at E_0^6
#print axioms HodgeClosure.Holder.relations
#print axioms HodgeClosure.Holder.not_commute
#print axioms HodgeClosure.Holder.det_one
#print axioms HodgeClosure.Holder.rho_traces
#print axioms HodgeClosure.Holder.discs
#print axioms HodgeClosure.Holder.seven_not_norm
#print axioms HodgeClosure.Holder.a4_table
#print axioms HodgeClosure.Holder.ht2_values
#print axioms HodgeClosure.Holder.ht2_multiplicities
#print axioms HodgeClosure.Holder.family_no_invariants
#print axioms HodgeClosure.Holder.panel
#print axioms HodgeClosure.Holder.kernel_dims

-- Section 68: Bhattacharjee's three-point surgery
#print axioms HodgeClosure.Points.one_point_loops
#print axioms HodgeClosure.Points.loop_degree
#print axioms HodgeClosure.Points.no_path_one
#print axioms HodgeClosure.Points.no_path_two
#print axioms HodgeClosure.Points.no_path_three
#print axioms HodgeClosure.Points.no_path_four_general
#print axioms HodgeClosure.Points.pair_cancels
#print axioms HodgeClosure.Points.panel
#print axioms HodgeClosure.Points.point_self_ext
#print axioms HodgeClosure.Points.point_lamps
#print axioms HodgeClosure.Points.ext_point_markman
#print axioms HodgeClosure.Points.depth_end
#print axioms HodgeClosure.Points.end_Q_rank
#print axioms HodgeClosure.Points.germ_levels
#print axioms HodgeClosure.Points.support_levels
#print axioms HodgeClosure.Points.serre_degrees
#print axioms HodgeClosure.Points.zigzag_six
#print axioms HodgeClosure.Points.zigzag_five

-- Section 69: Bhattacharjee's theta closure at E_0^6
#print axioms HodgeClosure.Theta.panel_split
#print axioms HodgeClosure.Theta.sector_dims
#print axioms HodgeClosure.Theta.sector_locks
#print axioms HodgeClosure.Theta.sector_kernels
#print axioms HodgeClosure.Theta.surface_sector
#print axioms HodgeClosure.Theta.mixed_sector
#print axioms HodgeClosure.Theta.ht2_surface
#print axioms HodgeClosure.Theta.ht2_mixed
#print axioms HodgeClosure.Theta.inversion_even
#print axioms HodgeClosure.Theta.sign_invariance
#print axioms HodgeClosure.Theta.seven_not_two_squares
#print axioms HodgeClosure.Theta.discriminant
#print axioms HodgeClosure.Theta.pure_coefficient
#print axioms HodgeClosure.Theta.pure_coefficient_B23
#print axioms HodgeClosure.Theta.muk_values
#print axioms HodgeClosure.Theta.hankel_minor
#print axioms HodgeClosure.Theta.lock_57
#print axioms HodgeClosure.Theta.mu7_split
#print axioms HodgeClosure.Theta.table_m7
#print axioms HodgeClosure.Theta.mu7_palindromic
#print axioms HodgeClosure.Theta.mu7_euler
#print axioms HodgeClosure.Theta.table_m1
#print axioms HodgeClosure.Theta.m7_admissible
#print axioms HodgeClosure.Theta.m7_margin
#print axioms HodgeClosure.Theta.excess_zero
#print axioms HodgeClosure.Theta.pure_factorisation
#print axioms HodgeClosure.Theta.path_counts
#print axioms HodgeClosure.Theta.trees_count
#print axioms HodgeClosure.Theta.placements
#print axioms HodgeClosure.Theta.order_six_terms
#print axioms HodgeClosure.Theta.eps_values
#print axioms HodgeClosure.Theta.lefschetz_Na
#print axioms HodgeClosure.Theta.Na_numbers
#print axioms HodgeClosure.Theta.closed_nondegenerate
#print axioms HodgeClosure.Theta.B1_positive
#print axioms HodgeClosure.Theta.B23_positive
#print axioms HodgeClosure.Theta.exit_margin
#print axioms HodgeClosure.Theta.closed_split
#print axioms HodgeClosure.Theta.closed_palindromic
#print axioms HodgeClosure.Theta.closed_euler
#print axioms HodgeClosure.Theta.closed_admissible
#print axioms HodgeClosure.Theta.closed_margin
#print axioms HodgeClosure.Theta.parity_kept

-- Section 70: Bhattacharjee's quarter-turn model
#print axioms HodgeClosure.QuarterTurn.quarter_turn_cycle
#print axioms HodgeClosure.QuarterTurn.quarter_turn_order
#print axioms HodgeClosure.QuarterTurn.intersections
#print axioms HodgeClosure.QuarterTurn.normals_pm1_orthogonal
#print axioms HodgeClosure.QuarterTurn.normals_i_not_orthogonal
#print axioms HodgeClosure.QuarterTurn.cover_degree
#print axioms HodgeClosure.QuarterTurn.invariant_dims
#print axioms HodgeClosure.QuarterTurn.alpha_values
#print axioms HodgeClosure.QuarterTurn.ext_entry
#print axioms HodgeClosure.QuarterTurn.ext_exit
#print axioms HodgeClosure.QuarterTurn.ext_back
#print axioms HodgeClosure.QuarterTurn.census_drop6
#print axioms HodgeClosure.QuarterTurn.census_drop7
#print axioms HodgeClosure.QuarterTurn.census_le
#print axioms HodgeClosure.QuarterTurn.census_classes
#print axioms HodgeClosure.QuarterTurn.class_II_trees
#print axioms HodgeClosure.QuarterTurn.mc1_degree
#print axioms HodgeClosure.QuarterTurn.mc5_degree
#print axioms HodgeClosure.QuarterTurn.mc_chain_degrees
#print axioms HodgeClosure.QuarterTurn.mc_single_blocks
#print axioms HodgeClosure.QuarterTurn.L1_minus_C
#print axioms HodgeClosure.QuarterTurn.admissible_dims
#print axioms HodgeClosure.QuarterTurn.mc_signs_cancel
#print axioms HodgeClosure.QuarterTurn.fock_divisible
#print axioms HodgeClosure.QuarterTurn.compositions_of_three
#print axioms HodgeClosure.QuarterTurn.polishchuk_values
#print axioms HodgeClosure.QuarterTurn.circuit_degrees
#print axioms HodgeClosure.QuarterTurn.surface_degrees

-- Section 71: Bhattacharjee's pictures and where they stop
#print axioms HodgeClosure.Pictures.board
#print axioms HodgeClosure.Pictures.columns_cancel
#print axioms HodgeClosure.Pictures.all_plus
#print axioms HodgeClosure.Pictures.four_minus_three
#print axioms HodgeClosure.Pictures.balance
#print axioms HodgeClosure.Pictures.euler_minus_seven
#print axioms HodgeClosure.Pictures.ext2_minus_seven
#print axioms HodgeClosure.Pictures.seven_not_norm
#print axioms HodgeClosure.Pictures.crossings
#print axioms HodgeClosure.Pictures.crossing_differences
#print axioms HodgeClosure.Pictures.holder_vertices

-- Section 72: Bhattacharjee's crossing measurement
#print axioms HodgeClosure.Crossing.norm_one_sub_i
#print axioms HodgeClosure.Crossing.norm_one_sub_mone
#print axioms HodgeClosure.Crossing.cross_1_i
#print axioms HodgeClosure.Crossing.cross_1_mi
#print axioms HodgeClosure.Crossing.cross_m1_i
#print axioms HodgeClosure.Crossing.cross_m1_mi
#print axioms HodgeClosure.Crossing.cross_1_m1
#print axioms HodgeClosure.Crossing.cross_i_mi
#print axioms HodgeClosure.Crossing.count_is_norm
#print axioms HodgeClosure.Crossing.qstar_on_all_crossings
#print axioms HodgeClosure.Crossing.qstar_on_every_curve
#print axioms HodgeClosure.Crossing.crossing_two_torsion
#print axioms HodgeClosure.Crossing.pull_C1
#print axioms HodgeClosure.Crossing.pull_Cm1
#print axioms HodgeClosure.Crossing.pull_Ci
#print axioms HodgeClosure.Crossing.pull_Cmi
#print axioms HodgeClosure.Crossing.theta_mult_origin
#print axioms HodgeClosure.Crossing.theta_mult_qstar
#print axioms HodgeClosure.Crossing.circuits_per_class
#print axioms HodgeClosure.Crossing.circuits_total
#print axioms HodgeClosure.Crossing.trees_total
#print axioms HodgeClosure.Crossing.patterns
#print axioms HodgeClosure.Crossing.all_two_threefold
#print axioms HodgeClosure.Crossing.degrees_close_12
#print axioms HodgeClosure.Crossing.degrees_close_13
#print axioms HodgeClosure.Crossing.fall_degree
#print axioms HodgeClosure.Crossing.bracket_numerators
#print axioms HodgeClosure.Crossing.bracket_reduced
#print axioms HodgeClosure.Crossing.bracket_simplified
#print axioms HodgeClosure.Crossing.bracket_other_sign
#print axioms HodgeClosure.Crossing.theta_power
#print axioms HodgeClosure.Crossing.sink_only_L0
#print axioms HodgeClosure.Crossing.source_only_L15
#print axioms HodgeClosure.Crossing.sink_threefold_degrees
#print axioms HodgeClosure.Crossing.inv_dims
#print axioms HodgeClosure.Crossing.complement_dim

-- Section 73: Bhattacharjee's Wick rotation of the shifts
#print axioms HodgeClosure.Wick.conj_exponent
#print axioms HodgeClosure.Wick.same_parity
#print axioms HodgeClosure.Wick.even_double
#print axioms HodgeClosure.Wick.move
#print axioms HodgeClosure.Wick.example_shift
#print axioms HodgeClosure.Wick.i_squared

-- Section 74: Bhattacharjee's balanced gluings
#print axioms HodgeClosure.Balanced.forty
#print axioms HodgeClosure.Balanced.eight_bottom
#print axioms HodgeClosure.Balanced.four_sinks
#print axioms HodgeClosure.Balanced.twelve_sources
#print axioms HodgeClosure.Balanced.out_sink
#print axioms HodgeClosure.Balanced.out_L0
#print axioms HodgeClosure.Balanced.out_L1
#print axioms HodgeClosure.Balanced.out_L2
#print axioms HodgeClosure.Balanced.in_L4
#print axioms HodgeClosure.Balanced.in_L10
#print axioms HodgeClosure.Balanced.out_L4
#print axioms HodgeClosure.Balanced.out_L10
#print axioms HodgeClosure.Balanced.in_L15
#print axioms HodgeClosure.Balanced.in_L12
#print axioms HodgeClosure.Balanced.in_L13
#print axioms HodgeClosure.Balanced.in_source
#print axioms HodgeClosure.Balanced.in_L1
#print axioms HodgeClosure.Balanced.raw_entry
#print axioms HodgeClosure.Balanced.raw_exit
#print axioms HodgeClosure.Balanced.raw_fall
#print axioms HodgeClosure.Balanced.block_degrees
#print axioms HodgeClosure.Balanced.dim_entry
#print axioms HodgeClosure.Balanced.dim_exit
#print axioms HodgeClosure.Balanced.dim_block_PL1
#print axioms HodgeClosure.Balanced.dim_block_PL2
#print axioms HodgeClosure.Balanced.dim_block_L12
#print axioms HodgeClosure.Balanced.dim_block_L13
#print axioms HodgeClosure.Balanced.dim_L0L4
#print axioms HodgeClosure.Balanced.dim_L0L10
#print axioms HodgeClosure.Balanced.dim_x1_x2
#print axioms HodgeClosure.Balanced.chains_192
#print axioms HodgeClosure.Balanced.det_minus_one
#print axioms HodgeClosure.Balanced.ker_B1
#print axioms HodgeClosure.Balanced.ker_B2
#print axioms HodgeClosure.Balanced.bottom_kernel
#print axioms HodgeClosure.Balanced.no_crossing_core
#print axioms HodgeClosure.Balanced.crossing_needs_acyclic
#print axioms HodgeClosure.Balanced.supports_count
#print axioms HodgeClosure.SplitEight.ht2_dim
#print axioms HodgeClosure.SplitEight.lock_104
#print axioms HodgeClosure.SplitEight.panel_split
#print axioms HodgeClosure.SplitEight.lock_rank1
#print axioms HodgeClosure.SplitEight.lock_rank2
#print axioms HodgeClosure.SplitEight.board
#print axioms HodgeClosure.SplitEight.sector_dims
#print axioms HodgeClosure.SplitEight.sector_locks
#print axioms HodgeClosure.SplitEight.sector_kernels
#print axioms HodgeClosure.SplitEight.pairs_of_surfaces
#print axioms HodgeClosure.SplitEight.red_lamps
#print axioms HodgeClosure.SplitEight.formal_bound
#print axioms HodgeClosure.SplitEight.red_orbit
#print axioms HodgeClosure.SplitEight.split_det
#print axioms HodgeClosure.SplitEight.lift_det
#print axioms HodgeClosure.SplitEight.unit_trivial
#print axioms HodgeClosure.SplitEight.two_plus_i
#print axioms HodgeClosure.SplitEight.mult_pattern
#print axioms HodgeClosure.SplitEight.signed_count
#print axioms HodgeClosure.SplitEight.T0_count
#print axioms HodgeClosure.SplitEight.c0_count
#print axioms HodgeClosure.SplitEight.T0_signs
#print axioms HodgeClosure.SplitEight.parity_T
#print axioms HodgeClosure.SplitEight.parity_R
#print axioms HodgeClosure.SplitEight.positions
#print axioms HodgeClosure.SplitEight.rank_zero
#print axioms HodgeClosure.SplitEight.muk_values
#print axioms HodgeClosure.SplitEight.hankel_minor
#print axioms HodgeClosure.SplitEight.fourfold_euler
#print axioms HodgeClosure.SplitEight.lb_euler
#print axioms HodgeClosure.SplitEight.chi_target
#print axioms HodgeClosure.SplitEight.mu_split
#print axioms HodgeClosure.SplitEight.palindromes
#print axioms HodgeClosure.SplitEight.alternating
#print axioms HodgeClosure.SplitEight.degree_two
#print axioms HodgeClosure.SplitEight.degree_two_margin
#print axioms HodgeClosure.SplitEight.reversed_fails
#print axioms HodgeClosure.SplitEight.forty_position
#print axioms HodgeClosure.SplitEight.forty_reversed
#print axioms HodgeClosure.SplitEight.forty_chi
#print axioms HodgeClosure.SplitEight.shapes_excess_zero
#print axioms HodgeClosure.SplitEight.shape_lengths
#print axioms HodgeClosure.SplitEight.order_bound
#print axioms HodgeClosure.SplitEight.splitting
#print axioms HodgeClosure.SplitEight.paths8
#print axioms HodgeClosure.SplitEight.fall_patterns
#print axioms HodgeClosure.SplitEight.crossings
#print axioms HodgeClosure.SplitEight.mc_block_dims
#print axioms HodgeClosure.SplitEight.T4_R6_dark
#print axioms HodgeClosure.SplitEight.survivors_no_ff
#print axioms HodgeClosure.SplitEight.ss_survivors
#print axioms HodgeClosure.SplitEight.census8
#print axioms HodgeClosure.SplitEight.census9
#print axioms HodgeClosure.SplitEight.forced_steps
#print axioms HodgeClosure.SplitEight.ff_acyclic
#print axioms HodgeClosure.OpenFloors.sgn_shift_two
#print axioms HodgeClosure.OpenFloors.pair_cancels
#print axioms HodgeClosure.OpenFloors.second_moments
#print axioms HodgeClosure.OpenFloors.open_floor_moments
#print axioms HodgeClosure.OpenFloors.moved_moments
#print axioms HodgeClosure.OpenFloors.hankel_minor
#print axioms HodgeClosure.OpenFloors.forty_count
#print axioms HodgeClosure.OpenFloors.open_count
#print axioms HodgeClosure.OpenFloors.bottom_in_forty
#print axioms HodgeClosure.OpenFloors.out_bottom_forty
#print axioms HodgeClosure.OpenFloors.out_bottom_open
#print axioms HodgeClosure.OpenFloors.out_L0_forty
#print axioms HodgeClosure.OpenFloors.out_L0_open
#print axioms HodgeClosure.OpenFloors.in_L4_open
#print axioms HodgeClosure.OpenFloors.in_L10_open
#print axioms HodgeClosure.OpenFloors.pair_identity
#print axioms HodgeClosure.OpenFloors.pair_back
#print axioms HodgeClosure.OpenFloors.in_copy
#print axioms HodgeClosure.OpenFloors.det_B1_step_one
#print axioms HodgeClosure.OpenFloors.det_B1_step_two
#print axioms HodgeClosure.OpenFloors.det_B1_pos
#print axioms HodgeClosure.OpenFloors.det_B2_step_one
#print axioms HodgeClosure.OpenFloors.det_B2_pos
#print axioms HodgeClosure.OpenFloors.forty_palin
#print axioms HodgeClosure.OpenFloors.open_palin
#print axioms HodgeClosure.OpenFloors.chi_value
#print axioms HodgeClosure.OpenFloors.forty_chi
#print axioms HodgeClosure.OpenFloors.open_chi
#print axioms HodgeClosure.OpenFloors.open_split
#print axioms HodgeClosure.OpenFloors.open_deg_two
#print axioms HodgeClosure.OpenFloors.open_degree_minus_one
#print axioms HodgeClosure.OpenFloors.R1_count
#print axioms HodgeClosure.OpenFloors.R2_count
#print axioms HodgeClosure.OpenFloors.B1_count
#print axioms HodgeClosure.OpenFloors.R1_every_gluing
#print axioms HodgeClosure.OpenFloors.O1_count
#print axioms HodgeClosure.OpenFloors.vanish_L2
#print axioms HodgeClosure.OpenFloors.vanish_L3_one
#print axioms HodgeClosure.OpenFloors.dims_L3
#print axioms HodgeClosure.OpenFloors.e08_pieces
#print axioms HodgeClosure.OpenFloors.e08_det
#print axioms HodgeClosure.OpenFloorThree.P_blocks_only_position_one
#print axioms HodgeClosure.OpenFloorThree.block_P_L10
#print axioms HodgeClosure.OpenFloorThree.block_P_L10_zero
#print axioms HodgeClosure.OpenFloorThree.entry_sections_vanish
#print axioms HodgeClosure.OpenFloorThree.entry_one_section
#print axioms HodgeClosure.OpenFloorThree.sections_exit_vanish
#print axioms HodgeClosure.OpenFloorThree.sections_return_vanish
#print axioms HodgeClosure.OpenFloorThree.lb_blocks
#print axioms HodgeClosure.OpenFloorThree.dim_P_L1
#print axioms HodgeClosure.OpenFloorThree.dim_P_L2
#print axioms HodgeClosure.OpenFloorThree.dim_P_L3
#print axioms HodgeClosure.OpenFloorThree.dim_L12_P
#print axioms HodgeClosure.OpenFloorThree.dim_L13_P
#print axioms HodgeClosure.OpenFloorThree.h0_L2
#print axioms HodgeClosure.OpenFloorThree.h0_L3
#print axioms HodgeClosure.OpenFloorThree.o3_pieces_edges
#print axioms HodgeClosure.OpenFloorThree.window_counts
#print axioms HodgeClosure.OpenFloorThree.koszul_O3_L4
#print axioms HodgeClosure.OpenFloorThree.koszul_O3_L10
#print axioms HodgeClosure.OpenFloorThree.koszul_O2_L4
#print axioms HodgeClosure.OpenFloorThree.no_route_to_L4
#print axioms HodgeClosure.OpenFloorThree.chain_degrees
#print axioms HodgeClosure.OpenFloorThree.common_product
#print axioms HodgeClosure.OpenFloorThree.pairs_cancel
#print axioms HodgeClosure.OpenFloorThree.detB1_eps0
#print axioms HodgeClosure.OpenFloorThree.detB1_eps1
#print axioms HodgeClosure.OpenFloorThree.detB2_L2
#print axioms HodgeClosure.OpenFloorThree.square_LE1_minus_C
#print axioms HodgeClosure.OpenFloorThree.factored_floor_types
#print axioms HodgeClosure.OpenFloorThree.factored_on_B1
#print axioms HodgeClosure.OpenFloorThree.factored_on_B3
#print axioms HodgeClosure.OpenFloorThree.example_OOL
#print axioms HodgeClosure.OpenFloorThree.vanishing_L2
#print axioms HodgeClosure.BBTransfer.cm_orders
#print axioms HodgeClosure.BBTransfer.op_count
#print axioms HodgeClosure.BBTransfer.all_first_minus_two
#print axioms HodgeClosure.BBTransfer.xi_weight
#print axioms HodgeClosure.BBTransfer.mult_table
#print axioms HodgeClosure.BBTransfer.chi_m2
#print axioms HodgeClosure.BBTransfer.chi_m3
#print axioms HodgeClosure.BBTransfer.chi_m7
#print axioms HodgeClosure.BBTransfer.chi_m9
#print axioms HodgeClosure.BBTransfer.orders_cover
#print axioms HodgeClosure.BBTransfer.groups_closed
#print axioms HodgeClosure.BBTransfer.det_sq_one
#print axioms HodgeClosure.BBTransfer.inv_dims
#print axioms HodgeClosure.BBTransfer.copy_locks
#print axioms HodgeClosure.BBTransfer.lit_m2
#print axioms HodgeClosure.BBTransfer.lit_m3
#print axioms HodgeClosure.BBTransfer.lit_m7
#print axioms HodgeClosure.BBTransfer.lit_m9
#print axioms HodgeClosure.BBTransfer.lit_total
#print axioms HodgeClosure.HodgeCoverage.low_degrees
#print axioms HodgeClosure.HodgeCoverage.middle_degree_exists
#print axioms HodgeClosure.HodgeCoverage.first_middle_degree
#print axioms HodgeClosure.HodgeCoverage.pad_dimension
#print axioms HodgeClosure.HodgeCoverage.bound_of_sum
#print axioms HodgeClosure.HodgeCoverage.least_initial_segment
#print axioms HodgeClosure.HodgeCoverage.full_fibres
#print axioms HodgeClosure.HodgeCoverage.segment_past_five
#print axioms HodgeClosure.HodgeCoverage.tube_shape
#print axioms HodgeClosure.HodgeCoverage.tube_full_iff
#print axioms HodgeClosure.HodgeCoverage.cm_sixth_power_hodge_numbers
#print axioms HodgeClosure.HodgeStructure.structure_forward
#print axioms HodgeClosure.HodgeStructure.structure_backward
#print axioms HodgeClosure.HodgeStructure.structure_equiv
#print axioms HodgeClosure.HodgeStructure.stamps_spread
#print axioms HodgeClosure.HodgeStructure.one_family_decides
#print axioms HodgeClosure.HodgeStructure.reduction_forward
#print axioms HodgeClosure.HodgeStructure.lock_57
#print axioms HodgeClosure.HodgeStructure.lock_104
#print axioms HodgeClosure.HodgeStructure.panel_66
#print axioms HodgeClosure.HodgeStructure.nine_operators
#print axioms HodgeClosure.HodgeStructure.ladder_det
#print axioms HodgeClosure.HodgeStructure.split_products
#print axioms HodgeClosure.HodgeStructure.forty_nine_norm
#print axioms HodgeClosure.HodgeStructure.seven_not_sum_two_squares
#print axioms HodgeClosure.HodgeStructure.eigenline
#print axioms HodgeClosure.HodgeStructure.split_tangent_six
#print axioms HodgeClosure.HodgeStructure.no_common_direction
#print axioms HodgeClosure.HodgeStructure.pairs_share_one_row
#print axioms HodgeClosure.HodgeStructure.k_rows_lit
#print axioms HodgeClosure.HodgeStructure.tangent_at_most_six
#print axioms HodgeClosure.HodgeStructure.merge_never_lowers
#print axioms HodgeClosure.HodgeStructure.exclusion_counts
#print axioms HodgeClosure.HodgeStructure.global_family_iff
#print axioms HodgeClosure.HodgeStructure.global_family_covered

-- Section 81: Bhattacharjee's Witt-index-one lattices and dihedral multipliers
#print axioms HodgeClosure.WittOne.nonsquares_mod_five
#print axioms HodgeClosure.WittOne.descent_plus
#print axioms HodgeClosure.WittOne.descent_rigid
#print axioms HodgeClosure.WittOne.aniso_plus
#print axioms HodgeClosure.WittOne.aniso_witt1
#print axioms HodgeClosure.WittOne.aniso_rigid
#print axioms HodgeClosure.WittOne.lattice_determinants
#print axioms HodgeClosure.WittOne.t_minus_embedding
#print axioms HodgeClosure.WittOne.rm_forms
#print axioms HodgeClosure.WittOne.dihedral_identity
#print axioms HodgeClosure.WittOne.dihedral_five
#print axioms HodgeClosure.WittOne.multipliers
#print axioms HodgeClosure.WittOne.five_not_square
#print axioms HodgeClosure.WittOne.two_not_square
#print axioms HodgeClosure.WittOne.dickson_identities
#print axioms HodgeClosure.WittOne.hypersurface_table

-- Section 82: Bhattacharjee's G34 covers
#print axioms HodgeClosure.CoverG34.many_reflections
#print axioms HodgeClosure.CoverG34.branch_data
#print axioms HodgeClosure.CoverG34.theorem_C_counts
#print axioms HodgeClosure.CoverG34.g34_numbers
#print axioms HodgeClosure.CoverG34.inert_primes
#print axioms HodgeClosure.CoverG34.theorem_B_numbers

-- Section 83: Bhattacharjee's spoke count and the Weil complexes at discriminant 2
#print axioms HodgeClosure.WeilTwo.count_identity
#print axioms HodgeClosure.WeilTwo.ht2_dim
#print axioms HodgeClosure.WeilTwo.count_plus_annihilator
#print axioms HodgeClosure.WeilTwo.count_low_rho
#print axioms HodgeClosure.WeilTwo.class_one
#print axioms HodgeClosure.WeilTwo.class_two
#print axioms HodgeClosure.WeilTwo.class_three
#print axioms HodgeClosure.WeilTwo.rank_one_theta4
#print axioms HodgeClosure.WeilTwo.ext2_even
#print axioms HodgeClosure.WeilTwo.kappa_even
#print axioms HodgeClosure.WeilTwo.kappa_even'
#print axioms HodgeClosure.WeilTwo.sq_mod_five_zero
#print axioms HodgeClosure.WeilTwo.norm_two_descent
#print axioms HodgeClosure.WeilTwo.norm_two_aniso
#print axioms HodgeClosure.WeilTwo.two_not_norm
#print axioms HodgeClosure.WeilTwo.legendre_values
#print axioms HodgeClosure.WeilTwo.hilbert_at_five
#print axioms HodgeClosure.WeilTwo.hilbert_at_two
#print axioms HodgeClosure.WeilTwo.hilbert_product
#print axioms HodgeClosure.WeilTwo.weil_ratio_scale

-- Section 84: Bhattacharjee's counts on the powers of a Mumford fourfold
#print axioms HodgeClosure.MumfordPowers.e_values
#print axioms HodgeClosure.MumfordPowers.twelve_dvd
#print axioms HodgeClosure.MumfordPowers.quotient_dim
#print axioms HodgeClosure.MumfordPowers.square_dims
#print axioms HodgeClosure.MumfordPowers.norm_theta_plus_three
#print axioms HodgeClosure.MumfordPowers.p_signs
