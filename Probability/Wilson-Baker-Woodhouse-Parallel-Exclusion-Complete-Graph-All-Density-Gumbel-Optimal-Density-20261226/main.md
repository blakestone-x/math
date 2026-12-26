# Complete-graph parallel exclusion cover times: exact finite counterexample, uniform Gumbel law and optimal density

**Review status:** Two independent internal mathematical audits passed. Original frozen source SHA256 `ae493882c124b4f8db16ce12b5fde5ad88f1b27bd89af3b894a76435d5c79131`. The source itself gives an internally inconsistent cross-check: its Eq(2) one-vacancy ring result is stated exact, and C_3=K_3 gives the same N=3,M=2 scaled expectation 5 rather than the Eq(1) value 25/6. Our exact six-cycle calculation independently corroborates that discrepancy; the all-density asymptotic replacement is the distinct contribution. No accepted erratum or settled priority.

Candidate 26 Dec 2026. Source D. B. Wilson, R. E. Baker, F. G. Woodhouse, "Topology-dependent density optima for efficient simultaneous network exploration", Phys. Rev. E 97, 062301 (2018), DOI 10.1103/PhysRevE.97.062301, arXiv:1709.08706 https://arxiv.org/pdf/1709.08706, Results "Average parallel cover time and optimal density", printed pp3–4, Eq(1). Direct source defines each walker attempted rate1, uniformly neighboring vertex, blocked if occupied, all M walkers must each have visited all N vertices, average over initial placements, APCT=E cover/M. Eq(1) explicitly calls complete-network expression exact:
    S_M^src = (N−1)^2/[M(N−M)] H_{M(N−1)}.
The finite identity is false in this actual exclusion model, while leading optimal-density limit 1/2 is true. We give rigorous uniform correct asymptotics including sharp displacement of optimum and first correction of minimum. Classical independent coupon collector Gumbel law and ordinary complete-graph cover time (Aldous–Fill chapter 6 §6.2 https://stat-www.berkeley.edu/pub/users/aldous/RWG/Book_Ralph/Ch6.S2.html) prior; not claimed new. Current conventional searches exact paper/author/parallel exclusion complete-network formula, counterexample, Gumbel and optical density produced source and distinct ordinary cover literature; actual repo exact arXiv query zero. No historical first claim, no exhaustive specialty archive gate, no accepted erratum or external review. Precise finite equality target Eq(1), not an allegation about other network approximations.

## 1. Model and theorem

On K_N, N≥2, 1≤M≤N−1, put M labelled particles and k=N−M vacancies. Each particle independently attempts rate1, chooses any of N−1 different vertices uniformly. If chosen vertex vacant, move; otherwise no effect. Equivalently every ordered particle-to-vacant-vertex move has rate1/(N−1). Let T_i,v be first time particle i has visited v, including starting vertex at time0, and C=C_{N,M}=max_{i,v} T_i,v. Define S_{N,M}=E C/M, natural logarithms throughout, and

    Q=M(N−1), a=k/[N(N−1)].

Theorem.
(i) Source exact Eq(1) fails at N=3,M=2: E C=10 and S=5, while source gives E C=25/3 and S=25/6.
(ii) For any choices M=M_N∈[1,N−1], and indeed uniformly over this whole range and all deterministic initial configurations, as N→∞,

    a C−ln Q => Gumbel,  P(G≤x)=exp(−exp(−x)),
    a E C = ln Q+γ+o(1/ln N).                         (1)

In particular this holds with one vacancy or one particle, without independent particle trajectories. The point process of rescaled positive coupon first-visit times a T_i,v−ln Q, over initially missing coupons only, converges vaguely in distribution to Poisson process on R with intensity e^(−x) dx (also uniformly in choice of M along sequences).
(iii) For any global minimizer M*_N of S_{N,M} over integer M∈[1,N−1],

    M*_N/N = 1/2 − 1/(8 ln N)+o(1/ln N),
    min_M S_{N,M} = 8 ln N +4(γ−ln 2)−1/(2 ln N)+o(1/ln N).  (2)

The first-order 1/2 limit agrees with source. Finite Eq(1) invalid but its asymptotic expression differs from true mean by too little to spoil these expansions. No exact finite optimality index formula. Here Gumbel claim refers to true Poisson-clock continuous time; expectation equals source deterministic mean-time per attempted jump convention by conditioning on attempt chain and independent exponential waiting times. Complete graph symmetry means distribution of cover time is same for all injective labelled initial configurations, so source initial averaging immaterial.

## 2. Exact N=3,M=2 failure

Name particles A,B, hole O. Their six arrangements form cycle under the only two possible successful swaps (swap A with O or B with O). Starting arrangement (A1,B2,O3), cyclic order by alternating swaps:
  0 A1 B2 O3;
  1 A3 B2 O1;
  2 A3 B1 O2;
  3 A2 B1 O3;
  4 A2 B3 O1;
  5 A1 B3 O2;
  back to0.

Each step of embedded successful-move chain is fair to either neighboring cycle arrangement, and total success rate is 2/(N−1)=1. Both particles have individually visited all three vertices iff the visited arrangement set contains at least five distinct consecutive cycle vertices. To verify necessity, any connected visited set of ≤4 arrangements containing 0 lies in one of four arcs of length4 containing0; arc [0,3] lacks B3, [5,2] lacks A2, [4,1] lacks B1, [3,0] wrapping lacks A3. No four can suffice. Every five contains at least one occurrence of each of both particles' three distinct positions (each position occurs twice on the cycle). Until five arrangements visited, lift fair walk to integer line, and condition is unwrapped visited range first reaches4. Upon first range r, the walk starts at an endpoint of interval of length r, and expected additional steps to range r+1 is r+1 (simple symmetric exit from interval [−1,r+1] starting0 or r, expected exit time (1)(r+1) by gambler's ruin equation). Thus total expected successful moves 1+2+3+4=10, and mean elapsed time same because success rate1. S=5. Source H_4=25/12, E C^src=4 H_4=25/3, strictly less. This is exact finite counterexample, no numerical fit.

