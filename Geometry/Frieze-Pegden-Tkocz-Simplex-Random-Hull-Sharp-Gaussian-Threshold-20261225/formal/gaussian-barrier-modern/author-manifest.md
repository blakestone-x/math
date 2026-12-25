# FPT actual nondegenerate Gaussian simplex barrier formalization — author manifest, 4 modules

2026-12-25 07:41 UTC. All four source compilations actually passed exit0 using Lean4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a and pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Mathlib's modern CentralLimitTheorem and Slutsky are imported; the prior proof of the original sharp upper sampling threshold was independently clean replayed in Lean4.19.0 and is a separate bundle. No third-party Pegden source was copied into these modules.

Exact sources, in dependency/compilation order:
1. FPTGaussianBarrier430V3.lean, 9353B, SHA256 8408367773df76d57a990760a33d8bd0eca15ed17419c85c4047191348a25f89.
2. FPTGaussianUnitExp430V3.lean, 13853B, SHA256 f4d29a5820089f0b7918782ebbf8b89c0abb220b65aa99e22ae32c17b5dedb7d.
3. FPTGaussianFinite430V3.lean, 6287B, SHA256 a1bb35a175ce378103f1ac45faacc1f21dfa15c864181f32d49fd8df46a30521.
4. FPTGaussianNormalized430V3.lean, 5171B, SHA256 29fa65c74961227e793590497c4e8c5eac614c364aa8f9b74220799f20c015ac.

The author compiled the four exact files serially with the pinned official Lean binary, the existing dependency-only cache, and a source-directory LEAN_PATH; all four proof objects were generated. Fresh source/object replay uses the same dependency order, changing source root to an isolated directory. The public relative-path reproduction recipe is build.sh.

Actual printed declarations, each depends only on [propext, Classical.choice, Quot.sound]:
- FPTGaussian.iid_log_barrier_clt: actual Mathlib TendstoInDistribution of sqrt(n)-scaled barrier n log(mean)−sum log minus nE[X−1−log X], iid L² and log², mean1. Exact sample mean moment, quadratic log remainder, Chebyshev, Slutsky checked.
- FPTGaussian.unit_exp_barrier_cost_mean: actual unit exp E[X−1−log X]=γ, via Gamma integrals, genuine integrability.
- FPTGaussian.iid_unit_exp_barrier_clt: actual unit exponentials in arbitrary iid probability model, γ center, variance actual one-coordinate variance.
- FPTGaussian.actual_unit_exp_sequence_barrier_clt: explicit countable independent product law, no assumed existence of iid sequence.
- FPTGaussian.unit_exp_cost_variance_pos: actual variance is strictly positive, proved from ae constancy under zero variance, γ>1/2 and CDF interval near1.
- FPTGaussian.unit_exp_sequence_prefix_law: exact finite prefix pushforward of infinite iid law is finite independent product.
- FPTGaussian.finite_exp_barrier_clt: actual varying finite-dimensional law TendstoInDistribution, not merely constant sample space.
- FPTGaussian.normalized_finite_exp_barrier: exact finite log-barrier identity for positive input y, n>0.
- FPTGaussian.normalized_exp_simplex_barrier_clt: actual normalized-exp law map on Fin n→ℝ, strict coordinate positivity a.e., finite law transport.
- FPTGaussian.normalized_exp_simplex_barrier_cdf_limit (t : ℝ): actual corresponding probability of normalized barrier ≤t tends to nondegenerate Gaussian CDF at every real t (standard Portmanteau + nonatom Gaussian).

All four actual author builds exit0, ten printed standard-axiom results, no sorryAx. Earlier unsuccessful drafts are retained separately and are NOT represented as verified. The later independent replay completed those checks, as recorded in independent-replay.md. This is a true Gaussian **barrier** theorem, not yet the complete geometric random-hull Gaussian critical-window formalization. The canonical variance actual Var[X−1−log X] is proven positive but its π²/6−1 closed form remains unformalized. The earlier 4.19 exact public proof includes the normalized-exp → uniform intrinsic simplex chart identity in that toolchain; this modern Gaussian bundle does not yet port that identity or same-toolchain full hull capture sandwich. Do not overclaim. Compiler slot released 07:41:45 UTC; root may assign independent modern replay.
