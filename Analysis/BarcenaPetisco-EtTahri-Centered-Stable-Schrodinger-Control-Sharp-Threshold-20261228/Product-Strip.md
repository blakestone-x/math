# Shifted stable averaged Schrödinger on arbitrary product cylinders: uniform transverse-parameter control

Candidate extension of the independently frozen interval result (prior manuscript Shifted-Stable.md). Independent audit required. Source arXiv2503.04465v2 §6 physical p22 explicit stable r≤1/2 gap, SIAM JCO64 (2026) 387–408 DOI10.1137/25M1739698. Classical Carleson normalized exponentials, Lohéac–Zuazua 2017 averaged Ingham and source duality all credited as in parent. Current exact ID live repository search zero before related interval freeze; current source-specific prior searches found source and related prior, no exact product-strip shifted stable theorem. Novelty remains provisional. No arbitrary multidimensional masks or general GCC assertion.

## Theorem
Let G=(0,L)×D for any bounded connected Lipschitz transversal domain D⊂R^p, p≥1, and control ω=E×D, with any measurable E⊂(0,L) of positive measure. Dirichlet Laplacian A on G. Let random diffusivity have characteristic Φ(q)=exp(im q−z q^r) for q≥0, 0<r≤1/2, m≠0, z=c(1−iβ tan(πr/2)), c>0, |β|≤1. Every deterministic L² initial condition is averaged null controllable for every T>0 by L² controls on ω, independent of randomness. More strongly the control can be supported on an interior time interval bounded away from terminal time. All transversal eigenvalues are controlled with a uniform estimate; no gap assumption in D.

The zero-location counterpart for E missing an open interval is already negative by separate all-domain companion. The source positive r>1/2 already covers all positive-measure masks. The distinction for shifted lower indices is a product-strip theorem only.

## 1. Uniform scalar temporal Riesz estimate
Let κ=π/L, λ_n=κ² n². For μ≥0 define q_n=q_n(μ)=(λ_n+μ)^r−μ^r. Concavity gives 0≤q_n≤κ^{2r} n^{2r}≤C n. Derivative for continuous n≥1 is 2rκ² n (κ²n²+μ)^{r−1}≤2rκ^{2r} n^{2r−1}≤C. Hence |q_n−q_k|≤C|n−k| uniformly μ. For fixed μ, q_n∼κ^{2r}n^{2r} as n→∞; for fixed n, q_n(μ)→0 as μ→∞.

Fix a>0 with a<T. Let v=r a^{r−1}>0 and f(u)=(a+u)^r−a^r. Choose Δ>0 small with b=a+Δ<T; concrete smallness conditions below depend on fixed parameters but not μ. Let ζ0=v z. Introduce η>0, chosen later, and normalizing factors s_n=[2(η+Re ζ0 q_n)]^1/2. Define on u∈[0,Δ]
 h_n^μ(u)=s_n exp[−ηu+i m λ_n u−z q_n f(u)].
We prove that for all μ≥0,
 A_*∑|a_n|²≤∫_0^Δ|Σ a_n h_n^μ(u)|²du≤B_*∑|a_n|², (1)
with constants independent of μ and finite sequences a_n.

### 1A. Uniform Riesz exponential tail, including complex perturbations
Take a fixed closed complex disk |ζ−ζ0|≤R with R<Re ζ0/2, so Re ζ≥Re ζ0/2, bounded |ζ|. On the half-line u≥0 put E_n^μ(ζ;u)=s_n exp[−w_n(ζ)u], w_n(ζ)=η+ζ q_n−i m λ_n. Each differs from its unit-normalized exponential by factor s_n/[2 Re w_n]^{1/2}, uniformly bounded above and below since η>0 and Re ζ comparable to Re ζ0.

For n,k≥N, choose N large in terms of η and other constants; in particular N≥max(η,1) and sufficiently large that
 |Im w_n−Im w_k|≥|m|κ² |n−k|(n+k)−C|Im ζ||n−k|≥c1 |n−k|(n+k),
 Re w_n +Re w_k ≤C1(n+k).
Constants c1,C1 independent of η,μ,ζ once N chosen in this way. The pseudo-hyperbolic loss then satisfies
 1−ρ_nk²=4 Re w_n Re w_k/|w_n+overline(w_k)|²
 ≤ C1²/[C1²+c1²(n−k)²].
