# Juhász critical Sinai survival: logarithmic moment extensions

26 December 2026. Two independent cold internal mathematical and primary-source audits passed. Frozen exact audit source SHA256: 4d838067f80c27f636d5a1ab44b351baead5527590946c96e1e30681e49e6a62. Priority remains provisional; no outside peer review or complete Lean proof claimed. Companion to the uniformly elliptic iid theorem, exact editorial SHA f209b7322ccf029ed1ded146a3ea89a773a613b41079a4e11039a39bc06a5061. Source R. Juhász, *Distribution of dynamical quantities in the contact process, random walks, and quantum spin chains in random environments*, PRE 89, 032108 (2014), arXiv:1312.3771v2 §§VI,VIII. The source prediction and Brownian mechanisms are prior; this is scope extension of the same program, not a separate named problem.

Take iid rate pairs p_i,q_i∈(0,∞), E log(q_i/p_i)=0 and Var(log(q_i/p_i))=σ²>0. Let S_ω and D(H)=−log S_ω(e^H)/H as in the parent theorem.

**A.** If E exp(θ_0 (|log p_i|+|log q_i|))<∞ for some θ_0>0, every assertion of the parent theorem holds unchanged: FDD and all integer moments of the stationary exponential OU shot-noise limit in the logarithmic barrier clock; almost-sure double-log temporal ergodicity including all positive integer moments; geometric-time random empirical CDF and mean laws with all moments of the mean, and a.s. zero/infinite liminf/limsup.

**B.** If only E[(log p_i)^2+(log q_i)^2]<∞ is assumed, the FDD convergence in distribution holds unchanged. No moment convergence or almost-sure temporal assertion is made under this weaker hypothesis here.

## 1. Nonexplosion and exact potential bounds

All positive rates are finite. Almost every environment has infinitely many sites with p_i+q_i≤C_0 for some deterministic C_0<∞ by iid and positive probability. In a bounded region all total rates are bounded; escaping every bounded region requires first entering infinitely many such moderate-rate sites. The first holding time at each of those sites, conditional on the environment, is an independent exponential with rate at most C_0, realized by separate independent exponential variables for visits. Their sum is infinite a.s. Hence the minimal nearest-neighbor chain is nonexplosive. This also justifies stopped counting-process compensators.

Put V(k)=Σ_{i=1}^k log(q_i/p_i), d_a=first discrete a-drawdown, M_V(a)=preceding running maximum. The scale and reversible flux formulas of the parent proof require no uniform ellipticity: exact access P_1(T_N<T_0)=(Σ_{k=0}^{N−1}e^{V(k)})^{-1}; for reflection at N−1,
sup_i E_i T_0^ref≤N² e^{a}/min_{k<N} p_k when N=d_a.
Thus
S(e^H)≤e^{-M_V(a)}+2^{-floor(e^H min_{k<N}p_k/(2N²e^a))}.
For the lower bound put d=d_a+1 and m the preceding maximum index, before the drawdown endpoint. Each left departure from d succeeds in reaching m before returning d with probability at most e^{-a}, by the exact scale function. The expected number of such departures up to e^H from d is at most q_d e^H, by the compensator ∫_0^{e^H}q_d 1{X_s=d}ds. Therefore
S(e^H)≥d^{-1} e^{-M_V(a)}(1−q_d e^{H−a})
whenever the last factor is positive. These statements also apply with d any integer site whose preceding edge potential V(d−1) lies at least a below a maximum V(m) attained at an index m<d−1; use d^{-1}exp(−max_{k<d}V(k)) for access, and the same left-departure argument.

## 2. Exponential logarithmic moments: pathwise sandwich

The same iid CLT block argument as in the parent gives d_a=O(a^4) a.s. uniformly for all a large, because potential increments still have centered finite variance. The exponential moment of the log rates and union/Markov bounds imply that almost surely
max_{i≤H^5} (|log p_i|+|log q_i|)≤C_1 log H
for all sufficiently large real H and a deterministic sufficiently large C_1 (first use integer H and choose C_1 to make the probability summable, then monotone extend with a slight increase of C_1). Consequently M_V(a)=O(H^4 log H) for a near H. For the upper potential bound in Section 1 choose a=H−K log H with deterministic K>C_1+20. The time-discount exponent e^H min p/(2N²e^a) dominates H^{K−C_1−8}, larger than H^4 log H, and the error is negligible relative to e^{-M_V(a)}. For the lower choose a=H+K log H, q_d e^{H−a}≤H^{C_1−K} and log d=O(log H). Thus the same pathwise drawdown squeeze holds with the adjusted K. The KMT coupling applies to the increments, and the parent comparison with Brownian drawdown levels, including continuous interpolation, uses only this same polynomial hitting bound and KMT error. It follows that a.s. for all sufficiently large H,
M_W(H−C_ω log H)−C_ω log H≤−log S_ω(e^H)≤M_W(H+C_ω log H)+C_ω log H.
All pathwise ergodicity, temporal oscillation and distributional arguments from the parent now carry over verbatim except those needing uniform integrability, which is proved next.

## 3. Uniform exponential moment of D(H) without bounded rates

