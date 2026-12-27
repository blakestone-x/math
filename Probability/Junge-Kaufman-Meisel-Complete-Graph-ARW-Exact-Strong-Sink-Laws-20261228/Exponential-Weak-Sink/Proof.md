# Activated random walk with exponentially weak sinks: complete density profile, exact lattice extreme law and all-top-level Bernoulli transitions

Two independent cold mathematical/source audits passed on the exact frozen companion to the finite-n reversal identity and strong-sink OU theorem. Not externally verified. No claim to solve lattice ARW.

## 1. Source, dependency and result

Junge–Kaufman–Meisel, *Scaling limit and density conjecture for activated random walk on the complete graph*, https://arxiv.org/abs/2604.04747 current v2 (19 May 2026), https://arxiv.org/pdf/2604.04747. Same self-loop complete graph, p∈(0,1), q_n∈(0,1], stationary sleeping count S_n. Theorem1 proves S_n/n→p iff q_n=e^{-o(n)}. Theorem3 proves Gumbel in its subexponential scale window, and §1.5 p5 explicitly proposes extending beyond exp(o(n^(1/3))) with revised binomial normalization. Here we resolve exponentially weak sinks (positive exponential rate), producing a discrete law rather than continuous Gumbel, as well as upper endpoint and full density profile. We credit source Proposition5, classical Ehrenfest urn, binomial large deviations, and standard variational spectral gap. We use the exact independently audited finite-n identity from companion

Junge-Kaufman-Meisel-CompleteGraph-ActivatedRandomWalk-Exact-AllN-ReversedEhrenfestPoissonSupremum-CompleteStrongSink-OU-Gaussian-CriticalWindow-AllMoments-Review-20261228.md

(17046B SHA256 5afec020dad0f29cf65da2669dcf7ac7ff114a1bd2d61468e6d9e29bfbc41ea4), which proves S_n =_d sup_{t≥0}(Y_n(t)−N_β(t)), Y_n stationary independent-coordinate Bernoulli refresh sum at per-site rate1, independent Poisson N_β at rate β=nq_n/(1−q_n). The strong sink q_n=1 is exactly Bin(n,p) by source. Current prior exact archive/repo searches same as companion, supplemented by direct title and exponential/lattice sink terms; no exact match located. Priority provisional.

Define π_n(k)=P(Bin(n,p)=k), I(s)=s log(s/p)+(1−s)log((1−s)/(1−p)) for s∈[p,1], with continuous endpoint I(1)=log(1/p). For integers k>np let θ_n(k)=(k−np)π_n(k).

**Theorem A (full density phase).** If −log q_n/n→c∈[0,∞], then S_n/n→s(c) in probability and all moments, where s(c)=I^{-1}(c) on [0,log(1/p)] and s(c)=1 beyond. Thus the source density-p regime c=0 is prior, while here the exact positive-rate phase is specified. At c=∞, S_n=n with probability tending to one. More generally subsequential statements hold separately on every convergent sequence of the exponential rate. No lower-order conclusion for c=0 in this note.

**Theorem B (exact lattice law).** For k_n/n→s∈(p,1] and q_n<1, assume θ_n(k_n)/β_n→a∈[0,∞]. Put r=p(1−s)/[(1−p)s]∈[0,1). Then

(1)     P(S_n<k_n)→ ∏_{j≥0}(1+a r^j)^(-1).

At r=0 the product for finite a is (1+a)^(-1), the first factor only; at a=∞ define limit zero, and at a=0 define one. If s<1 and a∈(0,∞), every fixed integer offset h satisfies

(2)     P(S_n−k_n<h)→ ∏_{j≥0}(1+a r^(h+j))^(-1).

This is a proper nondegenerate lattice law, and convergence holds with every positive absolute moment and every integer signed moment. In particular when c∈(0,log(1/p)), an exact canonical integer k_n is the largest integer in [n(p+δ),n] with θ_n(k_n)≥β_n, for any fixed δ∈(0,s(c)−p) (large n). It obeys k_n/n→s(c) and all limit points a of θ_n(k_n)/β_n lie in [1,1/r]. Formula (2) gives the complete phase-dependent subsequential laws. We do not assert convergence of this offset without accounting for lattice phase.

**Theorem C (sharp top-level transitions).** If k_n/n→1 and θ_n(k_n)/β_n→a∈(0,∞), then S_n lies in {k_n−1,k_n} with probability→1, with limiting probabilities 1/(1+a) and a/(1+a), respectively. In particular for fixed integer d≥0, k_n=n−d, q_n/(n^d p^n)→η∈(0,∞),

