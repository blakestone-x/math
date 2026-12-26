# Kernel-checked multivariate Gaussian moment recurrences and jets

This module proves the formal multivariate Gaussian moment recurrence in canonical independent symmetric covariance coordinates, first-mean and covariance derivative lowering, truncation stability, and equivalence of zero-covariance Jacobian kernels to full value/first/second derivative jets. Rational coefficient polynomials and base change to arbitrary characteristic-zero fields are included. Classical algebraic geometry, interpolation and analytic Gaussian distribution correspondence remain prose; the general secant theorem is not wholly formalized.

Independent replay of exact source and separate imported checker succeeded with Lean 4.30.0-rc1 at compiler commit 714601baf118066cbf3f282361339c6d06665b2a. All 51 principal axiom reports use only standard axioms; no warnings. The script checks nine pinned dependency commits and builds in a fresh object directory from installed dependencies. This is not a clean public dependency bootstrap or CI receipt.

- [Lean source](GaussianJets.lean)
- [Checker](Check.lean)
- [Build script](build.sh)
- [Independent local replay output](replay.txt)

Run `GAUSSIAN_JETS_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`.
