import Triangle
import Coupling
import Dither
import DigitPhase
import UniformCycle
import Gram
import Thinning

-- SharedPhase
#print axioms Pixel.count_list
#print axioms Pixel.count_congr
#print axioms Pixel.count_bound
#print axioms Pixel.count_interval
#print axioms Pixel.diameter_formula
#print axioms Pixel.observe_iff
#print axioms Pixel.hits_interval
#print axioms Pixel.count_eq_mass
#print axioms Pixel.mass_bound
#print axioms Pixel.positive_iff
#print axioms Pixel.translation
#print axioms Pixel.translate_observe
#print axioms Pixel.reflect
#print axioms Pixel.negate

-- Triangle
#print axioms Pixel.corner_formula
#print axioms Pixel.corner_support
#print axioms Pixel.corners
#print axioms Pixel.three_atoms
#print axioms Pixel.partition
#print axioms Pixel.marginal_counts
#print axioms Pixel.subdivision
#print axioms Pixel.subdivision_read

-- PhaseSums
#print axioms Pixel.total_eq
#print axioms Pixel.total_le
#print axioms Pixel.count_as_total
#print axioms Pixel.total_add
#print axioms Pixel.total_sub
#print axioms Pixel.total_shift_one
#print axioms Pixel.int_all
#print axioms Pixel.total_shift
#print axioms Pixel.floor_total
#print axioms Pixel.first_mean
#print axioms Pixel.second_mean
#print axioms Pixel.sum_mean
#print axioms Pixel.floor_motion

-- Coupling
#print axioms Pixel.periodic_agrees
#print axioms Pixel.periodic_read
#print axioms Pixel.event_shift
#print axioms Pixel.event_motion
#print axioms Pixel.event_shift_cost
#print axioms Pixel.median_cost
#print axioms Pixel.sharp_bound
#print axioms Pixel.alignment_exact

-- Dither
#print axioms Pixel.residue_sum
#print axioms Pixel.independent_residues
#print axioms Pixel.residual_formula
#print axioms Pixel.dither_identity
#print axioms Pixel.single_hit
#print axioms Pixel.hit_product
#print axioms Pixel.triple_mass
#print axioms Pixel.residual_mass

-- PhaseOrbit
#print axioms Pixel.repetition
#print axioms Pixel.coefficient_next
#print axioms Pixel.propagate
#print axioms Pixel.orbit_period
#print axioms Pixel.coefficient_zero_iff
#print axioms Pixel.persist_zero
#print axioms Pixel.finite_lock_test

-- DigitPhase
#print axioms Pixel.code_append
#print axioms Pixel.phase_append
#print axioms Pixel.phase_locked
#print axioms Pixel.lock_iff
#print axioms Pixel.phase_congr
#print axioms Pixel.swap_blocks
#print axioms Pixel.detuning_mod
#print axioms Pixel.integral_ratio

-- Cycle
#print axioms Pixel.periodic_multiples
#print axioms Pixel.periodic_product
#print axioms Pixel.coprime_periods
#print axioms Pixel.total_const
#print axioms Pixel.total_mul
#print axioms Pixel.total_flip
#print axioms Pixel.total_periodic
#print axioms Pixel.square_nonneg
#print axioms Pixel.total_square_nonneg
#print axioms Pixel.cauchy

-- Poincare
#print axioms Pixel.periodic_change
#print axioms Pixel.periodic_square
#print axioms Pixel.telescoping
#print axioms Pixel.partial_energy
#print axioms Pixel.oscillation
#print axioms Pixel.local_poincare
#print axioms Pixel.poincare

-- Mixing
#print axioms Pixel.advance_periodic
#print axioms Pixel.advance_total
#print axioms Pixel.walk_periodic
#print axioms Pixel.walk_total
#print axioms Pixel.local_energy
#print axioms Pixel.dissipation
#print axioms Pixel.step_contraction
#print axioms Pixel.contraction_nonneg
#print axioms Pixel.iterate_contraction

-- Discrepancy
#print axioms Pixel.centered_periodic
#print axioms Pixel.centered_zero
#print axioms Pixel.walk_centered
#print axioms Pixel.single_energy
#print axioms Pixel.energy_indicator
#print axioms Pixel.pow_nonneg
#print axioms Pixel.event_mixing

-- Smoothing
#print axioms Pixel.one_max
#print axioms Pixel.step_smoothing
#print axioms Pixel.smoothing

-- UniformCycle
#print axioms Pixel.unit_mul
#print axioms Pixel.unit_pow
#print axioms Pixel.unit_residue
#print axioms Pixel.unit_coefficient
#print axioms Pixel.walk_append
#print axioms Pixel.smoothed_event

-- Laguerre
#print axioms Pixel.choose_past
#print axioms Pixel.through_succ
#print axioms Pixel.through_add
#print axioms Pixel.through_scale
#print axioms Pixel.through_drop
#print axioms Pixel.terms_step
#print axioms Pixel.row_formula
#print axioms Pixel.row_sub
#print axioms Pixel.row_scale
#print axioms Pixel.binomial_inverse
#print axioms Pixel.inverse_increment
#print axioms Pixel.perturbation
#print axioms Pixel.alternating_extremum

-- Gram
#print axioms Pixel.choose_diag
#print axioms Pixel.moments_left
#print axioms Pixel.moments_right
#print axioms Pixel.moments_pascal
#print axioms Pixel.transformed_moment
#print axioms Pixel.gram_step
#print axioms Pixel.row_ones
#print axioms Pixel.gram_orthogonal
#print axioms Pixel.orthogonal_sum

-- Thinning
#print axioms Pixel.topK_attained
#print axioms Pixel.sublist_le_topK
#print axioms Pixel.topK_mono
#print axioms Pixel.weight_pos
#print axioms Pixel.thin_mono
#print axioms Pixel.thin_add_const
#print axioms Pixel.thin_mass
#print axioms Pixel.thinning_topK
#print axioms Pixel.thinning_enlarge
#print axioms Pixel.schedule_comparison
