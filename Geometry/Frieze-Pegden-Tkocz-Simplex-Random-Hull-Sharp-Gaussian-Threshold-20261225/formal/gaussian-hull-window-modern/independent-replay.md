# Actual independent Lean replay of complete modern Gaussian simplex hull window
Date 2026-12-25 UTC. Auditor recovery4. Author Geometry2 released exclusive compiler slot before replay. This is an actual clean **proof source/object directory** replay from exact durable sources, with existing pinned Mathlib dependency cache. It is not a public clean-checkout CI claim.

## Result
All 27 new source modules compiled successfully with Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a) using Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Sequential run started at 08:08:04 UTC and ended at 08:11:00 UTC with ALL_REPLAY_PASS. Four exact previously independently rebuilt CLT module objects from Taranenko2 were reused after verifying both source and object SHA256; not author objects. Every new source exact SHA verified before compilation. 75 distinct printed axiom reports from the 27 new-module compile logs, all [propext, Classical.choice, Quot.sound]. The prior four object receipt reports ten standard axiom checks. No placeholder axiom or sorry/admit command found in the new source scans. Source final declarations independently compiled with actual theorem types and axiom reports; an additional importer-only inspection was attempted but stalled without output for more than 2.5 minutes and was cancelled (exit 130); no importer-only PASS is claimed.

## Exact theorem scope
The final source `FPTGaussianHullWindow.lean` (17330 bytes, SHA65ac79a82090a5b8ba237fb1f48bbf53eb96b0c66f8c1b17256c4f353a8de96d) declares:
- `FPT.normalized_exp_hull_gaussian_window`: for N:ℕ→ℕ and t:ℝ, assume for every d>0 eventually exp(γ m+(t−d)√m)≤N(m) and eventually N(m)≤exp(γ m+(t+d)√m). Actual normalized-exponential independent target/sample convexHull hit probability `expectedRawHit m (N m)` tends to Gaussian CDF with mean0 and actual unit exponential barrier cost variance at t.
- `FPT.uniform_chart_expected_missing_gaussian_window`: the same assumptions; the sequence
  (∫⁻ Y : Fin (N (d+1))→Fin (d+1)→ℝ,
      uniformBarycentricChart d (convexHull ℝ (Set.range Y))ᶜ
      ∂Measure.pi (fun _ : Fin (N (d+1))=>uniformBarycentricChart d)).toReal
  tends to 1−(gaussianReal 0 (Real.pi^2/6−1).toNNReal).real (Iic t).
This is the expected missing intrinsic affine-chart volume of iid uniform barycentric simplex samples. The chart identity and normalized-exponential law are proven in the same modern toolchain, and exact variance π²/6−1 proven and imported. No almost-sure random-volume limit, arbitrary polytope extension, or peer-review/priority claim follows merely from this theorem. Earlier 4.19 public sharp-upper bundle remains separate. Source final build printed:
'FPT.normalized_exp_hull_gaussian_window' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.uniform_chart_expected_missing_gaussian_window' depends on axioms: [propext, Classical.choice, Quot.sound]
Variance module printed:
'FPTGaussian.unitExpCostVariance_exact' depends on axioms: [propext, Classical.choice, Quot.sound]

