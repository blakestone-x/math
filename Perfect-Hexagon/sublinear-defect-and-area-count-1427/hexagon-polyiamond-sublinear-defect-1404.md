# Sublinear defect in the Sophie Taeuber–Arp hexagon problem

Root proof candidate Dec22. Primary Erika Roldán, The Sophie Taeuber-Arp Problem: Partitioning Hexagons into Non-Congruent Convex Polyiamonds, arXiv:2612.12915v1, December 8 2026, Section 1.2 and §10 (https://arxiv.org/pdf/2612.12915v1). Author explicitly states even all-n o(n) bound open; S_triangle(n) least defect over ≥2 pairwise noncongruent convex lattice polyiamonds partitioning regular hex side n. No perfect partition known, prior no n≤38. Targeted search Dec22 no matching subsequent sublinear bound found. Adapt Garrison–Seiler–Semchankau arXiv:2609.01998v1 Theorem2.2 strip construction for square Mondrian O(n^{5/6}), primary https://arxiv.org/html/2609.01998v1; new global noncongruence across three rhombi via disjoint strip-width ranges, with simpler exact fixed-cardinality consecutive subset lemma and explicit constants. This is a full answer to the specific published o(n) bound question, not perfect/equal partition or bounded defect. Novelty provisional, independent audit requested.

## Theorem
For all sufficiently large integers n, regular triangular-lattice hexagon hex(n) has a partition into pairwise noncongruent convex polyiamonds with defect ≤ 400 n^{5/6}. In fact all pieces may be 60° lattice parallelograms. Hence S_triangle(n)=O(n^{5/6})=o(n), also all finite n after adjusting universal constant (small n partitions exist by a noncentral cut for n≥2; n=1 known explicit 3-triangle-based partition). No assertion of optimal exponent.

## Consecutive subset sum
For integers M>l≥0, 1≤k≤2l+1, the sums of k DISTINCT integers of [M−l,M+l] are exactly all integers in
[k(M−l)+k(k−1)/2, k(M+l)−k(k−1)/2].
Proof: write strictly increasing s_i=(M−l)+(i−1)+u_i, with 0≤u_1≤...≤u_k≤2l−k+1. Any integer total u between 0 and k(2l−k+1) is obtainable by putting u_i=floor(u/k) for first k−(u mod k), and +1 for remaining entries; cap holds even at max total. Thus the interval has center kM and half-width k(l−(k−1)/2). This is elementary subset sum fact, credited as simplification of Garrison et al. Lemma2.4 approach.

## Construct three disjoint width pools
In triangular-lattice axial coordinates edges along (1,0),(0,1),(1,−1), regular hexagon is |x|,|y|,|x+y|≤n. Joining its center to every second vertex partitions it into three congruent lattice parallelograms (rhombi) with adjacent sides n and 60°/120° angle, each area 2n² unit triangles. Fix lattice-aligned coordinate basis in each rhombus. In rhombus j=1,2,3 choose distinct integer strip widths from three disjoint pools
[M_j−l,M_j+l], M_j=⌊(2j+1/2)√n⌋, l=⌊√n/2⌋.
Pools respectively asymptotic [2,3]√n,[4,5]√n,[6,7]√n, hence disjoint for large n. Set k_j nearest integer to n/M_j (ties arbitrary). Then k_j/√n→1/(2j+1/2), so 1≤k_j≤2l+1. Difference |n−k_jM_j|≤M_j/2=O(√n). Meanwhile k_j(l−(k_j−1)/2)/n→(1/(2(2j+1/2)))(1−1/(2j+1/2))>0. Thus for sufficiently large n, n lies in exact consecutive-subset interval. Choose k_j distinct widths summing to n. Place strips along one of each rhombus's basis directions, other dimension n. No width repeated anywhere in all three rhombi, and every width w satisfies √n≤w≤8√n for large n (deliberately generous).

## Choose distinct heights and synchronize areas
Fix common target area in unit triangles T=2 n^{7/6}. For each width w, choose heights from integer interval [M_w−L,M_w+L], where M_w=nearest integer to n^{7/6}/w, L=⌈12 n^{1/3}⌉. Let k_w be nearest integer to n/M_w. Write α=w/√n∈[1,8]. Uniformly as n→∞,
M_w=n^{2/3}/α+O(1)>L,
k_w=α n^{1/3}+O(1),
and
k_w(L−(k_w−1)/2)=α(12−α/2)n^{2/3}+O(n^{1/3})≥8 n^{2/3} for large n if use conservative constant (min α(12−α/2) on [1,8] is11.5). Also |n−k_w M_w|≤M_w/2≤(1/2)n^{2/3}+1, and 1≤k_w≤2L+1. So exact subset lemma gives k_w distinct heights h summing to n within interval. Every height h≥n^{2/3}/8 −1−L>8√n for all sufficiently large n. Tile w×n strip with lattice parallelograms of dimensions w×h in those heights. Because ALL widths globally distinct, and ALL heights greater than ANY width, unordered pairs (w,h) distinct across strips/rhombi; within strip heights distinct. A lattice parallelogram of 60°/120° angle is determined up to Euclidean congruence by unordered adjacent lengths; thus pairwise noncongruence even under rotation/reflection. All vertices lattice, convex parallelograms, disjoint interiors, cover hex exactly.

Area of each tile in unit triangles is 2wh and
|2wh−2n^{7/6}|≤2w(L+1/2)≤16√n(12n^{1/3}+3/2)=192 n^{5/6}+24 n^{1/2}.
For sufficiently large n (e.g. n^{1/3}≥3), this ≤200 n^{5/6}, so total defect ≤400 n^{5/6}. Finite exceptional n handled individually since known partitions exist (for n≥2 a single noncentral chord gives unequal areas; n=1 use known 3 pieces areas1,2,3). This proves all-n big-O. Explicit constructive integer computation uses kth interval formula, no optimization. Could also sharpen constant, not primary objective.

This transfers prior square proof in a way that avoids the key cross-rhombus collision; no claim a new method for Mondrian square or solution to perfect hexagonal partition. No external actions.