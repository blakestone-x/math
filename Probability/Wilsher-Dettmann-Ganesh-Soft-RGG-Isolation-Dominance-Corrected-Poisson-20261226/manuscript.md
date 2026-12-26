# Connectivity from a single backbone in one-dimensional soft random geometric graphs

Mathematical research note, 26 December 2026. Independently internally audited; not externally peer-reviewed. Publication priority remains provisional. This theorem answers the monotone, unbounded-support isolation-dominance question in Wilsher, Dettmann and Ganesh (2020), and its periodic version highlighted as open in their 2023 sequel. It also identifies a finite-domain tail correction needed for the sequel's stated isolation limit under merely integrable H. This is not an accepted erratum and does not assert the isolation-dominance result for arbitrary nonmonotone connection kernels.

## 1. Source, model, and claims

Let H:[0,infinity)→[0,1] be measurable, nonincreasing, integrable and nonzero, with unbounded support. In the monotone case this ensures H(t)>0 for every finite t (modifying point values on a null set would not change this graph law). Write

    I = integral_0^infinity H(t) dt,
    I2 = integral_0^infinity H(t)^2 dt,
    q = I2/I < 1.

The strict softness inequality is automatic from monotonicity, integrability and positive unbounded support, but we state it explicitly. Let the vertices be a unit-intensity Poisson point process on [0,L], with either line distance or circular distance (identifying 0,L), and give each unordered pair xy an independent edge with probability h_L(x,y)=H(dist(x,y)/R_L). Assume throughout

    R_L ~ log L/(2I)     as L→infinity.

Our first result is robust to the exact additive centering of R_L.

**Theorem 1 (isolation dominance).** With probability tending to one, there is a connected component containing every nonisolated vertex of the graph, and its size is at least the total number of vertices minus O(L/log L). In particular, on either the line or the circle,

    P(graph disconnected, N_iso=0) → 0,

where N_iso is the number of degree-zero vertices. No other obstruction survives at this scale.

Wilsher, Dettmann and Ganesh, *Connectivity in One-Dimensional Soft Random Geometric Graphs*, arXiv:2007.06301, Physical Review E 102 (2020), 062312, §5 Assumption B imposes exactly monotone decreasing unbounded-support H for its uncrossed-gap result. Its conclusion §6 (PDF p.18, printed p.18) explicitly leaves open whether isolated nodes dominate all other forms of disconnection. The 2023 sequel *The distribution of the number of isolated nodes in the 1-dimensional soft random geometric graph*, arXiv:2202.08044, Statistics and Probability Letters 193 (2023), 109695, p.2 immediately following Theorem 1, explicitly leaves the periodic isolation-dominance question open, under the additional unbounded-support condition. The theorem here addresses the positive monotone family, not a stronger conjecture allowing arbitrary nonmonotone H with gaps in its support.

For the circle define the actual mean degree as seen from a Palm point,

    A_L = 2 R_L integral_0^{L/(2R_L)} H(t) dt,
    A_{2,L} = 2 R_L integral_0^{L/(2R_L)} H(t)^2 dt,
    mu_L = L exp(-A_L).

Note A_L/log L→1 and A_{2,L}/A_L→q.

**Theorem 2 (corrected circle window).** If mu_L→mu∈[0,infinity), N_iso converges in total variation to Poi(mu); if mu_L→infinity, N_iso/mu_L→1 in probability. For all such R_L, possibly with oscillating mu_L,

    P(graph connected) − exp(-mu_L) → 0.

In particular the conventional source scaling R_L=log(tau L)/(2I), tau>0, yields the claimed exp(-1/tau) value when

    (log L) integral_{L/(2R_L)}^infinity H(t) dt → 0.       (1)

Without (1), even positive monotone soft H can have a different critical-window limit. We give explicit examples in §5.

The proof of Theorem 2 uses monotonicity to bound the long-distance product overlap. No asserted correction for arbitrary nonmonotone H, no accepted erratum claim, and no numerical simulation is needed.

## 2. Constructing a connected backbone

Fix a small constant delta in (0,1), to be chosen in §3; put a=1−delta. Choose a large constant B>0 depending on I, then partition the domain, line or circle, into m=ceil(L/(B R_L)) consecutive blocks of equal length b=L/m. For large L,

    B R_L/2 ≤ b ≤ B R_L.

