# Exact stationary conjugate pairing for reversible-parity conservative Langevin flows

Mathematical physics proof, 28 December 2026. Source Ketan Kalgi and Sam Punshon-Smith, *Exact small-noise asymptotics of the top Lyapunov exponent for a stochastic Euler triad*, arXiv:2612.22883v1, 14 December 2026, https://arxiv.org/html/2612.22883v1, Eq(8),(10), Lemma2.1 and Theorem1.1. Their paper proves top λ_1^ε=c0 ε^(1/3)+o(ε^(1/3)) for the stochastic Euler–Poinsot triad with c0>0 explicit. This note obtains an exact full-spectrum and finite-time fluctuation symmetry from stationary reversal parity, valid all ε>0 in the stated model, and generalizes to arbitrary dimensions and conservative drift with orthogonal reversor. It does not prove the source's open higher-dimensional neutral-mode selection or nonintegrable ε^(1/3) lower-bound questions in §1.4; they remain open here. Classical stationary diffusion time reversal, Oseledets theorem, and classical conjugate-pairing literature must be credited. Direct exact-source and topical comparisons found no matching theorem; classical pairing prior credited. No physical/hardware claims.

## 1. Setup and theorem

Let d≥1, κ>0, σ>0. Consider the additive-noise SDE
 dX_t=(b(X_t)−κ X_t)dt+σ dW_t
on R^d with standard d-dimensional Brownian motion. Assume b is C², b and Db of at most polynomial growth, divergence-free (div b=0) and tangent to Euclidean spheres (x·b(x)=0). Assume there is an orthogonal involution R (R²=I, R^TR=I) reversing the conservative drift:
 b(Rx)=−R b(x) for all x.
In particular any even b (b(−x)=b(x)) satisfies this with R=−I. Let γ be the centered Gaussian measure with covariance σ²/(2κ) I. Start the process stationarily from X_0∼γ independent of the future driving noise. Let J_t be the tangent fundamental matrix solving
 dJ_t/dt=(Db(X_t)−κ I)J_t, J_0=I.
The matrix is well defined and invertible for all t on almost every stationary continuous path. This is the standard pathwise derivative tangent cocycle of the additive-noise flow, but no global simultaneous flow regularity is needed for the matrix statement. For each t≥0 exactly
 R J_t^(−1) R^(−1) =_law e^(2κt) J_t.
In particular, writing s_1(M)≥…≥s_d(M)>0 for the (ordered Euclidean) singular values, the vector
 (log s_1(J_t)+κt,…, log s_d(J_t)+κt)
has the same joint law as its sign-negated reversed order. This is a finite-time distributional identity, not pathwise pairwise equality for each realization.

The stationary Lyapunov exponents λ_1≥…≥λ_d exist almost surely, are deterministic, and satisfy the exact conjugate pairing
 λ_i+λ_{d+1−i}=−2κ for every i.
In odd dimension, λ_{(d+1)/2}=−κ exactly. In particular for the source Euler triad κ=ε, σ=√ε, with strictly ordered inertia parameters Λ₁<Λ₂<Λ₃ as in their theorem,
 λ_2^ε=−ε,  λ_3^ε=−λ_1^ε−2ε,
and consequently its entire leading small-noise spectrum is
 (λ_1^ε,λ_2^ε,λ_3^ε)=(c0 ε^(1/3)+o(ε^(1/3)), −ε, −c0 ε^(1/3)+o(ε^(1/3))).
The source supplies c0 and the leading top asymptotic; the present proof supplies the exact middle and bottom relation and joint finite-time identity without redoing the top expansion.

More generally the same theorem holds for anisotropic constant noise covariance σ²C (C positive definite), drift tangent to the C^{-1} quadratic form, divergence-free, and C-isometric involution R, after conjugating with C^{-1/2}; singular values in the C^{-1}-metric then give exact finite-time identity. Ordinary asymptotic Lyapunov exponents are unchanged by fixed norm equivalence. We prove the isotropic theorem first.

