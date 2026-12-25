# Independent public-commit Lean rebuild: FPT Gaussian hull window

Commit: 7768f3e110866d77dab9b1baab6874b4510363b5, blakestone-x/math, folder Geometry/Frieze-Pegden-Tkocz-Simplex-Random-Hull-Sharp-Gaussian-Threshold-20261225/formal/gaussian-hull-window-modern.

Fetched all 32 Lean files directly from the immutable raw commit, including 31 proof modules and one separate importer. Public SOURCE-SHA256SUMS passed on all 32; the 31 source hashes also independently matched the exact previously reviewed source manifest. No prior theorem proof objects reused. Exact official Lean version 4.30.0-rc1, compiler git 714601baf118066cbf3f282361339c6d06665b2a. All nine dependency checkout revisions matched public lake-manifest.json, in previously built dependency-only cache:
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
importGraph 4411c5f89c797401c609b3a946c8874569e69731
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
batteries bf597c77bf9b8e66720d724928207f5911533113
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5

Exact reproduction: clone/download the public folder from that commit, obtain the above pinned Lean and Lake dependencies, build dependency objects, set MATHLIB_ROOT to the mathlib checkout, LEAN_BIN to the official lean executable. Run bash -x build.sh, unmodified. I set TMPDIR to an empty build-tmp directory and unset LEAN_PATH before running. The wrapper verifies source hashes and the exact Mathlib revision and builds every proof module sequentially with lean -j1 --root="$BUILD" -o name.olean name.lean, checking nonempty object files. Public build began 08:24:33 UTC and all 31 proof modules compiled by 08:36:43 UTC. Eighty-five distinct '#print axioms' reports appeared in the log; all 85 exactly [propext, Classical.choice, Quot.sound]. Final theorem source compiled with those exact reports, no sorry or custom axioms. Build objects independently generated from public exact source in fresh directory. Public wrapper's *extra standalone import step* began immediately after all 31 objects; pending at receipt checkpoint, not yet counted as pass. Actual final theorem source compilation already passed, including the final real variance theorem.

The statements are actual normalized independent exponential hull hit expectation tending to gaussianBarrierCDF(t), and actual expected intrinsic normalized affine-chart missing volume tending to 1−GaussianCDF(t; variance π²/6−1) for all real t and all sample-count sequences bracketed eventually by exp(γ m+(t±d)√m) for each d>0. In the uniform simplex chart theorem, m=d+1, samples use the literal finite product chart measure and convexHull. This is not a random-volume almost-sure theorem or a generic abstract transfer result. See actual exact declaration signatures below.

Source and fresh proof object SHA256 (in actual public compile order), followed by wrapper metadata hashes and exact final declarations:

