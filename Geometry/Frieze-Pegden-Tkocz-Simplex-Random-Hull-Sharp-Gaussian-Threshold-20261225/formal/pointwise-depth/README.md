# Lean-verified full pointwise normalized-exponential simplex Tukey-depth barrier

**Status:** actual full pointwise depth-barrier theorem in the normalized-exponential simplex probability model. All 15 exact source modules independently rebuilt in separate object directory; 57 embedded axiom reports list only standard Lean axioms (propext, Classical.choice, Quot.sound), no proof placeholders. The latest eight modules add 18 reports beyond the previous seven-module package. No fresh public checkout/CI claim.

For every positive integer m and positive barycentric vector x with sum 1, let B=−Σlog(m x_i). For the actual law Z=Y/ΣY from independent Exp(1) Y_i, Lean checks theorem `FPT.normalizedExpDepth_barrier`:
`exp(−B−1)/(1048576·9^4·(1+m)) ≤ normalizedExpDepth(x) ≤ exp(−B)`,
where depth is the infimum of actual mapped affine through-point halfspace probabilities. No assumed density, tilt, Laplace or moment estimates beyond definitions and the stated m,x positivity/sum conditions: the bundle proves each.

**Scope:** not yet a full Lean proof of the FPT sharp random simplex convex-hull threshold or Gaussian critical profile. The exact identification of normalized exponentials with intrinsic uniform simplex volume is classical and appears in Pegden's separate formalization, not independently replayed in this package. Finite sampling/hull capture and barrier Gaussian law remain separate. Prior Pegden formalization of the lower e^γ bound and unspecified upper constant is credited; no code copied.

## Reproduce
Lean 4.19.0; Mathlib git c44e0c8ee63ca166450922a373c7409c5d26b00b. Run `lake update`, `lake exe cache get`, then `bash build.sh`; fill any missing pinned Mathlib cache dependency by building it. The script reflects actual independent sequential order; a fresh public checkout of this wrapper has not been run. 
- [Exact theorem source](FPTNormalizedExpDepth.lean)
- [Full independent 15-module replay receipt](independent-replay.md)
- [Author source, receipt and exact hash manifest](author-manifest.md)
- [Earlier first-seven independent replay](first-seven-independent-replay.md)