(3) P(S_n=n−d)→ C_d/(C_d+η),    P(S_n=n−d−1)→η/(C_d+η),

where C_d=(1−p)((1−p)/p)^d/d!. At d=0 this gives the exact full-occupancy switch at q_n≈p^n. The limiting two-point description also holds for any moving deficit n−k_n=o(n) under its exact θ_n/β_n scaling; no fixed d assumption needed in that formulation.

## 2. Stationary Ehrenfest high-threshold hitting time

Let Y=Y_n. Birth/death rates are a_j=p(n−j), b_j=(1−p)j and stationary π_j=π_n(j). Detailed balance π_j a_j=π_{j+1}b_{j+1}. Fix integer k_n with k_n/n→s>p, allowing s=1. Let τ_k=inf{t≥0:Y(t)≥k}, with stationary initial distribution.

We show τ_k is asymptotically exponential on its exact mean scale θ_n(k)^(-1):

(4) θ_n(k) τ_k ⇒ Exp(1), E τ_k ∼ 1/θ_n(k).

In fact a uniform-in-time two-sided survival estimate follows from a spectral argument. Let L=−generator, self-adjoint nonnegative in L²(π). Product-coordinate generator has eigenvalues 0,1,…,n by tensor products of constant and centered Bernoulli eigenfunctions; restricted to functions of the sum, the gap is still at least1 (and exactly1 since Y−np eigenfunction). Kill on A={k,…,n}; Dirichlet restriction L_C on C={0,…,k−1}, using functions zero on A. Its lowest eigenvalue λ>0 and eigenfunction φ≥0 normalized in L²(π) (connected tridiagonal restricted chain, positivity by Perron or finite maximum principle). By min-max comparison the second killed eigenvalue, when present, is ≥1. Indicator C test yields λ≤π_k b_k/π(C)→0 exponentially, because k/n bounded above p. Poincaré applied to zero extension of φ gives Var_π φ≤⟨φ,Lφ⟩=λ, hence α=⟨1_C,φ⟩²=(E_πφ)²≥1−λ. Spectral decomposition of survival from stationarity is

P_π(τ_k>t)=⟨1_C,e^(−t L_C)1_C⟩ = α e^(−λt)+Σ_{j≥2} α_j e^(−λ_j t),

with α_j≥0, Σ α_j=π(C)−α≤λ. This applies at t=0 as well, excluding the immediate hit on A. Thus survival differs from e^(−λt) uniformly in t by at most 2λ (in fact λ suffices), and integrating yields Eτ_k=α/λ+O(λ)∼1/λ.

By the birth-death first-step recursion, from each i<k,

E_i τ_k=Σ_{j=i}^{k−1} F_j/(π_j a_j), where F_j=Σ_{l≤j}π_l.

Indeed if h_i=E_i τ_k, h_k=0, then a_i(h_i−h_{i+1})−b_i(h_{i−1}−h_i)=1; multiply by π_i, sum from0 to j, using b_0=0 and detailed balance, to get π_j a_j(h_j−h_{j+1})=F_j. Averaging over stationarity gives exact

(5) E_π τ_k=Σ_{j=0}^{k−1} F_j²/(π_j a_j).

Set u_j=1/(π_j a_j) for j<n. For j≥1, u_{j−1}/u_j=a_j/b_j. Choose a fixed s0 strictly between p and s. On j≥ floor(ns0), F_j→1 uniformly, and ratios u_{j−1}/u_j≤r0<1 independent n large. At j=k−1−l for each fixed l≥0 ratios tend to r=p(1−s)/[(1−p)s]; u_{k−1−l}/u_{k−1}→r^l, including r=0. Geometric domination yields Σ_{j≥ns0,j<k} F_j² u_j /u_{k−1}→1/(1−r).

For lower j, let m be a binomial mode (choose floor((n+1)p)). For j≤m π_j nondecreasing, hence F_j≤(n+1)π_j and F_j²/(π_j a_j)≤(n+1)²π_j/a_j. Since a_j≥c_p n on this range, summing gives O(n). For m<j<ns0, u_j is increasing (ratio a_j/b_j<1 for j>np; mode differs by O(1), any exceptional index has bounded effect), so sum ≤n u_floor(ns0) up to an absolute index shift. This is exponentially negligible relative to u_{k−1} by geometric comparison over the remaining linear number of indices. The O(n) part negligible since u_{k−1}=1/(π_k b_k) exponential from the standard binomial upper tail. Consequently

E_π τ_k ∼ 1/[(1−r)π_k b_k] ∼ 1/[(k−np)π_k]=1/θ_n(k),

