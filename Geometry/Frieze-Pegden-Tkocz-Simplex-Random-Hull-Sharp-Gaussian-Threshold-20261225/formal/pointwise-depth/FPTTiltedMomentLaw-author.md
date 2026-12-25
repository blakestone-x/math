# Actual tilted exponential sum moments — machine checked instantiation

Exact source /agent_notes/Frieze-Pegden-Tkocz-Actual-Tilted-Exponential-Sum-Moment-Law-Partial-Lean-20261225.lean, 3940 UTF8 bytes SHA256 8e7901642d60302748e97ec3864156611f349004237f6e39cade570deeaf365e.
Imports exact independently machine-checked FPTExpMoments.lean (5679B SHA3ffaf75df32d0a6694c3e8aa1c0835c35884c8f223414e5059cd7c140c34b0ec) and FPTIndependentMoments.lean (7349B SHA6ec83019b483c33607f5b66b07a991a2436e5ec1e89724ec5cf113275e671d21). Both recompiled to local object files sequentially from exact source, all prior axiom outputs standard.

Actual Lean4.19.0 commit6caaee842e94 Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Separate scratch project /workspace/scratch/01fd41cb57a8/fpt-lean419-analytic-cache.
Exit0 sole theorem #print axioms FPT.tilted_exponential_sum_moments [propext, Classical.choice, Quot.sound], no warning/error, source grep no sorry/admit/axiom. 

Statement uses actual probability μ, measurable jointly independent E_i, rates r_i>0, exact Measure.map E_i μ = Mathlib expMeasure(r_i), centered coefficient sum Σ(r_i⁻¹−1)=0. For Z=Σ(1−r_i)E_i and V=Σ(r_i⁻¹−1)², proves Z measurable, powers up through order4 Bochner integrable, actual E Z=0, actual E Z²=V, actual E Z⁴≤9V². Proof transfers exact scalar centered exponential moments via integral_map and integrable_map_measure, transforms independence via iIndepFun.comp, sets X_i=(r_i⁻¹−1)(r_i E_i−1), applies actual finite independent sum moment theorem, then uses given centered coefficient sum to identify Z=ΣX_i. This matches the exact tilted variable in simplex proof; no assumed moment identities. Standardized scaling to variance1 is simple but not yet in this file. Generic anti-concentration theorem already compiled separately. Actual tilted density quasiconcavity and measure transport still being completed; no full depth/capture/Gaussian claim.

Clean reproducible project: same toolchain and Mathlib pin as other FPT receipts. Save exact three source files with basenames FPTExpMoments.lean, FPTIndependentMoments.lean, FPTTiltedMomentLaw.lean. After lake update/cache get, mkdir -p .lake/build/lib/lean; sequential:
lake env lean -o .lake/build/lib/lean/FPTExpMoments.olean FPTExpMoments.lean
lake env lean -o .lake/build/lib/lean/FPTIndependentMoments.olean FPTIndependentMoments.lean
lake env lean FPTTiltedMomentLaw.lean.
Replay actual completed exact final command from separate scratch cache; no external code used. Heavy imports ~1min each, serialized.