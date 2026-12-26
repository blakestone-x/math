# Triplet error versus Euclidean dimension for randomly shuffled metric ranks

Technical companion to the exact feasible-rank and near-full ordinal-dimension theorem (Blake Stone math repository, 26 December 2026, pinned manuscript commit 53097b78cb1660f41f50aa88c15a4559dc8a4e9d). Independently internally audited mathematical extension. The two bounds below concern one error criterion and are not two newly solved named open problems. Priority provisional, no empirical or formal-proof claim.

## Model and statement

Fix integers n>=3 and 1<=d<=n−1. Assign mutually independent identically distributed continuous random lengths L_e in (1,2) to the m=binom(n,2) unordered pairs of distinct labels. Put L_ii=0 and make the array symmetric. Every outcome is a valid metric: for distinct labels each two-edge sum exceeds 2 and every individual edge is less than 2. Off-diagonal lengths are distinct almost surely; their strict order is a uniformly random permutation of the m edges.

For a Euclidean configuration x_1,...,x_n in R^d consider all N=n binom(n−1,2)=m(n−2) tests. A test consists of an anchor i and an unordered pair {j,k} of distinct nonanchors. It is correct exactly when the strict comparison between ||x_i−x_j|| and ||x_i−x_k|| matches that between L_ij and L_ik. A predicted tie is incorrect. Define E_d to be the minimum possible number of incorrect tests over all configurations (equivalently over all configurations with all distances distinct), and A_d^*=1−E_d/N to be the maximum accuracy. The optimizer may see the entire random metric and may be evaluated on the very same labels and all tests. No training/test independence is assumed.

Set
    D=nd−d(d+1)/2,  H=(8eN/D)^D.
Set b_i to any nearly balanced tournament outdegrees on n labels, so each b_i is floor((n−1)/2) or ceil((n−1)/2), with sum m. These degree multiplicities are determined by n.

**Theorem 1 (small error).** For any integer K>=0,
    P(E_d<=K) <= min(1, H B_n(K)/prod_i b_i!)
               <= min(1, H binom(m+K,m)/prod_i b_i!),                 (1)
where B_n(K) is the exact number of tuples of permutations of the respective b_i objects with total inversion count at most K. More explicitly,
    B_n(K)=sum_{s=0}^K [z^s] prod_{i=1}^n prod_{j=1}^{b_i}
                                           (1+z+...+z^(j−1)).
The elementary binomial upper bound in (1) may even be replaced by binom(m−n+K,m−n) since every b_i>=1 and the first inversion digit of each block is zero (with binom(K,0)=1 for n=3). We keep the weaker displayed binomial for simplicity.

**Corollary (vanishing fraction).** Uniformly for 0<beta<=1 and integer K<=N n^(−beta), there exists an absolute C such that
    log P(E_d<=K) <= (D−beta m) log n + C n².                        (2)
(The logarithm of zero is interpreted as minus infinity.) In particular, for fixed beta in (0,1] and 0<alpha<1−sqrt(1−beta),
    P(exists d<=alpha n embedding with <= N n^(−beta) errors)
      <= exp(−c_{alpha,beta} n² log n)
for all sufficiently large n. For beta=1, with probability at least 1−exp(−c n²), no configuration of dimension d<=n−C' n/sqrt(log n) is able to preserve all but N/n of the tests, where C',c>0 are absolute constants and n sufficiently large. Thus allowing approximately n²/2 wrong comparisons among the order n³ tests (fraction 1/n) still does not permit a substantial dimension reduction. This is a one-sided impossibility bound, not an optimal finite-n or matching upper dimension theorem.

**Theorem 2 (near-chance accuracy at low dimension).** For any real a>0,
    P(A_d^*>=1/2+a) <= min(1, H exp(−a² m/2)).                      (3)
Consequently for any 0<delta<1, with probability at least 1−delta,
    A_d^* <= min(1, 1/2 + sqrt((2/m)(log H+log(1/delta)))).
For fixed d or even d=o(n/log n), the best possible all-triplet accuracy converges in probability to 1/2 on this null distribution. The matching lower bound of 1/2−o_P(1) follows by evaluating any fixed generic one-dimensional configuration and applying the same two-sided bounded differences estimate to it; its expected accuracy is exactly 1/2. This convergence concerns a null of randomly shuffled rank data, not genuine low-dimensional geometry.

## Proof of the common configuration count

The exact near-full ordinal-dimension companion's Theorem 3 already proves the relevant sign count. Here is the short proof for completeness. Translate x_1 to zero; choose an orthonormal frame whose first j basis vectors span a subspace containing x_2,...,x_(j+1) for every 1<=j<=d, enlarging their spans to a nested full flag if these points are dependent. All configurations therefore have a representative in a single linear triangular coordinate space, with sum_{j=1}^d j + (n−1−d)d=D free real coordinates. Each test is the sign of the difference of two squared Euclidean distances, a polynomial of degree at most two in these coordinates. Since N>=D>=1, Warren's classical strict-polynomial-sign bound gives at most (4e*2*N/D)^D=H distinct strict sign vectors.

