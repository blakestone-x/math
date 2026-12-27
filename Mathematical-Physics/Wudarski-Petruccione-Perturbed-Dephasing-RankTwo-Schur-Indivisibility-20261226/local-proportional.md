# Local robustness of perturbed Pauli dynamics: complete proportional-rate phase diagram and quantitative balanced finite-clock theorem

Private mathematical companion 27 Dec2026, independent cold audits needed. Same source program; not separate named solve. Parent theorem Wudarski-Petruccione-Perturbed-Pauli-Noise-All-TimeDependent-Rates-Exact-Universal-Robustness-Dichotomy-ArbitrarilySmall-Perturbation-Companion-20261227.md (11447B) classifies **all allowed angles** and proves arbitrarily-small perturbation failures when exactly two cumulative rates active or one of at least two accumulates without bound. Here we address genuinely **local** robustness in some open angle neighborhood of ideal. Standard openness of strictly positive Kossakowski matrices and continuity of inverses are prior; contribution is the exact clock phase classification and quantitative sufficient bound in this particular source perturbation scheme. No physical device claim.

## 1. Source convention and correction

Wudarski–Petruccione, arXiv1611.07322v1 https://arxiv.org/pdf/1611.07322 p2 Eqs.(9)–(11) allow all fixed angles, α=β=π/2 and ω=π ideal; p3 discussion explicitly describes actual small perturbations α=π/2±ε before studying generic full angles. Pp5–6 asks whether special time-dependent functions survive noise transformation, hence distinguishing local from global robustness is mathematically meaningful. Their Eq.(6) has nonnegative Markovian rates; Eqs.(13)–(17) retain time factors while changing Kraus operators. Exact original 2017 source reviewed in parent; related known criterion Wolf–Cirac arXiv:math-ph/0611057 Theorem24 Eq51, Dávalos–Ziman–Pineda Quantum3 (2019)144, and public Dec26 rank-two result credited there. Current exact conventional source plus small-angle local schedule searches returned source and generic divisibility literature, no exact proportional-clock phase theorem; specialty prior incomplete, no first-priority claim.

**Editorial pinpoint for parent:** source Fig4 physical p6 panel (b) has γ_1=1, γ_2=0, γ_3=3/2, not γ_3=0. Parent theorem at exactly two active axes is permutation-invariant, so source example corresponds to inactive j=2, keeping rotations about x,z ideal and perturbing y. The figure independently varies all angles and is not claimed to directly depict our single-axis perturbation. The mathematical statement and determinant proof are unaffected; correct both parent Fig4 textual references before release.

## 2. Statement

For nonnegative locally integrable rates γ_i(t), let Γ_i(t)=∫_0^t γ_i, retain source ideal Pauli-label probabilities p_l(t) with λ_i^0=e^{-2(Γ_j+Γ_k)}, but replace Kraus operators by fixed coordinate-axis unitaries of Bloch angles φ_i near π (the source α,β parameters correspond to twice signed angles, ω directly, up to orientation). Define δ=max_i |φ_i−π| using the representative near ideal. A schedule is locally robust if there exists δ_*>0 such that all 0≤δ<δ_* yield CP-divisible family for all t≥s≥0.

A. Proportional-rate exact classification: assume γ_i(t)=c_i g(t) with c_i≥0 fixed and g≥0 locally integrable. Ignore g identically zero (identity always). Let G∞=∫_0^∞ g(t)dt possibly ∞. Then local robustness holds iff either (i) at most one c_i>0, or (ii) all three c_i>0 and G∞<∞. In particular any nonzero finite common-clock with strictly positive three rates has an open uniform angular robustness neighborhood, whereas two active axes never have one and all-three unbounded common clock never has one. The latter failures hold for arbitrarily small fixed rotation change of just one Kraus operator, not all perturbations.

B. General sufficient quantitative balanced finite-clock theorem (not asserting necessity outside proportional rates). Put X=∑_i Γ_i(∞)<∞ and suppose some η>0 satisfies
γ_i(t)≥η ∑_j γ_j(t), for each i=1,2,3 a.e. t, including times of zero total rate. Necessarily η≤1/3 unless all rates zero. Let m=e^{-2X}>0. Then every fixed angle perturbation with
δ≤min(m/2, η m²/20)                                  (1)
preserves CP-divisibility globally in time. This supplies quantitative positive margin and handles arbitrary measurable nonnegative rate ratios under uniform balance. No corresponding all-angle robustness beyond single axis, as parent proves.

## 3. Quantitative GKSL stability for bounded common total clock

