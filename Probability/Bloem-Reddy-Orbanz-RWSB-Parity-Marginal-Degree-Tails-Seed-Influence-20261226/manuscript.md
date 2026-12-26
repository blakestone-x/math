# Size-biased random-walk graph growth: exact parity obstruction to the return hypothesis, counterexample to the walk-independent limiting marginal, and robust annealed power tails

Candidate proof, 26 December 2026. Benjamin Bloem-Reddy and Peter Orbanz, *Random Walk Models of Network Formation and Sequential Monte Carlo Methods for Graphs*, arXiv:1612.06404v2, JRSS B 80 (2018), 871–898, DOI 10.1111/rssb.12289. We directly inspected the arXiv full source, Algorithm 1, Theorems 3.3 and 3.4, Eqs (6), (8), (35), (41), and the journal-indexed first-theorem discussion. The final publisher full article URL was not directly accessible in the current source tool; theorem and equation numbering below refers to the complete public arXiv source. Search for source/title/authors + self-loop/marginal theorem correction yielded the original papers, not an exact prior correction. No accepted erratum, absolute priority or external review is asserted.

Distinct from the RWU uniform-start problem companion, this paper treats the source's SIZE-BIASED starting law RWSB. The arXiv source Theorem 3.3 assumes the mean probability of return conditional on each degree tends to zero, and its discussion reports simulations supporting this for Poisson. We prove the hypothesis fails for every walk-length law with positive even mass, including every shifted Poisson with positive parameter. The conditional theorem itself is not disproved, but its applicability in those cases and the corresponding Yule–Simon empirical law fail (already in degree one). We also show Theorem 3.4's stated law-independent conditional limiting marginal moment is false in the presence of even steps, giving its exact positive correction. Nevertheless the annealed empirical survival tail has the same power exponent for every walk-length law, up to constant factors. This distinguishes three logically different statements.

## 1. Model and results

At time t≥1, G_t is a multigraph with t edges, beginning with a single edge. At the next step choose starting vertex from size-biased stationary degree distribution d_v/(2t); with probability α∈(0,1) attach a new vertex, otherwise insert an edge to the terminal vertex of a simple random walk of length K with fixed law P on positive integers. Put β=1−α, a=(2−α)/2∈(1/2,1), ρ=1/a. Let d_v be multigraph degree counting loops twice, SRW with adjacency multiplicities and loop incidences, as in the source's stationary degree measure. Let Q_t(u,v) be the mixed walk transition. Then π_t Q_t=π_t for π_t(v)=d_v/(2t), the source's Lemma 1. The number of vertices N_t=2+Bin(t−1,α) in distribution, with N_t/t→α a.s.

Write L_t=#{v:d_v(t)=1} and J_t=Σ_{v:d_v(t)=1} Q_t(v,v).

**Theorem A.** If P is supported on odd integers, G_t stays bipartite, Q_t(v,v)=0 for every vertex and t, and source hypothesis (6) holds exactly (empty degree classes may be assigned zero sum/ratio). Conversely if P(2ℓ)>0 for some ℓ≥1, there are constants c_1,c_2>0 such that almost surely for all sufficiently large t,

 J_t≥c_1 t,       J_t/L_t≥c_2.                                (1)

Thus condition (6) fails already at degree d=1, even in probability. Actual self-loop edge count has strictly positive asymptotic lower density a.s. Moreover

 liminf_{t→∞} L_t/(αt)>1/(1+a)=ρ/(1+ρ)   a.s.,               (2)

contradicting the degree-one mass of the source's Yule–Simon formula (5) for these walk laws. A shifted Poisson(λ)+1 has P(2)>0 for every λ>0, and hence cannot satisfy the advertised return hypothesis. This is a statement about actual graph dynamics, not a claim that the source's conditional theorem is false when its hypotheses hold.

