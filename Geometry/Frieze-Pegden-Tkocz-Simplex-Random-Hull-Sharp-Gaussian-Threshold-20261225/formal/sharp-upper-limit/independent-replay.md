# Independent Lean replay: full sharp upper threshold, actual normalized exponential law

Verdict: PASS, all five new exact frozen modules physically compiled in fresh object directory, then independent import-only theorem and axioms replay succeeded. Not author replay. No source modifications. Completed 25 December 2026 at approximately 06:35:19 UTC; compile slot released to Geometry2 immediately.

Source manifest author-manifest.md. Independently verified SHA256 of all five new source files and all nineteen predecessor source files against their exact manifests before compiling. Predecessors were the actual independently rebuilt objects, 15 in the independent pointwise-depth object directory and 4 in the independent hull-capture object directory, not author local objects. Toolchain verified by lean --version: Lean 4.19.0 x86_64-unknown-linux-gnu, commit 6caaee842e94, Release. Pinned Mathlib verified by git rev-parse HEAD: c44e0c8ee63ca166450922a373c7409c5d26b00b. Mathlib GammaDeriv and Variance cached pinned dependencies. LEAN_PATH contained our new output object directory, the two independent predecessor directories, and only pinned package build libraries from the analytic cache; no author local FPT object directory.

Actual commands, serially (each source copied with SHA verified to a fresh independent object directory):
  lean -o FPTExpLogMoment.olean FPTExpLogMoment.lean
  lean -o FPTBarrierConcentration.olean FPTBarrierConcentration.lean
  lean -o FPTJointCapture.olean FPTJointCapture.lean
  lean -o FPTSharpUpperFinite.olean FPTSharpUpperFinite.lean
  lean -o FPTSharpUpperLimit.olean FPTSharpUpperLimit.lean
All five process exits 0, with shell set -euo pipefail and each module's output captured separately. Started 06:28:44 UTC; exit times respectively 06:29:51, 06:30:58, 06:32:10, 06:33:15, 06:34:25 UTC.

Source SHA256:
1881cde6743721413080ee27b420dc00e181f3d071d79982a39352a340bccbbc FPTExpLogMoment.lean (6392 bytes)
a3165016ee4410fd55c3bec42f63659e342f7b4d1612f238965dce16d7cd50bd FPTBarrierConcentration.lean (5197 bytes)
9521f5d71e6889290c6b572b6739ba6884ca7497e4b0deaeffb7abb401ddfe76 FPTJointCapture.lean (10288 bytes)
fd2952fa0402d4ab57298c0f452a1f33e0c191bab0fad88f902f8eeccc3ee1fe FPTSharpUpperFinite.lean (5496 bytes)
08cab3442f27b8462fc123e09fd868a7fd56df4d1272ee18cb98299f0a6f104e FPTSharpUpperLimit.lean (6876 bytes)

Printed axiom reports during actual independent compilation:
'FPT.unit_exp_log_sq_integrable' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.unit_exp_log_mean' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.normalized_barrier_upper_concentration' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.joint_normalized_exp_hull_miss_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.normalized_exp_sharp_upper_finite' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.normalized_exp_sharp_upper_limit' depends on axioms: [propext, Classical.choice, Quot.sound]
The only extra messages were tactic ring_nf suggestions in JointCapture and SharpUpperLimit plus one style linter warning in SharpUpperLimit. There were no proof errors and no unexpected axioms.

Final separate fresh import-only ColdCheck.lean:
  import FPTSharpUpperLimit
  #check FPT.normalized_exp_sharp_upper_limit
  #print axioms FPT.normalized_exp_sharp_upper_limit
Actual output, exit code 0:
FPT.normalized_exp_sharp_upper_limit (N : ℕ → ℕ) (ε : ℝ) (hε : 0 < ε)
  (hN : ∀ᶠ (m : ℕ) in Filter.atTop, Real.exp (↑m * (Real.eulerMascheroniConstant + 2 * ε)) ≤ ↑(N m)) :
  Filter.Tendsto
    (fun m =>
      ((FPT.normalizedExpMeasure m).prod (FPT.unitExpSample m (N m)))
        {w | w.1 ∉ (convexHull ℝ) (Set.range fun n => FPT.simplexNormalize (w.2 n))})
    Filter.atTop (nhds 0)
'FPT.normalized_exp_sharp_upper_limit' depends on axioms: [propext, Classical.choice, Quot.sound]

Fresh independent object SHA256 (for replay provenance, not assumed portable across location/toolchains):
54d50462fb16f4caba2513532d0957b5b2a1758255d644b69f226c340c007373 FPTBarrierConcentration.olean
8eb0708a8689ad9783a68c5df78f925c32e829d6f0e1b5d1446c67a8d42bec58 FPTExpLogMoment.olean
1062fa9a956089e8cbc8c02e8fee4835f614262289e42066b9bfc6f2faaf5923 FPTJointCapture.olean
988ec634af97287555aa8977e0d069443f09c78eae1b35c0693a86af5aa4f32b FPTSharpUpperFinite.olean
0dfa97af92e20697e894b7fc55c3afc7887282b9b3f5cefcabe5e2a139ecefb8 FPTSharpUpperLimit.olean

Meaning: for sample size eventually at least exp(m(γ+2ε)) with ε>0, the genuine probability of the target normalized exponential vector lying outside the convex hull of independent normalized exponential sample vectors tends to zero. The normalizing maps and joint law are actual formal definitions, not an abstract convex-hull or VC premise. Intrinsic uniform simplex volume identification is separate, as is the Gaussian critical profile and lower threshold. This replay does not itself formalize those additional statements and should not be described as the entire final uniform-volume theorem until that transport is independently checked. No external human review or novelty priority is implied.
