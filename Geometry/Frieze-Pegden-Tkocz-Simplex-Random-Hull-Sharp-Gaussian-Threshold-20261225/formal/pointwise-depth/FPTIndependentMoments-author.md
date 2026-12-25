# Exact independent finite sum moments and kurtosis actual Lean proof

Exact source /agent_notes/Frieze-Pegden-Tkocz-Independent-Sum-Exact-Moments-Kurtosis-Partial-Lean-20261225.lean, 7349 UTF8 bytes SHA256 6ec83019b483c33607f5b66b07a991a2436e5ec1e89724ec5cf113275e671d21. Actual Lean4.19.0 commit6caaee842e94 Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b from separate scratch dependency cache project:
`PATH=/tmp/fathom-lean-check/lean-4.19.0-linux/bin:$PATH lake env lean /workspace/scratch/01fd41cb57a8/FPTIndependentMoments.lean`
Exit0, no warnings/errors; all four #print axioms exactly [propext, Classical.choice, Quot.sound], grep no sorry/admit/axiom.

Proof statements use actual Mathlib IndepFun/iIndepFun on probability spaces, measurable variables, and finite integrability conditions, not assumed product moment identities.
- independent_add_moment exact nth binomial formula E[(X+Y)^n]=∑ C(n,i) E[X^i]E[Y^{n−i}], from actual IndepFun.comp and integral_mul'.
- independent_add_pow_integrable proves corresponding integrability using actual IndepFun.integrable_mul.
- independent_add_centered_kurtosis: if centered, moments through order4 integrable, each E[X⁴]≤K(E[X²])² for same K≥3, then sum mean0, E[(X+Y)²]=E[X²]+E[Y²], and E[(X+Y)⁴]≤K(E[(X+Y)²])². Exact expansion uses 6 cross coefficient and centered odd terms vanish.
- independent_sum_centered_kurtosis: all finite jointly independent centered measurable family via iIndepFun.indepFun_finset_sum_of_not_mem induction, simultaneously proves moments through4 integrable, mean0, variance sum, kurtosis bound K≥3.

This supplies the actual finite independent-sum analytic mechanism; combined with separately checked actual standardized expMeasure centered moments 0/1/9 and probability-map moment transport/scaling, it yields K=9 for arbitrary signed independent scaled exponentials. The final instantiation and convolution density identification still separate; no full depth/threshold proof claimed.

Replay same pinned lakefile/lean-toolchain as other FPT Lean packets. In a partial cache fetch Mathlib.Probability.Integration Mathlib.Data.Nat.Choose.Sum. Heavy imports serialized to avoid resource contention.