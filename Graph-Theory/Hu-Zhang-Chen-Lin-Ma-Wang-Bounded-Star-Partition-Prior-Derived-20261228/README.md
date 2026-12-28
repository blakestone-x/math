# Two ISAAC 2026 open directions for bounded-star partition, resolved by direct prior-derived connections

Two independent mathematical/source audits passed. Prior-derived source-specific connection; historical priority and external review remain provisional. This is not a new general approximation theorem or new hardness reduction.

## Source and exact existing priors

Mengyuan Hu, An Zhang, Guangting Chen, Yong Chen, Guohui Lin, Jiaxuan Ma, Lusheng Wang, An O(log k)-Approximation Algorithm for the k-minus-Star Partition Problem, ISAAC2026, DOI 10.4230/LIPIcs.ISAAC.2026.37, https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ISAAC.2026.37 , final publisher PDF https://drops.dagstuhl.de/storage/00lipics/lipics-vol399-isaac2026/LIPIcs.ISAAC.2026.37/LIPIcs.ISAAC.2026.37.pdf . Physical p.2 lines67–70 explicitly defines a partition into parts of size at most k, each containing a spanning star: the star is NOT required to be induced. Their Section2 gives an O(log k) factor in n^{O(k)} for fixed k. Section4 physical p.13 lines933–940 explicitly identifies as open both matching order lower bounds as functions of FIXED k (their own fixed-k hardness ratios are constants) and improvement in approximation ratio or running time. They separately already note that variable k includes ordinary minimum dominating set and thus logarithmic hardness; that observation is not ours.

We use the old logarithmic approximation machinery for submodular set cover, L. A. Wolsey, *An analysis of the greedy algorithm for the submodular set covering problem*, Combinatorica 2 (1982), 385–393, DOI 10.1007/BF02579435; and its hard-capacitated set-cover connection by J. Chuzhoy, J. Naor, *Covering Problems with Hard Capacities*, SIAM J Comput, DOI 10.1137/S0097539703422479, https://home.ttic.edu/~cjulia/papers/VC-journal.pdf (especially Section5 and introduction). For hardness we use M. Chlebík, J. Chlebíková, *Approximation hardness of dominating set problems in bounded degree graphs*, Information and Computation 206 (2008),1264–1275, full PDF https://researchportal.port.ac.uk/ws/files/82933/DOMINATING_elsart.pdf#page=3 , Theorem 3, p.1267: for every sufficiently large fixed B, minimum dominating set in bipartite graphs with maximum degree ≤B is NP-hard to approximate within ln B−C ln ln B, absolute C. Their proof relies on Trevisan's bounded-set-cover hardness (source Theorem2). These prior theorems are sufficient. This note identifies explicit reductions that answer the later source's stated directions, not a first claim of either general result. Direct repo query exact DOI returned zero. Current specialty gate pending; the main claim is a prior-derived connection irrespective of priority, not a new complexity breakthrough.

## Theorem

Given any simple undirected graph G=(V,E), n=|V|, each possible star center v has a positive integer capacity k_v≥1 (total star size including itself) and nonnegative rational cost c_v. A feasible solution partitions V into stars, not necessarily induced, with specified centers each having at most k_v vertices in its part, minimizing sum of center costs. There is a uniform polynomial-time approximation guarantee

H_K = 1+1/2+…+1/K,   K=max_v min(k_v,deg(v)+1),

when V nonempty. For the source's ordinary uniform k and unit costs, H_K≤H_k≤1+ln k. This is fully polynomial even when k supplied as part of input, with no exponent depending on k. Empty graph trivial. The same method works for directed out-stars with out-neighborhood capacities.

Moreover for every sufficiently large fixed integer k, the source problem on bipartite graphs is NP-hard to approximate within ln(k−1)−C ln ln(k−1), for an absolute constant C. Thus the optimal achievable factor is (1+o(1)) ln k as k→∞, in the worst-case family under P≠NP, even if polynomial algorithms are chosen separately for every fixed k. The lower bound is a direct consequence of the 2008 prior, not a new reduction.

## 1. Exact matching formulation

Make a bipartite graph with right side a copy of V (vertices to be covered). Left side has, for each v, one dedicated slot d_v adjacent only to right vertex v, and min(k_v−1,deg(v)) ordinary slots each adjacent to every neighbor of v. Truncating excess slots loses no star assignment, and gives at most n² slots and n³ incidence edges regardless of input integers' bit length. For S⊆V let F(S) be maximum matching cardinality between the union of the slot blocks for S and the whole right side.

Claim: F(S)=n iff there is a feasible star partition with center set exactly S.

One direction: each part is assigned to own dedicated slot for its center and distinct ordinary slots for its remaining vertices. Conversely, from a matching covering every right vertex, if any selected v is matched to an ordinary slot, its dedicated slot is necessarily unused (only right neighbor v). Replace just that matched edge by the dedicated one. These corrections can all be made sequentially: no other right vertex ever uses d_v, and no new conflicts are created. At the end, each selected center is assigned to itself and the remaining matched right vertices are assigned to ordinary slots of selected neighbors. This yields exactly one part per selected v, each containing its center and at most its capacity. Edges between its satellites may be omitted; the source explicitly asks only for a spanning star. Every selected v has its own vertex and no empty star. Thus the equivalence preserves optimization costs exactly. In particular F(V)=n by dedicated slots, and F(∅)=0.