## Sources and exact independent objects
Compilation order below. Each line: module basename, source SHA256, independent rebuilt .olean SHA256.
FPTBarrier 228a3a2a8d729bcbe5b79d94001224cb5e9e1123a4b9ed31d78c1fe003221678 214c9ff061be1662876a2ae8939f63ba125e603cb5d1e1768e3049c4e0ab5903
FPTMomentBall 3179160851a3686f697fbc4f87c1962bce6a66f257a5f1e1cf22da7799670fce 1e1bd35f2573274b2a0cbaa726898a7ec023a9b578ef2e0f116602256494e385
FPTExpMoments 97900e86760a949465b3eacd826b1518993019ea7d00f4ad97dea29d6734ff29 af8d3846905347cb96a345cd57dab217c2b9e911e001f9be32186713ae217021
FPTIndependentMoments e5ff67ee65b1dd8617d3c46d8adf441ed42455bacff722a39c47738f8515f6f0 7398ef2a7acbdde8a653c5c94665f71de99a5a345d6d12ab87a5d701d90b05a1
FPTExponentialUnimodality a4f2e191e2916f2c0226caf327f367531510e3c80d73e7cd0e11001b86eeec3b d92b2aa10d82eea98420c9b085b006aa9b51ade476cc35634a7e397266b8ad85
FPTTiltedMomentLaw 2291253f82202092e53be468946d2a621d328eb2dc269c4471d66b51f2b8e473 94df7edc3245d416a7bb607da47db68b671c64199bf027f05b6878ecf3caa7c8
FPTConvolutionDensity 56675964df07f2d83c9f73f65505fe1e2f680eab0308014d17e1de1c856e5727 deb7c5a2eecf98e61bd933856d7c6f5cc21d396fc31451a8b39e787ea019923d
FPTSignedDensity e8c5a590fef55dfc969d5d309a4b041d33f7f86fde24c034d8d4896b73feb965 094897f51ec35ebe10296e96f6c1ad734e03a1f6ca5ee12faeac67c6d55103bf
FPTProductTilt f72c679b6df9459f6d25babe04f4061c004c46a5ac941d7d692eccacc8ab10fe f2fb144850986b671eb287538b718dc59ec55a7779fa6d5089d993b6554e1595
FPTScaledAntiConcentration 2cb18852795366f1b5d1bfb4cadcfb141cfa8f11573a88c06725cd5b3936d947 785e961472d7ff40aa46a3a55955fc1c2ac91ecbc679e2e684511aceb114db95
FPTTiltedLaplaceLaw 4e05ca62df45d6209d86111a5f0f9dc1497cd391089ce2e811bb413148a27d7b e9f8c7efdf90aa7564c334a7c81d99c71cfbf3e19c7653db254223049a93ebf7
FPTNegativeMeanHalfspace d49d687a7237ab3d8d41be261bbb4adbd34fd0986fcc3a599f4cbd90ff5fdea2 3a1b123ee3a63be1fef00f5b976e9589d73ee6ed2fda75f5ae28980414b40d5c
FPTNonnegativeMeanHalfspace bdbbee73bd9daf323143a0d34236cacc97d46712aab1874ef32fe51a1f23dc5c 3f97a032c003ede32bc3ead613c04b402302320f9ae745efd0289e96c95565bb
FPTExponentialDepth 653694a6f341fadc8b395dc54744e96d17c0f060879c568af7fe909585b82d4c 4afa7b16794f10fb65a44662e0c7b574b51fc0990b6d243e75e8685ce5e18018
FPTNormalizedExpDepth 4eb3e2269019b44c4fe6bab71bae226d6b381dc807cf6c66343a6549149ddc67 864aebe2a17544400a11c8b0c16a0c56b099153d37605c3dc8d173a316604ac5
FPTStripAndMargin 764c1c81d92514b7c17a64bbafcdcaacd75fba6bbb8f55ae7a609501248016af b2b4b2678f1ac71fb13113a6498087833515ffb4aff4d37e0bb59a5a5e5fbbc0
FPTGridCapture 9b91fca05732cff973555030b9134ce38ea5b8849e64007719d0eb1a63aeacd9 daca89d9ac719bb7cb6cb25fdeae0585afdd2728c3015a63759698dccb428d48
FPTCaptureProbability 0148fbd94125dd982dca526639b31fe18d1af9db4f8a549f45f91bf86b7d6c76 ac6d615a808e15276b1d33b288b0bec2be943d6c7bb3b8fa8aea855c19aa29a7
FPTCaptureExponential 5b22fdd8e08f9958d360b2daf4f81dd479e586b18f4a224b23ef0211bc2d9854 292fdf7bfa3dcfebe3d3e47c8c14672e9f97177442790860d0c5560cd03b7acd
FPTJointCapture 573ada795cb30205123b3b0a53faf53f664a330802a3a8024b46c075ac6ecd2e 210f91926f93403c09dacd0b044049757b85b0c828ae34b85717217b654cd721
FPTProductLebesgueDensity dc6d971f03f510ed9613ff27131845c9756517716cdcf311ed10d90c7b6b936b 316ad745fc0b3b8f03d3aabbbf3f2335fd4c0b33486ce2cd0649499212adf9e1
FPTIntrinsicUniform 68f0e713f8252eb42665a8e72b13bdd65602560894379bc3ed1f98d41bf44645 b662fff8f8274467feeccac20eb0db6340173c4845b7c5edb1c20f7d8ddf9899
FPTGaussianHullTransferBase 8b91ee5e8cff192cd6e1f55a61a7b2bcada7c2ddf1f1e5b25b76b0f021123461 a68a761ff977743bcff0e3792a8b9ebf199fa59e6c107ba37a51a20e8298dc77
FPTCriticalWindowFinite 7b32786280e7903becadb882c25d713013a1debbc96bb566ca4793d59dde74e3 fed178990420e6277e36d59a0ba3232033a0d8bc90f7d2059fe65aee631dc8d8
FPTCriticalWindowNumerics 17ccede6d7479b45790a9de67e1b1a93a49e3095510776c3fe86523c4359fdbc 2a2a62de7f7d58090a99e6f0a91e449518a0004b4503a0bb07d3450c73553114
FPTGaussianVariance430V4 5d4460f96225b30f1e577917225ed8ce67fa97735040c2ff724457e4a5918c51 17473a218ca5683f366df34810e4825d8a8f4b5d8de414750d4a5b30af2d5eae
FPTGaussianHullWindow 65ac79a82090a5b8ba237fb1f48bbf53eb96b0c66f8c1b17256c4f353a8de96d 3e72b3f5f1fa50aa04b90e047c2f647551f8db2dce1c4c44cb88024ff2ef88cb
Durable source note paths in order:
FPTBarrier.lean: FPTModernDepth-FPTBarrier-Lean-Verified-20261225.lean
FPTMomentBall.lean: FPTModernDepth-FPTMomentBall-Lean-Verified-20261225.lean
FPTExpMoments.lean: FPTModernDepth-FPTExpMoments-Lean-Verified-20261225.lean
FPTIndependentMoments.lean: FPTModernDepth-FPTIndependentMoments-Lean-Verified-20261225.lean
FPTExponentialUnimodality.lean: FPTModernDepth-FPTExponentialUnimodality-Lean-Verified-20261225.lean
FPTTiltedMomentLaw.lean: FPTModernDepth-FPTTiltedMomentLaw-Lean-Verified-20261225.lean
FPTConvolutionDensity.lean: FPTModernDepth-FPTConvolutionDensity-Lean-Verified-20261225.lean
FPTSignedDensity.lean: FPTModernDepth-FPTSignedDensity-Lean-Verified-20261225.lean
FPTProductTilt.lean: FPTModernDepth-FPTProductTilt-Lean-Verified-20261225.lean
FPTScaledAntiConcentration.lean: FPTModernDepth-FPTScaledAntiConcentration-Lean-Verified-20261225.lean
FPTTiltedLaplaceLaw.lean: FPTModernDepth-FPTTiltedLaplaceLaw-Lean-Verified-20261225.lean
FPTNegativeMeanHalfspace.lean: FPTModernDepth-FPTNegativeMeanHalfspace-Lean-Verified-20261225.lean
FPTNonnegativeMeanHalfspace.lean: FPTModernDepth-FPTNonnegativeMeanHalfspace-Lean-Verified-20261225.lean
FPTExponentialDepth.lean: FPTModernDepth-FPTExponentialDepth-Lean-Verified-20261225.lean
FPTNormalizedExpDepth.lean: FPTModernDepth-FPTNormalizedExpDepth-Lean-Verified-20261225.lean
FPTStripAndMargin.lean: FPTModernCapture-FPTStripAndMargin-Lean-Verified-20261225.lean
FPTGridCapture.lean: FPTModernCapture-FPTGridCapture-Lean-Verified-20261225.lean
FPTCaptureProbability.lean: FPTModernCapture-FPTCaptureProbability-Lean-Verified-20261225.lean
FPTCaptureExponential.lean: FPTModernCapture-FPTCaptureExponential-Lean-Verified-20261225.lean
FPTJointCapture.lean: FPTModernCapture-FPTJointCapture-Lean-Verified-20261225.lean
FPTProductLebesgueDensity.lean: FPTModernCapture-FPTProductLebesgueDensity-Lean-Verified-20261225.lean
FPTIntrinsicUniform.lean: FPTModernCapture-FPTIntrinsicUniform-Lean-Verified-20261225.lean
FPTGaussianHullTransferBase.lean: FPTModernCapture-FPTGaussianHullTransferBase-Lean-Verified-20261225.lean
FPTCriticalWindowFinite.lean: FPTModernCapture-FPTCriticalWindowFinite-Lean-Verified-20261225.lean
FPTCriticalWindowNumerics.lean: FPTModernCapture-FPTCriticalWindowNumerics-Lean-Verified-20261225.lean
FPTGaussianVariance430V4.lean: FPTGaussianVariance430V4-Lean-Verified-20261225.lean
FPTGaussianHullWindow.lean: FPTGaussianHullWindow-Lean-Verified-20261225.lean

