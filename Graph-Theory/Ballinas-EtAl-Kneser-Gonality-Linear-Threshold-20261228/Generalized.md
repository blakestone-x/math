# Generalized Kneser graph gonality: optimal uniform threshold order and a literal Corollary 4.6 correction

Independent internally audited same-program companion; external priority provisional. Ordinary Kneser n≥4k manuscript dependency frozen; no additional named solve count or externally verified novelty.

## 1. Exact source and classical ingredients

Ballinas–Caine–Hopkins–Rivera Laboy, On the gonality of Kneser graphs, arXiv:2609.00258v3, direct https://arxiv.org/pdf/2609.00258v3 . Definition4.5 (physical pages15–16) defines generalized KG(n,k,t) with vertices k-sets and edges when |A∩B|<t, 1≤t≤k. §4.3/Corollary4.6 asserts equality sn=gon=binom(n,k)−binom(n−t,k−t) under n>2k and degree >half the vertex count. Theorem1.2 uses stronger sufficient n≥(3k²+k+2)/2, but the preceding independence formula without the correct intersection threshold is not valid (see exact counterexample below). §6 Question6.2 seeks an optimal family of parameter thresholds for this exact value and strict inequality below. We give optimal asymptotic order uniformly in t,k, not the exact threshold polynomial or below-threshold dichotomy. The dense-graph exact formula with actual α is the source's cited Lemma3.11 (prior), retained without alteration.

Classical primary source: Ahlswede–Khachatrian, The Complete Nontrivial-Intersection Theorem for Systems of Finite Sets, JCTA 76 (1996),121–138, direct https://www.math.uni-bielefeld.de/ahlswede/homepage/public/114.pdf . Printed p122 credits Frankl and Wilson for the sharp EKR t-star threshold n₀=(t+1)(k−t+1) (the case k=t is trivial separately); printed pp123–124 main theorem (b),(c) determines maximum size of nontrivial t-intersecting family for n>n₀, exactly via the families V₁ and V₂ below. Their statement of the earlier complete intersection theorem (Theorem AK, p123) also gives the unconditional general independence maximum, and identifies F₁ as extremum in the first interval below n₀. No new intersection theorem claimed. Uniform connected-scramble approach, Harp–Jackson–Jensen–Speeter sn≤gon theorem, Laplacian spectral boundary inequality, and doubled Bollobás random-order proof as in ordinary companion. Its source λ₂-optimality correction remains attributed to Yu–Xu–Wu–Zheng (online2023). We do not need a restricted-edge result for generalized Kneser graph.

Direct ordinary prior and current repo screen as in ordinary companion; fresh exact generalized source searches show no direct result with this threshold/order. The source's §4.3 independence error follows directly from classical complete intersection theorem and is a prior-derived correction, not a newly discovered intersection phenomenon.

## 2. Main theorem and precise order statement

For all integers 1≤t≤k and n≥16(t+1)(k−t+1),

  sn(KG(n,k,t)) = gon(KG(n,k,t)) = binom(n,k)−binom(n−t,k−t).       (1)

For t=1 the stronger n≥4k holds by the ordinary companion; k=t is a complete graph and no large-n restriction is needed as long as n>k (in the source domain n>2k this is automatic).

Define F(k,t) to be the least integer Ncut≥2k+1 such that (1) holds for every n≥Ncut. It exists by (1). Then

  max(2k+1,(t+1)(k−t+1)) ≤ F(k,t) ≤ 16(t+1)(k−t+1).              (2)

Since (t+1)(k−t+1)≥k+1, this is optimal uniform order Θ((t+1)(k−t+1)). In particular fixed t has linear threshold in k. The lower bound only refers to the source's connected-domain cutoff (≥2k+1); if the Wilson threshold lies below that domain, it supplies no extra strict failure statement. We do not establish that equality is monotone for n>2k or classify every n below F(k,t).

## 3. Dense-graph tool and actual independence correction

Let N be number of graph vertices and α its actual independence number. For any connected graph the complement of a maximum independent family gives a degree N−α divisor of rank ≥1 (one chip at each complement vertex, and firing all vertices except a target vertex in the independent family reaches that target without debt). Thus gon≤N−α. If min degree dmin≥floor(N/2)+1, then sn=gon=N−α, the source's prior Lemma3.11. For completeness the uniform edge scramble hits with exactly N−α vertices. Any egg-cut has both sides ≥2, so taking smaller side of size 2≤s≤floor(N/2), boundary≥s(dmin−s+1). This concave quadratic is minimized at one endpoint of the range; at s=2 the value is 2(dmin−1)≥N−1, at s=floor(N/2) it is ≥2 floor(N/2)≥N−1. Therefore every egg-cut ≥N−1≥N−α, and sn≤gon≤N−α yields equality. If N<4 no two edge eggs can lie in distinct components, which has infinite egg-cut size and causes no problem. We only apply dense theorem here where N≥4 or complete graph separately.

