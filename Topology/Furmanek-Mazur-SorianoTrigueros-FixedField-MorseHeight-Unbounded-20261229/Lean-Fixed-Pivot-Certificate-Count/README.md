# Lean verification of the exact finite-field pivot-sequence probability

20 declarations, 40 axiom reports in fresh separate module/importer (38 standard triplet, two propext-only); author also compiled actual theorem via stdin. Literal finite lower-triangular nonzero pivot block cardinality, Schur residual translation, full matrix block splitting, recursive prescribed successful pivot sequence, exact probability q^(−upperCount)(1−1/q)^n, nonzero determinant of successful matrices, and composition layer square bound are checked. The source Morse gradient-to-pivot connection, adaptive certificate union and asymptotic probability limit remain prose. No claim full Morse-height theorem Lean-formalized. Zero warnings/errors/admissions.

## Reproduce
Lean 4.30.0-rc1, pinned Mathlib and dependency compiled caches as in `build.sh`. Run `CLONECHAIN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Checks pins, compiles the actual statement module and standalone importer in a fresh object directory. [Fresh replay log](root-replay.log). No sorry/admit/native_decide.
