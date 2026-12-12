import HodgeClosure
import Lean

/-!
# Axiom audit

`lake env lean Axioms.lean` checks every theorem whose name lies in the
`HodgeClosure` namespace, including private and auxiliary ones. It fails if any of
them depends on an axiom other than `propext`, `Classical.choice` and
`Quot.sound`; this also excludes `sorryAx` and `Lean.ofReduceBool`. It then
prints the axioms of the main results individually.
-/

open Lean Elab Command

/-- Collect every theorem in the `HodgeClosure` namespace and check its axioms. -/
elab "#audit_hodge_closure" : command => do
  let env ← getEnv
  let standard : Array Name := #[``propext, ``Classical.choice, ``Quot.sound]
  let names := env.constants.fold (init := (#[] : Array Name)) fun acc n info =>
    match info with
    | .thmInfo _ => if (`HodgeClosure).isPrefixOf (privateToUserName n) then acc.push n else acc
    | _ => acc
  if names.isEmpty then
    throwError "no theorem in the HodgeClosure namespace"
  let mut bad : Array MessageData := #[]
  for n in names do
    let axs ← collectAxioms n
    let extra := axs.filter (fun a => !standard.contains a)
    unless extra.isEmpty do
      bad := bad.push m!"{n}: {extra}"
  unless bad.isEmpty do
    throwError m!"theorems with non-standard axioms:\n{MessageData.joinSep bad.toList "\n"}"
  logInfo m!"{names.size} theorems in the HodgeClosure namespace checked: each depends at most on propext, Classical.choice and Quot.sound."

#audit_hodge_closure

/-! ## Main results -/

-- Section 1: the closure graph and its minimal sets
#print axioms HodgeClosure.hc_from_f2_f3p
#print axioms HodgeClosure.hc_from_f3
#print axioms HodgeClosure.hc_from_l_m
#print axioms HodgeClosure.hc_from_l_f3p
#print axioms HodgeClosure.hc_from_v_f3p
#print axioms HodgeClosure.minimal_sets_are
-- Sections 3 and 4: Fricke and Dickson families
#print axioms HodgeClosure.fricke_picard
#print axioms HodgeClosure.fricke_sign_cases
#print axioms HodgeClosure.dickson7_identity
#print axioms HodgeClosure.dickson9_identity
-- Sections 5 and 6: the point E_0^6
#print axioms HodgeClosure.weil_sum_32
#print axioms HodgeClosure.three_step_chains
#print axioms HodgeClosure.Isolated.iso_base35
-- Section 8: Floccari's theorem, Weil sixfolds and the link
#print axioms HodgeClosure.witt_count
#print axioms HodgeClosure.zk_hodge_numbers
#print axioms HodgeClosure.sextic_discriminants
-- Section 9: E_0^8 and the gamma link
#print axioms HodgeClosure.omega_power
#print axioms HodgeClosure.gamma_counts
-- Section 10: Markman's route on eightfolds
#print axioms HodgeClosure.secant_ranks
#print axioms HodgeClosure.serre_only_three
-- Section 11: the CM theorem in the closure graph
#print axioms HodgeClosure.CMGraph.ab_from_cm_cl
#print axioms HodgeClosure.CMGraph.minimal_sets2
-- Sections 12 to 20: abelian varieties and the Bhattacharjee route
#print axioms HodgeClosure.AbelianV9.dense_from_cm
#print axioms HodgeClosure.AbelianV9.prod_from_proved
#print axioms HodgeClosure.Bhattacharjee.w6_from_bb
#print axioms HodgeClosure.Survival.survival_bound
#print axioms HodgeClosure.Orbit.orbit_from_bb
#print axioms HodgeClosure.Towers.rr_tower_tower
#print axioms HodgeClosure.Support.support_bound
#print axioms HodgeClosure.NonSplit.rr_nonsplit
#print axioms HodgeClosure.NegDeg.slope_not_exact
-- Section 21: Bhattacharjee mirror stamps
#print axioms HodgeClosure.Mirror.dims_signed
#print axioms HodgeClosure.Mirror.plus_signed
#print axioms HodgeClosure.Mirror.minus_signed
#print axioms HodgeClosure.Mirror.chi_iota_signed
#print axioms HodgeClosure.Mirror.row_sums
#print axioms HodgeClosure.Mirror.closed_dims
#print axioms HodgeClosure.Mirror.closed_trace
#print axioms HodgeClosure.Mirror.eigenvalues
#print axioms HodgeClosure.Mirror.i_reverses_weil
#print axioms HodgeClosure.Mirror.mirror_survival
#print axioms HodgeClosure.Mirror.w6_from_mirror_stamp
#print axioms HodgeClosure.Mirror.no_w6_without_stamp
#print axioms HodgeClosure.Consequences.from_ab
#print axioms HodgeClosure.Consequences.from_f3p
#print axioms HodgeClosure.Consequences.from_both
#print axioms HodgeClosure.Consequences.ab_alone
#print axioms HodgeClosure.Consequences.minimal_lefD
#print axioms HodgeClosure.Cancellation.iorbit_signs
#print axioms HodgeClosure.Cancellation.no_short_line_path
#print axioms HodgeClosure.Cancellation.six_four
#print axioms HodgeClosure.Cancellation.word_counts
#print axioms HodgeClosure.Cancellation.alln_table
#print axioms HodgeClosure.Cancellation.eisenstein_chi
#print axioms HodgeClosure.Consequences.from_ab_hilb_kummer
#print axioms HodgeClosure.Product.factor_matches_kappa
#print axioms HodgeClosure.Product.pure_vanish_principal
#print axioms HodgeClosure.Product.mixed_nonzero
#print axioms HodgeClosure.Product.level_rule
#print axioms HodgeClosure.Staircase.all31_pass
#print axioms HodgeClosure.Staircase.a8_stairs
#print axioms HodgeClosure.Staircase.segment_count
#print axioms HodgeClosure.StairCycle.example_cycle
#print axioms HodgeClosure.StairCycle.placement
#print axioms HodgeClosure.Ladder.chi_values
#print axioms HodgeClosure.Ladder.hom_bound
#print axioms HodgeClosure.Ladder.simple_bound
#print axioms HodgeClosure.Ladder.never_twelve
#print axioms HodgeClosure.Ladder.sixth_powers
#print axioms HodgeClosure.OneTwist.passage
#print axioms HodgeClosure.OneTwist.shifts
#print axioms HodgeClosure.OneTwist.ten
#print axioms HodgeClosure.OneTwist.stairs_five
#print axioms HodgeClosure.OneTwist.threefolds
#print axioms HodgeClosure.TwoTwist.products
#print axioms HodgeClosure.TwoTwist.T0_split
#print axioms HodgeClosure.TwoTwist.T0_counts
#print axioms HodgeClosure.TwoTwist.falling_degrees
#print axioms HodgeClosure.TwoTwist.stairs_four
#print axioms HodgeClosure.Reciprocal.palindromic
#print axioms HodgeClosure.Reciprocal.split_palindromic
#print axioms HodgeClosure.Reciprocal.double_transposition
#print axioms HodgeClosure.Reciprocal.hprod
#print axioms HodgeClosure.Reciprocal.norms
#print axioms HodgeClosure.TwoTwist.mc_signs
#print axioms HodgeClosure.Reciprocal.bhattacharjee_reciprocal_mirror
#print axioms HodgeClosure.Reciprocal.clifford_examples
#print axioms HodgeClosure.Reciprocal.target_counts
#print axioms HodgeClosure.Reciprocal.landau_identities
#print axioms HodgeClosure.Reciprocal.surface_counts
#print axioms HodgeClosure.Reciprocal.assembly_counts
#print axioms HodgeClosure.OneTerm.trees_count
#print axioms HodgeClosure.OneTerm.single
#print axioms HodgeClosure.OneTerm.characters
#print axioms HodgeClosure.OneTerm.count
#print axioms HodgeClosure.SurfaceFactor.cover_dims
#print axioms HodgeClosure.SurfaceFactor.deck_constants
#print axioms HodgeClosure.ShortPaths.path_degrees
#print axioms HodgeClosure.ShortPaths.root_split
#print axioms HodgeClosure.LampMust.lamp_counts
#print axioms HodgeClosure.RootCorners.corner_table
#print axioms HodgeClosure.RealStructure.forms
#print axioms HodgeClosure.RealStructure.sigma_preserves
#print axioms HodgeClosure.GlobalMatrix.serre_surface
#print axioms HodgeClosure.GlobalMatrix.blocks
#print axioms HodgeClosure.GlobalMatrix.chunks_partition
#print axioms HodgeClosure.GlobalMatrix.no_negative_degree
#print axioms HodgeClosure.GlobalMatrix.unglued_dims_0_6
#print axioms HodgeClosure.GlobalMatrix.scaled
#print axioms HodgeClosure.PairsCurves.phi_orbit
#print axioms HodgeClosure.PairsCurves.intersections
#print axioms HodgeClosure.PairsCurves.euler_terms
#print axioms HodgeClosure.PairsCurves.sizes_stamp
#print axioms HodgeClosure.PairsCurves.descent_dims
#print axioms HodgeClosure.PairsCurves.characteristic
#print axioms HodgeClosure.Innermost.degrees
#print axioms HodgeClosure.Innermost.stamp_sizes
#print axioms HodgeClosure.Innermost.model_sizes
#print axioms HodgeClosure.Frequencies.dimensions
#print axioms HodgeClosure.Frequencies.exits_complete
#print axioms HodgeClosure.Frequencies.entry_one_incomplete
#print axioms HodgeClosure.Frequencies.falls_odd
#print axioms HodgeClosure.Magic.specialisations
#print axioms HodgeClosure.Magic.at_i
#print axioms HodgeClosure.Magic.sector_sums
#print axioms HodgeClosure.EqLadder.ladder_by_sector
#print axioms HodgeClosure.EqLadder.zero_and_serre
#print axioms HodgeClosure.EqLadder.two_torsion_sums
#print axioms HodgeClosure.EqLadder.natural_fails
#print axioms HodgeClosure.EqLadder.gram6_entries
#print axioms HodgeClosure.EqLadder.iota_forced
#print axioms HodgeClosure.EqTwist.witness_meets_bounds
#print axioms HodgeClosure.EqTwist.witness_windows
#print axioms HodgeClosure.EqTwist.obstruction_sectors
#print axioms HodgeClosure.Decisive.decisive_degrees
#print axioms HodgeClosure.B3Factor.b3_degree
#print axioms HodgeClosure.B3Factor.degenerate_count
#print axioms HodgeClosure.B3Factor.fall_dim
#print axioms HodgeClosure.B3Factor.step_dims
#print axioms HodgeClosure.B3Factor.class_dims
#print axioms HodgeClosure.B3Factor.reflection_split
#print axioms HodgeClosure.B3Factor.staircase_split
#print axioms HodgeClosure.Block303.census
#print axioms HodgeClosure.Block303.parity_rule
#print axioms HodgeClosure.Block303.theta_powers
#print axioms HodgeClosure.Heisenberg.survivors
#print axioms HodgeClosure.Heisenberg.leading_order
#print axioms HodgeClosure.Heisenberg.ranks
#print axioms HodgeClosure.Reshuffle.sig_involution
#print axioms HodgeClosure.Reshuffle.preserves_iff
#print axioms HodgeClosure.Reshuffle.discriminants
#print axioms HodgeClosure.Reshuffle.sectors
#print axioms HodgeClosure.Reshuffle.mult_sum
#print axioms HodgeClosure.Reshuffle.mult_trace
#print axioms HodgeClosure.Reshuffle.mult_table
#print axioms HodgeClosure.SmoothFace.ladder_shape
#print axioms HodgeClosure.SmoothFace.pascal_eight
#print axioms HodgeClosure.SmoothFace.ladder_le_binom
#print axioms HodgeClosure.SmoothFace.ladder_three
#print axioms HodgeClosure.SmoothFace.mclass_I
#print axioms HodgeClosure.SmoothFace.mclass_E
#print axioms HodgeClosure.SmoothFace.theta_classes
#print axioms HodgeClosure.SmoothFace.scale_invariant
#print axioms HodgeClosure.SmoothFace.first_classes
#print axioms HodgeClosure.CompactRoad.boundary_codim
#print axioms HodgeClosure.CompactRoad.boundary_missed
#print axioms HodgeClosure.CompactRoad.genus_euler
#print axioms HodgeClosure.CompactRoad.hopf_dims
#print axioms HodgeClosure.CompactRoad.sixfold_hopf
#print axioms HodgeClosure.CompactRoad.mirror_counts
#print axioms HodgeClosure.CompactRoad.tele_zero
#print axioms HodgeClosure.CompactRoad.alt_eSeq
#print axioms HodgeClosure.CompactRoad.euler_blind
#print axioms HodgeClosure.CompactRoad.forty_split
#print axioms HodgeClosure.CompactRoad.forty_admissible
#print axioms HodgeClosure.CompactRoad.forty_margin
#print axioms HodgeClosure.CompactRoad.scale_norm
#print axioms HodgeClosure.Graft.kunneth_square
#print axioms HodgeClosure.Graft.ext_three_forced
#print axioms HodgeClosure.Graft.rgamma_values
#print axioms HodgeClosure.Graft.hankel_two_exp
#print axioms HodgeClosure.Graft.hankel_two_jordan
#print axioms HodgeClosure.Graft.common_locus
#print axioms HodgeClosure.Graft.scale_six
#print axioms HodgeClosure.Graft.binom7_pascal
#print axioms HodgeClosure.Graft.koszul_degree_seven
#print axioms HodgeClosure.Graft.graft_g
#print axioms HodgeClosure.Graft.weil_part
#print axioms HodgeClosure.Graft.kappa_killed
#print axioms HodgeClosure.Graft.graft6_cycles
#print axioms HodgeClosure.Graft.sigma6_values
#print axioms HodgeClosure.Graft.graft6_matrix_test
#print axioms HodgeClosure.Graft.surface_serre
#print axioms HodgeClosure.Graft.graft8_totals
#print axioms HodgeClosure.Graft.graft8_matrix_test
#print axioms HodgeClosure.Graft.graft8_margins
#print axioms HodgeClosure.Graft.window_positive
#print axioms HodgeClosure.Graft.window_fifteen
#print axioms HodgeClosure.Graft.window_row
#print axioms HodgeClosure.Graft.residual_moments
#print axioms HodgeClosure.Sheet.slide_identities
#print axioms HodgeClosure.Sheet.slide_moves
#print axioms HodgeClosure.Sheet.graft6_profile
#print axioms HodgeClosure.Sheet.doubled_profile
#print axioms HodgeClosure.Sheet.half_turn
#print axioms HodgeClosure.Sheet.shared_ranks
#print axioms HodgeClosure.Sheet.genus_three_dims
#print axioms HodgeClosure.Sheet.jump_chern
#print axioms HodgeClosure.Sheet.jump_index
#print axioms HodgeClosure.Sheet.belt_kunneth
#print axioms HodgeClosure.Gear.corank_codim
#print axioms HodgeClosure.Gear.gear_class
#print axioms HodgeClosure.Gear.index_arrows
#print axioms HodgeClosure.Gear.index_fill
#print axioms HodgeClosure.Gear.first_page_bound
#print axioms HodgeClosure.Pizza.square_counts
#print axioms HodgeClosure.Pizza.tetrahedra
#print axioms HodgeClosure.Pizza.exceptional_invariant
#print axioms HodgeClosure.Pizza.exceptional_minor
#print axioms HodgeClosure.Pizza.flattenings
#print axioms HodgeClosure.Pizza.flattening_rank
#print axioms HodgeClosure.SquareCircle.swaps
#print axioms HodgeClosure.SquareCircle.gram
#print axioms HodgeClosure.SquareCircle.dihedral
#print axioms HodgeClosure.SquareCircle.sq_nonneg'
#print axioms HodgeClosure.SquareCircle.norm_identity
#print axioms HodgeClosure.SquareCircle.invariant_form
#print axioms HodgeClosure.SquareCircle.sq_ge
#print axioms HodgeClosure.SquareCircle.small
#print axioms HodgeClosure.SquareCircle.hexagonal
#print axioms HodgeClosure.SquareCircle.mirrors
#print axioms HodgeClosure.SquareCircle.hour_ranks
#print axioms HodgeClosure.Pieces.kunneth_dims
#print axioms HodgeClosure.Pieces.four_pieces
#print axioms HodgeClosure.Pieces.margin
#print axioms HodgeClosure.Pieces.page_bound
#print axioms HodgeClosure.Pieces.chern_blind
#print axioms HodgeClosure.Pieces.galois_tetrahedra
#print axioms HodgeClosure.Pieces.tetra_monomials
#print axioms HodgeClosure.Pieces.vandermonde
#print axioms HodgeClosure.Pieces.shear
#print axioms HodgeClosure.Pieces.symmetric_blind

-- Section 57: transport along isogenies and abelian subvarieties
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
