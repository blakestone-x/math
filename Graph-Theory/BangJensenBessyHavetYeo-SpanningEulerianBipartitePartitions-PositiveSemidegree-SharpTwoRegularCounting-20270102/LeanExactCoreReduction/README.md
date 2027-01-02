# Exact positive balanced-crossing SAT counting reduction

This formalizes the actual finite graph construction and exact counting multiplier of §§2–3, equation (5), of [the source theorem](https://github.com/blakestone-x/math/blob/08ec9b6aefc598466d1252ed6e3eb01bf8467bc1/Graph-Theory/BangJensenBessyHavetYeo-SpanningEulerianBipartitePartitions-PositiveSemidegree-SharpTwoRegularCounting-20270102/proof.md).

The finite graph `satGraph clauses` is a literal simple oriented digraph in the verified adjacency-list model. For any finite variable type X and clause type Y and any three-literal positive clause map `clauses : Y → Fin 3 → X`, its vertices, arcs and pinned reference root are explicit. Each bit has a cyclic copy chain containing all its occurrences and two dummy endpoints (equivalently the source equality chain plus its closing balancing row). The original rows and their sign-negated balancing rows and reference disequality four-cycle are exactly specified. Every vertex has equal in- and out-degree, with each degree one or two; graph simplicity, no loops and no opposite arcs are part of `Digraph`. No graph-structure premise is assumed.

Actual `sat_graph_exact_count` proves
```lean
Nat.card {z : CoreV (SatRow X Y) (Column (satSystem clauses)) → Bool //
      feasible (satGraph clauses) z ∧ z (satRoot clauses)=false} =
      2 ^ (Fintype.card X + 5 * Fintype.card Y) * Nat.card (SatSolutions clauses)
```
where `feasible` means crossing in- and out-degree are equal and strictly positive at every vertex, and `SatSolutions clauses` consists of Boolean assignments having exactly one true occurrence in every clause. `sat_graph_iff` proves the exact existence equivalence. In particular the source distinct-variable special case holds. The proof constructs a bijection between pinned graph colorings and row solutions with independent row choices, proves all copies along a variable cycle equal, and proves exactly five mixed rows per clause and one per original variable. The exact count follows by finite sigma cardinalities.

This package establishes the complete max-semidegree-two finite reduction and pinned counting identity. The strong connectivity proof, unordered complement quotient, actual regularizing attachment and computational complexity transfer are not claimed by this package. The rooted gadget itself is proved in the adjacent dependency.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Requires the exact sibling `LeanRootedRegularityGadget` (source manifest SHA256 `1b1b3eccf691a805d3922f1aceff760bbb514d8baf84175549aad483783605ff`). The default sibling location can be overridden with `GADGET_ROOT`. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` after obtaining the pinned Mathlib cache. The checker independently rebuilds all 18 dependency reports and 51 new reports, matching each fresh import, and permits only standard Lean axioms.
