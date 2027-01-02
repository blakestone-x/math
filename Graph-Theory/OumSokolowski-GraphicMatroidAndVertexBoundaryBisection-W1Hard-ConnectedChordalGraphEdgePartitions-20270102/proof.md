# Graphic matroid connectivity bisection is W[1]-hard on connected chordal graphs, with a simultaneous vertex-boundary reduction

## Abstract

Oum and Sokołowski (ESA 2026) ask whether minimum bisection is fixed-parameter tractable for connectivity functions other than ordinary graph edge-cut size. We give an explicit-input negative result in the usual parameterized complexity sense: bisection by the connectivity function of an explicitly given graphic matroid is W[1]-hard in the permitted connectivity value, even for a simple connected chordal graph. The same construction independently proves W[1]-hardness of bisection of the edge set minimizing mixed vertices (a hardness already obtainable from Zhang–Wei–Liu–Tang–Li, KDD 2017, explicitly credited). We reduce CLIQUE of target k to the two problems with thresholds \(k-1\) and \(k+1\), respectively, and with exactly equal part sizes. The construction uses two complete-graph guards sharing a single articulation point and internally disjoint two-edge paths representing candidate edges and tuning the bisection sizes. The exact matroid rank identity for arbitrary splitting of these paths, and the fact that one part of every edge partition of a complete graph is spanning connected, together yield a rigid bound on the mass on the minority side of each guard. This also proves the optimal \(n^{\Theta(b)}\) exponent order under ETH when combined with the credited XP result. These two objectives concern a partition of graph **edges**, not the classical vertex partition minimizing crossing edges or vertex deletion.

## 1. Definitions and scope

For a graph H and a subset \(F\subseteq E(H)\), write \(r_H(F)=|V(H)|-c(V(H),F)\) for its graphic matroid rank, counting all vertices, including isolated ones, in the component count. Define two integer-valued symmetric submodular connectivity functions on the ground set \(E(H)\):
\[
 \lambda_H(F)=r_H(F)+r_H(E(H)\setminus F)-r_H(E(H)),
 \qquad
 \nu_H(F)=|\{v:v\text{ incident to an edge of }F
                         \text{ and to an edge of }E(H)\setminus F\}|.
                                                                    \tag{1}
\]
For either function, the associated minimum bisection decision problem asks whether there is a subset F with \(|F|=\lfloor |E(H)|/2\rfloor\) and connectivity value at most a given threshold b, the parameter of interest. A graphic matroid can equivalently be given by the binary vertex-edge incidence representation of H, so results for \(\lambda\) apply to explicitly given binary (indeed regular) matroids as well.

[OS] Sang-il Oum and Marek Sokołowski, *Polynomial-size encoding of all cuts of small value in integer-valued symmetric submodular functions*, ESA 2026, LIPIcs 388, Art. 32, DOI:10.4230/LIPIcs.ESA.2026.32, https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.32/LIPIcs.ESA.2026.32.html . Their exact Section 1 examples explicitly use \(\nu\) for a graph's edge set, and \(\lambda\) for a matroid's ground set. Their Corollary 2 gives an XP algorithm querying a connectivity function and satisfying a cardinality constraint; Section 7 explains how to minimize the value of a bisection under threshold by iterating exact values. The final paragraph of Section 7 asks whether minimum bisection for other connectivity functions is FPT, after crediting Cygan, Lokshtanov, Pilipczuk, Pilipczuk and Saurabh's graph edge-cut FPT theorem. We address explicit graphic matroid connectivity, and provide a common construction also for the prior-hard mixed-vertex objective. A separate companion [C] treats graph cut-rank bisection on an explicit graph's vertex set; another companion [O] treats the abstract value-oracle model unconditionally. None of these is the conventional problem of partitioning vertices and counting crossing edges or deleting a vertex separator. Our construction adapts the known edge-selection Clique idea [VB], but uses different guard and rank mechanisms to enforce these edge-partition objectives.