because (1−r)(1−p)s=s−p. This proves (4). The ratio convergence and estimates apply to any sequence k/n→s in (p,1]; hence the asymptotic λ/θ→1 holds uniformly over k/n∈[p+δ,1] for every fixed δ>0, by compact subsequence contradiction. The same uniform compact ranges give exponential upper bound on λ.

For independent E~Exp(β) the stationary probability of no hit τ_k>E is

P_π(τ_k>E)=∫₀∞ β e^(−βt) P_π(τ_k>t)dt
          =α β/(β+λ)+ error, 0≤error≤λ β/(β+1).

Thus, if θ/β tends to a∈[0,∞], the segment no-hit probability tends to 1/(1+a) with the natural conventions. It is bounded above by β/(β+λ)+λ, useful for uniform lower-tail estimates.

## 3. Independent long sink intervals near the threshold

By exact supremum identity, S_n<k is the event Y(t)<k+N_β(t) for all t≥0. Independent Poisson intervals indexed j=0,1,… have iid duration E_j~Exp(β) and respective threshold k+j. For k+j>n they cannot be hit; otherwise the probability of a hit within an arbitrary interval, unconditionally, is bounded by

(6) P_π(Y(0)≥k+j)+(π_{k+j} b_{k+j})/β.

Indeed stationary starting law is retained at its left endpoint because sink times independent of the entire urn; the expected number of upward entries from k+j−1 to k+j over duration E_j is rate π_{k+j−1}a_{k+j−1}=π_{k+j} b_{k+j} times E E_j. No independence of hits asserted in (6).

For theorem B with finite positive a, β∼θ(k)/a→0 exponentially, because k/n→s>p. For fixed J, couple actual urn on first J sink intervals to independent fresh stationary copies, one for each interval, sharing the coordinate refresh clocks and resampling marks on that interval; their initial fresh product states are independent of everything and each other. Conditional on sink lengths, the clock/mark increments on disjoint intervals are independent, by independence of sink process and urn clocks. So these fresh processes restricted to their respective durations are independent also unconditionally (each conditional law depends only on its own independent duration). On each interval, require duration≥n (failure O(β n)), all n coordinates refresh in first n units (failure ≤n e^−n). Afterwards actual and fresh processes coincide until next sink. Ignore first n time units within the interval: actual or fresh chance to hit the interval's threshold in those units before the next sink is bounded above by P_π(Y≥l)+n π_l b_l, which tends to zero exponentially for l=k+j and fixed j (actual stationary at independent left endpoint; fresh also stationary). These bounds do not require initial conditional stationarity given earlier no-hit history: coupling failure estimated unconditionally and summed over the fixed J intervals. Therefore with probability→1 actual and fresh hit indicators agree for all first J intervals. By §2 and stationarity of each fresh copy, their no-hit probability product tends to

∏_{j=0}^{J−1}(1+a r^j)^(-1),

using θ(k+j)/θ(k)→r^j for fixed j when s<1. When s=1, for every fixed j≥1 with k+j≤n ratio→0 (and beyond n the no-hit probability one), so the product reduces to the j=0 factor. This also follows from the next tail bound directly.

For intervals j≥J, use (6) and sum. Because k/n≥p+δ for large n, the pmf ratio π_{l+1}/π_l = p(n−l)/[(1−p)(l+1)]≤r0<1 uniformly for l≥k. Then π_{k+j}≤π_k r0^j, P_π(Y≥k+j)≤π_k r0^j/(1−r0), b_{k+j}≤n, and nπ_k/β≤C θ(k)/β bounded. Thus the probability of any hit after those intervals is at most C r0^J, with uniform C for large n. Let J→∞ after n→∞, proving product (1) for a∈(0,∞). For a=0, the same union over all intervals gives upper hit probability ≤C(π_k+θ(k)/β)→0; no coupling needed. For a=∞ the first interval alone is hit with probability→1 by §2, again no coupling needed. This proves theorem B first formula in all cases.

## 4. Density phase and all moment lattice law

Since S_n≥Y_n(0) in the exact supremum representation, S_n/n≥p−o_P(1). For q_n=1 the same follows by binomial. If k_n/n→s∈(p,1], binomial Stirling asymptotic or elementary entropy bounds give (1/n)log π_k→−I(s), even at s=1, and thus (1/n)log θ(k)→−I(s). When −log q_n/n→c>0, β=nq/(1−q) and (1/n)logβ→−c. If c>I(s), θ/β→∞ and Theorem B gives S_n≥k_n w.h.p. If c<I(s), θ/β→0 and S_n<k_n w.h.p. Monotonicity and continuity of strictly increasing I on [p,1] then yield Theorem A for 0<c<∞ including its saturated endpoint. If c=∞ same comparison works even k=n, hence full occupancy. If c=0, source Theorem1 already proves p convergence; alternatively β≥nq when q<1, and θ/β→0 for fixed s>p; q=1 binomial. Boundedness 0≤S_n/n≤1 gives moments. No new claim about the density-p iff prior.

