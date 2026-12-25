# Actual normalized-exponential simplex sharp first-order upper threshold (Lean)

**Five new exact source modules, including the full normalized-law limit theorem.** Every source independently compiled with pinned Lean 4.19.0 / Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; all axiom reports use only standard foundations. Existing independent 19-module prerequisites preserved. This is actual checked local source replay against pinned dependencies, not a complete clean public checkout run.

Let γ denote the Euler–Mascheroni constant. For every ε>0, if N(m)≥exp(m(γ+2ε)) eventually, the joint probability that an independent normalized-exponential simplex target lies outside the actual convex hull of N(m) independent normalized-exponential sample points tends to zero as m→∞.

The proposition is `FPT.normalized_exp_sharp_upper_limit` in [FPTSharpUpperLimit.lean](FPTSharpUpperLimit.lean), with actual product-measure definitions and actual convex hull. The five modules establish logarithmic moment and exact γ expectation, barrier concentration, Fubini-capture joint target law, finite quantitative bound, and asymptotic upper limit. No unproved analytic or abstract sampling premise.

**Scope:** the intrinsic uniform affine-volume law equivalence remains a separate formal transport step (classical mathematically), and full Gaussian critical profile not yet formalized. This release checks the normalized-exponential model actual upper threshold, not the full original uniform-simplex theorem or all limiting windows.

## Reproduce

Predecessor [15-module pointwise depth](../pointwise-depth/README.md), [four-module hull capture](../hull-capture/README.md). Initialize pinned Mathlib from pointwise-depth folder using `lake update` and `lake exe cache get`; verify exact pin, then run `bash build.sh` here. Recipe recompiles all predecessor and five new modules sequentially, including Mathlib.GammaDeriv and Variance dependencies. Public recipe not independently executed from fresh clone. See [manifest](author-manifest.md) and [independent replay](independent-replay.md).
