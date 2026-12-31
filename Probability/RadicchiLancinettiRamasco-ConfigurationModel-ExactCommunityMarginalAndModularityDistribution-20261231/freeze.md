# Exact polynomial-time marginal and modularity laws for configuration-model communities

Filippo Radicchi, Andrea Lancichinetti and José J. Ramasco, *Combinatorial approach to Modularity*, Phys. Rev. E 82 (2010), 026102, DOI 10.1103/PhysRevE.82.026102, arXiv:1004.5283v2, §II.C p.4 explicitly leave the analytical evaluation of their joint internal-edge marginal (9) open for an arbitrary number of communities. Their direct enumeration has a number of indices growing quadratically with community count and their Eq. (12) uses an independence approximation. We give exact formulas and polynomial-time algorithms for any number of communities, both for individual joint atoms and for the complete probability distribution of the total internal-edge count (therefore their fixed-partition modularity Eq. (15)), in the undirected, directed and bipartite stub-pairing models. The underlying Hermite/matching and rook-poly-nomial identities are classical (Azor–Gillis–Victor, Godsil, Joni–Rota), explicitly credited below; our contribution is their application to the stated network-science marginal and distribution with an explicit complexity bound, not a new generic matching identity. We also identify the directed C=3 exception to the source's no-sum statement.

## 1. Undirected pairing model

There are 2M distinct labelled stubs, partitioned into C color classes of nonnegative sizes d_1,...,d_C, with sum d_i=2M. Uniformly pair all stubs. Pairing within a color is an internal edge; let X_i count these pairs in color i and S=sum_i X_i. This is exactly the distribution of internal edge counts of a fixed vertex partition in the original configuration multigraph model: assign distinct labels to all stubs, and then forget the distinctions among the stubs of individual vertices within each group. The source's uniform sequences of repeated node labels are equivalent to uniform permutations of distinct stubs followed by forgetting labels, because every sequence has exactly the same product of node-degree-factorial preimages. Every pairing of the distinct stubs occurs in exactly 2^M M! permutations. Thus the uniform matching sample space of size D_M=(2M−1)!! is valid for the source's Eqs. (7)–(9). Loops and parallel edges are permitted, as in the source. We do not condition on graph simplicity. Set (−1)!!=1.

For an integer d≥0 define the polynomial
  A_d(u)=sum_{a=0}^{floor(d/2)} A(d,a) u^a,
  A(d,a)=d!/[2^a a!(d−2a)!].
The coefficient is the number of ways to select a size-a matching within d labelled stubs, with A(d,0)=1. Write [u^k] for coefficient extraction. The following three expressions answer the exact joint and total questions.

**Theorem 1.** For any integer vector x=(x_1,...,x_C) with 0≤2x_i≤d_i, put b_i=d_i−2x_i and R=M−sum_i x_i. Then
  Pr(X_i=x_i for every i)
   = (product_i A(d_i,x_i))/D_M
       ·sum_{k=0}^R (−1)^k(2R−2k−1)!! [u^k] product_i A_{b_i}(u).       (1)
Invalid x have probability zero. In addition, the full multivariate probability generating function is
  E product_i z_i^{X_i}
   = D_M^{-1} sum_{k=0}^M D_{M−k} [u^k] product_i A_{d_i}(u(z_i−1)).    (2)
In particular let a_k=[u^k] product_i A_{d_i}(u). The entire scalar law of S is determined by
  Pr(S=s)=D_M^{-1} sum_{k=s}^M (−1)^{k−s} binom(k,s) a_k D_{M−k}.      (3)
Every single atom (1) and all M+1 values in (3) can be computed using O(C+M²) integer arithmetic operations and O(C+M) stored integers of polynomial bit length. The full multivariate formula (2) has a compact arithmetic representation; no polynomial bound is asserted for writing all its coefficients explicitly.

