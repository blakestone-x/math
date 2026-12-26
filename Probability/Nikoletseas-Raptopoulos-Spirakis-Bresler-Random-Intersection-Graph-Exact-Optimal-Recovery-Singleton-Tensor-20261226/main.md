# Exact recovery of sublinear-label random intersection graphs at all bounded edge intensities

**Review status:** Two independent internal mathematical audits passed. Original frozen source SHA256 `b5639689fb0b87de9f2c58545a715ec2870e985f76be7828fc30259fee225891`. No external peer review or settled priority.

Independently internally audited manuscript, Dec 26 2026. Distinct from prior dense exact-recovery result; no original first algorithm claim. Independent internal mathematical audits passed; external review and priority are provisional.

Primary Nikoletseas–Raptopoulos–Spirakis (NRS), arXiv:1204.4054v1 §5.2 Theorem4 p14 and §6 p15, final Computer Science Review 2021 DOI10.1016/j.cosrev.2020.100353. Original asks efficient reconstruction of all incidence labels given only graph and n,m,p; main theorem assumes m=n^α, 0<α<1, p=Ω((nm)^−1/2), mp²=O(1). Exact prior Göbel–Ruff–Schiller (GRS) arXiv:2511.20376v6 dated 26 Nov 2026, Theorem1.3 (PDF p6) explicitly resolves the NRS dense efficiency question with robust SoS polynomial algorithm for expected label size k≫√(n log n), and Appendix C Proposition C.4 gives sparse polynomial-edge-density recovery under its parameter conditions. Behrisch–Taraz earlier sparse clique witness algorithms are credited via NRS and GRS. We do NOT claim to be the first efficient RIG recovery algorithm. The new target is the full optimal exact-recovery probability, including labels of size zero and one (invisible under graph projection) and both critical windows, across all membership intensities with sublinear number of labels. This also addresses Bresler–Guo–Polyanskiy–Yao arXiv:2502.14988 §3 future direction item2 (PDF p13), asking feasibility phase transition for exact RIG clique recovery, in the parameter range below; their fixed-uniform-hypergraph prior is different. Direct live repo exact ID 1204.4054 zero, current conventional title/author/AI archive searches caught GRS prior; exact singleton-window searches did not find this all-density result. Priority provisional. No external changes.

## 1. Model and results

Let n→∞, and let integer label count m=m_n satisfy
\[
 (\log n)^2\le m=o(n/(\log n)^4).
\]
In particular m=⌊n^α⌋ for every fixed 0<α<1 is included. Take membership probability p=p_n∈[0,1], with mp² bounded. Independent Bernoulli(p) entries form the n×m membership matrix R; row i is the label set S_i, column ℓ is the vertex subset L_ℓ. The observed simple graph G on known vertex set [n] has edge ij iff i≠j and S_i∩S_j nonempty. The task recovers exactly the unordered multiset of all m columns, including empty and singleton columns, with multiplicities. This is exact bipartite-label reconstruction up to permutations of labels, not just finding some edge-clique cover or a largest clique.

Define
\[
 \pi_1=np(1-p)^{n-1},\qquad
 \mathcal P_n^*=\sup_{\widehat R}\Pr(\widehat R(G)\text{ equals the column multiset of }R),
\]
where estimator knows n,m,p and may use independent randomness; no computational restriction in supremum.

**Theorem.** Uniformly along every parameter sequence satisfying the displayed hypotheses,
\[
 \mathcal P_n^*=(1-\pi_1)^m+o(1).
\]
There is a deterministic polynomial-time algorithm attaining this additive o(1) optimum. Thus exact recovery with probability tending1 holds iff mπ_1→0; recovery probability tends0 iff mπ_1→∞, and if mπ_1→λ finite, the optimum tends e^−λ. In particular two critical windows:
* very sparse, mnp→λ∈[0,∞), success tends e^−λ (all labels empty dominates the achievable mass);
* increasing label-size window np=log m+log log m+c+o(1) for fixed real c, success tends exp(−e^−c), and above this window whp full reconstruction.
Between the two, success can vanish; the exact formula handles oscillatory regimes and p=0. An unseen singleton is the only asymptotic information obstruction throughout this sublinear bounded-intensity range.

