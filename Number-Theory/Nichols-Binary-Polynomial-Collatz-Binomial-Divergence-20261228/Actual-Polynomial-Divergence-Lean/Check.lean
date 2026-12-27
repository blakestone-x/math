import BinomialCollatz

#check BinomialCollatz.binary
#print axioms BinomialCollatz.binary
#check BinomialCollatz.twice_zero
#print axioms BinomialCollatz.twice_zero
#check BinomialCollatz.add_cancel_twice
#print axioms BinomialCollatz.add_cancel_twice
#check BinomialCollatz.eval_m
#print axioms BinomialCollatz.eval_m
#check BinomialCollatz.eval_D
#print axioms BinomialCollatz.eval_D
#check BinomialCollatz.eval_N
#print axioms BinomialCollatz.eval_N
#check BinomialCollatz.x_mul_div_of_zero
#print axioms BinomialCollatz.x_mul_div_of_zero
#check BinomialCollatz.divX_mul_X_right
#print axioms BinomialCollatz.divX_mul_X_right
#check BinomialCollatz.divX_shift
#print axioms BinomialCollatz.divX_shift
#check BinomialCollatz.original_step
#print axioms BinomialCollatz.original_step
#check BinomialCollatz.numerator_step
#print axioms BinomialCollatz.numerator_step
#check BinomialCollatz.T_pow
#print axioms BinomialCollatz.T_pow
#check BinomialCollatz.T_one_pos
#print axioms BinomialCollatz.T_one_pos
#check BinomialCollatz.iterate_numerator
#print axioms BinomialCollatz.iterate_numerator
#check BinomialCollatz.A_zero
#print axioms BinomialCollatz.A_zero
#check BinomialCollatz.perturb
#print axioms BinomialCollatz.perturb
#check BinomialCollatz.iterate_zero_perturb
#print axioms BinomialCollatz.iterate_zero_perturb
#check BinomialCollatz.even_pow_numerator_perturb
#print axioms BinomialCollatz.even_pow_numerator_perturb
#check BinomialCollatz.odd_cycle_perturb
#print axioms BinomialCollatz.odd_cycle_perturb
#check BinomialCollatz.substPow_zero_coeff
#print axioms BinomialCollatz.substPow_zero_coeff
#check BinomialCollatz.substPow_X
#print axioms BinomialCollatz.substPow_X
#check BinomialCollatz.substPow_one_add_X
#print axioms BinomialCollatz.substPow_one_add_X
#check BinomialCollatz.substPow_divX
#print axioms BinomialCollatz.substPow_divX
#check BinomialCollatz.block_even
#print axioms BinomialCollatz.block_even
#check BinomialCollatz.block_odd
#print axioms BinomialCollatz.block_odd
#check BinomialCollatz.block_conjugate_numerator
#print axioms BinomialCollatz.block_conjugate_numerator
#check BinomialCollatz.actual_block_conjugacy
#print axioms BinomialCollatz.actual_block_conjugacy
#check BinomialCollatz.sub_as_add
#print axioms BinomialCollatz.sub_as_add
#check BinomialCollatz.Q_subst_divisible
#print axioms BinomialCollatz.Q_subst_divisible
#check BinomialCollatz.family_start_exists
#print axioms BinomialCollatz.family_start_exists
#check BinomialCollatz.degree_m
#print axioms BinomialCollatz.degree_m
#check BinomialCollatz.degree_D
#print axioms BinomialCollatz.degree_D
#check BinomialCollatz.degree_L
#print axioms BinomialCollatz.degree_L
#check BinomialCollatz.degree_Q
#print axioms BinomialCollatz.degree_Q
#check BinomialCollatz.degree_familyR
#print axioms BinomialCollatz.degree_familyR
#check BinomialCollatz.degree_encoded
#print axioms BinomialCollatz.degree_encoded
#check BinomialCollatz.family_start_degree
#print axioms BinomialCollatz.family_start_degree
#check BinomialCollatz.degree_one_add_X
#print axioms BinomialCollatz.degree_one_add_X
#check BinomialCollatz.degree_block
#print axioms BinomialCollatz.degree_block
#check BinomialCollatz.block_degree_mono
#print axioms BinomialCollatz.block_degree_mono
#check BinomialCollatz.block_odd_valuation_drop
#print axioms BinomialCollatz.block_odd_valuation_drop
#check BinomialCollatz.eventual_block_increase
#print axioms BinomialCollatz.eventual_block_increase
#check BinomialCollatz.iterate_block_mono
#print axioms BinomialCollatz.iterate_block_mono
#check BinomialCollatz.block_unbounded
#print axioms BinomialCollatz.block_unbounded
#check BinomialCollatz.block_divergence
#print axioms BinomialCollatz.block_divergence
#check BinomialCollatz.T_degree_loss
#print axioms BinomialCollatz.T_degree_loss
#check BinomialCollatz.T_iter_degree_loss
#print axioms BinomialCollatz.T_iter_degree_loss
#check BinomialCollatz.iterate_block_encoded
#print axioms BinomialCollatz.iterate_block_encoded
#check BinomialCollatz.full_orbit_divergence
#print axioms BinomialCollatz.full_orbit_divergence
#check BinomialCollatz.all_family_divergent
#print axioms BinomialCollatz.all_family_divergent
#check BinomialCollatz.every_degree_has_divergent_start
#print axioms BinomialCollatz.every_degree_has_divergent_start
#check BinomialCollatz.substPow_injective
#print axioms BinomialCollatz.substPow_injective
#check BinomialCollatz.family_encoding_injective
#print axioms BinomialCollatz.family_encoding_injective
#check BinomialCollatz.start_encoded
#print axioms BinomialCollatz.start_encoded
#check BinomialCollatz.start_injective
#print axioms BinomialCollatz.start_injective
#check BinomialCollatz.start_divergent
#print axioms BinomialCollatz.start_divergent
#check BinomialCollatz.prepend_even
#print axioms BinomialCollatz.prepend_even
#check BinomialCollatz.prepend_divergent
#print axioms BinomialCollatz.prepend_divergent
#check BinomialCollatz.monicBits_degree
#print axioms BinomialCollatz.monicBits_degree
#check BinomialCollatz.monicBits_nonzero
#print axioms BinomialCollatz.monicBits_nonzero
#check BinomialCollatz.monicBits_injective
#print axioms BinomialCollatz.monicBits_injective
#check BinomialCollatz.divergent_many_exact_degree
#print axioms BinomialCollatz.divergent_many_exact_degree
#check BinomialCollatz.all_large_degrees_many_divergent
#print axioms BinomialCollatz.all_large_degrees_many_divergent
