# Lean verification: half-block threshold rank amplification

Verified 12 declarations under Lean 4.30.0-rc1 and pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The proof module and separately compiling importer passed; 24 axiom reports are standard only. No admissions or extra axioms.

The checked mathematics includes arbitrary interleaved threshold rounding, existence and distinctness of half-block thresholds, lower bounds on selected/unselected half sizes, codimension-one vector completion, union rank loss, the exact threshold rank inequality with additive loss at most number of groups plus one, and the binary three-word weight identity and half-block obstruction.

The per-group half-spanning construction using finite-field trace and conditional expectation, tensor-product rank scaling, cost identities, and the overall NP-completeness and inapproximability reductions are independently audited prose rather than a full Lean proof.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` with compiled Mathlib and other libraries at the dependency commits specified by the script. It builds Full.lean and then separately imports it in Check.lean.
