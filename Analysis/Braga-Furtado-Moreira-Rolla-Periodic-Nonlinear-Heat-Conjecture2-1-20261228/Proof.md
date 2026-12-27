# Fully nonlinear periodic diffusion: full irrelevant-analytic small-data Gaussian universality

Candidate answer to Braga–Furtado–Moreira–Rolla Conjecture 2.1, independent mathematical and prior review required. No empirical, priority or device claim.

## Source and scope
G. A. Braga, F. Furtado, J. M. Moreira, L. T. Rolla, *Renormalization Group Analysis of Nonlinear Diffusion Equations with Periodic Coefficients*, SIAM Multiscale Modeling & Simulation 1 (2003), 630–644, DOI 10.1137/S1540345902416600, latest author arXiv:0906.2206v2 (September 2016), direct https://arxiv.org/pdf/0906.2206 . Physical pp3–4, Eq2.1, Conjecture2.1, Eq2.3: for u_t=[1+μg(x)]u_xx+λF(u,u_x,u_xx), smooth periodic g of mean zero with 1+μg>0, analytic F near zero with leading monomial exponents a,b,c obeying a+2b+3c−3>0 and sufficiently small rapidly decaying initial data, the authors predict diffusively scaled Gaussian with diffusion coefficient harmonic mean of 1+μg. Their proof is a nonrigorous RG motivation and numerical verification. They also state separate marginal/relevant conjectures, not addressed here. Our theorem proves all Taylor terms of weighted degree at least 4 (includes their factored power-series hypothesis), with concrete smallness norm. No positivity of u, no sign condition on λF needed. A scalar amplitude may vanish for signed data.

Related source prior: classical Bricmont–Kupiainen–Lin RG homogeneous-coefficient asymptotics (credited by original source); Duro–Zuazua divergence-form periodic advective nonlinearity q>1+1/N, source p5 explicitly credits this differing model. Same authors' *Renormalization group analysis of nonlinear diffusion equations with time dependent coefficients: Analytical results*, DCDS-B7 (2007) 699–715, arXiv:math/0512450, concerns time-dependent diffusion and supercritical reaction F(u), not the spatially periodic fully nonlinear equation. Standard Nash ultracontractivity, weighted selfadjoint semigroups, parabolic Schauder theory and Floquet analytic perturbation are classical. No novelty for linear periodic homogenization. Exact ID repository search 0906.2206 returned zero before work; targeted exact-source and descriptive ordinary/alphaXiv/WRS/certXiv/AIProofWatch indexed searches yielded no matching proof. Search provisional and not exhaustive, no first-priority assertion.

## Theorem
Let a ∈ C^∞(R) be positive periodic of period P>0, bounded below away from zero. Let N(U_0,U_1,U_2) be real analytic near 0 in R³, with Taylor coefficients zero for every multi-index i,j,k with i+2j+3k<4. Fix e.g. γ∈(0,1). For every real Schwartz f with sufficiently small
    ||f||_{L¹}+||f||_{H²}+||f||_{C^{2+γ}_b},
the Cauchy problem
    u_t=a(x)u_xx+N(u,u_x,u_xx), u(0,x)=f(x)
has a global small classical solution in the weighted slab class below. This solution is unique in the small class, remains uniformly parabolic since ||N_{U_2}||∞ small, and has
    sup_x | sqrt(t) u(t,sqrt(t)x) − A/(sqrt(4πσ)) exp(−x²/(4σ)) | → 0,       (1)
where
    σ=[P^-1∫_0^P a(x)^−1 dx]^−1,
    ρ(x)=σ/a(x),  P^-1∫_0^Pρ=1,
    A=∫_R f(x)ρ(x)dx+∫_0^∞∫_R N(u,u_x,u_xx)(s,x)ρ(x)dx ds.              (2)
The spacetime integral absolutely converges. This is source scaling (time shift from t=1 to 0 harmless). N=λF accommodates any fixed λ by putting it into smallness threshold. We use sufficient smallness in the stated strong norm, consistent with source undefined “small enough” smooth rapidly decaying data; not claiming all data small in L∞ alone.

