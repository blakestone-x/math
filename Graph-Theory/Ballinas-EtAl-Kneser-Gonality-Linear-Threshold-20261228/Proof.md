# Kneser graph gonality and scramble number at the linear threshold n≥4k

Independent internal mathematical and source audits passed; external priority provisional.

## 1. Source and prior

Luis A. Ballinas, Willoughby Caine, D. Blake Hopkins, Doel Rivera Laboy, On the gonality of Kneser graphs, arXiv:2609.00258v3 (the 13 November 2026 revision located; direct https://arxiv.org/pdf/2609.00258v3 , 24 physical pages), Theorem1.1 and §4.2 prove exact scramble number and gonality binom(n−1,k) for n≥(3k²+k+2)/2. Their §5.2 Conjecture5.3 proposes λ₂-optimality for all connected Kneser graphs; Theorem1.4 would improve the quadratic threshold conditional on that. §6 Question6.1 asks for the optimal size threshold f(k), with equality above it and strict scramble inequality below it. Proposition3.3 proves strict failure at the odd graph n=2k+1 for every k≥2. Thus a linear sufficient threshold establishes optimal order Θ(k), but does not determine the exact threshold, monotonicity in n, or optimal leading coefficient.

Important **prior correction**, independently identified: Zhecheng Yu, Liqiong Xu, Xuemin Wu, Chuanye Zheng, On the Super (Edge)-Connectivity of Generalized Johnson Graphs, International Journal of Foundations of Computer Science 35(5) (2024),579–593, published online 27 September 2023, DOI https://doi.org/10.1142/S012905412350017X. Its primary author abstract explicitly proves super-restricted-edge-connectedness and exact restricted edge connectivity for Kneser graphs n≥2k+1≥5, encompassing the later Conjecture5.3. Author abstract and printed front page accessible https://www.researchgate.net/publication/374253145_On_the_Super_Edge-Connectivity_of_Generalized_Johnson_Graphs ; publisher full text not directly available on this pass. Their exact result must be credited, not called a new resolution. The elementary independent spectral proof in §5 below also establishes the value needed. Earlier k=2 exact prior: C. Balbuena and X. Marcote, The p-restricted edge-connectivity of Kneser graphs, Applied Mathematics and Computation 343 (2019),258–267, DOI https://doi.org/10.1016/j.amc.2018.09.072, source https://upcommons.upc.edu/bitstream/handle/2117/184872/AMC-RestrictedEdgeKneser.pdf . The direct manuscript header confirms both authors; Fàbrega–Fiol introduced related restricted connectivity, not authors of this paper.

Classical tools: Erdős–Ko–Rado theorem for n>2k; Hilton–Milner 1967 theorem (an intersecting k-family with empty common intersection has at most binom(n−1,k−1)−binom(n−k−1,k−1)+1, for k≥2,n>2k); Bollobás 1965 set-pairs inequality, also proved in the special form used here. Classical Kneser adjacency spectrum (a direct derivation reference is Chau–Ellis–Friedgut–Lifshitz, arXiv:2312.06370v4, Lemma3.8 and §4 Lemma4.5 proof; their Corollary1.2 induced-degree theorem would independently give a weaker linear sufficient threshold, but we do not need that theorem). Harp–Jackson–Jensen–Speeter, A new lower bound on graph gonality, arXiv:2006.01020, Theorem1.1 establishes scramble number ≤ divisorial gonality; source §3.2 uses this. The idea of a uniform edge scramble is prior in the source, and k-uniform scrambles are general prior; the new bridge is the isolated-family Hilton–Milner deficit combined with the doubled component set-pair bound to obtain a larger uniform connected-set scramble with exact hitting number.

Current arXiv/source/author ordinary searches for this exact linear threshold or a scramble application of Hilton–Milner/Bollobás returned no direct prior; broad repo queries Ballinas Caine Kneser and 2609.00258 zero, Kneser gonality returned unrelated orthogonality/Kneser–Pollard matches only (current indexed head d2b2f435...). Indexed specialist registry searches gave no exact overlap but are not exhaustive. No first λ₂ priority claim; linear threshold novelty remains provisional.

## 2. Main theorem

For every integer k≥1 and integer n≥4k,

  sn(KG(n,k)) = gon(KG(n,k)) = binom(n−1,k).

In particular the sufficient threshold order in Question6.1 is linear, best possible in order (the source's odd graph obstruction n=2k+1 already prevents a smaller-order universal sufficient threshold). No claim about exact minimum threshold or all n≥3k.

Let N=binom(n,k), d=binom(n−k,k), α=binom(n−1,k−1), T=N−α=binom(n−1,k). The graph has vertices the k-sets of [n] and edges for disjointness. Let h=binom(n−k−1,k−1)=k d/(n−k) and M=binom(2k,k)/2 for k≥2. We will use the scramble whose eggs are all r-vertex connected induced subgraphs (equivalently vertex subsets inducing connected graphs), with r chosen below. A set of vertices hits this scramble iff its complement has all connected components of size <r: a connected finite graph with ≥r vertices contains an induced connected r-vertex subgraph (start with a vertex and repeatedly add a neighboring vertex). An egg-cut separates two intact eggs into different components, so a union-of-components cut can always be chosen with at least r vertices on each side and with boundary contained in that edge cut. Thus any lower bound on all such bipartition boundaries is an egg-cut lower bound, irrespective of additional components.

The order of a scramble is min(hitting size,egg-cut size), with no egg-cut interpreted infinity. By Harp et al. its order is at most gonality. Conversely gonality ≤T: put one chip at each vertex outside a maximum independent star I. Every vertex there already has a chip; for a vertex v in I, fire all vertices except v simultaneously. Its neighbors all lie outside I and have one chip to lose, so every vertex other than v stays nonnegative and v gains degree d>0. This yields an equivalent effective divisor with a chip at v; rank at least one. Therefore it is enough to exhibit a scramble of order T.

## 3. The component-deficit lemma

For every n>2k≥4 and every family F of more than α k-sets, the number of vertices in non-singleton connected components of KG(n,k)[F] is at least h.

Indeed F contains an edge A,B by EKR. Let I be the family of vertices isolated in the induced graph. I is pairwise intersecting and each of its members intersects both A and B, since all vertices distinct and no edges to isolated vertices. If I is nonempty with common element x, one of A,B avoids x, since A∩B is empty. Among the α sets containing x there are exactly h disjoint from this endpoint (choose the remaining k−1 elements outside x and the k-set endpoint); these are excluded from I. Hence |I|≤α−h. If I has empty common intersection and is nonempty, Hilton–Milner gives |I|≤α−h+1; if I is empty this bound trivially holds because h≤α. In all cases |F|-|I|≥h.

There are at most M non-singleton components of KG(n,k)[F]. Choose one edge (A_i,B_i) from each such component; endpoints of edges from different components must intersect, since an edge between components is impossible. Form both ordered pairs (A_i,B_i) and (B_i,A_i). Each pair is disjoint; the first member of any one pair intersects the second member of every other pair. This is true also for the reversed pair of the same component, because the compared set is then identical and k≥1. Bollobás's two-families inequality therefore gives 2 times the number of components ≤binom(2k,k). For completeness, consider a uniformly random order of the ground set: for each ordered pair, the event all k elements of its first set precede all k of its second has probability 1/binom(2k,k). Events for distinct pairs are disjoint: choose x in the first set of pair i intersecting the second of pair j and y in the first of j intersecting the second of i; x≠y by internal disjointness, and the two events prescribe opposite strict orders on x,y. Sum probabilities ≤1.

Consequently if r≥2 is an integer with

  M(r−1)<h,                                            (1)

every F of size >α contains a connected component of ≥r vertices. Taking all connected r-vertex sets as eggs thus yields hitting size exactly T. Lower: any deletion of fewer than T leaves >α vertices and therefore an egg. Upper: deleting the complement of a maximum independent family leaves singletons only, no egg.

## 4. Spectral egg cut and exact 4k threshold

The nontrivial largest adjacency eigenvalue for k≥2 is λ₂=binom(n−k−2,k−2), because the eigenvalues are (−1)^j binom(n−k−j,k−j), j=0,...,k, and their absolute magnitudes decrease when n>2k. Put g=d−λ₂. For any vertex set S of size s, the combinatorial Laplacian Rayleigh quotient on the centered indicator 1_S−(s/N)1 gives

  |δ(S)| ≥ g s(1−s/N).

For n≥4k, let x=n/k≥4. We have λ₂/d = k(k−1)/[(n−k)(n−k−1)] ≤1/9, since n−k≥3k and n−k−1≥3(k−1). Hence g≥(8/9)d. Choose

  r = ceil(9N/(8d)).                                     (2)

As d<N, r≥2. Also d=binom(n−k,k)≥((n−k)/k)^k=(x−1)^k≥(x−1)^2, using the product binomial lower bound each factor (n−k−j)/(k−j)≥(n−k)/k for 0≤j<k. Since N≥d,

  r/N ≤9/(8d)+1/N ≤17/(8d) ≤17/[8(x−1)^2]≤1/x≤1/4.

The penultimate inequality holds at x=4 (68≤72), and (x−1)^2/x=x−2+1/x increases for x>1. Thus r≤N/4. For any cut with both sides containing an egg, take the smaller side size s∈[r,N/2]; s(1−s/N) increases on this range. Therefore

  |δ(S)| ≥ g r(1−r/N) ≥ (8/9)d (9N/8d)(1−1/x)
         = N(1−k/n)=T.

So it remains to verify (1) for (2) uniformly, except one small case.

For fixed k, d/N=∏_{j=0}^{k−1}(1−k/(n−j)) increases in n, and h also increases. It is enough to verify (1) at n=4k for k≥3. For every k≥4 we verify a sufficient stronger inequality. At n=4k, h=d/3, and define

  R(k)=d²/(NM)=2(3k)!³ k! / [(2k)!³(4k)!].

At k=4, R(4)=245025/63700>27/8. For k≥1,

  R(k+1)/R(k)
   = (27/32) [(3k+1)(3k+2)/(2k+1)]³ / [(4k+1)(4k+2)(4k+3)]
   > (27/32) [(3k+1)(3k+2)/(2(2k+1)^2)]³
   ≥ (27/32)(10/9)^3 >1.

The strict inequality uses the arithmetic-geometric mean bound of the three consecutive positive factors in the denominator by (4k+2)^3; the next follows from k²+k−2≥0, obtained by cross multiplying 9(3k+1)(3k+2)≥20(2k+1)^2. Thus R(k)>27/8 for all k≥4, so at n=4k, h d/N=(M/3)R(k)>9M/8. The same holds for larger n by the stated monotonicity. Since ceil(y)−1<y,

  M(r−1)< (9/8)MN/d <h.

This proves (1).

For k=3,n=12, N=220,d=84, M=10,h=28 and r=ceil(9·220/(8·84))=3. Thus M(r−1)=20<28. Larger n only helps. For k=2,n=9, N=36,d=21,M=3,h=6 and r=2, so 3<6, and larger n only helps. For k=2,n=8 use r=2 instead of (2): N=28,d=15,g=14, h=5,M=3,T=21. The smaller side of any egg cut has size≥2, hence boundary≥14·2·(1−2/28)=26≥21; M(r−1)=3<5. Finally k=1 is the complete graph K_n, for which the singleton scramble has hitting size n and cut size n−1 (trivial boundary s(n−s)≥n−1) and gonality≤n−1 by the same independent complement argument. This covers all k and n in the theorem.

The scramble thus has hitting size T and egg-cut size at least T. The inequality sn≤gon≤T and this witness establish the theorem.

## 5. Prior-derived λ₂-optimality: short independent verification and exact scope

As noted in §1 this value is ALREADY in Yu–Xu–Wu–Zheng (online 2023), stronger super restricted edge-connectedness, so this is not a novel solution of Conjecture5.3. However the following independent calculation removes reliance on inaccessible full prior text.

For k≥2,n>2k, take the uniform edge scramble. Any egg-cut has a bipartition with each side containing an edge; take smaller side size s≥2, s≤N/2. If 2≤s≤d−1, elementary induced edge count gives

  |δ(S)| ≥ s(d−s+1) ≥ 2(d−1),

because the difference is (s−2)(d−1−s)≥0. If s≥d and n≥2k+2, the spectral gap g is ≥2k+1≥5: indeed d−λ₂=binom(n−k−1,k−1)+binom(n−k−2,k−1), nondecreasing in n, equals k(k+3)/2≥2k+1 at n=2k+2. Then spectral bound ≥g s/2≥(5/2)d>2(d−1). If s≥d and n=2k+1, d=k+1 and g=2. Moreover N=binom(2k+1,k)≥binom(2k+1,2)=k(2k+1)≥(k+1)^2 for k≥2, since binomial coefficients increase up to the middle. Therefore monotonicity of s(1−s/N) on [0,N/2] gives boundary≥2d(1−d/N)≥2(d−1). If the range s≥d is empty there is nothing to prove.

Upper: choose adjacent vertices A,B, remove their boundary (2d−2 edges). Their edge remains, and every other vertex has at least d−2≥1 neighbors outside the pair, so some edge remains on the other side (indeed every component outside contains an edge). This is an egg-cut and a valid 2-restricted edge cut. Thus e(edge-scramble)=λ₂^restricted=2(d−1) for every k≥2,n>2k. This provides an independent proof of the prior value, not the prior super-connectedness equality classification. For k=1 complete graphs the same value applies if n≥4; when n=3 there cannot be two disjoint edge eggs and the edge-scramble cut size is infinite (the literal connected k=1,n=3 formulation of the conjecture would need this exception). The case n=2k is disconnected and outside the source's gonality problem.

As a prior-derived exact consequence the uniform edge scramble succeeds whenever 2(d−1)≥T. The linear n≥4k theorem is genuinely stronger in asymptotic order and uses larger connected eggs rather than that old conjecture. The source §6 exact minimal f(k) and generalized intersection-threshold family Q6.2 remain open here.