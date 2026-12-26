# Kernel-checked finite contact and covariance algebra

This module proves the exact finite arbitrary contact-group harmonic mean inequality given the stationarity and Fisher equality hypotheses, the force-sensitive scalar resistance inequality, harmonic two-coordinate covariance elimination, and constructive approach to the sharp ceiling. The non-strict ceiling is a prior-derived consequence, credited in the mathematical manuscript. The stationary stochastic entropy cutoff, strictness from Gaussian factorization and OU existence are not formalized.

Independent replay of exact source and separate imported checker succeeded with Lean 4.30.0-rc1 at compiler commit 714601baf118066cbf3f282361339c6d06665b2a. Six theorem reports use only standard axioms. The script checks the nine pinned dependency commits and builds in a fresh object directory from installed dependencies. This is not a fresh dependency bootstrap or public CI receipt.

- [Lean source](LangevinContact.lean)
- [Checker](Check.lean)
- [Build script](build.sh)
- [Independent local replay output](replay.txt)

Run `LANGEVIN_CONTACT_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`.
