# Lean-verified generic weighted automata certificate soundness

Seven actual Lean theorems, 14 axiom reports (only propext and Quot.sound), no admissions or new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Fresh proof module and standalone importer both exit 0, no warnings.

For arbitrary commutative rings/modules and control/action types, finite generator sets for each discrete state define submodule envelopes. From explicit generator-level coefficient representations of initial rows and state-specific linear transition images, and zero output on accepting generators, the theorem proves zero output for every arbitrary finite accepted word. This is a genuine induction through linearity and spans, rather than assuming already reachable rows vanish. Finiteness of the ring or entire control set is not needed for this soundness theorem.

This formally verifies the abstract finite certificate implication used in Han Conjecture 2.19. The specific 5,145-dimensional transition matrices, their generated row lists/modular reductions, all-word exact JavaScript checks and analytic Hankel reduction remain independent reproducible computation and prose, **not kernel-verified concrete data or an end-to-end Lean proof**.

Build with previously prepared pinned packages and their compiled libraries: `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Script checks dependency commits then builds proof and standalone importer from fresh objects. Local replay, not public CI or clean dependency-fetch claim.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Replay](verification.txt).
Full source SHA-256 `30df0a957a37975203851cbe40b38486aac5d94d241f4179018ff1b8129ae50f`.
