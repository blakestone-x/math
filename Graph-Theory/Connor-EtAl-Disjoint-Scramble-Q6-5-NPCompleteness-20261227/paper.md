# Disjoint scramble number is NP-complete, even on bipartite apex graphs of arbitrarily large fixed girth

Two independent internal mathematical/source audits passed, 27 December 2026. The same path-bundle mechanism as the separate planar Question7.7 construction is reused but this is a distinct source complexity question. No GitHub edits or external announcement.

## 1. Source problem and results

Connor, DiSilvio, Kononova, Morrison and Singal, *On the size and complexity of scrambles*, arXiv:2311.17342v4 (27 November 2026), https://arxiv.org/pdf/2311.17342v4, §6.1 printed page17, Question6.5 explicitly asks whether computation of the disjoint scramble number is NP-hard and conjectures the decision version dsn(G)≥k is NP-complete. Their Theorem1.3 / §6.1 establishes fixed-parameter tractability by k and treewidth, and the comments discuss separate open Question6.4 about fixed-parameter complexity of ordinary scramble number. We do not resolve 6.4.

Theorem. The decision problem dsn(G)≥k is NP-complete for finite simple connected graphs. More strongly, for every fixed integer g≥3 it remains NP-complete on simple connected bipartite graphs of girth at least g that become planar upon removal of one vertex (at most 1-apex planar graphs).

The same reduction, using a prior constant-gap packing theorem, proves that dsn has no polynomial-time approximation scheme (unless P=NP) on simple connected bipartite graphs. The gap claim does not assert 1-apex or high-girth hardness for approximate values, an exact optimal factor, APX-completeness, or inapproximability beyond a fixed near-one factor.

The proofs use only polynomial-size graphs with unit edges, not a weighted multigraph encoded in binary. We do not claim NP-hardness in the strictly planar class.

## 2. Definitions, certificates and NP membership

A scramble is a nonempty family of nonempty connected subgraphs, called eggs. Its hitting number is the minimum number of vertices meeting all eggs. In the source's literal convention an egg-cut is an edge set whose removal disconnects a connected graph into exactly two components each containing a whole egg. Its egg-cut number is the least cut size, with infinity if no such cut exists. The order is the minimum of the hitting and egg-cut numbers. A disjoint scramble has pairwise vertex-disjoint eggs; dsn is the largest order over such scrambles. Source definitions are printed p4 lines182–202 of arXiv:2311.17342v4. Hitting number of a disjoint scramble is its number of eggs.

A yes instance k≤|V(G)| admits a certificate of exactly k disjoint connected vertex sets with every pair of eggs requiring at least k edge deletions to separate. Starting from an order≥k disjoint scramble, simply retain k eggs: hitting becomes k and any separating cut for retained eggs also separated two old eggs, so cut number cannot decrease. Connectivity and disjointness checked in polynomial time. For each pair A,B of distinct sets, contract each connected induced egg to a source or sink and compute unit-capacity edge mincut (retaining multiplicities, remove loops). This is polynomial, even if represented as a parallel-edge network. The minimum partition-cut separating A and B equals the literal two-connected-component egg-cut minimum for the pair: if an optimum source side is disconnected, any component not containing the connected egg A can be moved to the other side, strictly decreasing outgoing cut since the entire graph is connected. The same holds for sink side. Contraction equivalently yields connected-cut sides by expansion. Every literal egg-cut induces a partition-cut separating some pair, and conversely each optimal pair partition-cut can be chosen with both sides connected as just proved. Hence polynomial verification of pair-cut values; k=1 vacuous pair condition, k>|V| immediate rejection. This supplies NP membership without assuming ordinary scramble certificates polynomial, and credits Cenek–Ferguson–Gebre et al. *Uniform scrambles on graphs*, Australas.J.Combin.87 (2023), Thm4.2 pair-cut maxflow algorithm, https://par.nsf.gov/servlets/purl/10473211, and source disjoint certificate discussion.

## 3. Amplifier construction and exact packing equivalence

Let H be any finite simple graph of n0 vertices with maximum degree at most D. It need not be connected. Choose positive integers L≥2, and for each v∈V(H) add L internally vertex-disjoint paths from v to a common new vertex z. Every path has length at least two (edge count), each interior is fresh, and paths for different v also have disjoint interiors. No other edges. Denote the resulting connected simple graph G. The old H is an induced subgraph, and G−z consists precisely of H with pendant paths.

For t≥2, let P_t(H) denote the largest number of pairwise disjoint connected vertex subsets of H each on exactly t vertices. If a connected set has ≥t vertices then it contains a connected t-subset (grow along a spanning tree), so this also computes the maximum packing of connected subsets of size at least t.

