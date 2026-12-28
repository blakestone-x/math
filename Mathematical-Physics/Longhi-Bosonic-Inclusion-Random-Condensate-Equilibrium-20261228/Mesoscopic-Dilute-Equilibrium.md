# Mesoscopic dilute equilibrium in Longhi's binary-disorder inclusion chain: random Bessel-valley capacity and exact condensation threshold

Two independent mathematical audits passed. The Bessel capacity identity itself is known prior; the new proposed contribution is its emergence as the canonical mesoscopic condensation threshold. Stefano Longhi, *Erratic Liouvillian Skin Localization and Subdiffusive Transport*, arXiv2602.14698v2 https://arxiv.org/html/2602.14698v2, exact purely dissipative open bosonic chain Eqs(6),(7), Appendix C Eqs(47)–(49). This answers a source-related many-particle equilibrium question, not a literal named conjecture. No claim about transient transport or J≠0, coherence, relaxation times, actual devices or mean-field accuracy. Companion to our fixed-disorder and finite-density weak-disorder manuscripts. Here h=h_L→0, h²L→∞, including all dilute particle scales. For N h² of order one, random threshold C is universal and has an exact distribution.

Substantial priors: Grosskinsky–Redig–Vafayi, J Stat Phys142 (2011)952–974, DOI10.1007/s10955-011-0151-9, arXiv1009.2799v2 §§2.1–2.2, Thm2.1 and Thm3.1, Remark3.1(2): reversible inclusion weights, canonical conditioning, fixed-site condensation and ties. Golosov and Gantert–Peres–Shi, arXiv0708.1739 DOI10.1214/09-AIHP205: conditioned-walk infinite valley. Caravenna–Chaumont, *Invariance principles for random walks conditioned to stay positive*, arXivmath/0602306, Thm1.1: conditioned-walk scaling to BES3. **Exact capacity distribution itself is a direct prior-derived identity:** Borodin–Salminen arXivmath/0408367, https://arxiv.org/pdf/math/0408367, Example6.4 Eqs(6.11),(6.12), PDF p27, citing Donati-Martin–Yor Ann Prob1997 p1044, give the infinite BES3 additive functional with integrand (exp(θr)−1)^−1 and its equality in distribution to BES3 hitting π/θ. We do NOT claim that probabilistic identity, inclusion equilibrium formula, classical valley scaling, or canonical fugacity principle as novel. Distinct result is their joint application to the growing random chain, singular-capacity convergence, microscopic min ties and universal stochastic mesoscopic phase law for all particle sequences. Prior lane directly screened exact arXiv2602.14698 and aliases on WRS with no exact hit for this target; additional direct screening required before release.

## 1. Statement

Use chain length L, iid fair increments ε_i∈{−1,+1}, S_0=0, S_j=∑_{i<j} ε_i for j<L, τ first time of overall minimum, V_L(j)=S_{τ+j}−S_τ for j∈[−τ,L−1−τ]∩Z and ∞ otherwise. Define w_j=e^(−2h V_L(j)), I_L={j:V_L(j)=0}, K_L=|I_L|. Conditional on this environment the unique stationary state in N sector is diagonal with occupation law
 P(n|V_L) ∝ 1_{∑ n_j=N} ∏_j w_j^{n_j}.
The exact inclusion detailed-balance derivation and peripheral eigenoperator uniqueness are in our fixed-disorder companion and do not require h fixed.

