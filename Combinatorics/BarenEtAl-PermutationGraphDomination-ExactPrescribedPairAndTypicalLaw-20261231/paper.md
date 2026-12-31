# Exact prescribed-pair counts and the typical domination number of permutation graphs

Blake Stone — 31 December 2026

## Abstract

Baren, Cory, Friedberg, Gardner, Hammer, Harrington, McGinnis, Waechter and Wong (2018, published 2021) ask in Open Problem 9.4 for the number of their permutation graphs of domination number two dominated by a specified pair of vertices. We give an exact polynomial-time arithmetic recurrence for all sizes and pairs. The method also counts graphs dominated by any specified nonempty set of arbitrary size, with or without universal vertices, in polynomial time, using relative-order inclusion-exclusion, a cut-composition dynamic program, and a least-universal-vertex decomposition. A separate probabilistic result shows that the domination number of a uniform permutation graph tends to two in every fixed positive moment: for an absolute δ>0, the probability that it exceeds two is O(n^(−δ)), whereas the probability that it equals one is 2/n+O(n^(-2)). With the same high probability there is a dominating edge. The multiscale proof uses Poisson approximation solely on a set of area O(log n/n), not conditioning a Poisson sample on its total size.

## 1. Definitions and source scope

For π in S_n, G_π has vertex set [n], and two distinct labels i,j are joined exactly when (i−j)(π^(-1)(i)−π^(-1)(j))<0. A set dominates if every vertex belongs to that set or has a neighbor in it. Write γ(G) for its minimum size. We count permutations, equivalently the corresponding graphs with their natural labels: each inversion set uniquely determines the relative order of all labels and hence the permutation. This is the convention of Baren et al. [1], Definition 2.1 and Lemma 2.3; this is not an unlabelled graph census.

The paper [1], §9, Open Problem 9.4, explicitly asks to count G_π with γ(G_π)=2 dominated by a fixed pair {u,v}. Its §3 (Theorems 3.2 and 3.4, Corollary 3.5) counts graphs dominated by a pair irrespective of whether γ=1. Its §2 gives universal-vertex counts, and in particular Proposition 2.4 counts (n−w)!(w−1)! permutations in which a specified vertex w is universal. These are direct antecedents. We combine and extend those counts to answer the specified minimum-pair question. We do not assert a full exact formula for g(n,k) or f(n,k,t) of the other open problems.

For a nonempty D⊆[n] define
    A(n,D) = #{π∈S_n : D dominates G_π},
    H(n,D) = #{π∈S_n : D dominates G_π and G_π has no universal vertex}.
Let Z(n) count permutations whose graph has no universal vertex; set Z(0)=1 and 0!=1. If D has size two, H(n,D) is exactly the requested count in Open Problem 9.4, since a nonempty graph has domination number one precisely when it has a universal vertex.

## 2. Exact count for an arbitrary specified dominating set in polynomial time

Write D={d_1<…<d_k}, and d_0=0,d_(k+1)=n+1. Let a_i=d_(i+1)−d_i−1 for 0≤i≤k, the number of remaining labels in interval i. Fix only the relative order σ of the k distinguished labels in π: π reads the distinguished subsequence d_(σ(1)),…,d_(σ(k)). The k+1 gaps in that order are numbered 0,…,k. Call an index i a cut if {σ(1),…,σ(i)}=[i], including 0 and k.

A remaining label in interval i that appears in gap j has no neighbor in D iff every smaller distinguished label is before it and every larger distinguished label is after it. Equivalently, the sets of distinguished labels preceding it in value and position are identical. Their cardinalities force i=j, and their equality forces i to be a cut. Conversely these two conditions ensure no neighbor in D. Thus, conditional on the relative order σ, each label in a cut interval has exactly one forbidden gap (its own); the other labels have none.

Use inclusion-exclusion on the events that an individual remaining label appears in its forbidden gap. For each cut i choose s_i of its a_i labels to be forced into that gap. Put r=Σ_i s_i. With the set of selected labels fixed, the joint relative order of those r labels and the k distinguished labels has precisely ∏_i s_i! possibilities: the distinguished subsequence is σ and each selected set must be placed in its prescribed gap in any order. Each fixed relative order of these k+r distinct labels is realized by exactly binom(n,k+r)(n−k−r)!=n!/(k+r)! full permutations. Consequently, writing
    R_i(z)=Σ_{s=0}^{a_i} (−1)^s binom(a_i,s)s! z^s,
