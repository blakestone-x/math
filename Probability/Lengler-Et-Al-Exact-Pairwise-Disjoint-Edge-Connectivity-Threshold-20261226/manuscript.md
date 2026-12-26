# Exact connectivity threshold for pairwise nonadjacent-edge independence

Research manuscript, 26 December 2026. Independently internally audited; definitive novelty and external peer review remain pending.

## 1. Source and theorem

J. Lengler, A. Martinsson, K. Petrova, P. Schnider, R. Steiner, S. Weber, E. Welzl, *On connectivity in random graph models with limited dependencies*, Random Structures & Algorithms (2024), DOI 10.1002/rsa.21220, arXiv:2305.02974v2 (https://arxiv.org/pdf/2305.02974). Definition 1 requires pairwise independence only for edges with disjoint endpoints. Section 1.2 defines ρ_pw(n) as infimum of the uniform marginal lower bound p that implies strictly positive probability of graph connectivity for every distribution satisfying that condition. Theorem 7 and Lemmas 20–21 give
  1−2/n−Θ(n^(−2)) ≤ ρ_pw(n) ≤ 1−2/n.
Their lower construction mixes a uniformly random isolated-vertex clique and a perfect matching. We determine this threshold exactly for every n; no claim about other, stronger independence conditions.

Theorem. For n≥2,
  ρ_pw(2)=0,
  ρ_pw(3)=1/3,
  ρ_pw(4)=√2−1,
  ρ_pw(5)=1/√5,
  ρ_pw(n)=1−2/(n−2) for n≥6.
For n=1 the graph is connected deterministically and the threshold is zero. Every threshold is attained by a distribution that is always disconnected for n≥2, so at the exact threshold connectivity need not occur. Above it connectivity occurs with positive probability. For n≥7 the extremizer at threshold is unique: with probability [2/(n−2)]² choose the empty graph, otherwise choose a uniformly random isolated vertex and put a clique on all remaining vertices.

## 2. Reduction to equal edge marginals

Suppose G on [n] is always disconnected, with edge indicators X_e pairwise independent for disjoint e,f. Let p_*:=min_e P(X_e=1). If p_*=0 the desired upper bounds on this minimum are trivial. Otherwise independently of G and each other retain edge e with probability p_*/P(X_e=1) conditional on its presence. Equivalently multiply X_e by independent Bernoulli retention B_e. All new edge probabilities equal p_*, disjoint-edge independence survives because (X_e,B_e) and (X_f,B_f) are independent, and the resulting graph G' is still always disconnected. Hence it suffices to bound p for common edge probability p. No assumption of exchangeability or full pairwise independence for incident edges is needed.

Write H for the complement of G', q=1−p, M=n(n−1)/2, N=3 binom(n,4)=n(n−1)(n−2)(n−3)/8 when n≥4. Let m=|E(H)| and T be its number of unordered pairs of distinct disjoint edges. Since missing-edge indicators have probability q and are independent for disjoint pairs,
  E m=Mq, E T=N q².                                             (1)
Every realization G' is disconnected, so some nonempty proper component cut has no original crossing edges and H contains all edges across that cut. Thus m≥n−1 always.

## 3. Sharp deterministic envelope of disjoint edge-pair count

Claim. For every complement H of a disconnected graph on n≥4 vertices,
  T ≤ C_n(m−n+1),                                                (2)
where C_4=2, C_5=3, and C_n=n(n−3)/4 for n≥6. These constants are sharp: the complement of K_{n−1}⊔K1 is a star with (m,T)=(n−1,0); for n=4,5 complement K_{2,n−2} has slope 2 or 3 respectively, and for n≥6 complete H=K_n attains slope C_n.

First, in every simple graph H on n vertices,
 T=binom(m,2)−Σ_v binom(deg_H(v),2)
  ≤ (n−4)m²/(2n)+m/2 =: B_n(m).                                 (3)
Indeed adjacent distinct edges share exactly one endpoint; sum degrees=2m, and sum squared degrees≥4m²/n by Cauchy–Schwarz. In particular B_n(M)=N exactly.

If G' has no isolated vertex, then each component has at least two vertices, and at least one component has size k∈[2,n−2]. Hence m≥k(n−k)≥2(n−2). If G' contains an isolated vertex, H contains an (n−1)-edge star centered there. For r=m−n+1, the disjoint pairs among star edges number zero; each extra edge misses the center and can pair disjointly with exactly n−3 star edges; pairs among extra edges number at most binom(r,2). Hence
  T≤r(n−3)+binom(r,2).                                           (4)

For n≥7 and m<2(n−2), G' must have isolated vertex by the component-size observation, so (4) applies. Since integer r≤n−4, its right side divided by r when r>0 is at most (n−3)+(n−5)/2=(3n−11)/2. This is strictly smaller than n(n−3)/4 because n²−9n+22>0 (discriminant −7). At r=0 both sides zero. 

For n≥7 and m≥2(n−2), the quadratic
  g_n(m)=C_n(m−n+1)−B_n(m)
is concave in m. It vanishes at M because C_n=N/(M−n+1). At m_l=2(n−2), multiplying by 4n gives
  4n g_n(m_l)=n^4−14n³+69n²−152n+128
              =(n−7)^4+14(n−7)^3+69(n−7)^2+128(n−7)+44>0.
Thus g_n(m)≥0 throughout [m_l,M], strictly positive except at M. By (3), this proves (2) for n≥7 and characterizes equality: either m=n−1 (isolated vertex and no extra edges, hence H is star), or m=M (H complete). No other realization is equality.

For n=6, m<8 still uses (4), with same strict bound for r>0. For 9≤m≤15 use g_6 concavity: g_6(9)=g_6(15)=0 and nonnegative between. For m=8, if isolated vertex in G', (4) with r=3 gives T≤3·3+3=12≤(9/2)·3=13.5. Otherwise G' has no singleton component, so the cut argument with m=8 forces exactly one complete 2-by-4 cross cut in H and no further edges (a component of size 3 would require 9 missing edges; components of size2 yield cross8). Then H=K_{2,4}, T=2 binom(2,2)binom(4,2)=12. This proves n6. At m=9 equality may additionally occur for H=K_{3,3}; no uniqueness asserted at n6.

For n=5, m=4 or5 implies isolated vertex and (4) gives T=0 or at most2, bounded by 3(m−4). At m=6, (3) gives T≤6.6, so integer T≤6. For m∈[7,10], 3(m−4)−B_5(m) is concave with endpoint values 0.6 and 3, hence positive. This proves n5. For n=4, m=3 implies isolated vertex (otherwise m≥4), and (4) gives T=0. For m≥4, (3) gives T≤m/2≤2(m−3) directly. Thus n4. Claim proved.

As independent consistency check, enumerate all 2^M original graphs for n=4,5,6, keep disconnected ones by breadth-first search, compute complement m and disjoint edge pair count T. Counts respectively 26,296,6064 disconnected graphs. Maximum T/(m−n+1) at m>n−1 was respectively 2/1,6/2,18/4. Equality at m>n−1: n4 three labeled graphs m4, n5 ten labeled graphs m6, n6 ten labeled graphs m9 and one m15. This exhaustive small-order check independently matches the symbolic proof and is not a dependency for n≥7.

## 4. Sharp upper bounds on disconnected distributions

Take expectation in (2) and use (1):
  N q² ≤ C_n(M q−n+1).                                          (5)
For n≥6, C_n=N/(M−n+1). Divide by N>0:
  q² ≤ [M q−(n−1)]/[M−(n−1)] = (nq−2)/(n−2).
Equivalently (q−1)((n−2)q−2)≤0. As 0≤q≤1, this implies q≥2/(n−2) (including q=1); thus p≤1−2/(n−2).

For n=5, M=10,N=15,C=3, (5) reads 15q²≤30q−12, or (q−1)²≤1/5. Hence p=1−q≤1/√5. For n=4, M=6,N=3,C=2, (5) reads 3q²≤12q−6, or (q−2)²≤2; hence q≥2−√2 and p≤√2−1.

For n=2, any positive marginal on the only edge implies connectivity with positive probability. For n=3, no two edges are disjoint, so there are no independence conditions. A disconnected graph has at most one edge; min edge probability ≤1/3 by expectation, attained by a single uniformly random edge. Combined with thinning, these give upper bounds for the thresholds.

## 5. Exact matching constructions

For n≥6 define q=2/(n−2), w=q². Let G be empty with probability w and otherwise choose isolated vertex i uniformly from [n] with all other vertices forming K_{n−1}. Both cases disconnected. For each edge, missing probability w+(1−w)·2/n=q (using q²=(nq−2)/(n−2)). For any pair of disjoint edges, both are missing only in the empty-graph case: a single isolated vertex cannot be in both disjoint edges. Thus probability both missing=w=q², which is equivalent to independence for the two Bernoulli missing variables and hence for present variables. The lower bound matches the previous upper bound for every n≥6, odd and even.

For n=4 or5, set q=2−√2 (n4) or 1−1/√5 (n5) respectively. On one regime use random isolated vertex clique as before, whose complement has m=n−1,T=0. On the other regime choose uniformly random two-element subset S and put cliques on S and its complement, with no crossing edges. Then H=K_{2,n−2}, so m=2(n−2), T=2 binom(n−2,2) = C_n(n−3). Choose the latter regime with probability
  w=(M q−n+1)/(n−3) ∈(0,1).
Indeed n4 gives q=0.5858..., Mq∈(3,4); n5 gives q=0.5528..., Mq∈(4,6). Algebraically the first follows 3<12−6√2<4 (4/3<√2<3/2); second follows 4<10−2√5<6 (2<√5<3). Hence E m=Mq exactly, and by (5) equality E T=w C_n(n−3)=Nq². Both regimes are invariant under vertex relabeling, so for any edge and disjoint pair missing probabilities are E m/M=q and E T/N=q². Therefore pairwise disjoint-edge independence holds, and both graphs always disconnected. Lower bounds match. The n2 empty and n3 single edge examples complete all orders.

## 6. Uniqueness at n≥7 threshold

Under common marginal p, if p=1−2/(n−2), then (5) is equality and deterministic envelope nonnegative slack must be zero almost surely. By §3 equality cases, every H is a star or complete, i.e. every G is isolated-vertex clique or empty. For each two disjoint edges missing together iff G empty, hence its weight w=q². Conditioned on not empty let s_i be probability of which vertex is isolated. Uniform edge marginals imply s_i+s_j constant over all i≠j since q=w+(1−w)(s_i+s_j). For n≥3 this forces s_i=1/n. Thus unique among common-marginal laws.

Even with only minimum marginal p, if p equals the threshold then thinning in §2 yields this unique law. For each original graph with positive probability, all its present edges have positive retention probabilities (and p>0), so there is positive chance it survives intact. Since thinned law has support only empty or isolated-vertex clique, original law also does. If an edge e had marginal p_e>p, with positive probability it is present in original G, necessarily in an isolated-vertex clique. Thinning has positive conditional probability to delete e alone and retain all other present edges. That produces neither empty nor isolated-vertex clique (n≥7); contradiction. Thus p_e=p for every edge and original law itself equals the unique model above.

No equality classification is claimed at smaller n. 

## 7. Prior and scope

Primary source arXiv:2305.02974v2 §1.2, Theorem7 and Lemmas20–21 verified 2026-12-26. Their lower model mixes a random isolated-vertex clique with a perfect matching for even n, achieving the correct order n^-2 below the upper expectation bound, and uses monotonicity to extend order to odd n. The present exact finite-n threshold uses a different optimal mixture (empty rather than perfect matching for n≥6) and a sharp disjoint missing-edge count envelope. The source already knows limiting threshold 1; this is a precise finite-size completion, not a new asymptotic order. 

Conventional searches for exact source ID, author names, pairwise nonadjacent independence and exact n−2 threshold returned the source paper and its limits, but no exact formula above. Specialist prior art not exhaustively checked; no first-priority or external review claim. Stronger matching independence, edge-subgraph independence and coloring models remain outside the theorem; our two-regime construction is not asserted to satisfy those stronger forms.
