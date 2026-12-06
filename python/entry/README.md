# The third surface factor of one term and the block (3,0,3) (Propositions H.66, H.67, H.69, Remark H.68)

The term p(h₃(x₁ h₁(x₂ h₁(x₃ h₂(x₄ h₂(x₅ h₃(x₆x₇)))))) x₈) of the block (3,0,3) on the path
P → L⁰ → L¹ → L⁴ → L¹² → L¹⁵ → R → Q → P with ζ = (1,1,1), (i,i,1), (1,1,−1), k = −1, k′ = 18, based at P with p_ε.
On B₃ the curves are Γ(1), Γ(1), Γ(−1) and every bundle is diagonal in ξ, so every edge complex is a tensor product
of one-dimensional complexes on E₀ (degenerate factors included). The constructions are Deep Bhattacharjee's.

| Program | What it does |
|---|---|
| `zak1d.py` | One-dimensional Zak profiles; exact Gaussian products; closed-form homotopies h = D⁺ for degrees d > 0 and d < 0; holomorphic multiplication tables; translations |
| `test_zak1d.py` | Checks: tables and products against pointwise values, D h F = F − pF, the mean formula, translations against `../twocurve/deck.py` |
| `b3factor.py` | The factor end to end: `python3 b3factor.py` (staircase ϑ_L¹⁵, result zero) and `python3 b3factor.py odd` (ϑ_L¹³ s_P s_Q, writes `B3_factor_odd.json`); deck invariance of the line values |
| `check_equiv.py` | Deck equivariance of the cover tensor (run after `b3factor.py odd`) |
| `b3general.py` | The factor on B₃ for all four curves of R, with both Künneth orders (`RLIST=1,-1,i,-i python3 b3general.py`): Proposition H.69(iii) |
| `b12factor.py` | The factors c₁, c₂ on B₁ and B₂ of the term (Γ_P = Γ_Q = Γ(1), Γ_R = Γ(i)); `STAIR=random|even|odd` for other staircases: Proposition H.69(ii) |
| `heisen.py` | Heisenberg staircases for the 96 trees; orders and leading coefficients along the pencil (`R1=-1 RB="-1,1j,(-0-1j)" python3 heisen.py`): Proposition H.70 |
| `c1test.py` | The factor on B₁ for Γ_P = Γ(−1) with random and translated staircases (`python3 c1test.py -1`) |
| `reflection.py` | The reflection rule: parities of the class spaces, the split 120 + 105 of H⁰(L¹⁵), rank 0 on the even part and 28 on the odd part |
| `reshuffle.py` | The Bhattacharjee reshuffle: the exchange of B₂ and B₃ matches the 384 configurations of the blocks (3,0,3) and (3,3,0) with p′ at the root (run `PROJ=prime python3 corner_trees.py P 101` and `P 110` in `../block` first): Proposition H.72 |
| `irotation.py` | The generator of μ₄ on theta functions of degree d of E₀: the inverse discrete Fourier transform, multiplicative, with the closed-form character multiplicities; characters of the class spaces (run after `b3factor.py`): Remark H.73 |

Requirements: NumPy, SciPy and the modules of `../twocurve/`. Run order: `b3factor.py odd`, `check_equiv.py`, `reflection.py`.
