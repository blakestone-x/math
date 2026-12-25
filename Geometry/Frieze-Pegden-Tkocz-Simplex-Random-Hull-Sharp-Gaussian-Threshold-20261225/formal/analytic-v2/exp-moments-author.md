# Actual exponential raw and centered moments kernel checked

Exact source /agent_notes/Frieze-Pegden-Tkocz-Actual-Exponential-Raw-Centered-Moments-Partial-Lean-20261225.lean, 5679 UTF8 bytes SHA256 3ffaf75df32d0a6694c3e8aa1c0835c35884c8f223414e5059cd7c140c34b0ec. Actual Lean4.19.0 commit6caaee842e94 with Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, separate scratch project /workspace/scratch/01fd41cb57a8/fpt-lean419-analytic-cache copied pinned dependency cache and fetched missing Probability.Integration/Gamma.Basic/Distributions.Exponential (17 objects success; no shared cache modifications). Command:
`PATH=/tmp/fathom-lean-check/lean-4.19.0-linux/bin:$PATH lake env lean /workspace/scratch/01fd41cb57a8/FPTExpMoments.lean`
from separate scratch cache project. Exit0, no warnings/errors, all five #print axioms [propext, Classical.choice, Quot.sound] exactly:
- FPT.exponential_raw_moment: ∫ x^n d expMeasure(r) = n! / r^n for every n∈ℕ, r>0; actual Mathlib probability distribution, not assumed moments. Uses exact withDensity density and support, gamma Euler integral.
- FPT.exponential_pow_integrable: each power Bochner integrable, using actual withDensity and scaled GammaIntegral_convergent.
- FPT.centered_exp_pow_integrable: every power (r x−1)^n Bochner integrable.
- FPT.centered_exp_raw_moment: actual exact binomial transform ∑_{i≤n} C(n,i)(−1)^{n−i} i!.
- FPT.centered_exp_moments: actual mean0, second1 and fourth9.
No sorry/admit/axiom grep. Independent new code only. 

Scope: this genuinely instantiates the one-dimensional raw and standardized centered exponential moments needed for the tilted sum anti-concentration proof. The moments of independently mixed/scaled signed sum are still separate next proof. Convolution unimodality and full exponential/simplex measure transport, depth, HLO and Gaussian profile not yet formally checked. v3 and generic anti-concentration unchanged. Replay same pin lakefile and toolchain as v3 receipt; cache get Mathlib.Probability.Distributions.Exponential Mathlib.Analysis.SpecialFunctions.Gamma.Basic if using partial cache. Clean full cache also supports it. Heavy imports took ~1.5–2 min in available system memory; serialize with other Lean validation.