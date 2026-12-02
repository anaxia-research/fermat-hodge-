# Checks for Appendix C: discriminants of Galois covers and supplier lattices

These programs recompute the finite inputs of Lemma `lem:sev-local` and Proposition
`prop:sev-g32` of the paper (Appendix C, Section "Other branch data"), and the checks
that validate them. Everything in `covers/` is Python 3 with `numpy`; arithmetic in the
imaginary quadratic field K = Q(sqrt(-D)) is exact (`fractions.Fraction`). The supplier
lattice in `covers/gap/` uses GAP through `libgap`.

## What is computed

For a finite complex reflection group G over K, its natural representation sigma and a
branch datum (g_1, ..., g_r), g_1 ... g_r = 1, the Weil factor A_sigma(C) of the G-cover
C of the projective line has H^1 equal to the parabolic cohomology of the local system of
sigma. `parabolic.py` computes its Hermitian form h = theta * S exactly from the monodromy
tuple, with the formula for S quoted in Section "The Hermitian form, dominance and
spreading" of Appendix C, and returns the dimension, the signature and det h; the class of
det h in Q^x / N(K^x) is the discriminant.

| file | purpose |
|---|---|
| `covers/qfield.py` | exact arithmetic in K = Q(sqrt(-D)), matrices, ranks, kernels |
| `covers/parabolic.py` | the Hermitian form on parabolic cohomology; Hilbert symbols and norm classes |
| `covers/rgroups.py` | G24, G25, G26, G32, G33, G34 and the twisted Weyl groups W . mu_4, W . mu_6, by roots and exact reflections |
| `covers/hurwitz.py` | random Hurwitz data with product one (reflections decomposed greedily), Hodge numbers by ages, the discriminant of each cover |
| `covers/search.py` | driver: `python3 search.py <group> <seed> <count> <spec>` |
| `covers/localdisc.py` | Smith forms over O_K and the torsion lengths l_p(g) of Lemma `lem:sev-local` |
| `covers/local_parity.py` | compares v_p(det h) with the sum of the l_p(g_j) on sampled covers |
| `covers/validate_cyclic.py` | Prop. `prop:cycliccovers`(ii) on all 33 cyclic data of order six with eight points |
| `covers/validate_severn.py` | Severn's datum for W(E8) . mu_4: class [-3], both conjugate data, and the local check at 3 |
| `covers/export_gap.py` | writes the G32 generators and one datum in GAP syntax (`gap/g32_datum.g`) |
| `covers/gap/suppliers.g` | the supplier lattice of Appendix C for a datum: Schoen and product suppliers, e_sigma in L |
| `covers/gap/run_sup_a.g`, `run_sup_b.g` | the two runs of Proposition `prop:sev-g32`(iii); their output is in `sup_g32_with_step.log` and `sup_g32_without_step.log` |
| `covers/gap/rungap.py` | runs a GAP file through `libgap` (package `passagemath-gap`) |

## How to run

```
cd checks/covers
python3 validate_cyclic.py                    # 33 of 33 agree, about 1 s
python3 validate_severn.py 1 2                # class -3 for Severn's datum and its conjugate, about 1 min
python3 search.py G32 1 4 "refl:1/3:5;refl:2/3:6;elt:0,1/3,1/2,1/2"
                                              # signature (3,3), class -2, NONSPLIT; about 1 s per cover
python3 local_parity.py 3 3                   # both sides of the local formula agree
python3 export_gap.py 1 gap/g32_datum.g       # the datum used below (already in the folder)
cd gap
python3 rungap.py run_sup_a.g                 # writes sup_g32_with_step.log, about 5 min
python3 rungap.py run_sup_b.g                 # writes sup_g32_without_step.log, about 5 min
```

`rungap.py` needs `libgap`, for instance from `pip install passagemath-gap` in a virtual
environment (it imports `sage.all__sagemath_gap`).

## Results (December 2026)

- Validation: `parabolic.py` reproduces Prop. `prop:cycliccovers`(ii) on all 33 cyclic data
  of order six with eight branch points and Hodge numbers (3,3), and the class [-3] of
  Severn's datum (both conjugate data).
- G25 (60 covers, 12 reflections) and G26 (48 covers, 12 reflections of both orders): split.
- G32 with five reflections of eigenvalue w, six of eigenvalue w^2 and one element g_0 with
  eigenvalues (1, w, -1, -1): every sampled cover has signature (3,3) and
  det h = -3^6 2^(-a) with a odd, so the class is [-2], non-split over Q(sqrt(-3)). The
  Hurwitz space has dimension nine.
- Local formula: l_2(g_0) = 1 (Smith form (1, 1, 2) of 1 - g_0 up to units), l_2 = 0 on the
  reflections, l_5 = 0 on all branch points; l_3(i x_2) = 1 for Severn's datum. Both sides
  agree on every sampled cover of G26, G32 and W(E8) . mu_4.
- Supplier lattice for the G32 datum: 519 classes of subgroups, 44 pairs and 4 quaternionic
  characters with m_tau > 0, so X*(T) = Z^44 + (Z/2)^4; the identity
  h_chi = sum_tau <tau|H', chi> m_tau holds for every pair (H', chi).
  With Severn's step (run a), e_sigma is an integral combination of Schoen suppliers alone.
  Without the suppliers whose exponents all equal m/2 with 4 | m (run b), e_sigma is an
  integral combination of Schoen and product suppliers.
- Not decided here: the rank of the codifferential at one cover (Proposition C.7 of the
  paper needs rank nine), which would extend the result from the G32 family to every Weil
  sixfold for Q(sqrt(-3)) of discriminant [-2].