## 3. Uniform joint missing-coupon survival via positive test functions

The key estimates hold for any density, including almost full occupation. Fix q distinct particle-vertex coupons (i,v) to be avoided and a valid current state where none of these coupons is presently realized. We study first hitting of *any* specified coupon in future, on this valid state domain. Write V_v(η)=1 if vertex v vacant, zero otherwise, and h_v multiplicity of coupons with target v. Define H(η)=sum_v h_v V_v(η)∈[0,q], sum h_v=q. Under the ordinary generator L on labelled configurations, each vacant vertex becomes occupied at M/(N−1), each occupied becomes vacant at k/(N−1); hence exactly

    L V_v=(k−N V_v)/(N−1),  L H=(q k−N H)/(N−1).      (3)

This identity ignores labels only for the test function, not the process.

For valid states, transitions that realize specified coupons are exactly: for each coupon (i,v) with v vacant, move particle i there at rate1/(N−1). They are distinct transitions for distinct coupons, even when labels or target vertices coincide. If v currently occupied by another particle, prohibited transition not possible at that instant, regardless previous history. There are exactly H such prohibited transitions. Let K be killed generator on valid states: the full generator's off-diagonal terms to invalid states removed, diagonal unchanged. For positive h_c(η)=1−cH(η) and any c<1/q, its full extension to invalid states is well-defined, and

    K h_c = L h_c − (1/(N−1)) sum_{prohibited η→η'} h_c(η')
      = [(cN−1)H−c q k+c sum_{prohibited η→η'} H(η')]/(N−1).

