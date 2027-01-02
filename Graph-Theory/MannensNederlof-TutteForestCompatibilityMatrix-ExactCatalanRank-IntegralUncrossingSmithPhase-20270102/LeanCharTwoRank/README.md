# Exact characteristic-two rank of the forest compatibility matrix

This formalizes the independent characteristic-two proof in Section 5 of the [parent manuscript](https://github.com/blakestone-x/math/tree/5899e0404aeb19ada781cd21a247d3c7a3fa6521/Graph-Theory/MannensNederlof-TutteForestCompatibilityMatrix-ExactCatalanRank-IntegralUncrossingSmithPhase-20270102). The matrix is indexed by all actual equivalence relations on `Fin (n+1)`. The block count is the cardinality of the literal quotient, with partition rank equal to the number of vertices minus the block count; compatibility is equality of the two ranks' sum with the rank of their join. 

`ForestRank.incidence_eq_ker`, `incidence_finrank` and `incidence_sup` prove for any field that the span of within-block coordinate differences is the kernel of quotient-coordinate pushforward, has the stated dimension, and takes joins to submodule sums. The characteristic-two matrix is the exact indicator Gram matrix of the incidence spaces on the global sum-zero incidence space. Star partitions give the disjointness matrix on Boolean subsets; its explicit inverse is proved by the binary tensor product calculation. The final theorem is

```lean
theorem forest_rank_char_two (n : ℕ) :
    (ForestMatrix (ZMod 2) n).rank=2^n
```

Hence the rank on every positive number of labels m is 2^(m-1), independently of the classical meander determinant and the recent special Smith input cited in the manuscript. The characteristic-zero Catalan rank, integral uncrossing, and other characteristics are not asserted by this package.

Pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` for 21 source reports and matching fresh-import reports.