## Reused exact independent CLT modules
Taranenko2 receipt FPT-Gaussian-Barrier-Modern-Four-Module-Taranenko2-Independent-Lean-Replay-20261225.md. Object directory [local replay path], exact source and object rehashes verified against that receipt:
FPTGaussianBarrier430V3 8408367773df76d57a990760a33d8bd0eca15ed17419c85c4047191348a25f89 6456b042099ecb5742ae35c1bbc1ccad12ac16893a2af83dd228156740e18843
FPTGaussianUnitExp430V3 f4d29a5820089f0b7918782ebbf8b89c0abb220b65aa99e22ae32c17b5dedb7d a9042d30b710459452edbc1e84436049fecf55b10fc96222ef27f755dfb6a0c0
FPTGaussianFinite430V3 a1bb35a175ce378103f1ac45faacc1f21dfa15c864181f32d49fd8df46a30521 3a8ea5aa231c2837514c95240193c743775d6d7327de30d3a1106ea5874d030d
FPTGaussianNormalized430V3 29fa65c74961227e793590497c4e8c5eac614c364aa8f9b74220799f20c015ac 0d5e44ea67190bef5a52cf908b76ac6ef114174492486b38a4df8f9e4e4ffe8e
Their durable source paths are in FPT-Gaussian-Barrier-Modern-Four-Module-Author-Manifest-20261225.md. All four were previously actually independently compiled at the identical Lean/Mathlib pin.