**Transfer lemma.** If integers K≥3 satisfy
\[
(t-1)(L+D)< K\le tL,\tag{1}
\]
then
\[
\boxed{\operatorname{dsn}(G)\ge K\ \Longleftrightarrow\ P_t(H)\ge K-1.}\tag{2}
\]
The path lengths may differ arbitrarily (all ≥2) without changing either implication.

Proof of sufficiency. Take any K−1 disjoint connected t-sets in H as eggs, and singleton {z} as final egg. The hitting number is K. Any cut separating two whole eggs has at least one of the t-set eggs on a side avoiding z, because at most one side contains z. For each of its t original vertices the L pre-existing paths to z must be blocked. All tL paths have distinct edges, so edge-cut number ≥tL≥K, as required. Neither deletions nor extra vertices in other parts can circumvent this.

Proof of necessity. Retain K disjoint eggs of order K or above. At most one contains z. Consider a nonhub egg A, as an induced connected vertex set.

First, if it contains no old H vertex then it is a connected interval in the interior of a single amplifier path (there are no edges between different path interiors once old H and z are excluded). Its boundary consists of exactly two edges (including the portions toward endpoints), and G−A is connected: every old vertex still reaches z along another intact path by L≥2; any leftover path pieces attach to their old vertex or to z. Cutting its boundary separates the whole egg A from all other eggs (which are disjoint), with exactly two connected sides. This contradicts K≥3.

Otherwise let R=A∩V(H) be nonempty. Connectedness of A and absence of z imply R is connected in H: any path in G−z between old vertices must have an H-only path because all attached paths are pendant. Moreover, on any amplifier path whose interior meets A, the old endpoint lies in R and the intersection with A is an initial contiguous segment starting from that endpoint. Otherwise such interior vertices cannot connect to old R within A without z. Thus the induced connected egg A has boundary consisting of exactly one edge on each of the L paths from every vertex in R, plus H-edges between R and H\R; no other boundary edges. In particular
\[
|\delta_G(A)|\le |R|(L+D).
\]
The complement G−A is connected: it contains z; any outside old vertex has all vertices of its L paths outside A and reaches z; remaining interiors of paths from R attach to z along suffixes. Hence deleting δ_G(A) leaves exactly the two connected sides, with other eggs wholly outside by disjointness. If |R|≤t−1 this contradicts (1). So every nonhub egg uses at least t old vertices. There are at least K−1 such eggs with disjoint original sets, and by the connectivity observation each contributes a disjoint connected t-subset of H. This proves (2).

The little point about suffix connectivity matters to the original source's egg-cut definition. The proof allows the unique hub egg to contain arbitrary other vertices and does not normalize its shape in the necessity direction.

## 4. NP-hardness on the stated sparse-looking class

Use t=3, D=3. Recall P3 is a path on three vertices. In any simple graph, a connected set of three vertices contains a P3 as a (possibly noninduced) subgraph, and in a bipartite graph it is exactly an induced P3. Therefore P3(H) in the transfer lemma is the usual vertex-disjoint P3 packing size.

Start with P3-PARTITION on a planar bipartite subcubic H of 3m vertices. This is NP-complete by Jérôme Monnot and Sophie Toulouse, *The path partition problem and related problems in bipartite graphs*, Operations Research Letters35 (2007) 677–684, DOI 10.1016/j.orl.2006.12.004, direct publisher https://www.sciencedirect.com/science/article/pii/S0167637707000028. For any fixed prescribed girth g≥3 the same holds by Oleg Duginov, Dmitriy Malyshev and Dmitriy Mokeev, *Partitioning vertices of graphs into paths of the same length*, Discrete Applied Mathematics373 (2025) 179–195, Theorem1, direct author/publisher PDF https://publications.hse.ru/pubs/share/direct/1042417946.pdf physical p3, which gives even stronger forbidden-induced constraints in planar bipartite graphs of max degree3 and girth at least g. Use k=3, and any allowed fixed ell, in their theorem.

Set
\[
K=m+1,\quad L=\lceil K/3\rceil.
\]
We may assume K≥30, since finitely many smaller H instances can be solved by brute force then mapped to a fixed yes or no instance; alternatively pad H with disjoint P3 components (preserving planar bipartite degree/girth and exact partition feasibility in both directions). The reduction gives L≥2 and \(2(L+3)<K\le3L\): since L≤(K+2)/3, \(2(L+3)\le2K/3+22/3<K\) for K>22. Hence (1) holds.

Take a proper 2-coloring of H and put z in color 0. For each original vertex v use L amplifier paths of an even length ≥max(2,g) if v has color0 and an odd length ≥max(2,g) if it has color1, e.g. the two consecutive lengths g,g+1 of matching parity. All internal vertices fresh. The resulting graph is bipartite by alternating path colors, finite connected simple, and 1-apex planar because after deleting z only H and attached pendant paths remain, which can always be drawn in small sectors at their attachment vertices. Any simple cycle not wholly in H traverses entire amplifier path(s) and must pass through z; it must traverse two distinct whole paths joining z to original vertices (possibly the same old vertex by different paths). Thus its length at least 2g, and any H-internal cycle length at least g by construction. The graph has \(1+3m+\sum_{v\in H}\sum_{j=1}^L(\ell_v-1)=O_g(m^2)\) vertices and O_g(m²) edges; computable in polynomial time with ordinary unit edges. All of the source NP-hard inputs in this subclass can be chosen with K≥30 padding as above.

