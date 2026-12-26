# Kernel-checked enclosing-ball support weight and tangent mechanism

This module proves the actual finite support-weight variance bound in a real inner-product space, the exact derivatives and global tangent inequality, all-arity bound from a unit ball support certificate, and the regular simplex replacement ball and volume. Existence of a unit-ball support certificate and regular simplex and the large-dimension asymptotic threshold remain in the prose proof. Prior WRS counterexamples and the three-point result are credited; this is not a first-disproof claim.

Independent replay of exact source and separate imported checker succeeded with Lean 4.30.0-rc1 at compiler commit 714601baf118066cbf3f282361339c6d06665b2a. Nine theorem reports use only standard axioms. The script checks the nine pinned dependency commits and builds in a fresh object directory from installed dependencies. This is not a fresh dependency bootstrap or public CI receipt.

- [Lean source](EnclosingWeights.lean)
- [Checker](Check.lean)
- [Build script](build.sh)
- [Independent local replay output](replay.txt)

Run `ENCLOSING_WEIGHTS_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`.
