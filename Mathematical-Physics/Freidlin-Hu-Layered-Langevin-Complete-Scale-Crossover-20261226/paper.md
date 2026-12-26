# Simultaneous inertia and spatial homogenization in layered Langevin media: complete scale crossover and noncommuting limits

Mathematical manuscript, 26 December 2026. Independently assigned cold mathematical audits passed; priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 9f1cd9ace09269d0253ed0826939bda83da47c829a6596aa3b196e7c24164489.

## 1. Source and scope

M. Freidlin and W. Hu, *Smoluchowski–Kramers approximation in the case of variable friction*, J. Math. Sci. 179 (2011), 184–207, DOI 10.1007/s10958-011-0589-y, arXiv:1203.0603v1, https://arxiv.org/pdf/1203.0603, §6.2 pp22–23, Eq.6.2–6.4, explicitly conjecture a homogenized law for fast oscillating stationary ergodic friction in d≥2 after taking mass to zero and then noise smoothing to zero. The deterministic periodic ordered result is already in §5, Eq.5.7–5.8 and subsequent weighted corrector simplification. We do NOT claim the periodic ordered result as new; nor claim to resolve the general stationary random-field conjecture. Our different question is whether the mass/spatial scales can be taken simultaneously and whether order matters, with a complete answer for layered periodic friction (also an ergodic random-phase special case of §6.2).

Prior periodic inertial homogenization: Hairer–Pavliotis, J. Stat. Phys. 117 (2004), 261–279, arXiv:math-ph/0403003, constant-friction periodic drift, and Pavliotis–Stuart, Physica D 204 (2005), 161–187, arXiv:cond-mat/0504405, periodic force/velocity field, prove or derive effective diffusion via Poisson problems. Hairer–Pavliotis, J. Stat. Phys. 131 (2008), 175–202, arXiv:0707.2352, proves commuting small-friction and diffusive limits in a different periodic-potential model. Freidlin–Hu §4 already gives ordered one-dimensional limit for variable friction. The recent Qian arXiv:2607.03360v1 treats a separate fast stochastic environment driven by a first-order SDE, not this fast spatial position-dependent friction with all relative scalings. Current exact source-ID search in the working repository returned zero matches. Conventional exact-topic, author and recent searches found no matching full crossover theorem; specialty archive direct access not established. Priority provisional. No claimed refutation of the source's explicitly ordered statement.

## 2. Statement

Fix d≥2, a nonconstant smooth 1-periodic function λ with 0<l≤λ≤L, let m=∫_0^1 λ and n=∫_0^1 λ^{-1}. For arbitrary phase θ (fixed or independent uniform), define the actual continuous white-noise Langevin model
    dq_t=v_t dt,
    μ dv_t=−λ(q_t^1/ε+θ) v_t dt + dW_t,
with independent standard Brownian components of W, fixed deterministic initial q and v. Let μ,ε→0 through arbitrary positive sequences, and write r=ε/√μ. If r→r_*∈[0,∞] then q converges on each compact time interval in continuous-path distribution to Brownian motion from q with covariance per unit time diag(m^{-2},D(r_*),...,D(r_*)). In particular,
    D(0)=m^{-2},     D(∞)=n/m.
For 0<r<∞, let π_r be the unique stationary probability of the cylinder diffusion
    dY=P/r du  (mod 1),  dP=−λ(Y)P du + dB_u.
Then the exact crossover coefficient is
    D(r)=E_{π_r} [ ( ∫_0^∞ exp(−∫_0^u λ(Y_s) ds) du )² ].                  (A)
This deterministic coefficient is continuous on the compactified positive half-line, with l^{-2}≥D≥L^{-2}. No claim monotonicity, closed elementary form at critical r, or finite-time equality.