Since 0≤H(η')≤q, last sum between0 and q H. This exact observation yields relative exponent bounds instead of an absolute O(N^-2) error that would fail at k very small.

For 1≤q<N, choose c_-=1/N. Then (c_-N−1)=0, K h_-≥−q a. Since h_-≥1−q/N, get
    K h_- ≥ −q a/(1−q/N) h_-.
Choose c_+=1/(N+q); then c_+N−1=−c_+q, which cancels upper sum bound. Thus K h_+≤−q a/(1+q/N), and since h_+≤1,
    K h_+ ≤ −q a/(1+q/N) h_+.

The killed CTMC semigroup is positive; pointwise K h≥−r h implies e^{tK}h≥e^(−rt)h by integrating semigroup (similarly upper). Moreover survival e^{tK}1 and h_-≤1, 1≤(1+q/N)h_+ (since min h_+=N/(N+q)). Hence for every valid initial state and t≥0,

    (1−q/N) exp[−q a t/(1−q/N)]
      ≤ P(no specified coupon hit by t)
      ≤ (1+q/N) exp[−q a t/(1+q/N)].                   (4)

This is uniform all labels, repeated distinct coupon indices, configurations and 1≤M≤N−1. No assumption future vacancy independent of cover events. The proof uses finite-state Markov semigroup only; no mixing approximation or stationarity needed.

## 4. Factorial moments and Gumbel distribution, all densities

At t=0 exactly Q=M(N−1) distinct missing coupons. Let Y(t) count which remain unvisited at t. For q≤Q, the q-th falling factorial moment is sum over ordered q-tuples of the distinct initially missing coupons of their joint survival. Every such tuple initially valid. Thus (4) gives
    E (Y(t))_q = (Q)_q e^(−q a t) [1+O(q/N+q² a t/N)]
uniformly when error displayed is small (follows by dividing inequalities by exp(−q a t), using q/N≤1/2 and exp small). For fixed x∈R and t=(ln Q+x)/a≥0, Q≥N−1, Q≤N², and for fixed q, (Q)_q/Q^q→1 uniformly. Therefore E(Y(t))_q→e^(−qx). Nonnegative integer factorial moments yield Poisson(e^-x) convergence, or use inclusion-exclusion Bonferroni to obtain directly
    P(a C−ln Q≤x)=P(Y(t)=0)→exp(−e^-x).
This argument is uniform over every density sequence, not only M/N away from0,1. Since C finite a.s. (q=1 tail, finite union), no noncoverage issue.

For the advertised point process, take q fixed distinct coupons and thresholds t_j=(ln Q+x_j)/a with fixed x_j∈R. Order times increasing. In each time interval require simultaneous survival of just those coupons whose respective threshold has not expired. Earlier-expired coupons allowed to be hit after their threshold. At each deterministic threshold, conditioning on histories satisfying previous joint survival ensures current state valid for the still active coupons. Apply (4) uniformly there by Markov property, multiplying lower and upper factors over finitely many intervals. Product of main exponent terms is exp(−a sum_j t_j), relative error o(1) uniform because q fixed and total a times O(ln N). This gives probability of joint distinct coupon tail events ∼Q^-q exp(−sum_j x_j). Taking finite inclusion-exclusion of upper-tail differences for disjoint half-open intervals (u,v] and a terminal ray (u,∞) gives product of respective probabilities Q^-q (e^-u−e^-v) etc, since thresholds fixed and leading differences positive. Summing over ordered tuples gives mixed falling-factorial moments of counts in finitely many disjoint intervals converge to product of Poisson intensity masses to respective powers. This characterizes joint independent Poisson counts (e.g. joint pgf by multivariate Bonferroni, or factorial moment method for Poisson vector). Expected counts on any compact interval bounded by right tail intensity, so local tightness; hence vague Poisson point process law. No assertion about initial time-zero visited coupons included, or trajectories themselves independent.

## 5. Uniform sharp expected cover asymptotics (precision o(1/ln N))

Fixed-x convergence alone insufficient for the density correction. Put L=ln N and Z=a C−ln Q. For t≥0 and q≤ceil(L)+2, whenever a t≤3L, (4) and falling-factorial correction (Q)_q/Q^q=1+O(q²/Q) give

    E (Y(t))_q = λ^q (1+O(q² L/N)), λ=Q e^(−a t).

This is uniform all M,k, initial configurations, q in this range; q=0 moment exact1. Indeed exponent shift from (4) is O(q² a t/N), prefactors O(q/N), and q² L/N=O(L³/N)→0. Constants absolute. Define central x range
    −(3/4)ln L ≤ x ≤ 2 ln L.
Then t=(ln Q+x)/a≥0, a t≤3L eventually and λ=e^-x≤L^(3/4). The probability of Y(t)=0 lies between consecutive odd/even truncations of alternating inclusion-exclusion factorial sum, choose truncation orders q_0=ceil L and q_0+1. Their differences from Poisson truncations bounded by
    O(L³/N) sum_{q≤q_0+1} λ^q/q! ≤ O(L³/N) exp(L^(3/4)).
The omitted Poisson Taylor remainder at these orders is ≤λ^(q+1)/(q+1)!; using Stirling or q!≥(q/e)^q, it is superpolynomially small in N because q≈L while λ≤L^.75. Thus on central interval,
    sup |P(Z≤x)−exp(−e^-x)| ≤ N^(−1+o(1)) + negligible,
uniform over all densities. This estimates integral over central range length O(ln L) by o(1/L).

For x≥2 ln L, use q=1 right union in (4):
    P(Z>x)≤Q(1+1/N) exp[−(ln Q+x)/(1+1/N)]
       ≤ C exp[−x/(1+1/N)],
with absolute C, since ln Q≤2 ln N. Integrating beyond 2 ln L gives O(L^(-2+o(1)))=o(1/L), same for limiting Gumbel right tail bound e^-x.

For x≥(3/4)ln L on left, Z≤−ln Q impossible except maybe t=0 (cover impossible N≥2), so only x≤ln Q matters. Set t=(ln Q−x)/a, λ=e^x≥1. Fixed q≤4 factorial moments approximate Poisson(λ) with relative O(L/N). Expand fourth central moment using falling factorials: for r=0,...,4, Y^r=sum_{j≤r} S(r,j)(Y)_j, Stirling numbers finite constants. All terms with factor λ^(4−r) and j≤r are bounded by constants λ^4 for λ≥1. Thus replacing by Poisson factorial moments changes E[(Y−λ)^4] by at most C(L/N)λ^4. Poisson central moment λ+3λ². Therefore by fourth-moment Markov,
    P(Z≤−x)=P(Y(t)=0) ≤ C e^-2x + C L/N.
Integrating x from .75 ln L to ln Q≤2L yields O(L^-1.5+L²/N)=o(1/L). Limiting Gumbel left tail exp(−e^x) negligible on same half-line. The tail-integral expression for means, combined with central precision, therefore gives
    E Z = γ+o(1/L)
uniformly all M∈[1,N−1], proving (1). (Gumbel mean γ standard via Exp(1), or integrate −ln Exp(1).) This also rigorously transfers expected source deterministic attempted-step waiting normalization, because number/time of attempts independent of embedded selections and stopping occurs at an attempt: conditional on stopping index K, exponential waiting times independent with mean1/M, hence E C= E K/M.

## 6. Global density optimum and second-order correction

From (1), fully uniformly,
    S_{N,M} = N(N−1)/(M k)[ln(M(N−1))+γ+o(1/L)].
Write ρ=M/N. For density in any fixed compact subinterval (0,1), this equals
    f_N(ρ)+o(1/L),
    f_N(ρ)=[2L+lnρ+γ]/[ρ(1−ρ)],
uniformly, since (N−1)/N=1+O(1/N) and ln(1−1/N)=O(1/N). Global optimizers stay in compact interior and tend1/2: at ρ nearest1/2 expression ~8L. If density tends0 or1, ln Q≥ln(N−1)∼L, prefactor asymptotic ≥1/[ρ(1−ρ)], so S/L→∞. Any subsequential limit in (0,1) has S/L→2/[ρ(1−ρ)], unique minimum8 at1/2. This uses the actual uniform asymptotic, no formal optimization of false finite Eq(1).

For ρ in a small fixed neighborhood of1/2, f_N is strictly convex with f_N''≥c L by smooth expansion of denominator and bounded derivatives of lnρ. Derivatives at1/2:
    f_N'(1/2)=8,   f_N''(1/2)=64L+O(1).
Thus the continuous local minimizer ρ_N^0 satisfies
    ρ_N^0=1/2−1/(8L)+O(1/L²),
by Taylor derivative (first show displacement O(1/L) from strong convexity and slope8). Expand function about1/2 with displacement δ:
    f_N(1/2+δ)=8L+4(γ−ln2)+8δ+(32L+O(1))δ²+O(L|δ|³).
At minimizer δ=−1/(8L)+O(L^-2), get minimum
    f_N(ρ_N^0)=8L+4(γ−ln2)−1/(2L)+O(L^-2).
Nearest grid point m/N differs O(1/N), f_N excess O(L/N²). Uniform actual objective error o(1/L). Comparing global discrete optimizer to this grid point gives f_N(ρ*)−f_N(ρ_N^0)≤o(1/L); strong convexity in fixed neighborhood yields c L(ρ*−ρ_N^0)^2≤o(1/L), so |ρ*−ρ_N^0|=o(1/L). This proves both (2) uniformly over ties. No finer discrete optimizer equality.

Source comparison: finite complete-network identity is false; source optimal density leading 1/2 valid and our result agrees with its asymptotic approximation. Indeed source E C^src=(N−1)^2/k H_Q gives a E C^src=(1−1/N) H_Q=ln Q+γ+O(L/N), also consistent within our mean precision; do not claim asymptotic disagreement. Distinct contributions are exact finite disproof, actual (not independent coupon ansatz) joint missing-coupon survival all densities, Gumbel/Poisson limit, sharp optimal density and minimum derived from rigorous true-process mean. No arbitrary graph or physical engineering performance claims.
