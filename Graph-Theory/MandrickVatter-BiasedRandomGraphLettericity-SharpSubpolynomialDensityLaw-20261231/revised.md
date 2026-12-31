# Sharp typical lettericity savings in biased and slowly sparse random graphs

## Abstract

For a graph G, let ℓ(G) be the least alphabet size of a letter representation. Let G have independent edge probability p=p_n∈(0,1), where log(1/min(p,1−p))=o(log n). Write a=−log(p³+(1−p)³). We prove

    n−ℓ(G) = (4+o_P(1)) log(n)/a,

with the same leading law in every fixed positive L^r moment, including expectation. More precisely, explicit upper and lower cutoffs differing by O(a⁻¹ log(log(n)/a+2)) contain the savings with high probability, and bound its expectation up to o(1). For each fixed p this is a logarithmic law with an O(log log n) window. The leading coefficient is controlled by crossing repeated-letter pairs, whose three-edge equality has probability p³+(1−p)³, rather than nested pairs, whose probability is (p²+(1−p)²)². A shared-edge conditional second moment proves that the crossing construction attains the leading entropy bound even for arbitrarily overlapping ordered embeddings.

## 1. Target and statement

C. Mandrick and V. Vatter, *Bounds on the lettericity of graphs*, Electronic Journal of Combinatorics 31(4) (2024), #P4.53, DOI 10.37236/12411, arXiv:2305.02920, https://arxiv.org/abs/2305.02920 , ask about typical savings (p.2), and prove an upper bound in Section 3 through structural restrictions (Propositions 4–5) on the letterings of almost all uniform random graphs and a first moment (Theorem 6). Their Proposition 1 gives the extension of middle-separated paired-letter words to full graph letterings. These are the precise structural antecedents used here.

Our preceding December 31 manuscript, *Sharp typical lettericity savings in the uniform random graph*, settles the sharp leading constant for p=1/2 by a nested-pair second moment with disjoint equality constraints. We credit it fully for that case, including its stronger lower cutoff there. The present manuscript extends the law to every fixed bias and to the varying-probability range below, using a different all-crossing equality and conditional moment estimate. We do not claim that the source explicitly asked for nonuniform random graphs or that the p=1/2 result is new here.

For a graph G=(V,E), a decoder is any subset D of ordered pairs of symbols of a finite alphabet. A word naming the vertices in a linear order represents G if two vertices in positions i<j are adjacent precisely when the ordered pair of their symbols lies in D. The lettericity ℓ(G) is the minimum alphabet size among representations up to isomorphism. Write S(G)=n−ℓ(G).

All logarithms below are natural. For independent Bernoulli edge probabilities p=p_n assume

    log(1/min(p,1−p)) = o(log n).                           (1)

Set L=log n, Q=p³+(1−p)³∈[1/4,1), a=−log Q, and K=L/a. Then K→∞, K=n^{o(1)}, and log(K+2)=o(L). Indeed Q=1−3p(1−p), a≥3p(1−p) and a≤log 4, so these statements follow from (1).

Define, for all sufficiently large n,

    k_- = floor((4/a)(L−4 log(K+2))),
    k_+ = ceil((4/a)(L+log(8K+8)+10)).                    (2)

**Theorem.** With probability 1−o(1),

    k_- ≤ S(G(n,p)) < k_+,

and

    k_-−o(1) ≤ E S(G(n,p)) ≤ k_++o(1).                    (3)

In particular S(G(n,p))/K→4 in probability and in every fixed positive L^r moment (that is, E|S/K−4|^r→0). For fixed p the error window in (2) has width O_p(log log n). This includes slowly sparse and slowly dense graphs, e.g. p tending to zero or one at any subpolynomial rate. No claim is made for general polynomially sparse regimes or for the exact second-order term.

## 2. Upper bound: source structural restrictions persist