For H large set L=ceil(H²)+1 and group the rate pairs into successive independent blocks of L pairs. A block is successful if its first L−1 potential increments have sum ≤−3H and the last pair satisfies q≤C_0 for a deterministic finite C_0 of positive probability. These independent requirements give success probability b_H≥b>0 uniformly for H large by the CLT. Let G be the first successful block, d=GL its last site. On success V(d−1) lies ≥3H below the potential at the starting location of the last block, hence also below a preceding maximum. Since q_d≤C_0, Section 1's deep-site lower bound gives
D(H)≤ H^{-1} max_{k<d}V(k) + H^{-1}log d − H^{-1}log(1−C_0 e^{-2H}).
This is true for each environment with a successful block, an almost-sure event.

Let R_i=H^{-1} max_{0≤k≤L}|Σ_{j=1}^k ξ_{(i−1)L+j}| where ξ=log(q/p). Then max_{k<d}V(k)≤H Σ_{i=1}^G R_i. Uniformly in large H there is a fixed θ_1>0 with P(R_i>x)≤C_2 exp(−θ_1 x). Indeed the centered finite exponential moment implies log E e^{t ξ}≤C_3 t² for |t| small. The nonnegative exponential martingale exp(tΣξ−k log E e^{tξ}), stopped at the first exceedance Hx before L, with t=θ_1/H, bounds the positive maximum by exp(−θ_1 x+L C_3 θ_1²/H²); apply the same to −ξ. Consequently E e^{θR_i}≤1+C_4 θ for all sufficiently small θ>0, uniformly in H.

No independence between the block fluctuation and success indicator is assumed. For the failed block expectation
E[e^{θR_i}1_failure]≤P(failure)+E(e^{θR_i}−1)≤1−b+C_4θ<1−b/2
for θ small. Independence across full blocks now shows
E exp(θΣ_{i≤G}R_i)=E[e^{θR_i}1_success] Σ_{m≥0}(E[e^{θR_i}1_failure])^m
≤2(1+C_4θ)/b.
The geometric law of G uniformly bounds E G, and E d^{2α/H}≤(L E G)^{2α/H} by concavity whenever 2α/H≤1. Cauchy–Schwarz applied to the displayed upper bound on D(H) establishes sup_H E e^{α D(H)}<∞ for fixed small α>0 and H sufficiently large. For each fixed H>0 a version of this block proof also supplies finite positive moments: choose sufficiently long finite blocks to have positive chance of a drop 3H (by CLT with increasing length), and the same argument with a sufficiently small exponential parameter; if necessary replace drop 3H by any finite a>H+log(2C_0) to make the survival bracket positive. Thus finitely many initial terms of deterministic geometric or double-log samples do not obstruct the uniform large-index moment assertions. For continuous temporal moments on finite compact s intervals, D(e^s) is almost surely bounded by continuity and S>0 (e.g. the positive probability of no first jump up to the largest physical time), enough for the pathwise ergodic conclusion.

This exactly replaces all moment/UI uses in the parent and proves A.

## 4. Only finite second logarithmic moments: distributional limit

Now suppose E[(log p)^2+(log q)^2]<∞, without exponential assumption. For fixed T<∞,
H^{-1}max_{i≤TH²+2}(|log p_i|+|log q_i|)→0 in probability.
This follows from union bound and x²P(|log p|+|log q|>x)→0, itself a direct consequence of the integrable square tail. Donsker's theorem gives V(floor(H²t))/H⇒σB_t in uniform-on-compacts topology using interpolation (the maximum scaled increment on compact intervals also vanishes in probability).

For fixed positive levels b_1,...,b_m, first-drawdown hitting times d_{b_i H}/H² and associated maxima M_V(b_i H)/H converge jointly to Brownian counterparts τ_W(b_i),M_W(b_i). To justify this by continuous mapping, Brownian τ_W(b_i) is finite a.s. Preceding any strictly earlier time the continuous drawdown maximum is strictly below b_i; immediately after τ_W(b_i), Brownian visits values strictly below its value at τ (strong Markov and regularity of zero for the negative half-line), so the drawdown exceeds the level arbitrarily soon. These two strict inequalities give continuity of the hitting-time and running-maximum path functionals under uniform convergence on a sufficiently large compact interval. Piecewise-linear and discrete first crossing times differ by ≤1 in original index. The finite joint convergence follows.

Fix ε∈(0,1) and take a_±=(1±ε)H in Section 1. With probability as close to one as desired, N,d≤TH²+2 for T fixed large by the drawdown tightness, M_V(a_−)≤CH for C fixed large by maximum tightness, and log-rate extremes throughout the interval are ≤εH/4 eventually in probability. Then the upper error is at most 2^{-floor(exp(3εH/4)/(2(TH²+2)²))}, negligible versus exp(−CH), and the lower bracket is ≥1−exp(−3εH/4) while log d=o(H). The lower and upper sandwiches hold with error o(1) in normalized exponent, with probability tending to one as T,C→∞ after H. Apply this simultaneously at any fixed finite H_i=H exp(s_i). Joint Donsker convergence of drawdown maxima at levels (1±ε)exp(s_i) and exp(s_i), together with Brownian stochastic continuity in the drawdown level, shows as ε→0 that D(H_i)−M_V(H_i)/H_i→0 in probability jointly. The limiting vector is M_W(exp(s_i))/exp(s_i), exactly the parent's stationary shot-noise vector by Brownian scaling. This proves B with no assertion of moment or pathwise convergence.

No relation between p_i and q_i within a pair is required, only iid pairs and the stated rate moment conditions. This companion extends the model scope while preserving the original source prediction and temporal interpretation. There is no first-priority claim and no assertion for all source distributions of infinite logarithmic variance.