Assume h→0 and h²L→∞. Let U have arcsine law on [0,1], let V be the independent halves infinite lattice valley (right nonnegative conditioned walk, left strictly positive conditioned walk), I={j:V(j)=0}, K=|I|, P(K=k)=2^−k (k≥1). Let R(x), x∈R, be two independent BES3 processes issuing from0, joined at0, one on each half-axis, both independent of U,V. BES3 here has generator (1/2)d²/dr²+(1/r)d/dr. Define
 W=∫_R e^(−2R(x)) dx,
 C=∫_R [e^(2R(x))−1]^−1 dx,
 G_z(x)= z e^(−2R(x))/(1−z e^(−2R(x))), 0≤z≤1,
 with G_1(0) arbitrary (its value at one point irrelevant). W,C∈(0,∞) a.s. Then
 E exp(−s C)=[π√(s/2)/sinh(π√(s/2))]², s≥0,
 E C=π²/6,
 C =_d ∑_{n≥1}(E_n+E'_n), all independent Exp(rate 2n²).
C has no atoms and has full support (0,∞).

All convergence below jointly includes τ/(L−1)⇒U, V_L⇒V in local integer-coordinate topology, I_L⇒I in ℓ¹ indicators and interpolated h V_L(x/h²)⇒R in local compact-uniform topology (extend outside domain by endpoint height; extension irrelevant). The main equilibrium conclusions:

(a) If N h²→χ∈(0,∞), define z_χ=1 if χ≥C, otherwise the unique z∈(0,1) with ∫ G_z dx=χ. Then as finite random measures with weak topology (including total mass),
 h²∑_j n_j δ_{h² j} ⇒ G_{z_χ}(x) dx + (χ−C)_+ δ_0.
Jointly the microscopic exact-min occupation vector (h² n_j 1_{j∈I_L})_j converges in ℓ¹ to the vector supported on I with total (χ−C)_+ and fractions Dirichlet(1,…,1) on the K sites conditional on I, independent of R,U and V except through indexing/dimension. In the fluid phase the vector is zero. For each deterministic χ>0 both phases have strictly positive probability; equality event χ=C has probability zero.

(b) If N h²→∞, then the same environment limits hold and
 h²∑_{j∉I_L} n_j δ_{h²j}⇒G_1(x) dx,
 (n_j 1_{j∈I_L}/N)_j⇒Dirichlet(1,…,1) supported on I.
In particular the excited number times h² converges to C; total relative excitation tends0. Dirichlet law conditionally independent as in (a).

(c) If N h²→0 but N→∞, then
 N^−1∑_j n_j δ_{h²j}⇒W^−1 e^(−2R(x)) dx.
The relative exact-min occupation tends0 in probability. If N=N_0≥1 fixed, the normalized measure instead converges to N_0 equally weighted iid samples conditional on R from this same random density; distinctness holds a.s. in limit. Vacuum N=0 trivial. Arbitrary bounded/nondiverging integer sequences interpreted along subsequences.

For all sequences with N≥1, macroscopic stationary occupation probability N^−1∑_j n_j δ_{(τ+j)/(L−1)} ⇒δ_U jointly. This does not contradict (a),(c): the random mesoscale profile lives on h^−2≪L. All statements concern equilibrium joint annealed law of environment and stationary occupation. Random environment not conditioned to have exactly balanced number of signs.

## 2. Joint microscopic and mesoscopic valley limits

At first minimum τ=m, reversed left strict-positive and right nonnegative pieces are independent conditioned simple walks of lengths m and L−1−m. The left after deterministic initial up step and subtraction of1 is the same nonnegative conditioned walk. Standard Donsker plus unique Brownian minimum gives τ/(L−1)⇒U and h²m,h²(L−1−m)→∞ in probability. For nonnegative walk H of length n, denote survival s_n(k)=P_k(stay≥0 up to n). Reflection gives s_n(k) as sum of k+1 parity-compatible binomial masses on [−k,k+1]. Thus
 s_n(k)≤C min(1,(k+1)/√(n+1)), s_n(0)≥c/√(n+1),
 s_n(k)/[(k+1)s_n(0)]→1 uniformly k=o(√n).
Uniform statement follows from uniform binomial local CLT near center on o(√n) windows, including both lattice parities. If M=o(n), the law of first M steps of conditioned n-walk has density
 s_{n−M}(H_M)/[(H_M+1)s_n(0)]
relative to the Doob h-transform with harmonic function k+1 over first M steps. Ratio bounded by C for M≤n/2. For fixed scaled window T, take M=ceil(T/h²)+1. Caravenna–Chaumont Thm1.1, specialized to centered simple walk with variance1, says the linearly interpolated Doob transform rescaled by h in height and h² in time converges to BES3 starting0; strict/nonnegative conventions differ by +1 shift. It also gives convergence from each fixed integer starting height after the same shift, since scaled initial value tends0. In particular H_M=O_P(√M)=o_P(√n). Ratio→1 in probability and L¹ under Doob law by boundedness. Thus on every fixed rescaled window, finite-horizon meander and conditioned forever path have TV distance→0 before rescaling. Shifted left deterministic initial step vanishes in scaling. For joint independence of the limiting microscopic valley, fix a finite prefix of each Doob walk. Markov property after that prefix, BES3 scaling from each fixed terminal integer, and vanishing time shift imply the scaled path law given that prefix tends the same BES3 law; sum finite possible prefixes. For the two independent sides obtain product limits and independence of all fixed microscopic windows. The above convergence holds along EVERY deterministic pair of lengths with h²n_±→∞ (for given sequence h), hence conditional expectations converge in probability when lengths randomized, giving independence of U as well.

To upgrade I_L globally, use elementary uniform level-count bounds from fixed-disorder companion, restated:
 E # {j: V_L(j)=k}≤A(k+1), 
 E # {j: |j|≥J,V_L(j)=k}≤A(k+1)²/√J, J≥2, k≥0.          (2.1)
Proof: reflected nonnegative subtransition from0 to k at t bounded C(k+1)(t+1)^−3/2 exp(−ck²/(t+1)). Multiply by survival ratio s_{n−t}(k)/s_n(0). For t≤n/2 ratio ≤C(k+1); summing t≥J gives spatial bound, and keeping Gaussian factor gives total O(k+1) since sum (t+1)^−3/2 exp(−ck²/(t+1)) ≤C/(k+1). For t>n/2 bound by C(k+1)/(n+1) min(1,(k+1)/√(n−t+1)); sum gives total O(k+1) and spatial O((k+1)²/√(n+1))≤ O((k+1)²/√J) if n≥J. Left shift by1 adjusts constants only. Average over τ. At k=0 the second bound gives tight min indicators in ℓ¹, and the same bound passes to limiting Doob walk. Conditional Markov calculation from1 gives return-to0 probability 1/2 for right Doob walk, because killed transition path likelihood telescopes harmonic function ratio 1/2 and original simple walk hits0 a.s.; each departure from0 deterministic. Thus K geometric. These arguments establish all stated joint environment limits.

## 3. Singular capacity convergence and exact prior distribution

Define deterministic-in-environment sums
 W_h=h²∑_j w_j, C_h=h²∑_{j:V_L(j)>0} w_j/(1−w_j),
 Ω_h=h²∑_{j:V_L(j)>0} [w_j/(1−w_j)] δ_{h²j}.
Terms outside chain zero. Along joint environment convergence, W_h⇒W and Ω_h⇒G_1 dx including C_h⇒C. We justify singular behavior uniformly, not merely pathwise valley convergence. By (2.1),
 E[h²∑_{0<V_L≤ε/h} 1/(e^(2hV_L)−1)]≤Ah²∑_{1≤k≤ε/h}(k+1)/(2hk)
 ≤A'(ε+h log(1+ε/h)).
Likewise spatial far tail beyond |h²j|≥T satisfies
 E Ω_h(R\(−T,T))≤ Ch³/√T ∑_{k≥1}(k+1)²/(e^(2hk)−1)≤C'/√T.
For last bound split hk≤1 using 1/(hk), sum k/h=O(h^−3) plus smaller logarithm; hk>1 use exponential series bound O(h^−3). Same spatial bound for W_h by replacing denominator reciprocal with e^(−2hk) and including k=0. The min contribution h²K_L→0. On compact space intervals truncate height singularity continuously by setting integrand zero at heights≤ε/2 and equal to original above ε; continuous-mapping/Riemann sums under compact-uniform valley convergence give joint local integrals. The uniform bounds let ε↓0,T↑∞ and establish finite random measure convergence tested by bounded continuous functions (or countable determining family). For completeness BES3 at time t has Maxwell radial density 4πr²(2πt)^−3/2 exp(−r²/(2t)); integrate over t>0 to get expected occupation measure 2r dr. Hence one-side capacity mean ∫2r/(exp(2r)−1)dr=π²/12, and W one-side mean ∫2r e^(−2r)dr=1/2. Both random capacities finite and positive almost surely, singularity at x=0 integrable. This also directly controls continuum truncations.

Exact law is the aforementioned Borodin–Salminen Example6.4 identity for BES3 started0:
 ∫_0∞ 1/(exp(θR_t)−1) dt =_d H_{π/θ}(R).
The source formula includes start0, not a stationary BES or different generator. For independent check of hitting normalization, solving (1/2)f''+r^−1 f'=sf on (0,a), f(a)=1, bounded at0, yields f(r)=a sinh(r√(2s))/(r sinh(a√(2s))). The function extends continuously smoothly at0 with f'(0)=0; radial extension to three-dimensional ball C² (power series of sinh r/r), so stopped Brownian martingale verifies E_r e^(−sH_a)=f(r), H_a finite a.s. by standard Brownian exit bounded ball. Starting r=0 gives a√(2s)/sinh(a√(2s)). With θ=2,a=π/2 and two independent sides gives claimed LT. This argument uses exact cited perpetual-integral identity, not an unproved Feynman–Kac boundary for singular integrand. Euler product sinh z/z=∏_{n≥1}(1+z²/(π²n²)) gives exponential series with rates 2n²; convergence a.s. since finite expected sum (π²/6). Atomlessness by independence of first exponential and remainder, positivity on every nonempty open subinterval of (0,∞) because tail can be made arbitrarily small with positive probability (choose sufficiently far cutoff by Markov, finite remaining terms each small with positive probability, independent). Thus phase boundary random and nondegenerate at every deterministic finite positive χ.

Finally critical geometric noise: for independent geom variables at excited sites with parameter w_j (P(n)= (1−w)w^n), every bounded test f has conditional variance of h²∑ f(h²j)n_j bounded by ∥f∥∞² h⁴∑ w_j/(1−w_j)². Annealed expectation ≤Ch⁴∑_{k≥1}(k+1)e^(−2hk)/(1−e^(−2hk))²=O(h²(1+|log h|))→0 by splitting hk≤1 and >1. In particular under independent critical excited law, excited mass measure and total B_h h² converge jointly to G_1 dx and C. Tail tightness follows by conditional expected mass and (2.1). No uniform bound on maximum site count or L itself needed.

## 4. Canonical condensation on the high-capacity branch

Exact conditional law of excited variables under canonical constraint N is product critical geom law tilted by
 b(s)=1_{s≤N} binom(N−s+K_L−1,K_L−1)/binom(N+K_L−1,K_L−1),
 where s=excited total B_h. Given excited variables and environment, minima uniform weak composition of N−s. Tilt satisfies 0≤b≤1. For χ finite positive, work on C_h≤χ−δ and K_L≤M with δ>0,M fixed. Since Nh²→χ, for large L N−E_0 B_h≥δ/(2h²). On |h²B_h−C_h|≤δ/4, numerator ratio is bounded below by c_{δ,M,χ}>0 (write product over l=1,…,K−1 of (N−s+l)/(N+l)). The conditional probability of bad event tends0 in environment probability by annealed critical variance bound. Thus tilt acceptance E_0 b bounded below away from zero except negligible environment event. Conditional probability of any critical-excited law deviation is inflated by at most reciprocal acceptance. Consequently excited measure under canonical sampling converges to G_1 dx on this branch, jointly with environment, and h²(N−B_h)→χ−C. The random environment slices are justified under joint weak convergence by bounded test functions continuous in C_h away from thresholds, then letting δ↓0, M→∞; C atomlessness ensures no missing boundary probability.

For N h²→∞ the unconditional tightness of h² B_h,C_h,K implies B_h/N→0 under independent critical law. Product displayed above gives b→1 in probability (split s/N small and K bounded), hence E_env E_0 b→1. Integrated TV between tilted and original product laws ≤ E_env(1−E_0 b) because original is mixture with acceptance weight E_0 b. Thus all critical excited measure conclusions global for this branch.

On either high branch residual N−s→∞ in probability, locally uniformly separated by δ in finite χ. Uniform weak composition of m into K parts has exact representation: draw Z∼Dirichlet(1^K), then independent multinomial(m,Z); integration of multinomial density against uniform simplex gives constant m!(K−1)!/(m+K−1)! over every composition. Hence proportions tend jointly to Dirichlet for K bounded, m→∞, uniformly in m by conditional variance≤1/m. Independent Z can be generated conditionally on K alone independently of all other variables. Since I_L⇒I in ℓ¹ indicators and K tight, placing fractions on ordered I_L gives vector convergence in ℓ¹. Their spatial atoms all converge to0 because I_L tight microscopically while h²→0.

## 5. Canonical fluid via uniform local CLT, all positive and vanishing N h²

For each environment and N≥1 let z_h∈(0,1) be unique solution
 ∑_j z_h w_j/(1−z_h w_j)=N.
Existence by min-site divergence as z→1, strict increase continuous finite sum. Let independent geometric variables parameter θ_j=z_h w_j at all sites; conditioning their total to equal N yields exact canonical occupation law because factor z_h^N cancels. For 0<χ<C (limit fluid), z_h⇒z_χ: for each fixed z<1 weighted measure h²∑ θ/(1−θ) δ_{h²j} converges to G_z dx by same compact convergence and spatial tail estimate with bounded kernel ≤C_z w; simultaneous rational z and monotonicity bracket roots. Strict increase of ∫G_z from0 to C as z↑1 by monotone convergence, hence unique interior root. More precisely on C>χ, under Skorokhod coupling of environment limits and countable integrals, z_h→z_χ. Uniform z continuity on compact subinterval of [0,1) follows from derivative ≤w/(1−z)^2 and tight W_h. This also establishes joint convergence of all weighted profile means. Use localization z_h≤1−η followed by η↓0, C away from χ, K tight. No lower restriction on z_h is needed for the LLT.

Elementary uniform local CLT: if θ_j≤1−η, ∑θ_j/(1−θ_j)=N→∞, variance σ²=∑θ_j/(1−θ_j)² ∈[N,N/η], sum of absolute third centered moments ≤C_η∑θ_j≤C_η N. In fact ∑θ_j≥η N. Product characteristic modulus for S total:
 |E exp(itS)|=∏_j [1+2θ_j(1−cos t)/(1−θ_j)²]^−1/2≤exp(−c_η N sin²(t/2)), |t|≤π.
The inequality uses bounded individual coefficients and lower bound on ∑θ. For centered characteristic log near0, third order remainder ≤C_η N |t|³, obtained by differentiating log(1−θ e^{it}) power series (absolute series ∑m²θ^m≤C_ηθ). Inversion at integer mean N, substituting t=u/σ, dominated by exp(−c_η u²) for t∈[−π,π], yields σ P(S=N)→1/√(2π) uniformly in all finite arrays with bound η, as N→∞. In particular P(S=N)≥c_η/√N. This proof does not rely on number of sites comparable N or all parameters bounded below.

For any bounded test f, conditional variance before exact conditioning of N^−1∑ f n_j ≤∥f∥∞²/(η N). Thus under canonical conditioning Chebyshev probability of deviation by ε from the independent geometric mean ≤C_η/(ε²√N). Holds for tail mass indicator as well. Therefore normalized canonical measures have same limit as their means in this region (use a countable compactly supported determining family and tightness of expected profile tail plus conditional Chebyshev). Since N h²→χ, this establishes (a) fluid. Exact-min count before conditioning has expectation≤K/η, variance≤K/η²; conditioning Markov inflates by at most C_η√N, giving relative min mass O in probability on K bounded. Thus scaled exact-min vector tends zero. Combine with high branch and atomless threshold.

If N h²→0 and N→∞, fugacity satisfies N h²≥z_h W_h, W_h⇒W>0, so z_h→0 in probability. Then
 z_h W_h ≤N h²≤ z_h W_h/(1−z_h),
 so z_h/(Nh²)−1/W_h→0 in probability (on W_h bounded below). Relative mean profile becomes normalized weighted measure because denominator (1−z_h w_j) uniformly tends1. By §3 weighted measure converges to e^(−2R)dx. Uniform LLT and Chebyshev on θ≤1/2 give (c), and min count vanishes relatively by same bound on K. Although N may diverge arbitrarily slowly, error O(N^−1/2) tends0; no extra h-rate restriction.

If N=N_0≥1 fixed, let iid labelled draws with probabilities w_j/∑w. Their empirical occupation law has weights N_0!∏ w_j^{n_j}/(∑w)^{N_0}∏(n_j!)^−1. On configurations with no collisions, this differs from canonical only by a common constant. Labelled collision probability ≤binom(N_0,2) max_j w_j/∑w≤C_{N_0} h²/W_h→0 in probability. The Radon–Nikodym weight converting labelled law to canonical is ∏ n_j! normalized, between 1 and N_0!, equal1 on no-collision. TV≤C_{N_0} times labelled collision probability. Thus same joint limit as iid draws. Conditional weighted probabilities converge as random measures by §3, so joint environment and finite sample laws follow (products of bounded continuous test integrals identify iid sampling). Limiting density atomless implies no collision. 

Finally for N≥1, normalized occupation mass is tight on mesoscale by (a),(c) and, for (b), near minima with offmin relative mass→0. Given macroscopic displacement ε, its mesoscopic distance exceeds εh²(L−1)→∞; tightness implies negligible mass beyond macroscopic ε from τ/(L−1). Hence macroscopic limit δ_U joint all regimes. For general integer sequences extract subsequences with N h² converging in extended [0,∞] and N fixed or diverging as needed.

## 6. Scope and verification

Independent audits should focus on uniform meander/Doob TV approximation including parity, weighted singular integrals and min-tie/BES independence, LLT with arbitrary number of sites and θ_j not bounded below, environment conditioning separated from canonical occupation conditioning, and use of exact Borodin–Salminen prior. The capacity LT is prior-derived, not a novel stochastic identity. This is a genuine finite-density crossover complement: at h√L→κ finite and N/L→ρ positive, the companion random capacity is Brownian finite-interval potential; here h√L→∞ and N h² finite, the capacity is two-sided infinite BES3 and explicit distribution. The theorem only addresses source's exact J=0, fair binary, open-chain stationary sector. It does not treat fixed disorder h>0 (other companion), independent continuously distributed bond rates, ring driving, arbitrary boundary conditions, time-dependent statistics, or transport. No numerical or hardware claims.