## 2. Stationary Gaussian and reversed path law

Local C² drift gives strong existence and pathwise uniqueness up to explosion. Apply Itô formula to |X|² using x·b(x)=0:
 d|X_t|²=(d σ²−2κ|X_t|²)dt+2σ X_t·dW_t.
A stopped expectation and standard Lyapunov nonexplosion argument give global solution for every deterministic initial point (e.g. stop at radius N; E|X_{T∧τ_N}|²≤|X_0|²+dσ²T, so P(τ_N≤T)≤(|X_0|²+dσ²T)/N²). The Gaussian γ has density proportional exp(−κ|x|²/σ²). By div b=0 and b·x=0, div(bγ)=0. The Ornstein–Uhlenbeck part is reversible for γ and the conservative drift preserves γ; hence γ invariant. To make this standard formal invariance step rigorous: the generator is smooth locally elliptic, nonexplosive, and the smooth probability density γ solves the stationary forward equation; polynomial growth with Gaussian tails gives integrable drift and permits approximation by compact cutoffs in the weak forward equation. More explicitly, the constant probability curve ν_t=γ is narrowly continuous, satisfies the weak Fokker–Planck equation and the coefficient integrability ∫_0^T∫(|b(x)−κx|+σ²)γ(dx)dt<∞ by polynomial growth. Trevisan, *Well-posedness of multidimensional diffusion processes with weakly differentiable coefficients*, arXiv:1507.01357, Theorem 2.5 (superposition principle), lifts it to a martingale solution with these exact marginals. Local Lipschitz coefficients, constant nondegenerate diffusion and nonexplosion give uniqueness in law for this martingale problem (equivalently unique weak SDE solution), hence the unique process from γ has marginals γ. This establishes stationarity rigorously rather than only formal infinitesimal invariance. The source Lemma2.1 establishes precisely this invariance and uniqueness in its triad setting. Nondegenerate additive noise plus smooth locally bounded drift gives irreducibility and strong Feller (localization/elliptic regularity), so the invariant probability is unique and the stationary Markov process is ergodic. The L²(γ) adjoint generator on smooth compactly supported test functions is
 L* = −b·∇ −κ x·∇ + (σ²/2)Δ.
This follows by integration by parts for the b term, using div(bγ)=0, and self-adjointness of the OU term. Define U_R f(x)=f(Rx). Orthogonality of R, the reversing identity, and commuting scalar damping imply U_R L U_R=L*. Equivalently stationary reverse diffusion has drift −b(x)−κx and the same noise covariance, and composing with R gives forward drift b(x)−κx and the same covariance. The reverse drift formula follows from Da Costa–Pavliotis, *The entropy production of stationary diffusions*, J Phys A 56 (2023), DOI10.1088/1751-8121/acdf98, arXiv:2212.05125v3 Theorem 3.5 and Assumptions 3.3–3.4 (reverse drift = −original drift+σ²∇log γ = −b−κx). Their hypotheses are local Lipschitzness, nonexplosion, stationarity at density γ and distributional divergence of Dγ locally integrable, with D=σ² I/2; all were explicitly established or immediate from Gaussian smoothness. This result builds on Haussmann–Pardoux 1986 and Millet–Nualart–Sanz. The reversed diffusion is nonexplosive by the same radial Lyapunov estimate for −b. Uniqueness in law gives equality of forward and R-reversed laws on each finite window. Equivalently, the Markov transition adjoint and R symmetry give the same finite-dimensional distributions under the invariant γ, and both processes have continuous paths. Thus for each T≥0
 (Y_s)_{0≤s≤T}:=(R X_{T−s})_{0≤s≤T} =_law (X_s)_{0≤s≤T}.
This is reversibility with an involution, not ordinary detailed balance when b≠0.

## 3. Exact inversion and distribution of finite-time singular values

Fix a continuous sample of X over [0,T]. Let A_s=Db(X_s)−κI. Fundamental matrix J_s invertible (linear continuous-coefficient ODE). The reverse-ordered inverse cocycle over length s is
 K_s= R J_{T−s} J_T^(−1) R^(−1),   0≤s≤T.