In particular b is of order log L. Take B sufficiently large that the Poisson occupancy of every block lies in [b/2,2b] with probability tending to one. Indeed, for Poi(b), the two bad-tail probabilities sum to at most 2 exp(-c0 b) for an absolute c0>0 by Chernoff bounds. Since b~ B log L/(2I), B can be fixed so c0 b≥3 log L eventually; the union of at most O(L/log L) failures tends to zero.

Generate the independent edges in two phases. Within any one block, or across two immediately neighboring blocks (including the wraparound neighbors on the circle), put an edge in phase one with probability p1(x,y)=delta h_L(x,y). Do not use phase one on any other pair, i.e. p1=0 there. Independently for each pair and of all first-phase randomness, sample a second-phase edge with probability

    p2(x,y) = (h_L(x,y)−p1(x,y))/(1−p1(x,y)).

The final graph is the union of both phases, having exactly the specified independent edge probabilities. In every case

    p2(x,y) ≥ a h_L(x,y),

and for all pairs not used in phase one, p2=h_L. The denominator is positive since p1≤delta<1.

All within-block or neighboring-block distances are at most 2 B R_L. Hence all phase-one probabilities there are bounded below by a strictly positive constant

    p_* = delta H(2B)>0.

This constant can be tiny, but is independent of L.

First expose only the phase-one within-block edges, conditioning on the entire point set. In any block containing u∈[b/2,2b] vertices, the probability that a fixed subset of k≤u/2 vertices has no phase-one edge to its complement is at most (1−p_*)^{k(u−k)}. Choose an integer K sufficiently large, depending only on B,H,delta as follows. By the union bound, the probability that there is such a cut with K≤k≤u/2 is at most

    sum_{k=K}^{floor(u/2)} binom(u,k) exp(-p_* k u/2)
    ≤ sum_{k=K}^infinity (u exp(-p_* u/2))^k.

There is a fixed c1>0 with u exp(-p_* u/2) ≤ L^{-c1} for all large L uniformly over u∈[b/2,2b], because b is a fixed positive multiple of log L. Fix K large enough that c1 K>3. The cut probability is O(L^{-3}), uniformly over all blocks and admitted point configurations.

When there is no such cut and u≥4K, there is a unique connected component missing fewer than K vertices. Indeed, if the largest component has size >u/2 but misses at least K vertices, its complement is a forbidden cut. If all components have size≤u/2 and one has size≥K, that component is a forbidden cut. If all have size<K, the union of components taken greedily until its size first reaches K has size<2K≤u/2 and is again forbidden. This covers every case. Let C_i be the largest component in block i (with an arbitrary tie rule on the exceptional event). Conditional on the entire point set and the exposed within-block phase-one edges, now expose all remaining phase-one edges across immediately neighboring blocks. On the good within-block event, |C_i|≥b/2−K. The conditional probability that some neighboring pair C_i,C_{i+1} has no first-phase edge between them is at most

    m exp(-p_* (b/2−K)^2)=o(1).

Thus with probability 1−o(1) the event G_L holds: every block has the specified occupancy and its C_i misses fewer than K vertices, and every consecutive pair of C_i has at least one joining phase-one edge. This includes the line endpoints without requiring a wraparound join. The union C=union_i C_i is then a connected backbone in the final graph, and at most K vertices per block lie outside it, i.e. at most K m=O(L/log L) in total.

We will only use the backbone on G_L. Importantly, the entire point set and first-phase edges determine G_L and C; no second-phase edge has been exposed. All second-phase edges remain conditionally independent, and their probabilities are the original deterministic functions of their pair locations.

## 3. No nontrivial component can avoid the backbone

We first establish a uniform missing-point correction. On G_L, for every x in the domain,

    sum_{z notin C} h_L(x,z) ≤ K C_H,                    (2)

where C_H depends only on B,H. Indeed, there are fewer than K omitted vertices in each block. At most a fixed number of blocks meet each distance layer of width b from x; a block m steps away has minimum distance at least (m−1)b. This statement holds on the line and on each of the two directions around the circle, stopping at its maximal circular distance. Thus the left side is bounded by a constant times K sum_{j≥0} H(j B/2). This series is finite by monotonicity, since its terms for j≥1 are bounded by (2/B) times the integral of H over [(j−1)B/2,j B/2]. This proves (2), with no random occupancy factor.

Condition on the entire point configuration and all exposed phase-one edges. For distinct x,y outside C on G_L, the conditional probability that both have no second-phase edge to C is

    product_{z in C} (1−p2(x,z))(1−p2(y,z))
      ≤ product_{z in C} (1−a h_L(x,z))(1−a h_L(y,z)).