**Theorem B.** For a vertex born at fixed time s≥2, conditional on its birth at time s (or fixed history G_s containing its newborn degree-one vertex), t^-a d_v(t) converges a.s. and in every finite positive L^p to a nonnegative variable ξ_s. Its second moment conditional on the birth event satisfies the exact series

 E[ξ_s² | birth at s] =
 Γ(s)/Γ(s+2a) [
    2 + Σ_{t=s}^∞ (β/t) E[d_v(t) Q_t(v,v)|birth at s]/B_2(s,t+1)
              ],                                             (3)

where B_m(s,t)=Π_{u=s}^{t−1}(1+ma/u) (empty product 1). The series is finite. Its correction is zero for odd-only P; strictly positive for any P with positive even mass, already by the first term after birth. Since the source's claimed conditional moment formula (41), and stated generalized Mittag–Leffler/Beta marginal in Theorem3.4 Eq(8), do not depend on P and give the no-loop second moment 2Γ(s)/Γ(s+2a), they cannot hold for even-positive P. In particular condition S_3=2 for the third vertex (positive probability α under every P), and compare δ_1 and δ_2. The limiting marginal differs despite identical birth-time law. The existence of normalized degree limits is retained, not disproved.

**Theorem C.** Let U_t be a vertex sampled uniformly at time t. There exist constants c,C,C_0>0 depending only on α, independent of P, such that for every integer k≥1,

 P(d_{U_t}(t)≥k) ≤C k^−ρ for all t≥1,
 P(d_{U_t}(t)≥k) ≥c k^−ρ whenever t≥C_0 k^ρ.                 (4)

Consequently every annealed weak subsequential limiting degree law has survival tail Θ(k^−ρ), with log-log survival exponent −ρ. This does not establish a limit for the empirical measure in probability, a point-mass asymptotic p_k∼c k^−(1+ρ), or equality of leading constants; the fixed-degree Yule–Simon law indeed fails for even laws by (2).

## 2. Positive density of surviving low-degree-parent leaves

We give a graph-adapted proof of (1) rather than assuming a PA degree law from the source. Odd-only P preserves bipartiteness inductively, since a birth connects to a fresh vertex, and an odd-length walk connects opposite bipartition classes. Thus no loop or any odd return is possible. For the converse, a degree-one vertex v with unique neighbor w of degree at most M+1 has probability at least (M+1)^−ℓ to return after precisely 2ℓ steps, by repeating the two-edge backtrack v→w→v ℓ times. Therefore it suffices to show a linear eventual number of degree-one leaves with bounded-degree parents.

Choose fixed integer M≥8/α. Whenever N_t≥α t/2, the number of vertices of degree at most M is at least αt/2−2t/M≥αt/4, since total degree is 2t. Each such vertex has degree at least one. The size-biased starting probability of this low-degree set is thus at least α/8. Conditional probability that the next step is a birth to such a parent is at least b=α²/8>0.

For any fixed existing vertex of degree d at time t, its degree increases iff selected as start or nonbirth terminal. These marginals respectively are π_t(v) and βπ_t(v), since Q_t preserves π_t. Thus the probability of a degree increment is at most their sum a d/t.

Fix a large terminal time T and a small constant ε∈(0,1/4), to be chosen. Starting at u=floor((1−ε)T), mark no pairs initially. As the graph grows from u through T, mark each new leaf and its parent at a birth whose parent has pre-birth degree at most M. Invalidate a mark as soon as either of its two member vertices receives any further edge incidence, at any subsequent step. If a birth to a low-degree parent invalidates a previous mark, first remove the old mark and then add the new mark.

Every active pair consists of a degree-one leaf and a parent whose degree stays at its birth value at most M+1. The pairs are vertex-disjoint: creation includes a brand-new vertex and increases the old parent's degree, thereby invalidating every earlier mark involving that parent. Inductively two active pairs never share a vertex. Hence a new edge invalidates at most two active pairs, one per endpoint (even if a loop occurs, it invalidates no more), while creating at most one. For A_t active pairs at time t, always 0≤A_t≤T−u≤ε T+1. The conditional expected number of invalidations at next step is at most

 (a/t) Σ_{v in active pairs} d_v ≤ a(M+2) A_t/t.

