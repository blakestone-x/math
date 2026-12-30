# Three partition matroids: a linear fairness gap in the true convex hull

The theorem `ThreeMatchings.full_three_partition_counterexample` constructs three capacity-one partition matroids as actual Mathlib matroid objects on a tagged ground set of cardinality 200m, for every positive integer m. The all-half vector is exactly the average of the two feasible complete sides, hence lies in the actual convex hull of indicators of common independent sets. Nevertheless every common independent set has deficit strictly greater than the ground-set cardinality divided by 200 in at least one of the two unit-weight colors.

The existence proof uses exact finite permutation counting and a binomial bound, not probabilistic axioms or numerical experiments. This is the three-matroid lower theorem of the [companion paper](../../README.md); the general b-matching and strongly base-orderable two-matroid upper results are separate.

[Lean source](ThreeMatchings.lean) · [Build](build.sh) · [Supporting records](VERIFICATION.md)