For h∈[0,1], concavity of log gives log(1−a h)≥ h log(1−a), since 1−a>0. By (2), completing the last product to one over the entire sample excluding x,y increases its reciprocal by at most a deterministic constant over G_L. More precisely,

    product_{z in C} (1−a h_L(x,z))(1−a h_L(y,z))
      ≤ C0 product_{z distinct from x,y}(1−a h_L(x,z))(1−a h_L(y,z)),      (3)

where C0=exp(2K C_H |log(1−a)|) is finite and does not depend on the sample or L. This step is the reason for building a backbone that misses a bounded number per block, rather than merely a fraction.

If x,y are in blocks that are neither identical nor neighboring, their mutual edge was not exposed in phase one, has probability exactly h_L(x,y) in phase two, and is conditionally independent of all their second-phase edges to C on the event x,y outside C. If they are in the same or neighboring blocks, we do not need to bound the conditional probability of their mutual edge: we simply upper bound it by one and note their distance is at most 2 B R_L. Consequently the conditional expected number of unordered pairs xy on G_L such that x,y outside C, neither is connected by a final edge to C, but their mutual final edge is present, is bounded by

    C0 sum_{x<y} W_L(x,y)
              product_{z distinct from x,y}(1−a h_L(x,z))(1−a h_L(y,z)),     (4)

where

    W_L(x,y) = 1{dist(x,y)≤2B R_L} + h_L(x,y).

Here we discarded the condition of no first-phase edge to C (an upper bound only) and the indicator of outside-C pair after applying (3) for such pairs. Equation (4) is used only as a bound for the random count times 1_{G_L}; on G_L^c that product is zero. It involves only the point locations, no first-phase dependence. In particular no conditioning of the Poisson point process on G_L occurs below.

The multivariate Mecke formula and the Poisson generating functional now bound the unconditional expectation of this count times 1_{G_L} by

    (C0/2) integral integral W_L(x,y) exp(-J_L(x,y)) dx dy,               (5)

with the integrals over the domain and

    J_L(x,y)= integral [a h_L(x,z)+a h_L(y,z)−a^2 h_L(x,z)h_L(y,z)] dz.

This is exact Palm evaluation of the completed product on the right of (4), under two inserted points x,y; because neither x nor y occurs in the product, there is no self-edge or mutual-edge factor accidentally included.

For the circle, translation invariance gives integral h_L(x,z) dz=A_L, integral h_L(x,z)^2 dz=A_{2,L}. Cauchy–Schwarz yields

    J_L(x,y) ≥ 2a A_L − a^2 A_{2,L}
             = (2a−a² q+o(1)) log L,

uniformly over x,y. Because q<1, choose delta>0 sufficiently small that c_*:=2a−a² q>1. This also fixes the earlier p_* and K. For every x, integral W_L(x,y)dy is at most 4 B R_L+2 I R_L=O(R_L). Thus (5) is O(L R_L L^{-c_*+o(1)})=o(1).

For the line, let D_L=R_L(log L)^2; for large L, D_L<L/2. If both x,y are at distance at least D_L from both endpoints, their h-integrals are at least 2R_L integral_0^{D_L/R_L} H=(1−o(1))log L, and their squared h-integrals are bounded by 2R_L I2. The same lower bound on J and same o(1) result follow for those pairs. For the remaining pairs at least one of x,y is in the union of the two endpoint strips of length D_L. For every x on the line, its connection integral is at least R_L integral_0^{L/(2R_L)} H=(1/2+o(1))log L, since one side has at least length L/2. The integrand defining J dominates a h_L(x,z), because the other term equals a h_L(y,z)(1−a h_L(x,z))≥0. Thus J_L(x,y)≥(a/2+o(1))log L uniformly. With integral W_L(x,y)dy=O(R_L) also on the line, these boundary pairs contribute at most O(D_L R_L L^{-a/2+o(1)})=o(1), since D_L and R_L are polylogarithmic. This covers both adjacent and very distant endpoint pairs without assuming finite support or a polynomial kernel tail.

Markov's inequality applied to (5) implies that with probability 1−o(1) no such pair exists, and G_L itself holds with probability 1−o(1). On the intersection, any connected component disjoint from C that has at least two vertices must contain an edge xy with both endpoints outside C and both having no edge to C, contradicting the preceding bound. Hence all components outside the backbone-containing component are singleton isolated vertices. The backbone contains all but O(L/log L) vertices, and has more than one vertex for large L on G_L. This proves Theorem 1.

## 4. Poisson law built from exact finite-domain mean

