# FPT modern four-module normalized exponential Gaussian barrier — independent source/object replay

2026-12-25 07:43 UTC. Verdict: actual independent compilation PASS, exact sources unchanged, standard axioms only. No full geometric hull Gaussian window claim.

Author manifest: author-manifest.md; original exact source manifest SHA256 91b15a07ac5361fb9762a956193792d28b37cbb1df51ff9e7b207e02fa730874.

Fresh independent source directory was created without existing objects. All four durable notes were read and written literally, and source byte counts plus SHA256 independently verified prior to compilation:

- FPTGaussianBarrier430V3.lean 9353B SHA8408367773df76d57a990760a33d8bd0eca15ed17419c85c4047191348a25f89
- FPTGaussianUnitExp430V3.lean 13853B SHAf4d29a5820089f0b7918782ebbf8b89c0abb220b65aa99e22ae32c17b5dedb7d
- FPTGaussianFinite430V3.lean 6287B SHAa1bb35a175ce378103f1ac45faacc1f21dfa15c864181f32d49fd8df46a30521
- FPTGaussianNormalized430V3.lean 5171B SHA29fa65c74961227e793590497c4e8c5eac614c364aa8f9b74220799f20c015ac

Pinned Lean 4.30.0-rc1 x86_64, commit714601baf118066cbf3f282361339c6d06665b2a; pinned Mathlib git HEAD a090f46da78e9af11fee348cd7ee47bf8dd219d2 verified by actual commands. Dependencies only reused from modern Mathlib cache (not author proof objects).

Independent proof replay: staged the four exact source files in a fresh directory, used the pinned Lean binary and dependency-only LEAN_PATH, ran Lean with -j1 and a fresh --root, generated each new .olean, then imported the final module using IndependentCheck.lean for the final #check and #print axioms. Public relative-path equivalent is build.sh; that wrapper has not yet received a fresh public-checkout run.

All four compiled exit0 serial, all four new objects nonempty. Complete command exit0. New object SHA256:
- Barrier 6456b042099ecb5742ae35c1bbc1ccad12ac16893a2af83dd228156740e18843
- UnitExp a9042d30b710459452edbc1e84436049fecf55b10fc96222ef27f755dfb6a0c0
- Finite 3a8ea5aa231c2837514c95240193c743775d6d7327de30d3a1106ea5874d030d
- Normalized 0d5e44ea67190bef5a52cf908b76ac6ef114174492486b38a4df8f9e4e4ffe8e

All ten declaration axiom reports exactly [propext, Classical.choice, Quot.sound]:
iid_log_barrier_clt; unit_exp_barrier_cost_mean; iid_unit_exp_barrier_clt; actual_unit_exp_sequence_barrier_clt; unit_exp_cost_variance_pos; unit_exp_sequence_prefix_law; finite_exp_barrier_clt; normalized_finite_exp_barrier; normalized_exp_simplex_barrier_clt; normalized_exp_simplex_barrier_cdf_limit. Source scan for sorry/admit/axiom declarations returned no matches. No source modifications.

Independent import-only output:
```
FPTGaussian.normalized_exp_simplex_barrier_cdf_limit (t : ℝ) :
  Filter.Tendsto
    (fun n => (FPTGaussian.normalizedExpLaw430 n) {x | FPTGaussian.normalizedSimplexBarrierCentered430 n x ≤ t})
    Filter.atTop (nhds ((ProbabilityTheory.gaussianReal 0 FPTGaussian.unitExpCostVariance.toNNReal) (Set.Iic t)))
'FPTGaussian.normalized_exp_simplex_barrier_cdf_limit' depends on axioms: [propext, Classical.choice, Quot.sound]
FPTGaussian.unit_exp_cost_variance_pos : 0 < FPTGaussian.unitExpCostVariance
'FPTGaussian.unit_exp_cost_variance_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Scope audit: theorem uses actual finite iid exponential measure, normalized by coordinate sum, then log barrier centered by n Euler–Mascheroni and scaled 1/sqrt(n); uses precise map measure, a.e. strict coordinate positivity, finite varying-space transport, generic iid CLT and Slutsky, exact unit-exponential mean and positive variance, convergence of CDF at every real t. Variance is actual one-coordinate variance and proven positive; closed form π²/6−1 not formalized. This is a nondegenerate Gaussian barrier theorem under the actual normalized exponential laws, not the same-toolchain identification with intrinsic uniform simplex chart, which exists in separate already replayed Lean4.19 bundle, nor a full geometric hull critical-window formalization. No external referee, no clean remote public CI yet. Compiler now released.