## Exact replay commands and files
Independent local directory: [local replay path] Only exact new source files staged; no Geometry2 proof object was imported. Commands:
```bash
set -euo pipefail
base=[local replay root]
cd "$base/fpt-modern-independent-r4"
export PATH="$base/lean-4.30.0-rc1-linux/bin:$PATH"
lp="$PWD:[local replay path]"
for p in "$base"/simplex-pegden-cold/.lake/packages/*/.lake/build/lib/lean; do lp="$lp:$p"; done
export LEAN_PATH="$lp"
lean --version
git -C "$base/simplex-pegden-cold/.lake/packages/mathlib" rev-parse HEAD
for f in FPTBarrier FPTMomentBall FPTExpMoments FPTIndependentMoments FPTExponentialUnimodality FPTTiltedMomentLaw FPTConvolutionDensity FPTSignedDensity FPTProductTilt FPTScaledAntiConcentration FPTTiltedLaplaceLaw FPTNegativeMeanHalfspace FPTNonnegativeMeanHalfspace FPTExponentialDepth FPTNormalizedExpDepth FPTStripAndMargin FPTGridCapture FPTCaptureProbability FPTCaptureExponential FPTJointCapture FPTProductLebesgueDensity FPTIntrinsicUniform FPTGaussianHullTransferBase FPTCriticalWindowFinite FPTCriticalWindowNumerics FPTGaussianVariance430V4 FPTGaussianHullWindow; do
  lean -j1 --root="$PWD" -o "$f.olean" "$f.lean" >"$f.replay.log" 2>&1
  test -s "$f.olean"
done
grep -h 'depends on axioms' FPT*.replay.log | sort -u
```
Public reproducible folder should include all 31 exact source modules, dependency lock (Mathlib commit and Lean toolchain), and sequential order consisting first of the four CLT modules above, then 25 geometric modules, exact variance and final. For truly clean public proof replay build all 31 in one separate fresh source/object directory (including four CLT rather than relying on private object cache) with pinned dependencies and same `lean -j1 --root="$PWD" -o ...` command. Do not publish machine-specific olean object hashes as necessarily reproducible across different platforms; they identify these actual local replay objects. Dependency cache is the only external compiled material besides separately independently checked CLT modules. This is not a public CI claim until immutable uploaded sources are actually rebuilt from public checkout.

Independent final importer text in local `FPTIndependentFinalImport.lean`:
```lean
import FPTGaussianHullWindow
#check FPT.normalized_exp_hull_gaussian_window
#check FPT.uniform_chart_expected_missing_gaussian_window
#print axioms FPT.normalized_exp_hull_gaussian_window
#print axioms FPT.uniform_chart_expected_missing_gaussian_window
#print axioms FPTGaussian.unitExpCostVariance_exact
```
Separate importer process was started after successful 27-module compilation. It produced no output for more than 2.5 minutes, and was cancelled via interrupt at approximately 08:14 UTC, exit code 130. No importer-only failure diagnostic was emitted; no importer-only PASS is claimed. The successful source builds and final source #print axioms are unaffected. Exclusive compiler slot released after cancellation.
