import Cyclic
import Spectral
import Prefix
import QuotientSpan
import ActualFamily
import ActualRank
import FamilyLift
import FamilyConnected
import Pivot
import Kernel
import Equality
import Converse
import Count
import FiberWalk
import Recurrence
import QuotientEq
import NoEigen
import QuotientMatrix

#print axioms WalkFiber.pivot_eval
#print axioms WalkFiber.candidate_pivot
#print axioms WalkFiber.pivot_injective
#print axioms WalkFiber.candidate_injective
#print axioms WalkFiber.parameter_injection
#print axioms WalkFiber.perturb_sub
#print axioms WalkFiber.candidate_delta
#print axioms WalkFiber.edge_simple
#print axioms WalkFiber.zero_simple
#print axioms WalkFiber.edge_perturb
#print axioms WalkFiber.perturb_annihilates
#print axioms WalkFiber.column_coeff_pivot
#print axioms WalkFiber.symmetric_kernel_factor
#print axioms WalkFiber.difference_is_perturbation
#print axioms WalkFiber.walk_step
#print axioms WalkFiber.sameWalk_action
#print axioms WalkFiber.actual_walk_pivot_reconstruction
#print axioms WalkFiber.edge_delta
#print axioms WalkFiber.saturation_disjoint
#print axioms WalkFiber.saturation_signed
#print axioms WalkFiber.row_other_zero
#print axioms WalkFiber.localized_perturb
#print axioms WalkFiber.perturb_zero_row
#print axioms WalkFiber.perturb_zero_col
#print axioms WalkFiber.sign_product
#print axioms WalkFiber.saturation_checkerboard
#print axioms WalkFiber.fixed_same_support
#print axioms WalkFiber.self_candidate
#print axioms WalkFiber.perturb_symmetric
#print axioms WalkFiber.candidate_symmetric
#print axioms WalkFiber.candidate_local_same
#print axioms WalkFiber.candidate_zero_row
#print axioms WalkFiber.candidate_zero_col
#print axioms WalkFiber.candidate_checkerboard
#print axioms WalkFiber.checkerboard_saturates
#print axioms WalkFiber.sharp_equality_iff
#print axioms WalkFiber.labelled_simple
#print axioms WalkFiber.label_matrix_inverse
#print axioms WalkFiber.matrix_label_injective
#print axioms WalkFiber.mem_candidateFiber
#print axioms WalkFiber.candidateFiber_card
#print axioms WalkFiber.card_eq_iff_saturated
#print axioms WalkFiber.annihilator_walk_preservation
#print axioms WalkFiber.candidate_preserves_walk
#print axioms WalkFiber.actual_fiber_iff
#print axioms WalkFiber.actual_fiber_card_and_equality
#print axioms WalkFiber.recurrence_invariant
#print axioms WalkFiber.recurrence_invariant_prefix
#print axioms WalkFiber.eigenvalue_forced
#print axioms WalkFiber.six_recurrence
#print axioms WalkFiber.four_recurrence
#print axioms WalkFiber.recurrence_unique_prefix
#print axioms WalkFiber.six_boundary_impossible
#print axioms WalkFiber.four_boundary_impossible
#print axioms WalkFiber.chosen_parity_no_boundary
#print axioms WalkFiber.tail_zero
#print axioms WalkFiber.tail_end
#print axioms WalkFiber.tail_diff
#print axioms WalkFiber.tail_zero_implies_x
#print axioms WalkFiber.total_zero_of_terms
#print axioms WalkFiber.prefix_step
#print axioms WalkFiber.zero_eigenvalue
#print axioms WalkFiber.c_eigenvalue
#print axioms WalkFiber.extend_eigen
#print axioms WalkFiber.no_orthogonal_eigenvector
#print axioms WalkFiber.extendFin_eval
#print axioms WalkFiber.fin_total
#print axioms WalkFiber.prefix_in_range
#print axioms WalkFiber.quotient_pair_row
#print axioms WalkFiber.quotient_single_row
#print axioms WalkFiber.literal_quotient_no_eigenvector
#check WalkFiber.actual_fiber_card_and_equality
#check WalkFiber.literal_quotient_no_eigenvector

#print axioms WalkFiber.family_simple
#print axioms WalkFiber.pair_cell_total
#print axioms WalkFiber.equitable_lift
#print axioms WalkFiber.common_walk
#print axioms WalkFiber.all_matching_choices_same_walk
#print axioms WalkFiber.different_matching_choices
#print axioms WalkFiber.chosen_parameter
#print axioms WalkFiber.all_vertices_close_to_center
#print axioms WalkFiber.quotient_weighted_symmetric
#print axioms WalkFiber.family_quotient_no_eigenvector
#check WalkFiber.all_matching_choices_same_walk
#check WalkFiber.family_quotient_no_eigenvector

#print axioms WalkFiber.krylov_invariant
#print axioms WalkFiber.symmetric_cyclic
#print axioms WalkFiber.scale_pos
#print axioms WalkFiber.scale_sq
#print axioms WalkFiber.transformed_symmetric
#print axioms WalkFiber.transformed_hermitian
#print axioms WalkFiber.transformed_lin_symmetric
#print axioms WalkFiber.transformed_no_eigen
#print axioms WalkFiber.transformed_quotient_cyclic
#print axioms WalkFiber.prefix_mono
#print axioms WalkFiber.prefix_plateau
#print axioms WalkFiber.finite_prefix_cyclic
#print axioms WalkFiber.scaled_equiv_action
#print axioms WalkFiber.transformed_power_walk
#print axioms WalkFiber.actual_quotient_span
#print axioms WalkFiber.pair_basis_pivot
#print axioms WalkFiber.pair_basis_disjoint
#print axioms WalkFiber.pair_basis_signed
#print axioms WalkFiber.family_walk_spans
#print axioms WalkFiber.pair_basis_orthogonal
#print axioms WalkFiber.orthogonal_to_cells
#print axioms WalkFiber.pair_kernel_spans
#print axioms WalkFiber.family_checkerboard
#print axioms WalkFiber.actual_family_fiber
#print axioms WalkFiber.liftLin_injective
#print axioms WalkFiber.family_column_space
#print axioms WalkFiber.family_walk_rank
#print axioms WalkFiber.family_corank
#print axioms WalkFiber.sharp_all_coranks
#check WalkFiber.sharp_all_coranks
#check WalkFiber.family_corank
#check WalkFiber.actual_quotient_span