FPTGaussianBarrier430V3.lean 8408367773df76d57a990760a33d8bd0eca15ed17419c85c4047191348a25f89 6456b042099ecb5742ae35c1bbc1ccad12ac16893a2af83dd228156740e18843
FPTGaussianUnitExp430V3.lean f4d29a5820089f0b7918782ebbf8b89c0abb220b65aa99e22ae32c17b5dedb7d a9042d30b710459452edbc1e84436049fecf55b10fc96222ef27f755dfb6a0c0
FPTGaussianFinite430V3.lean a1bb35a175ce378103f1ac45faacc1f21dfa15c864181f32d49fd8df46a30521 3a8ea5aa231c2837514c95240193c743775d6d7327de30d3a1106ea5874d030d
FPTGaussianNormalized430V3.lean 29fa65c74961227e793590497c4e8c5eac614c364aa8f9b74220799f20c015ac 0d5e44ea67190bef5a52cf908b76ac6ef114174492486b38a4df8f9e4e4ffe8e
FPTGaussianVariance430V4.lean 5d4460f96225b30f1e577917225ed8ce67fa97735040c2ff724457e4a5918c51 17473a218ca5683f366df34810e4825d8a8f4b5d8de414750d4a5b30af2d5eae
FPTBarrier.lean 228a3a2a8d729bcbe5b79d94001224cb5e9e1123a4b9ed31d78c1fe003221678 214c9ff061be1662876a2ae8939f63ba125e603cb5d1e1768e3049c4e0ab5903
FPTMomentBall.lean 3179160851a3686f697fbc4f87c1962bce6a66f257a5f1e1cf22da7799670fce 1e1bd35f2573274b2a0cbaa726898a7ec023a9b578ef2e0f116602256494e385
FPTExpMoments.lean 97900e86760a949465b3eacd826b1518993019ea7d00f4ad97dea29d6734ff29 af8d3846905347cb96a345cd57dab217c2b9e911e001f9be32186713ae217021
FPTIndependentMoments.lean e5ff67ee65b1dd8617d3c46d8adf441ed42455bacff722a39c47738f8515f6f0 7398ef2a7acbdde8a653c5c94665f71de99a5a345d6d12ab87a5d701d90b05a1
FPTExponentialUnimodality.lean a4f2e191e2916f2c0226caf327f367531510e3c80d73e7cd0e11001b86eeec3b d92b2aa10d82eea98420c9b085b006aa9b51ade476cc35634a7e397266b8ad85
FPTTiltedMomentLaw.lean 2291253f82202092e53be468946d2a621d328eb2dc269c4471d66b51f2b8e473 94df7edc3245d416a7bb607da47db68b671c64199bf027f05b6878ecf3caa7c8
FPTConvolutionDensity.lean 56675964df07f2d83c9f73f65505fe1e2f680eab0308014d17e1de1c856e5727 deb7c5a2eecf98e61bd933856d7c6f5cc21d396fc31451a8b39e787ea019923d
FPTSignedDensity.lean e8c5a590fef55dfc969d5d309a4b041d33f7f86fde24c034d8d4896b73feb965 094897f51ec35ebe10296e96f6c1ad734e03a1f6ca5ee12faeac67c6d55103bf
FPTProductTilt.lean f72c679b6df9459f6d25babe04f4061c004c46a5ac941d7d692eccacc8ab10fe f2fb144850986b671eb287538b718dc59ec55a7779fa6d5089d993b6554e1595
FPTScaledAntiConcentration.lean 2cb18852795366f1b5d1bfb4cadcfb141cfa8f11573a88c06725cd5b3936d947 785e961472d7ff40aa46a3a55955fc1c2ac91ecbc679e2e684511aceb114db95
FPTTiltedLaplaceLaw.lean 4e05ca62df45d6209d86111a5f0f9dc1497cd391089ce2e811bb413148a27d7b e9f8c7efdf90aa7564c334a7c81d99c71cfbf3e19c7653db254223049a93ebf7
FPTNegativeMeanHalfspace.lean d49d687a7237ab3d8d41be261bbb4adbd34fd0986fcc3a599f4cbd90ff5fdea2 3a1b123ee3a63be1fef00f5b976e9589d73ee6ed2fda75f5ae28980414b40d5c
FPTNonnegativeMeanHalfspace.lean bdbbee73bd9daf323143a0d34236cacc97d46712aab1874ef32fe51a1f23dc5c 3f97a032c003ede32bc3ead613c04b402302320f9ae745efd0289e96c95565bb
FPTExponentialDepth.lean 653694a6f341fadc8b395dc54744e96d17c0f060879c568af7fe909585b82d4c 4afa7b16794f10fb65a44662e0c7b574b51fc0990b6d243e75e8685ce5e18018
FPTNormalizedExpDepth.lean 4eb3e2269019b44c4fe6bab71bae226d6b381dc807cf6c66343a6549149ddc67 864aebe2a17544400a11c8b0c16a0c56b099153d37605c3dc8d173a316604ac5
FPTStripAndMargin.lean 764c1c81d92514b7c17a64bbafcdcaacd75fba6bbb8f55ae7a609501248016af b2b4b2678f1ac71fb13113a6498087833515ffb4aff4d37e0bb59a5a5e5fbbc0
FPTGridCapture.lean 9b91fca05732cff973555030b9134ce38ea5b8849e64007719d0eb1a63aeacd9 daca89d9ac719bb7cb6cb25fdeae0585afdd2728c3015a63759698dccb428d48
FPTCaptureProbability.lean 0148fbd94125dd982dca526639b31fe18d1af9db4f8a549f45f91bf86b7d6c76 ac6d615a808e15276b1d33b288b0bec2be943d6c7bb3b8fa8aea855c19aa29a7
FPTCaptureExponential.lean 5b22fdd8e08f9958d360b2daf4f81dd479e586b18f4a224b23ef0211bc2d9854 292fdf7bfa3dcfebe3d3e47c8c14672e9f97177442790860d0c5560cd03b7acd
FPTJointCapture.lean 573ada795cb30205123b3b0a53faf53f664a330802a3a8024b46c075ac6ecd2e 210f91926f93403c09dacd0b044049757b85b0c828ae34b85717217b654cd721
FPTProductLebesgueDensity.lean dc6d971f03f510ed9613ff27131845c9756517716cdcf311ed10d90c7b6b936b 316ad745fc0b3b8f03d3aabbbf3f2335fd4c0b33486ce2cd0649499212adf9e1
FPTIntrinsicUniform.lean 68f0e713f8252eb42665a8e72b13bdd65602560894379bc3ed1f98d41bf44645 b662fff8f8274467feeccac20eb0db6340173c4845b7c5edb1c20f7d8ddf9899
FPTGaussianHullTransferBase.lean 8b91ee5e8cff192cd6e1f55a61a7b2bcada7c2ddf1f1e5b25b76b0f021123461 a68a761ff977743bcff0e3792a8b9ebf199fa59e6c107ba37a51a20e8298dc77
FPTCriticalWindowFinite.lean 7b32786280e7903becadb882c25d713013a1debbc96bb566ca4793d59dde74e3 fed178990420e6277e36d59a0ba3232033a0d8bc90f7d2059fe65aee631dc8d8
FPTCriticalWindowNumerics.lean 17ccede6d7479b45790a9de67e1b1a93a49e3095510776c3fe86523c4359fdbc 2a2a62de7f7d58090a99e6f0a91e449518a0004b4503a0bb07d3450c73553114
FPTGaussianHullWindow.lean 65ac79a82090a5b8ba237fb1f48bbf53eb96b0c66f8c1b17256c4f353a8de96d 3e72b3f5f1fa50aa04b90e047c2f647551f8db2dce1c4c44cb88024ff2ef88cb
ebae3b8e7f054de198b2f3c9f0450e895ee28eb78fc73ef60e0864717fdbf62f  build.sh
e1dc2346ac387688fcf415c45b1c6cae57ebc1e2f631aff1f4e94eff24cbf714  FPTIndependentFinalImport.lean
15d95db0e9d13d54643a094454f26cf61c7ca38ab1e3a338bb358940bd627e38  SOURCE-SHA256SUMS
7fa3e1543245d6f92ce84fb35a75dc824442ab0db590f93ec4dbeae397ef0bd6  compile-order.txt
36791283008c89efd8fdbea754aeb2ee79eded453fd2ed38e5f4937edd6a1fbf  lake-manifest.json
1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76  lean-toolchain
theorem normalized_exp_hull_gaussian_window (N : ℕ→ℕ) (t : ℝ)
    (hNlo : ∀ d>0,∀ᶠ m : ℕ in atTop,
      Real.exp (Real.eulerMascheroniConstant*(m:ℝ)+(t-d)*Real.sqrt (m:ℝ))≤(N m:ℝ))
    (hNhi : ∀ d>0,∀ᶠ m : ℕ in atTop,
      (N m:ℝ)≤Real.exp (Real.eulerMascheroniConstant*(m:ℝ)+(t+d)*Real.sqrt (m:ℝ))) :
    Tendsto (fun m=>expectedRawHit m (N m)) atTop (𝓝 (gaussianBarrierCDF t)) := by
