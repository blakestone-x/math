# Actual finite MSVC histogram algorithm and exact optimum in Lean

Eight proof modules plus standalone importer, independent fresh replay using pinned Lean 4.30.0-rc1 and exact Mathlib/dependencies. 106 declarations, 212 axiom reports, standard axioms or fewer; zero warnings/admissions. Root replay SHA-256 `db40b28331eb8d71c271841df357f3a2d1a2ec394316ae26f36fd9d3e3b9c9f4`.

- Literal finite graph edge assignments and loads, exact positive load histogram, local DP transitions and arbitrary join gluing (certified recursive Trace conditions include disjoint forgotten/edge sets and active endpoint assumptions).
- Actual deduplicated Finset table equals all realizable orientation states, `finiteTable_exact`.
- Minimum root histogram score equals genuine minimum-sum vertex cover objective with an attaining vertex permutation, `root_optimal`.
- Exact state-count injection `state_count_bound` ≤ active product of (degree+1) times sum of Mathlib Nat.Partition cardinalities through original edge count.

The source simple undirected graph is represented by one ordered endpoint pair per edge. The finite algorithm math permits also reversed duplicates as distinct entries. Conversion of nice tree decomposition to certified Trace, weighted treewidth, asymptotic partition estimate, machine runtime and extracted executable remain unformalized prose. FiniteTable uses classical extensional equality. The full 2^{O_H(√n)} algorithm theorem is NOT itself formally verified. No external peer review claim.

Build using `bash build.sh` with `LEAN_BIN`, `CLONECHAIN_DEPS` (exact pins in script). [Author log](author-build.log) · [Independent root log](root-build.log).