Since λ nonconstant, strict Cauchy–Schwarz gives m n>1. Thus fast spatial averaging (ε≪√μ) gives isotropic m^{-2}; slow relative spatial scale (√μ≪ε) gives larger transverse covariance n/m, the standard ordered overdamped layered coefficient. There is no single joint limit independent of relative scales. Every conclusion is quenched for each phase, even varying phases along the sequence. A uniform random phase λ(x,θ)=λ(x_1+θ) is a stationary ergodic R^d-action: translating x_1 rotates the phase circle, and invariant events are trivial.

Additionally in dimension one, for every bounded positive stationary ergodic friction field with pathwise continuous primitive, and every family of continuous driving signals W^δ converging uniformly on compact intervals to W, the longitudinal joint limit holds pathwise on each compact for all µ,δ,ε→0. No assertion of full multidimensional colored-noise crossover.

## 3. Exact longitudinal identity and tracking

Set F_ε(x)=∫_0^x λ(s/ε+θ)ds. For periodic λ, uniformly in x and θ, |F_ε(x)−mx|≤Cε because a centered periodic primitive is bounded. Since q¹ has finite variation and velocity is continuous, direct integration in the first coordinate gives the pathwise equality
    μ v¹_t + F_ε(q¹_t)=μ v¹_0 + F_ε(q¹_0)+W¹_t.                      (1)
The identical formula holds with any continuous additive input in place of W¹, interpreted as the integrated equation. Thus q¹ solves the ordinary monotone tracking equation
    μ x'=b(t)−F_ε(x),       b=F_ε(q¹_0)+μv¹_0+W¹.
For any fixed continuous input on [0,T], comparison with constant supersolutions/subsolutions based on sup/inf b and initial x gives a uniform bound on x and F_ε^{-1}(b). On an interval [t−h,t], compare to the constant equilibria F_ε^{-1}(b(t)±ω_b(h)). Since F_ε is l-strongly increasing, the tracking error at t is at most the input modulus ω_b(h)/l plus a uniformly bounded initial error times exp(−lh/μ). On t<h use comparison from initial time and |x(0)−F_ε^{-1}(b(0))|≤μ|v¹_0|/l. Taking h=√μ makes both errors vanish along any joint sequence, even inputs converging uniformly rather than identical. Since F_ε^{-1} converges uniformly on bounded intervals to x/m, q¹→q¹_0+W¹/m uniformly almost surely for the common Brownian realization.

For a one-dimensional stationary ergodic field, the two-sided spatial ergodic theorem gives F_ε(x)→mx for every real x on a full-probability environment set, with compact-uniform convergence by common Lipschitz bound. The same proof applies to arbitrary uniformly converging continuous inputs without differentiating λ. This includes all three source scales simultaneously in dimension one; it is an extension of source ordered §4 results, not a claim of their novelty. We require the integrated equation or actual smooth friction for a classical second-order formulation.

## 4. Conditional transverse Gaussian kernel

Write time-scaled variables Y_u=q¹_{μu}/ε+θ modulo one, P_u=√μ v¹_{μu}. Brownian scaling yields the cylinder diffusion in §2 at r=ε/√μ. Itô's formula gives uniformly in r, all phases, u≥0,
    E P_u² ≤ e^{-2lu} μ(v¹_0)^2 + 1/(2l).                         (2)
The other Brownian components are independent of the entire longitudinal path. Conditional on this path, each transverse velocity is a linear OU with deterministic time-varying coefficient a_s=λ(Y_{s/μ}). Its exact position increment is
    q^j_t−q^j_0 = v^j_0 ∫_0^t exp(−μ^{-1}∫_0^u a_l dl) du
                   + ∫_0^t K_μ(s,t) dW^j_s,                       (3)
where
    K_μ(s,t)=μ^{-1} ∫_s^t exp(−μ^{-1}∫_s^u a_l dl) du.
This stochastic integral is conditional Gaussian, not an anticipative Itô calculation in the joint filtration. Formula follows by solving the deterministic-coefficient linear conditional SDE and stochastic Fubini. Its conditional mean is bounded μ|v^j_0|/l. Put
    k_r(u)=∫_0^∞ exp(−∫_0^z λ(Y_{u+w})dw) dz.