Write M(t)=∑_{l=0}^3 p_l(t) R_l for actual unital Bloch 3×3 matrix; R_0=I, R_i orthogonal rotations about coordinate axes with angles φ_i. Ideal M0(t) is diagonal positive λ_i^0. Define total instantaneous rate g_Σ(t)=∑γ_i(t) and accumulated total x(t)=∑Γ_i(t)≤X. At g_Σ>0 write c_i(t)=γ_i/g_Σ≥η; when g_Σ=0 all ideal p'_l and actual M' vanish a.e. We use normalized derivative (1/g_Σ)d/dt only where g_Σ>0.

The probabilities are solution of the classical continuous-time walk on Klein four Pauli labels with time-dependent rates γ_i (conjugations multiply as Klein group). Indeed its three nontrivial characters have eigenvalues exp[-2(Γ_j+Γ_k)], exactly source probabilities by Fourier inversion, initial mass label0. Thus normalized derivative d_l=(1/g_Σ)p'_l=Σ_i c_i(p_{l⊕i}−p_l), with Σ_l |d_l|≤2 by triangle inequality, nonnegative total1 p and Σ_i c_i=1. It follows normalized derivatives D=M'/g_Σ and D0=M0'/g_Σ satisfy
||D0||≤2,   ||D−D0||≤2δ,
using operator spectral norm and ||R_i−R_i^0||=2|sin((φ_i−π)/2)|≤δ. Similarly ||M−M0||≤δ, as convex combination. At every time min singular M0≥m since λ_i^0=e^{-2(x−Γ_i)}≥e^{-2X}. If δ≤m/2, Neumann inversion/Weyl perturbation imply
||M^{-1}||≤2/m,   ||M^{-1}−M0^{-1}||≤2δ/m².
This holds at all finite times uniformly; there is no singular propagation.

For normalized real Bloch time-local generator A=D M^{-1}, ideal A0=D0 M0^{-1}=diag(-2(1−c_i)). Thus
||A−A0||≤||D−D0|| ||M^{-1}||+||D0|| ||M^{-1}−M0^{-1}||
≤4δ/m+4δ/m²≤8δ/m².                                   (2)
The symmetric part S=(A+A^T)/2 has normalized real Pauli Kossakowski matrix
C=(S−tr(S) I/2)/2.
For completeness, with Pauli dissipator coefficients C symmetric, diagonalize C by a proper orthogonal change of axes. Diagonal C_j produces Bloch decay S_ii=−2(Σ_j C_j−C_i); inversion gives displayed formula, valid by rotation covariance. Antisymmetric part A−S is generated by a real Hamiltonian on the Bloch sphere (every real 3×3 skew is cross-product matrix). Thus if C PSD, A is a normalized unital GKSL generator. Conversely the usual unital qubit dissipator form yields this C (imaginary antisymmetric Kossakowski part would give nonzero translation, hence absent); sufficiency is all we need here. For A0 diagonal as above, C0=diag(c_i). Symmetric-part difference bounded by ||A−A0||, trace difference ≤3||A−A0||. Therefore
||C−C0||≤(1/2+3/4)||A−A0||≤10δ/m²≤η/2              (3)
under (1). Weyl's eigenvalue inequality gives C≥η I/2. Actual time-local (unnormalized) generator has coefficients g_Σ(t) C(t), nonnegative a.e., with Hamiltonian part likewise multiplied by g_Σ; at zero g_Σ generator is zero. On compact times coefficients locally integrable: M inverse uniformly bounded, normalized derivative bounded, g_Σ locally integrable. Thus time-ordered evolution is CPTP for every t≥s: approximate the integrable GKSL generator in L¹ operator norm by interval-constant averaged generators (the GKSL cone is convex; Hamiltonian components arbitrary), each CPTP exponential, convergence via finite-dimensional integral equation and Grönwall. The unique propagator equals M(t) M(s)^{-1} by differentiation a.e. and identity initial condition, so actual family CP-divisible. No smoothness of γ beyond local integrability is needed. This proves B.

## 4. Exact proportional classification

If exactly one active coefficient (or none), parent proves all-angle robustness directly by off-diagonal coherence factor monotonic modulus. If exactly two coefficients positive and g nontrivial, then both cumulative rates become positive at some finite t; parent determinant criterion with the third rotation perturbed from ideal by any nonzero angle gives violation (including arbitrarily small δ), since the inactive-label probability becomes positive by composed flips. If at least two active and G∞=∞, every active coefficient has unbounded cumulative rate and parent late-time determinant criterion gives arbitrary-small failure choosing one remaining Kraus angle. This includes all 3 positive with infinite common clock. If all three c_i>0 and G∞<∞, total X=(Σ c_i)G∞ finite and normalized balance holds with η=min(c_i)/(Σ c_i)>0. Apply B. Therefore A iff exactly as stated.

All logical branches include bounded-support g, rates zero on intervals, and all time endpoint conditions. Nothing here asserts an optimal angular radius in (1), full necessity for unbalanced nonproportional finite schedules, or arbitrary-large-noise robustness for three active axes. No hardware validation, publication, or external announcements.
