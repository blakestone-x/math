import Oblique.MatrixCore
import Oblique.KKT
import Oblique.Interaction
import Oblique.Entropy
import Oblique.LogisticWitness

#print axioms Oblique.adjoint_dot
#print axioms Oblique.normSq_dot
#print axioms Oblique.normSq_nonneg
#print axioms Oblique.normSq_eq_zero
#print axioms Oblique.quad_transpose
#print axioms Oblique.quad_add
#print axioms Oblique.quad_sub
#print axioms Oblique.quad_smul
#print axioms Oblique.diag_quad
#print axioms Oblique.gs_symmetry
#print axioms Oblique.compressed_quad
#print axioms Oblique.compressed_gs_identity
#print axioms Oblique.scaling_compressed_identity
#print axioms Oblique.scaling_coercive
#print axioms Oblique.logistic_coercive
#print axioms Oblique.margin_sub
#print axioms Oblique.margin_dot
#print axioms Oblique.kkt_implies_vi
#print axioms Oblique.vi_unique
#print axioms Oblique.kkt_multiplier_mass
#print axioms Oblique.kkt_multiplier_mass_pos
#print axioms Oblique.affine_balance
#print axioms Oblique.dissipation_identity
#print axioms Oblique.dissipation_nonnegative
#print axioms Oblique.frobSq_nonneg
#print axioms Oblique.matrix_norm_bound
#print axioms Oblique.interaction_quad
#print axioms Oblique.inverse_interaction_coercive
#print axioms Oblique.interaction_margin
#print axioms Oblique.interaction_dissipation
#print axioms Oblique.entropyTerm_nonnegative
#print axioms Oblique.entropyTerm_strict
#print axioms Oblique.entropy_bregman
#print axioms Oblique.entropy_stationarity_difference
#print axioms Oblique.entropy_selection
#print axioms Oblique.kkt_log_balance
#print axioms Oblique.Logistic.full_span_representation
#print axioms Oblique.Logistic.actual_full_span
#print axioms Oblique.Logistic.exact_separable_index
#print axioms Oblique.Logistic.active_hessian_literal
#print axioms Oblique.Logistic.block_L_values
#print axioms Oblique.Logistic.P_sym
#print axioms Oblique.Logistic.P_projection
#print axioms Oblique.Logistic.P_fixed
#print axioms Oblique.Logistic.H_kernel
#print axioms Oblique.Logistic.H_sym
#print axioms Oblique.Logistic.D_sym
#print axioms Oblique.Logistic.order_reverse
#print axioms Oblique.Logistic.Bf_literal
#print axioms Oblique.Logistic.forward_inverse_columns
#print axioms Oblique.Logistic.reverse_inverse_columns
#print axioms Oblique.Logistic.exact_interactions
#print axioms Oblique.Logistic.forward_margin_exact
#print axioms Oblique.Logistic.reverse_margin_exact
#print axioms Oblique.Logistic.forward_kkt
#print axioms Oblique.Logistic.reverse_kkt
#print axioms Oblique.Logistic.forward_coercivity
#print axioms Oblique.Logistic.reverse_coercivity
#print axioms Oblique.Logistic.forward_unique_vi
#print axioms Oblique.Logistic.reverse_unique_vi
#print axioms Oblique.Logistic.multiplier_injective
#print axioms Oblique.Logistic.exact_scan_difference