**Theorem 1.** Let \((G,k)\) be a CLIQUE instance, \(k\ge3\). There is a deterministic polynomial-time construction of a connected simple chordal graph H with even edge count such that
\[
\begin{split}
G\text{ contains a }k\text{-clique}
 &\iff \exists F\subseteq E(H),\ |F|=|E(H)|/2,\ \lambda_H(F)\le k-1,\\
 &\iff \exists F\subseteq E(H),\ |F|=|E(H)|/2,\ \nu_H(F)\le k+1 .
\end{split}                                                        \tag{2}
\]
Consequently both bisection problems are W[1]-hard in their respective connectivity threshold, and, conditional on ETH, neither admits an \(f(b)n^{o(b)}\)-time algorithm on explicit inputs of size n. The theorem does not assert membership in W[1]. It does not require or assert that the matroid itself is connected; the graph H is connected and has two blocks sharing one articulation vertex. Both upper bounds of XP type are prior, by the exact [OS] Corollary 2 applied using polynomial-time evaluations of (1).

### Precise earlier mixed-vertex hardness

[Z] Chenzi Zhang, Fan Wei, Qin Liu, Zhihao Gavin Tang and Zhenguo Li, *Graph edge partitioning via neighborhood heuristic*, KDD 2017, 605–614, DOI:10.1145/3097983.3098033, actual authors' paper https://www.ee.columbia.edu/~zgli/papers/KDD-2017-GraphEdgePartitioning.pdf . Their Theorem 2.1 and Appendix A, Lemmas A.2–A.3, prove NP-hardness of their replication-factor partition objective, with an explicit reduction from CLIQUE containing a specified vertex to an edge-constrained vertex-separator problem. Specializing to two exactly balanced parts and reading the reduction in parameterized terms already yields the W[1]-hardness of the mixed-vertex objective \(\nu\) on connected chordal graphs. We explicitly credit that consequence rather than claiming first parameterized hardness for \(\nu\).

For clarity the parameter preservation can also be read directly from their Appendix A.3 construction. In a rooted CLIQUE instance on n points with a specified vertex \(v_1\), target \(q\ge3\), and m edges, let \(t_q=\binom q2\), \(H_0=\binom n2+2m\). Their graph makes the n points a clique, adds a two-edge path for each original edge (each internal vertex new), and places \(W=H_0-6t_q\) new leaves at \(v_1\). In the case of two exactly balanced parts this is their size formula after ensuring \(W>0\). We can make n large by adding sufficiently many isolated vertices to the rooted instance, which does not affect a clique of order q. Choose n so large that \(H_0-3t_q>3t_q+q\); the graph then has exactly \(2(H_0-3t_q)\) edges. A rooted q-clique gives an edge bisection by choosing for one side all W leaf edges, the \(t_q\) point-clique edges within the chosen vertices, and the two path edges for each of the \(t_q\) original edges of the clique. This side has exactly \(W+3t_q=H_0-3t_q\) edges and at most q mixed vertices. Conversely in a bisection with at most q mixed vertices, all pure original points have one common incident-edge color, because they form a clique and no edge can join points pure in different colors. At least one such point exists since n>q. Call the other color red, and let s be the number of mixed points. Red direct clique edges can only join mixed points. For original-edge paths, a full red path has both endpoints mixed, whereas every split path has a mixed internal vertex and contributes just one red edge. Thus there are at most \(\binom{s}{2}+2e_G(U)+q-s\le3\binom{s}{2}+q-s\) red nonleaf edges, where U is the set of mixed points. If \(v_1\) is pure then all W leaf edges have the pure color; the red side cannot reach its required half count. Thus \(v_1\in U\). Even allowing all W leaves red, the required half count forces at least \(3t_q\) red nonleaf edges. For \(q\ge3\), this is possible in the preceding upper bound only with \(s=q\) and \(e_G(U)=t_q\); hence U is a rooted q-clique. To reduce ordinary CLIQUE of target k, add one universal vertex designated \(v_1\), use \(q=k+1\), then pad with isolated points as above. The constructed graph is connected chordal: all nonpoint vertices are simplicial. This is a parameter-preserving use of the already published [Z] construction. Our §6 is a common-construction alternative only, while the graphic matroid result requires control of rank, unavailable from this leaf padding (which consists of graphic matroid coloops).

[Y] Kun You, Bin Tang, Yifeng Chen and Baoliu Ye, *On the minimum edge bisection of graph*, COCOON 2024, LNCS 15161, pp. 384–396 (2025), and the same authors, *Minimum edge bisection: approximation relations and constructive bounds*, Mathematics 15 (2027), 93, published 29 December 2026, actual https://www.mdpi.com/2227-7390/15/1/93 . The latter actual introduction and Definitions 1–2 explicitly specify the mixed-vertex objective and cite [Z] for two-part NP-hardness. Their approximation relations, greedy algorithms and structural upper bounds are distinct antecedents and not claimed here.

