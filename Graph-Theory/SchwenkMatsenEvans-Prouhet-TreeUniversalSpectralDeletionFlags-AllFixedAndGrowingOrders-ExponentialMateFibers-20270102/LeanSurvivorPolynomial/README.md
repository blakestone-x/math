# Exact survivor dimension and polynomial-image certificates

This companion strengthens the actual recursive determinant profile count formalization in sibling `LeanActualDeterminantReadout` of the [tree universal spectral deletion flags manuscript](https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/proof.md).

* `actual_matrix_order`: for either parity, every actual recursively assembled marked matrix with label support J has order n satisfying n+|J|=1+2^{M−1}(1+33M), for M>0. The proof is by exact finite injection and survivor cardinality, disjoint child support split and recursive branch-index cardinality. There are no hidden multiplicity or dimension corrections.
* `deletedBranch_absent_parent_irrelevant`: a marked base branch whose root has been deleted has identical parent-present and parent-absent pencils, since no surviving vertex receives the root's parent increment.
* `actual_determinants_polynomial`: for every actual recursively assembled root profile, both determinant values and the boundary adjugate entry lie in the image of the full polynomial ring ℚ[x_0,x_1,…,z] inside its fraction field. The stronger theorem `parityActualBranch_polynomial` proves this entrywise for both full matrices, using the literal recursive blocks, attached rows, and reindexing. Thus the field-based equality concerns genuine degree-diagonal polynomial pencils, without any rational-function ambiguity.

This package is not a separate proof that the recursively assembled indices coincide with a separately specified global graph's survivor indexing; that graph reindex bridge is distinct.

Exact source dependencies: the four earlier siblings `LeanExactFiniteCore`, `LeanGradedCancellation`, `LeanLabelledAllocation`, `LeanTwoLevelComplete` and [sibling `LeanActualDeterminantReadout`](https://github.com/blakestone-x/math/tree/074af5065906236a5498d6841e8024c12191ad9d/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/LeanActualDeterminantReadout) (manifest 3feb7e9eec0205931f221796a642484402e14435d0bedc634d9a5e55e5129c62). All source manifests pinned in reproduction script.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`.