the number of dominating completions with distinguished relative order σ is
    Σ_{r=0}^{n-k} [z^r] (∏_{cut i} R_i(z)) n!/(k+r)! .   (1)
The inclusion-exclusion counts are exact, with no restriction on the actual positions of distinguished labels.

For fixed σ, this is also equivalent to the ordinary rook-polynomial formula with the positions of D specified first: if the remaining position gaps have sizes b_j, the forbidden positions form rectangles a_i×b_i on distinct rows and columns for cut indices i; the corresponding signed rook factors are Σ_s (−1)^s binom(a_i,s)binom(b_i,s)s!z^s. The relative-order argument avoids enumerating the positions and performs the sum directly. Generic inclusion-exclusion and rook polynomials are classical methods, and the case k=2 of A(n,D) itself was counted in [1, Corollary 3.5].

We now avoid enumerating the k! relative orders too. A permutation of [l] is direct-sum indecomposable if it has no internal cut, i.e. no prefix of length i<l whose values comprise [i]. Denote their number by b_l for l≥1. Decomposing according to its first indecomposable component gives
    b_l=l!−Σ_{d=1}^{l−1} b_d(l−d)!.
Every relative order σ has a unique direct-sum indecomposable decomposition, obtained by splitting at all its cuts. If its exact cuts are 0=i_0<i_1<…<i_m=k, then the number of such σ is ∏_{j=1}^m b_(i_j−i_(j−1)), since the blocks are permutations of consecutive intervals of labels with no internal cuts. This is the classical direct-sum decomposition of permutations; the related connected-component decomposition is used in [1, §6].

Define integer polynomials
    F_0(z)=R_0(z),
    F_j(z)=R_j(z) Σ_{i=0}^{j−1} b_(j−i) F_i(z)  (1≤j≤k).
Induction on j shows that F_j sums, over all cut sequences ending at j, the factors R_i at their cuts times b_l at their successive block lengths. In particular
    F_k(z)=Σ_{σ∈S_k} ∏_{cut i of σ} R_i(z).
Summing (1) now yields the exact formula
    A(n,D)=Σ_{r=0}^{n-k} [z^r]F_k(z) n!/(k+r)! .         (2)

All polynomial degrees are at most n−k, since a cut sequence uses each interval at most once. With ordinary coefficient arithmetic, precomputing b_l costs O(k²) operations, forming all F_j costs O(k²n+kn²), and evaluation of (2) costs O(n) with precomputed factorials. Thus A(n,D) is computable in O(n³) arithmetic operations for an arbitrary prescribed nonempty D, without any dependence exponential in k. For each fixed k the simpler bound O_k(n²) is sufficient. Integer bit lengths are polynomial in n: the coefficient absolute sum of R_i is at most e a_i!, and the product over distinct intervals is at most e^(k+1)(n−k)!. The sum over partial cut sequences with weights b_l counts at most k! relative orders (with the same product-norm upper bound), so every intermediate coefficient has O(n log(n+2)) bits up to a constant factor. Multiplying by n!/(k+r)! remains polynomial bit length. The cases k=n and k=1 are included. The source's earlier count for an efficiently dominating set is different: efficiency requires each closed neighborhood to meet D exactly once, whereas (2) requires at least once.

## 3. A least-universal-vertex recurrence

If w is universal, the order of π is necessarily
    π_R , w , π_L,
where L=[1,w−1], R=[w+1,n], and π_L,π_R are arbitrary permutations of those respective label intervals. Indeed every smaller label must lie after w and every larger label before w; this is [1, Lemma 2.3]. All vertices in distinct blocks are adjacent. A vertex of L is universal in the full graph iff it is universal in the induced graph on L, because it is automatically adjacent to every vertex outside L. The same assertion holds for R. Therefore w is the least universal label iff the graph on L has no universal vertex. This gives, by disjoint partition according to the least universal label,
    Z(n)=n!−Σ_{w=1}^n Z(w−1)(n−w)! .                    (3)
This is the source's Theorem 2.6 universal-vertex recurrence expressed for the complement count Z.

