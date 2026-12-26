# Exact optimal periodic frequency-response uncertainty ratio in isothermal harmonic Langevin networks

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit source SHA256: 68c8d6465d3045a3d03020e670231c82a723f0ffc58624388df94a1fc77786a4. Priority remains provisional; no external peer review or complete Lean verification claimed. Source T. Koyuk and U. Seifert, Operationally accessible bounds on fluctuations and entropy production in periodically driven systems, PRL122,230601 (2019), arXiv1904.08807 https://arxiv.org/pdf/1904.08807, physical p2 Eq(2), p3 Eq(11) and Eq(10); conclusion p5 explicitly asks about extending periodic underdamped results. **Prior disproof mandatory credit:** Cangemi et al., Optimal energy conversion through anti-adiabatic driving breaking time-reversal symmetry, arXiv2009.10904, supplement pp12–13 Eq(59)–(64), Fig3 explicitly computes violations of the Koyuk–Seifert periodic bound for driven harmonic energy-conversion model including Ohmic s=1. Pietzonka PRL128,130606 (2022) disproves conventional autonomous underdamped TUR; distinct prior. More general corrected underdamped protocol TUR already developed by Kwon, Kwon and Lee, arXiv:2106.02272 (2021), published New Journal of Physics in January 2022, DOI 10.1088/1367-2630/ac2c8f, including friction-response formulations. Vu–Hasegawa, Physical Review Research 2, 013060 (2020), and Lee et al., Physical Review E 104, L052102 (2021), also developed general underdamped corrected bounds. We do not claim new general violation or general underdamped TUR. The distinct theorem here is the **exact optimal correction of the positional-observable frequency response over every smooth/polynomial residence observable**, for each arbitrary reciprocal harmonic network, each finite periodic additive mechanical drive (all its harmonics), each frequency, with attainable equality. Also a kinematic obstruction to any finite multiplicative correction if arbitrary phase-space residence variables include odd velocity. All results purely mathematical isothermal linear Langevin model, no device/IP claims. Exact title/ID current repo 1904.08807 absent before work; conventional direct primary and targeted frequency-response/optimal harmonic searches no exact spectral optimum identified; priority provisional and specialty catalog incomplete.

## 1. Model and theorem

Let M,K,Γ be real symmetric positive definite n×n matrices, T>0 absolute temperature in units k_B=1. Consider

 M q¨+Γ q˙+Kq=f(Ωt)+√(2T Γ) W˙,   Ω>0,

where f(θ)=∑_{l=−L}^L f_l e^{ilθ} is a real vector trigonometric polynomial (f_{−l}=conj f_l), at least one nonzero harmonic l≥1. No simultaneous diagonalizability of M,K,Γ assumed. Parameters M,K,Γ,T,f(·) fixed under changes Ω. Define ω_l=lΩ, G_l=(K−ω_l² M+iω_lΓ)^−1, z_l=G_l f_l for l≥0, conjugate for negative. The periodic stationary mean is μ_Ω(θ)=∑ z_l e^{ilθ}. All eigenvalues of deterministic first-order drift have negative real parts: homogeneous energy d/dt (qᵀKq+vᵀMv)/2=−vᵀΓv; no nonzero imaginary or zero eigenmode, since zero dissipation forces v=0 then Kq=0. Consequently unique stable periodic Gaussian state; centered state stationary equilibrium OU with covariance diag(TK⁻¹,TM⁻¹) for (q,v) by direct covariance equation, independent of periodic drive. G_l exists for real ω_l by SPD Γ for nonzero frequency and SPD K at zero.

The period averaged total entropy production rate equals

 σ= (2/T) ∑_{l≥1} ω_l² z_l*Γ z_l >0.   (1)

Indeed thermal noise and fluctuation velocities exactly cancel equilibrium bath heat; drive adds mean friction power. More formally apply Itô energy identity to total mechanical energy with additive deterministic force, average over a period; net energy change zero, heat to bath equals average f·v = average μ˙ᵀΓ μ˙, and system Shannon entropy is constant since centered covariance fixed. Isothermal entropy production is that heat divided by T. Parseval yields (1).

