# Critical Sinai half-line survival: exact logarithmic exponent process and two inequivalent temporal samplings

26 December 2026. Two independent cold internal mathematical and primary-source audits passed. Frozen exact audit source SHA256: f209b7322ccf029ed1ded146a3ea89a773a613b41079a4e11039a39bc06a5061. Priority remains provisional; no outside peer review or complete Lean proof claimed. Source: R. Juhász, *Distribution of dynamical quantities in the contact process, random walks, and quantum spin chains in random environments*, Phys. Rev. E 89 (2014), 032108, arXiv:1312.3771v2, §§VI and VIII, particularly Eq. (66). The source SDRG predicts an exponential law for the logarithmic quenched survival exponent at criticality; §VIII asks whether sampling at different times in a single environment gives the same distribution. The results below concern the critical, uniformly elliptic iid half-line walk. They do not cover arbitrary unbounded rates, biased Griffiths phases, or the contact process. Brownian drawdown and exponential shot-noise mechanisms are classical; the contribution asserted here is their rigorous survival transfer and the time-sampling distinction, not first discovery of the exponential prediction. Prior screen: exact source and author keywords, quenched Sinai survival, persistence and drawdown; related work includes Le Doussal–Monthus–Fisher's SDRG aging theory (cond-mat/9710270), rigorous Sinai barrier and persistence results (including Comets–Popov), Brownian extrema and the Komlós–Major–Tusnády strong approximation. No priority certification. Live repository source-ID search returned no files before and at freeze. Specialist archive coverage incomplete. Scope and priority require external review.

## 1. Theorem

Let iid pairs of right and left rates (p_i,q_i), i≥1, lie in [c,C]^2, 0<c<C<∞, and assume E log(q_i/p_i)=0 and Var(log(q_i/p_i))=σ²>0. Let X start from 1, jump right and left at these respective rates, and be killed at 0. Write S_ω(t)=P_1^ω(T_0>t), and for h>0 put D(h)=−log S_ω(exp h)/h.

Let Π be a marked Poisson process on R×(0,∞) of intensity ds e^{-v}dv. Set
Y_s=Σ_{(r,v)∈Π:r≤s} e^{r−s}v.
This stationary, ergodic, càdlàg process has Exp(1) marginals. Its transition over b≥0 is Y_{s+b}=e^{-b}Y_s+J_b, where J_b is independent of the past, zero with probability e^{-b}, otherwise Exp(1). In particular Cov(Y_s,Y_{s+b})=e^{-b}.

(a) For every finite collection of real s_i, as h→∞ the environment-distributed vector (D(h exp s_i)) converges in law and all joint nonnegative integer moments to (Y_{s_i}). Thus the actual quenched exponent has the source's Exp(1) law in the stated subclass.

(b) For almost every fixed environment, every fixed Δ>0 and s_0∈R, the empirical measures of D(exp(s_0+jΔ)), 1≤j≤N, converge weakly to Exp(1), and their positive integer moments converge to k!. The same is true for the continuous averages R^{-1}∫_0^R δ_{D(exp s)}ds. Here the discrete physical times are exp(exp(s_0+jΔ)); the almost-sure quantifier is for each fixed grid, not simultaneously all uncountably many grids.

(c) At ordinary geometric physical times exp(j), the empirical CDF at any z>0 converges in distribution instead to the nonconstant random quantity
F_z=∫_0^1 1{M(u)/u≤z}du,
where M(u)=Σ_{(r,v):exp r≤u}e^r v. Its expectation is 1−exp(−z), but its variance is strictly positive. The corresponding empirical mean converges in law and all positive integer moments to
Z=∫_0^1 M(u)/u du=Σ_{(r,v):r≤0}e^r v(−r).
Its Laplace transform is
E e^{-λZ}=exp[−∫_0^1 λu log(1/u)/(1+λu log(1/u)) du/u], λ≥0.
Its k-th cumulant is (k!)²/k^{k+1}; in particular EZ=1, Var Z=1/2. Moreover the geometric-time empirical means almost surely have liminf zero and limsup infinity. Thus a generic unspecified claim of equality of temporal and environment distributions is false; a double-logarithmic time sampling is ergodic, whereas ordinary geometric time has an intrinsically different empirical behavior.

## 2. Pathwise drawdown bounds from the discrete walk

