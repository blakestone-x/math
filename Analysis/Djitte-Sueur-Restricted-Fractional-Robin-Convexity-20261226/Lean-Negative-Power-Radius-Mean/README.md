# Kernel-checked actual negative-power radius mean

This module formally proves strict convexity of the negative real power, its integral Jensen inequality and equality, concavity and strict proportionality equality of the negative-power mean for positive measurable functions, and monotonicity/equality for a pointwise fitting-radius lower bound. This is the actual integral mean inequality in the restricted and transient spectral Robin bridge arguments. Bridge representation, geometric event support, and the Hessian arguments remain prose proofs.

Independent replay of exact source and separate imported checker succeeded with Lean 4.30.0-rc1 at compiler commit 714601baf118066cbf3f282361339c6d06665b2a. Seven theorem reports use only standard axioms. The script checks the nine pinned dependency commits and builds in a fresh object directory from those installed dependencies. This is not a fresh dependency bootstrap or public CI receipt.

- [Lean source](RobinRadius.lean)
- [Checker](Check.lean)
- [Build script](build.sh)
- [Independent local replay output](replay.txt)

Run `ROBIN_RADIUS_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`.