## 1. Linear preparatory estimates with exact derivative powers
Work in dμ=ρ dx, equivalent to Lebesgue. L=a∂xx is selfadjoint nonpositive with form −<Lu,u>_μ=σ∫|u'|² and domain H² (uniform ellipticity implies distributional u''∈L² exactly). Its positive Markov semigroup S(t)=e^{tL} contracts L^p(dμ) for 1≤p≤∞ and preserves integral on L¹. For instance the Dirichlet form is strongly local and conservativeness follows from bounded diffusion coeff (standard existence of dX=√(2a(X))dB nonexplosive). Invariance follows from symmetry and S(t)1=1. 
Nash inequality ||w||_2^6 ≤ C ||w'||_2² ||w||_1⁴ in dimension 1, with norms equivalent under μ, plus differentiation of ||S(t)f||²_2 yields ||S(t)||_{1→2}≤Ct^−1/4. Duality gives ||S(t)||_{2→∞}≤Ct^−1/4; semigroup product ||S(t)||_{1→∞}≤Ct^−1/2. From spectral calculus, ||L^m S(t)||_{2→2}≤C_m t^−m for m≥0. Split into equal time factors to get:
   ||L^m S(t)||_{1→2}, ||L^m S(t)||_{2→∞} ≤ C_m t^−m−1/4,
   ||L^m S(t)||_{1→∞} ≤ C_m t^−m−1/2.                                  (3)
All t>0. We avoid needing large-time analyticity on L∞ or pointwise time-derivative Gaussian estimates.

For w=S(t)f or L^m S(t)f, w_xx=a^-1Lw; first derivative uses elementary Landau/Gagliardo–Nirenberg ||w'||_p≤C||w||_p^1/2||w''||_p^1/2, p=2,∞ on R (p=2 via Fourier, p=∞ via difference quotient with optimized increment). Hence spatial derivatives D^j, j=0,1,2, add t^−j/2 to estimates (3); for 2→2 base exponent zero. We also need spatial/time Hölder on unit slabs from homogeneous flow with gap at least 1. For t≥1, D^3 w=(a^-1)'Lw+a^-1 D Lw, with bounds from (3) and Landau; although third derivative need not improve by another t^-1/2 due microscopic oscillations, it has at least the same decay as D²w. Likewise time derivatives of D^j w are D^j Lw, improving by t^-1. Thus for any time slab length 1 or 2, earliest elapsed time τ≥1, 
   ||D^j S(·)f||_{C^{γ,γ/2}(slab×R)} ≤ C τ^−p_j ||f||_1,
   ||D^j S(·)f||_{C^{γ,γ/2}(slab×R)} ≤ C τ^−q_j ||f||_2,                 (4)
where p_j=(1+j)/2, q_j=(1+2j)/4. Indeed bounded D^j, its spatial derivative, and its time derivative control parabolic Hölder seminorm globally for distances ≤1, and boundedness controls larger distances. The unit-length L² spacetime derivatives satisfy analogous 1→2 bounds Cτ^−q_j and 2→2 bounds Cτ^−j/2. Constants depend on a,γ but not elapsed time.

Recent inhomogeneous segment estimate: for v_t=Lv+G on [t0,t0+d]×R, d≤2, v(t0)=0, standard global parabolic Schauder estimate (uniform smooth elliptic a, no spatial boundary) gives
   Σ_{j=0}² ||D^j v||_{C^{γ,γ/2}} ≤ C||G||_{C^{γ,γ/2}},
using the maximum principle bound ||v||∞≤2||G||∞. Zero initial implies compatibility for spatial derivatives and no spatial boundary compatibility issue; v_t at t0 is G(t0). The same segment has
   Σ_{j=0}² ||D^j v||_{L²(spacetime)} ≤ C||G||_{L²(spacetime)}.              (5)
For this last estimate, spectral theorem shows ||Lv||_{L²_tL²_x}≤||G||_{L²_tL²_x}: extend G by zero in time and for each spectral λ≥0 apply scalar convolution with λe^-λt 1_{t≥0}, L¹ norm≤1, then integrate the spectral representation. For v itself convolution on length≤2 with S contraction bounds ||v||₂; D²=a^-1 L and spatial interpolation gives the rest. Coefficients and μ bounded so unweighted equivalence holds. Initial homogeneous flow on [0,1] has the same Hölder bound by standard initial Schauder estimate with f∈C_b^{2+γ}; L² derivatives bounded via graph-norm semigroup contraction and H² initial data. No use of endpoint L¹ maximal regularity.

## 2. Weighted unit-slab nonlinear fixed point
Let Q_k=[k,k+1]×R, k=0,1,…; parabolic Hölder norms include sup and standard spatial γ/temporal γ/2 seminorm. Let X be continuous compatible functions on closed slabs, with two continuous bounded spatial derivatives (distribution derivatives agree), finite norm
  ||u||_X = max_{j=0,1,2} sup_{k≥0} [(1+k)^p_j ||D^j u||_{C^{γ,γ/2}(Q_k)}
                                      +(1+k)^q_j ||D^j u||_{L²(Q_k)}].