theorem uniform_chart_expected_missing_gaussian_window (N : ℕ→ℕ) (t : ℝ)
    (hNlo : ∀ d>0,∀ᶠ m : ℕ in atTop,
      Real.exp (Real.eulerMascheroniConstant*(m:ℝ)+(t-d)*Real.sqrt (m:ℝ))≤(N m:ℝ))
    (hNhi : ∀ d>0,∀ᶠ m : ℕ in atTop,
      (N m:ℝ)≤Real.exp (Real.eulerMascheroniConstant*(m:ℝ)+(t+d)*Real.sqrt (m:ℝ))) :
    Tendsto (fun d : ℕ=>(∫⁻ Y : Fin (N (d+1))→Fin (d+1)→ℝ,
        uniformBarycentricChart d (convexHull ℝ (Set.range Y))ᶜ
        ∂Measure.pi (fun _ : Fin (N (d+1))=>uniformBarycentricChart d)).toReal)
      atTop (𝓝 (1-(gaussianReal 0 (Real.pi^2/6-1).toNNReal).real (Iic t))) := by


## Final importer outcome (08:40 UTC)

The separate unmodified public importer `import FPTGaussianHullWindow` emitted no output for 2m42s; interrupted with exit 130. This does not negate the successful actual compilation of all 31 public proof sources, but the unmodified wrapper did not complete. A local importer variant changed ONLY the header to modern module syntax:

