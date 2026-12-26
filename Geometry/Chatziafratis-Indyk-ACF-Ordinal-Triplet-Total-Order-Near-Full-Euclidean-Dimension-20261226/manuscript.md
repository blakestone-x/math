# Exact feasible rank matrices and asymptotically full Euclidean dimension for triplet ordinal embeddings

Research manuscript, revised prior-aware version, 26 December 2026. Independent internal mathematical audit passed, including revised prior scope and full-order implication. Priority provisional.

Source: David J. Aldous, Madelyn Cruz and Shi Feng, *Markov chains and mappings of distributions on compact spaces II: Numerics and Conjectures*, arXiv:2403.18153, https://arxiv.org/pdf/2403.18153, §5.1 (printed p.13, following their example rank table). They define an n×n rank matrix R as a matrix each of whose rows consists of 1,...,n in some order with diagonal entries 1. Feasibility means it arises from a symmetric metric distance matrix with distinct unordered-pair distances. They explicitly say they do not know precise conditions characterizing feasibility. Lemma 6 addresses the special Latin square case. We give the exact general criterion, deterministic constructive algorithm, enumeration asymptotics, and a strengthened asymptotically sharp Euclidean dimension lower bound. Chatziafratis and Indyk (SOSA 2024, arXiv:2312.13490v1, Theorem 3.1) established a worst-case triplet ordinal dimension lower bound asymptotic to n/2. By removing the rotational and translational degrees of freedom before polynomial sign counting, we improve this to n−O(n/√log n), matching the leading constant of the prior universal n−2 upper bound. The same sharp leading constant and random-order concentration follow for the stronger full pairwise-order realization problem, whose exact finite-n optimum remains open. In fact the bound holds with overwhelming probability for uniform feasible rank matrices and for metrics with independent continuous unordered-pair lengths in (1,2).

## 1. Characterization and algorithm

Let E be the set of unordered pairs of distinct labels in [n], with m=|E|=binom(n,2). Construct a directed comparison graph D(R) on E: from pair {i,j} to pair {i,k} put an arc when R_ij<R_ik, for distinct i,j,k. Formally its underlying graph is L(K_n), the line graph of the complete graph on the labels, with every edge oriented exactly once because adjacent unordered pairs share a unique label. For n≤2 this has no arcs.

**Theorem 1.** R is feasible iff D(R) is acyclic. Equivalently it suffices to test the smaller directed graph formed by only consecutive off-diagonal comparisons in each row. The decision and construction take O(n²) arithmetic/indexing operations (input size order n²; rational distance entries O(log n) bits).

Necessity: any symmetric metric realization assigns a single real value to every unordered pair. Each oriented arc requires strictly increasing distance along it, incompatible with a directed cycle. Sufficiency: a topological order e_1,...,e_m of the comparison graph supplies a strict linear order extending every row. Define the distances symmetrically by d(x,x)=0 and d(e_t)=1+t/(m+1), t=1,...,m. They are all distinct, strictly between 1 and 2; any triangle with distinct vertices satisfies d(x,z)<2<d(x,y)+d(y,z). Triangles with repeated vertices satisfy the usual inequalities immediately. The row rank order, including diagonal 0 as least distance, is exactly R. If m=0, use the one-point metric.

For the smaller graph, recover the inverse permutation of each row in O(n) indexing operations, skip the diagonal entry, and put an arc from each consecutive pair in that order to the next. Its paths already imply every original comparison, so acyclicity equivalent. There are m vertices and n max(n−2,0) arcs, constructing from n² entries and topologically sorting takes O(n²). A negative certificate is a directed cycle of strict pair inequalities; a positive certificate is the explicit topological order and rational metric. This directly resolves the source question, without requiring any metric optimization or numerical search.

## 2. Enumeration

**Theorem 2.** The exact number A(n) of feasible labelled rank matrices is the number of acyclic orientations of L(K_n), hence

    A(n)=|χ_{L(K_n)}(−1)|,

