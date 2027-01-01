import PairCoefficientScaling
open Matrix
open scoped BigOperators

#print axioms GraphPair.diagonal_update_det
#print axioms GraphPair.edgeCol
#print axioms GraphPair.edgeRow
#print axioms GraphPair.scalarBlock
#print axioms GraphPair.border
#print axioms GraphPair.scalarBlock_det
#print axioms GraphPair.scalarBlock_mul
#print axioms GraphPair.scalarBlock_one
#print axioms GraphPair.scalarBlockInv
#print axioms GraphPair.edge_mul
#print axioms GraphPair.border_det_nonzero
#print axioms GraphPair.border_leaf_cofactor
#print axioms GraphPair.border_shift
#print axioms GraphPair.border_det
#print axioms GraphPair.pencil
#print axioms GraphPair.companion
#print axioms GraphPair.spectralBlock
#print axioms GraphPair.spectralBlock_eq
#print axioms GraphPair.upper
#print axioms GraphPair.lower
#print axioms GraphPair.upper_det
#print axioms GraphPair.lower_det
#print axioms GraphPair.rotation
#print axioms GraphPair.rotation_fact
#print axioms GraphPair.rotation_det
#print axioms GraphPair.spectral_elimination
#print axioms GraphPair.companion_det
#print axioms GraphPair.pencil_scale
#print axioms GraphPair.determinant_scale
#print axioms GraphPair.scaleMatrix
#print axioms GraphPair.weighted_intertwining
#print axioms GraphPair.theta
#print axioms GraphPair.alpha
#print axioms GraphPair.theta_pos
#print axioms GraphPair.theta_lt_pi
#print axioms GraphPair.theta_sin_pos
#print axioms GraphPair.alpha_repr
#print axioms GraphPair.alpha_ne_zero
#print axioms GraphPair.alpha_power
#print axioms GraphPair.alpha_conj_repr
#print axioms GraphPair.alpha_conj_ne
#print axioms GraphPair.alpha_mul_conj
#print axioms GraphPair.qpoly
#print axioms GraphPair.qpoly_monic
#print axioms GraphPair.qpoly_degree
#print axioms GraphPair.qpoly_factor
#print axioms GraphPair.qpoly_dvd
#print axioms GraphPair.base_poly_exists
#print axioms GraphPair.evalC
#print axioms GraphPair.eval_q_zero
#print axioms GraphPair.residue_identity
#print axioms GraphPair.residue_jacobian_injective
#print axioms GraphPair.vanishingRecurrence
#print axioms GraphPair.coeff_mul_zero_of_low
#print axioms GraphPair.mixed_component_vanishing
#print axioms GraphPair.mixed_component_factor
#print axioms GraphPair.coeff_mul_leading
#print axioms GraphPair.leading_parent_formula
#print axioms GraphPair.leading_nonzero
#print axioms GraphPair.rootDiag
#print axioms GraphPair.rootDiag_adj
#print axioms GraphPair.rootUpper
#print axioms GraphPair.rootLower
#print axioms GraphPair.rootUpper_adj
#print axioms GraphPair.rootLower_adj
#print axioms GraphPair.root_schur_factor
#print axioms GraphPair.root_schur_adj
#print axioms GraphPair.root_schur_det
#print axioms GraphPair.adj_of_inverse
#print axioms GraphPair.root_schur_cofactor
#print axioms GraphPair.root_schur_symmetric_cofactor
#print axioms GraphPair.scale_exponent_positive
#print axioms GraphPair.scaled_leaf_identity
#print axioms GraphPair.scaleMatrix_inverse
#print axioms GraphPair.weighted_similarity
#print axioms GraphPair.root_schur_root_cofactor
#print axioms GraphPair.companion_charpoly
#print axioms GraphPair.cofactor_power_factor
#print axioms GraphPair.actual_series_cofactor_factor
#print axioms GraphPair.monicTarget
#print axioms GraphPair.coeff_scale_eval
#check GraphPair.border_det
#check GraphPair.companion_charpoly
#check GraphPair.residue_jacobian_injective
#check GraphPair.leading_nonzero
#check GraphPair.actual_series_cofactor_factor
#check GraphPair.scaled_leaf_identity
#check GraphPair.weighted_similarity
#check GraphPair.coeff_scale_eval
