# FPT original sharp simplex upper threshold: exact public-source clean build PASS

Completed 2026-12-25 07:32:51 UTC, published build entrypoint exit 0. Public repository blakestone-x/math, immutable commit 5553732063305186ed233cdd2eec0f6d77375168, subtree Geometry/Frieze-Pegden-Tkocz-Simplex-Random-Hull-Sharp-Gaussian-Threshold-20261225/formal. Exact sparse checkout of that immutable commit. HEAD verified before and after. The four public SHA256SUMS manifests all passed before and after compilation, including every 27 source modules, scripts, receipts and two importer files; all 27 FPT*.lean sources also cmp-identical to author-frozen versions. No tracked source file modified. Before the build the public checkout had zero proof .olean/.ilean objects; after it had 27 newly compiled FPT objects (15 pointwise-depth, 4 hull-capture, 5 sharp-upper-limit, 3 uniform-simplex-upper), and logs.

**Reproducibility scope.** Exact published entrypoint `bash uniform-simplex-upper/build.sh` from the formal subtree ran end-to-end under pipefail with the official pinned Lean 4.19.0 binary on PATH. Lean version 4.19.0 x86_64-unknown-linux-gnu commit6caaee842e94. The public lakefile pins Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, verified actual git HEAD. We reused only the existing pinned Mathlib/dependency package cache (an existing dependency-only package cache linked into the clean source checkout) and copied its manifest to the public checker project (SHA256 c197fb9e3db05135cdb9a2e9968505903dd4e8003f7c5337bfb950bde12f06d2). The tested immutable commit did not ship a dependency manifest; the exact manifest is supplied with this update. This is clean *public proof-source and proof-object* replay against already-installed pinned dependencies, not a claim of fresh dependency download from scratch. The build's nested predecessor stages and both ColdCheck imports completed without error. A few harmless linter warnings only.

Final imported declaration and its axioms, actual log:
```
FPT.uniform_chart_expected_missing_mass_upper_dimension (N : ℕ → ℕ) (δ : ℝ) (hδ : 0 < δ)
  (hN : ∀ᶠ (d : ℕ) in Filter.atTop, Real.exp (↑d * (Real.eulerMascheroniConstant + δ)) ≤ ↑(N d)) :
  Filter.Tendsto
    (fun d =>
      ∫⁻ (Y : Fin (N d) → Fin (d + 1) → ℝ),
        (FPT.uniformBarycentricChart d)
          ((convexHull ℝ) (Set.range Y))ᶜ ∂MeasureTheory.Measure.pi fun x => FPT.uniformBarycentricChart d)
    Filter.atTop (nhds 0)
'FPT.uniform_chart_expected_missing_mass_upper_dimension' depends on axioms: [propext, Classical.choice, Quot.sound]
```
74 distinct printed axiom reports, all exactly the same standard three axioms, no sorryAx or new project axiom. No claim every declaration was separately printed (73+ relevant reports are actual checked statements). Actual theorem is the original uniform-simplex sharp upper expected missing mass limit for every δ>0 and N(d) eventually ≥ exp((γ+δ)d), not just an abstract depth/normalized exponential lemma. The full Gaussian critical-window profile and proof-side lower statement remain outside this upper formalization scope; coauthor Pegden's prior formal lower is separate.

Build output full log SHA256 6458023bbea5ce9c67d6d5af6226f4549ecee1549060d47385fd5b1cfc20064e. Final uniform-simplex-upper/.fpt-object/ColdCheck.log SHA256 b8f67741c4a3d82b896c418c979476fd03588d0c8a9eff96dacd26c10d4d075a. Four manifest checksum passes and after-build git status untracked objects/cache/manifest only, not modified source. Session output explicitly printed FULL PUBLIC SOURCE BUILD EXIT0 and count27.

## Exact 27 public FPT source SHA256 inventory

