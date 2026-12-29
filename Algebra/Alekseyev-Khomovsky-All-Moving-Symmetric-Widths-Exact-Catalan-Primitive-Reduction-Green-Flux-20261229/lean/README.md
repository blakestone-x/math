# Lean-verified moving Green flux and symplectic gauge

13 actual Lean declarations, 26 standard-or-fewer root reports from a fresh proof module and standalone importer. No admissions or new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

Actual finite symmetric cut-flux difference and conservation from both homogeneous pivot equations, over arbitrary commutative rings. Literal Ω,D,J block identities and determinant; nonzero triangular diagonal implies invertible gauge over a field; inverse and exact moving symplectic transfer under the covariance premise. J inverse/nondegenerate Ω. Principal first-half minor determinant 1 and all mixed-column first-half minors zero, establishing the coefficient-support algebra. Full band local arbitrary-initial recurrence, main finite-Maya similarity, exterior functor, Lefschetz primitive splitting, Catalan rank and determinant recurrence remain prose.

Build with prepared pinned packages and their compiled libraries: `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Script checks package pins and compiles fresh proof/importer. Local pinned replay, not public CI or clean dependency download.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Replay](verification.txt). Full SHA256 `d4f2dc24d03691a4eab42f7cb48bd0cd7f98b685dcc92f7555fb2b8252c886a7`.