It starts at identity and ends at K_T=R J_T^(−1) R^(−1). Differentiate with respect to s:
 dK_s/ds=−R[Db(X_{T−s})−κI]R^(−1)K_s
 = [Db(Y_s)+κI] K_s,
where derivative of b(Rx)=−Rb(x) gives Db(Rx)=−R Db(x)R^(−1). Let J_s^Y solve the original tangent matrix equation along Y: dJ_s^Y/ds=[Db(Y_s)−κI]J_s^Y, J_0^Y=I. Since the additive scalar drift 2κI commutes with all matrices, uniqueness of linear ODE yields K_s=e^(2κs)J_s^Y exactly. At s=T,
 R J_T^(−1) R^(−1)=e^(2κT)J_T^Y pathwise.
The map from continuous base path to fundamental matrix is measurable (continuous on uniformly bounded paths since Db continuous, local Lipschitz suffices). By §2, J_T^Y=_law J_T, yielding exact distributional matrix identity. Orthogonal conjugation leaves singular values unchanged; inversion reverses and reciprocates positive singular values. Taking their ordered logarithms gives joint identity as claimed.

For every finite T, J_T and J_T^{-1} logarithmic norms obey
 log^+||J_T|| + log^+||J_T^(−1)|| ≤ 2∫_0^T (||Db(X_s)||+κ) ds,
by Grönwall (each term bounded by the integral). Stationarity and Gaussian polynomial derivative growth imply finite expectation. Hence all individual log singular value expectations exist, and the pairing identity also gives
 E log s_i(J_T)+E log s_{d+1−i}(J_T)=−2κT;
 in odd dimension the central finite-time log singular value has mean −κT and is distributed symmetrically about −κT. This is stronger than only Lyapunov limits. No assertion of pathwise equality of central singular value.

## 4. Exact all-time exterior-power relation

Since div b=0, Jacobi determinant formula gives det J_T = exp(∫tr(Db−κI)ds)= exp(−dκT), deterministic. Let S_k(T)=Σ_{i=1}^k log s_i(J_T) (top k log-volume growth, with S_0=0). The centered singular-vector symmetry and total sum imply
 S_{d−k}(T) =_law S_k(T)+(2k−d)κT.
Indeed S_k(J^{-1})=−Σ_{i=d−k+1}^d log s_i(J) = dκT+S_{d−k}(J), whereas inverse distribution gives S_k(J^{-1})=_law 2kκT+S_k(J). Thus log moment-generating functions of all wedge operator norms have the same shifted duality wherever finite (e.g. when Db has at most linear growth, all real exponential moments of these time-integrated log singular values are finite by Gaussian stationarity and Jensen; polynomial higher growth may give divergent moments, and equality then understood as extended-law identity). For arbitrary real p the equality in distribution implies
 E||∧^{d−k}J_T||^p = exp(p(2k−d)κT) E||∧^k J_T||^p
as extended nonnegative expectations, with finite case conventional. This is exact for any T without a limiting generalized Lyapunov pressure assumption.

## 5. Multiplicative ergodic limits

Take the canonical two-sided stationary Markov path law (or natural extension), time shift and measurable tangent cocycle. The shift flow is ergodic under the unique stationary law; for fixed unit sampling time one also has ergodicity (the elliptic irreducible transition has unique invariant law and is mixing). The Grönwall integrability bound for one-step forward and inverse logarithmic norms establishes the hypotheses of the invertible multiplicative ergodic theorem. Therefore along integer times and also all continuous times the ordered logs divided by T converge almost surely to deterministic λ_i (continuous-time extension via the usual one-unit supremum integrability and Borel–Cantelli; the same bound controls any subinterval length≤1, stationary across intervals). Divide the exact finite-time joint distributional pairing by T and let T→∞, using convergence in distribution to deterministic vector. It gives λ_i+κ=−λ_{d+1−i}−κ, hence the stated pairing. This step does not assume an MET spectrum for time-reversed nonstationary dynamics; it is a direct consequence of stationary path distribution identity and original MET. In particular in odd dimension λ_middle=−κ exactly. Sum λ_i=−dκ agrees with the deterministic determinant relation.

