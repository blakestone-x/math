# Lean: actual finite positive-real power-bias mixture existence via continuous variational optimization and exact normalized log-density fixed point

Source Peköz–Röllin–Ross, *Pólya urns with immigration at random times*, arXiv1607.03211v2, Proposition2.2 and Remark2.3 existence question. Audited manuscript `Pekoz-Rollin-Ross-PolyaUrn-Questions31-33-Conjecture32-AllPowerBiasMixtures-Exact-Existence-ScaleUniqueness-QuantileTransport-EndpointNormalization-Correction-Review-20261229.md` §5 finite-support existence. The general theorem for arbitrary countable integer mixture and scale uniqueness (including defective UL coefficient mass endpoint correction) remains mathematically audited prose. This module verifies the **complete actual finite-support existence mechanism and resulting normalized log-density fixed-point equation**, without recourse to the source urn convergence theorem. It is even valid for finite arbitrary positive real exponents k_i, not just integer exponents.

## Actual theorem
For any nonempty finite index type, w>0, all k_i>0 and all mixture masses ψ_i>0 summing to one (discard zero entries), define actual real-line log-kernel
K_u(y)=exp(w y−w Σ_i exp(u_i+k_i y)/k_i).
Partition Z(u)=∫ℝ K_u, moment μ_i(u)=∫ exp(k_i y)K_u(y)dy /Z.
The theorem `actual_finite_power_mixture_existence` proves there exists real vector u with exp(u_i) μ_i(u)=ψ_i for every i. The actual positive density g(y)=K_u(y)/Z on ℝ and biased density b(y)=Σ_i exp(u_i+k_i y)g(y) are integrable with integral one; the latter equals **actual power-bias mixture** Σ_i ψ_i exp(k_i y)g(y)/μ_i, all μ_i positive and finite. The final theorem `actual_finite_positive_power_bias_fixedpoint` additionally proves for all real y,
g(y) = ∫_(y,∞) w exp(w(y−t)) b(t) dt.
This is precisely the normalized log-density convolution equation for log X = log X^(ψ) + log V with independent V~Beta(w,1), since −log V has exponential rate w. The density equation and normalization themselves are actual integral statements in Lean. The probabilistic identification of this density convolution with independent random variables is standard prose, not a separate probabilistic measure-map Lean theorem.

## Load-bearing checked mechanism
- For every positive real w,c,k, exponential envelope exp(wy−c exp(k y)) integrable on entire real line. Direct exponential tangent bounds give left exponential w y and right −y+C integrable envelopes. Actual kernel positive, continuous in y and u, dominated by chosen coordinate's envelope. Partition positivity by integral of continuous positive function. All moments used finite by similar envelope.
- Actual partition Z continuous in all real finite coordinates by local dominated convergence. Define J(u)=log Z(u)+wΣ ψ_i u_i/k_i. Shift u→u+ck changes kernel by exact translated factor exp(−wc); actual whole-real Lebesgue translation invariance proves Z shift, cancellation of objective via total mixture mass.
- Gauge all u_i≤0 and some u_i=0 is closed, every vector admits gauge shift via finite max u_i/k_i. Uniform cap on Z on gauge using sum of finite singleton exponential integrals. Upper bound on linear term by any individual negative coordinate gives explicit coordinate lower bounds on objective superlevel J(u)≥J(0). Compact gauge intersection with lower/upper box contains zero; continuity gives attained maximum, all outside superlevel irrelevant, gauge invariance yields global maximum in full real vector space.
- Actual single-coordinate partition derivative via differentiating inside real Lebesgue integral, with explicit locally uniform derivative envelope singleKernel(w+k_i,c,k_i) and positivity/measurability. Log derivative and affine term combine to w/k_i(ψ_i−exp(u_i) μ_i). At global max real line local derivative zero, obtaining exact coefficient equations.
- Normalize density, prove all mixture moments and integrability, positivity, actual shifted density formula. Tail kernel exp(−wΣ exp(u_i+k_i y)/k_i) has derivative −w Σ exp(u_i+k_i y) times itself and tends to zero at infinity; integrate via improper FTC to prove actual fixed-point density convolution identity. No formal stationary density or derivative formula assumed.

No countable-mixture existence, infinite-dimensional transport uniqueness, boundary normalization for arbitrary infinite coefficient sequences, or stochastic urn limit is labeled formalized.

## Reproduction and exact receipt
Save exact files PowerBiasFinite.lean, Check.lean and build.sh together. Pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and eight transitive git pins checked by wrapper. Set LEAN_BIN to pinned executable and POWERBIAS_DEPS to pinned .lake/packages directory including mathlib and prebuilt artifacts. Run bash build.sh; fresh proof object then separate importer.

Proof source 30071 B SHA256 82fc47a4694c98ef4b907bb38b5d980513c5b857b18f6c83de251ed6cbc96906.
Check 4292 B SHA256 80c78223f43b2e24ae144ca3ef357fd23f84aed678ba380543351c48c0f114e5.
Build 1642 B SHA256 4ed4984f4b6e82b47866d36bf32ce592e4a823a1836a24ff7054035c2b8e3a3f.

Actual author clean fresh object/importer EXIT0 at the fresh object directory 44 distinct theorems, 88 axiom reports all exactly {propext, Classical.choice, Quot.sound}; four long-name lines wrap across three lines, manually checked complete set matches. Zero warnings/errors/admissions. Log SHA256 818b3db770ae04a4d88fca30fc2dc5c1ac7dc7719067b06713abb03c2afa79cb. Local pinned replay, not public CI or external expert acceptance. Root fresh replay pending. No public edits or external communications by authoring lane.

## Independent fresh-object replay, 28 December 2026

Exact input SHA-256 hashes matched, pinned Lean 4.30.0-rc1, pinned Mathlib imports. Fresh proof object and separate importer exited 0. All 44 declarations independently checked twice (88 axiom reports exactly [propext, Classical.choice, Quot.sound], including multiline lists); no warnings, errors, admissions or additional axioms. Module log SHA 6a7038a77650f47ca5a6e3de903477eacafd2627b7bd12d4928574f0f1ef946d; importer SHA 9faa2e5925736771b377d854f421f3abcc8f29f3f57fe0f72d8c0aaa13ec22dc. [Module](module.log) · [Importer](importer.log). Actual continuous log-density normalization, finite positive-real exponent coefficient theorem and exact mixed-bias convolution equation, not just scalar constraints. Arbitrary Borel mixtures and global scale uniqueness remain audited prose in this packet. Local pinned replay, not public CI or independent human review.