**Proof.** Select the internal matchings of sizes x_i independently in each group: there are product_i A(d_i,x_i) possibilities. The remaining 2R stubs must all pair across distinct colors. Such pure pairs are counted by inclusion-exclusion on the forbidden within-color edges. A set of forbidden edges can occur simultaneously only if it is a matching; selecting k of them gives exactly [u^k] product_i A_{b_i}(u) possibilities, and their unmatched vertices have (2R−2k−1)!! unrestricted completions. Inclusion-exclusion proves (1), with no overcount because the internal matchings of a final pairing are uniquely determined.

Equivalently, for a standard normal random variable Z and the probabilists' Hermite polynomial He_d(z)=sum_a (−1)^a A(d,a) z^{d−2a}, the pure-pair factor in (1) equals E product_i He_{b_i}(Z). This is exactly the old multipartite Hermite count, since the even Gaussian moments are double factorials. We include the elementary proof to make the application independent of any normalization convention.

For (2), for each completed pairing multiply a factor z_i=1+(z_i−1) for every internal edge in color i, then expand the product. Each marked subset of internal edges is a matching, counted by the product of A-polynomials with argument u(z_i−1). A marked subset of k edges extends to D_{M−k} unrestricted pairings. Summing over all pairings and interchanging the finite sums proves (2). Set every z_i=z and expand (z−1)^k to obtain (3).

To compute the univariate products, build the coefficient arrays successively by ordinary convolution. Each factor degree p_i equals floor(d_i/2) (or floor(b_i/2)); sum_i p_i≤M. Skip degree-zero factors since their value is 1. The total pair-convolution multiplication/addition count is O(sum_i (1+p_i)(1+sum_{j<i}p_j))=O(M²), because the number of nonconstant factors is at most M; reading zero factors costs O(C). The A coefficients can be computed by their factorial formula, or consecutively by multiplication and exact division. The D and binomial coefficients can be precomputed or generated iteratively (a binomial row at a time for (3)). Equation (3) is a triangular transform using O(M²) additional operations and O(M) stored integers. The coefficients A(d,a) and all intermediate products and sums count subsets of disjoint pairs on at most 2M stubs, or are their signed linear combinations with completion factors and binomial multipliers. Each coefficient is at most (2M)!·2^{O(M)}; enlarging this bound to ((2M)!)²·2^{O(M)} suffices for all temporary products and signed partial sums. Every integer therefore has O(M log(M+2)) bits, and elementary integer algorithms give polynomial bit complexity in the number of explicitly represented stubs plus C. This is pseudo-polynomial if only binary degree totals are supplied and M itself is exponentially large relative to their bit encoding; our complexity claim uses M as a size parameter, as the source also does. QED.

**Nonnegative alternative for (1).** Process the residual groups one at a time. Maintain F_i(o), the number of ways to pair some of the stubs in the first i groups across distinct processed colors, leaving exactly o open stubs to be paired with later colors. Each edge whose two ends are in processed groups is either already formed when its later group was processed, or does not occur in the eventual matching. This recurrence counts the possible partial matchings with that convention; only the open count matters for the number of extensions. Set F_0(0)=1. On adding color i of size b_i, choose t of its stubs and match them injectively to t of the o previous open labelled stubs. The transition is
  F_i(o+b_i−2t) += F_{i−1}(o) binom(b_i,t) (o)_t,
      0≤t≤min(o,b_i),
where (o)_t=o(o−1)...(o−t+1). No within-color edge is created. Every cross-color perfect pairing uniquely yields exactly these decisions ordered by its later endpoint color, and every sequence of decisions with final open count zero is a cross-color perfect pairing. Hence the pure count equals F_C(0). Skip b_i=0. The recurrence is O(sum_i M(1+b_i))=O(M²) after skipping zeros, using O(M) memory and no cancellation. It also gives the exact support condition: the residual pure count is positive iff max_i b_i≤R. Necessity is immediate. For sufficiency, if R≥1 choose one stub each from two largest nonempty groups and pair them; any group initially of size R is among these two (there are at most two), so the remaining maximum is at most R−1. Induct on R, with the empty matching for R=0.

