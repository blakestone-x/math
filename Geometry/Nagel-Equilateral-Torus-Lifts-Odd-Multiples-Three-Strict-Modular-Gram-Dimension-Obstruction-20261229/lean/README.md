# Lean-verified modular Gram rank and generator obstruction core

Eight actual Lean theorems, 16 standard-or-fewer reports from two fresh pinned checks; no admissions or new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

Actual arbitrary-field rank m−1 of I+J when m>0 and m+1=0, exact kernel span of constants, and polarization over arbitrary commutative rings with 2 a unit. The principal-ideal-ring submodule generator theorem is proved by projection/lift/zero insertion induction, no domain assumption. The matrix product image generator bound and semilinear transfer rank inequality are also kernel-checked.

The particular scaled-image identification over Z/(3^e), coefficient 3-adic valuation, metric distance counting and full torus obstruction remain prose. Thus this proves the reusable algebraic core, not the complete source geometry theorem.

Build with prepared pinned dependency packages and compiled libraries: `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Script checks dependency pins, fresh module and independent importer. Local replay, not external CI.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Replay](verification.txt).
Full source SHA256 `a40e11acbde556137996887927754539be3ad8399046daadf488ccda94dfcce8`.
