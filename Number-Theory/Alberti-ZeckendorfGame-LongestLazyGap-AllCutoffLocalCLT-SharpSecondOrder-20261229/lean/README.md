# Lean-verified discrete Zeckendorf core

39 actual declarations in Lean 4.30.0-rc1 / pinned Mathlib. Run build.sh with the pinned dependency directories and Lean executable available (LEAN_DEPS / LEAN_BIN; pins checked). A clean independent rerun compiled the proof module and standalone importer: 78 axiom reports, standard-or-fewer only, no admissions.

Formal scope: literal run-block encoding and inverse including admissible word surjectivity, exact additive first-special gap, weight indices and all-length deterministic quadratic envelope, rational run-moment formulas, exact mean and variance constants. The infinite-series derivation, local Gaussian limit, arbitrary cutoff tails, numeric Fibonacci order and Binet bridge, game interpretation and complete deficit limit-set construction remain audited mathematical prose. This is not a full formal proof of the probabilistic theorem.

[Source](Full.lean) | [Importer](Check.lean) | [Build receipt](verification.txt)