## 2. Modularity and exact fixed-partition significance

The mean internal count is
  E X_i = binom(d_i,2)/(2M−1),
by summing over all possible within-color pairs, each having probability 1/(2M−1), for M≥1. The source's centering in (13) is V=sum_i E X_i. Its modularity for the fixed partition is Q=(S−V)/M. Therefore Eq. (3) computes exactly the entire null distribution (15), by associating each integer s to Q=(s−V)/M, and computes every exact upper-tail probability by summing the appropriate coefficients. Any alternative deterministic centering based on the same degrees (e.g. standard Newman–Girvan center sum_i d_i²/(4M)) merely shifts this distribution. M=0 gives S=0 deterministically but the normalized modularity is undefined, so exclude that case from modularity normalization. This does not compute the distribution of the optimized maximum over all vertex partitions: the fixed-partition qualification is essential.

The same scalar probabilities compute the exact degree-corrected, fixed-partition Surprise statistic of Nicolini's 30 March 2025 primary note *Configuration-model Surprise for community detection*, Eqs. (8)–(9),(21), which retains the full block-matrix marginalization sum:
https://carlonicolini.github.io/sections/science/2025/03/30/Configuration-model-surprise-for-community-detection.html
This is an additional direct application of (3); the definition of this tail statistic and its block law are not new.

## 3. Directed and bipartite configuration models

There are now M distinct out-stubs and M distinct in-stubs, with class sizes a_i and b_i respectively, sum_i a_i=sum_i b_i=M. A uniform bijection between the two stub sets creates the M directed edges. For bipartite graphs, the two sides play the roles of out and in; the color classes may contain vertices from both sides, corresponding to the Barber modularity convention stated by the source in §V. The sample space is M! bijections, which matches the source's two independent uniform sequences of labels by forgetting distinct stub labels. Define X_i to count color-i-to-color-i matches, and S=sum_i X_i.

For nonnegative a,b let
  B_{a,b}(u)=sum_{j=0}^{min(a,b)} B(a,b,j)u^j,
  B(a,b,j)=binom(a,j)binom(b,j)j!.
The coefficients count size-j partial bijections between the two labeled class sets.

**Theorem 2.** For integer targets 0≤x_i≤min(a_i,b_i), put a'_i=a_i−x_i, b'_i=b_i−x_i and R=M−sum_i x_i. Then
  Pr(X_i=x_i for every i)
   = product_i B(a_i,b_i,x_i)/M!
      ·sum_{k=0}^R (−1)^k (R−k)! [u^k] product_i B_{a'_i,b'_i}(u).    (4)
The full joint PGF and the total law are
  E product_i z_i^{X_i}
   =(M!)^{-1} sum_{k=0}^M (M−k)! [u^k] product_i B_{a_i,b_i}(u(z_i−1)), (5)
  Pr(S=s)=(M!)^{-1} sum_{k=s}^M (−1)^{k−s}binom(k,s)c_k(M−k)!,
     c_k=[u^k] product_i B_{a_i,b_i}(u).                                (6)
These evaluate every joint atom and the entire scalar distribution in O(C+M²) arithmetic and O(C+M) integer storage of polynomial bit length. The support of (4), subject to the initial individual bounds, is precisely the additional inequalities a'_i+b'_i≤R for all i.