If three vertices x,y,z, in that order, have one common symbol in a lettering, then every other vertex v must have equal adjacency bits at x,y or equal bits at y,z. This follows from the linear order: in every possible position of v at least one of these consecutive pairs lies wholly on the same side of v, and its two decoder decisions coincide. The only forbidden patterns are 010 and 101, whose combined probability is

    (1−p)²p+p²(1−p)=p(1−p).

For a fixed ordered triple, the adjacency vectors from different remaining vertices are independent. A union bound over ordered triples therefore gives probability at most n³(1−p(1−p))^{n−3} of any representation with a symbol used at least three times. No condition on the three internal adjacency bits is required for this upper bound.

Similarly, suppose two distinct symbols are repeated in a separated pattern aabb, with respective vertices x,y,s,t. Every other vertex v is either wholly outside one pair, or lies within it and hence outside the other pair. Its adjacency bits must agree on at least one of the pairs. The forbidden event of disagreement on both has probability (2p(1−p))². Again the vectors from distinct outside vertices are independent, so the probability of any separated pattern in any representation is at most

    n⁴ (1−4p²(1−p)²)^{n−4}.

These arguments are the Bernoulli-p forms of source Propositions 4 and 5. Under (1), the sum of the two upper bounds above is o(n^{-M}) for every fixed M>0: writing m=min(p,1−p) gives p(1−p)≥m/2 and n m²=n^{1−o(1)}, so (1−x)^r≤exp(−rx) applies.

Work now outside this rare event. Every used symbol occurs at most twice. If S(G)≥k, an optimal lettering has at least k paired symbols and there are no separated pairs. Restrict to any k paired symbols. Label them 1,...,k in order of their first appearances. Their intervals between first and second appearances are pairwise intersecting (otherwise they would be separated), so they have a common point. Therefore all first appearances precede all second appearances, and the restricted word is

    1 2 … k  π(1) π(2) … π(k)

for a permutation π. The induced graph on these 2k ordered vertices must itself admit that word.

For each unordered pair of distinct symbols i,j there are four possible edges between their two pairs of vertices. In the crossing order i j i j, exactly three of these potential edges are assigned one common ordered decoder pair (i,j), and the remaining edge has its separate ordered decoder pair (j,i); thus all three first bits must agree, with probability Q. In the nested order i j j i, two disjoint pairs of edges must agree, with probability

    (p²+(1−p)²)² ≤ p³+(1−p)³=Q.

The inequality follows from Cauchy–Schwarz applied to (p^{3/2},(1−p)^{3/2}) and (p^{1/2},(1−p)^{1/2}), since p+(1−p)=1. The internal edge of each individual letter pair is unrestricted. Edge sets for distinct unordered symbol pairs are disjoint and their events independent. Hence for every fixed ordered 2k-tuple and permutation the probability of the required induced graph is at most Q^{binom(k,2)}.

There are at most n^{2k} ordered tuples and k! permutations. Consequently, when 2k≤n, the desired upper tail is bounded by the structural exceptional probability plus

    n^{2k} k! exp(−a k(k−1)/2)
      ≤ exp(k(2L+log k−a(k−1)/2)).                      (4)

Take k=k_+. Since log(K+2)=o(L) and K→∞, (2) gives 2k≤n and k≤8K for all sufficiently large n. Also

    a(k−1)/2 ≥ 2L+2 log(8K+8)+20−a/2.

As a≤log4, the exponent in (4) is at most −19k for those n (use log k≤log(8K)≤log(8K+8)). Since k≥4L/log4, this implies (4)=o(n^{-2}). The whole upper tail Pr(S≥k_+)=o(n^{-2}). Since S≤n, it proves the upper expectation bound in (3) as well.

## 3. A crossing certificate and its shared-edge moments

Fix an ordered 2k-tuple of distinct vertices, written x_1,...,x_k,y_1,...,y_k. We call it successful if its induced graph admits the all-crossing word

    1 2 … k 1 2 … k,