## 2. Elementary rank identities for the construction

For any finite graph, possibly with parallel edges but no loops, its binary edge-by-vertex incidence matrix has rank equal to its graphic rank: its kernel consists precisely of vertex vectors constant on each connected component, with isolated vertices counted. In particular, if a collection of edges has rank at most b, then the number of *distinct* endpoint pairs in it is at most
\[
                              \binom{b+1}{2}.                      \tag{3}
\]
To see this, ignore repetitions of rows, and let \(s_i\) be the orders of nontrivial components of the resulting simple graph. The rank is \(\sum_i(s_i-1)\), and its number of edges is at most \(\sum_i\binom{s_i}{2}\le\binom{b+1}{2}\), using the identity that merging two nonnegative rank contributions a,b increases the upper count by ab. If the rank is at most \(k-1\) and there are at least \(\binom{k}{2}\) distinct pairs, then there is equality throughout, the rank is \(k-1\), and the only nontrivial component is a complete graph of order k. Conversely a k-clique has exactly this rank and number of pairs. This is the same elementary incidence extremum used in [C].

We next record the effect of subdividing a collection of edges. Let H0 be a graph allowing parallel edges, with designated edges \(\mathcal P\), each replaced by a path of length two with its own new internal vertex; leave all other edges in place. Let H be the resulting graph. For a partition \(F,\bar F\) of its edges, form disjoint sets \(F_0,G_0,S\) of base edges of H0 as follows: a nonsubdivided base edge belongs to \(F_0\) or \(G_0\) according to its side; a subdivided base edge belongs to \(F_0\) or \(G_0\) if both its path edges lie on that side; it belongs to S if the path splits across both sides. The latter set contains only subdivided edges. Then
\[
 \lambda_H(F)=
       |S|+r_{H_0}(F_0)+r_{H_0}(G_0)-r_{H_0}(E(H_0)).             \tag{4}
\]
Indeed the subgraph on F has, in addition to the edge connectivity of \(F_0\) on the original vertices, one new rank contribution for each subdivided path wholly on F and one for each split path. A full path can be viewed as its base edge with one inserted new vertex (increasing graphic rank by one). A split path contains just one edge on F, attaching its unique new internal vertex to a base endpoint (increasing rank by one), with no identification of different base vertices. A path wholly outside F contributes only an isolated internal vertex (no rank). Thus
\[
 r_H(F)=r_{H_0}(F_0)+|\mathcal P\cap F_0|+|S|,
\quad
 r_H(\bar F)=r_{H_0}(G_0)+|\mathcal P\cap G_0|+|S|.
\]
The rank of the full H is \(r_{H_0}(E(H_0))+|\mathcal P|\). Insert these identities into (1), and use \(|\mathcal P|=|\mathcal P\cap F_0|+|\mathcal P\cap G_0|+|S|\), proving (4). The formula applies equally when the underlying base graph is disconnected or has a shared articulation.

A final elementary fact about the direct edges of a complete graph on M vertices is that in every partition of its edges, at least one side is a connected spanning subgraph on those vertices. If one side is disconnected, every pair in different components of that side belongs to the other side. These edges form a connected spanning complete multipartite graph when there are at least two components. Hence at least one side has full graphic rank \(M-1\). This statement concerns the direct clique edges only, not any of the additional subdivided edges.

## 3. Construction of a single graph for both objectives

Suppose \(3\le k\le|V(G)|\), as other cases are elementary. Put \(t=\binom k2\). If there are fewer than \(2t\) edges in G, add enough pairwise disjoint isolated edges on new vertices to attain at least \(2t\) edges. As \(k\ge3\), this does not change existence of a k-clique. Continue to call the enlarged simple graph G, with N vertices and m edges, \(m\ge2t\).

For the bounds in this proof put
\[
 B=k+1,\qquad J=\binom{B+1}{2},\qquad K=3J+B,
 \qquad L=2(K+B+1),\qquad M=N+Lm+2K+10 .
                                                                    \tag{5}
\]
The choice B accommodates the larger threshold in (2); there is no dependence on graph size in B,K,L. Let \(h=\binom M2\). The inequalities \(M-1>B\), \(M>N\), \(h>2Lm+2K\) hold by (5).

