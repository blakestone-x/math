# Lean-verified modular Gram rank and generator obstruction core

Eight actual Lean theorems, 16 standard-or-fewer reports from two fresh pinned checks; no admissions or new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

Actual arbitrary-field rank m−1 of I+J when m>0 and m+1=0, exact kernel span of constants, and polarization over arbitrary commutative rings with 2 a unit. The principal-ideal-ring submodule generator theorem is proved by projection/lift/zero insertion induction, no domain assumption. The matrix product image generator bound and semilinear transfer rank inequality are also kernel-checked.

The original module proves the reusable algebraic core. The new Scale supplement below removes the particular scaled-image and coefficient premises from the modular algebra, leaving source geometric counting and dimension divisibility prose.

Build with prepared pinned dependency packages and compiled libraries: `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Script checks dependency pins, fresh module and independent importer. Local replay, not external CI.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Replay](verification.txt).
Full source SHA256 `a40e11acbde556137996887927754539be3ad8399046daadf488ccda94dfcce8`.


## New complete modular algebra bridge
[Scale.lean](Scale.lean) and [ScaleCheck.lean](ScaleCheck.lean) add 16 actual theorems, for 24 total (48 standard-or-fewer root reports, clean Full/Check/Scale/ScaleCheck). No axioms beyond standard or admissions. Explicit injection and scalar intertwining ZMod 3 → ZMod(3M), surjective vector reduction, actual semilinear transfer from the scaled image, local principal-ideal-ring structure. The finite sum-of-squares identity and unit coefficient decomposition for N=3^k·3t with 3∤t prove exact_modular_gram_obstruction: N>3 and the literal doubled squared-distance identities modulo 3^(k+1) imply d≥N−2 without a rank/image premise. Source all-pairs geometric counting and dimension divisibility still prose. The updated build script compiles both modules and their standalone importers. [Combined replay](scale-verification.txt). Scale source SHA256 `404705fc663d348f2168361988040f58826019b5a88a87d79ffe466165414144`.
