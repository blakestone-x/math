import UniformAttain
import GeneralIID
import GeneralUpper
import ClockMeasure
import GeneralMeasure
import Threshold
import Deficit
import IID
import Averaging
import Mixture
import Transition
import TwoLayer
import Attainment
import LatePatterns
import PatternWeights
import Count
import ActualUpper
import ActualAttainment

#print axioms Conformal.total_mono
#print axioms Conformal.total_right
#print axioms Conformal.total_endpoint
#print axioms Conformal.feasible_nonempty
#print axioms Conformal.feasible_bddBelow
#print axioms Conformal.threshold_mem
#print axioms Conformal.threshold_le
#print axioms Conformal.threshold_bounds
#print axioms Conformal.threshold_value
#print axioms Conformal.threshold_empty
#print axioms Conformal.total_erase_add
#print axioms Conformal.earliest_bound
#print axioms Conformal.holdout_upper
#print axioms Conformal.deficit_nonneg
#print axioms Conformal.singleton_loss
#print axioms Conformal.pair_holdout
#print axioms Conformal.earliest_other_small
#print axioms Conformal.late_singleton_threshold
#print axioms Conformal.star_pair_deficit
#print axioms Conformal.pair_nonneg
#print axioms Conformal.star_subset_pairs
#print axioms Conformal.star_image_injective
#print axioms Conformal.star_sum_lower
#print axioms Conformal.deterministic_subset_deficit
#print axioms Conformal.sum_prod_full
#print axioms Conformal.normalized_weight
#print axioms Conformal.weight_nonnegative
#print axioms Conformal.restricted_product
#print axioms Conformal.restricted_sum
#print axioms Conformal.pair_marginal
#print axioms Conformal.iid_pair_expected
#print axioms Conformal.expected_mono
#print axioms Conformal.expected_add
#print axioms Conformal.expected_div
#print axioms Conformal.expected_const
#print axioms Conformal.threshold_single
#print axioms Conformal.pair_deficit_eq
#print axioms Conformal.iid_pair_deficit
#print axioms Conformal.iid_pair_sum
#print axioms Conformal.expected_deficit_nonneg
#print axioms Conformal.iid_expected_subset_deficit
#print axioms Conformal.binWeight_nonneg
#print axioms Conformal.low_fractional_upper
#print axioms Conformal.low_fractional_binomial_upper
#print axioms Conformal.n3_condition_iff
#print axioms Conformal.exact_example_value
#print axioms Conformal.pairMix_deriv
#print axioms Conformal.tripleMix_deriv
#print axioms Conformal.exact_n3_transition_derivative
#print axioms Conformal.derivative_closed
#print axioms Conformal.above_transition_choice
#print axioms Conformal.below_transition_nonpositive
#print axioms Conformal.positive_deriv_improves
#print axioms Conformal.n3_strictly_improvable
#print axioms Conformal.two_before_first
#print axioms Conformal.two_middle
#print axioms Conformal.two_after_second
#print axioms Conformal.two_before_second_lower
#print axioms Conformal.single_two_threshold
#print axioms Conformal.two_terms_lower
#print axioms Conformal.two_layer_pair
#print axioms Conformal.two_layer_top_three
#print axioms Conformal.two_layer_many
#print axioms Conformal.singleton_to_pair_total
#print axioms Conformal.triple_holdout_formula
#print axioms Conformal.pair_earliest_end
#print axioms Conformal.pair_threshold_after_late_start
#print axioms Conformal.pair_threshold_at_late_start
#print axioms Conformal.one_late_early_end
#print axioms Conformal.one_late_one_departed
#print axioms Conformal.one_late_both_departed
#print axioms Conformal.one_late_pair
#print axioms Conformal.one_late_pair_early_departed
#print axioms Conformal.one_late_pair_early_survives
#print axioms Conformal.one_late_none_departed
#print axioms Conformal.one_late_pair_average
#print axioms Conformal.one_late_triple_average
#print axioms Conformal.type_count_n3
#print axioms Conformal.n3_baseline_value
#print axioms Conformal.n3_strictly_beats_baseline
#print axioms Conformal.active_flags
#print axioms Conformal.flags_active
#print axioms Conformal.active_injective
#print axioms Conformal.active_weight
#print axioms Conformal.binomial_active_count
#print axioms Conformal.mask_total
#print axioms Conformal.mask_threshold
#print axioms Conformal.mask_holdout
#print axioms Conformal.active_empty_holdout
#print axioms Conformal.active_single_holdout
#print axioms Conformal.expected_holdout_deficit
#print axioms Conformal.pairDelta_nonneg
#print axioms Conformal.Δpair_nonneg
#print axioms Conformal.conditional_count_upper
#print axioms Conformal.count_expectation
#print axioms Conformal.count_cap_sum_upper
#print axioms Conformal.actual_iid_low_upper
#print axioms Conformal.two_layer_all_counts
#print axioms Conformal.base_count_sum
#print axioms Conformal.exact_two_layer_flag_expectation
#check Conformal.deterministic_subset_deficit
#check Conformal.actual_iid_low_upper
#check Conformal.exact_two_layer_flag_expectation
#check Conformal.n3_strictly_beats_baseline

#print axioms Conformal.integral_pair_deficits
#print axioms Conformal.general_expected_subset_deficit
#check Conformal.general_expected_subset_deficit

#print axioms Conformal.general_iid_subset_deficit
#print axioms Conformal.general_pair_expected
#print axioms Conformal.general_holdout_deficit
#print axioms Conformal.general_conditional_count_upper
#print axioms Conformal.general_iid_low_upper
#print axioms Conformal.no_tie_prod
#print axioms Conformal.atomless_pair_no_tie
#print axioms Conformal.exact_clock_law_attainment
#check Conformal.general_iid_low_upper
#check Conformal.exact_clock_law_attainment
#print axioms Conformal.product_pair_preserving
#print axioms Conformal.product_law_low_upper
#print axioms Conformal.clip_bounds
#print axioms Conformal.clip_eq
#print axioms Conformal.clockA_pos
#print axioms Conformal.clockB_lt_one
#print axioms Conformal.clock_sep
#print axioms Conformal.raw_unit_support
#print axioms Conformal.uniform_array_support
#print axioms Conformal.uniform_array_distinct
#print axioms Conformal.explicit_uniform_iid_attainment
#check Conformal.product_law_low_upper
#check Conformal.explicit_uniform_iid_attainment