The source's Corollary4.6 invokes the t-star size for all n>2k; this is false because Wilson requires n≥(t+1)(k−t+1) in general. For example (n,k,t)=(11,5,3): N=binom(11,5)=462; generalized degree is binom(5,0)binom(6,5)+binom(5,1)binom(6,4)+binom(5,2)binom(6,3)=6+75+200=281>N/2=231, satisfying the literal premise n>2k and degree>N/2. The t-star size binom(8,2)=28 does not equal α. Fix a 5-set U: the family of 5-sets meeting U in ≥4 has 5·6+1=31 members, each distinct pair intersects in ≥3 because 4+4−5=3. Complete intersection theorem Theorem AK p123 with r=1, k−t+1=3, t−1=2, gives 9<n<12 ⇒ this F₁ is extremal, so α=31 exactly. Dense formula yields sn=gon=462−31=431, whereas literal source claims 462−28=434. Even without the AK equality theorem, the independent family alone refutes the 434 conclusion by gon≤431. Corrected general dense formula is always N−α with α supplied by complete intersection theorem; the simpler star formula in Cor4.6 is valid after adding Wilson threshold (or any condition directly ensuring that α equals the t-star). This does not refute the paper's ordinary theorem. To use Theorem1.2 one checks that its quadratic bound exceeds the Wilson threshold for all t (straightforward maximum of a quadratic), so the erroneous unqualified premise of Cor4.6 can be repaired there without changing its conclusion.

## 4. Main proof for t large

Assume n≥16(t+1)(k−t+1) and 1≤t≤k. Put m=k−t, N=binom(n,k), α=binom(n−t,m). Wilson implies α is the actual independence number when t<k; when t=k the graph is complete, independence one. We can assume t≥2, t<k (t=1 ordinary companion, t=k complete graph). The product (t+1)(m+1)=tm+k+1≥k+1, so n≥16k.

If t>k/2, then for fixed k-set A and uniform k-set B, E|A∩B|=k²/n. Markov inequality gives P(|A∩B|≥t)≤k²/(nt)<2k/n≤1/8. The event |A∩B|<t excludes B=A and is exact adjacency, so the degree d=N P(|A∩B|<t)≥(7/8)N>N/2. Apply the dense theorem just proved (classical source Lemma3.11), and the identified α, to conclude (1). This covers t close to k without requiring a nontrivial-intersection theorem.

## 5. Main proof for 2≤t≤k/2

Now k≥4, m=k−t≥k/2. Let x=n/k≥16(t+1)(m+1)/k≥8(t+1)≥24. Write d₀=binom(n−k,k) for ordinary Kneser degree and h_t=binom(n−k−t,m), M=½ binom(2k,k).

### 5.1. A t-intersection component deficit

Let F be a family of more than α k-sets. It contains an adjacent pair A,B with |A∩B|<t, by generalized EKR. Let I be the isolated vertices of the induced generalized graph on F. It is t-intersecting and every I member intersects every endpoint A,B in at least t. If I is nonempty with common t-subset S, at least one of A,B does not contain S, since the two endpoints share fewer than t elements. Call it A. Every k-set containing S whose remaining m elements avoid A∪S meets A in |A∩S|<t, so is excluded from I. There are binom(n−|A∪S|,m)≥binom(n−k−t,m)=h_t such choices. Thus |I|≤α−h_t.

If I is nonempty and has common intersection size <t, apply the exact Ahlswede–Khachatrian nontrivial theorem printed p124, cases(b),(c), with strict n>(t+1)(m+1) fulfilled. The two possible extremal families give the upper bound max(H₁,H₂), where

  H₁ = (t+2)binom(n−t−2,m−1)+binom(n−t−2,m−2),
  H₂ = α−binom(n−k−1,m)+t.

Here m≥2 but the formulas use the usual convention impossible binomials are zero. Bound H₁≤(t+3)binom(n−t−1,m−1)=(t+3)mα/(n−t)≤α/2, because n−t≥n/2≥8(t+1)(m+1)≥2(t+3)m. Since h_t≤α, H₁≤α−h_t/2. Further h_t≥n−k−t≥2t: indeed 1≤m≤(n−k−t)/2 and binomial coefficients increase to the middle, and n≥24k implies these inequalities. Also binom(n−k−1,m)≥h_t since t≥1. Thus H₂≤α−h_t+t≤α−h_t/2. Empty I is harmless. Altogether |I|≤α−h_t/2, so the number of nonisolated vertices in F is strictly greater than h_t/2.

