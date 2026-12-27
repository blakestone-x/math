# CBU Problem 27: no fixed contact dimension at any nonvacuous prescribed girth, even for bipartite graphs of large girth

Independently internally audited companion, 28 December 2026. Same source program as the exact Problem 36 cutoff, different question and mechanism. The counting and alteration principles are classical; no claim of new random-graph method.

## Source and priority

D. Gonçalves, V. Limouzy, P. Ochem, *Contact graphs of boxes with unidirectional contacts*, DMTCS 25:3 (2024), arXiv:2301.03865v4 (3 May 2024, latest), https://arxiv.org/html/2301.03865v4, §6 Theorem 24, Corollary 25, Theorem 26 and Problem 27 (published p11). The source asks whether there exist fixed integers d,g so that every girth-g graph in CBU belongs to d-CBU. Its preceding Corollary 25 explicitly includes all bipartite graphs in CBU, and notes unbounded boxicity of unrestricted bipartite graphs. Theorem 26 separately shows there exist graphs of every girth outside CBU, using fractional chromatic number at least 4; it does not itself resolve the dimension question *inside* CBU. The current note rules out all nonvacuous fixed g (g≥4 for exact girth, and any fixed lower bound on girth).

Related and directly credited: A. Adiga, L. S. Chandran, N. Sivadasan, *Lower Bounds for Boxicity*, arXiv:0806.3175v2, https://arxiv.org/pdf/0806.3175v2, §3.5 Corollaries 6–7 prove Ω(np) and Ω(m/n) boxicity lower bounds for ordinary random balanced bipartite graphs. This does not condition on high girth or establish robustness under deleting a small fraction of edges. Direct primary text checked. There are also known high-girth, high-boxicity nonnecessarily-bipartite regular constructions via spectral bounds; neither those constructions nor the basic random graph lower bounds are claimed new. Prior searches for source Problem 27 and high-girth bipartite boxicity identified these related results but did not identify an exact prior solution of the CBU dimension question in the source. The exact source identifier was absent before the preceding Problem36 program and its current repo entry is explicitly the separate cutoff result. Priority remains provisional.

## Theorem

For any fixed integer g≥4, for all sufficiently large n there exists a bipartite graph G on 2n vertices, with no cycle shorter than g, such that

box(G) ≥ c_g n^{1/(h−1)}    if g≥5, where h is the largest even integer strictly less than g,

and box(G) ≥ c_4 n if g=4, for constants c_g>0. Here box(G) denotes ordinary boxicity, the least dimension of an axis-parallel-box intersection representation.

Every such G is in CBU by the source's Corollary25. Any d-CBU representation is an ordinary d-dimensional box intersection representation, so its contact dimension is at least box(G).

Consequently for every fixed g≥4 and d≥1 there exists a CBU graph of girth at least g which does not belong to d-CBU. If the source's phrase “girth g” is interpreted as exact finite girth g, the same holds for every g≥4: take disjoint union of the high-girth graph and C_g. The cycle lies in CBU (even cycles are bipartite, odd cycles of length ≥5 have a homomorphism to C5 and hence lie in CBU by the source Thm35/37), and disjoint union membership follows by homogeneous labeling componentwise, or translate finite-dimensional representations far apart after padding dimensions. The resulting graph has girth exactly g and boxicity no smaller than that of its induced bipartite component. For odd exact g the result need not be bipartite; for even g both components are bipartite. The literal exact girth g=3 class inside CBU is empty since source Claim1 says CBU triangle-free, so that would be a vacuous affirmative reading of the question, not a dimension restriction on actual graphs. We resolve every nonempty prescribed-girth interpretation.

No claim that the displayed polynomial exponent is optimal. Its role is stronger than needed to conclude unboundedness for each fixed girth.

## 1. A completely elementary representation-count bound

Fix the labeled vertex set of size N=2n. In one dimension an interval intersection graph is determined by the sorted order of the 2N labeled endpoints. If some endpoints coincide in a representation by closed intervals, order all left endpoints at a tied position before all right endpoints, breaking remaining ties arbitrarily. Moving all endpoints to their distinct sorted ranks preserves all intersections: two closed intervals intersect iff neither right endpoint is strictly to the left of the other's left endpoint, and this condition is preserved by the specified ordering. Thus at most (2N)! distinct labeled interval graphs occur. A box intersection graph in dimension D is the intersection of D coordinate interval graphs, so

number of labeled graphs of boxicity ≤D ≤ ((4n)!)^D ≤ exp(4Dn log(4n)).

A graph of smaller dimension can be padded with all-intersecting interval coordinates, so no extra summation over dimensions is necessary. This familiar counting argument has no general-position or numerical encoding assumption.

The same bound holds upon restricting to graphs supported on the fixed complete bipartite graph with two n-element parts.

For any such graph F, the number of bipartite supergraphs obtainable by adding at most m_0 edges is bounded by

Σ_{j=0}^{floor(m_0)} binom(n²,j) ≤ (floor(m_0)+1) n^{2 floor(m_0)},

where terms for j>n² may simply be omitted. This is an upper bound even if all F's missing edges are available, so it is uniform in F. Combined with the preceding representation count this gives a Hamming-neighborhood bound for low-boxicity graph deletion.

