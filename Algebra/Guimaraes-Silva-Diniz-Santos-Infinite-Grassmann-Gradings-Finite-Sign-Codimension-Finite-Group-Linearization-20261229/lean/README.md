# Lean-verified finite-group averaging and finite-order filtered algebra core

13 actual Lean theorem declarations, 26 standard-or-fewer axiom reports across fresh Full and standalone Check. No admissions/new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

Generic additive group cocycle Reynolds averaging over a ring/module with invertible group order gives explicit coboundary, and equivariant lift averaging. Two-sided finite Neumann inverse over arbitrary noncommutative rings. A bounded filtration raised by T−1 gives nilpotence, bijectivity and actual algebra equivalence. finite_order_filtered_identity proves finite-order map with order invertible and identity on associated quotients of an arbitrary separated descending filtration is the identity, with neither bounded length nor finite-dimensionality required.

Exterior-specific center, parity retraction/kernel derivation construction, finite coordinate change and nilpotent ideal support remain prose, not an end-to-end exterior grading theorem Lean claim. The both-infinite tangent eigenspace case is not claimed.

Build with prepared pinned packages and compiled libraries: `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Dependency commits checked, fresh module and standalone importer. Local replay, not public CI.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Replay](verification.txt).
Full SHA256 `0e68a0e30c0a182eda8548fccb912d017c8df35e537073962c69592c6633fa5e`.
