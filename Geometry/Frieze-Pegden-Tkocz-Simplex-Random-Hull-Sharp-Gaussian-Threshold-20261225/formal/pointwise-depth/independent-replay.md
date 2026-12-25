# Independent actual Lean replay: full normalized exponential pointwise simplex depth (15 modules)

Verdict PASS. Eight additional exact source modules independently rebuilt in own object directory, sequential tool process exit0, 05:34:22–05:43:02 UTC 2026-12-25. The seven earlier independently rebuilt modules and 39 printed axiom reports were reused only from this reviewer's own directory; see previous receipt `/agent_notes/Frieze-Pegden-Tkocz-Seven-Analytic-Modules-Recovery4-Independent-Lean-Replay-20261225.md` SHA73732efc2fd6f6f9fadac4771a62f18b597cd90e8b0309717ba2dcea74307058. New modules have 18 #print axioms reports, all exclusively [propext, Classical.choice, Quot.sound]. Thus 57 reports over 15 independently source-built theorem modules. No sorry/admit/axiom declarations in eight source modules. Benign linter warnings only. Final proof actually imported predecessors built by this reviewer, not the author's theorem objects. Compiler slot handed back at 05:43:02 UTC.

Exact source filenames and SHA256 (size and own newly generated OLean SHA; exact notes named in Author Manifest below):
* FPTSignedDensity.lean 15172, 4373565ff9a42ed73aa99d5642dd904acb134d2437826d32a69e3b869d6142b1; olean bf92cb6155e4d3db104cb96ab1c93961512cac193938f009b8c55685e2b9a746; 7 reports.
* FPTProductTilt.lean 5929, 073b9c79871d1306ab8a991cb3911e4239510145bcb4585a0f49462cde259ee4; olean df286db1bac49ac4263d5462bd0e50fda4e46276cabf45b22385d540609989ce; 4.
* FPTScaledAntiConcentration.lean 7380, 959641fc3771ec7b146e7236f080ec6cfc122d6d3527c7b2b9ab3a229cd7e8c0; olean 0c7732dff43e4235d01f1ff62920983ee2db6b234ed66e94acd7ccb7ce0b7392; 2.
* FPTTiltedLaplaceLaw.lean 4687, c2a8618b69ea958ccbfae060382ce99811187d484986916d61d0a8e2c478deb5; olean 4f84c11bba2f5b51f34122e10a0b708e60d1bbb70128b0953e840a4b468173b6; 1.
* FPTNegativeMeanHalfspace.lean 4646, a55b114280d08ced757c6f91a545d556363a04e8eff0443b7d1e0fcbecdb3fdf; olean fdbbbe98b9db6f2978ddad6e0293bb2b1fbdfab53b8280fd3405775a1c3d3e3b; 1.
* FPTNonnegativeMeanHalfspace.lean 6138, 0e3e0c929c664e67e3d61e9ce3f30fa651f0bee8a77729e06f104a18e2acc351; olean e3acdbce62f10f42dbe6109f28a89cfcfb5b601c3d66bb444106337d43f622a3; 1.
* FPTExponentialDepth.lean 4838, 4fdce04f1c7662f62421b250a33c6a59408fefb4af8f88b63271e180114bdcd4; olean 5b9fca07b1d947aa715502ff09ffe2f919f20c20a613c81d16443e53e973ed28; 1.
* FPTNormalizedExpDepth.lean 5935, f284cba9788e9263c81472e6aaba5a8633503bc89f11887a71d4ab42022bc1c7; olean d998c8433d93938d950d5eb978146ea7dccc854e2feaf25c23b13f3c520e7510; 1.