For every non-singleton component choose an edge A_i,B_i and form two **disjoint** ordered pairs (A_i\B_i, B_i), (B_i\A_i,A_i). Removed intersections have size≤t−1 and each remaining first member is nonempty. For two ordered pairs from different components, original endpoint intersections have size≥t (else cross-component graph edge); deleting at most t−1 elements from the first preserves nonempty cross-intersection with the second of the other pair. For the two oppositely oriented pairs from the same component, the first is a nonempty subset of the second in the opposite pair. Hence all offdiagonal first-second intersections are nonempty. Bollobás inequality (or its elementary random-order proof from ordinary companion) bounds the number of ordered pairs by binom(2k,k), since both sets have size at most k and are disjoint internally: each corresponding separation probability is 1/binom(k+a,a)≥1/binom(2k,k) for the first-set size a≤k. So there are at most M non-singleton components.

It follows that if

  M(r−1)< h_t/2,                                                 (3)

every F of size >α contains a connected r-vertex subgraph. The uniform connected r-vertex scramble then has hitting size exactly T=N−α, as in the ordinary companion.

### 5.2. Spectral egg cut

The generalized graph contains the ordinary Kneser graph as a spanning subgraph, so every bipartition boundary is at least its ordinary boundary. The ordinary Laplacian gap is d₀−binom(n−k−2,k−2)≥8d₀/9 because n≥4k. Thus every cut whose smaller side has size s has boundary≥(8/9)d₀ s(1−s/N). Choose

  r=ceil(3N/(2d₀)).

Then r≥2, r/N≤3/(2d₀)+1/N≤5/(2d₀)≤1/4, because d₀≥(x−1)^k with x≥24,k≥4. Any egg-cut has smaller union-of-components side s∈[r,N/2]. Monotonicity of s(1−s/N) on this interval gives boundary≥(8/9)d₀ r(1−r/N)≥(8/9)d₀·(3N/(2d₀))·(3/4)=N≥T. The egg-cut size therefore is at least T.

### 5.3. Uniform arithmetic verification of (3)

By binomial product inequalities,

  h_t=binom(n−k−t,m) ≥ ((n−k−t)/m)^m ≥ (x−2)^m,

since t≤k, m≤k and n−k−t≥n−2k. Also

  d₀/N = ∏_{j=0}^{k−1}(1−k/(n−j))
        ≥ ((x−2)/(x−1))^k.

Using m≥k/2 and x≥24,

  h_t d₀/N ≥ [sqrt(x−2)·(x−2)/(x−1)]^k
            ≥ [sqrt(22)·22/23]^k
            > (40/9)^k
            = 4^k(10/9)^k
            ≥ 4^k(10/9)^4 > (3/2)4^k ≥ 3M.

The base comparison is exact after squaring: 22³/23²>1600/81; (10/9)^4=10000/6561>3/2. All expressions positive. Since r−1<3N/(2d₀), this proves M(r−1)<h_t/2. Hence (3) holds. The hitting number T and cut≥T yield scramble order T, and sn≤gon≤T proves (1) in the remaining range.

## 6. Optimal order lower bound and limits of the claim

In the source domain n>2k, for t<k consider the t-intersecting family F₁ of all k-sets having ≥t+1 members in a fixed (t+2)-set. It is t-intersecting by pigeonhole and has size H₁ as above. Pascal identities give

  H₁−α = [ (t+1)m/(n−t−1)−1 ] binom(n−t−1,m).

If n<(t+1)(m+1), then n−t−1<(t+1)m, so this difference is strictly positive. Thus for every actual integer 2k<n<(t+1)(m+1), the graph has α_actual>α; gon≤N−α_actual<N−α and sn≤gon, so the claimed value fails strictly. If this open interval is empty we claim no such point. This proves that the natural sufficient threshold F(k,t)≥max(2k+1,(t+1)(m+1)), with t=k treated as the trivial complete graph domain. Together with (1) it proves (2), optimal asymptotic order uniformly across all t,k. The formula uses classical Wilson/AK only for the independence threshold, not a new EKR proof. It neither claims gn exact outside stated ranges nor full optimal cutoff, monotonicity, or all generalized cases below cutoff.