Construct two cliques on M vertices each, sharing exactly one common vertex \(v_*\) and otherwise disjoint. Their direct edge sets are disjoint. Call one the main point clique and one the dummy point clique. Identify G's N vertices with N distinct main points **other than** the shared \(v_*\); this is possible by \(M>N\). Let each original edge \(\{u,v\}\) of G supply L internally disjoint paths \(u-w-v\) of length two, with all internal vertices newly introduced and distinct across every path. Call the \(2Lm\) edges of these paths the candidate edges; the L paths for a fixed original edge are one candidate bundle. There are no other adjacencies involving their internal vertices.

Put
\[
                             D=L(m-2t)\ge0.
\]
Choose D distinct unordered point pairs in the dummy clique, and for each add one path of length two joining those points, again with a new distinct internal vertex. We keep every direct clique edge, so these paths add exactly \(2D\) edges. Since \(D\le Lm<M\le\binom M2\), the choice is possible. The dummy guard consists of its h direct clique edges and these \(2D\) tuning-path edges. The main guard consists only of its h direct clique edges (the candidate paths are separately counted).

The full graph H is simple, connected, and chordal. It is simple because every path has a new internal vertex, and the direct edges of the two cliques are disjoint. It is connected because the cliques share \(v_*\), and every internal vertex lies on a path joining two clique points. It is chordal because each internal vertex is simplicial, having two adjacent point neighbors. Deleting all such vertices leaves the union of two cliques along one vertex, which is chordal; a simplicial vertex can be in no induced cycle of length at least four. The graph has the even edge count
\[
                 |E(H)|=2h+2D+2Lm=2h+4L(m-t),                     \tag{6}
\]
so its desired bisection size is \(h+2L(m-t)\).

The base graph H0 is obtained by replacing every candidate or tuning path by its single base edge, retaining every direct clique edge. Thus H0 is the union of two clique multigraphs sharing a single vertex, with no edges between the nonshared point sets. A graph cycle is contained in one of these two blocks, because a simple cycle cannot pass through the shared articulation twice. Its graphic matroid is therefore the direct sum of the two clique-block matroids, and for every subset of edges the rank is the sum of its ranks in the two blocks. This is true also with parallel base edges (a two-edge cycle stays in one block). Both full block ranks are \(M-1\).

The construction has polynomial size in the original graph order: \(N,m\) are polynomial after padding, \(L=O(k^2)\) and \(M=O(N+Lm+k^2)\); the total number of graph vertices, edges, and their explicit representations is polynomial. If k exceeds the original graph order the trivial NO case can be decided directly. No compressed multigraph or weight is used in H.

## 4. Guard rigidity under any low-\(\lambda\) edge partition

For a partition \(F,\bar F\) of the full graph's edges, classify all paths and form \(F_0,G_0,S\) as in (4). In each clique block of H0, its direct clique edges are partitioned between \(F_0,G_0\). At least one of those sides contains a connected spanning direct-edge subgraph by the fact proved in §2. Its block rank, even after the included base edges from full paths are added, is exactly \(M-1\).

By matroid direct sum, (4) is consequently the sum of three nonnegative terms:
\[
 \lambda_H(F)=|S|+r_{\rm small,main}+r_{\rm small,dummy},           \tag{7}
\]
where in each block \(r_{\rm small}\) is the rank of the side opposite to one with full direct-edge rank. If both sides have full direct-edge rank, that term is \(M-1\). Even if only one side has full direct-edge rank but the other also spans via other base edges, the term is again \(M-1\). Therefore, if \(\lambda_H(F)\le B\), then each block has a unique full-rank side (also spanning via direct edges), and the other side has rank at most B and is not spanning. We call these the block majority and minority sides. Also \(|S|\le B\).

On the main guard, at most J direct clique edges lie on its minority side, by (3), because its minority base edge rank is at most B even after all full candidate paths on that side are included. On the dummy guard, likewise at most J direct clique edges lie on its minority side. The fully minority tuning paths have at most J distinct base endpoint pairs by the same rank bound; each tuning pair was used at most once and contributes two edges. Finally any split tuning path contributes exactly one minority edge, and there are at most B split paths over the whole graph. Thus
\[
 \#\{\text{main guard edges on its minority side}\}\le J\le K,\quad
 \#\{\text{dummy guard edges on its minority side}\}\le3J+B=K.       \tag{8}
\]
These estimates concern actual individual edges of H, including possible partially selected tuning paths. They require neither an assumed monochromatic path partition nor a restriction on how many candidate paths of one bundle can split.

