# Exact discrete observation times in Langevin importance sampling: sharp interpolation and both optimizer limits

Two independent internal mathematical/source audits passed (second auditor previously independently observed endpoints, not author of this discrete manuscript). No first general spectral-variance or iid optimization theorem. Companion to the [continuous-time transport result](../Proof.md) and [scalar transport density uniqueness](../Optimal-Remark42-Component-Balance/Proof.md).

## 1. Source, normalization and scope

Chak, Lelièvre, Stoltz, Vaes, *Optimal importance sampling for overdamped Langevin dynamics*, Bernoulli32(3) (2026), 1827–1852, DOI10.3150/25-BEJ1934, arXiv:2307.11744v1 (latest indexed), full https://arxiv.org/html/2307.11744v1. Their Remark13 Eqs24–27 (lines364–383) treats exact diffusion observations at spacing τ, gives per-sample CLT variance by inverse (I−e^{τL}), and explicitly states its fixed-bias limits as τ→0 (after multiplying by τ) and τ→∞ (independent sampling). Appendix A Lem46 gives stationary-start CLT on torus; Remark47 calls compactness/initialization technical. Section6 lines909–912 proposes investigating optimal biases for discrete-time MCMC schemes and expects closeness to continuous optimizers. The theorem below addresses the exact sampled diffusion of Remark13, not Euler or Metropolis time-discretization dynamics, and does not solve arbitrary fixed-τ optimizer characterization. Source Lem2/Prop4 in §2 already gives the scalar iid infimum and regularization, so neither fixed-bias limits nor iid scalar value is new. Classical spectral calculus, martingale CLT, Jensen, compliance/Beckmann and Cauchy–Schwarz explicitly credited. The contribution is uniform optimizing limits (including all limiting laws) and sharp all-interval bounds with exact nontrivial attaining families, rather than the already-known pointwise limits.

Direct source and conventional exact literature searches for author/DOI/optimal discrete observation spacing/variance coth/transport interpolation found the source and unrelated methods, not this interpolation statement. Indexed live repo/registry gate as parent candidate, no exact matching prior found. Final journal abstract available but full appendix/supplement not directly retrieved; source equation numbers are arXiv v1. No priority guarantee.

Let D=T^d (flat period2π) or R^d. Use same smooth strictly positive target probability m=e^{-V}/Z, finite real smooth observables f_j, means I_j=∫f_j m, positive weights λ_j, vector G_j=√λ_j(f_j−I_j)m, at least one nonconstant. Common source-admissible biases satisfy Ass7 (smooth, probability p=e^{-V-U}/Z[U], Poincaré, L² centered weighted observables, nonexplosive unique strong solution), and assume at least one baseline p0 as in parent. Let
  M=∫|G(x)|_2 dx>0,
  B=min_{−div J_j=G_j} |J|(D)>0
with matrix Radon flux and Frobenius TV, exactly parent vector Beckmann. For p admissible, h_j=G_j/p mean zero in L²(p). Let Q_τ(p)=sum weighted per-observation asymptotic variances from source Eq26; define F_τ(p)=τ Q_τ(p), the variance per unit physical observation time (CLT scaling √(Nτ)). Define F(τ)=inf_{admissible p} F_τ(p), with τ>0. The factor τ is essential.

## 2. Exact spectral representation for the stationary-start source model

Let A_p=−L_U≥0 selfadjoint on mean-zero L²(p), Poincaré implies spectrum in [R[p],∞), R[p]>0. Let ν_p be the sum of scalar spectral measures of the h_j; total mass T(p)=∑||h_j||²_p=∫|G|²/p. Source Eq26 with normalized h_j equivalent to
  Q_τ(p)=∫ coth(τ x/2) ν_p(dx),
  F_τ(p)=∫ τ coth(τ x/2) ν_p(dx).
Indeed 2(1−e^{−τx})^{-1}−1=coth(τx/2). Continuous-time variance H(p)=∫2/x ν_p(dx) is exactly parent Thomson objective, inf 2B². Iid variance T(p) has inf M² as shown below.

