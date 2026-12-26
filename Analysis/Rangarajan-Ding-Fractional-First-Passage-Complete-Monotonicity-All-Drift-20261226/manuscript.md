# Complete monotonicity of the Rangarajan–Ding fractional first-passage transform: exact classification of the drift and diffusion exponent

26 December 2026 UTC. Independently internally audited mathematical note. Two independent cold mathematical audits passed on the frozen source SHA256 2da964e34071e2f9157bea87b5edec60dd48b885b9124657256211d933782f5e. This is an application of established complete Bernstein function theory, not a new theorem about that theory. Priority of the application remains unresolved. No publication, external review, or physical experiment claimed.

## Abstract

Rangarajan and Ding (Physical Review E 62 (2000), 120) obtained a scalar first-passage transform for a fractional diffusion equation with constant drift and explicitly conjectured its complete monotonicity in the superdiffusive range. We prove that transform is completely monotone for every real drift and every 1≤γ<2, with its total mass exactly determined. The corresponding finite positive measure has a smooth density. In the subdiffusive range 0<γ<1, nonzero drift instead makes complete monotonicity impossible, while zero drift always gives the known positive stable law. The proof is a short application of the Pick characterization of complete Bernstein functions; the failure for negative drift below γ=1 follows from a zero-variance contradiction. We distinguish validation of the displayed transform from any claim that it represents the pathwise first passage of a particular physical diffusion.

## 1. Source and exact mathematical question

Govindan Rangarajan and Mingzhou Ding, *Anomalous diffusion and the first passage time problem*, Phys. Rev. E 62 (2000), 120, DOI https://doi.org/10.1103/PhysRevE.62.120, publicly accessible preprint arXiv:cond-mat/0105267v1 (14 May 2001), https://arxiv.org/pdf/cond-mat/0105267, physical PDF p16, equations (3.50)–(3.51) and adjacent text. For constants a,K>0 and drift parameter μ, their transform is
  F_{γ,μ}(s)=exp[-a φ_{γ,μ}(s)],       s>0,
  φ_{γ,μ}(s)= μ s^(γ−1)/(2K) + sqrt(μ² s^(2γ−2)/(4K²)+ s^γ/K).
The paper considers 0<γ<2. Immediately following equation (3.50) it reports derivative-sign tests and asks for a rigorous proof of complete monotonicity / probability-density validity for 1≤γ<2. It discusses the nonzero drift case with μ<0 and μ>0 separately (p16 onward); in its post-reflection formulation the initial position is a>0, absorbing boundary is 0, and μ<0 is toward the boundary (explicit p16), μ>0 away (explicit p18). We use only the algebraic sign convention of (3.50). No re-derivation of the fractional PDE, boundary flux, continuous-time random walk, or physical identification is assumed.

A completely monotone function on (0,∞) is a C∞ function F with (-1)^n F^(n)(s)≥0 for all integers n≥0 and s>0. Finite derivatives at s=0 are NOT part of this definition; boundary mass normalization F(0+) is separate and derivatives may diverge at zero. Equation (3.51) writes signs including s=0 and separately F(0)=1; we interpret its intended conventional complete-monotonicity claim on the open half-line, correct the total-mass issue, and state exactly what holds.

## 2. Main theorem (classification)

Fix a,K>0, μ∈R and 0<γ<2. Then:

(i) If 1≤γ<2 or μ=0, F_{γ,μ} is completely monotone on (0,∞), and is the Laplace transform of a unique nonzero finite positive measure supported on [0,∞). This measure is absolutely continuous, with a C∞ density on R vanishing on (-∞,0). Its total mass is
  F_{γ,μ}(0+) = exp(-a μ/K) if γ=1 and μ>0,
                 1 otherwise.
Thus only the Brownian endpoint γ=1, positive μ, is defective; it gives a subprobability density on finite times, and normalizing it gives a probability density conditional on the finite-time event. For all γ strictly between 1 and 2 and either drift sign, the original transform itself has mass one. The case μ=0 includes the classical positive stable exponent a s^(γ/2)/sqrt K for every 0<γ<2, credited to the zero-drift source.

(ii) If 0<γ<1 and μ≠0, F_{γ,μ} is not completely monotone and cannot be the Laplace transform of a nonzero positive measure. In particular the difficulty below γ=1 is not just normalization for μ<0.

(iii) For the positive cases in (i), φ is in fact a complete Bernstein function. In the defective endpoint, subtracting φ(0+) from φ retains that property, so the normalized transform also has the standard convolution-semigroup interpretation. No assertion of model path equivalence follows from that analytic observation.

Part (i) answers precisely the superdiffusive transform conjecture, with a necessary qualification of the literal probability normalization at γ=1, μ>0. Part (ii) supplies a direct mathematical proof of the contrasting nonzero-drift subdiffusive behavior mentioned in the source.

## 3. Classical analytic tool (explicit prior credit)

