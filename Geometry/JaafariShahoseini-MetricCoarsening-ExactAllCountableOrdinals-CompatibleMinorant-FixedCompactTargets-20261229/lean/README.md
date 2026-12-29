# Lean verification: matching metric and finite-path closure

Verified 13 declarations under pinned Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. The proof module and independently importing checker both compiled; all 26 axiom reports contain only standard Lean axioms. No admissions or extra axioms.

The checked statements establish the bounded matching-distance axioms, positive pointwise separation, eventual constancy of every Cauchy sequence, the hybrid base/clone chain cost, and the exact infimum of all finite chain costs on the base (zero precisely for reflexive-transitive relational closure, one otherwise). These are mathematical lemmas used in the ordinal construction, not finite numerical evidence.

The topological lower semicontinuous envelope, ordinal block recursion, perturbation by a compatible metric, and product-Cantor result remain independently audited prose. The full stabilization theorem is not Lean-formalized.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh`. The script verifies the exact dependency commits, compiles Full.lean, then compiles the fresh importer Check.lean. The package paths must contain compiled Mathlib and dependency libraries at the pinned commits displayed in the script.