**Proof.** Select the required internal partial bijections first. In the residual bipartite board, the forbidden edges are the disjoint full rectangles a'_i×b'_i. Inclusion-exclusion over subsets of forbidden positions that form partial bijections yields (4): a marked subset of k pairs extends to (R−k)! residual bijections. This is the classical rook-polynomial inclusion-exclusion formula for the complement of a board; the rectangular factors have the elementary coefficients B above. Marking any subset of internal edges in the original full pairing proves (5) by the same expansion as (2), and setting every variable equal yields (6). The total univariate product degrees are at most M; the same integer bounds, storage and arithmetic arguments apply. For the support, consider the residual allowed bipartite graph, where each left vertex of color i is adjacent to every right vertex outside color i. If a subset of left vertices involves at least two different colors, its neighborhood is all R right vertices; if it uses just color i, its neighborhood has size R−b'_i. Hall's matching theorem thus gives a perfect allowed matching iff a'_i≤R−b'_i in each color, as claimed (including R=0). QED.

For M≥1, E X_i=a_i b_i/M by the probability 1/M of any given out-in match. This computes the exact directed/bipartite fixed-partition modularity distributions under the corresponding degree-based deterministic centers.

**Correction to source §V.** Immediately before Eq. (21), the paper states that for directed C=2 and C=3, as in the undirected model, the cross-count sum is effectively unnecessary. It is true for C=2, but not generally for C=3 in the directed model: choose a_i=b_i=1 for i=1,2,3, and x_i=0. Both the directed 3-cycle and its reverse have the prescribed margins and zero diagonal, with distinct off-diagonal tables. The directed residual count is 2, not the count of a single forced table. Formula (4) gives it directly. This is only a correction of the no-sum claim, not of the valid directed block law in (19)–(20).

## 4. Relation to prior work and exact scope

Primary Radicchi–Lancichinetti–Ramasco source arXiv:1004.5283v2 printed pp.2–4 and 8, Eqs. (2),(5)–(15),(19)–(21), directly inspected. The joint count, total marginal, fixed-partition significance, and directed/bipartite model definitions are in that paper. Its analytical closed-form obstacle and exponential-in-C direct computation are specifically addressed here, and the independence approximation is unnecessary for exact evaluation at the stated complexity. We do not claim its full block probability laws or the null model are new.

The underlying matching identities substantially predate the source. R. Azor, J. Gillis and J. D. Victor, *Combinatorial Applications of Hermite Polynomials*, SIAM J. Math. Anal. 13 (1982), 879–890, DOI 10.1137/0513062, directly treat homogeneous and pure pairings among specified groups by Hermite integrals (publisher abstract inspected). C. D. Godsil, *Hermite polynomials and a duality relation for matchings polynomials*, Combinatorica 1 (1981), 257–262, DOI 10.1007/BF02579331, is an antecedent of the same complement-matching identity. Godsil and Lass, *Matching polynomials and duality*, Combinatorica 24 (2004), 427–440, includes the general matching-polynomial/normal-expectation formulation (primary indexed pp.3,6). Directed and bipartite counting is the old rook polynomial complement formula, including Joni–Rota and Godsil; see P. M. Kayll, *Another short proof of the Joni-Rota-Godsil integral formula for counting bipartite matchings*, Contributions to Discrete Mathematics 4 (2009), which explicitly uses inclusion-exclusion and discusses the earlier disjoint complete bipartite case (primary article abstract inspected). These are essential antecedents, not novelty claims. All formulas here have independent elementary proofs and the new scope is their explicit network-marginal use and uniformly quadratic arithmetic evaluation.

Targeted current and historical source/title/author queries, exact configuration-model joint internal edge marginal/rook/Hermite and total modularity generating-function queries, including the last 90 days, found the classical counting identities, source and Nicolini's explicit block marginal, but no exact preceding network-law product-array algorithm of the stated scope. Own exact arXiv-ID query gave zero; raw WRS 14,045 and AIRR 5,021 source/title and configuration-modularity searches had no matching record. Priority claim is limited to the explicitly derived application, not to classical inclusion-exclusion, the multinomial block law, or the longstanding matching-count formula. No maximum-modularity optimization, graph simplicity conditioning, or arbitrary weighted-edge null model is treated.