We now work on the circle and use no graph decomposition. Under one-point Palm, isolation means absence of all incident edges, so the Poisson generating functional gives exactly

    E N_iso = L exp(-A_L)=mu_L.

For every fixed integer k≥1, the k-fold Mecke formula and independent edges give the factorial moment identity

    E[(N_iso)_k] =
        integral_{[0,L]^k} product_{i<j}(1−h_L(x_i,x_j))
          exp(-V_L(x_1,...,x_k)) dx_1...dx_k,                        (6)

where (N)_k=N(N−1)...(N−k+1), and

    V_L(x_1,...,x_k)= integral [1−product_{i=1}^k(1−h_L(x_i,z))] dz.

The first product is the absence of mutual edges among the inserted vertices; the exponent is their absence of all edges to the residual independent Poisson point process.

Again put D_L=R_L(log L)^2. If circular distance d(x,y)≥D_L, triangle inequality implies for every z that at least one of d(x,z),d(y,z) is ≥D_L/2. Hence by monotonicity

    integral h_L(x,z)h_L(y,z) dz
      ≤ 2 A_L H(D_L/(2R_L)) = o(1),                              (7)

uniformly over such separated pairs. Indeed t H(t)≤I for all t>0, so the right side is O(log L/(log L)^2). Their direct edge probability is also o(1). For tuples whose pairwise distances all exceed D_L, union Bonferroni pointwise gives

    k A_L − sum_{i<j} integral h_i h_j ≤ V_L ≤ k A_L.

By (7), the exponent equals k A_L+o(1) uniformly and the first product in (6) equals 1+o(1). The volume of these tuples is L^k(1+O_k(D_L/L)). Thus their contribution to (6) is mu_L^k(1+o(1)).

For the other tuples, partition the k inserted labels into clusters by taking connected components of the graph joining two labels whenever their circular distance is≤D_L. Say there are j clusters, of which m≥1 have size at least two. For a singleton cluster, integrate its connection function to obtain A_L. For a multi cluster, select any two distinct labels, whose union probability integral is at least

    2 A_L − A_{2,L}

by Cauchy–Schwarz; adding more labels cannot reduce it. For different clusters every pair of labels is separated by >D_L, so (7) and Bonferroni give

    V_L ≥ (j−m) A_L + m(2 A_L−A_{2,L}) − o(1)
         = [j + m(1−q+o(1))] log L,                           (8)