By (2),
\[
\operatorname{dsn}(G)\ge m+1\iff
P_3(H)\ge m\iff H\ \text{has a }P_3\text{-factor}.
\]
The last equivalence uses 3m vertices, and connected triples in a bipartite graph are induced P3. Thus the original decision problem is NP-hard even in the promised subclass, and by §2 NP-complete. This resolves the stated Question6.5 affirmatively, including the source conjectured decision classification. No claim that hardness survives a fixed maximum degree on G: the common hub has degree 3mL, which grows.

## 5. Constant approximation gap in simple bipartite graphs

The same transfer has a useful optimization corollary without any promise of planarity of H, using a separate prior theorem. Monnot–Toulouse 2007, cited above, also explicitly prove a fixed positive gap \(\varepsilon\) in subcubic bipartite MAX-P3-PACKING: it is NP-hard to distinguish H on 3m vertices with P3 packing number m from those with packing number ≤(1−ε)m. This precise statement is available in the publisher introduction, not merely assumed from exact NP-hardness.

Use the same graph above, with even/odd lengths 2 or 3 solely for bipartiteness, and L=ceil((m+1)/3). Write T=dsn(G), P=P_3(H). Always
\[
P+1\le T\le\max(2(L+3),P+1).
\tag{3}
\]
The lower uses P disjoint P3 eggs and hub singleton; their order at least min(P+1,3L)=P+1 (P≤m), including P=0 where singleton scramble suffices. For the upper, if T>2(L+3), take T disjoint eggs of order≥T. The small-egg obstruction in §3 applies to threshold T without needing its upper inequality in (1): every nonhub egg has ≥3 old vertices, giving P≥T−1. Otherwise the first bound in max holds. No assumption that T≤3L required for this upper argument.

In yes instances (3) yields T=m+1 for all large m (since 2L+6<m+1). In no instances
\[
T\le\max(2m/3+O(1),(1-\varepsilon)m+1)
\le(1-\eta)(m+1)
\]
for some absolute η>0, e.g. η=min(1/6,ε/2), for all sufficiently large m. Bounded-size cases do not change NP-hardness of the promise problem, since they can be solved separately; the fixed gap theorem supplies unbounded instances. Thus an approximation scheme for dsn returning a feasible objective at least (1−η/2) times optimum would distinguish the cases. Similarly a value approximation with two-sided relative factor tending to one would distinguish after taking that ratio sufficiently close to one. This proves no PTAS unless P=NP in simple connected bipartite graphs. It does not claim an exact approximation threshold or a separate hardness result in planar/1-apex graphs: the constant-gap H prior is not asserted to be planar. Nor does it preclude a coarser fixed factor algorithm; the source's general constant-factor approximation question is not answered.

## 6. Exact literature and priority

- arXiv:2311.17342v4 https://arxiv.org/pdf/2311.17342v4 printed p17 lines1104–1106 explicitly Q6.5 asks NP-hardness and conjectures NP-complete dsn≥k; p4 lines182–202 definitions and dsn relation. Authors' conference slides https://krishsingal.github.io/content/On_the_Size_and_Complexity_of_Scrambles__Presentation_.pdf also explicitly ask exact hardness. Our theorem is consistent with already FPT in k/treewidth (K scales linearly with input m).
- Monnot–Toulouse 2007 DOI and publisher intro explicitly state Pk partition in bipartite subcubic, planar at k3, and constant packing gap on subcubic bipartite. Duginov–Malyshev–Mokeev 2025 Theorem1 strengthens high-girth as used. These are prior NP-hardness inputs, not our contributions.
- Cenek et al. 2023 pairwise max-flow egg-cut algorithm credited in certificate stage. Port-bundle graph motif is also present in our same-program planar extremal graph proof for Q7.7, and related prior multiple-grid apex constructions by Eriksson AIRR ARR-2026-7VSD5G2CSW93E8R4 (December5 2026), expressly credited for apex scramble magnitude, but neither source provides this packing-to-dsn decision equivalence.
- Current live repo broad exact source ID / disjoint scramble NP-hard / fixed-parameter queries returned no previous exact dsn Q6.5 packet (concurrent root posting separate Q7.7 soon). Current literature, same authors, and indexed specialist registry searches found the open question, FPT result, ordinary scramble NP-hardness, but no exact subsequent disjoint NP-completeness or matching constant-gap transfer. Negative gate provisional; no priority certification. No claim about ordinary scramble FPT or broader approximability.