where χ is the chromatic polynomial. The first equality follows from Theorem 1 and the following converse: any acyclic orientation of L(K_n) restricts on each row's clique of incident edges of K_n to an acyclic tournament; such a tournament is uniquely a transitive ordering. Set R_ii=1 and use that unique ordering in the off-diagonal entries. The constructions are inverse. The chromatic polynomial identity is Stanley's classical theorem (*Acyclic orientations of graphs*, Discrete Math. 5 (1973), 171–178, doi:10.1016/0012-365X(73)90108-8), explicitly credited rather than asserted as a novel counting theorem.

For n≥3, write b=floor(n/2). Every total order of the m pairs induces an acyclic orientation. For any fixed acyclic orientation, the number of inducing total orders equals the number of its topological orders. At each deletion step of a topological sort, all current sources are nonadjacent in the induced line graph (an arc between two sources would enter one of them). Therefore their corresponding pairs form a matching of K_n of size at most b. At most b choices exist at each of m steps, yielding at most b^m total orders per orientation. Summing over all orientations gives

    A(n) ≥ m!/b^m.

For the upper bound use the elementary hyperplane arrangement representation. In R^m assign a real coordinate x_e to each pair e∈E. For every edge of L(K_n) impose the comparison hyperplane x_e=x_f. There are N=n binom(n−1,2)=m(n−2) distinct hyperplanes. Each chamber (connected component of the complement) corresponds to precisely one acyclic orientation, from comparing adjacent coordinates. Every orientation with a topological order has nonempty chamber, and every chamber's sign pattern is convex (intersection of open halfspaces), so this is a bijection. The standard bound of at most Σ_{j=0}^m binom(N,j) chambers of N hyperplanes in R^m follows by induction upon adding hyperplanes: the new number of chambers split is at most the number of chambers of the restricted arrangement in dimension m−1. For N≥m the binomial sum is bounded by (eN/m)^m: let t=m/N≤1; then Σ_{j≤m} binom(N,j)≤t^{−m}(1+t)^N≤(eN/m)^m. Consequently

    A(n) ≤ (e(n−2))^m.

Taking logarithms and Stirling's formula (or elementary factorial bounds), we obtain the matching leading exponent

    log A(n)=m log n+O(m)=(1/2)n² log n+O(n²).

There are exactly ((n−1)!)^n labelled rank matrices with independent arbitrary row permutations and fixed diagonal 1. Under the uniform model on that set,

    log P(R is feasible)=−(1/2)n² log n+O(n²).

Thus almost all independently prescribed distance rankings are incompatible with *any* symmetric metric, and the exponential scale is explicit. This model does not assert the same distribution as a random metric or a random Euclidean point set. The exact counts and asymptotics are for labelled matrices; no unlabelled equivalence quotient is implied.

## 3. Euclidean realization: prior upper theorem

For n≥3, every feasible R can even be realized by n distinct points of Euclidean R^{n−2}, with all off-diagonal unordered-pair distances distinct. Indeed choose a topological order of pairs from Theorem 1 and apply the established theorem of Víctor Hugo Almendra-Hernández and Leonardo Martínez-Sandoval, *On prescribing total orders and preorders to pairwise distances of points in Euclidean space*, Comput. Geom. 107 (2022), 101898, https://www.sciencedirect.com/science/article/pii/S0925772122000414, which gives R^{n−2} realization for every strict total order of all pairwise distances. This universal upper bound is their theorem; the 2022 paper's claimed matching lower bound is withdrawn in arXiv:2111.08895v2 (8 February 2026, correction to Corollary 4). Its upper theorem remains valid. Maldonado–Martínez-Sandoval–Raggi–Roldán-Pensado arXiv:2608.15853v3 (11 November 2026) §1 identifies the original Guttman upper theorem, with Lingoes's spectral proof, and explicitly records the exact optimum for strict orders as open. We credit these antecedents and make no assertion of exact sharp finite-n dimension. Since our metric condition already yields a strict total extension, this is an immediate application. For n=2, use two distinct points on the line.

