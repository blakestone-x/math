# Lean verification of finite sampling posterior and sharp scalar total-variation bound

13 actual declarations and 26 standard-triplet axiom reports in two fresh pinned builds, standalone importer passed. Literal finite completion-set posterior sums, binomial high/low odds, floor/ceiling short-transcript estimate and finite stopped-mixture linear lower bound under explicit likelihood/uniform-output assumptions are formalized. The arbitrary finite atom-vector one-draw TV upper inequality and scalar sharpness at θ=1/(√K+1) are formalized. Infinite stopping/measure conditioning, guessed-label approximate lower, uniform small-γ Eden argument and Bernoulli factory remain prose; no full formalization claim.

## Reproduce
Lean 4.30.0-rc1 and pinned Mathlib and dependency caches in `build.sh`. Run `CLONECHAIN_DEPS=/path/to/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`. This checks precise dependency pins, compiles three modules in a fresh directory, then imports explicit theorem statements separately. No sorry/admit/native_decide. [Independent replay log](root-replay.log).
