# Actual finite inverse-M matrix entropy identity in Lean

Two pinned independent local builds passed. With actual K·A=A·K=I, entrywise positive A and Z-precision K, verifies the matrix logarithmic sandwich at a zero precision edge, finite joint/marginal probabilities, nonnegative mutual information, equality iff independence and strict sign from a nonzero supported covariance minor. All 39 distinct axiom reports use only standard axioms. The analytic derivative, ODE edge persistence, block completion and critical exponent remain mathematically audited prose. No public CI build yet.

Run `bash build.sh` using pinned Lean/dependencies in the script; set `INVERSE_M_ENTROPY_DEPS` if needed.