Put V(0)=0 and V(k)=Σ_{i=1}^k log(q_i/p_i). Write d_a=inf{k≥0: max_{j≤k}V(j)−V(k)≥a}, and M_V(a)=max_{j≤d_a}V(j). The potential increments are centered, bounded by B, with variance σ². For every sufficiently large a, almost surely d_a≤a^4 (a harmless fixed multiplicative enlargement is allowed). Indeed for L=ceil(a²), every independent block of L increments has aggregate ≤−a with probability bounded below uniformly by the CLT, for a large. Such a block forces a drawdown by its end, independently of the starting potential and running maximum. Thus P(d_a>kL)≤(1−b)^k for a fixed b>0. Borel–Cantelli along integer a and monotonicity yield the assertion, with a constant if required. Consequently M_V(a)≤B d_a=O(a^4) pathwise uniformly.

There are also uniform exponential tails for M_V(a)/a. At a current running maximum, reaching a further a above that maximum before the first a-drawdown requires exit of the interval with endpoints ±a through the upper side. Optional stopping of the bounded-increment centered walk gives upper exit probability at most (a+B)/(2a+B), hence at most 3/4 for all sufficiently large a. (Exit time is a.s. finite by the positive-probability block argument; the stopped positions are bounded.) On success the new record overshoot is ≤B. Restart at these successive new levels. If there have been fewer than k successful stages, the ultimate maximum is <k(a+B)+a. The strong Markov property therefore gives constants b_1,b_2>0 with
P(M_V(a)>xa)≤b_1 exp(−b_2 x)
for x≥0, a sufficiently large.

The discrete harmonic scale formula, obtained by solving p_i(f(i+1)−f(i))=q_i(f(i)−f(i−1)), is
P_1^ω(T_N<T_0)=[Σ_{k=0}^{N−1} e^{V(k)}]^{-1}.
More generally, P_i(T_m<T_N)=[Σ_{k=i}^{N−1} e^{V(k)}]/[Σ_{k=m}^{N−1} e^{V(k)}] for m≤i≤N. The reversible conductance on (i,i+1) is e^{−V(i)}, with speed π_i=e^{−V(i)}/p_i, i≥1.

Fix H large and t=e^H. Choose K=20, a_−=H−K log H and N=d_{a_−}; eventually N≥2, and the maximum M_V(a_−) occurs at an index <N. The killed process on {1,...,N−1} hits {0,N} no later, in stochastic order, than the time to hit 0 with reflection at N−1: suppress the outward right-clock attempts at N−1, keeping all other clocks, until the first attempted exit. In this finite reflecting process the mean time u_i to hit 0 is
u_i=Σ_{j=1}^i e^{V(j−1)}Σ_{k=j}^{N−1} e^{−V(k)}/p_k.
Indeed the flux equation is e^{−V(j−1)}(u_j−u_{j−1})=Σ_{k=j}^{N−1}π_k, with u_0=0 and zero outward flux at the reflecting edge. By first drawdown definition, V(j−1)−V(k)<a_− for j≤k<N. Hence sup_i u_i≤c^{-1}N²e^{a_−}. Applying Markov's inequality repeatedly at blocks of twice this deterministic-in-environment upper bound gives, for all large H on the probability-one potential event,
P_1(T_0∧T_N>e^H)≤exp(−c_ω H^{K−8}).
Thus S(e^H)≤exp(−M_V(a_−))+exp(−c_ω H^{K−8}). Since M_V(a_−)=O(H^4) and K−8>4,
−log S(e^H)≥M_V(a_−)−o(1).

For the opposite inequality, take a_+=H+K log H, d=d_{a_+}+1, and choose a maximum index m≤d−2 with V(m)=M_V(a_+). By the scale formula P_1(T_d<T_0)≥exp(−M_V(a_+))/d. Starting at d, hitting m (necessary for hitting 0 if m>0, and identical when m=0) requires some left excursion from d to d−1 which subsequently hits m before return to d. Conditional on such an excursion start its success probability is at most
e^{V(d−1)}/Σ_{k=m}^{d−1}e^{V(k)}≤exp(−a_+).
The expected number of left excursion starts by time t is at most 2Ct, by bounded total rate. For rigor enumerate these stopping times, use strong Markov to bound the probability the excursion ever succeeds conditional on its start before t, and sum. Therefore P_d(T_0≤t)≤2Ct exp(−a_+). On {T_d<T_0} either T_d>t, already surviving, or T_d≤t, where strong Markov gives survival of the remaining time at least 1−2Ct exp(−a_+). Hence
−log S(e^H)≤M_V(a_+)+log d−log(1−2CH^{−K})
=M_V(a_+)+O(log H).
All bounds are pathwise for every sufficiently large real H.