The constructive part uses a new simple deterministic union-count + third-overlap tensor reconstruction, requiring neither approximate spectrum nor SoS. We also prove a known independent edge-noise and small per-vertex perturbation extension for that method below. No all m≥n classification or large mp² claim.

## 2. Universal information upper bound from hidden singleton columns

Let T=#columns with cardinality one. By independent columns T∼Bin(m,π_1). Imagine providing an estimator an oracle that reveals every nonsingleton column, including all empty columns, and additionally which labeled columns are singleton (or just their count). Conditional on this information, the T singleton endpoints are iid uniform on [n]. This remains true conditional on the observed graph, since no edge is ever created by a column of cardinality one, and G already determined by revealed nonsingleton columns. Without the oracle the task cannot be easier.

For T=t≥1 and any guess of unordered singleton endpoint multiset, the probability of equality is at most t!/n^t, since at most t! ordered assignments produce that multiset. Since t≤m<n for large n, this is ≤1/n by writing product ∏_{j=1}^t j/n. The multisets of full columns have different cardinalities from each singleton, so matching the full multiset requires matching this unseen singleton multiset. Randomized estimators cannot beat this maximum posterior probability. Hence for every estimator,
\[
 \Pr(\text{correct})\le \Pr(T=0)+n^{-1}=(1-\pi_1)^m+n^{-1}. \tag{1}
\]
This upper bound in fact holds for any m<n, all p, and also independent background edge noise (not used in main exact phase statement). It does not rely on existence of any reconstruction algorithm for visible labels.

## 3. Forest regime: all visible labels are exactly determined

Put a=np. First consider
\[
 a\le (n/m)^{1/4}\log n. \tag{2}
\]
Then nm p²=(m/n)a² ≤ √(m/n)(log n)^2 →0. The bipartite incidence graph of R has no cycle whp: for each integer r≥2 the number of potential simple 2r-cycles is at most n^r m^r and the incidence edges of each all occur with probability p^{2r}; thus sum over r≤min(n,m) ≤∑_{r≥2}(nm p²)^r=o(1). This proof includes all zero/very-low p.

On this forest event every edge uv in G comes from exactly one label L (two such labels would yield a bipartite 4-cycle). Moreover
\[
 N_G[u]\cap N_G[v]=L,
\]
where brackets denote closed neighborhoods. The inclusion of L is immediate. If w≠u,v is outside L and adjacent to both, edges uw and vw arise from two labels A,B, neither L (because w outside), and A≠B (otherwise u and v share both A and L). Then u−L−v−B−w−A−u is a simple bipartite 6-cycle, contradiction. Therefore compute closed-neighborhood intersection for every edge of G, deduplicate the sets, obtaining exactly every column of size≥2. Conversely every such column has an edge and hence appears. Distinct nontrivial columns cannot coincide in a forest due to a 4-cycle; multiplicities are thus correctly recovered. No maximal clique enumeration needed. Pad the output to m columns with empty sets; if there are more than m found, declare failure. On the forest event and T=0 this is the exact original multiset.

Unconditionally the deterministic forest algorithm hence succeeds with probability at least (1−π_1)^m−o(1), proving sharpness of (1) in regime (2). Nothing requires graph being connected or absence of isolated vertices.

## 4. Exact union-size recovery by graph counts in the remaining regime

Now assume a>(n/m)^{1/4}\log n. As n/m≫(log n)^4, this implies np≫(log n)^2. We prove a general sufficient algorithmic condition in this section: m=o(n/log n), mp²=O(1), m≥(log n)^2, np≫log²n. The remaining regime meets these hypotheses.

