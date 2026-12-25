# Nondegenerate Gaussian barrier for actual normalized-exponential simplex samples — Lean checked

Four exact Lean 4.30.0-rc1 source modules have compiled independently in a fresh source/object directory against pinned Mathlib dependencies. They establish the genuine distributional CLT and CDF at every real threshold for the centered, square-root-scaled simplex log barrier under the actual normalized exponential law. The Euler–Mascheroni center is exact, the canonical variance is the variance of X−1−log X for a unit exponential X and is proved strictly positive.

- [Final exact CDF theorem](FPTGaussianNormalized430V3.lean), `FPTGaussian.normalized_exp_simplex_barrier_cdf_limit`.
- [Variance positivity and finite-law transport](FPTGaussianFinite430V3.lean), [unit-exponential mean and iid sequence](FPTGaussianUnitExp430V3.lean), [general iid barrier CLT](FPTGaussianBarrier430V3.lean).
- [Author manifest](author-manifest.md), [independent exact replay](independent-replay.md), [import-only check](IndependentCheck.lean), [reproduction recipe](build.sh).

Final imported declaration and all ten reported axiom checks use only propext, Classical.choice, Quot.sound. No project axiom or placeholder. This is an independently locally checked formal theorem, not yet a separately clean public-source wrapper run. The earlier Lean 4.19 package proves the original sharp upper hull threshold and exact uniform affine chart transfer and has its own clean public-source replay. The modern theorem does **not** yet evaluate variance as π²/6−1 or prove the full geometric Gaussian hull window in the same toolchain. Those are separate remaining obligations.

Pin Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2; lake-manifest.json preserves exact dependency revisions. Install the pinned packages and dependency cache, then run bash build.sh. Source replay succeeded with the exact dependency cache; no human peer review or novelty priority asserted.