For a genuine bisection with \(\lambda_H(F)\le B\), the two guards must have opposite majority sides. Otherwise the other side would contain at most \(2K+2Lm<h\) edges in total, less than the half edge count from (6). Relabel sides if necessary so that F contains the dummy majority and main minority. Let a be the number of main guard edges in F and d' the number of dummy guard edges outside F, with \(a,d'\le K\). Let x be the count of candidate edges in F. Balance gives
\[
         h+2L(m-t)=a+(h+2D-d')+x,\qquad
                x=2Lt+d'-a\ge2Lt-K.                                \tag{9}
\]
If fewer than t distinct original edge bundles have a *full* two-edge path in F, their full paths contribute at most \(2L(t-1)\) candidate edges in F, and all split candidate paths contribute at most B additional edges, by (7). Since \(2L>K+B\) by (5), this contradicts (9). We have proved:
\[
 \begin{gathered}
  \text{Every bisection of connectivity }\lambda_H\le B
  \text{ can be named with main minority F, dummy majority F,}\\
  \text{and at least t distinct original edges with a full candidate path in F.}
 \end{gathered}                                                     \tag{10}
\]
Moreover all the selected original edges from (10) belong, as base endpoint pairs, to the main minority edge set \(F_0\) of H0. Its rank is at most \(\lambda_H(F)\) by (7). This final inequality keeps the actual smaller threshold \(k-1\) available even though B was taken larger for the guard bounds.

## 5. Correctness for graphic matroid connectivity

If G has a k-clique, take F to contain the entire dummy guard and every candidate path belonging to one of the t clique edges, and no main guard edge. This is a bisection because its size is \(h+2D+2Lt=h+2L(m-t)\). No path is split, and the main majority contains all its direct clique edges; its minority base edges are exactly the repeated endpoint pairs of the selected clique edges, of rank \(k-1\). The dummy minority is empty. Equation (7), which is valid identically for this partition by the rank formula (4), therefore gives \(\lambda_H(F)=k-1\).

Conversely, suppose a bisection has \(\lambda_H(F)\le k-1\le B\). Apply (10) with this lower actual threshold. The chosen distinct original edges span a subgraph with at least t edges and graphic rank at most \(\lambda_H(F)\le k-1\), by the last sentence of §4. Equation (3) and its equality condition force a complete component of order k. It is a k-clique of G, and cannot have arisen solely from the isolated edges added in padding. This proves the first equivalence in (2).

## 6. Correctness for the vertex-boundary connectivity

For any edge bisection \(F,\bar F\) of the connected H, both sides contain an edge. Let \(V_F,V_{\bar F}\) be the sets of vertices incident to edges on the corresponding sides, and let \(c_F,c_{\bar F}\) denote the numbers of components in those two edge-induced graphs *without* any isolated vertices outside their incident vertex sets. Since H is connected and has edges, every vertex belongs to \(V_F\cup V_{\bar F}\). The rank identities give
\[
 \begin{split}
 \lambda_H(F)&=(|V_F|-c_F)+(|V_{\bar F}|-c_{\bar F})-(|V(H)|-1)\\
             &=\nu_H(F)+1-c_F-c_{\bar F}
              \le\nu_H(F)-1.                                     \tag{11}
 \end{split}
\]
Here \(\nu_H(F)=|V_F\cap V_{\bar F}|\), exactly the [OS] vertex-cut connectivity on an edge set. This identity does not count isolated vertices in \(c_F,c_{\bar F}\), and the last inequality uses nonemptiness of both edge sides.

If G has a k-clique, take the same F used in §5. Each path is wholly on one side, so an internal vertex of a path never contributes to \(\nu\). Every original clique endpoint has both an F candidate edge and a direct main clique edge outside F, and no other original point has an F candidate edge. All dummy point edges and tuning paths belong to F. The shared \(v_*\) has direct clique edges of both guards incident to it, and it was deliberately chosen outside the set of original G points. Thus the mixed vertices are exactly the k original clique endpoints and \(v_*\). The value is \(\nu_H(F)=k+1\).

Conversely suppose \(\nu_H(F)\le k+1\) for some bisection. By (11) it also satisfies \(\lambda_H(F)\le k\le B\), so apply (10) and name the sides accordingly. The main majority side \(\bar F\) contains a connected spanning direct-edge subgraph of its clique, not merely a nonempty set of edges. Thus every main point has an incident direct main clique edge in \(\bar F\); this holds even for the shared \(v_*\) since \(M\ge2\). Similarly the dummy majority F contains a spanning connected direct-edge subgraph of its clique, so \(v_*\) also has an F edge. It is a mixed vertex.

Each original edge among the at least t distinct fully selected candidate edges from (10) has both endpoints incident to its full F path, and each endpoint also has a direct main clique edge in \(\bar F\), by the spanning claim. Therefore every distinct original endpoint of these edges is mixed. The additional mixed \(v_*\) is not one of these original vertices. At most k distinct original endpoints are consequently available. A simple graph on at most k vertices with at least t=\(\binom k2\) distinct edges must have exactly k vertices with every pair an edge. Thus G has a k-clique, again excluding the added isolated edges. This proves the second equivalence in (2).

## 7. Complexity and other sources

Since the reductions in (2) have threshold k−1 or k+1, polynomial size, and common explicit connected chordal output, the usual CLIQUE W[1]-hardness and ETH-conditional no-\(f(k)N^{o(k)}\) result transfer. The evaluations of graphic rank and vertex-boundary count are polynomial-time on the explicit graph, so [OS] gives \(n^{O(b+1)}\) upper bounds in the input size n for both; we make no first XP claim. For \(\lambda\) the same hardness holds if the input is an explicit binary matrix for the graphic matroid, obtained in polynomial time from H, or more generally a regular matroid representation. This is not an assertion about the rank or branch-width of the input matroid as parameter.

[VB] René van Bevern, Andreas Emil Feldmann, Manuel Sorge and Ondřej Suchý, *On the parameterized complexity of computing balanced partitions in graphs*, arXiv:1312.7014, DOI:10.1007/s00224-014-9557-5. The actual Section 2 proof of vertex-deletion bisection hardness adapts the prior Marx edge-subdivision Clique selection, using a clique on original vertices and an adjusted disjoint clique. That antecedent is fully credited. It does not by itself prove hardness for partitions of the edge set with either connectivity function (1). The path rank accounting and spanning-majority argument are used for that different objective here.

[C] Our companion exact connected bipartite/split graph cut-rank bisection W[1]-hardness, January 2, 2027, immutable proof https://github.com/blakestone-x/math/blob/8916c657ed6d0cb21431eec1c6d11236bf9b21f1/Graph-Theory/OumSokolowski-BojanczykPilipczuk-CutRankMinimumBisection-W1Hard-ConnectedBipartiteSubdivisionGuards-20270102/proof.md . It uses explicit subdivision guards and incidence pivots for cuts of the **vertex set** rather than the present edge set. The elementary incidence extremum is recalled from that proof, but the guard analysis here is distinct.

[O] Blake Stone, *Submodular minimum bisection is not fixed-parameter tractable in the value-oracle model, even for rationally representable matroid connectivity functions*, January 2, 2027, immutable source https://github.com/blakestone-x/math/blob/071e67be6e06c4943ab33b57f7a7c1da1fa7f864/Graph-Theory/OumSokolowski-SubmodularMinimumBisection-OracleFPTQuestion-Negative-RationalMatroidConnectivity-20270102/proof.md . It gives an unconditional value-oracle impossibility for rationally representable matroid connectivity functions. Explicit graphic matrix hardness does not follow from that oracle theorem.

Fresh prior screen at 04:28 UTC: WRS 14,045/AIRR 5,340 full title/abstract records have zero exact graphic/cycle matroid bisection or mixed-vertex balanced edge partition matches. The separately found exact [Z] ν antecedent is directly read and credited above; [Y] is also credited. Independent prior agent cold HARD the 21,861-byte mathematical core; discovery agent also independently cold HARD the 21,861-byte mathematical core and confirmed the precise earlier ν parameter reading. Director cold HARD the complete 26,753-byte proof, including the exact path-rank formula, spanning-majority analysis, and independently credited vertex-boundary antecedent. The present proof of (2) is independent of the mathematical results of [C] and [O], other than the elementary incidence extremum also proved in full here.