with uniform error for each fixed k. To check the first inequality explicitly, for each cluster C define f_C(z)=1−product_{i in C}(1−h_i(z)); total union probability is 1−product_C(1−f_C(z)). Its integral is at least sum_C integral f_C minus sum_{C≠C'} integral f_C f_C'. The latter overlaps are bounded by sums of pair products h_i h_j and vanish uniformly by (7).

For any fixed cluster partition, there are at most C_k L^j D_L^{k−j} tuples realizing it in Lebesgue volume. To see this, choose one root coordinate per cluster freely; choose a spanning tree of the corresponding within-cluster graph (at most a constant depending on k possible forests), and integrate each remaining coordinate within circular distance D_L of its parent, a set of length≤2D_L. Ignoring the separation constraints can only enlarge volume.

Combining this with (8) and bounding the mutual-edge product by one gives for all tuples with j clusters and m nonsingleton clusters an integral of at most

    C_k L^j D_L^{k−j} L^{-j-m(1−q)+o(1)}
      ≤ C_k D_L^k L^{-(1−q)+o(1)}=o(1).

There are finitely many partitions for fixed k. We have proved

    E[(N_iso)_k] = mu_L^k (1+o(1)) + o(1)                         (9)

whenever R_L~log L/(2I), including scales at which mu_L tends to infinity subpolynomially. For k=1 use the exact expression instead.

If mu_L→mu finite positive, (9) gives all Poisson factorial moments. Ordinary moments are finite linear combinations of factorial moments. The Poisson law is moment determinate (its mgf is entire), and the moment convergence theorem gives weak convergence. For distributions on the nonnegative integers, weak convergence to an integer-valued law implies total variation convergence: point probabilities converge individually (use intervals around each integer) and tightness controls the tail. If mu_L→0, Markov gives total variation convergence to Poi(0). If mu_L→infinity, take k=2 in (9); variance is o(mu_L²)+mu_L+o(1), so Chebyshev gives N_iso/mu_L→1 in probability and P(N_iso=0)→0.

In all cases with a limit of mu_L in the extended nonnegative real line, P(N_iso=0)−exp(-mu_L)→0. For arbitrary sequences of mu_L, every subsequence has a further subsequence with such an extended limit, proving the same difference converges to zero without any convergence assumption on mu_L. Theorem 1 shows that graph connectivity and N_iso=0 differ with probability o(1) (the sample of size≤1 has probability o(1), so conventions for these cases do not matter). This proves Theorem 2.

## 5. Exact tail correction and counterexamples to a literal source asymptotic

At the source scaling R_L=log(tau L)/(2I),

    A_L = log(tau L) − (log(tau L)/I) integral_{L/(2R_L)}^infinity H(t) dt,

and therefore

    mu_L=(1/tau) exp((log(tau L)/I) integral_{L/(2R_L)}^infinity H(t) dt).    (10)

Thus condition (1) suffices for mu_L→1/tau, recovering the intended source limit and, by Theorem 1, proving the previously open matching lower connectivity bound for the stated kernel family.

The 2023 paper's Theorem 1 assumes merely integrable H with strict softness I2<I and states Poi(1/tau) at exactly that scaling. Its proof of Lemma 1 displays the exact expectation (the equations preceding its (3)), then uses convergence of the integral alone to infer convergence of the isolated mean. Formula (10) shows this requires controlling the integral error at the faster rate o(1/log L). We do not infer a distributional failure from an expectation alone: Theorem 2 independently proves the actual distributional limit for the following monotone examples.

Take

    H(t) = c/[(e+t)(log(e+t))²],      0<c≤1.

It is positive, strictly decreasing, integrable, with 0<H<1 everywhere, and I=c by direct integration. Its tail mass beyond u is c/log(e+u). At the above source scaling, (10) gives

    log(tau mu_L)=log(tau L)/log(e+L/(2R_L))→1.

Consequently N_iso converges in total variation to Poi(e/tau), not Poi(1/tau), and the true limiting connectivity probability is exp(-e/tau).

More generally, for any alpha∈(0,1), H(t)=c/[(e+t)(log(e+t))^{1+alpha}] has I=c/alpha and tail mass (c/alpha)(log(e+u))^{-alpha}. The exponent in (10) grows like (log L)^{1−alpha}→infinity; N_iso/mu_L→1 in probability and connectivity probability tends to zero, despite this being the nominal critical window of the uncorrected statement.

A uniform parameterization that avoids the issue is the actual Palm mean-degree window A_L=log(tau L), rather than replacing its finite-domain integral by I. For positive nonincreasing unbounded-support H, as R varies from 0 to infinity, A_L(R)=integral_{0}^L H(dist(0,z)/R) dz is continuous by dominated convergence away from the countably many discontinuities of H (all affected z have zero Lebesgue measure). It starts from zero and tends to L H(0+) positive proportional to L. Thus the equality has a solution for large L. For any such solution R=R_L, necessarily R_L~log L/(2I): if R_L/L did not tend to zero, A_L≥cL along a subsequence by positivity, contradicting A_L=log(tau L). Therefore the finite integral to L/(2R_L) tends to I and A_L~2I R_L. Theorem 2 then gives the corrected full critical-window law exactly for every H in this monotone unbounded-support family.

No source correction is claimed as published or accepted; this is a rigorous proposed correction and a full connectivity theorem under explicit conditions.

## 6. Priority and source record

Primary sources directly checked 2026-12-26:
- Wilsher, Dettmann and Ganesh, arXiv:2007.06301 (2020), https://arxiv.org/pdf/2007.06301, §3 definitions of isolation and uncrossed gaps; §5 Assumption B PDF p.14; §6 concluding open isolation-dominance question PDF p.18; source Conjecture 4.1 is a separate isolation law.
- Same authors, arXiv:2202.08044 (2022 preprint, 2023 journal), https://arxiv.org/pdf/2202.08044, p.2 assumptions I<infinity, I2<I and exact Theorem 1 circle model/scaling; p.2 following theorem explicitly leaves tightness of connectivity upper bound open under additional unbounded support; p.3 Lemma 1 displays expectation and inference (3).

Conventional title/author/source and exact one-dimensional soft-RGG connectivity searches retrieved the 2020/2023 papers, Penrose 2016 for higher dimensions, and related stochastic geometry references, but no matching proof of the full one-dimensional isolation dominance. The user's math repository exact source search for 2007.06301 returned no result before this work. Other direct prior-art routes are not asserted as checked. Priority remains provisional; the internal mathematical audits do not establish priority or constitute external peer review. The existing work on Poisson isolation is explicitly credited; the new proof concerns connectivity from a bounded-omission backbone and a corrected finite-domain centering law.
