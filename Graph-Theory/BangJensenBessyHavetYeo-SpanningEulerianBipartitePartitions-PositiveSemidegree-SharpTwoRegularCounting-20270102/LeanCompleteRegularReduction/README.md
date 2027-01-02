# Complete finite 2-regular positive-crossing reduction, including actual strong connectivity

This is the final finite mathematical reduction of Theorem 1 and equation (5) in [the source paper](https://github.com/blakestone-x/math/blob/08ec9b6aefc598466d1252ed6e3eb01bf8467bc1/Graph-Theory/BangJensenBessyHavetYeo-SpanningEulerianBipartitePartitions-PositiveSemidegree-SharpTwoRegularCounting-20270102/proof.md), strengthening the previously formalized rooted gadget, original SAT construction, and regularization packages. It proves the literal finite graph, its actual reachability, exact regularity, the existence equivalence and the unordered counting multiplier.

The final actual theorem `PositiveEuler.regular_sat_complete` applies to any finite nonempty variable type X and finite clause type Y with decidable equality and any three-variable clause map `clauses : Y → Fin 3 → X`. The final graph `regularSatGraph clauses` is a finite simple oriented digraph, with no loops, repeated arcs or opposing arcs by its verified graph structure. The theorem states:

* Every vertex has both in- and out-degree exactly two.
* Every ordered pair of graph vertices is related by actual directed reachability (reflexive transitive closure of the literal outgoing adjacency relation).
* There exists a positive balanced crossing coloring if and only if the source Boolean exact-one formula has a satisfying assignment.
* The number of actual unordered feasible partitions (the quotient of feasible Boolean vertex colorings by global complement) is exactly `2^(|X|+5|Y|) · #SatSolutions(clauses)`.

The theorem includes the source distinct-variable per-clause case. `regular_sat_finite` proves finiteness of the actual graph vertex type. `sat_graph_vertex_card` proves that the unregularized graph has exactly `18|X|+72|Y|+10` vertices, and `regular_sat_vertex_bound` proves that the final regularized graph has at most twelve times that many vertices.

The graph strong connectivity proof is not assumed: the directed cycle of variable occurrence copies provides paths both ways between arbitrary copies, all four ports of a row are joined by directed paths through its original and balancing rows, and every source row meets the reference variable. The exact 12-vertex gadget's root-to-port and port-to-root reachability is proved by literal directed paths; attachment maps these paths into the regularized graph.

The complexity-class conclusion, including the externally credited #P-completeness of positive exact-one SAT, polynomial-time encoding and easy-degree-one decision procedure, is not itself formalized in a computational-machine model. The entire finite mathematical reduction on which the hardness theorem rests, including its linear output-vertex bound, is proved.

Lean 4.30.0-rc1; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Exact sibling dependencies:
* `LeanRootedRegularityGadget`, source-manifest SHA256 `1b1b3eccf691a805d3922f1aceff760bbb514d8baf84175549aad483783605ff`.
* `LeanExactCoreReduction`, source-manifest SHA256 `750f383e9e4d2b3d6bc414c778d90865484912a21228fcfb73f27f0b60462419`.
* `LeanExactAttachment`, source-manifest SHA256 `74a02d47a043a033453d58c428f4ad95567c70f6f7914bb7c74f0fca58093a85`.

After obtaining the pinned Mathlib build cache, run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. The sibling paths can be overridden with GADGET_ROOT, CORE_ROOT, ATTACH_ROOT. The script checks exact file manifests, rebuilds all 106 dependency and 35 new declarations, compares separate fresh-import axiom reports, and rejects warnings, errors, and nonstandard axioms.
