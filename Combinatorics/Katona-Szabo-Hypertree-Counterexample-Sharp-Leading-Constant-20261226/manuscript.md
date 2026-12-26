# Asymptotically sharp order of counterexamples to the hypertree edge lower bound

Research manuscript, 2026-12-26. Independent internal mathematical reconstruction and director review passed; not formally machine-verified or externally peer-reviewed. Priority remains provisional.

## Abstract

Katona and Szabó showed that every chain-connected k-uniform hypergraph on n≥(k−1)^2 vertices has at least n−k+1 edges, and constructed counterexamples of order asymptotic to k²/2. They explicitly asked for the sharp leading constant in the largest possible order of counterexamples. We prove that this constant is 1, with counterexamples of order (1−o(1))k² for every sufficiently large k, even among their semicycle-free hypertrees. Our construction uses a projective plane of prime order just below k, duplicates a sparse set of points consisting of two disjoint parabolas, and pads its line blocks to uniform size k without creating consecutive tight overlaps.

## 1. Source and status

Gyula Y. Katona and Péter G. N. Szabó, *Bounds on the number of edges in hypertrees*, Discrete Mathematics 339 (2016), 1884–1891, DOI [10.1016/j.disc.2016.01.004](https://doi.org/10.1016/j.disc.2016.01.004), [arXiv:1404.6430](https://arxiv.org/abs/1404.6430). Published PDF available from the authors' repository https://real.mtak.hu/39327/1/katona_szabo_jav4_u.pdf.

The published Theorem 1 proves: if a k-uniform chain-connected hypergraph has n≥(k−1)^2 vertices, then m≥n−k+1. Section 2.1 calls one with m<n−k+1 a counterexample and Theorem 4 gives order approximately k²/2 for both parities. The text just after Theorem 4 singles out the asymptotically sharp upper order as the central open question. Section 4, first bullet, explicitly asks for the maximal size and names the unresolved leading constant between 1/2 and 1. This manuscript determines that leading constant and shows the asymptotic exists for all k, not merely a prime-power subsequence. It does not determine the exact finite-k maximum.

The source arXiv v1 uses a different theorem numbering (Theorem 25, Claim 29); use published numbering above. Follow-up by P. G. N. Szabó, *Bounds on the Number of Edges of Edge-minimal, Edge-maximal and l-hypertrees*, arXiv:1406.2714, studies the asymptotic sharpness of the *upper number of edges* in hypertrees, not the maximal order of counterexamples to the lower edge count. No match to “counterexample” was found in its fetched full arXiv PDF. These are distinct extremal questions.

## 2. Definitions

A simple k-uniform hypergraph has vertex set V and distinct k-element subsets as edges. The source defines a chain by a sequence of vertices with distinct k-consecutive windows forming edges, whose first and last vertices are the chosen endpoints. In particular if two vertices lie in a single edge they can be joined by a chain of one edge (order the edge with those vertices first and last). Chain-connected means each distinct pair has a chain. A semicycle is a chain-like sequence with equal first and last vertices, the k-consecutive edges all distinct, and at least three edges in the source definition. In particular, every semicycle has two consecutive distinct edges sharing k−1 vertices: each edge has k distinct vertices, and its k−1 middle shared positions lie in both. Thus if every distinct edge pair intersects in at most k−2 vertices, there is no semicycle, and indeed no chain with two or more edges. A hypertree in the source is a chain-connected, semicycle-free hypergraph.

For k≥6, let M(k) be the maximum order n of a k-uniform chain-connected counterexample, so m<n−k+1. Let M_ht(k) be the analogous maximum among hypertrees. The source's smallest counterexample construction ensures these maxima are nonempty for k≥6, and its Theorem 1 ensures finiteness.

## 3. Main theorem

For every sufficiently large integer k,
  (1−o(1))k² ≤ M_ht(k) ≤ M(k) < (k−1)².
In particular both M_ht(k)/k² and M(k)/k² converge to 1.

More explicitly, for every prime power q≥3 and integer k satisfying
  q+5 ≤ k ≤ 2q−2,                                      (1)
there is a k-uniform hypertree with
  n=q²+3q+1,   m=q²+q+1,   n−m=2q>k−1,               (2)
and therefore both maxima are at least q²+3q+1 in this range. The interval (1) is nonempty only for q≥7; no claim of counterexamples below the existing small threshold is needed.

## 4. Finite geometry construction and proof

Let F_q be the finite field of q elements, q≥3. We use the standard projective plane PG(2,q), but give its complete incidence description needed here. Its points consist of q² affine points (x,y)∈F_q², plus q+1 points at infinity corresponding to the q finite slopes and one vertical direction. There is one line L_∞ consisting of all infinity points. For each slope a∈F_q and intercept b∈F_q there is the line containing {(x,ax+b):x∈F_q} and the infinity point of direction a. For every c∈F_q there is a vertical line {(c,y):y∈F_q} with the vertical infinity point. Thus there are q²+q+1 lines, each of q+1 points. Two distinct points lie on one of these lines: for two distinct affine points use their unique slope or vertical line; for one affine point and one infinity point take the unique line of that direction through the affine point; for two infinity points use L_∞. Two distinct lines meet in exactly one point: either their affine slopes differ and the unique linear solution gives the intersection, or they are parallel and meet at their common infinity point, or one is L_∞. This also covers vertical lines.

Let S consist of the two disjoint affine parabolas
  S_0={(x,x²): x∈F_q},    S_1={(x,x²+1): x∈F_q}.
Their disjointness follows since 0≠1 in every field; |S|=2q. A nonvertical affine line y=ax+b meets each parabola in at most two points by the degree-two polynomial root bound over a field (leading coefficient 1). A vertical line meets each in one point; L_∞ meets neither. Hence every projective line meets S in at most four points.

Construct a new vertex set V by taking a single copy of every original projective point and one additional, separately labelled copy of each point of S. Let π:V→PG(2,q) be the projection forgetting the duplicate index. Then |V|=q²+q+1+2q=q²+3q+1. For each projective line L, make a block B_L=π^{-1}(L). This block includes all copies of its line points. Hence
  q+1 ≤ |B_L|=q+1+|L∩S| ≤ q+5.
Distinct line blocks intersect in exactly the copies of their unique common projective point, so |B_L∩B_{L'}|≤2.

Every pair of distinct vertices u,v∈V is already contained together in at least one unpadded block. If π(u)≠π(v), use the projective line through these two points. If π(u)=π(v), they are the two copies of a point in S, and any line through that point contains them both. Thus every vertex lies in an edge and pair coverage is exact as a property; uniqueness of pair coverage is not asserted (duplicate pairs lie together in many blocks).

Fix k in (1). For each L independently choose any set P_L⊂V\B_L of size k−|B_L| and put E_L=B_L∪P_L. Such choices exist since |B_L|≤q+5≤k≤2q−2<q²+3q+1=|V|. For an explicit deterministic construction, totally order V and use the first available k−|B_L| vertices for each L. Padding cannot destroy pair coverage.

For distinct L,L',
  |E_L∩E_{L'}| ≤ |B_L∩B_{L'}|+|P_L|+|P_{L'}|
                 ≤ 2+2(k−q−1)=2k−2q.
Proof of the first inequality: every intersection point outside B_L∩B_{L'} lies in at least one of the two padding sets. By (1), 2k−2q≤k−2. In particular the padded sets are all distinct, since otherwise their intersection has size k. This simultaneously proves that no two distinct edges meet in k−1 points. The construction therefore remains simple; it forbids every semicycle by the observation in Section 2.

The hypergraph H=(V,{E_L: L a projective line}) has n=q²+3q+1 vertices and exactly m=q²+q+1 edges. Every vertex pair lies in one edge, so it is chain-connected; it is semicycle-free, hence a hypertree. Finally
  n−k+1−m = 2q−k+1≥3 >0,
again using k≤2q−2. The strict counterexample property is therefore proven. This also verifies the theorem for arbitrary padding choices and all finite fields satisfying the stated range.

## 5. All integers k, exact leading constant

Let q_k be the largest prime at most k−5 (defined for all sufficiently large k). The prime number theorem implies q_k/(k−5)→1. To spell this out, for every ε∈(0,1), the difference π(x)−π((1−ε)x) is asymptotic to εx/log x as x→∞, and hence is positive for all sufficiently large real x. Taking x=k−5 gives (1−ε)(k−5)<q_k≤k−5 eventually, so q_k/k→1.

Consequently q_k+5≤k by definition and k≤2q_k−2 for all sufficiently large k, since q_k/k→1. The finite construction applies for every such k, giving
  M_ht(k) ≥ q_k²+3q_k+1 = (1−o(1))k².
The earlier Katona–Szabó theorem proves M(k)<(k−1)^2, and M_ht(k)≤M(k) trivially. Divide by k² and squeeze to obtain
  lim_{k→∞} M_ht(k)/k² = lim_{k→∞} M(k)/k² =1.
This closes the leading-constant question in both the chain-connected and hypertree classes. It also answers the question of asymptotic sharpness of the source's upper order bound, while leaving finite-k values of M(k) and M_ht(k) open.

For illustration, whenever k−5=q is a prime power and q≥7, the construction gives n=(k−5)²+3(k−5)+1=k²−7k+11, so compared to (k−1)² the difference is 5k−10. The exact finite-field lower bound is not needed to assert a uniform linear error in all k; the argument above gives o(k²) error via prime distribution.

## 6. Scope, prior work and verification

Primary source and exact published Section 2.1, Theorem 4 and Section 4 were examined on 2026-12-26. Conventional indexed searches combining the authors, hypertrees, counterexample order, asymptotically sharp bound, affine/projective planes and duplicated points returned the original 2016 paper, a follow-up on upper edge counts (arXiv:1406.2714), and unrelated linear-Turán hypertree papers, not an exact solution to this leading-constant question. The literature search is not exhaustive, and no first-priority assertion is made.

The projective plane and root-count construction are elementary and classical tools, not novel incidence geometry. The proposed contribution is using a sparse duplicated point set to attain nearly the maximum possible order while still ensuring every pair is covered and tight overlaps are absent. The original upper bound and its earlier k²/2 constructions are credited explicitly. No proof about the different upper-edge-count, edge-minimality, or l-hypertree questions is claimed here. In particular this is a resolution of the published asymptotic leading-constant question, not a complete exact finite-k formula for the counterexample maximum.

Independent internal review checked the source definitions, projective-plane incidence, duplicate-point coverage, degree-two root bound, padding and distinctness, strict counterexample count, and the all-k prime-density argument. No computation is necessary; these are mathematical checks, not external validation.

## References

1. G. Y. Katona, P. G. N. Szabó, *Bounds on the number of edges in hypertrees*, Discrete Mathematics 339 (2016), 1884–1891, [DOI:10.1016/j.disc.2016.01.004](https://doi.org/10.1016/j.disc.2016.01.004).
2. P. G. N. Szabó, *Bounds on the number of edges of edge-minimal, edge-maximal and l-hypertrees*, Discussiones Mathematicae Graph Theory 36 (2016), 259–278, [arXiv:1406.2714](https://arxiv.org/abs/1406.2714).