One can take the closed space of functions with each D^j continuous across all slab endpoints, in the indicated product Banach space; preserving distributional derivative identities is closed. Thus X complete. Hӧlder seminorm on adjacent union controlled by sum of slab norms (temporal differences split at common endpoint with both time segments ≤ total length). All L² norms use μ or equivalent dx.

For G on slabs use Y norm
   ||G||_Y=sup_k [(1+k)^2 ||G||_{C^{γ,γ/2}(Q_k)}
                    +(1+k)^{7/4}||G||_{L²(Q_k)}
                    +(1+k)^{3/2}||G||_{L¹(Q_k)}].
Every Taylor monomial of N weighted degree d=i+2j+3k≥4 has ordinary degree m=i+j+k≥2 (individual variables have weight≤3). For ||u||_X≤ε small, monomial Hölder bound ≤ C_m ε^m (1+k)^−d/2 by the elementary product rule. In estimating L² over a slab put ONE factor in slab L² and all others in sup: exponent d/2−1/4 since each q_j=p_j−1/4. In L¹ put TWO factors in L², exponent d/2−1/2. These exponents are respectively ≥2, ≥7/4, ≥3/2. Distinct occurrences can be chosen even if same variable. Taylor series converges absolutely with product-norm factors when ε below a fixed analytic polydisk radius (estimates grow at most polynomially in degree), giving
   ||N(u,u_x,u_xx)||_Y≤Cε².
Telescoping differences of each monomial uses exactly same exponents with one occurrence a difference. If that occurrence is among selected L² factors, use its X L² bound; otherwise its X Hölder or sup bound. Thus on X-ball radius ε,
   ||N(u)-N(v)||_Y≤Cε||u-v||_X.                                       (6)
No transport/divergence assumption, and no derivative loss in nonlinear Hölder norm because X includes u_xx Hölder.

Now prove uniform linear mapping T:Y→X, Tg(t)=∫_0^t S(t−s)g(s)ds. On Q_k (k≥2) split at fixed time k−1, not variable with t. Recent segment [k−1,t] is solution with zero initial at k−1; by (5), adjacent slabs and γ-Hölder patch, all D^j Hölder norms ≤C(1+k)^−2||g||_Y and L² norms≤C(1+k)^−7/4||g||_Y, stronger than X scales. For old history s≤k−1, split into full unit slabs ℓ=0,…,k−2. Elapsed times on Q_k satisfy t−s≥k−ℓ−1≥1. For early ℓ≤k/2 use L¹ source per slab (1+ℓ)^−3/2 and (4): the contribution to D^j Hölder norm ≤C(1+k)^−p_j||g||_Y by summable L¹ slabs (a harmless constant handles k=2,3). L² similarly using base 1→2 gives C(1+k)^−q_j. For late ℓ>k/2 use L² source per slab (1+ℓ)^−7/4, which also bounds time integral of spatial L² by Cauchy–Schwarz. The Hölder norm ≤
      C(1+k)^−7/4 ||g||_Y Σ_{r=1}^k r^−q_j.
For j=0,1,2 q_j=1/4,3/4,5/4, giving respectively O(k^-1), O(k^-3/2), O(k^-7/4), each stronger than k^-p_j. L² norm similarly uses 2→2 and sum r^−j/2 giving O(k^-3/4), O(k^-5/4), O(k^-7/4 log(1+k)), each stronger than k^-q_j. Triangle inequality and integration against fixed cutoff are legitimate in both Hölder and L² norms. For Q0,Q1 apply recent segment Schauder/L² directly starting t0=0, horizon≤2. Thus ||Tg||_X≤C||g||_Y. 
By linear initial estimates and (3)–(4) for elapsed t≥1, ||S(·)f||_X≤C_f0 norm stated in theorem with fixed constant C. Define Φ(u)=S f+T N(u). Estimates (6) and bounded T show for initial norm δ small, mapping X ball radius 2Cδ into itself and contraction (choose 2Cδ small). Banach gives global classical solution: locally in each finite slab T of Hölder forcing has C^{2+γ,1+γ/2} regularity by Schauder, solves PDE and initial value; patch at interfaces since equation and derivatives agree. Thus no hidden global existence assumption. All arguments real, no sign. N_{U2}(0)=0 by weighted degree, so uniformly small ball maintains a+N_{U2}≥a_min/2. This proves full derivative scale bounds and absolute forcing L¹ spacetime.

