# Six points do not suffice: exact counterexample to the DPT MST-ratio conjecture

Candidate independent mathematical disproof, 2026-12-28. No public edits, no first-priority or accepted-solution claim before independent validation. Exact rational/integer interval certificate; no floating-point reliance. The six-point case is the first unresolved cardinality in source.

## Source and priority

Adrian Dumitrescu, János Pach, Géza Tóth, *Two Trees Are Better than One*, SIAM J. Discrete Math. 39(3), 2025, DOI 10.1137/24M1685365. Primary preprint arXiv:2312.09916v2 (31 Dec 2023), https://arxiv.org/html/2312.09916v2 §1 Conjecture 1, lines43–65. For a finite set P of distinct planar points, let w(P) be Euclidean minimum spanning tree total length, and gamma(P) the maximum of [w(R)+w(B)]/w(P) over all partitions into two nonempty subsets R,B. Conjecture1 asserts gamma(P)>1 for every n>=6. Source Theorem3 proves this for n>=12, via disjoint nearest-neighbor disks, Lemmas7–9; §2 exhibits gamma<=1 for sizes3,4,5. Published abstract https://epubs.siam.org/toc/sjdmec/39/3 still gives n>=12. Our witness refutes exact Conj1 at n=6, even strict inequality gamma<1. Theorem3 unaffected; actual threshold between7 and12 unresolved here.

Current direct source title/ID and authors counterexample query found source, and https://mathdb.com/p/361172/the-six-point-mst-ratio-conjecture-for-planar-point-sets currently indexed as open with zero listed solutions. Conventional source/ID and indexed LTS/WRS/Hexagon/AIProofWatch searches did not yield another counterexample. Live blakestone-x/math exact 2312.09916 code search returned zero. Direct later paper Ameli–Motiei–Saghafian, arXiv:2409.11079 current HTML https://arxiv.org/html/2409.11079 §1.1 lines86–89 cites n>=12 and addresses maximizing MST ratio complexity and bounds; its own Conjectures1–5 concern different questions (not refuted by present witness). Its 2026 proceedings publication named *On the MST-ratio*. Source Cultrera et al. originated ratio question and lattice setting, credited by DPT. Priority remains provisional; root to verify direct specialty archives independently. No claim about exact minimal possible gamma or optimal eventual threshold.

## Exact theorem

Take ordered points p0=(1,0), p1=(3,1), p2=(5,4), p3=(1,4), p4=(0,2), p5=(2,2). These six points are distinct and lie in [0,5]^2. Then

    w(P) = sqrt(2)+2+2 sqrt(5)+sqrt(13)
    max_{R,B} [w(R)+w(B)] = 2 sqrt(13)+sqrt(5)+2
    gamma(P) < 1.

The difference is sqrt(2)+sqrt(5)-sqrt(13)>0 by strict triangle inequality on vectors (1,1) and (2,1), whose sum is (3,2). Numerically gamma≈0.9961076705 only for orientation; exact proof follows.

## Complete finite certificate

Squared lengths for i<j, sorted by value with lexicographic ties, are:

  (1,5,2), (4,5,4), (0,1,5), (0,4,5), (0,5,5), (3,4,5), (3,5,5),
  (1,4,10), (1,2,13), (1,3,13), (2,5,13), (0,3,16), (2,3,16),
  (2,4,29), (0,2,32).

Kruskal on squared lengths is valid since square root is strictly increasing, including ties. On P, the selected edges (1,5), (4,5), (0,1), (3,4), (1,2) have precisely lengths sqrt(2),2,sqrt(5),sqrt(5),sqrt(13), proving displayed w(P). For clarity no dependence on tie-breaking for total weight. Alternatively the edge-count changes of threshold connected components give same five squared lengths.

Represent R as a mask m of bits indexed 0 to5. Every unordered bipartition has unique mask m odd, 1<=m<=61 (put p0 in R), with B=63 xor m. Kruskal independently on each part gives these four squared edge lengths combined (singleton contributes zero). To independently certify upper bounds even without optimality of these trees, every row is four valid edges selected by exact rule. Last column is sum of integer ceilings of 1000*sqrt(edge squared length).

|m|four squares|integer upper|
|--:|:--|--:|
|1|2,4,5,13|9258|
|3|5,4,5,13|10080|
|5|32,2,4,5|11309|
|7|5,13,4,5|10080|
|9|16,2,4,13|11021|
|11|5,13,4,13|11449|
|13|16,16,2,4|11415|
|15|5,13,13,4|11449|
|17|5,2,5,13|9495|
|19|5,5,5,13|10317|
|21|5,29,2,5|11275|
|23|5,5,13,5|10317|
|25|5,5,2,13|9495|
|27|5,5,5,13|10317|
|29|5,5,16,2|9889|
|31|5,5,5,13|10317|
|33|5,5,10,13|11243|
|35|2,5,5,16|9889|
|37|5,13,5,10|11243|
|39|2,5,13,5|9495|
|41|5,5,10,13|11243|
|43|2,5,5,29|11275|
|45|5,5,13,10|11243|
|47|2,5,5,13|9495|
|49|4,5,13,13|11449|
|51|2,4,5,16|9652|
|53|4,5,13,13|11449|
|55|2,4,5,13|9258|
|57|4,5,5,13|10080|
|59|2,4,5,5|7889|
|61|4,5,5,13|10080|

Integer floor/ceil pairs for sqrt(d)*1000: 2:(1414,1415), 4:(2000,2000), 5:(2236,2237), 10:(3162,3163), 13:(3605,3606),16:(4000,4000), 29:(5385,5386), 32:(5656,5657). Each checked merely by squaring integers. Full w(P)>=11491/1000 while every sum<=11449/1000. Therefore strict counterexample certified independent of numerical rounding. The four maximal rows m∈{11,15,49,53} carry exact radical sum 2sqrt(13)+sqrt(5)+2 lower-bounded by (2*3605+2236+2000)/1000=11446/1000; every other upper<=11415/1000, proving the exact maximum as well. In particular no reliance on tiny uncertain equality between competing radicals.

## Robustness

Perturb each point by Euclidean distance at most eps while retaining distinctness. Every edge length changes by at most2eps, and MST on k points is minimal over finite (k-1)-edge trees, hence w changes by at most2(k-1)eps. The difference w(P)-[w(R)+w(B)] changes by at most 10eps+8eps=18eps, simultaneously all 31 partitions. Original gap >=42/1000. For example eps<1/1000 leaves every partition strictly shorter than original tree. Generic rational perturbations avoid collinear triples, equal distances and cocircular quadruples if desired, since each bad condition is a nonzero polynomial and finitely many. Thus no dependence on ties or degeneracy.

## Exact reproducible check

Companion JS uses integer squared lengths and lexicographic Kruskal, BigInt floor/ceil via exact loop, no floating point; independently reproduces all 31 rows and lower bound, checks exact-max row radical multiset and strict inequality. This finite checker is evidence, not Lean verification. Mathematical certificate above is independently checkable using only small integer arithmetic.

No claim all sizes7–11, complexity, random lattice, or source's large-cardinality result. Open neighborhood refutation and small-grid witness at first unresolved cardinality.