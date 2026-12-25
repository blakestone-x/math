# Lean-verified full pointwise normalized-exponential simplex Tukey-depth barrier

**Status:** actual full pointwise depth-barrier theorem in the normalized-exponential simplex probability model. All 15 exact source modules independently rebuilt in separate object directory; 57 embedded axiom reports list only standard Lean axioms (propext, Classical.choice, Quot.sound), no proof placeholders. The latest eight modules add 18 reports beyond the previous seven-module package. The later full 27-module public source build also rebuilt all 15 pointwise-depth sources; see [fresh public replay](../uniform-simplex-upper/public-clean-replay.md).

For every positive integer m and positive barycentric vector x with sum 1, let B=−Σlog(m x_i). For the actual law Z=Y/ΣY from independent Exp(1) Y_i, Lean checks theorem `FPT.normalizedExpDepth_barrier`:
`exp(−B−1)/(1048576·9^4·(1+m)) ≤ normalizedExpDepth(x) ≤ exp(−B)`,
where depth is the infimum of actual mapped affine through-point halfspace probabilities. No assumed density, tilt, Laplace or moment estimates beyond definitions and the stated m,x positivity/sum conditions: the bundle proves each.

**Scope:** this module subset alone is not the full sharp threshold or Gaussian critical profile. The later [uniform upper package](../uniform-simplex-upper/README.md) independently verifies the actual uniform chart law and sharp upper expected missing volume. Finite sampling/hull capture and barrier Gaussian law remain separate. Prior Pegden formalization of the lower e^γ bound and unspecified upper constant is credited; no code copied.

## Reproduce
Lean 4.19.0; Mathlib git c44e0c8ee63ca166450922a373c7409c5d26b00b. Use the exact committed `lake-manifest.json` for dependency pinning, obtain the pinned packages (`lake update` only if necessary), run `lake exe cache get`, then `bash build.sh`; fill any missing pinned Mathlib cache dependency by building it. This script was run as part of the fresh public proof-source replay with pinned installed dependencies. 
- [Exact theorem source](FPTNormalizedExpDepth.lean)
- [Full independent 15-module replay receipt](independent-replay.md)
- [Author source, receipt and exact hash manifest](author-manifest.md)
- [Earlier first-seven independent replay](first-seven-independent-replay.md)