The results so far answer the explicit source question about arbitrary finite metric rank matrices, and clarify the feasibility/counting structure that underlies finite stationary-map simulations. They do not solve stationary-map convergence in arbitrary planar spaces or any further ACF conjecture.

## 4. Asymptotically full Euclidean dimension

For a feasible labelled rank matrix R on n subjects, define dim_E(R) as the smallest integer d≥0 admitting a configuration of n distinct points x_i in R^d satisfying every strict comparison between distances sharing a common endpoint. Distances of disjoint pairs need not be distinct in this definition. Requiring all pair distances distinct gives the same minimum: a finite set of strict inequalities and of distinct-point conditions defines an open set in (R^d)^n, and the equal-distance equations for two distinct unordered pairs are nonzero quadratic polynomials with zero sets of empty interior for d≥1. Thus any realization can be perturbed arbitrarily slightly within its same ambient dimension to avoid all such ties. The d=0 case is possible only n=1. This is precisely the strict triplet ordinal embedding problem of Chatziafratis–Indyk on symmetric distance matrices with no ties.

**Theorem 3 (universal and typical dimension).** There is an absolute constant C>0 such that, uniformly over integers n≥3 and 1≤d≤n−1, if A_d(n) counts feasible labelled rank matrices realizable in Euclidean R^d, then

    A_d(n) ≤ (8e N/D)^D,        N=n binom(n−1,2),    D=nd−d(d+1)/2,          (3)

and

    log[A_d(n)/A(n)] ≤ −(n−d)(n−d−1) log(n)/2 + C n².                    (4)

In particular the maximum possible dim_E(R) satisfies

    n − O(n/√log n) ≤ max_R dim_E(R) ≤ n−2.                               (5)

For R chosen uniformly among feasible labelled matrices, there exist constants K,c>0 such that, for all sufficiently large n,

    P(dim_E(R) ≤ n−K n/√log n) ≤ exp(−c n²).                                (6)

For any fixed 0<α<1, the stronger fixed-fraction bound is

    P(dim_E(R) ≤ floor(αn)) ≤ exp(−((1−α)²/2)n² log n + O(n²)).              (7)

Both probability bounds also hold for the rank matrix of the elementary random metric formed by assigning independent identically distributed continuous random lengths in (1,2) to the unordered pairs and setting the diagonal to zero. The random metric here is not a model of a low-dimensional random Euclidean point cloud.

**Proof of (3): one triangular gauge, including all degenerate configurations.** Translate x_1 to 0. Write y_i=x_{i+1}−x_1 for 1≤i≤n−1. There is an orthonormal basis e_1,...,e_d of R^d such that y_i belongs to span(e_1,...,e_i) for every i≤d. To see this, choose nested subspaces F_i of dimension i, inductively: having F_{i−1}, the span of F_{i−1} and y_i has dimension at most i, so enlarge if necessary to dimension i and call it F_i. Start with F_0={0}; ultimately F_d=R^d. Choose an orthonormal basis adapted to the complete flag. This requires no affine independence of the first d+1 points, no pivoting of labels, no positive diagonal conditions, and no choices of countably many charts. A single fixed triangular coordinate subspace contains an isometric representative of every configuration.

Therefore all rank patterns realized in R^d are realized by matrices where row x_1 is zero, row x_{i+1} has only its first i coordinates potentially nonzero for 1≤i≤d, and all d coordinates are free in the remaining n−1−d rows. This is a linear coordinate space with precisely

    D = sum_{i=1}^d i + (n−1−d)d = nd−d(d+1)/2

real variables. Orthogonal changes of coordinates preserve every distance, hence every row-order comparison. There is no need to characterize which gauges are unique; overcounting all of this D-dimensional linear space is sufficient.

For each label i and unordered pair {j,k}⊂[n]\{i}, choose j<k and use the polynomial

    P_{i;jk}(x) = ||x_i−x_j||² − ||x_i−x_k||².

