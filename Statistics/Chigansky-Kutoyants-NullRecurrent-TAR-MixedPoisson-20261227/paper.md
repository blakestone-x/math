# A null-recurrent threshold autoregression: exact mixed-Poisson likelihood and Bayes-estimator limit with infinite limiting risk

Internally audited manuscript, December 27, 2026. Two independent mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); priority provisional. Restricted source model; no external acceptance.

## 1. Primary source and theorem

P. Chigansky and Yu. A. Kutoyants, *Estimation in threshold autoregressive models with correlated innovations*, arXiv:1108.1536v4, https://arxiv.org/pdf/1108.1536, p1 Eq.(1.1) elementary TAR model and p4 Remark1.2 explicitly identifies the null-recurrent threshold-likelihood and estimator problem even for independent innovations. Source positive-recurrent Theorem1.3 gives a compound Poisson Bayes limit under ergodicity; that law and ordinary change-point mechanism are prior. We resolve a specific null-recurrent subfamily with independent standard Gaussian innovations and known coefficients rho+=1, rho−=0. No claim for arbitrary |rho−|<1, negative unit roots, correlated innovations, zero threshold or full source model.

Let a compact parameter interval Θ=[l,r] avoid zero (l<r and either 0<l or r<0). Fix true θ in its interior. Observe X_0~N(0,1) and X_1,...,X_n with

X_{i+1}=X_i 1_{X_i>=θ}+ε_{i+1},

