# Moving supercritical feedback OU: outer windows and complete eventual-escape transition

Two independent mathematical audits passed; same source/program (not a separate conjecture count). Coghi–Duvezin–Wettlaufer, J Stat Phys192:128 (2025), arXiv https://arxiv.org/html/2505.04489v3 Eq1 and §II.3 explicitly asks for escape fluctuations with β>1. He WRS-P001361-v1 studies fixed 0<β<1, not this moving supercritical regime. Earlier direct registry gates including WRS, Diderot and Luminary source/aliases gave no exact moving-supercritical result beyond these antecedents. External priority provisional. This note depends on exact uniform Gaussian regression and stationary OU killed spectral estimates in the preceding same-author manuscript, MovingBetaOne-Exact-LambertW-DefectiveEscapeTransition, 15977B; no separate re-derivation of that kernel.

## Theorem

Unit noise, zero-start dX=(-X+βM)dt+dB, M=t^-1∫X. Let ℓ→∞, a=β−1>0→0, and define
 wℓ=aℓ²−logℓ+loglogℓ, mℓ=√π exp(ℓ²)/ℓ, Bℓ=ℓ mℓ^a.
Let τ be first upward crossing ℓ, σ first exit from (−ℓ,ℓ), A0 the frozen critical Gaussian offset with variance v=π²/8−1/2, on a common Brownian path. The finite w phase is in the antecedent. The outer windows satisfy:

(i) If wℓ→−∞, actual eventual-hit probability tends to 1, and
 (logτ−log mℓ)/(2Bℓ) → −A0
in probability, with log∞=∞; similarly σ has limit −|A0| and exit sign tends to sign A0. No moments claim.

(ii) If wℓ→+∞, actual hit indicator →1_{A0>0} in probability, so eventual-hit probability→1/2. Thus overall for wℓ→w∈[-∞,∞], P(τ<∞)→Φ(e^{-w−1}/(2√v)), interpreted continuously at endpoints. 

(iii) For any a→0 (including wℓ→+∞), fix z>0. Let uℓ(z) be the unique root of
 u=(ℓ−(1+a)z e^{au})²,  0≤u≤log(ℓ/((1+a)z))/a.
Then conditional on the regression offset A_a=z,
 logτ=uℓ(z)+O_P(logℓ).
In particular, uℓ(z)/min(ℓ², logℓ/a)→1. On the event A0>0 this yields logτ/min(ℓ², logℓ/a)→1 in probability, in the sense of errors intersected with A0>0. For wℓ→+∞ there is no crossing with limiting probability 1 on A0<0. The two-sided exit has the unconditional same leading log law and exit sign limit sign A0, for every a→0. If aℓ²/logℓ→ρ∈(1,∞], the more precise conditional favorable law is
 a logτ−logℓ → log((1−ρ^{-1/2})/z)
in probability, with ρ^{-1/2}=0 at infinity. The two-sided law uses |A0| in place of z.

## Uniform startup and conditioning

From the antecedent (valid uniformly a∈[0,1/4]), X_t=R_a(t)+c_a(t)A_a where R_a is independent of A_a, A_a→A0 in L², c_a(t)=(1+a)t^a+O(t^-1/2) for t≥2, R_a marginally coupled to stationary OU Y with unit interval supremum difference O_Lp(√p n^-1/2). Uniform conditional startup: T0=ceil(ℓ^24), h=ℓ^-2, P(sup_{t≥T0}|R_a−Y|>h)=o(1). On [0,T0], sup|c_a|≤C(1+T0^a)=ℓ^{o(1)}, hence for fixed z, sup|z c_a|=o(ℓ). Uniform Gaussian unit supremum bound on R_a and polynomial T0 make early crossing chance o(1) (both signs). This does not require c_a positivity at startup. After T0, |c_a−(1+a)t^a|=o(h). Conditional deterministic z calculations use marginal coupling R_a,Y, never condition Y on offset. Stationary OU threshold q≫1 satisfies P(hit in time t)≤C(1+t)q e^-q² and P(no hit)≤exp(−c t q e^-q²). For q bounded positive, latter holds with fixed spectral λ(q)>0.

## Outer eventual-hit probabilities

