# Configuration-model internal-edge large deviations: the exact rate and when binary relative entropy fails

In a uniform random pairing with a fixed community partition, the community endpoint masses are fixed margins of the edge-type table. Coarse-graining edges as internal or external does not remove these constraints. We derive the full large-deviation rate of the internal-edge fraction in the undirected, directed and bipartite configuration models, identify precisely when it is equal to the usual binary relative entropy, and quantify the additional entropy gap. The classical block entropy and method-of-types ingredients are credited; the specific correction concerns the fixed-partition scalar null law. In particular, Carlo Nicolini's primary note *Configuration-model Surprise for community detection* (30 March 2025) states in its asymptotic approximation discussion before Eq. (14) that the leading large-deviation term after this coarse-graining is binary KL. This is generally not the correct leading exponent for the exact fixed-margin pairing ensemble, although it is a lower bound; the equality characterization below specifies when that approximation does have the correct rate. This does not contradict his exact finite formula (8) or (21). We do not address post-selection significance for an optimized partition, simple-graph conditioning, or a growing number of communities.

## 1. Exact fixed-margin type rates

Fix C≥1 and let M tend to infinity. In the undirected model consider d_i distinct stubs of each color i with sum_i d_i=2M, uniformly paired, and suppose π^{(M)}_i=d_i/(2M)→π_i. π is a probability vector, allowed to have zero coordinates. Let n_ii count internal edges of color i, n_ij=n_ji count edges between i and j for i≠j. Define the oriented endpoint frequency matrix P^{(M)} by
  P_ii=n_ii/M,   P_ij=P_ji=n_ij/(2M) (i<j).
Its row and column marginals are π^{(M)}. The fraction of internal edges is Q_M=tr P^{(M)}=sum_i n_ii/M.

In the directed or bipartite version, there are a_i left (out) and b_i right (in) labeled stubs of color i, with sums both M. A uniformly random bijection between the sides yields counts n_ij of directed matches from i to j. Set α^{(M)}_i=a_i/M→α_i, β^{(M)}_i=b_i/M→β_i, and P^{(M)}_ij=n_ij/M. The row and column marginals are respectively α^{(M)}, β^{(M)}, and Q_M=tr P^{(M)}. All limit proportions are fixed probability vectors.

For probability vectors α,β define T(α,β) as the compact transportation polytope of nonnegative C×C matrices with row sums α and column sums β. For the undirected model let T_sym(π) consist of the symmetric matrices in T(π,π). Define
  J(P)=D(P || α⊗β) for P∈T(α,β), and ∞ otherwise,
in the directed/bipartite case; use α=β=π and restrict the finite domain to T_sym(π) for the undirected case. Here D denotes relative entropy with natural logarithms, 0 log(0/x)=0 and positive mass over zero reference has infinite cost. On either feasible transportation domain,
  J(P)=H(α)+H(β)−H(P),
where H is Shannon entropy (for undirected, 2H(π)−H(P)). This relation handles zero limiting proportions without singularities.

**Theorem 1.** The random matrices P^{(M)} satisfy the large-deviation principle (LDP) with speed M and rate J, in the usual Euclidean topology. Thus Q_M satisfies the LDP with speed M and exact rate
  I(q)=min{ J(P) : P in the corresponding transportation domain, tr P=q }, (1)
with min of the empty set ∞. In either model the scalar feasible interval is
  q_min=max(0,max_i(α_i+β_i−1)),   q_max=sum_i min(α_i,β_i),               (2)
using α=β=π in the undirected case, so q_max=1 there. I is finite and continuous on this interval, strictly convex whenever the interval has positive length, and uniquely zero at q_0=sum_i α_i β_i. For any thresholds q_M^*→q with q_0<q<q_max,
  lim_{M→∞} − M^{-1} log Pr(Q_M≥q_M^*) = I(q).                           (3)
Analogously for lower tail when q_min<q<q_0. The LDP assertion holds at the endpoint values as a neighborhood statement; an exact endpoint atom or a tail whose threshold equals an endpoint may be identically zero on some arithmetic subsequences, so (3) is not asserted there without additional feasibility conditions.