where ε_i iid standard normals, independent of X_0. Write L_n(θ') likelihood under candidate threshold θ' and Z_n(u)=L_n(θ+u/sqrt n)/L_n(θ). Prior density π continuous and strictly positive on Θ. Define quadratic-loss Bayes estimator theta_tilde_n via normalized posterior mean on Θ. 

**Theorem.** There are finite explicit positive constants c_θ and g_θ, defined below using one regenerative cycle, such that the log-likelihood field on bounded intervals of u converges in the usual step-function Skorokhod sense (or equivalently through its finite marked jumps) to a two-sided compound Poisson field conditional on an independent random intensity Λ=g_θ R, where

R has law sqrt(2)/(c_θ sqrt(pi)) |N(0,1)|.

On each half-axis let jumps have Poisson location process of rate Λ and iid jump marks law N(−θ²/2,θ²), the two halves independent conditional on R. Set log Z(0)=0, log Z(u) sum of marks at distance up to |u| on that side. Then

sqrt n (theta_tilde_n−θ) => U= [integral_R u Z(u)du]/[integral_R Z(u)du].

The integrals exist almost surely. In distribution U=V/Λ, where V is the analogous Bayes functional of a TWO-SIDED UNIT-rate compound Poisson field with these same marks, independent of R. Thus the scaling limit is not the ordinary deterministic-intensity stationary threshold law. In particular E|U|^s=infinity for every s≥1 and E|sqrt n(theta_tilde_n−θ)|^s→infinity (extended sense by Portmanteau). No moment convergence/rate of finite-n risk, nor any assertion about a zero-threshold case. Exact asymptotic distribution and consistency within this restricted source model.

Prior: Classical killed-walk survival (Kozlov) and ladder renewal theory; Boutaud–Maillard arXiv:1902.05330, Lemma2.3 Eqs.2.4–2.7 p6 explicitly states the needed asymptotic and uniform bound. Standard heavy-tailed renewal stable process theorem, elementary marked Poisson rare-events limit and likelihood exponential martingales are prior. Li et al., *Estimation in threshold autoregressive models with a stationary and a unit root regime*, J.Econometrics172(2013), DOI10.1016/j.jeconom.2011.12.006, concerns coefficients and essentially known threshold; distinct. Exact live repo queries 1108.1536 and null recurrent threshold autoregressive returned zero before investigation. Conventional exact source/follow-on searches found the source and adjacent coefficient work, not this actual restricted estimator theorem. Specialist priority unresolved.

## 2. Regeneration, cycle constants, and killed density

Each time a state below θ is followed by a new state equal to an independent standard normal. Define reset epochs T_0=0 and T_{k+1}=1+min{i>=T_k:X_i<θ}. At T_k the initial state A_k is an independent standard normal. If A_k<θ, the cycle consists of this single state; otherwise evolve by ordinary Gaussian random walk until its first exit below θ inclusive (the final below state belongs to cycle k, its following reset belongs to cycle k+1). The independent packages C_k consist of A_k and all innovations up to the first below state, not the innovation that produces A_{k+1}; they are iid. Cycle lengths τ_k=T_{k+1}−T_k depend only on C_k. The mark ε_{i+1} at the final below state is exactly A_{k+1}. Thus marked cycle records depend only on neighboring packages (1-dependence), while unmarked state records and lengths are independent. This distinction is essential.

Let φ standard normal density. On positive half-line relative to θ, write the killed kernel densities p_m^+(x,y), x,y>=0, of surviving all m steps and ending at y. Standard ladder renewal survival gives a positive continuous renewal function R_-(x) with R_-(x)<=C(1+x), and c_0>0 such that

P_x(τ^- > m)~ c_0 R_-(x)/sqrt m,  P_x(τ^->m)<=C(1+x)/sqrt(m+1),

for x>=0, where τ^- is first strict negative state. Exact inequalities and pointwise asymptotic are Boutaud–Maillard Lemma2.3 (continuity is not even needed in this usage). It follows by dominated convergence that

P(τ_k>n)~ c_θ/sqrt n,
c_θ=c_0 integral_{θ}^infty φ(a) R_-(a−θ) da∈(0,infty).      (1)

A useful density bound for all m>=1, x,y>=0 is

p_m^+(x,y)<= C (1+x)(1+y)/(m+1)^(3/2).                       (2)

For m≥3 split the killed semigroup into three pieces with lengths comparable to m. Bound middle density by free Gaussian density supremum C/sqrt m. Integral of first killed kernel is survival from x and of last (using symmetry of the killed Gaussian kernel) survival from y. Multiply the two preceding bounds. For m=1,2 the Gaussian density bound gives the claimed estimate after increasing C. Continuity up to x,y=0 for fixed m follows from Gaussian convolution (dominated integral or induction). This proves (2) from survival, no delicate near-boundary LLT needed.

Let g(x) be the expected occupation density of one cycle, counting all states including its terminal below state and its first reset. For x≥θ,

g_+(x)=φ(x)+integral_{θ}^infty φ(a) Σ_{m>=1} p_m^+(a−θ,x−θ) da.

It is continuous up to θ, positive, and ≤C(1+(x−θ)_+) by (2). For x<θ,

g_−(x)=φ(x)+integral_{θ}^infty g_+(y) φ(x−y)dy,

accounting for either initial below state or terminal exit from a positive state. At x→θ− the latter expression is continuous; at θ+ the same value holds by Chapman-Kolmogorov for g_+ (its one-step renewal equation). Therefore g continuous and positive on the whole real line, and g_θ=g(θ)∈(0,infty). These formulas define the exact constant; no normalization as stationary probability is attempted since cycle length has infinite mean.

We record useful uniform local estimates. Fix any compact real state interval K; all constants below depend on K,θ but not on subinterval B⊂K of length h≤1. For a deterministic initial state x>=θ, expected number of visits to B before termination inclusive, *excluding initial state*, is at most C h(1+x−θ). For visits above θ use (2) summed over m>=1; for terminal below state use the last Gaussian step from the positive killed kernels, including m=0 starting point whose transition density bounded, then summation with ∫_0^infty (1+y)φ(z−y−θ)dy uniformly bounded for z∈K. For x<θ there are no future visits within this cycle. Thus including the initial state, upper

1_B(x)+C h(1+(x−θ)_+).                                      (3)

For reset initialization standard normal this gives O(h). In addition expected number of visits to B at cycle time m≥1 from reset initialization is ≤C h(m+1)^(-3/2) for all large m: for positive states average (2) over initial; for the negative terminal state use preceding killed step and Gaussian exit as above. Hence expected count of B-visits occurring beyond time t is at most C h/sqrt(t+1).

Two distinct visits to B in one cycle have expected ordered-pair count O(h²) for reset initialization. Indeed condition on the earlier visit at state in K. If already below θ, no later visits; otherwise (3) excluding current gives O(h) uniformly, and multiply the expected earlier count O(h). Consequently P(at least two visits)≤C h², and expectation of extra visits beyond first is O(h²).

For later clock independence, for any fixed δ>0,
E[#visits B in cycle; τ>δ n] <= C_δ h/sqrt n.                 (4)
Split visit time at δn/2: late expected count bound just proved; early above-threshold visits with τ>δn require future survival at least δn/2−O(1) from bounded state, giving at most C/sqrt n times expected count O(h) by conditional Markov. Early terminal below visits incompatible with τ>δn. This is uniform even if B crosses θ.

Finally for every fixed b>0 (sufficient for tail bounds), if V_B=Σ_{i in one cycle}1_B(X_i)(1+|ε_{i+1}|), including reset mark when terminal, then

E exp(b V_B) <= 1+C_b h                                   (5)

for all sufficiently small h, uniformly B⊂K. Here are details to handle dependencies inside cycle. Put w(e)=exp(b(1+|e|))−1, nonnegative, all moments of w(G) times powers of G finite for standard normal G. Expand product ∏[1+1_B(X_i)w(ε_{i+1})] as sums of products over increasing selected observation indices. Starting from deterministic x, let Q_m(x) be expected sum over m selected indices within remaining cycle (Q_0=1). For m=1 the bound from (3) times E w(G) holds, because the next Gaussian innovation is independent of current state and survival through it. For m≥2 use the first selected state y∈B and condition on its following innovation e; if y below θ there is no later selection; otherwise next state y+e, possibly terminal. By induction suppose Q_{m-1}(x)≤C_1 (C_2 h)^(m−2)[1_B(x)+h(1+(x−θ)_+)]. Integrate w(e) against the normal law at current y∈K: the 1_B(y+e) term is ≤C h because w(e)φ(e) is bounded, and h-polynomial term ≤C h uniformly over y∈K by Gaussian integrability. Multiply by expected possible first selection states via (3). Increase C_2 to absorb constants, proving the same form for all m. Integrating initial reset distribution gives E Q_m(A)≤C_3 h(C_2 h)^(m−1). Summing m proves (5) for h≤1/(2C_2). Terminal mark belongs to next package but is independent of current through its state; no further selected point inside cycle, so induction unaffected. Across deterministic K_n cycles the V_B records are 1-dependent; splitting even and odd and applying Cauchy–Schwarz yields E exp(b Σ V_B)≤exp(C_b K_n h), using (5) for 2b.

## 3. Joint renewal clock and marked rare observations

Let a_n=sqrt n. Define the scaled partial cycle clock

A_n(s)=n^-1 Σ_{k=0}^{floor(a_n s)−1} τ_k, s≥0.

By iid lengths and (1), standard stable limit for positive iid sums yields J1 convergence on compact s intervals to stable(1/2) subordinator A with E e^(−λ A(s))=exp(−c_θ sqrt(pi) s sqrt λ). For clarity the constant follows from a_n [1−E exp(−λ τ/n)]→ c_θ sqrt(pi λ), by tail integration and regular variation. Standard independent positive-increment triangular array limit, equivalently Poisson large-jump convergence and small-jump expectation truncation O(sqrt δ), gives process-level J1. This clock is strictly increasing a.s., crosses level 1 in a jump strictly over 1, and inverse C=inf{s:A(s)>1} finite positive. These are ordinary properties of driftless stable subordinator; one may use its realization as Brownian first passage process A(s)=τ_B(c_θ sqrt(pi/2) s) in law, which yields C= sqrt(2)/(c_θ sqrt pi) max_{t≤1} B_t in law, hence the half-normal law in theorem. Stable subordinator crossing strictly is also seen from its continuous Lévy jump measure and standard no-creeping property; crucially no equality at level1.

Consider the point measure placing a point at (k/a_n, a_n(X_i−θ), ε_{i+1}) for every observation i in cycle k over all cycles. On compact cycle-time intervals and bounded location intervals (use vague topology in marks), these marked records converge jointly with A_n to a PPP of intensity
ds g_θ du φ(e) de,
independent of A. Proof follows and handles final reset marks explicitly.

First moments per-cycle exact by predictable innovations: for any bounded nonnegative measurable test f(u,e) supported in |u|≤K, expected sum f(a_n(X_i−θ),ε_{i+1}) within one complete cycle is
a_n^-1 integral_{−K}^K integral f(u,e) g(θ+u/a_n) φ(e) de du.
Continuity gives a_n times expectation→g_θ times the integral. Multiple hits in same cycle O(a_n^-2) from §2. Thus for a nonnegative compactly supported test f, the one-cycle Laplace defect E(1−e^(−Σ f)) equals expected sum [1−e^(−f)] plus O(a_n^-2), since error only multi-hit and bounded by number of ordered pairs. The defect is O(a_n^-1) uniformly on bounded location tests.

Dependence between nearby cycles arises solely from mark at final state. To rigorously derive joint independence, group cycles into independent-package blocks of B_n=floor(n^(1/8)) cycles, discarding ALL marked observations of the final cycle of each block (keep every cycle length). Then retained marked record and clock increments of distinct blocks are independent (because final mark in any earlier cycle uses only next package in same block). On bounded cycle-time horizon, expected number of discarded marks in bounded location window is O(1/B_n), so negligible. Within a block probability of multiple marked observations, or its expected ordered pair count, is O(B_n²/a_n²), since whether each cycle contains any points by their states depends only on its own package (independent across cycles) and within-cycle count second bound applies. Consequently its Laplace defect for all retained points equals the sum of individual point defects plus O(B_n²/a_n²). Across O(a_n/B_n) blocks this error tends to zero. Riemann sums give PPP Laplace functional for any continuous compactly supported cycle-time/location/mark test, uniform continuity in s.

Check mixed clock and mark defect within each block. For constant clock Laplace multiplier λ≥0 use 1−exp(−λ Σ τ/n)≤Σ_k(1−e^(−λτ_k/n)); mark defect bounded by sum of indicators of cycle visits (or expected count). For two different cycle indices k≠ell, τ_k and the event/count of B-visits in cycle ell are independent, even if the actual mark uses reset A_{ell+1}: the mark defect is bounded solely by state hit, which is determined by ell package. Thus expected product ≤C a_n^-2 for each such pair. For same cycle, for any δ>0,
E[(1−e^(−λτ/n)) #hits] ≤ λδ E #hits + E[#hits;τ>δ n]
≤ C λδ/a_n + C_δ/a_n²
by (4). Therefore uniform bounded-test mixed defect o(a_n^-1) per same-cycle pair (send n→infinity then δ→0); across blocks all same-index mixed contributions vanish. Different-index contributions total O(B_n/a_n) vanish. For multiple clock observation times, split into finitely many time intervals and discard the one straddling block per boundary, whose expected number of marks O(B_n/a_n) and whose scaled duration tends to zero in probability by the stable-tail bound (or its Laplace defect O(B_n/a_n)). Joint Laplace functional therefore factors in limit, and finite increment laws of clock agree with A. Marginal tightness: A_n is tight in J1 by iid stable limit; point measures tight in vague topology by uniform first moments of counts on rectangles. Product tightness then combined with these joint Laplace limits gives joint convergence to independent A and PPP. This proof uses only bounded mark tests; to restrict to all e on bounded location/time windows the mass beyond mark cutoff L is ≤C Gaussian tail uniformly in n by the exact first moments and Markov.

Let K_n=max{k:T_k≤n} be number of cycles started up to n minus the initial offset in indexing (if equality, irrelevant; number of fully completed cycles equals K_n). By inverse mapping at strictly crossing A, K_n/a_n⇒C jointly with the PPP. The crossing-cycle index K_n/a_n (unfinished cycle) tends to C; as PPP independent of A, no limiting mark at s=C almost surely. On compact location and marks, restriction to cycles before C is continuous because no atoms at boundary and finite number of marks there. Moreover the probability any bounded-location mark lies in unfinished cycle tends to zero, by joint convergence and absence of points in a shrinking neighborhood of C (first restrict C to fixed compact range, then use small neighborhood continuity). Thus the marked point process over actual observations i=0,...,n−1, including possibly incomplete last cycle, converges on bounded locations to the projection of PPP below random horizon C, conditionally PPP of intensity C g_θ du φ(e)de. No replacement of random clock by mean nor independence assumption on lengths and within-cycle marks.

## 4. Local likelihood and global tightness

For a candidate θ'>θ, exact log likelihood ratio is sum over X_i∈[θ,θ') of −X_i ε_{i+1}−X_i²/2. For θ'<θ it is sum over X_i∈[θ',θ) of X_i ε_{i+1}−X_i²/2. Equality conventions at observed states change at most endpoint inclusion, and all deterministic locations have zero probability; choose right-continuous representative if using J1, with no effect on posterior integrals. Under scaled locations u, each mark tends to ±θ e−θ²/2 uniformly for bounded u,e. Joint PPP convergence above gives log likelihood on compact u intervals via convergence of finitely many jump locations and sizes (no duplicate limiting locations, zero probability of prescribed endpoint), hence J1 after convention. Limit field is exactly claimed. The associated likelihood exp field converges locally through same finite-jump representation; its integrals against continuous bounded compactly supported functions converge jointly, because on bounded windows dominated by random finite max and step endpoints converge.

We now prove a global posterior tail estimate for the entire compact Θ, required for actual Bayes estimator, not only a local experiment. Use constants 0<c_x≤|x|≤C_x for all x∈Θ, as Θ avoids zero. Fix a>0 small and A>0 large. Let G_n={a sqrt n≤K_n≤A sqrt n}; probability tending to one as first small a and then large A since C positive finite. Integer rounding harmless; use floor(a sqrt n) completed cycles and ceil(A sqrt n)+1 total possible cycles on G_n.

For deterministic scaled grid integer k≥1 with θ+k/sqrt n∈Θ, band B_k=[θ,θ+k/sqrt n) has length k/sqrt n. Each of first floor(a sqrt n) cycle INITIAL independent Gaussian reset values lies in band with probability at least c k/sqrt n because φ has positive minimum on Θ. Initial states are actual observations before n on G_n. (If T_K=n for terminal start, first K cycles all observations before n.) Thus on G_n the total number N_n(B_k) has simultaneously a lower bound c' a k for every k≥M except with probability ≤Σ_{k≥M} e^(−c'' a k), by ordinary binomial Chernoff; no conditioning of binomial law on G_n, just containment of bad events. Likewise negative grid θ−k/sqrt n and band below. Constants uniform k up to end of parameter range.

For each such deterministic k, write log Z_n(k)=M_n−V_n/2, where M_n is signed sum of X_i ε_{i+1} over the band and V_n=sum X_i² over it. Chronological predictability and conditional Gaussian mgf give E exp(t M_n−t² V_n/2)=1 for any real fixed t (finite n, bounded coefficients). On event log Z_n(k)≥−V_n/4 (i.e. M_n≥V_n/4), with V_n≥v, the t=1/4 exponential is ≥exp(v/32). Hence probability ≤exp(−v/32). Combining preceding count lower and |x|≥c_x, except on probabilities summable in k, on G_n all signed grid points with |k|≥M satisfy log Z_n(k)≤−b_a |k| for some b_a>0.

To bridge a unit cell in u between k,k+1 (either side, ending at boundary if needed), difference from grid likelihood is a sum over observations X_i in a deterministic band B of width≤1/sqrt n, contained in Θ. Its absolute value uniformly for u in cell is at most C V_B^(total), where V_B^(total) counts 1+|ε| over actual observation times n. On G_n this is at most sum over first ceil(A sqrt n)+1 full cycles. By (5) and parity splitting as established there, its exponential moment for any fixed positive multiplier is bounded by a finite constant C_A uniformly in n and grid k. Thus probability its value exceeds b_a k/2 on G_n is at most C_A exp(−c b_a k), by ordinary Markov. Union over all grid cells from k≥M on both sides. Combining yields, on G_n outside an event of probability O_{a,A}(e^(−c_a M)),

log Z_n(u) ≤ −b_a |u|/4 for every |u|≥M+1 within the scaled parameter interval,

for all sufficiently large n. Endpoint cells are included by taking their grid point closer to zero, and Θ convex interval. Hence for m=0,1 (or any fixed polynomial weight)
lim_{M→∞} limsup_n P(integral_{|u|>M, θ+u/sqrt n∈Θ} (1+|u|)^m Z_n(u)du > ε)=0.
Indeed for any desired probability tolerance choose a,A to make complement of G_n small, then M large to dominate bad-event bound and deterministic tail of exp(−b_a |u|/4). No assertion of uniform expected tails as a→0.

## 5. Bayes limit and infinite limiting moments

Under true θ, rescaled posterior numerator/denominator have integration in u over scaled Θ, with continuous prior factor π(θ+u/sqrt n). On each compact u window, this factor converges uniformly to π(θ)>0; local likelihood integral convergence above gives numerator/denominator on compact. Global tail estimate and bounded π allow window→infinity in probability for m=0,1. Limit fields on each half are compound Poisson with mean log-jump −θ²/2<0; conditional on C>0, LLN gives log Z(u)/|u|→−C g_θ θ²/2 almost surely. Thus their full integrals are finite, denominator strictly positive (indeed Z(0)=1 and no jumps in a neighborhood of0 a.s.). Ratio convergence proves theorem. In particular sqrt n error tight and unscaled consistency. This argument is for fixed θ and does not claim uniformity over all Θ or risk efficiency.

Scaling conditional intensity to unit rate gives field law Z(u)=Z_*(Λ u) with Z_* independent unit rate field; then U=V/Λ by change of variables. We verify V nonzero with positive probability. Its numerator is I_+−I_−, two independent identically distributed nonnegative one-sided first-moment integrals of positive random functions. Each I_+ is nondegenerate: independent first jump waiting E_1~Exp(1), and after first jump mark J the remaining field reset to independent unit-rate process with integrals P_0,P_1>0 and finite. Then I_+=E_1²/2+e^J(E_1 P_0+P_1), strictly increasing continuous function of independent nondegenerate E_1 with other variables fixed. Thus I_+ atomless and in particular V≠0 almost surely, denominator finite positive. Since Λ is a positive constant times |Gaussian|, E Λ^(−s)=infinity for every s≥1. Independence yields E|V/Λ|^s=infinity. By applying bounded continuous truncations of |x|^s and weak convergence, liminf of rescaled estimator moments is infinity, proving the extended conclusion. Unlike positive-recurrent Bayes limit, no finite limiting quadratic risk coefficient at sqrt n scale.

Scope reminder: exact restricted known coefficients ρ+=1, ρ−=0, independent standard Gaussian innovations, θ nonzero interior compact interval on one side of zero. All results asymptotic in n, not generalized to unit-root both sides, other stable-side coefficients, zero θ (different smooth identification rate), or colored innovations. No novelty certification beyond exact provisional source/prior screening.