with the first k vertices named x's and the second k named y's. For i<j exactly the bits of x_i x_j, x_i y_j, and y_i y_j must agree; the bit of x_j y_i is unconstrained. This is sufficient as well as necessary, since for each ordered decoder pair (i,j) or (j,i) these are exactly its corresponding potential edges, and each (i,i) decoder choice decides the internal edge x_i y_i separately. Distinct unordered pairs of symbols constrain disjoint triples of edge bits. Therefore the success probability is exactly

    P=Q^{binom(k,2)}.                                      (5)

Any successful tuple certifies S(G)≥k irrespective of all the other edges of G. Insert all remaining vertices as new, distinct singleton symbols between the x-list and y-list in arbitrary order. For each singleton v and repeated symbol i its edges to x_i and y_i are decided separately by (i,v) and (v,i), because x_i precedes v and y_i follows it. All singleton–singleton edges can be chosen freely by their decoder entries. The graph then has a representation over exactly n−k letters. This is the source's Proposition 1 extension mechanism.

Let two ordered tuples have vertex-overlap set U of size s, and let ℱ denote the σ-field of all edge bits with both endpoints in U. Their success indicators I,J depend on disjoint independent sets of other edge bits, and hence are conditionally independent given ℱ. Write f=E(I|ℱ), g=E(J|ℱ). We bound the normalized moments of f and g separately, allowing arbitrary orders and different pairings in the overlap.

For one triple constraint, let r∈{0,1,2,3} be the number of its edge bits already in ℱ. The conditional success probability for this constraint equals Q deterministically if r=0. If r≥1, it equals p^{3−r} when all revealed bits are one, (1−p)^{3−r} when all are zero, and zero otherwise. These cases are disjoint and have Bernoulli probabilities p^r and (1−p)^r respectively. Thus its squared mean (mean of the square of conditional probability) is

    p^{6−r}+(1−p)^{6−r}      for r≥1.

For each r≥1, the monotonicity of finite-dimensional ℓ_t norms, with t=6−r≥3, gives

    p^{6−r}+(1−p)^{6−r} ≤ (p³+(1−p)³)^{(6−r)/3}
                         = Q^{2−r/3}.                    (6)

Explicitly, normalizing the two nonnegative numbers by Q^{1/3} gives a vector of ℓ_3 norm one, whose individual coordinates are at most one; raising each to any higher power only reduces their sum. This proves (6) without an unstated power inequality. For r=0 the conditional square is exactly Q². Since the triples of one tuple use disjoint edge bits, their conditional probability factors depend on disjoint revealed bits and are independent. Consequently

    E f² / P² ≤ Q^{-R/3},                                 (7)