## 2. Random bipartite graph and removal of short cycles

Fix g≥5 and h the largest even integer strictly less than g, hence h≥4. Set α=1/(h−1)≤1/3. Fix a small positive constant θ (depending only on g) to be specified. On two disjoint n-element parts, choose the random graph R with each of the n² possible cross edges independently present with probability

p=θ n^{−1+α},    M=E|E(R)|=n²p=θ n^{1+α}.

Let Z count all simple cycles of even lengths 4,6,…,h. The number of possible cycles of length l is at most n^l (choose an ordered alternating sequence starting in the first part, overcounting cycles); every cycle uses l distinct possible cross edges. Therefore

E Z ≤ Σ_{even 4≤l≤h}(np)^l
     = Σ_{even 4≤l≤h} θ^l n^{αl}
     = (θ^{h−1}+o(1))M,

because αh=1+α and all other terms have smaller exponent.

Fix δ=1/100. Choose θ>0 sufficiently small that θ^{h−1}≤δ/16, and θ≤1. For all sufficiently large n, Markov's inequality gives P(Z>δM)≤1/8. Since the edge-count variance is at most M and M→∞, Chebyshev gives P(|E(R)|<M/2)≤4/M=o(1). Thus with probability at least 3/4 for all large n both |E(R)|≥M/2 and Z≤δM.

On this event remove one chosen edge from each original short cycle (the union of these chosen edges has cardinality at most Z). Deleting edges cannot create cycles, so the remaining graph G is bipartite and has no cycle of length less than g. We prove that a realization can be chosen for which *every* deletion of at most δM edges leaves high boxicity, in particular this deletion.

## 3. Uniform entropy exclusion of low boxicity after deletion

Set D=floor(κ M/n), κ=1/100. The family of all possible random graph outcomes R from which some deletion of at most δM edges produces a boxicity≤D graph is contained in the family counted in §1. Its cardinality is at most

exp(4Dn log(4n)) · (floor(δM)+1)n^{2floor(δM)}
≤ exp((4κ+2δ+o(1))M log n).

No independence between the alteration and remaining graph is assumed.

Every particular labeled bipartite random graph outcome R having ≥M/2 edges has probability p^{|E(R)|}(1−p)^{n²−|E(R)|}≤p^{M/2}. With θ≤1 and p=θ n^{−1+α}, this is at most exp(−(1−α)(M/2)log n). Consequently the probability of the simultaneous event

|E(R)|≥M/2 and R admits an at-most-δM-edge deletion to a boxicity≤D graph

is bounded above by

exp((4κ+2δ−(1−α)/2+o(1))M log n).

Here 4κ+2δ=0.06, while (1−α)/2≥1/3. This bound tends to zero. Thus for all large n there exists a realization on the ≥3/4 probability event of §2 for which every deletion of at most δM edges has boxicity>D. Its particular short-cycle deletion has boxicity≥D+1>κθ n^α, as required with c_g=κθ. This proves the robust high-girth lower theorem.

For g=4 every bipartite graph already has girth at least four (including infinite girth). Take p=1/2, M=n²/2 and δ=0. Then every individual labeled random graph outcome has probability 2^{−n²}, but the simple representation count only gives lower D~n/log n, already unbounded. To get the advertised linear bound, use an even simpler explicit balanced bipartite graph: the crown graph K_{n,n} with a perfect matching removed. In a d-box representation, each missing cross pair must be separated in some coordinate. In any single coordinate, at most two of the missing matching pairs can be nonintersecting while all other cross pairs intersect. Indeed if two separated pairs (a_i,b_i),(a_j,b_j) have the same separation direction, say right(a_i)<left(b_i) and right(a_j)<left(b_j), the cross edges force right(a_i)≥left(b_j) and right(a_j)≥left(b_i), contradiction by the resulting strict cyclic inequalities. Thus each of the two possible directions can separate at most one matching pair. Hence boxicity≥ceil(n/2), enough with c_4=1/2. This standard crown bound is offered only as an elementary endpoint illustration, not a novelty claim. Chandran et al., Cubicity, boxicity, and vertex cover, Discrete Mathematics 309 (2009), https://wrap.warwick.ac.uk/id/eprint/59742/ gives the tight general bipartite upper bound, credited.

## 4. Exact source implication and scope

As noted at the start, bipartite graph membership in CBU and the inequality ordinary boxicity≤contact dimension are prior. Applying them to the explicit counting existence theorem answers Problem27 negatively for every feasible girth requirement. If an exact finite g is requested, adding C_g as a separate component cannot reduce the boxicity lower bound because induced subgraphs of a box intersection graph inherit its representation. This is distinct from the exact circular-chromatic Problem36 program, which neither uses nor implies the present uniform multidimensional lower bound.

The proof also shows robustness: for each fixed g≥5, with probability at least 3/4−o(1) the random bipartite graph at the chosen density simultaneously has at most δM forbidden short cycles and every deletion of at most δM edges leaves boxicity>⌊κM/n⌋. Thus the construction is not a rare conditioned high-girth random graph assertion and does not rely on the distribution of the altered graph. No exact sharp exponent, algorithmic extraction of an optimal representation, or fixed-dimension recognition theorem is claimed.