For nonempty D define T_w(n,D) by the following exhaustive cases, writing D−w={d−w : d∈D} in the third case:
  (i) if w∈D or min(D)<w<max(D), set
        T_w=Z(w−1)(n−w)!;
  (ii) if max(D)<w, set
        T_w=H(w−1,D)(n−w)!;
  (iii) if min(D)>w, set
        T_w=Z(w−1)A(n−w,D−w).
Then
    H(n,D)=A(n,D)−Σ_{w=1}^n T_w(n,D).                    (4)

To prove this, partition the A(n,D) permutations that have a universal vertex by least universal w. In case (i), either D contains a universal vertex or it has a vertex on both sides of w. Either condition ensures domination of all three blocks, independently of within-block edges. The least-universal requirement on L is the sole restriction. In case (ii), D belongs entirely to L, so it dominates all of R and w automatically but must dominate L internally. The graph on L simultaneously has no universal vertex, exactly the condition H(w−1,D), and R is arbitrary. Similarly, in case (iii), D belongs entirely to R, where it must dominate; L only carries the least-universal requirement, and its count is Z(w−1). The relabeling of R to [n−w] subtracts w. All cases involve strictly smaller nonnegative sizes, and no call to A or H with an empty D arises.

Equations (2)–(4) therefore give a finite direct recurrence, without enumeration of n! permutations, with exact nonnegative integer final outputs. For an individual prescribed D of arbitrary size, every nontrivial recursive set argument is a shifted copy of that D in a contiguous interval of the original labels (each smaller subproblem restricts to an interval still containing D). Thus at most O(n²) such interval states are needed, and each uses the O(n³) arithmetic A-algorithm and at most n recurrence terms. This gives an O(n⁵) arithmetic bound, polynomial also in bit complexity, for arbitrary specified D without fixing its cardinality. In particular Q9.4 is resolved for each n≥2 and prescribed pair u<v; alternatively, a full table of all prescribed pairs for m≤n has O(n³) states, costing O(n⁵) arithmetic because k=2 has an O(n²) A-algorithm. These polynomial bounds in n are natural for enumerative problems whose exact counts can have Θ(n log n) output bits. No optimal exponent is claimed.

### Exact diagnostic

The following finite check independently enumerated all permutations of sizes 1 through 7 and all specified sets of sizes at most 3, computing closed-neighborhood union domination directly. The earlier position-rook formula and least-universal recurrence agreed on 154 state pairs (A,H) and all seven values of Z. Separate direct relative-order inclusion-exclusion and final cut-composition dynamic program checks agreed on A for every nonempty D and n≤7; the latter also checked H, totaling 247 (A,H) state pairs. The values of Z(1),…,Z(7) were 0,1,3,14,77,497,3676, consistent with the source's strong-fixed-point complement. State counts per n were 1,3,7,14,25,41,63 for the first check, and 1,3,7,15,31,63,127 for the final all-subsets check. This diagnostic is separate from the proof.

## 4. Typical domination: a multiscale corner construction

Let n≥2 and sample n independent uniform points in (0,1)². Almost surely no coordinate ties occur. Label by increasing y-coordinate and read the labels in increasing x-coordinate. This gives a uniform permutation of [n], and two points are adjacent precisely when their x- and y-orders are reversed. In this model the following deterministic sufficient event gives a dominating edge.

For 0<r,s≤1/4, let NW=[0,r]×[1−s,1], SE=[1−r,1]×[0,s], SW=[0,r]×[0,s], NE=[1−r,1]×[1−s,1]. Suppose NW and SE contain points and SW and NE contain none. Choose a point a in NW and b in SE. They are adjacent. A third point not adjacent to either must have both coordinates smaller than those of both a,b, or both larger than those of both. To check this, a nonedge means the point is in a common-order quadrant relative to each chosen vertex; the two mixed possibilities are impossible because x_a<x_b but y_a>y_b. Thus such a point lies in SW or NE, a contradiction. The selected pair is a dominating edge.

**Theorem.** For a uniform permutation π∈S_n, there is an absolute δ>0 such that
    P(there is no dominating edge in G_π) = O(n^(−δ)).               (5)
In particular P(γ(G_π)>2) satisfies the same bound, and hence is O_A((log n)^(-A)) for every fixed A>0.