**Proof.** The exact block count is classical and can be seen by subdividing the labelled stubs according to their destination colors and then matching within each block pair. In the undirected case the probability of a feasible integer edge table is
  [product_i d_i! / (product_i 2^{n_ii} n_ii! · product_{i<j} n_ij!)]
       / (2M−1)!! .                                                    (4)
The term 2^{n_ii} accounts for the unordered pairing of each internal pair, and the unlabelled pair count denominator is (2M−1)!!=(2M)!/(2^M M!). The original Radicchi–Lancichinetti–Ramasco block formula (7)–(8) is equivalent to (4) after replacing repeated label sequences by distinct labelled stubs. In the directed model the analogous probability is
  product_i a_i! product_i b_i! / [ M! · product_{ij} n_ij! ].          (5)

Stirling's estimate log k! = k log k−k+O(log(k+2)), with 0 log 0=0, uniformly for k≥0, gives for (4)
  log Pr(P^{(M)}=P)
    =−M [2H(π^{(M)})−H(P)] + O(C² log(M+2)).                           (6)
Indeed n_ii=M P_ii, n_ij=2M P_ij for i<j, so
  sum_i (n_ii log n_ii + n_ii log 2) + sum_{i<j} n_ij log n_ij
     = M log(2M)+M sum_{ij} P_ij log P_ij.
The remaining leading log factors cancel using sum_i d_i=2M and the formula for the double factorial. In (5), n_ij=M P_ij, so the same calculation yields
  log Pr(P^{(M)}=P)
    =−M [H(α^{(M)})+H(β^{(M)})−H(P)] + O(C² log(M+2)).                 (7)
These errors are uniform over feasible tables, including zero entries. No approximate independent-edge sampling is involved. The number of possible tables is at most (2M+1)^{C²}, subexponential in M for fixed C.

For completeness, every feasible limiting matrix can be approximated by actual integer tables with exactly the given margins, even if some limiting components vanish. Choose δ_M→0 with 0≤δ_M<1 so that (1−δ_M)π_i≤π_i^{(M)} for every i of positive π_i, or in the directed case both (1−δ_M)α_i≤α_i^{(M)} and (1−δ_M)β_i≤β_i^{(M)} on the respective positive supports. Such choices exist because there are finitely many fixed positive coordinates and their relative discrepancies tend to zero. In the undirected case create floor(M(1−δ_M)P_ii) planned internal pair counts and floor(2M(1−δ_M)P_ij) cross counts for i<j. Every color then uses at most d_i stubs. The remainder is an even number of stubs, so arbitrarily pair the remainder; their fraction is at most δ_M+O(C²/M) and tends to zero. This yields a realizable table converging to P. For directed/bipartite take floor(M(1−δ_M)P_ij) planned counts in each cell. The leftover left and right counts are nonnegative and have the same sum, hence can be matched arbitrarily. Their fraction likewise tends to zero. Conversely every subsequential limit of actual tables has the limiting margins (and symmetry where appropriate).

Equations (6)–(7), the polynomial number of tables, compactness of the matrix simplex, and continuity of entropy now prove the LDP directly. For a closed set, take a largest-probability feasible table in the set when nonempty, extract a convergent subsequence, and use the uniform error and convergence of the margins. The resulting upper limit of the logarithmic probability is bounded by minus the infimum of J on the set. For an open set, approximate any finite-rate matrix in it by the constructed actual tables and apply the lower bound from that single type, then take the infimum. This is the complete matrix LDP. Taking inverse images under the continuous trace map gives the scalar LDP and rate (1); the compact feasible sets attain the finite minima.