There are N such polynomials, all of total degree at most two in the D free triangular coordinates (fixed zero coordinates simply disappear). Each strict rank pattern yields one nonzero sign vector; conversely the signs determine all off-diagonal comparisons in every row, hence its rank matrix. Thus no two distinct rank matrices have the same strict sign vector. The classical Warren sign-pattern bound (1968, theorem on strict signs) says that N real polynomials of degree at most t in D≥1 variables, N≥D, attain at most (4etN/D)^D strict sign vectors. We have D≤m≤N for n≥3. Taking t=2 proves (3). This counts only strict row comparisons, so no issue concerning equality signs or incomparable disjoint pairs.

**Proof of (4)–(7).** Since N=m(n−2)≤n³/2, D≤m≤n²/2, the logarithm of (3) satisfies

    D log(8eN/D) ≤ D log n + D log(4e n²/D) ≤ D log n + C_1 n².

For the last step set x=D/n²∈(0,1/2]; the continuous extension at x=0 of x log(4e/x) is bounded on [0,1/2]. The bound is uniform, including d=1. Section 2 gives log A(n)≥m log n−C_2 n² with absolute constant C_2. Subtracting and using the exact identity

    m−D = (n−d)(n−d−1)/2

proves (4). If d is the floor of αn with fixed α<1 and n large, m−D=((1−α)²/2)n²+O(n); absorbing O(n log n) in O(n²) gives (7). For d≤n−K n/√log n, the leading negative term in (4) is at most −(K²/2)n²+O_K(n√log n); choose K large enough compared to C and take n large. Then (6) follows with c>0. Since not all feasible ranks belong to the event in (6), there exists a rank requiring dimension greater than that threshold. The universal upper n−2 was credited in Section 3, yielding (5).

In the iid continuous length model all m! strict total edge orders are equally likely. Section 2 proves at most b^m of these induce any single orientation/rank, with b=floor(n/2). Thus the probability of any individual rank is at most b^m/m!, and the probability of any set of at most A_d(n) ranks is at most A_d(n)b^m/m!. Taking logs, Stirling's formula gives precisely the same upper bound −(m−D)log n+O(n²); the two claimed probability estimates follow.

**Corollary 4 (full strict distance orders).** Let d_full(n) be the least integer dimension in which every strict total order on all m unordered pairs of n labelled points can be realized by Euclidean distances. Then

    n−O(n/√log n) ≤ d_full(n) ≤ n−2,

so d_full(n)/n→1. Indeed choose a feasible row rank attaining the lower bound in (5), and choose any strict total topological extension of its pair comparisons. Any Euclidean realization of this total order necessarily realizes that row rank, so needs at least the same dimension. The upper is the established theorem in Section 3. For a uniformly random strict total order on the m pair distances (equivalently the order of iid continuous lengths), its Euclidean realization dimension stochastically dominates that of the induced row rank, so (4)'s probability bound and (6)–(7) also bound the full-order dimension event. In particular a random strict distance order also requires n−O(n/√log n) dimensions with probability at least 1−exp(−c n²). This gives the leading asymptotic of Bilu–Linial's d(n,ℓ₂) for strict orders (equivalently the R(K_n) parameter in Maldonado et al. §1), without resolving exact finite n. Maldonado et al. also record Maehara's floor(n/2)+1 lower bound and the older Bilu–Linial n/2-order lower; their §4 uses nd coordinates in a sign-count argument for a different graph extremal question, not our triangular gauge. See their §1 for the exact unresolved state of the complete-graph parameter.