## 2. Submodularity

For a bipartite graph with fixed right side, the left-side subsets admitting a matching are independent sets of the transversal matroid. For completeness, hereditary closure is immediate, and the exchange axiom follows from alternating-path decomposition of any independent-set matchings of sizes p<q: a component of their symmetric difference with one more large matching edge starts at a left vertex of the larger matched set outside the smaller set and ends at a right vertex unused by smaller matching; exchanging along this component matches that new left vertex without unmatching any smaller-set left vertex. Hence its rank function r is monotone and submodular. For slot block set B_v, the B_v are disjoint, so B(S∪T)=B(S)∪B(T), B(S∩T)=B(S)∩B(T), with B(S)=∪_{v∈S}B_v. Therefore F(S)=r(B(S)) is integer-valued monotone submodular. Also F({v})≤|B_v|≤K. In fact equality with |B_v| holds by distinct neighbors.

This shows why naïve set cover over all stars with repeated centers would not suffice; the disjoint slot blocks impose hard one-use capacities exactly. It is an explicit specialized realization of classical submodular hard-capacitated covering.

## 3. Greedy H_K with exact weighted proof

Initially include all zero-cost centers; this is harmless by monotonicity and their free cost. If saturated, finish. Otherwise repeatedly choose a not-yet-selected v with positive marginal gain g_v=F(S∪{v})−F(S) maximizing g_v/c_v among remaining positive-cost centers (equivalently minimizing c_v/g_v), until F(S)=n. At each unsaturated state some positive gain exists by submodularity and F(V)=n. Maximum matching computes each marginal in polynomial time. There are at most n iterations and n candidates, so O(n²) matching calls on graphs of polynomial size, with rational ratio comparisons polynomial bit complexity. Reassignment above gives actual stars at termination. All-zero-cost and isolated vertices cause no difficulty.

Here is a self-contained harmonic accounting. Let O={o_1,…,o_m} be an optimal positive-cost center set after allowing all free centers (drop free centers from O, since the greedy start already has them). Let O_i be its first i elements, A_t the greedy selected set at its t-th stage. Set

d_i(t)=F(A_t∪O_i)−F(A_t∪O_{i−1}).

Each d_i(t) is a nonnegative integer decreasing in t by submodularity, ≤F({o_i})≤K, and ultimately zero. Telescoping over i gives Σ_i d_i(t)=n−F(A_t) because adding all optimal centers suffices. At step t, greedy cost-per-gain λ_t obeys λ_t≤c_{o_i}/d_i(t−1) whenever d_i(t−1)>0: the actual standalone marginal of o_i at A_{t−1} is at least d_i(t−1), and if o_i already selected d_i would be zero. The total newly obtained rank equals Σ_i[d_i(t−1)−d_i(t)], so charge λ_t times each such decrement to o_i. Charges sum exactly to the paid greedy cost. For fixed i they total at most

c_{o_i} Σ_t (d_i(t−1)−d_i(t))/d_i(t−1) ≤ c_{o_i} H_{d_i(0)} ≤ c_{o_i} H_K.

Indeed a drop from integer p to q<p costs (p−q)/p≤Σ_{h=q+1}^p 1/h, and successive disjoint integer intervals telescope. Terms with denominator zero have zero drop and are omitted. Sum over i to get H_K times optimum. This is the familiar Wolsey submodular set-cover bound, proved here to remove any ambiguity over assumptions and weights.

## 4. Exact fixed-k hardness transfer

For every graph with Δ(G)≤k−1, the source unweighted minimum star partition number equals its ordinary domination number γ(G). Any star partition's centers dominate, giving γ≤OPT. Conversely for any dominating set D, assign every vertex outside D to one selected adjacent vertex. Form stars around the selected vertices; each has at most deg(v) satellites and total ≤Δ+1≤k. Thus OPT≤γ, and both solution transformations are polynomial preserving cardinality. This equality needs no restriction on number of vertices, only degrees. It does not require the chosen dominating set to be independent, because selected vertices each own themselves.

Use Chlebík–Chlebíková prior Theorem3 with B=k−1 for every sufficiently large FIXED integer k. Its hard graphs are bipartite with Δ≤B, exactly the equality class, so a better-than ln(k−1)−C ln ln(k−1) polynomial approximation for k-minus-star partition would yield the forbidden approximation for domination on that class. This is stronger in scope than the variable-k domination observation already made by Hu et al, but entirely a direct transfer from the older fixed-degree hardness theorem. H_k=ln k+γ_Euler+o(1) and ln(k−1)−C ln ln(k−1)=(1−o(1))ln k yield matching leading factor.

## 5. Scope

The two short connections answer both directions explicitly raised by Hu et al Section4 (improved runtime and logarithmically growing fixed-k hardness). They use standard prior tools and exact reductions; no claim of inventing submodular cover, capacitated domination or new lower-bound gadget. Not a claim about induced-star partition where satellites must be independent; not about path partition, minimum-size star packing or shape-cost variants. Does not improve specialized small-k constants, e.g. source k=3 has 21/16, better than H_3. Does not invalidate the source's correct local-search algorithm or its fixed small-k lower bounds. It gives a simpler independent uniform polynomial construction and asymptotically sharp factor. Independent audit and prior-derived editorial label mandatory.


[Energy audit](Audit-Energy.md) · [Prior audit](Audit-Prior.md).