The largest trace over T(α,β) is at most sum_i min(α_i,β_i), and this is attained by filling each diagonal entry to its minimum marginal. Remaining left and right positive masses then have disjoint color supports, so can be filled off diagonal by the product of the remaining marginals divided by their common total (or nothing if that total is zero). The smallest trace is at least max(0,max_i(α_i+β_i−1)), since P_ii≥α_i+β_i−1 and at most one color has α_i+β_i>1. This lower bound is attained as follows. If all α_i+β_i≤1, the bipartite allowable off-diagonal transportation network has a feasible flow: a set of row colors involving at least two colors can reach all column colors (including zero-capacity columns), and a singleton i can reach capacity 1−β_i≥α_i. These are precisely the capacitated Hall conditions, justified by max-flow min-cut. If one color i has α_i+β_i>1, give it diagonal mass e=α_i+β_i−1 and subtract e from each of its row and column margins. The residual common total is 1−e; its own residual row-plus-column mass equals 1−e, and all other colors have row-plus-column mass at most 1−e since their total is exactly 1−e. The same capacitated Hall argument fills the remainder off diagonal, also when it is zero. Symmetrizing any transportation solution with equal row and column margins produces a feasible symmetric solution without changing its trace. Since convex combinations fill all intermediate trace values, (2) holds also for the undirected domain.

Relative entropy is strictly convex as a function of P on the feasible polytope: it equals the negative of strictly concave H(P) plus a constant. It is uniquely minimized at α⊗β (which is symmetric for α=β). Mixtures of distinct minimizing matrices at different trace values prove strict convexity of I on its nondegenerate interval, with unique zero q_0. It is lower semicontinuous by compactness and continuity of J and convex; continuity at endpoints follows by interpolating the endpoint minimizer with any interior minimizer for an upper limit and using lower semicontinuity for the lower limit. Convexity and the unique minimum imply I increases strictly to the right of q_0 and decreases strictly to its left: for q_0<q_1<q_2, I(q_1)≤[(q_1−q_0)/(q_2−q_0)]I(q_2)<I(q_2). The analogous argument holds on the left. For a moving threshold tending to q strictly between q_0 and q_max, apply the LDP upper bound to the fixed closed set {trace≥q−ε} and lower bound to the open set {trace>q+ε}, followed by ε↓0 and continuity of I, using the strict monotonicity. This proves (3), with the lower-tail case symmetric. QED.

## 2. Exactly when binary KL is the true rate

Let d(q||q_0)=q log(q/q_0)+(1−q)log((1−q)/(1−q_0)) denote binary KL with its standard endpoint conventions.

**Theorem 2.** For either model and every feasible q,
  I(q) ≥ d(q||q_0).                                                    (8)
If 0<q_0<1, equality holds when q=q_0. For a feasible q≠q_0, including q=0 or 1 if feasible, equality holds if and only if α and β are uniform on the same positive support (of cardinality at least two). In the undirected case this means exactly that all positive community masses π_i are equal. If q_0=0 or q_0=1 the only feasible trace is q_0, so equality is trivial there.

To prove this, write W=α⊗β. For 0<q_0<1 define the probability matrix W^q on the same support by
  W^q_ii=(q/q_0)W_ii,
  W^q_ij=((1−q)/(1−q_0))W_ij, i≠j.
Thus W^q redistributes the mass between the diagonal category and its complement, but preserves each conditional reference distribution. For every P in the corresponding feasible domain of trace q, the exact entropy chain relation is
  D(P||W) = d(q||q_0)+D(P||W^q).                                      (9)
This follows by evaluating log(W^q/W) on the diagonal and off diagonal separately; at q=0 or 1 the vanished category has zero P-mass and is simply omitted. Therefore (8) holds. Since a minimizer exists, equality occurs precisely when W^q itself has the required marginals (and symmetry in the undirected case, which is automatic for W^q when α=β).

The row sum of W^q in color i equals
  α_i [ (q/q_0) β_i + ((1−q)/(1−q_0))(1−β_i) ].
For each α_i>0, equality to α_i is equivalent to
  (q−q_0)(β_i−q_0)=0.
The analogous column condition is (q−q_0)(α_i−q_0)=0 for each β_i>0. If q≠q_0, then since q_0>0 these conditions force α and β to have the same positive support, with each positive entry of both equal to q_0. This is precisely uniformity on the same support. Conversely under that uniformity both row and column conditions hold for every q∈[0,1]. For q=q_0, W^q=W is feasible. If q_0=0 then α and β have disjoint supports, so every feasible trace is zero. If q_0=1 then α,β are both unit mass at the same color, so every feasible trace equals one. These exhaust the degeneracies.

