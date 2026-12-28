# Hierarchical infinite-variance branching: exact oscillatory stable occupation limits, fresh and equilibrium starts, all intermediate ratio laws

Internally audited theorem, 28 December 2026. Two independent cold mathematical/source reviews passed; historical priority and external review provisional. This addresses the strict intermediate regime in BGT Section 4.5 and extends its stable counterpart to canonical equilibrium, not the critical/large regimes, arbitrary initial laws, or arbitrary offspring domains of attraction.

## 1. Primary source and theorem

Bojdecki–Gorostiza–Talarczyk, *Oscillatory Fractional Brownian Motion and Hierarchical Random Walks*, arXiv:1201.5084, https://arxiv.org/html/1201.5084 lines 943–953, Section 4.5. They prescribe offspring pgf s+(1−s)^(1+β)/(1+β), 0<β<1, and replace the binary intermediate condition 0<γ<1 by 1/β−1<γ<1/β with norm F_T=T^((2−βγ)/(1+β)). They report preliminary stable limits only, not the full convergence. Section 4.3 equilibrium ofBm and 4.4 general distance laws are related but distinct. Prior: Dawson–Gorostiza–Wakolbinger, *Occupation Time Fluctuations in Branching Systems*, arXiv:math/0005231, §2.5 lines448–475 explicitly only classical t^(1/(1+β)) infinite-variance normalization; BGT arXiv:math/0511739 establishes the Euclidean stable intermediate process functional limit and BGT math/0511745 critical/large Euclidean stable results; Piotr Miłoś arXiv:0802.0187 establishes the Euclidean equilibrium infinite-variance stable process in all regimes. Credit these methods and priors, not a new Euclidean theorem. Prior finite variance hierarchical companions from our own program establish spectrum and Gaussian cases; this proof differs in use of p-power Laplace expansion and shell-local error. Direct current indexed searches for hierarchical oscillatory stable occupation, equilibrium, source ID, WRS/Luminary and exact user repo ID (no indexed result before concurrent Gaussian release) located the above sources but no exact strict-intermediate hierarchical temporal convergence theorem. Direct WRS (13,837 PDF versions) broad hierarchical branching occupation zero, infinite variance branching 24 result pages unrelated; Luminary live807 hierarchical branching zero. Direct Diderot exact source and hierarchical/occupation aliases cleared for the Gaussian sibling. No matching stable hierarchical temporal theorem surfaced; historical priority provisional.

Set p=1+β∈(1,2). Motion on Ω_M (M≥2), the direct sum of countably many cyclic groups Z/M with hierarchical distance |x|=largest nonzero coordinate (|0|=0), continuous time rate 1 jumps to distance j uniformly conditional on radius j with probabilities r_j. Assume r_j eventually positive, r_(j+1)/r_j→a∈(0,1). Define
λ_j = M/(M−1) r_(j+1)+Σ_(k≥j+2)r_k,
w0=1−1/M, w_j=w0 M^(−j),
ν=log M/log(1/a), γ=ν−1.
Assume strict intermediate regime
                    1<βν<p.                      (1)