We use the following established characterization, not a new claim: a nonnegative real function f on (0,∞) with finite f(0+) is complete Bernstein if it extends holomorphically to the cut plane C\(-∞,0] and preserves the upper half-plane (allowing nonnegative imaginary part; lower half-plane follows by conjugation). Complete Bernstein functions are Bernstein functions; for every Bernstein f and a>0, exp(-a f) is completely monotone. By Bernstein's Laplace representation theorem, completely monotone functions are Laplace transforms of unique nonnegative measures on [0,∞); when the limit at 0+ is finite, this limit is the total mass by monotone convergence.

Exact primary mathematical reference E. Porcu and R. L. Schilling, *From Schoenberg to Pick–Nevanlinna: Toward a complete picture of the variogram class*, Bernoulli 17(1) (2011), 441–455, DOI https://doi.org/10.3150/10-BEJ277, arXiv:0812.2936; directly inspected Theorem 6, p446 (analytic criterion), Theorem 5, p445 (composition of a completely monotone function with a Bernstein function), and Lévy representation Eq. (3). Also R. L. Schilling, R. Song and Z. Vondraček, *Bernstein Functions: Theory and Applications*, De Gruyter Studies in Mathematics 37 (2010), DOI https://doi.org/10.1515/9783110215311, Theorems 1.4, 3.6, 6.2. The published Porcu–Schilling Theorem 7(iii) gives the general product closure f(x^α)g(x^(1−α))∈CBF for complete Bernstein f,g and α∈[0,1]; this also yields the positive regime here as a direct special case. We include the elementary sector verification to make the precise branch/sign choices transparent. The application could be a straightforward consequence already implicit in standard CBF references; no priority claim over those results.

## 4. Complete Bernstein proof for 1≤γ<2

Put β=γ−1∈[0,1), δ=1−β∈(0,1], and c=|μ|/(2K). Factor the positive real square root to obtain, for s>0,
  φ(s)=s^β [μ/(2K) + sqrt(c²+s^δ/K)].
We exhibit its analytic extension via principal powers z^β, z^δ and principal square root on D=C\(-∞,0]. If z is in the upper half-plane with θ=arg z∈(0,π), then z^δ has argument δθ∈(0,π). Adding c²≥0 keeps c²+z^δ/K in that upper half-plane and does not increase its argument: it lies in (0,δθ]. Thus no square-root branch crossing or zero occurs in D (the lower half-plane is conjugate, positive axis positive). Consequently
  0<arg sqrt(c²+z^δ/K)≤δθ/2.
Adding c≥0 again does not increase that angle. Set g(z)=sqrt(c²+z^δ/K)+c, holomorphic and nonzero on D, positive real on positive axis. We have
  0<arg g(z)≤δθ/2.

For μ≥0, φ(z)=z^β g(z) (when μ=0, c=0). Then
  0<arg φ(z) = βθ+arg g(z)≤[β+δ/2]θ = (1+β)θ/2<π.
This proves the upper-half-plane property. It is important that the argument sum is below π, so no wrapping is involved.

For μ<0, rationalize the difference to avoid a subtraction-of-sector ambiguity:
  φ(z)= z^β [sqrt(c²+z^δ/K)−c]
        = z^β(z^δ/K)/g(z)
        = z/[K g(z)].
Since g is nonzero on D and 0<arg g(z)≤δθ/2<θ, we obtain
  0<arg φ(z)=θ−arg g(z)<θ<π.
Again no wrapping. The displayed formulas agree exactly with the positive real source transform because square roots are positive there. Conjugation gives preservation of the lower half-plane as well. Both cases are nonnegative on (0,∞) and have finite limit at zero: for β>0, the bracket is bounded and z^β→0 on positive reals; for β=0 the limit is μ/(2K)+|μ|/(2K), equal to μ/K if μ>0 and zero otherwise. Therefore φ is complete Bernstein by the credited criterion and exp(-aφ) completely monotone. Its unique representing positive measure has mass as asserted.

For the interpretation of subtracting the killing constant in (iii), a Bernstein function has representation φ(s)=φ(0+)+b s+∫(1-e^-st)ν(dt) with b≥0 positive Lévy measure; complete Bernstein means ν has completely monotone density. Subtracting φ(0+) does not alter those components, hence retains the class. This establishes the claimed transform normalization and semigroup comment. No use of an unproved closure for differences of arbitrary Bernstein functions is made.

## 5. Zero drift, every 0<γ<2

If μ=0, φ(s)=s^(γ/2)/sqrt K. Since γ/2∈(0,1), its principal analytic extension preserves each half-plane with argument γθ/2 on upper half-plane and vanishes at zero. It is complete Bernstein by the same criterion, and the classical positive stable distribution gives the mass-one transform. We claim no original result here; the source itself handles zero drift. This exceptional case must not be omitted when discussing the range γ<1.

## 6. Positive measure has a smooth density

All cases proved completely monotone have a finite positive representing measure M, supported on [0,∞). For Re z>0 its Laplace transform is holomorphic (derivatives locally dominated by powers of t times exp(-ct)); the analytic formula exp(-aφ(z)) above equals that transform there by the identity theorem. Taking z=s-it with s↓0, dominated convergence for M and continuity of the principal powers at each nonzero imaginary argument identify its Fourier transform (convention E e^(itT)) as
  φhat_M(t)=exp(-aφ(-it)).
