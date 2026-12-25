# Actual measure-additive convolution density identification — machine checked

Exact source /agent_notes/Frieze-Pegden-Tkocz-Actual-Measure-Convolution-Exponential-Density-Partial-Lean-20261225.lean, 7807 UTF8 bytes SHA256 3349e9243a354408a127e483e8dded01e9823f301bb67add587505e68e700bc6.
Imports exact already checked FPTExponentialUnimodality.lean (16009B SHAdd27ef2c2c3e618a1e0a94fa45959e82d624ec9335daf1917a2e7e06f1785002) and FPTExpMoments.lean (5679B SHA3ffaf75df32d0a6694c3e8aa1c0835c35884c8f223414e5059cd7c140c34b0ec). Both recompiled exact source to local .olean prior to final compile. No external code.

Actual Lean4.19.0 commit6caaee842e94 Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; separate scratch project /workspace/scratch/01fd41cb57a8/fpt-lean419-analytic-cache. Fetched only missing Mathlib.MeasureTheory.Group.Convolution and Group.LIntegral cache (1 object, success).
Exit0 no warnings/errors; all four #print axioms standard-only [propext, Classical.choice, Quot.sound]: conv_withDensity_real, expSmooth_ennConvDensity, expSmooth_conv_measure, expSmooth_integrable. Grep no sorry/admit/axiom.

Results:
- Generic actual measure convolution: for measurable ENNReal f,g and s-finite second density measure, (Leb.withDensity f).conv(Leb.withDensity g) = Leb.withDensity(z↦∫⁻ f(x)g(z−x)dx), from Measure.ext_of_lintegral, Measure.lintegral_conv, actual Lebesgue translation invariance and nonnegative Fubini.
- Real expSmooth exact ENNReal convolution density identification for nonnegative measurable integrable f, arbitrary r>0, using actual Mathlib exponentialPDF, exact support and real-exponential algebra. Proves expSmooth nonnegative and measurable.
- Actual measure convolution (Leb.withDensity(ofReal f)).conv(expMeasure r) = Leb.withDensity(ofReal(expSmooth r f)). This is the genuine probability-law connection, not just abstract transform.
- If f's measure is probability, expSmooth is integrable (actual convolution probability mass and finite lintegral); combined with previous verified quasiconcavity theorem, positive exponential density smoothing preserves all needed properties for finite iteration.

Still to add actual signed coefficient/negative exponential reflection and integration into arbitrary finite independent sum law with nonzero variance, then scaled density-Laplace bound. Actual tilted moment law already kernel checked separately. No full lower depth or sharp threshold label.

Replay same pinned project; save exact predecessor sources with original basenames. Compile FPTExpMoments and FPTExponentialUnimodality to .lake/build/lib/lean/*.olean via lake env lean -o, then lake env lean FPTConvolutionDensity.lean. Clean full cache supported; selective cache Mathlib.MeasureTheory.Group.Convolution and Mathlib.MeasureTheory.Group.LIntegral if necessary. Independent replay still required before publication of these specific formal components.