For s≤t, |K_μ(s,t)−k_r(s/μ)|≤ l^{-1}exp(−l(t−s)/μ), and both are bounded by 1/l. Consequently for t,t'≥0 the conditional covariance differs from
    ∫_0^{min(t,t')} k_r(s/μ)^2 ds                              (4)
by O(μ), uniformly on compact intervals. Different transverse coordinates are conditionally independent. Thus it suffices to prove for each t
    ∫_0^t k_r(s/μ)^2 ds → tD(r_*) in probability.               (5)

Tightness does not require any environment mixing. For t≥s, h=t−s, split the conditional increment variance in (3) at s. On [s,t] the kernel is bounded by 1/l. On [0,s] the kernel difference is at most l^{-1} exp(−l(s−v)/μ) min(1,lh/μ), by integrating the common exponential upper bound. Its squared integral is ≤C μ min(1,h/μ)^2 ≤Ch. Conditional variance ≤Ch, the deterministic conditional mean increment ≤|v^j_0| h, hence fourth moment ≤C_T h². Kolmogorov criterion gives tightness in continuous paths. Longitudinal coordinate already converges uniformly. Given (5), the finite-dimensional conditional Gaussian characteristic functions converge in probability to deterministic ones, and are bounded by one; multiplication by any bounded function of longitudinal path and expectation establishes joint independent Brownian longitudinal and transverse limits, not merely marginal variances.

## 5. Fast spatial regime r→0: uniform averaging on an inertial time window

For any s≥0 and fixed R<∞, the target is
    E sup_{0≤t≤R}|∫_s^{s+t}(λ(Y_u)−m)du| →0                   (6)
uniformly in s and phase as r→0. Use the bounded smooth periodic primitive H of λ−m. Choose a smooth cutoff χ_η(p), zero for |p|≤η, one for |p|≥2η, taking values in [0,1]; for 0<η<1 its k-th derivative is O(η^{-k}) for k=1,2. Put g_η(p)=χ_η(p)/p (zero at p=0). Then |g|≤Cη^{-1}, |g'|≤Cη^{-2}, |g''|≤Cη^{-3}, |p g'|≤Cη^{-1}.

Tanaka's formula and (2) bound expected local time accumulated by P at every level a during [s,s+R], uniformly in s,a,r: indeed
    E[L^a_{s+R}−L^a_s] ≤ E|P_{s+R}−P_s| + L∫_s^{s+R} E|P_u|du ≤ C_R.
The bounded predictable sign stochastic integral has zero mean. Occupation density (unit quadratic variation rate) now gives E∫_s^{s+R} 1_{|P_u|≤2η}du ≤ C_R η.

Since dH(Y)=(λ(Y)−m)P du/r with finite variation,
    ∫_s^{s+t} (λ(Y)−m)χ_η(P)du
       = r[H(Y)g_η(P)]_s^{s+t} − r ∫_s^{s+t} H(Y) dg_η(P).
Apply ordinary Itô to g_η(P), bound drift by C(η^{-1}+η^{-3}), and martingale supremum in L¹ by C_R η^{-2}. Together with the low-velocity occupation bound this yields the uniform estimate C_R(η+rη^{-3}) on (6). Set η=r^{1/4}. For each finite R, (6) and Lipschitz e^{-x} on x≥0 imply the first R interval of k_r(s) tends in mean to ∫_0^R e^{-mu}du. The remaining tail is ≤e^{-lR}/l, uniformly. Thus sup_s E|k_r(s)−1/m|→0. Boundedness gives (5) for D(0)=1/m² with L¹ convergence. No assumption that full phase process mixes uniformly as r→0.

## 6. Slow relative spatial regime r→∞: frozen short memory and exact Brownian occupation

For fixed R, by dY=P du/r and (2), Lipschitz λ gives uniformly in s,
    E|λ(Y_{s+w})−λ(Y_s)| ≤ C w/r,  0≤w≤R.
Bounding the exponential difference as above, then letting R→∞, gives sup_s E|k_r(s)−λ(Y_s)^{-1}|→0. It remains to identify ∫_0^t λ(Y_{s/μ})^{-2}ds. Let
    X_s=F_ε^{-1}(F_ε(q¹_0)+W¹_s).
The identity (1) and l-strong monotonicity give
    E|q¹_s−X_s|/ε ≤ (μ|v¹_0|+√μ (E P_{s/μ}²)^{1/2})/(l ε) ≤ C/r+o(1).
Thus replacing q¹_s with X_s inside the periodic Lipschitz function λ(q¹_s/ε+θ)^{-2} costs o(1) in expected absolute integrated error. Crucial: this is a mean-in-time bound, not a uniform supremum divided by ε.

Define F(y)=∫_0^y λ(z)dz with F(y+1)=F(y)+m. The phase of X_s is F^{-1}(C_{ε,θ}+W¹_s/ε), with C_{ε,θ}=F(q¹_0/ε+θ). Hence λ(X_s/ε+θ)^{-2}=g(C_{ε,θ}+W¹_s/ε), where g(z)=λ(F^{-1}(z))^{-2} is smooth and m-periodic. Its uniform mean is (1/m)∫_0^1 λ(y)^{-1}dy=n/m after dz=λ(y)dy. Solve the elementary periodic Poisson equation (1/2)f''=g−n/m by integrating the zero-mean function twice and choosing periodic constants; f,f' bounded. Itô applied to ε² f(C+W¹_s/ε) expresses the centered occupation integral as a bounded O(ε²) increment minus ε∫_0^t f'(C+W¹_s/ε)dW¹_s, which tends to zero in L² uniformly in C. This proves (5) for D(∞)=n/m.

## 7. Critical finite r: stationary path memory and uniform compact-parameter ergodicity

For r in a compact J⊂(0,∞), the cylinder diffusion has a unique invariant law π_r, and for bounded measurable f,
    |E_x f(Z_u)−π_r f| ≤ C_J (1+p²) e^{-c_J u} ||f||∞,          (7)
where Z=(Y,P), x=(y,p). Here are details of a uniform Harris proof, avoiding assumptions of stationary initial phase. The moment drift in (2), with μ(v¹_0)^2 replaced by p², gives the common drift inequality for the unit-time skeleton V=1+p². Every compact |p|≤M is a uniform small set. Indeed compare on [0,1] with the free integrated Brownian reference dP=dB, dY=P/r du on the real lift. Girsanov density on paths stopped before |P| exceeds M' is
    exp{−∫ λ(Y)P dP−(1/2)∫ λ(Y)^2 P² du}.
On paths with |P| bounded by M', Itô gives for the stochastic integral
    ∫ λ(Y)P dP = [λ(Y)P²/2]_0^1 − ∫ [λ(Y)/2+λ'(Y)P³/(2r)]du.
Its absolute value is uniformly bounded on J; the same is true of the quadratic term. Thus the density on those paths is bounded below by a fixed positive constant. This statement follows using the stopped bounded drift to obtain a true Girsanov martingale; on the no-exit event the stopped and original solutions agree.

For any y∈[0,1], |p|≤M, and r∈J, the reference joint endpoint (Y_1,P_1) on the lift is nonsingular Gaussian. Its density is uniformly positive on any fixed compact terminal rectangle in (0,1)×(−1,1), since parameter and initial bounds are compact. Conditional on these endpoints, the velocity path is a Gaussian Brownian bridge with fixed two linear constraints B_1 and ∫_0^1 B_u du. The conditioned means are continuous polynomial combinations of the bounded endpoint constraints and initial p; hence uniformly bounded. The centered bridge is the same continuous Gaussian process for all those parameters, as the two constraints do not change after multiplying the Y condition by r. Its sup norm is finite almost surely. Choose M' sufficiently large that the conditional no-exit probability is at least 1/2 uniformly. Integrating the density over endpoint subsets gives the common minorization of the true skeleton by constant times Lebesgue on the rectangle, also after projecting to the torus. Combined with the common drift, the geometric ergodic Harris theorem gives (7), with constants uniform over J (choose common drift sublevel, common minorization, Lyapunov constants). This invokes the standard Harris theorem, not a new ergodicity theorem. At fractional times contraction of total variation and invariant law extend the unit-skeleton estimate. Invariance for full semigroup follows from uniqueness of skeleton invariant and semigroup commutation.

For continuous bounded f, transition expectations depend continuously on r and initial x, locally uniformly on compact subsets, by localized Gronwall comparison of SDEs with common Brownian path and smooth coefficients; probability of exiting a large velocity interval is uniformly small on finite parameter/time windows by standard second moment supremum from Itô/Doob. Invariant probabilities π_r are uniformly tight on J by Lyapunov bound and compact phase. For r_n→r_0, any weak subsequential invariant limit is invariant for the r_0 semigroup by compact-uniform transition continuity; uniqueness implies π_{r_n}→π_{r_0} weakly.

For finite R define k_{r,R}(u) by cutting its future integral at R, and
    h_{r,R}(x)= E_x[k_{r,R}(0)^2].
It is bounded by l^{-2}, continuous jointly in x,r by finite-window continuous dependence and bounded dominated convergence. Consequently π_r h_{r,R} is continuous in r. Its difference from D(r) is uniformly ≤C e^{-lR}; D continuous on (0,∞).

Write T=t/μ and use the process started from arbitrary phase with P_0=√μ v¹_0. For fixed R set ξ(u)=k_{r,R}(u)^2−h_{r,R}(Z_u). By the Markov property E[ξ(u)|F_u]=0. It is measurable at F_{u+R}. Thus ξ(u),ξ(v) have exactly zero covariance for |u−v|≥R, and are uniformly bounded. Therefore the centered future-functional time average on [0,T] has L² norm O(√(R/T)). For the state-integral average of h, (7) and the uniform moment (2) give
    E |T^{-1}∫_0^T(h_{r,R}(Z_u)−π_r h_{r,R})du|² ≤ C_J/T
by integrating conditional decay e^{-c_J|u−v|}. The fixed initial momentum is uniformly bounded and stationarity is not required. First take μ→0 with r→r_0∈(0,∞), then R→∞, to obtain (5) with (A). At t=0 trivial.

Finally D(r) has the stated endpoint limits. For any r_n→0 (or ∞), choose a deterministic μ_n→0 so small, with ε_n=r_n√μ_n→0, that the fixed-r_n convergence already proved at time 1 makes the transverse characteristic function within 1/n of exp(−D(r_n)/2). This selection is possible separately for each fixed r_n. The appropriate direct endpoint theorem in §5 or §6 then makes those characteristic functions converge to exp(−D(0)/2) or exp(−D(∞)/2). Since D lies in [L^-2,l^-2], injectivity of the exponential on this interval implies endpoint continuity. This diagonal argument does not assume uniform mixing near degenerate r.

## 8. Consequences and limitations

The theorem handles every subsequential ratio r, including both endpoints and all finite critical ratios. If r oscillates without converging, its subsequences determine the Brownian limit coefficients by this continuous map. Nonconstant λ gives genuinely distinct endpoint laws; no universal joint limit independent of spatial vs inertial scaling. This is a mathematically explicit layered transport sensitivity to the scale order; not a physical assertion that a fabricated medium obeys this ideal model. The source's ordered overdamped formula agrees with D(∞), and is neither refuted nor claimed as independently new. The arbitrary stationary random media in d≥2 with nonlayered coefficients, simultaneous colored noise in d≥2, and monotonicity or sharp explicit finite-r coefficient are not addressed. The formulation covariance convention is generator (1/2)Σ:D². Three independent cold mathematical/source audits passed; this is a layered white-noise mathematical model and not an experimental or general random-field result.