**Proof.** Use natural logarithms. Choose a sufficiently large absolute constant B>2 as specified below. For n≥16 and
    0≤i<M,  M=1+floor(log(n/16)/log B),
set
    r_i=(4/n) B^i,   s_i=1/(n r_i).
Then both r_i and s_i are at most 1/4, their product is 1/n, and M∼log n/log B. Use the four corner rectangles described above at each scale.

First consider a Poisson point process of constant intensity n on the square. Rectangles of different corner types are disjoint. For any one corner type and scales i<j, the overlap has area r_i s_j=n^(-1)B^(-(j−i)). Let E be the set of points belonging to two or more of the 4M rectangles. From each rectangle remove E, giving pairwise disjoint measurable regions. The area removed from any single rectangle is at most (2/n)Σ_{h≥1}B^(-h)=2/[n(B−1)], by summing overlaps with earlier and later scales at that corner. Hence each remaining region has intensity between 1−2/(B−1) and 1, which is between 1/2 and 1 for B≥5. Disjoint Poisson regions have independent counts. At a given scale, call the event of positive counts in its remaining NW,SE and zero counts in its remaining SW,NE a carved success. Its probability is at least the absolute constant
    c=(1−e^(-1/2))² e^(-2)>0.
The carved-success indicators are independent across all M scales. If S is their sum, then
    P(S<cM/2)≤e^(cM/2) E e^(−S)
             ≤exp(−cM(1−e^(−1)−1/2))≤exp(−cM/8).       (6)

It suffices to prove that not all the carved successes can be contaminated by points in E, with an exponentially small error in M. For x in the square let m(x) count its containing rectangles, and set
    W=Σ_{Poisson points x} m(x) 1_{m(x)≥2}.
Every scale whose original rectangles contain a point of E is counted at least once in W; thus W bounds the number of possibly contaminated scales.

For one corner type, membership as a function of scale i is an interval of indices: in coordinates measured from that corner it requires both x_1≤r_i and x_2≤s_i, with r_i increasing and s_i decreasing. Therefore if x belongs to at least j rectangles, j≥2, their indices contain consecutive indices i,…,i+j−1. The point lies in the intersection of rectangles i and i+j−1. There are at most M such pairs in each corner type, each of area n^(-1)B^(-(j−1)). As different corners are disjoint,
    n |{x:m(x)≥j}|≤4M B^(-(j−1))  (j≥2).               (7)
Here |·| is planar area, and empty ranges j>M contribute zero.

The Poisson exponential formula for the finite-valued nonnegative weight m(x)1_{m(x)≥2} gives
    log E e^W = n∫ (exp(m(x)1_{m(x)≥2})−1) dx
       ≤ n Σ_{j≥2} e^j |{x:m(x)≥j}|
       ≤ 4M Σ_{j≥2} e^j B^(-(j−1))
       = 4M e²/(B−e).
The first equality also follows directly by partitioning the square into its finitely many multiplicity-level sets, whose Poisson counts are independent. The first inequality is pointwise because for m≥2 the summand j=m alone is e^m≥e^m−1. Choose once and for all B≥5 large enough that 4e²/(B−e)≤c/4. Markov's inequality gives
    P(W≥cM/2)≤exp(−cM/4).                               (8)
On the event S≥cM/2 and W<cM/2, at least one carved success is uncontaminated, and therefore its original rectangles give a dominating-edge certificate. No independence between S and W is assumed. Combining (6),(8) proves Poisson failure probability at most 2exp(−cM/8).

Now return to exactly n uniform points. All tested events depend only on the point process in U, the union of the 4M original rectangles, whose area a≤4M/n. The number of fixed-sample points in U is Bin(n,a); in the Poisson process it is Poisson(na). Conditional on either count, locations in U are independent uniform points there. To couple the counts, couple independently n Bernoulli(a) variables and n Poisson(a) variables, each pair with discrepancy probability d_TV≤a²: in the one-variable comparison the only probability deficit of Poisson(a) relative to Bernoulli(a) is at 1, of size a(1−e^(−a))≤a². Thus the total variation distance between the two counts is at most n a², by the union bound. Conditional on equal counts, use the same uniform locations in U, yielding a point-process coupling with discrepancy probability at most n a²≤16M²/n. This is precisely the elementary local Poisson approximation, not conditioning the global Poisson process on its total count.

