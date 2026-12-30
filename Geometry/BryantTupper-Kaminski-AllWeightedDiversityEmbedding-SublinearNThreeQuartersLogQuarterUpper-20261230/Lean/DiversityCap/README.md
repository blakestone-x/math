# Lean proof of finite cut-mixture capping

For any finite family of weighted cuts with nonnegative weights, the theorem constructs another explicit nonnegative finite cut mixture and bounds it simultaneously on every finite set A:

min(K, σ(A)) ≤ T_K(σ)(A) ≤ [2/(1−e⁻¹)] min(K, σ(A)), for K>0.

The theorem `DiversityCap.finite_cut_cap` includes the actual cut weights and exact factor. Independent Bernoulli selection, signature blocks, fair labels, the exponential inequality, and cut monotonicity and intersecting-subadditivity are formalized.

This proves the capping lemma in the [weighted embedding theorem](https://github.com/blakestone-x/math/tree/6d09ec569ab7db6bd2a5e50e395410d83d2eef87/Geometry/BryantTupper-Kaminski-AllWeightedDiversityEmbedding-SublinearNThreeQuartersLogQuarterUpper-20261230). The weighted dyadic graph reduction and global distortion bound remain in the paper.

Build with `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh`.