Configurations with ties cannot improve the optimum. Each strict success remains a strict success on some open neighborhood of the configuration in R^{nd}; there are finitely many successes, so they all survive some single neighborhood. All tied distance equalities and coincident-point equalities can be avoided inside this neighborhood: finitely many nonzero polynomial zero sets (e.g., squared-distance differences for distinct unordered pairs) have empty interior, and the complement is dense. This argument applies for d>=1 and preserves every preexisting success while possibly converting failures into successes. Thus the finite class of strict prediction vectors contains a best possible accuracy even if arbitrary original configurations with ties are allowed. The sign count is over this fixed class, independent of L.

## Proof of Theorem 1

Construct a balanced edge ownership orientation of the complete graph. Label vertices cyclically by 0,...,n−1. Direct each edge from i to i+r mod n for 1<=r< n/2. For n odd this orients every edge exactly once and gives b_i=(n−1)/2; for n even the remaining antipodal edges form a perfect matching and may be directed arbitrarily, adding one outgoing edge at exactly half the vertices. Let block i consist of the edges it owns (outgoing). The blocks partition all m unordered pair distances, and all edges in each block have the same anchor.

For each block retain only tests comparing two edges in that block. The joint true strict rank orders of the retained blocks are independent uniform permutations of sizes b_i: the underlying random length sets are disjoint and each set has iid continuous entries. Note that retained tests are a subset of the original tests, each used once, not an independence assumption for all N tests. The total number of equally likely retained order tuples is prod_i b_i!.

Fix any realizable strict Euclidean prediction vector. Its retained block orders are total orders (because they come from actual distances). Within each block relabel by the predicted increasing order. The number of comparison mismatches in that block is precisely the number of inversions of the random uniform permutation relative to this predicted order. If the total full-triplet error count is <=K then the sum of retained inversion counts is <=K. The latter event has probability B_n(K)/prod_i b_i!, independent of the prediction chosen.

A permutation of b objects is in bijection with the inversion digits (c_1,...,c_b), 0<=c_j<=j−1, with total inversion count sum_j c_j. One may reconstruct the permutation by inserting the successive largest label j so exactly c_j smaller labels lie after it. This also proves the displayed product expression for B_n(K). Dropping all upper bounds on these m nonnegative digits bounds B_n(K) by the number of m-tuples with total <=K, namely binom(m+K,m): add one nonnegative slack digit to make the total exactly K, and use stars and bars. Keeping the n always-zero digits gives the optional m−n refinement. Union over no more than H fixed predicted vectors proves (1), including when the best predicted vector is selected after observing every metric entry.

For (2), since b_i=floor((n−1)/2) or ceil((n−1)/2), Stirling or elementary k!>=(k/e)^k yields
    log prod_i b_i! >= m log n−O(m),
uniformly n>=3. For example b_i>=n/4 for n>=3, so log b_i!>=b_i log(n/4)−b_i; sum. Also
    log H = D log(8e m(n−2)/D) <= D log n+O(n²)
uniformly in 1<=d<=n−1, because D<=m<=n²/2 and x log(4e/x) remains bounded on 0<=x<=1/2. Finally
    log binom(m+K,m) <= m log(e(1+K/m))
       <= (1−beta)m log n+O(m);
indeed K/m<=(n−2)n^(−beta)<=n^(1−beta) and n^(1−beta)>=1. Combining proves (2). If d<=alpha n then D<= (alpha−alpha²/2)n²+O(n), and beta m=beta n²/2+O(n). The strict condition alpha<1−sqrt(1−beta) makes the difference negative of constant order n². The event for any lower dimension is contained in the event for floor(alpha n) by padding coordinates. For beta=1, use m−D=(n−d)(n−d−1)/2, and choose C' large enough to dominate the absolute O(n²) error after multiplication by log n. This proves the near-full dimension claim.

## Proof of Theorem 2

For one fixed strict prediction vector let T count the number of correct tests. For each test the two true iid continuous lengths appear in either order with equal probability, so E T=N/2. Changing a single unordered pair length affects only the tests comparing that pair with another edge sharing one of its endpoints. There are exactly 2(n−2) such tests, each changing the count by at most one, so the m independent variables have bounded difference constants c_e=2(n−2). McDiarmid's inequality gives
    P(T−N/2>=a N)
      <= exp(−2 a² N²/(m [2(n−2)]²))
      = exp(−a² m/2).
