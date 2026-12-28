import SlopeClique

#check SlopeClique.intersects_symm
#print axioms SlopeClique.intersects_symm
#check SlopeClique.actual_pair_test
#print axioms SlopeClique.actual_pair_test
#check SlopeClique.clique_has_stabbing
#print axioms SlopeClique.clique_has_stabbing
#check SlopeClique.clique_insert
#print axioms SlopeClique.clique_insert
#check SlopeClique.subset_hull
#print axioms SlopeClique.subset_hull
#check SlopeClique.hull_mono
#print axioms SlopeClique.hull_mono
#check SlopeClique.hull_empty
#print axioms SlopeClique.hull_empty
#check SlopeClique.hull_idempotent
#print axioms SlopeClique.hull_idempotent
#check SlopeClique.hull_union
#print axioms SlopeClique.hull_union
#check SlopeClique.hull_nonneg_iff
#print axioms SlopeClique.hull_nonneg_iff
#check SlopeClique.hull_nonpos_iff
#print axioms SlopeClique.hull_nonpos_iff
#check SlopeClique.finite_hull_eq
#print axioms SlopeClique.finite_hull_eq
#check SlopeClique.finite_extrema_test
#print axioms SlopeClique.finite_extrema_test
#check SlopeClique.f_onLine
#print axioms SlopeClique.f_onLine
#check SlopeClique.lower_endpoint_test
#print axioms SlopeClique.lower_endpoint_test
#check SlopeClique.upper_endpoint_test
#print axioms SlopeClique.upper_endpoint_test
#check SlopeClique.admissible_iff_sign
#print axioms SlopeClique.admissible_iff_sign
#check SlopeClique.admissible_iff_intersects
#print axioms SlopeClique.admissible_iff_intersects
#check SlopeClique.state_update_exact
#print axioms SlopeClique.state_update_exact
#check SlopeClique.state_empty
#print axioms SlopeClique.state_empty
#check SlopeClique.state_future_equivalence
#print axioms SlopeClique.state_future_equivalence
#check SlopeClique.clique_subset
#print axioms SlopeClique.clique_subset
#check SlopeClique.prune_dominates
#print axioms SlopeClique.prune_dominates
#check SlopeClique.prune_invariant
#print axioms SlopeClique.prune_invariant
#check SlopeClique.transition_sound
#print axioms SlopeClique.transition_sound
#check SlopeClique.transition_complete
#print axioms SlopeClique.transition_complete
#check SlopeClique.step_invariant
#print axioms SlopeClique.step_invariant
#check SlopeClique.initial_invariant
#print axioms SlopeClique.initial_invariant
#check SlopeClique.final_optimum
#print axioms SlopeClique.final_optimum
#check SlopeClique.run_append_single
#print axioms SlopeClique.run_append_single
#check SlopeClique.run_correct
#print axioms SlopeClique.run_correct
#check SlopeClique.sorted_mem
#print axioms SlopeClique.sorted_mem
#check SlopeClique.sorted_correct
#print axioms SlopeClique.sorted_correct
#check SlopeClique.atLevel_invariant
#print axioms SlopeClique.atLevel_invariant
#check SlopeClique.global_invariant
#print axioms SlopeClique.global_invariant
#check SlopeClique.exact_global_optimum
#print axioms SlopeClique.exact_global_optimum
#check SlopeClique.none_mem_bounds
#print axioms SlopeClique.none_mem_bounds
#check SlopeClique.some_mem_bounds
#print axioms SlopeClique.some_mem_bounds
#check SlopeClique.decode_mem_intervals
#print axioms SlopeClique.decode_mem_intervals
#check SlopeClique.empty_mem_intervals
#print axioms SlopeClique.empty_mem_intervals
#check SlopeClique.univ_mem_intervals
#print axioms SlopeClique.univ_mem_intervals
#check SlopeClique.maxLower_mem
#print axioms SlopeClique.maxLower_mem
#check SlopeClique.minUpper_mem
#print axioms SlopeClique.minUpper_mem
#check SlopeClique.decode_inter
#print axioms SlopeClique.decode_inter
#check SlopeClique.intervals_inter
#print axioms SlopeClique.intervals_inter
#check SlopeClique.halfspace_interval
#print axioms SlopeClique.halfspace_interval
#check SlopeClique.halfspaces_interval
#print axioms SlopeClique.halfspaces_interval
#check SlopeClique.hull_interval_of_subset
#print axioms SlopeClique.hull_interval_of_subset
#check SlopeClique.bounds_card_le
#print axioms SlopeClique.bounds_card_le
#check SlopeClique.intervals_card_le
#print axioms SlopeClique.intervals_card_le
#check SlopeClique.endpointCandidates_card
#print axioms SlopeClique.endpointCandidates_card
#check SlopeClique.rootCandidates_card
#print axioms SlopeClique.rootCandidates_card
#check SlopeClique.endpoints_mono
#print axioms SlopeClique.endpoints_mono
#check SlopeClique.lowerValues_as_finset
#print axioms SlopeClique.lowerValues_as_finset
#check SlopeClique.upperValues_as_finset
#print axioms SlopeClique.upperValues_as_finset
#check SlopeClique.state_A_mem
#print axioms SlopeClique.state_A_mem
#check SlopeClique.state_B_mem
#print axioms SlopeClique.state_B_mem
#check SlopeClique.root_mem
#print axioms SlopeClique.root_mem
#check SlopeClique.state_C_mem
#print axioms SlopeClique.state_C_mem
#check SlopeClique.state_D_mem
#print axioms SlopeClique.state_D_mem
#check SlopeClique.encoded_injective
#print axioms SlopeClique.encoded_injective
#check SlopeClique.fieldCandidates_count
#print axioms SlopeClique.fieldCandidates_count
#check SlopeClique.encoded_state_mem
#print axioms SlopeClique.encoded_state_mem
#check SlopeClique.layer_state_count
#print axioms SlopeClique.layer_state_count
#check SlopeClique.prune_state_injective
#print axioms SlopeClique.prune_state_injective
#check SlopeClique.run_state_injective
#print axioms SlopeClique.run_state_injective
#check SlopeClique.sound_state_subset
#print axioms SlopeClique.sound_state_subset
#check SlopeClique.run_record_count
#print axioms SlopeClique.run_record_count
#check SlopeClique.shear_injective
#print axioms SlopeClique.shear_injective
#check SlopeClique.shear_raw_point
#print axioms SlopeClique.shear_raw_point
#check SlopeClique.shear_intersection
#print axioms SlopeClique.shear_intersection
#check SlopeClique.badShears_card
#print axioms SlopeClique.badShears_card
#check SlopeClique.good_integer_shear
#print axioms SlopeClique.good_integer_shear
#check SlopeClique.normalized_a
#print axioms SlopeClique.normalized_a
#check SlopeClique.normalized_b
#print axioms SlopeClique.normalized_b
#check SlopeClique.normalized_lower
#print axioms SlopeClique.normalized_lower
#check SlopeClique.normalized_upper
#print axioms SlopeClique.normalized_upper
#check SlopeClique.normalized_carrier
#print axioms SlopeClique.normalized_carrier
#check SlopeClique.normalized_intersects
#print axioms SlopeClique.normalized_intersects
#check SlopeClique.shear_line_point
#print axioms SlopeClique.shear_line_point
#check SlopeClique.norm_clique_equiv
#print axioms SlopeClique.norm_clique_equiv
#check SlopeClique.raw_nonpoint_optimum
#print axioms SlopeClique.raw_nonpoint_optimum
#check SlopeClique.raw_point_carrier
#print axioms SlopeClique.raw_point_carrier
#check SlopeClique.pointScan_clique
#print axioms SlopeClique.pointScan_clique
#check SlopeClique.pointScan_maximal
#print axioms SlopeClique.pointScan_maximal
#check SlopeClique.nonpoint_image_clique
#print axioms SlopeClique.nonpoint_image_clique
#check SlopeClique.nonpoint_image_weight
#print axioms SlopeClique.nonpoint_image_weight
#check SlopeClique.actual_nonpoint_subproblem
#print axioms SlopeClique.actual_nonpoint_subproblem
#check SlopeClique.general_raw_optimum
#print axioms SlopeClique.general_raw_optimum