## 3. Linear Gaussian limit and exact amplitude
We include short Bloch derivation to avoid any unclear normalization of invariant density or local central limit statement. Use Floquet parameter ξ∈[−π/P,π/P] on period cell [0,P]. Unitary Floquet transform in L²(ρ dx) with reconstruction measure P dξ/(2π) reduces −L to selfadjoint fiber
     B(ξ)=−a(x)(D+iξ)²
on periodic H², with quadratic form σ∫_0^P |(D+iξ)w|². At ξ=0 simple zero eigenvalue, normalized constant e0=1/√P since ∫ρ=P. Remaining eigenvalues positive. By Fourier basis and norm equivalence, lowest eigenvalues uniformly bounded away from zero for ξ away from 0, and second eigenvalue uniformly separated near 0 (min-max or compact resolvent continuity). Analytic perturbation near 0 gives lowest branch λ(ξ)=σξ²+O(|ξ|³): B'(0)e0=−2iaD e0=0, hence λ'(0)=0 and normalized eigenvector derivative can be chosen zero, and coefficient second order equals <e0,a e0>_μ=σ (∫ a ρ/P=σ). Branch real even by conjugation, not needed. Eigenfunction e_ξ→e0 uniformly by H² graph norm and one-dimensional embedding.

Writing heat kernel p_t(x,y) relative to μ by Floquet reconstruction with gauge e^{iξ(x−y)} (fiber kernels periodic separately), the high-branch remainder is O(e^-ct) uniformly x,y: on each fiber split off unit smoothing at two ends, where ||e^-B(ξ)||_{2→C^0} uniformly bounded from H² elliptic estimate and spectral norm; central high-energy semigroup norm exponentially small. This same reasoning covers all ξ away from 0. Remaining low term is
   p_t(x,y)=(P/(2π))∫_{|ξ|<η} e^{iξ(x−y)} e^-tλ(ξ)
                    e_ξ(x mod P) conjugate(e_ξ(y mod P)) dξ+O(e^-ct).
Substitute ζ=√t ξ. Since λ≥cξ² near 0, dominated convergence in ζ and uniform convergence eigenfunction give
   sup_{x,y∈R} | √t p_t(x,y) − (4πσ)^−1/2 exp(−(x−y)²/(4σt)) |→0.
Indeed phase e^{iζ(x−y)/√t} has modulus one so comparison uniform; limiting factor P times e0²=1. For any fixed h∈L¹(μ),
   sup_x | √t S(t)h(√t x) − (∫h dμ) g_σ(x)|→0,
where g_σ(x)=(4πσ)^−1/2 exp(−x²/(4σ)); use uniform kernel asymptotic and dominated convolution translation for fixed y/√t→0, uniform continuity and boundedness of g_σ. Global L¹→L∞ bound also already proven Nash. This shows Gaussian coefficient harmonic mean, amplitude relative to ρ average1, not naive Lebesgue mass.

Let G=N(u). For t large split Duhamel at t/2. Late integral ≤∫_{t/2}^t ||G(s)||∞ ds=O(t^-1) by Y norm and Markov L∞ contraction; multiplied by √t tends zero. For fixed s, √t S(t−s)G(s)(√t x) converges uniformly x to (∫G(s)dμ)g_σ(x) using linear limit, ratio t/(t−s)→1 and uniform continuity under dilation of Gaussian. On s≤t/2 norm bounded by C||G(s)||_1 (Nash and √t/√(t−s)≤√2), integrable in s by Y. Dominated convergence on s≥0 with indicator s≤t/2 then yields (1)–(2), together with initial term. The source t>1 can use t−1 elapsed, scaling when shifted tends to same Gaussian. Also ∫u(t)dμ=∫f dμ+∫_0^t∫G dμ by conservation of S and L¹ forcing; hence A is actual limiting weighted mass. No positive amplitude required; if A=0 theorem gives uniform o(t^-1/2).

## 4. Boundaries
The result proves the literal small-data analytic weighted-degree irrelevant regime a+2b+3c−3>0 of source, including dependence on u_xx with genuinely nonlinear terms. The strict inequality matters: at weighted degree3, L¹ spacetime slab bound ~k^-1 and method cannot close asymptotic mass sum. No marginal or relevant claim; no perturbation of periodic a with nonperiodic coefficients. Dirichlet-form/Nash, Schauder, analytic Floquet, spectral maximal regularity are invoked in ordinary classical forms, no first claim for these tools. New proof mechanism is two independent weighted norms on fixed unit slabs accommodating microscopic coefficient derivatives without pretending that all high spatial derivatives enjoy heat-scale smoothing or losing the irrelevant threshold; two L² factors control L¹ uniformly. Independent audit needed before any publication.