For A⊂[n] with 1≤|A|≤3, set u_A=|∪_{i∈A}S_i|. Observe the number C_A of vertices outside A nonadjacent to every member of A. Conditional on rows in A, all other rows independent, so
\[
 C_A\sim{\rm Bin}(n-|A|,\ (1-p)^{u_A}). \tag{3}
\]
This statement does not condition on other row sizes or graph quantities. Standard binomial tail estimate uniformly gives the good event max_i |S_i|≤C(mp+log n) with probability 1-o(1), with an absolute sufficiently large C (for instance Chernoff using E e^{|S_i|} ≤ exp((e−1)mp)). Thus every relevant u_A≤3C(mp+log n), on this event. Since mp² bounded and p log n bounded by m≥log²n, have p u_A=O(1). Also p→0 since m→∞. Therefore (1−p)^{u_A+1}≥c_0>0 uniformly for all good row tuples, with c_0 depending only on the bound mp². Adjacent values in the grid f(u)=(1−p)^u near u_A differ by at least c_0 p; this includes boundary u=0 or m, where only one comparison needed. Monotonicity of f ensures other grid points even farther. Thus if |C_A/(n−|A|)−f(u_A)|<c_0p/3, the unique closest grid point decodes u_A exactly. Algorithm simply tries all u∈{0,…,m} (no need to know c_0), chooses nearest, ties arbitrary.

Key variance improvement over a crude Hoeffding estimate: given rows in A of bounded sizes, Bin success t_A=f(u_A) has
\[
 t_A(1-t_A)\le 1-t_A\le p u_A \le C_1(mp²+p\log n).
\]
Bernstein's binomial inequality for centered average at scale c_0p/3 gives a failure probability at most
\[
 2\exp\left[-c_1\,\frac{n p²}{mp²+p\log n+p}\right].
\]
The exponent is ≥c_2 min(n/m,np/log n)≫log n. Hence by union bound over fewer than 3n³ choices, on the event of good row sizes all union estimates correct with probability 1-o(1). More precisely for each A, integrate the conditional bound only over good rows in A; the global bad row event was handled once separately, so no illegal conditional independence assertion. This works even when the graph sparse, because count variance vanishes correspondingly. We never observe actual row memberships during algorithm.

All pair intersections G_{ij}=|S_i∩S_j| follow by inclusion-exclusion from singleton and pair union sizes, with G_{ii}=|S_i|. All triple intersections T_{ijk}=|S_i∩S_j∩S_k| follow from union sizes of subsets of those three, again by inclusion-exclusion; repeated indices reduce to pairs or singleton. These are exact integer tensors with probability 1-o(1):
\[
 G=RR^T,\quad T_{ijk}=\sum_{\ell=1}^m R_{i\ell}R_{j\ell}R_{k\ell}. \tag{4}
\]
Here G in (4) denotes a matrix, not adjacency graph; use Q=G_{matrix} henceforth. Counts can be computed naively in O(n⁴) adjacency operations, and closest grids by O(n³m) comparisons or binary search.

## 5. Full column rank and exact polynomial tensor decoding

For any nonzero vector c∈F₂^m of Hamming weight j, a single Bernoulli row has dot product zero modulo2 with probability
\[
 (1+(1-2p)^j)/2.
\]
For p≤1/2 this is ≤exp[−c_3 min(jp,1)] by 1−(1−2p)^j≥1−e^{-2pj}. Independence of n rows then gives the bound exp[−c_3 n min(jp,1)] for R c=0. For jp≤1 sum over supports by ≤∑_{j≥1}m^j e^{-c_3 n p j}=o(1) since np≫log²n. For jp>1 total≤2^m e^{-c_3n}=o(1) since m=o(n). Thus full column rank over F₂ whp, implying full column rank over Q/R (some integer minor odd). This event may intersect the union-count success event without independence requirement by union bound.

