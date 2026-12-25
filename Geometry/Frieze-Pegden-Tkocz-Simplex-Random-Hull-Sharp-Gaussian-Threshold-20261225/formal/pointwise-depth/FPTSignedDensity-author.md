# Actual finite signed independent exponential density quasiconcavity — Lean checked

Exact source /agent_notes/Frieze-Pegden-Tkocz-Actual-Finite-Signed-Independent-Exponential-Density-Quasiconcavity-Partial-Lean-20261225.lean, 15172 UTF8 bytes SHA256 4373565ff9a42ed73aa99d5642dd904acb134d2437826d32a69e3b869d6142b1. Basename FPTSignedDensity.lean. Imports exact FPTConvolutionDensity.lean (7807B SHA3349e924...) and FPTIndependentMoments.lean (7349B SHA6ec83019...), both previously independently replayed and compiled to exact local .olean together with their exact dependencies. 
Actual Lean4.19.0 commit6caaee842e94 Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; separate scratch project /workspace/scratch/01fd41cb57a8/fpt-lean419-analytic-cache.
Final command `lake env lean -o .lake/build/lib/lean/FPTSignedDensity.olean FPTSignedDensity.lean` with PATH pinned Lean. Exit0, no warnings/errors, seven #print axioms standard-only [propext, Classical.choice, Quot.sound]: map_density_mul, hasQCDensity_scale, hasQCDensity_exponential, expMeasure_scale_positive, add_signed_exp_hasQC, independent_signed_exp_sum_hasQC, probability_density_interval_mass. Source grep no sorry/admit/axiom. 

Actual theorem: for arbitrary finite jointly independent real E_i with exact pushforward exponential laws expMeasure(r_i), all r_i>0, arbitrary real coefficients a_i, if at least one coefficient in the finite sum is nonzero, law of Σ a_i E_i possesses a nonnegative measurable Lebesgue-integrable interval-quasiconcave density. No density/shape hypothesis on the sum assumed. Actual Mathlib probability laws and iIndepFun throughout.
- Exact generic map_density_mul scaling with |a⁻¹| and f(a⁻¹x) for every nonzero a, including reflection, via actual Lebesgue measure scaling Real.map_volume_mul_left and lintegral map.
- Nonnegative measurable probability density integrability and scale preservation of interval QC, handles both signs.
- Actual expPDFReal has QC (zero for negative, decreasing for nonnegative).
- Actual positive scaling maps expMeasure r to expMeasure(r/a).
- Actual independent addition maps to Measure.conv via indepFun_iff_map_prod_eq_prod_map_map.
- Positive exp addition uses verified expSmooth convolution measure+QC; negative uses reflection before/after positive addition, with genuine Measure.map identities. 
- Finite jointly independent family induction: zero coefficients skipped, first nonzero scaled exp density, later signed additions preserve density; use iIndepFun.comp and independence of partial sum with new coordinate. 
- Exact probability_density_interval_mass connects actual withDensity measure to Lebesgue-Bochner interval masses, for anti-concentration theorem.

This completes the previously missing actual tilted exponential sum density shape derivation; combined with already checked actual tilted moment law and generic anti-concentration, remaining scale-correct Laplace bridge, product likelihood, through-point halfspace lower bound and simplex transport still separate. No full sharp threshold label. 

Replay from same pinned project. Save exact predecessor files with original basenames; compile sequential to .lake/build/lib/lean: FPTExpMoments.lean, FPTIndependentMoments.lean, FPTExponentialUnimodality.lean, FPTConvolutionDensity.lean; then check FPTSignedDensity.lean. No external code reused. Independent replay required before publication of new exact file.