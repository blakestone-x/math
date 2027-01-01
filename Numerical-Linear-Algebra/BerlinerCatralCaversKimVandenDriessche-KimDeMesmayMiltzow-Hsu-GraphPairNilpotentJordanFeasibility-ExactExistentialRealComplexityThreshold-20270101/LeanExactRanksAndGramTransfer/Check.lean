import JordanCompression
open Matrix
open scoped BigOperators

#print axioms JordanPair.companion
#print axioms JordanPair.gramA
#print axioms JordanPair.gramB
#print axioms JordanPair.triangular
#print axioms JordanPair.changeBasis
#print axioms JordanPair.changeInv
#print axioms JordanPair.change_left_inv
#print axioms JordanPair.change_right_inv
#print axioms JordanPair.change_det
#print axioms JordanPair.changeInv_det
#print axioms JordanPair.companion_intertwine
#print axioms JordanPair.companion_similarity
#print axioms JordanPair.companion_pow
#print axioms JordanPair.lowerLeft
#print axioms JordanPair.triangular_sq
#print axioms JordanPair.triangular_cube
#print axioms JordanPair.triangular_four
#print axioms JordanPair.companion_four
#print axioms JordanPair.pencil_factor
#print axioms JordanPair.blockRangeEquiv
#print axioms JordanPair.block_diag_rank
#print axioms JordanPair.block_off_rank
#print axioms JordanPair.companion_kernel_iff
#print axioms JordanPair.companionKernelEquiv
#print axioms JordanPair.companion_rank
#print axioms JordanPair.rank_neg_real
#print axioms JordanPair.companion_pow_rank
#print axioms JordanPair.lowerLeft_rank
#print axioms JordanPair.gramB_rank
#print axioms JordanPair.squarezero_ranks
#print axioms JordanPair.bipartiteN
#print axioms JordanPair.bipartiteN_square
#print axioms JordanPair.bipartiteN_rank
#print axioms JordanPair.bipartiteA
#print axioms JordanPair.bipartiteB
#print axioms JordanPair.bipartiteA_rank
#print axioms JordanPair.exact_bipartite_jordan_ranks
#print axioms JordanPair.appendRow
#print axioms JordanPair.row_span_basis_missing
#print axioms JordanPair.appendRow_rank
#print axioms JordanPair.appendRow_gram
#print axioms JordanPair.gram_rank_padding
#print axioms JordanPair.exactCrossPattern
#print axioms JordanPair.exactBPattern
#print axioms JordanPair.exact_cross
#print axioms JordanPair.exact_B
#print axioms JordanPair.gram_companion_exact_witness
#print axioms JordanPair.incidence_invariance
#print axioms JordanPair.transformed_nonzero
#print axioms JordanPair.nonparallel_from_incidence
#print axioms JordanPair.square_sum_factor
#print axioms JordanPair.cross_sum_divisible
#print axioms JordanPair.square_sum_exact_order
#print axioms JordanPair.jordanRank
#print axioms JordanPair.blockCount
#print axioms JordanPair.jordan_rank_formula
#print axioms JordanPair.exact_jordan_partition_counts
#print axioms JordanPair.quadratic_linear_vanish
#print axioms JordanPair.quadratic_compression_zero
#print axioms JordanPair.quadratic_at_zero_psd
#check JordanPair.companion_kernel_iff
#check JordanPair.exact_bipartite_jordan_ranks
#check JordanPair.gram_rank_padding
#check JordanPair.gram_companion_exact_witness
#check JordanPair.exact_jordan_partition_counts
#check JordanPair.square_sum_exact_order
#check JordanPair.quadratic_compression_zero