There is also a quantitative lower bound on the gap in (8). For 0<q_0<1 let r^q be the row marginal of W^q and c^q its column marginal. The data-processing inequality applied to (9) along row and column projections gives
  I(q)−d(q||q_0) ≥ max{D(α||r^q), D(β||c^q)}.                          (10)
In the undirected case r^q=c^q and Pinsker's inequality yields the explicit bound
  I(q)−d(q||q_0)
   ≥ (q−q_0)^2/[2 q_0² (1−q_0)²] · (sum_i π_i |π_i−q_0|)^2.            (11)
Indeed r_i^q−π_i=π_i(q−q_0)(π_i−q_0)/[q_0(1−q_0)]. The same row/column calculation gives a corresponding max of two squared L1 bounds for the directed/bipartite case using α_i|β_i−q_0| and β_i|α_i−q_0|. Thus for heterogeneous positive proportions and fixed q≠q_0, the correction is genuinely a positive term of order M in the exponent, not a subleading prefactor.

A simple exact endpoint illustration: in the undirected model take two unequal positive masses π=(p,1−p), e.g. p=3/4, along sequences where both d_i are even, and require Q_M=1. The only possible table is diagonal and its probability is D_{d_1/2}D_{d_2/2}/D_M. Stirling gives exponent per M equal to H(π), whereas binary KL gives d(1||q_0)=−log(p²+(1−p)²), strictly smaller by the strict Jensen inequality for nonuniform π. This does not depend on any endpoint LDP-to-atom passage. For ordinary interior upper tails the same strict inequality follows from (3) and Theorem 2.

## 3. Interpretation and scope of antecedents

Radicchi–Lancichinetti–Ramasco, *Combinatorial approach to Modularity*, arXiv:1004.5283v2, Phys. Rev. E 82 (2010), 026102, Eqs. (7)–(9),(13),(15),(19)–(21), supply exact block laws and fixed-partition null statistics. The companion derives all joint atoms and the scalar distribution in O(C+M²) integer operations without enumerating block matrices, using classical matching and rook identities. The block entropy, Stirling type estimates, and standard empirical-distribution methods underlying the present result are classical; compare T. P. Peixoto, *Entropy of stochastic blockmodel ensembles*, Phys. Rev. E 85 (2012), 056122, arXiv:1112.6028, and the fixed-margin stochastic-block-model setting. We do not claim a new general Sanov theorem or a new stochastic-block entropy formula.

The specific approximation being clarified is Nicolini's own note at
https://carlonicolini.github.io/sections/science/2025/03/30/Configuration-model-surprise-for-community-detection.html
Primary text lines 102–118 asserts, in the approximate/asymptotic discussion before Eq. (14), that the binary coarse-graining has the same leading large-deviation entropy term as the ordinary Surprise model. His Eq. (14) is explicitly an asymptotic approximation and (21) is the exact block-marginal tail definition. Our result shows the binary expression is **not generally the leading asymptotic rate for that exact fixed-margin stub-pairing null**, not that his exact block law or score definition is wrong. It identifies the precise equality cases and supplies a quantitative additional term. The distinction between conditioning fixed margins and independent internal/external edge samples is essential. No claim is made that a different null model with only expected degree constraints has the same gap, or that the binary entropy is useless as a heuristic test.

Current and historical targeted searches for configuration-model modularity/Surprise fixed-margin exact internal-edge large deviations and binary-KL equality located the classical block entropy and marginalization sources, Nicolini's approximate formula, and related colored random-graph or other pairing-type LDPs. The block-type rate is a direct consequence of the old block law and entropy calculation; no first type LDP claim is intended. The scoped contribution is the exact scalar contraction in this null-model application and its equality/gap correction. Own exact source ID1004.5283 and raw WRS/AIRR query found no previous matching source packet before the companion. No external contact.