where R is the number of its constrained edge bits with both endpoints in U. There is an identical bound E g²/P²≤Q^{-R'/3} for the other tuple. From conditional independence and Cauchy–Schwarz,

    Pr(I=J=1)/P² = E(fg)/P² ≤ exp(a(R+R')/6).             (8)

The bound holds even if the induced shared constraints have different groupings or orientations: no independence between f and g is assumed.

## 4. Overlap geometry and second moment

Within one tuple suppose c of its original pairs lie entirely in the overlap U, and h pairs have just one vertex in U. Then s=2c+h and c+h≤k. Each pair of fully present symbols contributes at most three constrained shared edge bits. A fully present and a partially present pair contribute at most two, and two partially present pairs at most one. Thus

    R ≤ 3 binom(c,2)+2ch+binom(h,2).

We bound this by a function of s alone:

    R/3 ≤ c²/2+2ch/3+h²/6 ≤ k(2c+h)/4 = ks/4.           (9)

For completeness, fixing c, the difference between the middle expression and k(2c+h)/4 is convex in h. Its maximum on 0≤h≤k−c occurs at an endpoint. For h=0 it is c(c−k)/2≤0. For h=k−c the middle expression is k²/6+kc/3 and the right side is k²/4+kc/4; their difference is k(c−k)/12≤0. So (9) follows for every possible c,h, including the degenerate endpoints. The same inequality holds for R' with its own pairing. Substituting (9) in (8),

    Pr(I=J=1)/P² ≤ exp(a k s/4).                           (10)

This conditional moment bound is the key to attaining the first moment's leading scale for biased edges.

Let X count successful ordered 2k-tuples among the (n)_{2k} injections. Then E X=(n)_{2k} P>0. For two independent uniformly random injections, let Z be the size of overlap of their vertex sets. For each s≥1,

    Pr(Z=s) ≤ binom(2k,s) (2k/(n−2k))^s.                 (11)

Indeed, condition on the first injection. The event Z≥s is a union over possible s-subsets of its vertex set that are in the second. Each such subset has inclusion probability (2k)_s/(n)_s ≤(2k/(n−2k))^s. This also bounds Pr(Z=s) and requires 2k<n, which holds at our cutoffs.

With s=0 the success events are independent. Expanding the second moment and using (10)–(11) gives

    Var X/(E X)²
       ≤ sum_{s=1}^{2k} binom(2k,s) (2k/(n−2k))^s exp(aks/4)
       ≤ sum_{s=1}^{2k} [4k² exp(ak/4)/(n−2k)]^s.       (12)

We used binom(2k,s)≤(2k)^s for the last bound.

Now take k=k_-. For all sufficiently large n this is positive, k≤4K, and n−2k≥n/2. Further,

    exp(ak/4) ≤ exp(L−4 log(K+2)) = n/(K+2)^4.

Hence the ratio in square brackets in (12) is at most 128 K²/(K+2)^4 = O(K^{-2}). It tends to zero because K→∞. By the geometric sum and Chebyshev,

    Pr(X=0) ≤ Var X/(E X)² = O(K^{-2}).

By the extension of successful tuples, Pr(S<k_-)≤O(K^{-2}). Since k_-≤4K and S is nonnegative, E S≥k_- Pr(S≥k_-)=k_-−O(K^{-1})=k_-−o(1). Together with Section 2 this proves (3) and the theorem.

## 5. Moment convergence and scope

For every fixed ε>0, put k=ceil((4+ε)K) in (4). Then log k=o(L) and a(k−1)/2≥(2+ε/2)L−a/2, so that (4) is exp(−Ω_ε(KL)). Together with the already superpolynomial structural failure bound this gives Pr(S≥ceil((4+ε)K))=o(n^{-M}) for every fixed M>0, since K→∞. The normalized variable S/K is bounded above by n for large n. Fix r>0 and take ε=1: the contribution to E|S/K−4|^r from S≥ceil(5K) tends to zero by the preceding tail bound and the deterministic bound n+4. On the complementary event the deviation is bounded by a constant, and convergence in probability to zero implies convergence of its r-th mean to zero there, by splitting at any fixed small positive deviation. This proves the claimed moment convergence.

When p=1/2, Q=1/4 and (4/a)log n=2 log_2 n, agreeing with the exact leading coefficient of our preceding uniform result. The lower cutoff here is deliberately not optimized at this symmetric point. For p≠1/2, Q exceeds (p²+(1−p)²)² strictly, so the crossing entropy governs the optimal leading coefficient. In the slowly sparse regime p→0 under (1), a∼3p gives

    n−ℓ(G(n,p)) ∼ (4/3) log(n)/p

in probability and in expectation, and the complementary analogue holds for p→1. These are leading equivalences only; the exact result throughout (1) is (2)–(3). The constant follows from genuine simultaneous crossing certificates, not merely a first-moment optimization.

The present proof uses the earlier Mandrick–Vatter source structure and middle insertion, plus the distinct biased Bernoulli shared-triple L² calculation and overlap inequality. Neither the deterministic extremal question nor polynomially sparse probabilities are settled here. Historical/current targeted lettericity/p-bias queries returned the original uniform source and author's 2025 talk, and the raw 14,045-entry WRS and 5,021-entry AIRR indexes returned no exact lettericity/title/author/source-ID matches. The earlier own-repo uniform manuscript is explicitly separate and credited. The general fixed-bias and subpolynomial-density extension is the only new scope claimed.