```
module
public import FPTGaussianHullWindow
#check FPT.normalized_exp_hull_gaussian_window
#check FPT.uniform_chart_expected_missing_gaussian_window
#print axioms FPT.normalized_exp_hull_gaussian_window
#print axioms FPT.uniform_chart_expected_missing_gaussian_window
#print axioms FPTGaussian.unitExpCostVariance_exact
```

Exact variant SHA256 23939a4ab02ffa96ce05886dbbe8b839cbb174dacf42e5a3c524c6e0821df2fa. With identical LEAN_PATH (only the new public-source objects plus pinned dependency objects), `lean -j1 --root="$BUILD" FPTIndependentFinalImportModule.lean` completed exit 0, showing the imported actual statements and all three standard axiom reports. No proof module changed. Public wrapper can be corrected by changing the importer header and its SHA manifest; we do not claim the original legacy wrapper exited zero. Source proof declarations independently rebuilt and imported, actual theorem scope as above. All local sources were additionally checked for standalone `sorry`, `admit`, `axiom` tokens: none matched. Compiler released at 08:40:10 UTC.

Exact log hashes and complete variant importer output:
7ca8cfdfbf7e11c5493cdd363855b945a68ccfd3d9db3c7a7d962eca45d7b3c4  public-wrapper.log
f15fc064c6e6883217e2d0b85477ba7b1e408166e82d070fb337dcac1170df22  variant-import.log
FPT.normalized_exp_hull_gaussian_window (N : ℕ → ℕ) (t : ℝ)
  (hNlo : ∀ d > 0, ∀ᶠ (m : ℕ) in Filter.atTop, Real.exp (Real.eulerMascheroniConstant * ↑m + (t - d) * √↑m) ≤ ↑(N m))
  (hNhi : ∀ d > 0, ∀ᶠ (m : ℕ) in Filter.atTop, ↑(N m) ≤ Real.exp (Real.eulerMascheroniConstant * ↑m + (t + d) * √↑m)) :
  Filter.Tendsto (fun m => FPT.expectedRawHit m (N m)) Filter.atTop (nhds (FPT.gaussianBarrierCDF t))
FPT.uniform_chart_expected_missing_gaussian_window (N : ℕ → ℕ) (t : ℝ)
  (hNlo : ∀ d > 0, ∀ᶠ (m : ℕ) in Filter.atTop, Real.exp (Real.eulerMascheroniConstant * ↑m + (t - d) * √↑m) ≤ ↑(N m))
  (hNhi : ∀ d > 0, ∀ᶠ (m : ℕ) in Filter.atTop, ↑(N m) ≤ Real.exp (Real.eulerMascheroniConstant * ↑m + (t + d) * √↑m)) :
  Filter.Tendsto
    (fun d =>
      (∫⁻ (Y : Fin (N (d + 1)) → Fin (d + 1) → ℝ),
          (FPT.uniformBarycentricChart d)
            ((convexHull ℝ) (Set.range Y))ᶜ ∂MeasureTheory.Measure.pi fun x => FPT.uniformBarycentricChart d).toReal)
    Filter.atTop (nhds (1 - (ProbabilityTheory.gaussianReal 0 (Real.pi ^ 2 / 6 - 1).toNNReal).real (Set.Iic t)))
'FPT.normalized_exp_hull_gaussian_window' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.uniform_chart_expected_missing_gaussian_window' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPTGaussian.unitExpCostVariance_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