Exact source note path mappings and all 15 topological order in `/agent_notes/Frieze-Pegden-Tkocz-Full-Normalized-Exponential-Pointwise-Depth-Lean-Bundle-Author-Manifest-20261225.md`. I independently read exact text bytes from all eight notes, verified UTF-8 length and SHA256 against manifest, and wrote under their specified module basenames. Third-party pinned dependency cache reused only. Lean version checked actual output 4.19.0 commit 6caaee842e94, Mathlib commit c44e0c8ee63ca166450922a373c7409c5d26b00b; not a clean public checkout claim. Setup fresh pinned Lean+Mathlib project with required Mathlib cache all imports; stage exact 15 sources, replace D by fresh object directory, export LEAN_PATH prefix D within lake env, compile all modules in manifest order. Actual independent command for last eight after previous seven:
```sh
cd /workspace/scratch/01fd41cb57a8/fpt-lean419-analytic-cache
export PATH=/tmp/fathom-lean-check/lean-4.19.0-linux/bin:$PATH
lake env bash -c '
set -euo pipefail
D=/tmp/fpt-r4-lean-v3
export LEAN_PATH="$D:$LEAN_PATH"
for f in FPTSignedDensity FPTProductTilt FPTScaledAntiConcentration FPTTiltedLaplaceLaw FPTNegativeMeanHalfspace FPTNonnegativeMeanHalfspace FPTExponentialDepth FPTNormalizedExpDepth; do
 echo "START $f $(date -u +%FT%TZ)"
 lean --root="$D" -o "$D/$f.olean" -i "$D/$f.ilean" "$D/$f.lean" | tee "$D/$f.log"
 test -s "$D/$f.olean"
 echo "DONE $f $(date -u +%FT%TZ)"
done
'
```
All actual theorem objects nonempty; final process exit0. Reports: SignedDensity map_density_mul, hasQCDensity_scale, hasQCDensity_exponential, expMeasure_scale_positive, add_signed_exp_hasQC, independent_signed_exp_sum_hasQC, probability_density_interval_mass; ProductTilt finite_pi_coordinate_law, finite_pi_coordinates_independent, expMeasure_change_rate, expProduct_change_rates; ScaledAntiConcentration centered_unimodal_density_lower_scaled, centered_unimodal_laplace_lower; then tilted_product_laplace_lower, negative_mean_exp_halfspace_lower, nonnegative_mean_exp_halfspace_lower, exponentialSimplexDepth_barrier, normalizedExpDepth_barrier. Every printed theorem depends exclusively on standard axioms quoted above.

Actual statement audit: normalizedExpMeasure m = Measure.map simplexNormalize (Measure.pi fun _=>expMeasure 1); simplexNormalize y i = y_i/(Σ y_j). normalizedExpDepth x is iInf over every real vector theta of that measure on {y | 0<=Σ (y_i−x_i)theta_i}; includes zero vector harmless. FPT.normalizedExpDepth_barrier says forall m>0 and x:Fin m→R with all x_i>0 and Σx_i=1, ENNReal.ofReal(e^(-barrier x)e^(-1)/(1048576*9^4*(1+m))) <= normalizedExpDepth x AND normalizedExpDepth x<=ENNReal.ofReal(e^(-barrier x)); barrier = −Σ log(mx_i) from earlier module. No analytic or unproved density hypothesis; actual independent exponential product measure and indeed through-point affine halfspace infimum. Positivity a.e. of total mass (by real exponential CDF, marginal product law) and exact normalized halfspace transport to direction recentered at x. Actual product change of rate, convolution of nonzero signed exponential sums and quasiconcavity, exact centered variance/kurtosis, scaled local Laplace bound feed negative mean tilt, nonnegative mean direct moment bound; upper uses explicit likelihood ratio with r_i=(mx_i)^−1. Checked source final proposition imports actual density and analytic estimates, no conditional stand-ins. Pointwise lower constant intentionally small, polynomial in m; sharp upper exact. Final no arbitrary measure assumptions beyond model definition. This is the complete normalized-exponential model depth barrier, **not** the full random convex hull capture threshold/critical Gaussian profile. Formal identification with intrinsic uniform simplex volume, sampling/hull uniform bound, CLT for barrier and endpoint almost-sure claims remain outside this bundle (classical normalization equivalence credited as previously formalized elsewhere, not independently replayed here). Mathematical source priority still provisional; no external expert review.