At t=0 the boundary value is the known finite mass. For |t|→∞, in each of the two fixed rays z=±i|t|,
  φ(z)=K^-1/2 z^(γ/2) (1+o(1)).
Indeed when 1≤γ<2, δ=2−γ>0, the square-root term dominates the fixed c in the factored bracket: sqrt(c²+z^δ/K)=K^-1/2 z^(δ/2)(1+O(|z|^-δ)), with compatible principal branch for large points on both rays; thus multiplying by z^β gives exponent β+δ/2=γ/2, and the sign-dependent additive μ/(2K) term is smaller by O(|z|^-δ/2). For μ=0 the asymptotic is an exact identity for all 0<γ<2. Since cos(πγ/4)>0, it follows for sufficiently large |t| that
  Re φ(-it) ≥ [cos(πγ/4)/(2 sqrt K)] |t|^(γ/2).
Hence |φhat_M(t)|≤exp(-c_* |t|^(γ/2)) for some c_*>0 (a absorbed), and |t|^k φhat_M(t) is absolutely integrable for every integer k≥0. Fourier inversion for a finite measure with integrable Fourier transform gives the continuous density p(x)=(2π)^-1∫ e^-itx φhat_M(t)dt. Differentiating under the integral any number of times gives p∈C∞(R). Since it represents a positive measure on [0,∞), p≥0 everywhere by continuity and p=0 on (-∞,0). Its integral exactly equals M([0,∞))=F(0+); in particular no atom at zero or any finite point. This proof concerns the analytic measure and does not claim an additional physically derived density.

## 7. Nonzero drift below γ=1

Now let 0<γ<1, so β=γ−1<0 and δ=2−γ∈(1,2). We work only on the positive real axis; no analytic Pick claim below this range is needed.

If μ>0, the factored bracket μ/(2K)+sqrt(c²+s^δ/K) tends to μ/K>0 as s↓0. Thus φ(s)→+∞ and F(s)→0, while F(s)>0 for every positive s. A completely monotone function is nonincreasing and nonnegative, so cannot have limit zero at zero and be positive later. Equivalently a nonnegative Laplace measure of mass zero is identically zero. This proves impossibility.

If μ<0, the exact real rationalization still gives
  φ(s)=s/[K(sqrt(c²+s^δ/K)+c)],   c=|μ|/(2K)>0.
Since δ>1,
  sqrt(c²+s^δ/K)=c+s^δ/(2Kc)+O(s^(2δ)),
  φ(s)=s/(2Kc)+O(s^(1+δ))=s/|μ|+o(s²).
Write m=a/|μ|>0. Then
  F(s)=exp(-aφ(s))=1-ms+(m²/2)s²+o(s²).
Suppose for contradiction F is completely monotone. Its finite positive representing measure has mass F(0+)=1. Let T be a nonnegative random variable with this law. By monotone convergence, as s↓0:
  E[(1-e^-sT)/s]→E T,
  E[(e^-sT−1+sT)/s²]→(1/2) E T².
The first quotient equals ∫_0^T e^-su du and the second equals ∫_0^T (T-u)e^-su du, so both monotonicity statements hold pointwise without any preexisting moment assumption. From the first Taylor coefficient, E T=m finite. Insert this into the second limit and use the quadratic coefficient to get E T²=m². Thus variance zero and T=m almost surely. This would force F(s)=e^-ms for all s>0. But for every positive s, sqrt(c²+s^δ/K)+c>2c, so φ(s)<s/|μ| and F(s)>e^-ms, contradiction. Thus no positive Laplace measure exists despite mass limit 1. The strict discrepancy is not a numerical sign artifact; this argument works for every nonzero negative μ and every 0<γ<1.

Together with the zero-drift exception in §5 and the qualified Brownian case, this proves the full theorem for the original exponent range. No claim outside 0<γ<2 is needed.

## 8. Interpretation and priority

The complete-monotonicity issue and total-mass issue are mathematically distinct. For γ=1 μ>0 the transform is completely monotone yet has total mass exp(-aμ/K), agreeing with the defective finite-time Brownian first-passage transform (source Eq. (3.67)–(3.69) and its post-reflection sign convention). It can be viewed as an extended-time law with missing mass at +∞, or its finite part normalized. In fractional cases the proven analytic positivity says exactly that the displayed expression is a legitimate Laplace transform, not that it must govern the physical first passage of all anomalously diffusive processes, a fractional Brownian motion, or an arbitrary CTRW. It does not validate any stochastic modelling derivation or experiments.

Conventional indexed searches on 26 Dec 2026 for Rangarajan–Ding first passage / complete monotonicity / Bernstein / Eq. (3.50) / superdiffusion returned the primary paper and adjacent fractional-FPT literature but no direct matching resolution among inspected hits. Exact current internal repository code search for 0105267 and Rangarajan Ding gave zero. No external archive gate is claimed; direct archive checks previously unavailable were not attempted or bypassed here. Classical CBF theory and its product closure directly imply the main positive sign results, so this is positioned as a concise source-specific application and full classification rather than a new general CBF inequality. Its original research priority is not established. No formal Lean result, human peer review or outreach.