The same source discrete CLT is valid on R^d from stationary p, not just torus: solve z_j=(I−e^{−τA_p})^{-1}h_j by spectral gap; z_j∈L². For stationary ergodic skeleton X_k, sum h_j(X_k) is the martingale with differences z_j(X_{k+1})−P z_j(X_k), P=e^{−τA_p}, plus z_j(X_0)−z_j(X_N), negligible after √N in L². Stationary ergodic conditional variances converge by ergodic theorem; Lindeberg follows from integrable squared martingale increments (expected conditional tail averages vanish by stationarity, hence in probability). Martingale CLT gives variance ||z_j||²−||Pz_j||²=∫(1+e^{−τx})/(1−e^{−τx}) ν_j(dx). The normalized centered numerator h_j already includes √λ_j Z[U]/Z times the original weighted f−I; denominator law of large numbers for e^U gives original Eq26 by Slutsky. Ergodicity follows from Poincaré spectral gap and stationarity. This is the standard source proof extending directly on R^d; no arbitrary deterministic initialization asserted here.

## 3. Sharp universal all-interval lower bound

For every τ>0,
  F(τ) ≥ τ M² coth(τ M²/(2B²)).                       (1)
In particular strictly above both 2B² and τ M² for finite positive τ. Unlike taking a maximum of separate lower bounds, (1) yields universal positive second-order loss as τ↓0. Proof: T(p)≥M² by Cauchy–Schwarz since ∫p=1; H(p)≥2B² parent. Function x↦f(x)=τ coth(τ/(2x)) for x>0 is strictly increasing and strictly convex. Set z=τ/(2x); f'(x)=τ z/(x sinh²z)>0 and d log f'(x)/dx=2(z coth z−1)/x>0 because tanh z<z. Apply Jensen to inverse spectral value 1/x under probability ν_p/T(p):
  F_τ(p) ≥ τ T(p) coth(τ T(p)/H(p)).
For positive a,b, a coth(a/b) increases in both a and b: derivative in a is coth z−z csch²z>0 (sinh z cosh z>z), and derivative in b positive directly. Thus substitute T≥M², H≥2B² to give (1). Equality for actual p iff T=M², H=2B² and all positive spectral mass is at one value x=M²/B², by strict Jensen/monotonicity. In particular requires p=|G|/M a.e. and p is continuous-time optimal; these conditions together with single eigenvalue also sufficient. No general existence claim for such smooth p.

Sharpness as a universal formula: on T^d, any d≥1, target uniform, two unit weights and f_1=a sin(k x₁), f_2=a cos(k x₁), a>0 integer k≥1. Both mean zero, M=a. At p=m, ψ_j=f_j/k²; thus norm of Dψ constant a/k and J=p Dψ has mass a/k. Dual test u=(sin(kx₁),cos(kx₁))/k has Frobenius gradient norm1, ∫G·u=a/k. Hence B=a/k and p=m attains both endpoint minima. Both h_j=f_j single eigenvalue k². Therefore exact F(τ)=τ a² coth(τ k²/2) for every τ, attained at uniform p. This proves the full lower functional expression cannot be increased universally, not an assertion of attainment for every prescribed pair B,M.

## 4. Constructive all-interval upper bound and recovery

For spectral x>0 elementary inequalities
  2/x ≤ τ coth(τx/2) ≤ 2/x+τ,
  τ ≤ τ coth(τx/2)
hold (coth z=1+2/(e^{2z}−1)≤1+1/z). Consequently F_τ(p)≤H(p)+τ T(p). Define the convex flux envelope
  B_τ=min_{−div J=G} |(√2 J,√τ G dx)|(D)
where the concatenated matrix/vector uses ordinary Euclidean TV. Then
  F(τ)≤ B_τ² ≤ (√2 B+√τ M)².                       (2)