```
391ca719bbc85278ea66ebe38bb21c21a0ddc732a17fcd4f6ac17011623119da  pointwise-depth/FPTBarrier.lean
3349e9243a354408a127e483e8dded01e9823f301bb67add587505e68e700bc6  pointwise-depth/FPTConvolutionDensity.lean
3ffaf75df32d0a6694c3e8aa1c0835c35884c8f223414e5059cd7c140c34b0ec  pointwise-depth/FPTExpMoments.lean
4fdce04f1c7662f62421b250a33c6a59408fefb4af8f88b63271e180114bdcd4  pointwise-depth/FPTExponentialDepth.lean
dd27ef2c2c3e618a1e0a94fa45959e82d624ec9335daf1917a2e7e06f1785002  pointwise-depth/FPTExponentialUnimodality.lean
6ec83019b483c33607f5b66b07a991a2436e5ec1e89724ec5cf113275e671d21  pointwise-depth/FPTIndependentMoments.lean
6e185573e7aa121a91c1948a2f2ca67de4e5c8573b2a2b73d2283dbbcf2a4aa4  pointwise-depth/FPTMomentBall.lean
a55b114280d08ced757c6f91a545d556363a04e8eff0443b7d1e0fcbecdb3fdf  pointwise-depth/FPTNegativeMeanHalfspace.lean
0e3e0c929c664e67e3d61e9ce3f30fa651f0bee8a77729e06f104a18e2acc351  pointwise-depth/FPTNonnegativeMeanHalfspace.lean
f284cba9788e9263c81472e6aaba5a8633503bc89f11887a71d4ab42022bc1c7  pointwise-depth/FPTNormalizedExpDepth.lean
073b9c79871d1306ab8a991cb3911e4239510145bcb4585a0f49462cde259ee4  pointwise-depth/FPTProductTilt.lean
959641fc3771ec7b146e7236f080ec6cfc122d6d3527c7b2b9ab3a229cd7e8c0  pointwise-depth/FPTScaledAntiConcentration.lean
4373565ff9a42ed73aa99d5642dd904acb134d2437826d32a69e3b869d6142b1  pointwise-depth/FPTSignedDensity.lean
c2a8618b69ea958ccbfae060382ce99811187d484986916d61d0a8e2c478deb5  pointwise-depth/FPTTiltedLaplaceLaw.lean
8e7901642d60302748e97ec3864156611f349004237f6e39cade570deeaf365e  pointwise-depth/FPTTiltedMomentLaw.lean
f5133fd380d7c9e5d24e8c3a91230503f8597454a321a1f49d5bd5ce3cb5e1b9  hull-capture/FPTCaptureExponential.lean
2de86ebc1859d7ac56ab7b13347b18047a20c5afbd8cad418de62101efb743a2  hull-capture/FPTCaptureProbability.lean
cbd69853de785fe438c56bcd9521613bdbff5028d3005aba228ce7a54b23a25e  hull-capture/FPTGridCapture.lean
2aca8eb5b1d876372a206ec82c826675acefdfa27c16b8d07b444d61b5c051ca  hull-capture/FPTStripAndMargin.lean
a3165016ee4410fd55c3bec42f63659e342f7b4d1612f238965dce16d7cd50bd  sharp-upper-limit/FPTBarrierConcentration.lean
1881cde6743721413080ee27b420dc00e181f3d071d79982a39352a340bccbbc  sharp-upper-limit/FPTExpLogMoment.lean
9521f5d71e6889290c6b572b6739ba6884ca7497e4b0deaeffb7abb401ddfe76  sharp-upper-limit/FPTJointCapture.lean
fd2952fa0402d4ab57298c0f452a1f33e0c191bab0fad88f902f8eeccc3ee1fe  sharp-upper-limit/FPTSharpUpperFinite.lean
08cab3442f27b8462fc123e09fd868a7fd56df4d1272ee18cb98299f0a6f104e  sharp-upper-limit/FPTSharpUpperLimit.lean
c03aaa54209b2088e696006487cec431cf0357942951574e9205b39a2c296cdb  uniform-simplex-upper/FPTIntrinsicUniform.lean
5498c7083e7d5eb6b7228f7b2f405cf775c35f1631e3e00a19724c30c3b913ed  uniform-simplex-upper/FPTProductLebesgueDensity.lean
3c55b4b80151bbfa98919a13ead8c9015e34ae151728525d10f261a1b0fa84aa  uniform-simplex-upper/FPTUniformHullTransfer.lean
```
