# Kernel-checked PAU-HC line-graph triangle expansion

This supplement proves the finite graph and clue-cost transfer underlying the paper's answer to the line-graph question of Nagao–Ono–Seto–Umebayashi, arXiv:2612.18364v1. The classical triangle expansion (Munaro) and the source hardness theorems are properly credited. Planar embedding and complexity-class/ETH inferences remain prose.

## Actual modeled input and output

Finite vertex type V and edge-token type E, with an oriented pair of endpoints per edge (orientation is only a naming convention; adjacency and connectivity are undirected). The degree of a vertex is the cardinality of its incident edges. `fromEnds` constructs the port structure from the ordinary hypotheses of no loops and exactly three edges incident at every vertex, choosing a bijection of each incidence set with Fin 3. All finite simple cubic graphs therefore admit this exact encoding; parallel old edges are not even needed to be excluded in the formal transfer. The new vertex type is V×Fin 3, and new edge tokens are E ⊕ (V×Fin 3). The first kind connects the two original edge ports. The second kind (v,i) connects the other two vertices of triangle v, with cyclic labels i+1 and i+2.

`new_adjacent_line` proves that precisely this graph is the line graph of the one-subdivision, whose edges are the half-edge port tokens and whose endpoints are the old vertex and the fresh original-edge subdivision vertex. `new_no_loop` and `new_unique_edge` prove simplicity, `expanded_cubic` proves degree three, and `expanded_cardinality`, `expanded_edge_count` prove 3|V| vertices and 9|V|/2 edges. `lift_decomposition` proves all bag coverage, edge coverage, connected occurrence and size conditions after replacing each bag vertex by three ports, with width 3(w+1)-1 on the same unchanged index relation. This applies to a tree or path index.

## Hamiltonian bijection and exact clue theorem

The predicate `Hamiltonian` is an actual edge set with every vertex of degree two and all vertices connected by the equivalence closure of the selected endpoint relation, i.e. the undirected graph's connected spanning 2-regular subgraph. On the nonempty simple graphs in the source this is precisely a Hamiltonian cycle (the vacuous empty-set convention is not relevant to the paper's cubic instances).

* `local_degree_classification`, `local_hamiltonian` establish the exact triangle pattern from the local degree equations and exclude the no-external-edge isolated triangle by graph connectivity. Each triangle uses two external and two internal edges.
* `project_hamiltonian`, `expand_hamiltonian`, `project_expand`, `expand_project` prove both directions and mutual inverses with the actual graph degree and component relation, yielding `exact_hamiltonian_bijection` on distinct edge sets, not orientations or derivations.
* `exact_clue_membership` verifies the same-polarity membership identity for every edge, external or internal: internal edge (v,i) has the same membership bit as original edge at port (v,i), external edge maps to itself.
* `map_survivor_equiv`, `lift_survivor_equiv`, `map_count`, `lift_count` give exact survivor-count equivalences for any clue sets; `positive_map_legal` proves legality of mapped sets whenever at least one cycle survives, and `lift_legal` is unconditional. The mapped cost is no greater, while lifting to external edges preserves cost exactly.
* `ordinary_cubic_cost_threshold` is the final theorem: for any of Include, Exclude, Mixed models, any predicate on survivor count excluding zero, and every natural budget, existence of a legal clue set within budget satisfying the target is equivalent before and after the explicit triangle expansion. This yields exact optimum (or both infeasible), including any fixed positive survivor count and uniqueness. The exclusion of zero is essential to the mapped-clue validity proof.

This is an actual finite reduction, not a statement conditional on an assumed Hamiltonian bijection or cost preservation. The finite Bool truth-table proofs are evaluated via ordinary kernel `decide`; no native_decide. No full Sigma2P/ETH theorem, runtime, or topological drawing is asserted in Lean. The mathematical paper supplies those arguments separately.

## Reproduce

Use Lean 4.30.0-rc1 commit `714601baf118066cbf3f282361339c6d06665b2a` and Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, with Mathlib's manifest-pinned dependencies and normal prepared Lake cache.

```bash
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/pinned/mathlib bash build.sh
```

If the packages reside outside Mathlib's default .lake/packages directory, supply MATHLIB_DEPS. The script checks dependency pins and tracked source cleanliness, compiles exact source into a fresh directory, then runs the separate importer and compares all 55 theorem names and axiom sets. Only subsets of propext, Classical.choice and Quot.sound are permitted. No public CI claim.