For pure ac J, concatenated norm is ∫sqrt(2|J|²+τ|G|²); singular contribution is √2 times singular flux mass. Existence by weak-* compactness and lsc. Triangle inequality with optimal B flux yields second inequality.

Proof of first inequality with actual smooth admissible p, including unbounded domains: parent Thomson identity gives H(p)+τ T(p)≤∫(2|J'|²+τ|G|²)/p for every exact smooth competitor flux J'. Approximate arbitrary Radon exact J by smooth exact J' using the parent divergence-free current compression and mollification, retaining J0 outside compact. This also approximates the *combined* norm: compare (√2 J',√τ G) to convolution of (√2 J,√τ G), using TV compression error of J−J0, L¹ translation error of J0 and G, and TV convolution contraction. Hence limsup combined norm≤target, lsc gives equality. Let w=2|J'|²+τ|G|² and a-density A=χ sqrt(w+η²)+δ p0, p=A/∫A, with χ=1 on compact flux perturbation and large ball, zero beyond slightly larger ball (χ=1 torus). Smooth positive, ratio to baseline bounded both sides and constant on tail, so source admissible. Outside χ=1, use J'=J0 and w/(δp0), integrable by baseline finite energy and L² observables; choose ball with this tail ≤δ. Inside χ=1, w/A≤sqrt w. Choose η to add ≤δ to mass. Then ∫w/p≤(∫sqrt w+2δ)(∫sqrt w+δ). Taking approximation and δ→0 proves (2). This constructs admissible approximating upper bounds, without claiming every optimizer of the envelope is actual optimizer of F_τ.

## 5. Full optimizing limits and sharp limiting sampling laws

From (1)–(2), lim_{τ↓0}F(τ)=2B². If τ_n↓0 or any τ_n→0 and p_n satisfies F_{τ_n}(p_n)−F(τ_n)→0, then H(p_n)≤F_{τ_n}(p_n)→2B². Parent theorem proves tightness and every cluster law exactly of form |J_*|/B for optimal flux J_*. Conversely every such optimum law is realized by an asymptotically minimizing sequence along ANY prescribed τ_n→0: take parent recovery sequence p^(k) with H→2B² and desired narrow limit, each T finite. Choose k=k(n)→∞ slowly so τ_n T(p^(k(n)))→0. Thus the whole set of small-interval limits is exact. For scalar source it is unique by the separate transport-density theorem. No claim log-potentials themselves converge uniformly; only probability laws narrowly.

Iid inf T=M² also across the actual common admissible class. Lower Cauchy–Schwarz. For upper, take density smoothing a=χ sqrt(|G|²+η²)+δp0 with compact cutoff chosen to make ∫tail |G|²/(δ p0)≤δ, η small; normalize, same estimate as section4 with w=|G|². This also directly converges in TV to |G| dx/M. Then fixed admissible p has Q_τ(p)≤T(p)coth(τR[p]/2)→T(p) as τ→∞. Therefore taking inf and using Q_τ≥T≥M²,
  lim_{τ→∞} F(τ)/τ=M².
If τ_n→∞, p_n per-observation asymptotically minimizing (F_{τ_n}(p_n)/τ_n−F(τ_n)/τ_n→0), then T(p_n)→M². Exact identity
  ∫ (|G|/sqrt p_n−M sqrt p_n)²=T(p_n)−M²
implies || |G|−M p_n ||_1 ≤ sqrt(T(p_n)−M²), hence TV convergence of sampling laws to unique normalized |G|/M. Conversely choose the iid recovery sequence slowly enough that coth(τ_n R[p^(k)]/2)→1; it realizes the limit for every prescribed diverging τ_n. These are joint optimization results, not the existing fixed-bias limits.

F(τ) nondecreasing, F(τ)/τ nonincreasing, both continuous on (0,∞): for each p spectral τ coth(τx/2) increasing (same derivative as above) while coth decreasing, so for τ2≥τ1, F(τ1)≤F(τ2)≤(τ2/τ1) F(τ1) by inf, yielding local continuity and corresponding per-observation inequality. No general convexity of F in τ asserted.