Suppose (4) recovered exactly and R full column rank. Choose any m-index set B of rows such that Q_{B,B} invertible. Such B exists (select m independent rows of R); deterministically find it by greedily adding principal row/column labels increasing Gram rank, or choose m independent columns of Q and use their index set, since positive semidefinite Gram has same row span. Let A=R_{B,:} be invertible, Q_B=A A^T. For every vertex i define T_i=[T_{ijk}]_{j,k∈B}; by (4),
\[
 T_i=A\,{\rm diag}(R_{i1},\ldots,R_{im})\,A^T,\qquad
 D_i=T_i Q_B^{-1}=A\,{\rm diag}(R_{i1},\ldots,R_{im})\,A^{-1}. \tag{5}
\]
These are explicitly computed rational matrices. They are commuting idempotents. Their simultaneous joint eigenspaces are spanned by columns of A having the same full membership vector across all i; full column rank implies no two columns of R identical, so eventually every such joint subspace has dimension exactly one.

Compute these subspaces and their binary eigenvalue labels by exact deterministic linear algebra. Start with Q^m. For i=1,…,n, for each current nonzero space V carrying earlier 0/1 choices, replace it by V∩ker D_i and V∩ker(D_i−I), keeping nonzero spaces and assigning current bit 0 or 1. The commuting diagonalization (5) guarantees a direct-sum refinement within V. Current spaces always number≤m. After n steps each of m lines carries one full n-bit column of R; output these bit vectors, up to ordering. No eigenvalue approximation or stochastic rounding. This is a special exact simultaneous diagonalization mechanism, not a new general tensor decomposition theorem (standard spectral/tensor methods credited). We use only kernels and integer-rational solves because binary factor entries force eigenvalues 0 and 1.

Algorithm handles bad realizations by declaring failure whenever rank/decompositions incorrect, dimensions fail to sum to m, or final recovered columns not distinct/no matching graph; correctness required only on high-probability good event. All computations can be implemented with polynomial bit complexity for rational p of polynomial input bit length, or p supplied to sufficient accuracy. Specifically (1−p)^u rational has bit length O(m times p bit length); nearest grid via exact rational comparisons. Count/matrix entries integers ≤m (bad input can be bounded by O(m)); Q_B^{-1} numerators/denominator bounded by minors, O(m log m) bits by Hadamard bound. Simultaneous refinement can recompute space as nullspace of stacked original integer-cleared equations from D_i−bI, at most nm equations/m unknowns, so fraction growth controlled by polynomial-size minors; at most 2nm candidate spaces across steps. Thus ordinary exact rational Gaussian elimination has polynomial complexity (no issue of accumulating denominator expansions). If p real known, an approximation p̃ with |p̃−p|=o(p/m) changes each grid value by ≤m|p̃−p|=o(p), preserving successful decode. In this regime p≥poly(n^-1), O(log n) precision suffices for any given margin; polynomial input rational is conventional. Sparse forest branch uses only adjacency and m, and branch threshold may be evaluated with a constant factor slack since both arguments remain valid near it.

This algorithm recovers R exactly whp in regime np≫log²n, m=o(n/log n), m≥log²n, mp² bounded. In particular it gives a simpler deterministic alternative throughout NRS original theorem range (with GRS prior explicitly acknowledged), and no fixed edge-density assumption. The proof is a direct statistical concentration and algebraic recovery argument.

## 6. Combining and phase classification

In regime beyond (2), np≫log² n, hence also mπ_1→0 because m≤n and π_1≤np exp(−(n−1)p). Deterministic algorithm §4–5 succeeds whp, while Pr(T=0)→1. In regime (2), §3 gives lower bound Pr(T=0)−o(1). Together with universal upper (1) this proves the optimal law, with one deterministic algorithm selecting regimes from known n,m,p. Even if parameters oscillate between regimes, both error bounds vanish along their respective subsequences.

