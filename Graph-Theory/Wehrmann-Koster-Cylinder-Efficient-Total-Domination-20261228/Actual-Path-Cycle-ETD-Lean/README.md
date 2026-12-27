# Fully Lean-verified efficient total domination of actual cylinder graphs

The entire first Wehrmann–Koster §6 cylinder question and the all-positive-multiplicity strengthening are formally proved for actual Mathlib Cartesian product path/cycle graphs. `actualCylinder_ETD_classification` states directly the existence of a subset whose intersection with each vertex's neighbor finset has cardinal k iff the stated divisibility and height cases. Includes both necessity and explicit construction, actual row count recurrence, odd/4-periodic and even modular sawtooth positive patterns, disjoint shift for multiplicity two, and exact graph-neighborhood equivalence. Fresh independent combined replay 64 distinct checked theorem reports, standard Lean axioms only; no admissions. The separate injective chromatic and total-domatic classifications remain written proofs, not claimed Lean-complete by this module.

[Core](CylinderETD.lean) · [Actual graph theorem](CylinderETDGraph.lean) · [Importer](Check.lean) · [Build](build.sh) · [Root replay](Root-Replay.md)

Set `LEAN_BIN` to pinned Lean 4.30.0-rc1 and `CYLINDER_ETD_DEPS` to the exact pinned prebuilt Mathlib package directory from `build.sh`. Execute `bash build.sh` (validates revisions and compiles fresh objects). No public CI claim.