For fixed z<0 and wℓ→+∞, choose finite w' high enough that a constant z_-∈(0,|z|) satisfies z_-> e^{-w'−1}/2. Set a'ℓ=(logℓ−loglogℓ+w')/ℓ². Eventually a≥a'ℓ. In all bins [e^j,e^{j+1}] after T0, deterministic threshold necessary for conditional X crossing is at least q_j=ℓ+z_-e^{a'ℓ j}, as margin absorbs h and regression error uniformly. Apply the antecedent's entire-future no-root summation at finite reference w' to these exact q_j; no actual hit with probability→1. Startup and global comparison failure are o(1) once. Conversely for wℓ→−∞, choose w' sufficiently negative and z_+>|z| with z_+<e^{-w'−1}/2. Eventually a≤a'ℓ. The sufficient OU threshold for crossing, on reference interval [t/2,t] with t=exp(ℓ²+yL), y between the two roots of y−2z_+e^{w'+y}, is at most ℓ+z_+e^{a'ℓ log t}. Its stationary hazard exponent positive cL as in antecedent, hence actual hit probability→1. For fixed z>0 crossing occurs a.s. for each a>0 by fixed supercritical asymptotic A_a=z. Gaussian densities converge with domination, and threshold sign convergence under common coupling gives (ii) and hit probability (i). No comparison of actual process paths at varying a needed.

## Lower outer log law

If wℓ→−∞, Bℓ≥ℓ(1−o(1)) and Bℓ=o(ℓ²/logℓ), since log mℓ=ℓ²−logℓ+O(1) and aℓ²≤logℓ eventually. Moreover aBℓ→0, Bℓ/ℓ²→0. Set u0=log mℓ. For u=u0+x Bℓ, bounded x, then e^{au}=mℓ^a(1+o(1)) uniformly. Conditional fixed z, threshold ℓ−z c_a(e^u)±2h satisfies
 [u−q(u)²]/Bℓ→x+2z
uniformly. Indeed q/ℓ→1, square offset term O(Bℓ²/ℓ²)=o(Bℓ), and log mℓ−ℓ²=O(logℓ)=o(Bℓ). On early bins j≤u0−K Bℓ, since a>0 threshold is ≥ℓ−C_z mℓ^a, ≤ℓ+C_z mℓ^a, so q≥ℓ/2 and j−q²≤j−ℓ²+C'_z Bℓ; geometric summation gives vanishing early hit for K>C'_z+2. In bounded x range below −2z−η, the exponent ≤−c Bℓ; only O(Bℓ) bins. For x>−2z, sufficient threshold over [e^u/2,e^u] has exponent positive cBℓ, since u shift O(1) and a→0. Stationary killed spectral bound proves conditional crossing. This proves conditional log limit for all finite fixed z, Gaussian-density integration then A_a→A0 gives common-coupling convergence. Opposite side aligned comparison gives σ and exit sign, null z=0 ignored.

## Favorable root estimate and strong-growth asymptotics

Fix z>0. Put q(u)=ℓ−(1+a) z e^{au}. It is strictly decreasing from positive q(0) eventually to zero at u_cross=log(ℓ/((1+a)z))/a. The function F(u)=u−q(u)^2 on this interval has F'≥1 and opposite endpoint signs; unique u*=uℓ(z). For m*=min(ℓ²,logℓ/a), u*≤ℓ² and u*≤u_cross=(1+o(1))logℓ/a. At u=(1−η)m*, q(u) = ℓ−O_z(ℓ^{1−η})=(1−o(1))ℓ while u≤(1−η)ℓ². Thus u*/m*→1, and u*≫logℓ since a→0.

For u≤u*−C logℓ, early bins q(j+1) (below which crossing would be impossible on comparison event) are ≥q(u*)=√u*→∞, minus at most 2h due regression and comparison. Their exponent j−(q(j+1)−2h)^2≤j+1−q(j+1)^2+O(ℓ h)≤j+1−u* by F'≥1. Geometric sum ≤C'ℓ exp(−C logℓ+O(1))→0 with C>2. At u=u*+C logℓ, sufficient threshold throughout [e^u/2,e^u] can be taken max(1,q(u−log2)+2h). If q(u−log2)≥1, F≥C logℓ−log2, unless u already past u_cross (then q<0, treated next); exponent still grows. If q≤1, use fixed threshold 2 with positive spectral rate. Thus conditional passage by this u tends to 1. This proves the stated O_P(logℓ) bracket.

If aℓ²/logℓ→ρ>1, including infinity, use u_k=(logℓ+k)/a for fixed k with z e^k<1. Then q(u_k)/ℓ→1−z e^k and u_k/ℓ²→1/ρ. For k below k*=log((1−1/√ρ)/z), F(u_k)≤−cℓ², and all earlier bins geometrically dominated by F(u_k) (q positive). For finite ρ and k slightly above k*, still z e^k<1, F(u_k)≥cℓ²; sufficient threshold on [e^u/2,e^u] has same positive exponent as a→0. For ρ=∞ choose k above k*=−log z, so q(u_k−log2)<0 eventually and fixed threshold2 suffices. Hence a logτ−logℓ→k*. 

Integrate pointwise conditional favorable estimates against the convergent Gaussian densities on z>0 as usual. For arbitrary a→0, unfavorable side cannot beat favorable side with high probability for any fixed z>0: take time horizon u*+δℓ where δℓ>0 chosen 0<δℓ≤C logℓ. At this horizon u*≤ℓ², unfavorable conservative threshold ≥ℓ+z/2 at all late times, so early union ≤C q(endpoint) exp(ℓ²+C logℓ−(ℓ+z/2)^2) if thresholds bounded. More directly for any q≥ℓ+z/2, q e^-q²≤(ℓ+z/2)e^{-(ℓ+z/2)^2}; geometric sum gives o1. Startup negligible. This proves two-sided sign and log law, and stronger phase with |A0|, by Gaussian integration. Conditional favorable estimates do not assert uniform stochastic bounds at z=0 or moment convergence.

## Scope

No fixed supercritical moment refinement; no global nonlinear feedback claim. Exact previous finite w Lambert law and present endpoints together classify all convergent subsequences of eventual-hit probability in β→1+ window. Distinct outer logarithmic results are complements, not another named source solve.