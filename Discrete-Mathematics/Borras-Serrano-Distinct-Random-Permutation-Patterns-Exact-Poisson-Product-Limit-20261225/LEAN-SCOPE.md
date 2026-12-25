# BBGV finite independent-switch theorem — Lean 4.19.0

Kernel-checked theorem constructs exactly 2^m distinct subsets preserving both orders, assuming disjoint endpoints, no selected interior labels, and disjoint rank intervals in both orders. The no-nontrivial-order-preserving-cycle and fixed-anchor exclusion lemmas are checked too. The global all-map counting/exclusion, upper class-size equality and Poisson limiting distribution are **not** formally verified.

```sh
lean --version
lean -o IndependentSwitches.olean IndependentSwitches.lean
printf 'import IndependentSwitches\n#print axioms DistinctPatterns.independently_switched_patterns\n#print axioms DistinctPatterns.no_nontrivial_periodic_orbit\n#print axioms DistinctPatterns.fixed_anchor_not_between\n' | LEAN_PATH="$PWD" lean --stdin
```
Expected exit0, only standard axioms. [Exact source](IndependentSwitches.lean) and [receipt](LEAN-RECEIPT.md).
