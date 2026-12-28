# Chordal Identification: actual mathematical reduction in Lean 4

The full finite Hitting Set decision and optimum-preserving correspondence is kernel-checked, under the exact replicated-gadget construction. Arbitrary original vertex identifications are represented by a labeling f, quotient adjacency is existential original adjacency between distinct labels, and cost is the sum of fiber-size minus one (equivalently vertex count minus image count). Unused labels are isolated.

- `Sound.lean`: arbitrary bags, touched cardinality, untouched triple, extracted hitting set.
- `Complete.lean`: constructive merge, exact cost, later-neighbor clique property.
- `Reduction.lean`: literal chordality (no induced cycles of length ≥4), exact C4 extraction, decision iff for L>2k, exact all-budget optimum transfer for L=2|U|+1 when each input set is nonempty.
- `CheckChordal.lean`: fresh standalone importer.

Actual statements `ChordalId.reduction`, `ChordalId.exact_optimum_transfer`, `ChordalId.exact_optimum_iff`, and `ChordalId.cost_eq_card_sub`. Neither input connectedness nor no induced holes longer than four is formalized here; those refinements, the identification sequence/partition correspondence, polynomial-time reduction encoding and standard complexity-class inference remain in the prose proof. No interval-identification result. No novelty or external peer-review claim from the kernel.

Fresh author and independent director builds on Lean 4.30.0-rc1 with pinned Mathlib dependencies: 47 explicit declarations, 94 local/importer axiom reports, 38 standard three, 32 propext+Quot.sound, 10 propext, 14 none; no admissions/warnings. All three modules and standalone importer EXIT0. Run `bash build.sh` with `LEAN_BIN` and `CLONECHAIN_DEPS` pointing to the pinned toolchain and dependency checkout; pins verified by script. [Proof](../Proof.md). [Independent replay log](director-build.log).
