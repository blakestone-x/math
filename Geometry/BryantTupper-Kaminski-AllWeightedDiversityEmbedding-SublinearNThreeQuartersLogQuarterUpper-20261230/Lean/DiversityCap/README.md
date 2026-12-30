# Lean proof of the weighted finite-diversity transfer theorem

The three modules formalize the transfer from the connected unweighted hypergraph theorem with distortion bound D to arbitrary finite diversities with bound 32c√(nD), where c=2/(1−e⁻¹).

- DiversityCap.lean: 27 declarations; finite explicit cut-mixture capping, independent selection, fair labels, exact universal factor.
- DiversityHypergraph.lean: 56 declarations; actual finite hypergraph cover and sparse spanning, cheap contraction, quotient path lifting, finite dyadic threshold sum, cut aggregation and optimal scale choice.
- DiversityRepresentation.lean: 7 declarations; actual finite diversity axioms, complete weighted hypergraph representation and direct theorem.

The final theorem `DiversityHypergraph.finite_diversity_transfer` explicitly assumes only `UnweightedInput n D`: a noncontracting unit-cost connected-hypergraph embedding with edge expansion D and actual connecting cover bounded by cut sum, for all vertex counts ≤ n. It constructs nonnegative finite cut weights with δ(A) ≤ σ(A) ≤ 32c√(nD) δ(A) simultaneously for every finite A.

This formalizes the entire weighted reduction in the [weighted embedding theorem](https://github.com/blakestone-x/math/tree/6d09ec569ab7db6bd2a5e50e395410d83d2eef87/Geometry/BryantTupper-Kaminski-AllWeightedDiversityEmbedding-SublinearNThreeQuartersLogQuarterUpper-20261230). The independently audited unweighted theorem D=O(√(n log n)) remains the substantive mathematical input not formalized in this package.

Build with `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh`.
