import BPS.Core
import BPS.Binary
import BPS.Groups
import BPS.Scalar
import BPS.GroupClass
import BPS.GroupedObjective
import BPS.Count
import BPS.GroupedTensor
import BPS.TensorCount
import BPS.HessPoly
import BPS.HessFormula
import BPS.HessSigns
import BPS.HessSplit
import BPS.HessIndex
import BPS.HessOriginal
import BPS.HessTensor
import BPS.GroupMin
import BPS.GroupMinClass
import BPS.GroupMinCount
import BPS.TensorMinCount

#print axioms BPS.q_pos
#print axioms BPS.q_ge_one
#print axioms BPS.twice_abs_le_q
#print axioms BPS.coordinate_bound
#print axioms BPS.pair_equal
#print axioms BPS.all_equal
#print axioms BPS.triple_iff
#print axioms BPS.root_sq
#print axioms BPS.root_pos
#print axioms BPS.exact_three
#print axioms BPS.factor_sum
#print axioms BPS.normalized_factor
#print axioms BPS.positive_data
#print axioms BPS.product_marginal_left
#print axioms BPS.product_marginal_mid
#print axioms BPS.product_marginal_right
#print axioms BPS.product_injective
#print axioms BPS.distance_formula
#print axioms BPS.distance_perm_xy
#print axioms BPS.distance_perm_xz
#print axioms BPS.derivative_x
#print axioms BPS.derivative_y
#print axioms BPS.derivative_z
#print axioms BPS.critical_iff
#print axioms BPS.exact_critical_points
#print axioms BPS.N_pos
#print axioms BPS.H_abs_le_N
#print axioms BPS.coordinate_bound_abs
#print axioms BPS.H_pos_small
#print axioms BPS.effective_bounded
#print axioms BPS.group_all_equal
#print axioms BPS.group_bound_and_positive
#print axioms BPS.effective_total
#print axioms BPS.group_active_ratio
#print axioms BPS.all_active_magnitudes_equal
#print axioms BPS.Hq_pos
#print axioms BPS.R_pos
#print axioms BPS.R_antitone
#print axioms BPS.R_one
#print axioms BPS.R_le_one
#print axioms BPS.residual_strict
#print axioms BPS.scalar_exists_unique
#print axioms BPS.scalar_root_lt_two
#print axioms BPS.active_product_erased
#print axioms BPS.exact_group_characterization
#print axioms BPS.groupObjective_perm_xy
#print axioms BPS.groupObjective_perm_xz
#print axioms BPS.local_product_update
#print axioms BPS.effective_div
#print axioms BPS.partial_derivative_x
#print axioms BPS.effective_perm_xy
#print axioms BPS.effective_perm_xz
#print axioms BPS.group_critical_iff
#print axioms BPS.chooseQ_spec
#print axioms BPS.decode_zero_iff
#print axioms BPS.decode_code_identity
#print axioms BPS.decode_active_count
#print axioms BPS.decode_is_stationary
#print axioms BPS.code_injective_stationary
#print axioms BPS.exact_exponential_critical_count
#print axioms BPS.blockData_pos
#print axioms BPS.blockData_sum
#print axioms BPS.blockFit_norm
#print axioms BPS.blockFit_cross
#print axioms BPS.tensorData_positive
#print axioms BPS.tensorData_sum
#print axioms BPS.tensorFit_norm
#print axioms BPS.tensorFit_cross
#print axioms BPS.actual_distance_affine
#print axioms BPS.blockFit_sum
#print axioms BPS.tensorFit_block_marginal
#print axioms BPS.tensorFit_injective
#print axioms BPS.actual_critical_iff
#print axioms BPS.tensor_critical_positive
#print axioms BPS.tensor_critical_count
#print axioms BPS.all_normalized_grouped_factors
#print axioms BPS.exact_distinct_positive_tensor_count
#print axioms BPS.one_coeff_one
#print axioms BPS.one_coeff_two
#print axioms BPS.coeff_mul_one_real
#print axioms BPS.coeff_mul_two_real
#print axioms BPS.normalized_prod_coeffs
#print axioms BPS.normalizePoly_coeff
#print axioms BPS.general_prod_coeff_two
#print axioms BPS.line_coeff_zero
#print axioms BPS.line_coeff_one
#print axioms BPS.line_coeff_two
#print axioms BPS.qP_coeff_zero
#print axioms BPS.qP_coeff_one
#print axioms BPS.qP_coeff_two
#print axioms BPS.NP_coeff_zero
#print axioms BPS.NP_coeff_one
#print axioms BPS.NP_coeff_two
#print axioms BPS.HP_coeff_zero
#print axioms BPS.HP_coeff_one
#print axioms BPS.HP_coeff_two
#print axioms BPS.directionP_eval
#print axioms BPS.directional_Hessian_coeff
#print axioms BPS.A_pos
#print axioms BPS.B_pos
#print axioms BPS.NP_norm_coeff_one
#print axioms BPS.NP_norm_coeff_two
#print axioms BPS.HP_norm_coeff_one
#print axioms BPS.HP_norm_coeff_two
#print axioms BPS.directional_coeff_formula
#print axioms BPS.group_Hq_eq
#print axioms BPS.group_N_eq
#print axioms BPS.group_ratio_AB
#print axioms BPS.stationary_active_relation
#print axioms BPS.h1_eq_alpha_n1
#print axioms BPS.critical_coeff_simplified
#print axioms BPS.S_T_U
#print axioms BPS.transverse_identity
#print axioms BPS.transverse_nonneg
#print axioms BPS.alpha_lt_t
#print axioms BPS.alpha_active_gt_third
#print axioms BPS.active_A_H_relation
#print axioms BPS.local_exact_decomposition
#print axioms BPS.actual_directional_decomposition
#print axioms BPS.trans_coefficient_positive
#print axioms BPS.long_positive_active
#print axioms BPS.long_negative_inactive
#print axioms BPS.global_coefficient_positive
#print axioms BPS.UVW_inverse_left
#print axioms BPS.UVW_inverse_right
#print axioms BPS.hessQ_formula
#print axioms BPS.hessQ_positive_on_complement
#print axioms BPS.hessQ_negative_on_inactive
#print axioms BPS.parts_add
#print axioms BPS.hessQ_orthogonal_split
#print axioms BPS.inactive_embed_left_inverse
#print axioms BPS.index_upper_bound
#print axioms BPS.index_attained
#print axioms BPS.exact_Morse_index
#print axioms BPS.nondegenerate_directional_Hessian
#print axioms BPS.originalQ_transform
#print axioms BPS.originalQ_inverse_transform
#print axioms BPS.exact_original_Morse_index
#print axioms BPS.nondegenerate_original_Hessian
#print axioms BPS.tensorDirectionalQ_scaling
#print axioms BPS.tensor_negative_iff_original
#print axioms BPS.exact_tensor_Morse_index
#print axioms BPS.nondegenerate_tensor_Hessian
#print axioms BPS.continuous_obj
#print axioms BPS.N_ge_one
#print axioms BPS.q_le_prod_N
#print axioms BPS.sublevel_bound
#print axioms BPS.group_global_min_exists
#print axioms BPS.local_min_is_group_critical
#print axioms BPS.active_update_formula
#print axioms BPS.no_local_min_with_inactive
#print axioms BPS.local_min_all_active
#print axioms BPS.all_activeCount
#print axioms BPS.all_active_common_q
#print axioms BPS.all_active_obj_equal
#print axioms BPS.exact_all_group_global_minima
#print axioms BPS.exact_all_group_local_minima
#print axioms BPS.nonzeroCode_ne_zero
#print axioms BPS.code_eq_nonzeroCode_signs
#print axioms BPS.signs_decode
#print axioms BPS.exact_local_minimum_count
#print axioms BPS.strict_minimum_in_sign_sector
#print axioms BPS.distObj_order_iff
#print axioms BPS.distObj_local_min_iff
#print axioms BPS.distObj_global_min_iff
#print axioms BPS.actual_tensor_local_global_min_iff
#print axioms BPS.actual_tensor_minimum_count
#print axioms BPS.actual_tensor_strict_minimum
#print axioms BPS.actual_distinct_minimum_tensor_count