When s∈(p,1), θ(k+h)/θ(k)→r^h for each fixed integer h, so Theorem B gives (2). The product converges strictly positive for any fixed h because Σ a r^(h+j)<∞, and tends to one as h→+∞, zero as h→−∞ (its first factor alone tends zero). Thus the formula specifies a proper nondegenerate integer distribution. To verify moment convergence, choose δ>0 with p+2δ<s<1−2δ. For all levels l≥k and n large, ratio π_{l+1}/π_l≤r0<1; by (6) and bounded θ(k)/β, P(S_n≥k+h)≤C r0^h for all h≥0. For lower tail and 1≤h≤δ n, k−h≥n(p+δ); the inverse ratio for pmf gives π_{k−h}≥π_k r1^(−h), some fixed r1<1. The prefactor (k−h−np)/(k−np) is bounded below positive, so θ(k−h)/β≥C r1^(−h). Uniform λ_l∼θ(l) from §2 and uniform λ_l≤exp(−c_δ n) imply

P(S_n<k−h)≤P(no hit at level k−h in first interval)
≤β/(β+λ_{k−h})+λ_{k−h}≤C' r1^h+exp(−c_δ n).

For h>δ n until n (possible count range), monotonicity bounds the probability by exp(−c n) from h=floor(δ n). These bounds ensure uniform integrability of all positive powers via tail integration/summation, and all signed integer moments converge too. They also give tight fluctuations of order one at positive exponential rate, in contrast to source subexponential Gumbel window.

For c strictly between0 and I(1), choose fixed δ∈(0,s(c)−p). At k=ceil(n(p+δ)), θ(k)/β→∞; at k=n it tends0. Over integer levels ≥n(p+δ), θ(k+1)/θ(k)=[(k+1−np)/(k−np)] π_{k+1}/π_k<1 for n sufficiently large uniformly (ratio bounded away from1). Thus the canonical largest k_n with ratio≥1 exists and has k_n/n→s(c) by fixed-density comparisons. Because θ(k_n+1)/β<1 and ratio adjacent→r, limit points a lie in [1,1/r]. Formula (2), plus moment convergence, completely identifies every subsequential law along convergent lattice phases.

## 5. Near-full occupancy and exact finite-deficit threshold

For s=1 with θ(k)/β→a∈(0,∞), adjacent ratio θ(k+1)/θ(k)→0 whenever k<n. Thus if k<n, Theorem B at k+1 yields P(S_n≥k+1)→0 (if k=n this event impossible). Also θ(k−1)/θ(k)→∞, since k−1 remains admissibly above np, so P(S_n<k−1)→0. Formula (1) at r=0 gives P(S_n<k)→1/(1+a). Hence S_n∈{k−1,k} w.h.p. and probabilities as stated.

For fixed d≥0 and k=n−d, exact pmf is binom(n,d)p^(n−d)(1−p)^d and k−np∼(1−p)n. Therefore θ(k)∼ C_d n^(d+1)p^n, β∼n q under q/(n^d p^n)→η. Ratio tends C_d/η and two-point threshold (3) follows. At d=0 C_0=1−p; q_n/p^n→0 gives P(S_n=n)→1 and →∞ gives P(S_n=n)→0 by theorem B, regardless of lower defect distribution. For d moving o(n), use exact θ/β and s=1 rather than falsely uniform fixed-d Stirling prefactor. No all-moment centered defect law claimed in the moving top regime, though the count itself bounded by n.

## 6. Scope and verification

This theorem covers positive exponential sink scales, including complete microscopic lattice phase in the interior and Bernoulli switches at the top. It uses exact reversal from separate companion; neither paper claims Gumbel for arbitrary q√n→0 with subexponential q. That remaining gap requires control of slowly moving boundary over increasing number of urn mixing times; no inference of it from fixed J argument. The underlying support includes self-loops as in original source. No extension to interacting ARW in finite-dimensional lattices. Both independent cold mathematical/source reviews verified the killed gap and mean asymptotic/near-upper endpoint, independent fresh interval coupling with unconditional bad events, tail union and all-moment lattice law, exact source/prior gate.