## 6. Application to the actual Euler–Poinsot source and broader scope

The source Eq(8) uses κ=ε, σ=√ε. Its conservative b(u)=(d1 u2u3,d2 u3u1,d3 u1u2) is even, with div b=0 and u·b=0 as explicitly noted at Eq(8)–(10)'s setup. Hence reversor R=−I and Gaussian covariance 1/2 I, consistent with source Lemma2.1. All regularity/integrability assumptions hold. Source Theorem1.1 supplies its top exponent asymptotic, so our exact pairing determines other two exponents and finite-time central expected rate. Because R=−I is central, actual matrix law J_T^{-1}=_law e^(2εT)J_T (not just orthogonal conjugate) in this triad. More generally any divergence-free norm-conserving homogeneous quadratic b meets even reversal and the stated polynomial assumptions, e.g. conservative energy-preserving finite-dimensional Galerkin systems whenever their exact divergence, Euclidean energy and scalar damping/noise hypotheses hold. The pairing theorem does not need integrable or periodic orbits, Lyapunov positivity, or nondegenerate shear. It cannot by itself bound λ_1 from below in a nonintegrable system or answer the source's open ε^(1/3) question.

For anisotropic noise with σ²C and the C-metric, set Z=C^{-1/2}X. Then the covariance is scalar isotropic, scalar damping unchanged, transformed b polynomial and divergence-free (linear conjugacy preserves divergence) and Euclidean tangent (x^TC^{-1}b=0), with reversor conjugated to an orthogonal involution. Apply theorem to transformed tangent matrix C^{-1/2}J_TC^{1/2}; these are exactly the singular values in C^{-1}-metric. Fixed metric equivalence leaves asymptotic exponents unchanged.

## 7. Prior record and limitations

Classical ingredients include stationary diffusion time reversal and Lie derivative parity, standard Oseledets multiplicative ergodic theorem, and prior conjugate-pairing laws for symplectic/thermostatted systems. In particular, Tooru Taniguchi and Gary P. Morriss, PRE 66, 066203 (2002), DOI10.1103/PhysRevE.66.066203, arXiv:nlin/0204003 uses forward/reverse tangent Fokker–Planck equations for iso-kinetic thermostatted shear in the thermodynamic limit. Itzhak Fouxon and Péter Horvai, J Stat Mech (2007) L08002 DOI10.1088/1742-5468/2007/08/L08002, arXiv:0705.0073 explicitly develop statistical conformal-symplectic pairing and finite-time Lyapunov fluctuation symmetry for a different inertial-particle phase-space matrix dynamics; their discussion credits Dressler linear-friction Hamiltonian pairing and Dettmann–Morriss thermostats. No first claim to the general idea of statistical inversion symmetry. The precise contribution under review is the direct stationary diffusion path reversal with norm-preserving parity drift, including odd-dimensional Euler triad and all finite-time matrix laws. Bedrossian–Punshon-Smith CMP2024 stochastic 2D Galerkin–Navier–Stokes top-exponent work is related, no general higher-dimensional quantitative top bound obtained here. Our pairing is distributional at finite time under a stationary Gaussian reversible-parity process, not claimed pathwise symplectic structure or general deterministic thermostat pairing. The source v1 discusses top exponent only; searchable words "reversal" and "spectrum" absent. Its §1.4 open higher-dimensional neutral subspace and nonintegrable quantitative lower bound remain untouched. Direct WRS exact source ID zero; indexed searches for stochastic Euler triad conjugate pairing and quadratic Gaussian Galerkin reversal found no same theorem, with related distinct classical work explicitly credited above. Priority provisional, no first-general-pairing claim. Two independent cold mathematical audits passed; not external review.