For a real periodic positional residence observable a(θ,q), set A_H(Ω)=H⁻¹∫_0^H a(Ωt,q_t)dt, annualized mean A(Ω)=lim E A_H and fluctuation coefficient D_A(Ω)=lim H Var A_H/2 (H is observation duration, not Hamiltonian). We first state for a polynomial in q with finite, smooth periodic coefficients, encompassing all linear observables. It is legitimate to restrict to observables with nonzero time-average at some state if literal source Eq8 distinguishes them from periodic derivative currents: adding a constant to a does not affect either derivative or variance. For each Ω, no dependence of chosen a on frequency is allowed when differentiating; optimization over a may choose a tailored observable at nominal Ω, then hold it fixed in an open neighborhood.

**Theorem.** For all such positional observables, the following sharp bound holds:

 (Ω A'(Ω))² ≤ σ D_A(Ω) C(Ω),

 C(Ω)=1+4 [∑_{l≥1} ω_l⁴ z_l* M Γ⁻¹ M z_l]/[∑_{l≥1} ω_l² z_l*Γ z_l].  (2)

There exists a linear-in-position periodic observable attaining equality and D_A>0. Consequently C is exact least factor valid over all these observables at the specified Ω, not merely an upper estimate, and all finite forcing frequency components enter. In particular for n=1 with exactly one nonzero harmonic at l=1, C=1+4m²Ω²/γ² independent of stiffness, drive amplitude and temperature; no universal constant independent of inertia/frequency exists. If mΩ/γ is large, the optimal use of ordinary periodic TUR Eq11 overestimates true dissipation by precisely C. No theorem beyond this harmonic stationary isothermal class is implied.

## 2. Exact spectral calculation for linear observables

Write centered position y=q−μ(Ωt). Its stationary covariance function C_y(s)=E[y(t+s)y(t)ᵀ] decays exponentially by stable OU drift. With convention S(ω)=∫ e^{−iωs} C_y(s)ds (two-sided spectral density), the linear filter of white noise gives

 S_l=S(ω_l)=2T G_l Γ G_l* >0. (3)

One can derive this by expressing y as convolution against the causal matrix Green function of M∂²+Γ∂+K, which is integrable exponentially; Fourier transform of that impulse response is G(ω) under this convention. Equation (3) is classical equilibrium FDT spectral formula, not new.

Take a(θ,q)=g(θ)ᵀq+c(θ), real g periodic smooth with complex Fourier coefficients g_l, arbitrary c periodic. Mean A=∑_{l∈Z} g_l* z_l + c_0 (the sum is real), and exact derivative

 Ω A'=2 Re ∑_{l≥1} g_l* h_l,   h_l=Ω ∂_Ω z_l=G_l(2ω_l² M−iω_l Γ) z_l. (4)

Here zero mode derivative zero, and h_l=0 on modes absent from forcing. Formula h_l follows differentiating (K−ω_l²M+iω_lΓ)z_l=f_l. g_l fixed when deriving.

Exact long-time variance rate:

 D_A=(1/2)g_0ᵀ S_0 g_0+∑_{l≥1} g_l* S_l g_l. (5)

Proof: write H Var(A_H) as time double integral divided by H, with integrand g(Ωt)ᵀ cov[y(t),y(s)] g(Ωs). Change lag, use exponential covariance and bounded periodic g, DCT removing finite interval endpoints, average products at fixed lag over the period. Fourier orthogonality gives ∑_{l∈Z}g_l* S_l g_l; D_A half it. Finite polynomial g enough for equality; smooth g follows Fourier approximation or Parseval and dominated lag average. The same bound also valid for g∈L² in phase by lag-Cauchy and finite-duration end corrections, but not needed at this stage. Real symmetry g_{−l}=conj g_l, S_{−l}=conj S_l ensures factor1/2 and no hidden off-diagonal frequency correlations.

By complex Hilbert-space Cauchy–Schwarz on positive l, with (4),(5),

 (Ω A')²/D_A ≤ 4∑_{l≥1} h_l* S_l⁻¹ h_l. (6)

Modes l=0 or beyond drive can only increase denominator. Equality attained by g_l=c S_l⁻¹ h_l for one common nonzero real c, g_l=0 on other modes, g_{−l}=conj, g_0=0. For any fixed nominal Ω these are fixed coefficients, so no derivative of optimizers sneaks into (4). Nonzero force harmonics give z_l≠0, and (2ω² M−iωΓ) invertible, so h nonzero and D_A>0.

Use (3),(4) to simplify completely:

 h_l* S_l⁻¹ h_l = (1/(2T)) z_l*(2ω_l²M+iω_lΓ) Γ⁻¹ (2ω_l²M−iω_lΓ)z_l
 = (ω_l²/(2T)) z_l*(Γ+4ω_l² MΓ⁻¹M)z_l. (7)

Both cross terms are ±2iω_l³ M and cancel exactly even if M,Γ do not commute. Divide (6) by (1) to obtain C in (2); equality explicit. This calculation reveals a weighted inertial correction, not a resonance-only scalar fit. If all drive harmonics satisfy ω_l≤ω_max then C≤1+4ω_max² ||Γ^{-1/2}MΓ^{-1/2}||², sharp as a uniform bound over choices of force at maximal frequency by choosing z_l in a top eigenvector direction after Γ^{1/2} scaling (possible f_l=G_l⁻¹ z_l). The network-specific expression (2) sharper for a fixed drive. Overdamped formal M→0 with fixed other parameters recovers C→1, consistent with source. For finite M no claim any positive lower inertia correction works beyond this model.

## 3. Why nonlinear positional observables cannot improve the optimum

Fix nominal Ω and arbitrary a(θ,q) polynomial in q with smooth periodic coefficients. Under periodic stationary q=μ_Ω(θ)+y, y centered Gaussian with covariance V=TK⁻¹. At each phase define mean ā(θ)=E a(θ,μ_Ω+y) and linear regression g(θ)=V⁻¹ E[y a(θ,μ_Ω+y)]=E∇_q a(θ,μ_Ω+y), by Gaussian integration by parts. Smooth periodic g, since μ trigonometric and a polynomial. Decompose

 a(θ,μ_Ω+y)=ā(θ)+g(θ)ᵀ y+r(θ,y),

 with E r=0 and E[y r]=0 at every phase. Then the derivative of mean at nominal Ω obeys

 Ω A'(Ω)= period average g(θ)ᵀ Ω∂_Ω μ_Ω(θ),

 because V independent Ω and a coefficients fixed, differentiate polynomial expectation at each phase; equals exactly the derivative for the fixed linear observable g(θ)ᵀq from §2. The derivative does not differentiate the regression coefficients themselves, which are fixed at the nominal point for comparison.

For any times t,s, centered jointly Gaussian y(t),y(s) have conditional expectation E[y(t)|y(s)] linear in y(s); hence E[g(Ωt)ᵀ y(t) r(Ωs,y(s))]=0, and vice versa. This uses only first-chaos orthogonality at each separate phase, not independence of residual over time. Thus variance of whole time integral is exactly sum of variances of the linear part and residual part for every observation duration H. All variance rates exist: by Wick expansion covariance of residual polynomials at two times is a finite sum of terms with at least one cross-time covariance factor (centered at each phase), so uniformly decays exponentially, and is jointly periodic under simultaneous period shift. Lag averaging as in §2 gives finite limit for H Var/H². In particular D_A≥D_linear. If D_linear=0 then g=0 by (5) and derivative zero. Otherwise (2) follows from §2. Linear attaining observable lies in claimed polynomial class. No delicate infinite Hermite expansion required. This proves exact optimal correction not just within the chosen sinusoidal detector but over nonlinear positional polynomials as well.

## 4. No finite fixed-frequency correction if arbitrary odd-velocity residence observables allowed

The previous scope cannot be extended unchanged to arbitrary phase-space state observables a(θ,q,v). Fix Ω0 and a mean profile μ_Ω0 nonconstant (as assumed). Choose real smooth periodic vector c(θ) such that c'(θ)=μ_Ω0(θ)−its phase average; periodic primitive exists and b:=⟨c'·μ_Ω0⟩=⟨|μ_Ω0−mean|²⟩>0. Consider fixed state observable

 a(θ,q,v)=Ω0 c'(θ)ᵀ q+c(θ)ᵀ v.

 At Ω=Ω0 its time integral is exact endpoint difference c(Ω0 H)ᵀq_H−c(0)ᵀq_0, since q has continuously differentiable paths and v=q˙. Thus D_A(Ω0)=0 by uniform bounded second moments, with mean zero. But for variable Ω, phase integration by parts in mean gives A(Ω)=(Ω0−Ω)⟨c'ᵀ μ_Ω⟩, so A'(Ω0)=−b≠0. Even if one excludes zero-variance observables, adding ε times any fixed positional linear observable with positive D gives D_A=ε² D_linear at Ω0 (endpoint covariance contributes o(H) to variance of integrated observable by Cauchy–Schwarz), while derivative tends −b. For any finite candidate multiplicative factor at this fixed model/frequency, violation for small ε. Adding a constant changes none of these conclusions. This is a kinematic cancellation because velocity is derivative of position; no conflict with Eq2/11 proved for overdamped state observables (velocity is not an independent state variable there). This no-go requires allowing odd velocity terms and does not refute a restriction to time-reversal-even phase-space observables. No claim of universality beyond the stated class.

## 5. Physical input work special check and known corrected response connection

For scalar force F cosΩt, m,k,γ>0 and Δ=(k−mΩ²)²+γ²Ω², mean input mechanical power J=F²γΩ²/(2Δ)>0. It is an actual current of the source type of mechanical input work: integrated F cosΩt v differs by a bounded-second-moment endpoint term from integrated FΩ sinΩt q (work from changing energy kq²/2−F cosΩt q). By the exact linear spectrum D_J=T J and σ=J/T at every Ω, so σD_J=J². But the source unmodified current bound requires [1−ΩJ'/J]²≤1. Here 1−ΩJ'/J=−1+ΩΔ'/Δ tends 3 as Ω→∞, so ratio tends9, already a one-force classical witness. General periodic underdamped violation is PRIOR (Cangemi et al. Eq59–64); this calculation only illustrates the exact positional result and is not claimed as a new source solve.

A further interpretation: if one scales mass matrix M by scalar λ while fixing K,Γ,T,f(·), then for linear or polynomial positional observables constant-covariance V ensures the response operator Ω∂Ω−2λ∂λ at λ=1 corresponds to replacing h_l by −G_l iω_lΓ z_l. Exactly the same spectral optimum then gives factor1, since its h_l*S_l⁻¹ h_l =ω_l² z_l*Γ z_l/(2T). This coincides with scaling all friction coefficients by common factor and taking its logarithmic derivative, by direct frequency-domain homogeneity. Known 2021 underdamped protocol TUR includes such friction-response corrections; here exact sharpness in this network class follows transparently by the same argument. No general new friction-response theorem asserted.

## 6. Prior and scope gate

Original source Eq(11) positional/residence σD_A≥(ΩA')² and Eq(2) current σD_J≥(J−ΩJ')² are for Markov jumps/overdamped, not stated as true for underdamped; source explicitly asks extension rather than making a proved false claim. Prior Cangemi et al. already show negative in broader oscillator engine, so this candidate is sharp characterization and kinematic obstruction, not first counterexample. Underlying FDT, linear OU solvability, Cauchy–Schwarz matched filter, Gaussian integration by parts and Wiener chaos are classical tools. The specific exact network Fourier weighted factor and nonlinear-equality optimality not identified in conventional direct source/current searches. No definitive novelty, external acceptance, device, thermal engine engineering or commercial claim. Two independent mathematical and primary-source audits passed; priority remains provisional.