Consequently product separation ≥∏_{j≥1}(1+(C1/c1)²/j²)^−1>0 uniformly. Blaschke sum finite (Re w_n≤Cn on tail and imaginary grows quadratically after N). Classical half-plane Carleson interpolation (normalized exponentials via Laplace isometry) gives uniform positive lower and finite upper Riesz bounds on this tail, for all μ,η,ζ with chosen N; constants depend only on product separation. The standard quantitative implication follows from Carleson interpolation constants depending only on separation, or from the standard quantitative Riesz-kernel formulation. In particular synthesis S_μ(ζ) from finite tail sequences into L²(0,∞) of E_n^μ(ζ) has norm ≤C2 and at ζ=ζ0 is bounded below by c2>0 (constants independent of η,μ). This uses exactly the cited classical theorem, no new claim for it.

Choose η=M/Δ with M sufficiently large that C2 e^−M<c2/4. Because translation by Δ of a half-line exponential multiplies it by e^−w_nΔ, the L² norm of S_μ(ζ0) beyond Δ is bounded by C2 e^−ηΔ||a||. Therefore restriction to [0,Δ] still has uniform lower bound at least 3c2/4 by triangle.

### 1B. Nonlinear clock via analytic parameter synthesis
For fixed finite sequence a_n on the tail, ζ↦S_μ(ζ)a is holomorphic as an L²(0,∞)-valued function in the disk (finite exponential sum, Re w>0). By Banach-valued Cauchy integral,
 ||∂_ζ^j S_μ(ζ0)a||₂≤C2 j! R^−j ||a||ℓ²
for every j≥0. Derivative multiplies each exponential by (−q_n u)^j; the factors s_n are held fixed at ζ0.

For 0<u≤Δ define D(u)=z(f(u)/u−v), extending continuously by 0 at u=0. Because f'(0)=v, |D(u)|≤C3Δ on [0,Δ], with C3 fixed for Δ≤(T−a)/2. Exact power expansion for finite sequence yields
 Σ a_n h_n^μ(u) = Σ_{j≥0} [D(u)^j/j!] (∂_ζ^j S_μ(ζ0)a)(u),   0≤u≤Δ.
Indeed each derivative factor (−q_n u)^j gives exp[−q_n u D(u)] correcting linear ζ0 clock to z f(u). Operator-norm series converges because sup |D|/R≤C3Δ/R. Relative to j=0 term the L² error is ≤C2 (C3Δ/R)/(1−C3Δ/R)||a||. Choose Δ initially sufficiently small so this is <c2/4. Constants c2,C2 above do not depend on η or Δ (N can grow), so ordering is well-defined: first choose a,R and exponent constants/product bound, then Δ, then η=M/Δ, then N. This yields uniform positive lower tail bound c2/2 and finite upper bound. Finite head yields a uniform whole-sequence upper bound since the individual norms are bounded: f(u)≥r b^{r−1}u, so s_n²∫ e^−2ηu−2c q_n f(u)du ≤C uniformly, even q_n=0.

### 1C. Uniform finite-head completion
Include μ=∞ as a parameter value, q_n(∞)=0 for every n. Synthesis from ℓ² into L²(0,Δ) is denoted S^μ. Uniform tail lower and global upper above apply to μ=∞ as well. For fixed n, h_n^μ→h_n^μ* in L² as μ→μ*∈[0,∞], including ∞ by q_n→0.

