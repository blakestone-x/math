# Finite-diversity embedding: integrated Lean proof

The six modules establish the explicit bound for every nonempty finite diversity, using the classical graph-Steiner cut embedding theorem as the sole external mathematical input.

- DiversityCap.lean (27 declarations): finite cut-mixture capping, independent selection, fair labels and the universal factor.
- DiversityHypergraph.lean (56): hypergraph cover, sparse spanning, cheap contraction, quotient path lifting, dyadic thresholds and cut aggregation.
- DiversityRepresentation.lean (7): actual finite diversity axioms and complete weighted hypergraph representation.
- DiversityClusters.lean (23): large-edge clustering and graph-Steiner reduction.
- DiversityContraction.lean (24): certified contraction and lift, with additive cut control.
- DiversityUnweighted.lean (10): actual unweighted embedding and optimized scale choice.

The endpoint theorem `DiversityHypergraph.finite_diversity_optimized_from_graph` gives nonnegative cut weights for every finite diversity, with distortion bounded by 32 c sqrt(n (18 sqrt(n(L+1)) + 2)), where c = 2/(1-exp(-1)) and L is the ordinary graph-Steiner distortion. The input `GraphSteinerInput n L` is the classical graph-Steiner theorem (Bryant–Tupper 2017, Theorem 2); taking L=O(log n) yields O(n^(3/4)(log n)^(1/4)). The classical graph-Steiner theorem itself is not formalized here.

[Weighted embedding paper](https://github.com/blakestone-x/math/tree/6d09ec569ab7db6bd2a5e50e395410d83d2eef87/Geometry/BryantTupper-Kaminski-AllWeightedDiversityEmbedding-SublinearNThreeQuartersLogQuarterUpper-20261230).

Build with `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh`.