For later uniform integrability, the very same lower bound with a=2H gives
D(H)≤M_V(2H)/H + log(d_{2H}+1)/H − log(1−2C e^{−H})/H.
The uniform exponential tail of M_V/a and geometric block tail for d_a yield sup_{H≥H_0} E exp(θD(H))<∞ for some θ>0. Explicitly apply Cauchy–Schwarz and note that the geometric block tail uniformly bounds E[(d_{2H}+1)/(1+H²)] for large H, then use concavity to bound the moment of exponent 2θ/H≤1; the prefactor (1+H²)^{2θ/H} stays bounded. For bounded H away from zero, deterministic S(e^H)≥exp(−2Ce^H) also supplies any needed finite moment. This yields all positive-moment UI.

## 3. The Brownian strong approximation, including all large levels

The KMT iid strong approximation (finite exponential moment, nonzero variance; Komlós–Major–Tusnády, *An approximation of partial sums of independent RV's, and the sample DF. II*, Z. Wahrscheinlichkeitstheorie verw. Geb. 34 (1976), 33–58, Theorem 1) couples V with a Brownian potential W of variance σ² per unit time so that max_{k≤n}|V(k)−W(k)|=O(log n) a.s. Extend to continuous piecewise-linear V by the Brownian unit-interval modulus (Gaussian maximal tails and Borel–Cantelli) so sup_{x≤n}|V(x)−W(x)|=O(log n). This coupling can carry the full rates by conditioning them on their increments, preserving the rate array law. All eventual polynomial drawdown hitting bounds also hold for W: Brownian increments over independent intervals of a² give the same fixed lower probability. Use constants and interval length H^5 for all levels near H, so both potentials' drawdown times occur within the coupled interval eventually.

For continuous U write τ_U(a)=inf{x: max_{y≤x}U(y)−U(x)≥a}, M_U(a)=max_{y≤τ_U(a)}U(y). Piecewise-linear V has the same running maximum at first continuous crossing of a positive drawdown level as at its first discrete crossing. If two functions differ by at most δ on a common adequate interval, their drawdowns differ by ≤2δ and
τ_W(a−2δ)≤τ_V(a)≤τ_W(a+2δ),
M_W(a−2δ)−δ≤M_V(a)≤M_W(a+2δ)+δ.
The time inequalities follow directly from the crossing definitions and the maximum inequalities follow by nested time intervals. Therefore with some finite path-dependent constant C_ω and all sufficiently large H,
M_W(H−C_ω log H)−C_ω log H
≤−log S_ω(e^H)
≤M_W(H+C_ω log H)+C_ω log H.
The unimportant random threshold/constants depend on the coupling but not on H.

## 4. Exact Brownian level process

Let M(a)=M_W(a). Brownian scaling does not change its law when σ is replaced by any positive value, since only vertical levels and ordering of hitting times are used.

For fixed a,b>0 consider going from a present Brownian record m to m+η before drawdown a, for 0<η<a. This event contains hitting m+η before m+η−a, and is contained in hitting m+η before m−a. The two probabilities are (a−η)/a and a/(a+η), by the Brownian first-exit formula. Iterate at increments η=b/n until record b is reached; the strong Markov property bounds P(M(a)≥b) between [(a−η)/a]^n and [a/(a+η)]^n. Both tend to exp(−b/a), proving Exp(mean a), with no atom.

For 0<a<b, at τ_W(a) the position is M(a)−a. Until hitting either M(a) or M(a)−b, no larger record can appear. The lower endpoint is hit first with probability a/b, in which case M(b)=M(a). Otherwise at the upper endpoint the process restarts at its maximum and the later added maximum has Exp(mean b) distribution, independently of the earlier history by strong Markov. Thus M(b)−M(a) is independent of the history at τ_W(a), including all M(c), c≤a; its transform is (1+λa)/(1+λb). This proves independent increments over any finite ordered levels. The same transform comes from the sum of marks uE_u over a Poisson process with intensity du/u, a<u≤b:
exp[−∫_a^b λ/(1+λu)du]=(1+λa)/(1+λb).
For the initial segment from 0 the Poisson sum exists a.s. by finite expectation b; its Laplace transform is (1+λb)^{-1}. Hence the full finite-dimensional law agrees. Since M(a) is nondecreasing, use its right-continuous modification for all process assertions. At deterministic levels the modification agrees a.s., from stochastic continuity via the increment law. Any discrepancy is confined to countably many levels on each path. For comparisons at arbitrary random levels one may always squeeze by deterministic-relative ε boundaries; for integrals this modification makes no difference. For each fixed countable deterministic collection of levels it agrees simultaneously almost surely.

After logarithmic level change, Y_s=M(e^s)/e^s is represented by the stationary marked Poisson shot-noise process of the theorem. Its ergodicity under every fixed nonzero shift follows from the mixing of the homogeneous marked PPP on R: bounded-window cylinder functions become independent under sufficiently separated shifts, and arbitrary bounded observables are approximated in L² by conditional expectations on increasing bounded windows. Factor maps preserve ergodicity. The continuous shift flow is also ergodic, as any event invariant under the flow is invariant under a fixed nonzero shift. The transition and covariance follow from the independent-increment law and scaling. The Poisson representation is an equality of process laws (right-continuous paths determined by rational evaluations). Accordingly the ergodic conclusions hold for the coupled Brownian potential itself, including at fixed countable levels.

For fixed s_1,...,s_m, the sandwich of Section 3 with H_i=h exp(s_i) implies D(H_i)−M(H_i)/H_i→0 in probability jointly. Indeed for any ε∈(0,1) it eventually lies between the relative levels (1±ε)H_i up to additive o(1), and Brownian scaling and the explicit increment law make the normalized spread tend to zero in probability uniformly in h as ε→0. Random coupling constants cause no problem since the eventual threshold is finite a.s. The scaled Brownian vector has exactly the law (Y_{s_i}) for every h by Brownian scaling, proving (a); exponential UI from Section 2 gives the joint moment convergence by Hölder.

## 5. Double-logarithmic temporal sampling

Fix Δ>0, s_0 and z>0. For each fixed rational ε∈(0,1), for all sufficiently large j the sandwich gives
(1−ε)Y_{s_j+log(1−ε)}−o(1)
≤D(exp s_j)≤
(1+ε)Y_{s_j+log(1+ε)}+o(1), s_j=s_0+jΔ.
For each ε and any rational threshold, the empirical CDFs of the two stationary ergodic shifted Y sequences converge to the corresponding scaled Exp(1) CDFs, almost surely by Birkhoff; intersect the countably many events. Let ε→0 and use continuity to deduce empirical weak convergence. The same bounds raised to a positive integer power yield convergence of its empirical average to k!: absorb the vanishing additive error by any fixed η>0 for all sufficiently late j, use Birkhoff on ((1±ε)Y±η)_+^k, then η,ε→0 and dominated convergence for the fixed Exp law. Continuous averages use Birkhoff for the stationary ergodic flow and the same pathwise bounds for almost every s. The probability-one event for a fixed grid or the continuous averages projects to probability one in the original environment, since the conclusion refers only to that environment. This proves (b).

## 6. Ordinary geometric physical times

For each j, the indicator of D(j)≤z differs in L¹ from the indicator of M(j)/j≤z by a quantity tending to zero, using the probability convergence of the difference proved above and the continuous Exp(1) marginal. Cesàro averaging preserves convergence to zero in L¹. Brownian scaling identifies the law of N^{-1}Σ_{j≤N}1{M(j)/j≤z} with N^{-1}Σ_{j≤N}1{M(j/N)/(j/N)≤z}. On [δ,1] the integrand is bounded and is Riemann integrable a.s.: away from jumps the monotone right-continuous M is continuous, and equality M(u)/u=z holds on a Lebesgue-null set by Fubini since every deterministic marginal is atomless. Countably many jumps plus that null set exhaust discontinuities. The omitted interval contributes ≤δ+1/N, proving the asserted weak limit. Its expectation follows by Fubini.

Its variance is positive. For 0<a<b, let X=M(a), I=1{X≤az}. The conditional expectation J(X)=P(M(b)≤bz|M(a)=X) is nonincreasing by independent increments. It is at least a/b when X≤az and zero for X>bz. Cov(I,J(X))=1/2 E[(I(X)−I(X'))(J(X)−J(X'))] with X' an independent copy, is strictly positive by the two displayed regions, both of positive probability. Therefore distinct times' indicator covariance is strictly positive and bounded, giving Var F_z>0 by Fubini.

For the means, uniform second moment and probability convergence give E|D(j)−M(j)/j|→0 by UI. On [δ,1] the rescaled Brownian ratio M(u)/u is bounded and Riemann integrable; the omitted interval has expected integral δ and expected Riemann-sum contribution ≤δ+1/N. Thus the scaled mean converges in law to Z, and uniform exponential moments by Jensen give all positive integer moment convergence. Tonelli gives the Poisson sum for Z by integrating the contribution of each mark. The Laplace functional of the marked PPP gives the displayed transform. Its cumulants from the Poisson integral are
κ_k=k!∫_0^1 u^{k−1}(log(1/u))^k du=(k!)²/k^{k+1}.
The same computation shows the mgf exists near zero (the jump weight u log(1/u)≤1/e), justifying cumulant derivatives.

## 7. The almost-sure maximal oscillation of geometric-time means

Define Z_R=R^{-1}∫_0^R M(u)/u du. It is finite a.s. for all R>0 by Tonelli and expectation, and is continuous in R. The stationary process Z_{exp s}=∫_0^∞ e^{-v}Y_{s−v}dv is an ergodic factor of the PPP.

Its marginal support has essential infimum zero and essential supremum infinity. For the former, with positive probability there are no Poisson points on (ε,1] in the level representation; independently the old contribution from u≤ε has mean ε(1+log(1/ε))→0. Markov gives positive probability this contribution is arbitrarily small. For the latter, one sufficiently large exponential mark in [1/4,1/2] alone makes Z arbitrarily large, an event of positive probability. Birkhoff along integer s gives liminf_{k→∞}Z_{exp k}=0 and limsup infinity almost surely.

We require the same oscillations at integer physical-log levels and comparison of sums with integrals. First, the marginal Exp law and Borel–Cantelli on integer levels, then monotonicity, imply M(u)=O(u log u) almost surely for u≥2. Therefore Y_s=O(s) and Z_{exp s}=O(s) as s→∞; the latter follows by integrating this bound, with finite contribution from levels u≤2. The locally absolutely continuous function Z_{exp s} has a.e. derivative Y_s−Z_{exp s}, hence derivative O(s) as s→∞. For every fixed λ>0, nearest-integer N_k to exp(k)/λ satisfies log(λN_k)=k+O(exp(−k)), so Z_{λN_k}−Z_{exp k}=o(1). In particular liminf_N Z_{λN}=0 and limsup_N Z_{λN}=∞, on the same probability-one Brownian event for any fixed or countable set of λ.

For any fixed λ>0, monotonicity bounds the integral on [j,j+1] of M(λu)/u between M(λj)/(j+1) and M(λ(j+1))/j. Relative to Σ_{j=1}^{N−1} M(λj)/j the lower error is at most Σ M(λj)/(j(j+1))=O(log² N). The upper error is bounded by Σ_{j=1}^{N−1}[M(λ(j+1))−M(λj)]/j, also O(log² N) by summation by parts and M(λj)=O(j log j). Endpoint j=N costs O(log N); the initial integral on [0,1] is finite a.s. Thus
N^{-1}Σ_{j=1}^N M(λj)/j = λ Z_{λN}+o(1)
almost surely. Fix rational ε∈(0,1), λ_±=1±ε. For all sufficiently large j, Section 3 bounds D(j) between M(λ_- j)/j−o(1) and M(λ_+ j)/j+o(1). Averaging and using the sum-integral formula gives
λ_- Z_{λ_- N}−o(1) ≤ N^{-1}Σ_{j=1}^N D(j) ≤ λ_+ Z_{λ_+ N}+o(1).
The lower bound and its infinite limsup prove the infinite limsup of the actual mean; the upper bound and its zero liminf, together with D≥0, prove the zero liminf. This is a pathwise assertion concerning only the environment, so the coupling can again be forgotten. It completes (c).

## 8. Source/prior boundary

The result is a rigorous statement for the critical uniformly elliptic iid rate setting compatible with the source. The source's critical exponential exponent is an SDRG prediction, not claimed here as a new numerical law. Classical Sinai potential methods, Brownian drawdown processes, exponential overshoots, strong approximation, and Poisson stationary shot noise are the tools. The proof establishes exponent finite-dimensional distributions, all moments, and two different precise interpretations of temporal sampling in one environment. It does not settle all source rate distributions, nor a sampling schedule other than those proved. In particular it is not an assertion of a strictly stationary quenched survival process itself at finite times. The finite-dimensional limit concerns random environments, and the double-log ergodic theorem is a separate almost-sure statement.