**Sharp leading constant but not exact finite-n minimum.** Equation (5) gives max_R dim_E(R)/n→1. The previous worst-case lower n/(2+κ) for every κ>0 in Chatziafratis and Indyk Theorem 3.1 had leading constant 1/2. Their scheme uses the nd coordinate variables and polynomial sign patterns. Removing isometric degrees of freedom before applying a standard sharper strict sign bound makes the deficit from m quadratic in n−d, forcing near-full dimension. The existing total-order upper theorem implies a universal n−2 upper, but neither the exact total-order optimum nor the exact row-order optimum is determined here. We make no claim of exact maximum n−2, nor of dimension lower bounds for embeddings allowing ordinal errors/relaxation, terminals, top-k subsets, or non-Euclidean ℓ_p where rotational invariance is unavailable.

## 5. Exact count correction to the Chatziafratis–Indyk arXiv v1 footnote

The lower count via superfactorial in their Fact 1/Theorem 3.1 is sufficient for their n/2 lower bound. However, arXiv:2312.13490v1 footnote 2 following Fact 1 also states an exact product for distinct triplet orders,

    ((n−1)!/0!) (n!/2!) ((n+1)!/4!) ... ((2n−3)!/(2n−4)!).

Under the symmetric feasible rank-matrix definition, this product is not exact: it gives 360 for n=4, while L(K_4) is the complete tripartite graph K_{2,2,2} (three pairs of disjoint edges). For any positive integer q, to color this graph properly, each of its three size-two parts either receives one color (collapsed) or two distinct colors, and colors cannot be shared across parts. With k collapsed parts the number of used colors is 6−k, so its chromatic polynomial is

    χ(q)=sum_{k=0}^3 binom(3,k) (q)_{6−k},

where (q)_r=q(q−1)...(q−r+1) is the falling factorial. By Stanley at q=−1,
    
    A(4)=6!−3·5!+3·4!−3!=426.

The discrepancy does not affect the valid leading-exponent lower count, since 360 and 426 both exceed the relevant superfactorial bound n=4. We limit the correction to the explicitly verified arXiv v1 footnote and do not claim an accepted erratum or a corrected published version.

## 6. Prior scope

Source arXiv:2403.18153 §5.1, following Eq(12) and Table1, printed p.13, gives precise feasibility definition and open condition question. Its observation that any symmetric array of distances between 1 and 2 is a metric is already present, so credit and use it. Stanley's acyclic orientation count and the Euclidean total-order theorem are classical enabling results. Conventional exact source/title, author and rank-matrix/acyclicity searches on 26 December 2026 found no earlier explicit application to this exact source question; there is broader ordinal embedding and comparison-DAG literature. Chatziafratis, V. and Indyk, P., Dimension-Accuracy Tradeoffs in Contrastive Embeddings for Triplets, Terminals & Top-k Nearest Neighbors, SOSA 2024, DOI10.1137/1.9781611977936.22, arXiv:2312.13490v1 §3.1 Theorem3.1, is the prior n/2 lower bound and polynomial sign-count mechanism. H. E. Warren, Lower bounds for approximation by nonlinear manifolds, Trans. Amer. Math. Soc. 133 (1968), 167–178, DOI10.2307/1994937, is the prior strict-sign bound. The prior universal upper theorem is credited to Almendra-Hernández–Martínez-Sandoval (2022) and earlier Guttman/Lingoes via Maldonado–Martínez-Sandoval–Raggi–Roldán-Pensado, Disconnected graphs and extremal bounds for realizable distance orders, arXiv:2608.15853v3 §1. The February 2026 arXiv:2111.08895v2 correction and Maldonado et al. §1 confirm exact finite-n total-order optimality remains open. The new ingredient here is the globally covering triangular gauge combined with the exact leading exponent of feasible rank counts, improving the worst-case lower leading constant to one for both strict triplets and total pair orders, and giving typical-model probability estimates. Conventional indexed searches on exact authors/title plus stronger triplet dimension, asymptotically sharp, rigid motion and sign-pattern terms found the cited lower source and other ordinal embedding work but no exact stronger matching lower; this is not proof of novelty. No claim about external peer review, Lean verification, exact minimum dimension, or archive-wide priority. The primary feasibility source question is answered as well, without counting related companion details as additional major conjecture resolutions.
