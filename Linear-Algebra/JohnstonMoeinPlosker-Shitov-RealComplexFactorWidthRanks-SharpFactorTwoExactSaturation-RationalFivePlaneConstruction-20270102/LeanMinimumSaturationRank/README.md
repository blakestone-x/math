# General factor-width ratio saturation: exact rank-minimality and necessary direct sum

Source manuscript https://github.com/blakestone-x/math/blob/603e8e96f0e675d881c69df4f03da2f6dbf84e01/Linear-Algebra/JohnstonMoeinPlosker-Shitov-RealComplexFactorWidthRanks-SharpFactorTwoExactSaturation-RationalFivePlaneConstruction-20270102/proof.md.

Sibling dependencies LeanExactCertificate and LeanCompleteSharpWitness, exact manifest hashes c23ab01655a252dae549c1e2d1aa5b9eccf95062f8aeb4672137b9ae638c0367 and 9c88ffd4ddbd8f1bf99dcf724523cd064878bd86c6bffc002b234e7e5a692d15. Together these prove exact attainment of the general upper factor-two bound at rank five, and this companion proves rank five is least possible.

This package fully formalizes source Section 6, via a self-contained finite alternative to the continuous matrix-pencil boundary argument.

- realification_width_bound and complexification_width_bound: actual general real/complex factor transfer preserving all column support bounds, with exactly twice/unchanged column index cardinality. This is the established Johnston–Moein–Plosker inequality, not a new result.
- finite_two_column_perturbation: any nonzero finite family of symmetric 2×2 perturbation coefficients admits common nonzero scaling such that all perturbed identity blocks are PSD with exact two-column Cholesky factors, with a zero second vector in at least one chosen block. Proof uses explicit square root discriminants and a finite maximum, not an external spectral or compactness theorem.
- dependence_shortens: a dependence of the actual 3N symmetric coefficient matrices of the complex width-k columns gives an actual real width-k factor with exactly 2N−1 columns, preserving its Gram matrix. The zero column is removed and the rest are reindexed by Fin.
- saturation_independence: under the sharp real rank lower bound 2N, these actual coefficient matrices must be linearly independent.
- basis_coordinates: compression of those matrices through a basis of their common real vector span, proved on actual matrices, yields the upper-triangle dimension bound. upper_card proves that bound exactly.
- real_rank_le_complex_columns: real matrix rank is at most N from the complex factor, via a real range basis and linear independence of its complexification.
- saturation_dimension_bound: 3N≤r(r+1)/2, where r is Mathlib A.rank and N is Fintype.card J. Hypotheses are exactly a complex support-bounded Gram factor and the saturated lower bound that every real support-bounded factor of the same A has at least 2N columns.
- saturation_nonzero_rank_five: arbitrary nonzero A and the same hypotheses force 5≤A.rank. No assumed factor-width structure, nonzero coefficient independence, spectral decomposition, or rank-minimality is used.

This proves the exact general minimal-ordinary-rank result in addition to the prior exact rank-five witness. The arbitrary-multiples-of-five family (source Section 5) is still prose, not claimed formalized here.

Lean 4.30.0-rc1 with Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run pinned MATHLIB_ROOT and LEAN_BIN with bash build.sh; CERT_ROOT and WITNESS_ROOT override default sibling paths. Clean source and fresh-import axiom reports are compared across the exact three packages.