For each smooth scalar test ψ compactly supported in (0,Δ), the n-th coefficient of (S^μ)*ψ is bounded by C_ψ n^−3/2 uniformly μ. Indeed integrate exp(i m λ_nu) by parts once against ψ times scalar amplitude e^−ηu−z q_n f(u), whose sup≤1 and total derivative modulus integral ≤ 1+|z|/c (integral of η term ≤1 and of q_n f' term bounded by |z|/c). Fixed s_n≤C√(η+n)≤C_η√n. Thus division by |m|λ_n gives n^−3/2. This tail square summable uniformly, and fixed coordinates converge. Hence (S^μ)*ψ→(S^μ*)*ψ strongly as μ→μ*. By density and uniform Bessel bound this holds for every ψ∈L²(0,Δ).

We need injectivity of S^μ for all μ*. For finite μ the proof is as in interval parent but with q_n(μ) strictly increasing and asymptotic κ^{2r}n^{2r}; remove common e^−ηu, define analytic sum for real t=a+u>a using s_n exp[i mλ_n(t−a)−z q_n(t^r−a^r)]. It converges uniformly on compact real t>a and normally in wedge Re t=x>a, m Im t>0, |Im t|<ε(x−a). Indeed Re[z(t^r−a^r)]≥(c/2)(x^r−a^r) as shown by |t^r−x^r|≤r x^{r−1}|Im t| and concavity, while conservative phase is nonincreasing in modulus in wedge. If observed function zero on (a,b), continuity and Schwarz reflection give zero in wedge and therefore on all real (a,∞). Isolate least index with nonzero coefficient by t→∞; multiplying by its inverse exponent leaves convergent tail decaying to zero since q_n−q_n0>0, using exponential asymptotic and polynomial s_n. Contradiction.

For μ=∞ all q_n=0 and h_n=sqrt(2η)e^−ηu exp(i mκ² n² u). After undoing common factor, an ℓ² coefficient series is a boundary H² function F(w)=Σ a_n w^{n²} on unit disk, observed on a real angular interval of positive length under w=exp(i mκ²u). H² boundary values coincide a.e. with Fourier series in L² on every full period and thus on observation interval; zero there implies F≡0 by classical Hardy boundary uniqueness (Privalov theorem). Therefore all coefficients vanish. No analytic convergence on real boundary falsely asserted for this limiting case.

If uniform lower bound in (1) failed, take μ_j and unit ℓ² a^(j) with ||S^μ_j a^(j)||→0. Pass to subsequence μ_j→μ* in one-point compactification and weak ℓ² limit a. Strong convergence of adjoints on fixed tests implies S^μ* a=0, hence a=0. Thus all fixed finite head coefficients vanish strongly; their synthesis→0 by upper bound. Uniform tail lower bound then gives tails→0, contradicting unit norm. This proves (1) uniformly in μ. It also explains why simply using a finite-head injectivity argument with constants depending on transverse eigenvalue would not suffice.

## 2. Tensor spatial observation and final damping margin
Dirichlet product eigenfunctions are e_n(x)ψ_j(y) for transverse orthonormal eigenbasis ψ_j with eigenvalues μ_j>0 (including multiplicities). This is the product form separation realized by usual Dirichlet quadratic form; all transversal modes orthogonal when integrating over full D. Restricted sine norms ∫_E |e_n|² bounded below uniformly n by Riemann–Lebesgue and positivity of each norm, as in parent. For a fixed μ and coefficients v_n in that transverse mode, true averaged adjoint
 Φ(t(λ_n+μ)) = exp[i m μ t−z μ^r t^r] exp[i mλ_n t−z q_n t^r]
where q_n=(λ_n+μ)^r−μ^r. On [a,b], the squared modulus of common factor ≥exp(−2c μ^r b^r). Dropping weight e^−ηu (≤1) only increases observation. Apply scalar (1) pointwise in x, integrate E, substitute the coefficients v_n e^(imλ_n a−z q_n a^r)/s_n. This gives
 ∫_a^b ||1_E Σ_n v_n Φ(t(λ_n+μ))e_n||² dt
 ≥ C exp(−2c μ^r b^r) Σ_n |v_n|² exp(−2c q_n a^r)/(η+q_n). (2)
Constant uniform μ. At T, squared modal multiplier is exp(−2c μ^r T^r−2c q_n T^r). Its ratio to lower weight in (2) is
 (η+q_n) exp[−2c(T^r−b^r) μ^r−2c(T^r−a^r) q_n],
 uniformly bounded for μ,q_n≥0 because a<b<T. Thus terminal norm bounded by observation for every transverse mode with a uniform constant. Summing μ_j by orthogonality on E×D proves full source averaged-null observability, hence deterministic L² controls via source Prop2.5, supported in time [T−b,T−a]. Finite expansion argument extends by all maps bounded; no assumption on transversal gaps. This covers any transversal dimension and arbitrary transversal shape in the stated product model, not a general curved cylinder or partial observation in the transverse variable.

Zero shift m=0 eliminates pseudo-hyperbolic separation and is not covered; earlier all-domain obstruction applies when E misses an open interval. No uniform estimate as m→0. Exact buffered reachable weighted space in this tensor case not claimed beyond one-sided lower and obvious upper; terminal control proven. No external publication or validated device claim.
