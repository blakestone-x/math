# Kernel-checked exceptional Gaussian moment Jacobian certificates

The actual integer moment recurrence, exact positive-definite covariance parameters and all leading Jacobian entries for the three exceptional triple-point systems (d,k)=(3,2),(4,2),(6,5) are kernel-checked. Exact integer matrix inverses modulo 101 give nonzero modular and integer determinants. Sixteen principal axiom reports use only standard axioms or subsets. The all-degree classical triple-point interpolation theorem and algebraic geometric identification of dimensions remain prose; this is not a full formalization of Conjecture 2. The separate BigInt checker directly reports the three integer determinants.

Independent replay of exact source and separate imported checker succeeded with Lean 4.30.0-rc1 at compiler commit 714601baf118066cbf3f282361339c6d06665b2a, no warnings. The script checks nine pinned dependency commits and rebuilds in a fresh object directory from installed dependencies. This is not a fresh dependency bootstrap or public CI receipt.

- [Lean source](GaussianExceptions.lean)
- [Checker](Check.lean)
- [Build script](build.sh)
- [Independent local replay output](replay.txt)

Run `GAUSSIAN_EXCEPTIONS_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`.