The fixed-size failure probability is consequently at most 2exp(−cM/8)+16M²/n. As M∼log n/log B, it is O(n^(−δ)) for the absolute δ=c/(16 log B)>0 (which is less than 1/2). This proves (5). ∎

A dominating edge implies that the graph is connected (each vertex joins at least one endpoint of the edge). It is also a total dominating set and a paired dominating set. Thus the same certificate implies typical total and paired domination number two (both cannot be below two in a nonempty loopless graph), and ordinary connected domination number at most two. These are corollaries of the certificate, not separate claims on other variants.

## 5. Exact asymptotic probability of domination number one and moment convergence

For w∈[n], Proposition 2.4 of [1] gives the probability of w universal as
    (w−1)!(n−w)!/n! = 1/[n binom(n−1,w−1)].
Vertices 1 and n each have probability 1/n. The joint event requires the order n, any permutation of the interior labels, 1; its probability is 1/[n(n−1)]. A union bound on interior w yields O(n^(-2)): the two nearest endpoints each contribute 1/[n(n−1)], and for the other interior w the binomial denominator is at least binom(n−1,2). Therefore
    P(γ=1)=2/n+O(n^(-2)).                                (9)
Together (5),(9) give convergence γ→2 in probability. This does not give the exact asymptotic of P(γ≥3); it gives a polynomially decaying upper bound.

We prove all fixed positive moment convergence separately, so that rare large domination numbers cannot invalidate the assertion. For B'>0 fixed, let r=s=√(B' log n/n), for sufficiently large n that r≤1/4. The NW and SE squares each have area B' log n/n, so by the elementary bound (1−a)^n≤e^(−na) the probability that either is empty is at most 2n^(−B'). If both are occupied, choose one point from each. As before, every vertex not dominated by them lies in SW or NE; adding every point in those two squares to the dominating set gives
    γ≤2+X,
where X is the number of sampled points in SW∪NE. Since X is Bin(n,2B' log n/n), E e^X≤exp(2B'(e−1)log n). Markov's inequality gives
    P(X>[2B'(e−1)+B'] log n)≤n^(−B').
Hence P(γ>2+C(B')log n)≤3n^(−B').

For any real q>0 choose B'>q+1; use the polynomial bound (5). On the event γ≤2+C(B')log n, the q-th absolute centered moment is bounded by P(γ=1)+(C(B')log n)^q P(γ≥3). On the complement use γ≤n, giving the further bound 3n^(q−B'). Every term tends to zero. We conclude
    E|γ(G_π)−2|^q → 0    for every fixed q>0.             (10)
Since P(connected)→1, (5), convergence in probability and (10) also hold under conditioning on connectivity, by dividing the relevant nonnegative expectations by P(connected). We do not give the conditional analogue of the coefficient 2/n in (9), which could require more precise connectivity information.

## 6. Attribution and priority scope

[1] T. Baren, M. Cory, M. Friedberg, P. Gardner, J. Hammer, J. Harrington, D. McGinnis, R. Waechter, T. W. H. Wong, *On the domination number of permutation graphs and an application to strong fixed points*, Discrete Applied Mathematics 288 (2021), 20–34, DOI 10.1016/j.dam.2020.08.021, arXiv:1810.03409v1 (2018), actual §9 Open Problem 9.4 (printed p.18). Source Definition 2.1, Lemma 2.3 and Proposition 2.4 and universal recurrence §2, plus source's unrestricted pair-domination formula Theorems 3.2 and 3.4, Corollary 3.5, are explicitly credited. In particular neither those antecedent counts nor generic rook-polynomial inclusion-exclusion are novel claims.

The source-specific contributions are the exact minimum-pair count recurrence (with a polynomial-time arbitrary-size distinguished set generalization for excluding universal vertices), and the multiscale typical-domination theorem in the uniform permutation model. The source's other general minimum-domination enumeration questions remain outside scope. The journal metadata and actual arXiv text were checked. A preliminary current/historical targeted search of both questions found only the source, its OEIS sequences, standard algorithms for minimum dominating sets, and a different random permutation-tree model; the raw WRS 14,045-record and AIRR 5,021-record title/ID checks found no exact source match, and the exact own repository source-ID check was empty. Broader independent priority review is requested before publication.