## 6. Quantitative refinements (precisely scoped)

Expansion of (1) gives
  F(τ)−2B² ≥ [M⁴/(6B²)] τ²+O(τ⁴)
as τ↓0, i.e. liminf normalized gap/τ²≥M⁴/(6B²)>0, sharp in section3 examples. If there is a continuous-time optimal *admissible* p_* with each h_j=G_j/p_*∈H¹(p_*), then the upper loss is O(τ²). Indeed z coth z≤1+z²/3 for z≥0: coefficients of (1+z²/3)sinh z−z cosh z at z^(2r+1) are (2r)(2r−2)/(3(2r+1)!) ≥0 for r≥1, with constant-linear coefficient zero. Thus F_τ(p_*)≤2B² + (τ²/6) ∫p_*∑|∇h_j|² by spectral Dirichlet form. In this clearly restricted regular case the order Θ(τ²) is sharp, not an exact universal coefficient.

Scalar case including singular smooth-data transport law: by companion ray primitive formula (or 1D primitive), g=0 Lebesgue-a.e. on the zero-density set of optimal scalar flux magnitude j(x)=|J_*|(dx)/dx. Indeed on each ray j/reference times h=|F_q|, and derivative F'_q=f̃ h vanishes a.e. on its zero level (standard absolutely continuous level-set derivative fact); off strain g=0. Consequently using this flux in (2),
  ∫[sqrt(2 j²+τ g²)−√2 j] dx = o(√τ)
by dominated convergence after dividing by √τ (bounded by |g| and pointwise→0 wherever j>0; also g=0 a.e. where j=0). Hence F(τ)−2B²=o(√τ) universally for scalar smooth-target setting, improving generic O(√τ). If ∫_{j>0} g²/j finite, bound difference≤τ g²/(2√2 j) gives O(τ). For 1D compact simple zeros of primitive j=|F−a| (finitely many and nonzero derivatives), this last integral may diverge logarithmically, but splitting dist to roots at √τ gives O(τ log(1/τ)): within √τ |g| bounded and difference≤√τ|g|, total O(τ); outside j≥c dist near root, difference≤τ g²/(2√2 j), integral O(τ log(1/τ)), rest O(τ). These are upper rates only, no singular-profile lower rate beyond universal (1).

On torus an explicit per-observation large-spacing upper rate O(log τ/τ) follows by regularizing iid density without cutoff. Put pδ= sqrt(|G|²+δ²p0²)/Zδ, Zδ∈[M,M+δ], smooth positive. K=sup |G|/p0<∞ by compactness, ratio pδ/p0 in [δ/Zδ,(K+δ)/Zδ], so Poincaré R[pδ]≥R[p0] δ/(K+δ). T(pδ)≤M(M+δ). Then Q_τ(pδ)≤M(M+δ)coth(τ R[p0]δ/[2(K+δ)]). Choose δ=C log τ/τ with C sufficiently large fixed, obtaining F(τ)/τ≤M²+O(log τ/τ). This is an upper rate, not claimed sharp, and no R^d uniform derivative or tail rate asserted.

## 7. Scope and review

Exact all-interval lower and transport envelope upper, exact attaining joint-observable examples, all limiting optimal laws as sampling spacing goes to zero or infinity, explicit rates with stated hypotheses. Weighted finite observables only. Stationary-start exact diffusion skeleton only, not an arbitrary numerical integrator or discrete MCMC transition kernel. No finite-τ optimizer existence/classification in general, no sample computational cost or empirical speedup, no external validation. The continuous-time author independently observed the spectral endpoints and supplied a complementary cold audit; no duplicate manuscript count. All continuous transport optimization machinery and scalar uniqueness explicitly prior-derived as parent. Two internal mathematical/source audits passed; external peer review remains provisional.