Since m→∞, if mπ_1 stays bounded then π_1→0, and (1−π_1)^m=exp(−mπ_1+o(1)). If mπ_1→∞ then (1−π_1)^m≤exp(−mπ_1)→0. Thus exact classification and subsequential limits follow. Near np→0 with mnp→λ, π_1=np(1−np+o(np)) so mπ_1→λ. In logarithmic critical window np=log m+loglog m+c+o(1), p=O(log n/n), hence (1−p)^{n−1}=e^{-np}(1+o(1)), and mπ_1→e^{-c}. Between those two windows the probability can go to0 (e.g. np=1). Above logarithmic window mπ_1→0, including faster a growth by monotonicity of a e^{-a(1−1/n)} at large a. The formula shows reentrant recovery: very empty labels can all be inferred, generic singleton-bearing intermediate sparse graph cannot reveal their vertex locations, and large enough labels all become visible and exactly recoverable. This is distinct from standard graph connectivity thresholds.

NRS comment after Theorem4 claims uniqueness in still-sparser p=o((nm)^−1/2) by absence of multi-label cycles. That absence indeed guarantees recovery of nontrivial columns (our §3). It does NOT guarantee recovery of singleton memberships (e.g. p=1/n with m=n^α gives mπ_1∼m/e→∞ and optimal full recovery→0). Their main theorem's p≥Ω((nm)^−1/2) avoids this problem (np≥Ω(√(n/m))≫log²n for fixed α). We therefore state this as a precise scope correction to the *sparse comment*, not a disproof of main theorem or accepted erratum. If the goal intentionally excludes all singleton memberships, §3 already proves visible labels recovered whp; our probability law explicitly concerns the complete associated bipartite graph as NRS defines it.

## 7. Independent background noise and small local corruptions: direct sufficient guarantee

Suppose the graph conditional on R includes every true edge, and each otherwise missing pair independently added with known probability q∈[0,1−ε] (fixed ε>0), as in GRS notation their background q, their membership δ equals our p. Keep m≥log² n, m=o(n), mp² bounded. Assume
\[
 \frac{n p²}{q+mp²+p\log n}\gg \log n. \tag{6}
\]
This implies np≫log² n and n/m≫log n directly from nonnegative denominator terms, so full rank proof applies. Conditional row sets in A, common-nonneighbor indicator for each outside vertex requires both complete label disjointness and independent absence of extra edges to all |A| roots. Therefore (3) now has Bin success \(t_A=(1-q)^{|A|}(1-p)^{u_A}\), and different outside vertices use independent rows and noise pairs even when roots share labels. Grid spacing near true u remains ≥ε³ c_0 p. Variance ≤1−t_A≤|A|q+p u_A≤C(q+mp²+p log n). Same Bernstein bound with (6) implies uniform exact nearest-grid decoding; proceed unchanged from (4). Rational known q or adequate precision as for p suffices.

Furthermore, after this random graph is drawn, allow arbitrary deterministic/adversarial edge edits whose edited-edge graph has maximum degree b=o(np). For each fixed A of ≤3 roots, at most ∑_{i∈A} b≤3b outside flags can change; hence empirical average changes ≤3b/(n−|A|)=o(p) uniformly, smaller than fixed decoding margin. Apply preceding Bernstein concentration with half the margin before edits; decoding remains exact simultaneously for all such edits. Thus (6) yields deterministic exact recovery robust to any sublinear-in-label-size incident edits, even chosen after seeing R. Does NOT cover GRS unlimited monotone deletions, or their much larger corruption guarantee; distinction is simple uniform finite-bit procedure and variance-sensitive known-noise sufficient condition (6), including small-clique sub-√n ranges when q is small. No noisy all-density optimal phase claim.

## 8. Scope and priority

Our all-intensity result gives information-theoretic and polynomial computational feasibility equivalently in the sublinear bounded-intensity regime; it neither answers all m regimes of Bresler et al. nor refutes computational gaps in dense noisy GRS settings with m larger than n. Prior robust SoS solves original dense algorithmic challenge, prior sparse common-neighborhood construction also exists, and basic forest recognition is classical. Distinct full contribution is exact asymptotic probability including invisible singleton obstruction, universal upper bound, matching deterministic polynomial construction across sparse/dense transition, two precise critical windows, and exact union/moment rational decoder with variance-sensitive noise sufficiency. Priority remains provisional. No external peer review or hardware claims.