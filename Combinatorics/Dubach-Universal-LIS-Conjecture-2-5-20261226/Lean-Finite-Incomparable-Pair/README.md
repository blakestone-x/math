# Kernel-checked finite incomparable-pair stochastic comparison

This exact finite Lean component establishes chain attainment for incomparable pairs, threshold cross-difference, and domination for independent Bernoulli clusters versus shared Bernoulli pairs, including actual planar transpose pairs. It does not formalize the Poisson count infinite-series interpolation, random label conditioning, or the complete LIS asymptotic.

Independent replay of exact source and separate imported checker succeeded with Lean 4.30.0-rc1 at compiler commit 714601baf118066cbf3f282361339c6d06665b2a. Five theorem reports use only standard axioms. The script checks the nine pinned dependency commit IDs and rebuilds the proof in a fresh object directory from those installed dependencies. This is not a from-scratch dependency bootstrap or public CI receipt.

- [Lean source](DubachPairs.lean)
- [Checker](Check.lean)
- [Build script](build.sh)
- [Independent local replay output](replay.txt)

Run `DUBACH_PAIRS_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`.
