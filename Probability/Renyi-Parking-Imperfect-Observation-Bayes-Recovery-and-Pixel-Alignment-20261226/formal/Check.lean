import Staircase
import Observation
import Compression

-- Quantization.lean
#print axioms Quantization.residue_range
#print axioms Quantization.decomposition
#print axioms Quantization.slack_eq
#print axioms Quantization.residual_error
#print axioms Quantization.error_lt
#print axioms Quantization.excess_balance
#print axioms Quantization.excess_forward
#print axioms Quantization.excess_backward
#print axioms Quantization.excess_nonneg
#print axioms Quantization.report_eq_code
#print axioms Quantization.estimate_eq
#print axioms Quantization.in_band
#print axioms Quantization.band_separation
#print axioms Quantization.reported_order
#print axioms Quantization.true_order
#print axioms Quantization.code_iff
#print axioms Quantization.compatible_length
#print axioms Quantization.compatible_nodup
#print axioms Quantization.mem_compatible
#print axioms Quantization.compatible_iff
#print axioms Quantization.translated_iff
#print axioms Quantization.compatible_exists
#print axioms Quantization.feasible_iff
#print axioms Quantization.reflect_bin
#print axioms Quantization.reflect_report
#print axioms Quantization.reflect_code
#print axioms Quantization.reflect_count
#print axioms Quantization.recover_origin
#print axioms Quantization.origins_length
#print axioms Quantization.origins_nodup
#print axioms Quantization.mem_origins
#print axioms Quantization.nested_div
#print axioms Quantization.nested_photograph
#print axioms Quantization.no_local_coarsener
#print axioms Quantization.boundary
#print axioms Quantization.alignment_necessary
#print axioms Quantization.shifted_bin
#print axioms Quantization.aligned_map
#print axioms Quantization.factor_iff

-- MinimumSpan.lean
#print axioms Quantization.window_range
#print axioms Quantization.span_formula
#print axioms Quantization.minimum_bound
#print axioms Quantization.minimum_iff
#print axioms Quantization.minOrigins_length
#print axioms Quantization.minOrigins_nodup
#print axioms Quantization.mem_minOrigins
#print axioms Quantization.phase_carry
#print axioms Quantization.minimum_split
#print axioms Quantization.minimum_mass
#print axioms Quantization.origins_eq_multiplicity
#print axioms Quantization.before_carry
#print axioms Quantization.after_carry
#print axioms Quantization.split_symmetry
#print axioms Quantization.minimum_halves
#print axioms Quantization.split_bound
#print axioms Quantization.interior_count
#print axioms Quantization.large_count_formula
#print axioms Quantization.large_count_bound

-- Bayes.lean
#print axioms Bayes.score_bound
#print axioms Bayes.pullback
#print axioms Bayes.attainable
#print axioms Bayes.score_le
#print axioms Bayes.value_mono
#print axioms Bayes.change_score
#print axioms Bayes.optimal_iff
#print axioms Bayes.no_loss_iff
#print axioms Bayes.strict_loss_iff
#print axioms Bayes.binary_value
#print axioms Bayes.binary_comparison

-- Observation.lean
#print axioms Observation.nested_mono
#print axioms Observation.nested_no_loss
#print axioms Observation.aligned_mono
#print axioms Observation.universal_iff
#print axioms Observation.strict_witness
#print axioms Observation.nonnested_examples

-- Compression.lean
#print axioms Compression.reduce_count
#print axioms Compression.reduce_product
#print axioms Compression.reduce_votes
#print axioms Compression.reduce_value
#print axioms Compression.split_advantage

-- Staircase.lean
#print axioms Staircase.powers_sparse
#print axioms Staircase.Sparse.mono
#print axioms Staircase.Sparse.inj
#print axioms Staircase.positive
#print axioms Staircase.pair_unique
#print axioms Staircase.cost_separated
#print axioms Staircase.cost_unique
#print axioms Staircase.difference_unique
#print axioms Staircase.differences_unique
#print axioms Staircase.powers_unique
#print axioms Staircase.mem_strip
#print axioms Staircase.mem_row
#print axioms Staircase.mem_triples
#print axioms Staircase.strip_nodup
#print axioms Staircase.row_nodup
#print axioms Staircase.triples_nodup
#print axioms Staircase.row_count
#print axioms Staircase.exact_count
#print axioms Staircase.triple_count
#print axioms Staircase.distinct_costs
#print axioms Staircase.distinct_pairs
#print axioms Staircase.joint_unique
#print axioms Staircase.minimum_bound
#print axioms Staircase.sharp_minimum_count
#print axioms Staircase.four_letters
#print axioms Staircase.single_boundary
#print axioms Staircase.four_table
