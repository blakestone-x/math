# Q073 perfect-compatibility variant: actual literal graph mathematical reduction in Lean 4

The previous [stronger perfect-compatibility proof](../Perfect-Compatibility.md) now has a complete finite mathematical graph reduction, from arbitrary 3-CNF with three occurrence slots per clause (standard padding external) to fair maximum-weight matching. The source mathematical formulation is verified; this is not a clinical recommendation and not a formal complexity-class inference.

- `Cycle.lean`, `Clause.lean`, `Global.lean`: actual cycle and clause matching constraints, welfare and fairness, literal ports and component coupling.
- `Preprocess.lean`: exact occurrence-copy transformation and original satisfiability iff.
- `Dummy.lean`, `Exact.lean`: actual exact two-vertex country fibers, dummy K2 components, fixed weights 48/54, efficient target and exact output size.
- `Graph.lean`, `GraphFinal.lean`: literal edge endpoints, exact incident lists, generic arbitrary edge occupancy matching and actual weighted utility per country; theorem `Kidney.source_graph_reduction` gives original 3-CNF SAT iff there exists an actual maximum-welfare matching with all country deviations ≤6. `Kidney.generic_max_perfect` and `Kidney.incident_degree_bound` establish every welfare maximum perfect and degree at most three.
- `Simple.lean`: no loops/duplicate edge directions, bipartite, all edges within tagged components, each component fiber injects into Fin16. `CheckKidney.lean` and `CheckSimple.lean`: standalone importers.

All nine modules and both standalone importers passed an independent fresh pinned build. 227 declarations/projections, 454 local/importer axiom reports: 206 standard three, 130 propext + Quot.sound, 12 propext, 4 Quot.sound, 102 none. No warnings or admissions. See [director build log](director-build.log). Exact input/output representation, component proofs, welfare optimum and SAT equivalence are machine-checked; polynomial machine runtime, NP membership/completeness inference, standard 3-CNF padding and planar drawing are not formalized. The original proof and novelty status remain separately described.

Reproduce with `bash build-all.sh`, pointing `CLONECHAIN_DEPS` and `LEAN_BIN` to pinned Mathlib/toolchain (script verifies commit pins). [SHA256SUMS](SHA256SUMS).