This uses only the increment probability and disjointness. Conditional expected creations are at least b when N_t≥αt/2, irrespective of the existing marks. Consequently, on that event,

 E[A_{t+1}−A_t | F_t] ≥ b − a(M+2)(εT+1)/u ≥ b/2

for u≤t<T, choosing ε sufficiently small in terms of α,M and then T sufficiently large. Let D_t be the increment minus its conditional expectation. It has uniformly bounded absolute value (at most 4 by the −2,1 range, a larger constant is harmless), hence Azuma–Hoeffding implies that Σ_{t=u}^{T−1} D_t<−b(T−u)/4 has probability exp(−c(T−u)). The event that some N_t<αt/2 in this window has probability O(T exp(−c' u)) by binomial concentration and union bound. No conditioning of the martingale on this event is done; the drift lower bound is simply used pathwise on its complement. Summing increments establishes A_T≥b(T−u)/4≥c T except with exp-small probability. Borel–Cantelli for integer T gives eventually a.s. at least cT active leaves at time T.

If P(2ℓ)>0, each such leaf has return probability Q_T(v,v)≥P(2ℓ)(M+1)^−ℓ. Summing gives J_T≥jT eventually a.s. for a positive constant j. Since L_T≤N_T≤T+1, (1) follows. Conditional probability the next step inserts a loop is β Σ_v π_t(v) Q_t(v,v)≥β J_t/(2t)≥β j/2 eventually. Subtract these conditional expectations from loop indicators, obtaining bounded martingale differences whose average tends to zero a.s. (Azuma or square-summable martingale strong law). The positive lower density of actual loops follows.

## 3. Actual degree-one mass is strictly above the Yule–Simon value

For any existing vertex v of degree d, the joint probability that BOTH endpoints of the new nonbirth edge equal v is exactly

 P(Δd_v=2|F_t)=β d Q_t(v,v)/(2t).                            (5)

Its expected increment is exactly a d/t by adding the two marginal endpoint contributions, including when a self-loop increments twice. For degree one, the event of ceasing to be a leaf has probability a/t − β Q_t(v,v)/(2t): subtract the double-counted loop case once from the expected increment. Newborn leaf appears with probability α. It follows exactly that

 E[L_{t+1}−L_t|F_t] = α−a L_t/t+β J_t/(2t).                 (6)

Let M_t=L_{t+1}−L_t minus its conditional mean. It is a bounded martingale difference (at most two leaf losses and one birth). With probability one, t^-1 Σ_{s<t} M_s→0. By §2, βJ_t/(2t)≥βj/2 eventually. Put b'=α+βj/2>α. After a random but finite t_0 the actual recurrence satisfies

 L_{t+1} ≥ (1−a/t)L_t+b'+M_t.

To compare, solve the equality with the same starting value at t_0. Coefficient 1−a/t≥0, so comparison holds inductively. The deterministic sequence b' t/(1+a) is an exact particular solution. The initial homogeneous term divided by t vanishes because its product coefficients are at most one. The noise term divided by t is

 t^-1 Σ_{s=t_0}^{t−1} [Π_{v=s+1}^{t−1}(1−a/v)] M_s →0 a.s.

by Abel summation: the bracketed weights lie in [0,1], are nondecreasing in s; partial sums of M_s are o(s), so the weighted sum is o(t) (finite early terms bounded, late partial sums bounded in absolute value by arbitrary η t and the weight total variation at most one, then η↓0). Random finite t_0 causes no issue because the martingale strong law holds for all deterministic starting indices simultaneously on one full-measure event. It follows liminf L_t/t≥b'/(1+a). Divide by α to prove (2). The source formula (5) has p_1=ρ/(1+ρ)=1/(1+a); our strict inequality excludes it for even P. The conditional theorem assuming (6) remains mathematically distinct.

## 4. Rising factorial moments and the missing loop correction

For a fixed existing vertex let D=d_v(t), Δ=D_{t+1}−D∈{0,1,2}. Equations (5) and EΔ=aD/t give a precise recurrence for rising factorials F_m(x)=x(x+1)...(x+m−1), positive integer m. The first difference is

 F_m(x+1)−F_m(x)=m F_m(x)/x,

and the second forward difference is

 F_m(x+2)−2F_m(x+1)+F_m(x)=m(m−1)F_m(x)/[x(x+1)].

Therefore exactly

 E[F_m(D_{t+1})|F_t]
  = (1+ma/t) F_m(D) + [βm(m−1)/(2t)] Q_t(v,v) F_m(D)/(D+1).  (7)

For m=1 the correction is zero. For m=2 it is β D Q_t(v,v)/t, strictly positive whenever return possible. For every m≥2, F_m(D)/(D+1)≤C_m F_{m−1}(D) for D≥1 (since (D+m−1)/(D+1)≤m), and Q≤1. Divide by deterministic B_m(s,t+1)=Π_{u=s}^t(1+ma/u) and take expectations conditional on the birth at s (or F_s history). Since B_m(s,t)=Γ(t+ma)Γ(s)/[Γ(t)Γ(s+ma)] is uniformly comparable to (t/s)^{ma} for t≥s≥1, induction on m using (7) yields

 E[F_m(D_t)|F_s] ≤ C_m (t/s)^{ma}                            (8)

when D_s=1, with constants depending α,m, not P or s. Base m=1 equality B_1(s,t). For induction the normalized correction sum is bounded by C'_m Σ_{u=s}^\infty (s/u)^a/u ≤C''_m, uniformly s (integral bound plus first term); the initial F_m(1)=m!. This proves (8).

For m=1, D_t/B_1(s,t) is a nonnegative martingale, bounded in every positive L^p by (8) with integer m>p. It converges a.s. and in each finite L^p (choose higher-moment uniform integrability); thus t^-a D_t→ξ_s as claimed. For m≥1, t^-ma E F_m(D_t) tends to E ξ_s^m since lower polynomial terms vanish using (8). In particular normalize (7) for m=2, telescope expectations, and use B_2(s,t)/t^{2a}→Γ(s)/Γ(s+2a), obtaining exactly (3). The series converges by the bound (8) for m=1 and factor 1/t^(2a+1), or the preceding general induction.

For odd-only P, every Q_t(v,v)=0 exactly and the second moment in (3) is 2Γ(s)/Γ(s+2a) (all higher moments follow from (7) without correction). For P(2ℓ)>0, immediately after a birth the newborn vertex has degree one and its parent has finite degree. The return probability at that vertex is at least P(2ℓ)/d_parent^ℓ>0 at time s, hence the first summand in correction (3) is strictly positive, since β>0. This gives a finite, strictly larger second moment for the same birth time than under any odd-only P.

For an especially concrete comparison take s=2 and condition that the third vertex v_3 is born at the second edge step (event S_3=2, with probability α). Then the graph is a path of three vertices, and for newborn vertex v_3 the return probability is at least P(2ℓ)2^−ℓ. The first term inside the correction sum of (3) is at least

 [β P(2ℓ) 2^−ℓ]/[2(1+a)].

No ambiguity about initial seed labels or conditioning on later birth schedules. The asserted walk-independent conditional marginal formula in source Eq(8) and the moment displayed in Eq(41) (put k=2) predicts 2 Γ(s)/Γ(s+2a) for every P. Our conditional second moment exceeds that in every positive-even case. For a fixed s=2 this is a direct counterexample to the claimed marginal formula, not only a gap in its proof. The source's normalization Eq(34) includes an extra positive return term; the inference in Eq(35) that the product has identical leading constant from its individual terms tending to zero misses a finite nontrivial multiplicative factor. Equation (7) avoids guessing this factor by using exact additive expected corrections.

## 5. Uniform all-walk-law annealed degree tails

The first-moment martingale and (8) give, for every vertex born at s (conditional on its birth/history),

 c (t/s)^a ≤ E D_t ≤ C(t/s)^a,  E D_t² ≤ C_2 (t/s)^{2a},

with constants independent of P,s,t. Paley–Zygmund therefore gives P(D_t≥c_0(t/s)^a | birth at s)≥c_1>0 for fixed constants (take c_0 half the lower mean coefficient). For integer k, whenever s≤ t (c_0/k)^ρ this lower threshold is at least k. Count births in this range, each with probability α. Choose C_0 large enough that t≥C_0 k^ρ ensures the range contains at least a constant multiple of t k^−ρ indices s≥2. Since N_t≤t+1, we deduce

 P(d_{U_t}≥k)=E[# vertices of degree≥k /N_t] ≥(1/(t+1))E[# such vertices] ≥c k^−ρ.

For upper bound choose integer m>ρ. By Markov and (8), for a vertex born at s (conditional on its birth) its tail probability is at most min[1,C_m(t/s)^{ma}k^−m]. This also holds for each of the two initial vertices with s=1, degree1. Summing over possible births gives

 E[# vertices degree≥k] ≤ C Σ_{s=1}^t min(1,C_m(t k^−ρ/s)^{ma})
                         ≤ C' t k^−ρ.

The last inequality: put H=t k^−ρ and exponent ma>1. If H≥1, sum s≤H trivially and bound tail by integral of (H/s)^{ma}, O(H); constants C_m can be absorbed into H by a fixed multiplier. If H<1 the sum is O(H^{ma})≤O(H), since ∑ s^−ma<∞. On N_t≥αt/2 divide by that lower bound; the complement probability O(e^-ct) is itself O(k^−ρ) whenever k≤2t, and if k>2t the actual degree tail vanishes (degree≤2t). This proves (4) with constants uniform over P. For subsequential annealed degree laws, finite integer tail probabilities converge by weak convergence on the discrete state space; apply (4) with fixed k and large t to get the limiting tail order. Tightness itself follows either from (4) or the uniform bound on mean degree 2t/N_t. No convergence of fixed-degree counts or exact constant for arbitrary P follows from this argument.

## 6. Source and scope

Primary source arXiv:1612.06404v2, https://arxiv.org/pdf/1612.06404v2, Algorithm 1 pp5–6; p9 Theorem3.3 and Eq(6), p10 Theorem3.4 Eq(8), pp29–30 Eq(35)/(41). Its post-Theorem3.3 text explicitly mentions simulations suggesting condition (6) including Poisson. Final journal DOI10.1111/rssb.12289, Oxford's primary issue index confirms title, pages and DOI; the full publisher article was not directly accessible to our tool, and this note carefully identifies theorem numbering from the complete preprint rather than pretending a final-version section comparison. Indexed journal excerpts also repeat the vanishing-self-loop discussion and size-biased theorem. The proof uses the source's own exact degree-biased stationarity lemma; known martingale normalization and Yule–Simon formula in loop-free case are prior, not claimed new.

The distinctions are essential: (A) a full necessary/sufficient parity classification for the stated return hypothesis and strict failure of the degree-one Yule mass for every even-positive P; (B) a direct contradiction to the source's claimed universal conditional limiting marginal, with exact positive second-moment correction; (C) a robust survival exponent for annealed degree tails without the return condition. We do not claim exact nondegenerate RWU power laws, empirical degree-limit uniqueness for general RWSB, exact constants beyond established bounds, or an accepted erratum. For α=1 loop insertion is absent even when hypothetical P contains even steps, and the marginal correction vanishes; the error statements require β>0 as specified. If a convention allowing K=0 is used, its return is automatically certain and behaves as the even-length obstruction, but source positive lengths suffice.