This is exactly 1/β−1<γ<1/β. In particular ν>1, motion transient. Let n=n(T) be large integer with Tλ_n≥1>Tλ_(n+1) (eventual decreasing λ), θ_T=Tλ_n, F_T^p=T^(p+1) M^(−βn). For a geometric source and T=a^(−n') the two indices differ by a fixed integer (possibly an adjacent endpoint if equality), and norm is T^(2−βγ) up to that fixed factor; one can simply choose n' and phase θ=b if λ_j=b a^j, with every formula below unchanged. All constants correspond to stated exact normalization.

Particles branch independently at rate B>0 with the source's exact pgf z+(1−z)^p/p. Start from independent Poisson intensity m>0 per site at time0, or the canonical homogeneous equilibrium obtained as initial Poisson at time−R with R→∞ (proved to have intensity m below). Put
 X_T(t,φ)=F_T^(−1) ∫_0^(Tt) [N_s(φ)−m Σ_xφ(x)]ds
for any real finitely supported φ. Time horizon S fixed finite, any finite list of tests.

For any phase-convergent sequence θ_T→θ∈[1,1/a], define nonnegative shell kernels, l∈Z, z≥0,
 H_l(z)=w0 Σ_(j≥l) M^(−j) exp(−θ a^j z)−M^(−l) exp(−θ a^(l−1) z).
For t≥0 let
 g_t(u,l)=1_(u≤t) ∫_(max(u,0))^t H_l(v−u)dv,
where the integral is zero when the lower limit exceeds t. For the Poisson start restrict u∈[0,∞), for equilibrium allow u∈R. Let Z_θ be the spectrally positive p-stable independently scattered random measure on that time domain ×Z, with control
                dκ(u,l)=(mB/p) w0 M^l du.
Use normalization E exp(−∫f dZ_θ)=exp(∫ f^p dκ) for f≥0 in L^p(κ); ordinary signed stable integrals defined for all L^p. For example take compensated Poisson jump intensity κ(du,dl) y^(−p−1)dy/Γ(−p) on y>0, whose compensated Laplace exponent equals the displayed one. Define ξ_θ(t)=∫g_t dZ_θ separately on the two time domains. They have continuous versions.

Theorem. Jointly for all fixed finite lists of tests and any bounded time interval, in the topology of uniform convergence on continuous paths,
 X_T(t,φ) ⇒ (Σ φ) ξ_θ(t).
Equilibrium process has stationary increments; both limits nondegenerate for nonzero spatial-sum test and t>0, and exact discrete self-similarity (ξ_θ(t/a))_t =_d a^(−H)(ξ_θ(t))_t with H=(p+1−βν)/p=(2−βγ)/p∈(1/p,1). In particular this is a functional stable limit in the full literal BGT §4.5 source intermediate geometric range and more general ratio extension. No claim of full continuous self-similarity, long-memory exponent, critical/large branching limit here. The source's equilibrium finite variance conjecture is separate, answered in an earlier companion.

## 2. Hierarchical spectrum and scale estimates

Let P_j average over the ball of radius j, of size M^j. Orthogonal difference projections P_j−P_(j+1) resolve the identity on ℓ² (P_j→0 strongly). Sphere-j jump operator =(M P_j−P_(j−1))/(M−1); checking on these differences gives eigenvalues −λ_j for the continuous-time generator. Thus p_t(0)=Σ_(j≥0)w_j e^(−λ_j t), and at any x of distance k≥1,
 p_t(x)=Σ_(j≥k)w_j e^(−λ_j t)−M^(−k)e^(−λ_(k−1)t).              (2)
The kernel is nonnegative, and ≤p_t(0) by symmetric semigroup Cauchy–Schwarz; also ≤C M^(−k) by (2) for k≥1. Transience follows by summing Σw_j/λ_j: λ_(j+1)/λ_j→a (geometric tail comparison, r_(j+1)/r_j→a, fixed finite prefactor), Ma>1 by ν>1. Set p(t)=p_t(0).

Choose a_-<a<a_+ sufficiently close with
 ν_- = log M/log(1/a_-)>1/β and ν_+=log M/log(1/a_+)<p/β.
For large j, λ_j ratio between a_- and a_+. Finite early indices can be absorbed into constants. For t≥t0, n(t) as above, p(t)≤ C M^(−n(t)) (j≥n geometric tail, j<n double-exponential suppression from λ_(n-d)/λ_n≥c a_+^(−d)). Also p(t)≥c M^(−n(t)) from j≥n+1, though only upper used here. θ_T≤1/a+o(1) and bounded above/below. From ratio inequalities and comparability tλ_n∼1, for t≤T, both ≥t0,
 M^(−n(t))/M^(−n(T))≤C (t/T)^(−ν_+);
 for t≥T≥t0, ratio ≤C (t/T)^(−ν_-).
Indeed if m=n(T)−n(t)≥0 (first case), λ_(n(T))/λ_(n(t))≤a_+^m and ≥approximately t/T up to constant, yielding M^m≤C(T/t)^ν_+. In second case λ_(n(t))/λ_(n(T))≥a_-^m and ≤C T/t, yielding M^−m≤C(t/T)^−ν_-. These estimates extend to t≥1 by adjusting constants. In particular M^n≤CT^ν_+, and M^n≥cT^ν_-.

Let φ≥0 supported in a fixed ball, and G_t φ=∫_0^t P_sφ ds (motion semigroup P_s here, distinct from the ball averages above). We use:
 (A) ||G_tφ||_p^p≤ C t^p M^(−βn(t)) for t≥1; ≤Ct^p for t≤1.
 (B) ∫_t^∞ p(v)^β dv≤C t M^(−βn(t)) for t≥1; ∫_0∞p(v)^βdv<∞.

Proof (A): for all k larger than support radius, each x in shell k has same distance to all support vertices. If k≥n then p_s(x−y)≤C M^−k for all s, so G_tφ≤ C t M^−k. For k<n, integrating positive part of (2) to infinity gives ≤C M^-k/λ_k (geometric ratio since Ma>1). Divide by t M^−n: ≤C(M a_+)^(n−k), using 1/(t λ_k)≤λ_n/λ_k≤C a_+^(n−k). For the bounded number of inner shells including k=0, G_∞φ uniformly bounded and exactly same scaled upper bound after enlarging constant (1/t≤λ_n≤C a_+^n). Shell size w0 M^k for k≥1, singleton k=0. Consequently after dividing sum by M^n (t M^-n)^p, positive l=k−n terms bounded by C M^(-βl), negative l=-d by C M^-d(M a_+)^(pd) = C(M^β a_+^p)^d, geometric ratio <1 by βν_+<p. Inner singleton included via same bound. Small t estimate is ℓ^p contraction and Minkowski. Proof (B) follows from p(v)≤C M^-n(v), relative t power upper with ν_->1/β, and bounded p≤1 at small times. Thus the strict inequalities on both sides of (1) are used separately.

For any fixed l and z≥0, (2) directly gives
 M^n p_(Tz)(x)→H_l(z) when |x|=n+l.
For z bounded this converges uniformly by dominated convergence of positive-index geometric tail and finite first term; at z=0 H_l=0. The negative term retained is essential, not replaced by diagonal kernel. Strict positivity for z>0 follows since Σ_(j≥l)w0 M^-j=M^-l and all exponents θ a^j<θ a^(l−1); so H_l(z)>0.

## 3. Canonical equilibrium exists with full mean, no variance assumption

For a single ancestor at x define v_t(x)=1−E_x exp(−N_t(f)), f≥0 finitely supported. Branching Markov property and exact pgf give
 v_t=P_t(1−e^−f)−(B/p)∫_0^t P_(t−s)(v_s^p)ds,
0≤v_t≤P_t(1−e^−f). This usual mild equation follows by conditioning on first event or generating semigroup; critical finite-mean branching has nonexplosive finite ancestor clouds (truncate offspring and bound mean, or dominate by finite-mean pure birth, whose expected finite-time count grows at most exponentially). Summing over spaces gives Σv_t nonnegative decreasing. Poisson initial Laplace exp(−mΣv_t) has a limit. Counts tight on finite sets by fixed mean m, so consistent finite-site limiting law μ_m exists on countable product. To ensure no intensity loss despite infinite variance, set f=ε 1_{x0}, q=1−e^-ε; then
 q≥Σv_t≥q−(B/p)q^p ∫_0∞ Σ_y p_s(y)^p ds ≥q−C q^p
because Σ p_s=1 and sup p_s=p(s), giving ∑p_s^p≤p(s)^β, integrable by (B). Thus limiting one-site Laplace has derivative −m at ε=0, proving exact intensity (nonnegative law, monotone derivative). 

For a fixed future time window [0,U], contributions to finite-test occupations from initial sites outside Λ have mean bounded by m Σ_(x outside Λ) G_U|φ|(x)→0 uniformly in past duration R and also in μ_m. Finite Λ counts converge in distribution, hence total variation on discrete finite coordinate product, and conditional descendant kernel is the same. Thus future occupations at any finite list of times converge in distribution from start at −R to those from μ_m. The same argument at a single final count with P_U|φ| proves stationarity, since Poisson duration R+U has same local limit. Occupation paths continuous as indefinite integrals of locally integrable counts with finite expected mass. This proves exactly the needed equilibrium start; no finite second moments or unverified stationary cluster representation used.

## 4. Laplace mild equation for positive multi-time tests

Fix a nonnegative finite-support-in-space, bounded, step-in-time test ψ(v,x) supported 0≤v≤S, e.g. Σ_i λ_i φ_i(x) 1_(0≤v≤t_i) with λ_i≥0, φ_i≥0. Define q_T(s,x)=F_T^-1 ψ(s/T,x), zero outside [0,TS]. Use backward ancestor time r≤TS. Let v_T(r,x)=1−E_(r,x) exp(−∫_r^(TS) N_s(q_T(s,·))ds). Define its linear majorant
 a_T(r,x)=∫_r^(TS) P_(s−r) q_T(s,·)(x) ds.
Then 0≤v≤a and exact backward mild equation
 a_T−v_T =∫_r^(TS) P_(s−r)[q_T(s) v_T(s)+(B/p)v_T(s)^p]ds.       (3)
This uses the source offspring pgf and standard additive branching Laplace equation (derive by first branching and first step over dt, then Duhamel). For each finite r the finite support/time and bounded q justify all sums by mass conservation and finite first moment; p-power terms integrable as shown below.

If start from Poisson at −R, log Laplace of the centered occupation linear combination is exactly
 m∫_(-R)^(TS) [Σ_x q_T(r,x)v_T(r,x)+(B/p)Σ_x v_T(r,x)^p]dr.     (4)
Indeed total mean is m∫∑q_T, and initial Laplace is exp(−m∑v_T(−R)). Sum (3) at −R and use ∑P h=∑h. For fresh start R=0. For equilibrium let R→∞ at fixed T; by Section 3 occupations converge in distribution, but the Laplace is of centered positive occupation, bounded above by exp(finite deterministic mean) for fixed T, so converges without UI problems. The right side increases to its full past integral by positivity, finite by next estimates.

## 5. Linear p-power scaling, remote past and nonlinear control

Write A_T=T M^(−n)/F_T. Then T M^n A_T^p=1 exactly.

First bound integrated linear p-power. For r∈[0,TS], a_T≤F^-1 G_(TS)|ψ|_max pointwise and (A) at scale ST gives ∫∑a^p ≤C. For r<0, use a_T(r)≤F^-1 P_(-r)G_(TS)|ψ|_max. If -r≤T max(1,S), use contraction and (A). For -r≥UT, U≥max(1,S), use ℓ¹ mass ≤C T/F and sup ≤C (T/F) p(-r); hence
 ∫_(-∞)^(-UT) Σ a_T(r,x)^p dr ≤C (T/F)^p ∫_(UT)^∞ p(v)^βdv
 ≤ C U^(1−βν_-).                                                 (5)
Here (B) and relative scale bounds give the inequality uniformly for large T, since (T/F)^p T M^-βn=1. This proves total O(1), and far past uniformly negligible as U→∞.

For r=Tu with u in [-U,S], x in shell n+l, fixed l, all support sites have same distance for large T, so
 a_T(Tu,x)/A_T→ g_ψ(u,l):=∫_(max(u,0))^S H_l(v−u) [Σ_x ψ(v,x)]dv.  (6)
Uniform boundedness and pointwise convergence for fixed l from (2). For every shell the upper envelope used in (A) remains valid at time (S+U)T, with constants depending only S,U: l≥0 ≤C M^-l, l<0 ≤C(Ma_+)^-l. Thus weighted p-th powers are dominated by summable geometric tails as in (A). Since shell count w0 M^(n+l), singleton negligible by the negative-l bound, time change and T M^n A_T^p=1 give
 ∫ Σ a_T^p → w0 Σ_l M^l ∫ g_ψ(u,l)^p du                         (7)
with u over [0,S] fresh or R equilibrium. For equilibrium send U→∞ using (5), which also bounds corresponding stable-kernel tail via Fatou. In particular g_t∈L^p(κ). The independent motion product term satisfies
 ∫Σ q_T v_T≤∫Σ q_T a_T≤C T/F_T²→0                             (8)
by transience and F_T≥c T^H_-, H_-=(p+1−βν_+)/p>1/p>1/2. q supported [0,TS], so (8) includes full past unchanged.

It remains to replace a_T^p by v_T^p. We use a shell-local error estimate, avoiding a crude global bound that would fail persistence. Fix l, U. For x at distance k=n+l and r∈[-UT,ST], split the convolution in (3) according to |x−y|<k or ≥k. In first region |y|=k ultrametrically, hence q_T(s,y)=0 for large T and a_T(s,y)≤C_(l,U,S) A_T for every s∈[r,TS], by shell bounds. Its integral ≤C T A_T^p using Markov total mass≤1. In the second region transition kernel p_(s-r)(x−y)≤C M^-k for every s-r≥0 by (2), including zero time. Integrated forcing over all r,s,x is O(1) by (5), (7) bound and (8). Thus
 0≤a_T−v_T≤C(T A_T^p+M^-k).
Divide by A_T:
 T A_T^(p−1)=(T M^-βn)^(1/p)→0,
 M^-k/A_T=M^-l F_T/T = M^-l(T M^-βn)^(1/p)→0.
The limit uses βν_->1. Constants may depend on fixed l,U,S, which suffices. This is the decisive persistence condition: near-shell nonlinear self-interaction and far-shell total forcing both negligible at macroscopic shell scale. Since 0≤v≤a, the same summable shell dominators and remote-past cutoff apply. Consequently ∫Σ v_T^p has precisely the limit (7). Equations (4), (8) therefore give the centered joint Laplace limit for every nonnegative multi-time test, with exponent (mB/p)w0∑ M^l∫g_ψ^p, exactly the stable integral specified in Section 1.

## 6. Uniform fractional moments and functional convergence

We do not infer tightness from Laplace f.d.d. alone. Fix φ≥0 finite support and centered normalized increment X=X_T(t,φ)−X_T(s,φ), δ=t−s∈(0,1], d=δT. The norm of the linear occupation response to interval [Ts,Tt] with unit coefficient is bounded by:
 ∫_(−∞)^(Tt) Σ a_T(r)^p dr ≤ C F_T^-p d^(p+1) M^-βn(d) if d≥1;
 ≤ C F_T^-p d^p if d<1.                                          (9)
Indeed inside the interval and up to d time preceding its start, contraction and (A) give C d||G_d φ||_p^p/F^p; further preceding time v≥d use ||P_v G_dφ||_p^p≤C d^p p(v)^β and (B). For d<1, use the bounded ∫_0∞p(v)^β and ||G_dφ||_p^p≤Cd^p. This bound with full past covers both initial laws. Relative n(d) estimate for d≥1 makes RHS≤C δ^(p+1−βν_+)=C δ^(pH_-). For d<1, F^p≥c T^(pH_-) and p>pH_-, hence F^-p d^p≤C δ^(pH_-), using δT<1.

Likewise product term ∫Σ q_T a_T≤C F^-2 d min(d,1): q only inside interval, G_dφ bounded by min(Cd,C) via transience. If d≥1, F²≥c T^(2H_-), δ≥1/T gives F^-2 d≤C δ^(2H_-). If d<1, F^-2 d²≤ C δ^(2H_-) since δT<1 and H_-<1. For a test multiplied by λ>0, linear a and q scale by λ, so (4), 0≤v≤a and (9) prove
 0≤log E exp(−λ X)≤C [λ^p δ^(pH_-)+λ² δ^(2H_-)]                  (10)
uniformly in T large for both initial laws and all λ>0. Centering is exact by intensity m, with E|X| finite.

Define h(z)=e^-z−1+z≥0. On |z|≥1 its minimum is a positive constant. Since EX=0, E h(λ X)=E exp(−λX)−1. In (10) choose λ=1/b for b≥δ^H_-, so exponent uniformly bounded and
 P(|X|≥b)≤C[(δ^H_-/b)^p+(δ^H_-/b)^2]≤C(δ^H_-/b)^p.
For b below this scale use probability≤1. Integration gives E|X|^q≤C_q δ^(qH_-) for every 0<q<p. Choose q with qH_->1 (possible by βν_+<p and H_->1/p). Kolmogorov tightness in C([0,S]) follows for φ≥0, and signed φ by positive/negative decomposition and joint coordinate tightness. Prelimit processes are continuous by integrated local counts; no hidden discontinuous-stable-process topology.

For f.d.d. uniqueness, restrict first to any finite list of nonnegative spatial tests and times, whose centered real vectors are tight by (9)–(10) or increment bounds starting at zero. For any weak subsequential limit, Laplace transforms at positive vectors λ converge to those of the proposed stable vector: uniform integrability follows from bounded Laplace at 2λ, established in Section 5 (or (10) applied to finite linear combination via (4)). Thus all positive-orthant Laplace transforms identify the finite law. Explicitly tilt both probability measures by exp(−Σ_i x_i), normalized by their common finite transform at (1,..,1); their tilted mgfs agree in an open neighborhood of zero since λ ranges over positive orthant, which uniquely determines measures, hence untilted measures agree. This avoids unjustified analytic continuation from a single Laplace direction. For arbitrary signed tests take joint f.d.d. of all positive/negative parts and linear combinations; equality of stable random measure representation proves required signed limits. Combined with C-tightness and f.d.d. uniqueness, convergence holds jointly in C for fixed finite test family; the stable process has continuous modification as the limit law there. Alternatively apply the stable integral fractional moments with same kernel bounds.

## 7. Oscillatory scaling, stationarity, exact source relation

From shell expression H_(l+1)(z)=M^-1 H_l(a z). Therefore
 g_(t/a)(u/a,l+1)=(aM)^-1 g_t(u,l).
Control measure transforms by M/a when u→u/a and l→l+1, so p-stable random measure scaling gives factor (M/a)^(1/p)/(aM)=a^(-H), H=(p+1−βν)/p, using M=a^-ν. Entire finite-dimensional process scales exactly on the geometric factor and therefore as continuous-path law. This is the oscillatory hierarchical counterpart of fractional stable occupation. Nondegeneracy at t>0 follows from positive H_l(z) for z>0 and positive measure of u with u<t. In equilibrium the difference g_(t+h)(u,l)−g_h(u,l)=g_t(u−h,l) for h,t≥0, so constant Lebesgue control on all real u yields stationary increments. Fresh domain has no such unrestricted translation argument; no stationarity claim there.

For geometric r_j source parameter c/M=a, γ=log c/log(M/c)=ν−1. With source times T=a^-n' and λ_j=b a^j, choose n' directly and θ=b. Our normalization F^p=T^(p+1)M^-βn'=T^(p+1−βν)=T^(2−βγ), identical to Section 4.5. Using intrinsic n(T) shifts by a fixed integer and rescales constants and θ as explained in Section1. The exact shell kernel and stable integral provide the previously only preliminary process description; all finite supported signed tests and continuous-path convergence now proved in the strict intermediate range for fixed m, as well as asymptotically geometric ratios and canonical equilibrium. Does not claim large/critical infinite variance regimes, arbitrary offspring perturbed pgf, high-density necessary phase, or continuous self-similarity.

Two independent cold mathematical/source reviews passed. No external peer review or historical first claim.