Union over the same H strict prediction vectors proves (3). No comparison-level independence is asserted. Setting a=sqrt(2(log H+log(1/delta))/m) proves the explicit confidence bound. For fixed d or d=o(n/log n), log H/m=O(d log n/n)=o(1); choose delta tending to zero sufficiently slowly (or use each fixed a in (3)). For the lower bound choose fixed x_i=2^i on the line, all distances distinct (each positive difference has unique 2-adic valuation and odd factor). Its dimension is at most d, expectation N/2, and the negative-tail bounded differences inequality gives its accuracy >=1/2−o_P(1).

## Practical null and limitations

If an empirical symmetric distance matrix has all unordered-pair entries distinct, uniformly permute their ranks over the m edges, then map rank r to 1+r/(m+1). This produces exactly the same uniform edge-order law as the iid continuous metric null; every resulting array is a metric. One can compare the reported best all-triplet accuracy of an embedding method on an original data set and on such shuffled ranks to calibrate a test against accidental fit. The formulas bound even a hypothetical algorithm obtaining the global optimum, not only one numerical optimizer.

For illustration, n=1,000,000, d=3, delta=.01 gives m=499999500000, D=2999994 and the bound A_d^*<=0.518628583 at 99% confidence under this mathematical null (the formula was independently evaluated). This huge test count is not proposed for direct enumeration. A practical demonstration may use smaller n and separately label a Monte Carlo estimate of the all-triplet accuracy with its own sampling uncertainty.

The bounds concern fraction wrong among all N anchored comparisons with predicted ties counted wrong. They do not directly apply to selected test subsets, top-k queries, held-out samples involving novel labels, nonidentical distance marginals, a random geometric cloud, or real data before rank shuffling. If the original matrix has ties, choose an explicit tie-breaking protocol before using the strict-rank null. The metric ratio relaxation in Chatziafratis–Indyk is a different problem: since every input distance here is in (1,2), ratio relaxation 2 imposes no strict ordering requirement regardless of the fraction of comparisons wrong. We do not infer an improved worst-case multiplicative relaxation theorem.

## Source and prior scope

- Aldous, Cruz and Feng, *Markov chains and mappings of distributions on compact spaces II: Numerics and Conjectures*, arXiv2403.18153 §5.1 (symmetric feasible rank matrices).
- Chatziafratis and Indyk, *Dimension-Accuracy Tradeoffs in Contrastive Embeddings for Triplets, Terminals & Top-k Nearest Neighbors*, SOSA 2024, DOI10.1137/1.9781611977936.22, arXiv2312.13490v1. Direct primary PDF Definition1.2 and Theorem3.3 concern ratio relaxation, not a permitted fraction of failed comparisons. Their Theorem3.1 uses the classical strict polynomial sign counting approach.
- H.E. Warren, *Lower bounds for approximation by nonlinear manifolds*, Trans. AMS133 (1968)167–178, DOI10.2307/1994937; the triangular coordinate reduction and exact H were already proven in the companion manuscript.
- Da Wang, Arya Mazumdar, Gregory W. Wornell, *Compression in the Space of Permutations*, IEEE Trans. Information Theory61 (2015)6417–6431, arXiv1406.7435 Definition4/§II-B; inversion vector and Kendall distortion counts. Also their ISIT2013 rate-distortion paper. We credit the classical permutation representation, not claim inversion-ball counting itself new.
- Jesse Anderton, Javed Aslam, *Scaling Up Ordinal Embedding: A Landmark Approach*, ICML2019, PMLR97, https://proceedings.mlr.press/v97/anderton19a.html; §4 reports incorrect random triplet fraction as evaluation.
- Jain, Jamieson, Nowak, *Finite Sample Prediction and Recovery Bounds for Ordinal Embedding*, NeurIPS2016, studies independently corrupted comparisons of a latent Euclidean embedding, not the iid symmetric distance-rank null.

Conventional source/title and terminology searches on December 26, 2026 did not identify a matching finite all-triplet accuracy bound or the near-full-dimension tradeoff for iid symmetric ranks. The broad prior on ordinal embedding and permutation distortion is acknowledged; the combination here is a balanced partition of independent metric edges and the exact triangular Euclidean sign count, plus bounded differences on the underlying distances. No archive-wide priority or external peer review is asserted. No independently corrupted label assumption is used.

Independent finite reproducibility check: exhaustive enumeration of all 720 edge orders at n=4, and all 3,628,800 at n=5, using cyclic ownership (antipodal edges directed low-to-high). For n=4 the block sizes are [2,2,1,1], exactly 4 rank tuples occur, each 180 times; inversion histogram divided by 180 is [1,2,1]. For n=5 all five blocks have size2, exactly 32 tuples occur, each 113400 times, and normalized histogram is [1,5,10,10,5,1]. These calculations corroborate the proved independence and coefficient formula; they are not a substitute for the proof.
