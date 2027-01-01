# Polynomial-time recognition of all planar clique graphs: an exact triangle-connected four-clique decomposition

## Abstract and statement

We resolve the planar restriction of the classical clique-graph recognition problem, explicitly left open by Alcón, Faria, de Figueiredo and Gutierrez (2009, 2013). Recognition is polynomial-time solvable on all planar graphs, and more generally fixed-parameter tractable by Euler genus. An exact reduction separates independent clusters of four-cliques connected by overlapping triangles, even when distinct clusters share edges. Every edge of every cluster must be covered by a chosen complete set from that cluster, a consequence of the Roberts--Spencer Helly criterion. This makes all constraints imposed on one cluster by others deterministic. Remaining local choices are fixed-parameter tractable by the cluster's treewidth. Planar induced clusters are stacked 3-trees by the planar edge bound; for Euler genus \(g\) their treewidth is at most \(3+6g\).

Our separate companion note, *Polynomial-time clique-graph recognition on graphs of maximum degree five* (same-day frozen manuscript, to be cited with its immutable publication reference), gives the first missing degree threshold and a coarser edge-overlap decomposition. The finer triangle-overlap criterion here is self-contained apart from classical cited results.

All graphs are finite, simple and undirected. A complete set is any vertex subset inducing a complete graph; a maximal clique is inclusion-maximal. A graph \(G\) is a clique graph if it is isomorphic to the intersection graph of the maximal cliques of some graph \(H\). The clique root \(H\) need not be planar even when the input \(G\) is planar. This is the usual recognition problem, not maximum clique or recognizing clique graphs of planar roots.

Roberts and Spencer [1] characterized clique graphs by existence of a Helly complete-set edge cover. Alcón, Faria, de Figueiredo and Gutierrez [2] proved recognition NP-complete in general and explicitly left the planar restriction open in their concluding remarks, printed p. 2082. Their later split-graph hardness paper [3], printed p. 42, reiterates the planar restriction as unresolved. Alcón and Gutierrez [4] had earlier proved a necessary extended-triangle condition for planar clique graphs and characterized the planar extended triangles that themselves are clique graphs. Their local condition is not sufficient for the entire planar graph, as they note in their discussion.

**Theorem 1 (full planar answer).** Clique-graph recognition on planar graphs is deterministically polynomial-time solvable. More generally it is fixed-parameter tractable in the Euler genus of the input graph, without a supplied embedding.

To state our stronger general mechanism, form an auxiliary graph whose vertices are the four-vertex complete sets of \(G\), adjacent when they share a triangle. Its components are called triangle-connected four-clique clusters. For a cluster \(\mathcal D\), let \(W_\mathcal D\) denote its vertex union and \(E_\mathcal D\) its edge union, i.e., all edges lying in at least one of its four-cliques. Distinct clusters may share edges. Define
\[
 J_\mathcal D=(W_\mathcal D,E_\mathcal D),\qquad
 w_3(G)=\max_\mathcal D\operatorname{tw}(J_\mathcal D),
\tag{1}
\]
with value zero if there are no four-cliques.

**Theorem 2 (unrestricted finer reduction).** Clique-graph recognition is fixed-parameter tractable by \(w_3(G)\), without a supplied tree decomposition or degree bound. The exact reduction consists of a structural test on maximal triangles and independent local tests over the triangle-connected four-clique clusters.

For planar graphs we prove that every induced cluster union \(G[W_\mathcal D]\) is a stacked planar 3-tree, not just that its edge-union graph has small treewidth. Thus \(w_3(G)\le3\). More generally \(w_3(G)\le3+6g\) for Euler genus at most \(g\). Together these prove Theorem 1.

## 2. Classical Helly cover test

A family \(\mathcal F\) of complete sets of \(G\) is a complete-set edge cover if every edge is contained in some member. It is Helly if every nonempty pairwise-intersecting subfamily has a common vertex. By Roberts--Spencer [1], \(G\) is a clique graph iff it admits a Helly complete-set edge cover. Isolated vertices can be handled by adding isolated singleton sets. One may require an antichain cover by deleting members properly contained in others; the remaining cover still covers every edge and is still Helly. Such an antichain cover is called an RS-family.

For every triangle \(T\) put
\[
 \mathcal F_T=\{F\in\mathcal F:|F\cap T|\ge2\}.
\tag{2}
\]
The classical triangle criterion of Alcón and Gutierrez [4], also used in [2,3], states that a complete-set edge cover is Helly iff
\[
 \bigcap_{F\in\mathcal F_T}F\ne\varnothing
       \quad\text{for every triangle }T.
\tag{3}
\]
All such subfamilies are nonempty by edge coverage. The forward implication holds because any two members of \(\mathcal F_T\) meet in a vertex of \(T\). For the reverse take a minimal pairwise-intersecting subfamily \(F_1,\ldots,F_q\) with empty intersection; \(q\ge3\). For each \(i\) choose \(v_i\) lying in all other members but not \(F_i\), by minimality. The distinct vertices \(v_1,v_2,v_3\) are pairwise adjacent since each pair lies in the set among \(F_1,F_2,F_3\) with the other index. They form a triangle \(T\), and every set \(F_i\) contains at least two of them. Equation (3) contradicts their empty intersection.

The following classical consequences are recorded in [3, Lemma 3]. Every maximal edge belongs to any RS-family, because it needs coverage and the only complete set covering it is itself. No nonmaximal edge can be a two-vertex member of an RS-family: if \(\{a,b\}\) is such a member and \(abc\) forms a triangle, the hub in (3) belongs to \(\{a,b\}\). A cover member of the opposite edge \(bc\) or \(ac\) also contains \(a\) or \(b\), respectively, contradicting the antichain property. Finally every maximal triangle \(T\) belongs to any RS-family. Applying (3), if its hub \(h\in T\), a member covering the edge opposite \(h\) contains all of \(T\), hence equals \(T\). If \(h\notin T\), the three edge cover members containing \(h\) show it is adjacent to all three vertices of \(T\), contradicting maximality.

Let \(\mathcal F_0\) be the fixed family of all maximal edges and maximal triangles. The variable candidates are all nonmaximal triangles and all complete sets of order at least four. A graph is a clique graph iff some variable subfamily together with \(\mathcal F_0\) is a Helly edge cover. Necessity follows by taking an RS-family. Sufficiency does not require this family to be an antichain, since a Helly edge cover suffices.

Each variable candidate has a unique triangle-connected cluster: all four-cliques containing a given nonmaximal triangle share that triangle; for a larger complete set, its four-subsets are connected by exchanges of one vertex, sharing a triangle at each step. Each edge and triangle of the complete set is included in one of its four-subsets. Thus it belongs to the vertex and edge union of one cluster. A nonmaximal triangle \(T\) has its unique home cluster \(C(T)\).

## 3. Mandatory coverage of every edge in every cluster

**Lemma 3.** If \(\mathcal F\) is an RS-family, then for every triangle-connected four-clique cluster \(\mathcal D\) and every edge \(e\in E_\mathcal D\), at least one variable member of \(\mathcal F\) assigned to \(\mathcal D\) contains \(e\).

**Proof.** Take \(e=ab\) in some four-clique \(abcd\) of \(\mathcal D\), and set \(T=abc\). Suppose no variable member assigned to \(\mathcal D\) covers \(ab\). Let \(F\in\mathcal F\) cover \(ab\). It cannot be a maximal edge, since \(ab\) is not maximal. Thus it is a fixed maximal triangle or a variable from another cluster. It cannot contain all of \(T\): \(T\) is nonmaximal, and a variable member containing \(T\) has its home cluster \(\mathcal D\). Thus \(F\cap T=\{a,b\}\).

Every \(x\in F\setminus T\) is nonadjacent to \(c\). Indeed if \(xc\) were an edge, \(abcx\) would be a four-clique sharing \(abc\) with \(abcd\), hence belonging to \(\mathcal D\). If \(F\) is fixed maximal, it equals \(abx\), contradicting its maximality. If \(F\) is variable and has order three, its triangle \(abx\) lies in the four-clique \(abcx\) of \(\mathcal D\), so has home cluster \(\mathcal D\). If \(F\) has order at least four, choose a four-subset of \(F\) containing \(abx\), which shares the triangle \(abx\) with \(abcx\) and places \(F\) in \(\mathcal D\). Both contradict the supposition.

By (3) the hub \(h\) for \(T\) belongs to \(F\). It cannot lie in \(F\setminus T\): a cover member of \(ac\) cannot contain a vertex nonadjacent to \(c\). Thus \(h=a\) or \(h=b\). If \(h=a\), a member covering \(bc\) must contain \(a\), and if \(h=b\), a member covering \(ac\) must contain \(b\). Either member contains \(T\), hence is variable and belongs to \(\mathcal D\); it covers \(ab\), contradiction. \(\square\)

The lemma demands a separate locally chosen cover member for every occurrence of an edge in a cluster, not merely one global cover of each edge. This is derived as a necessary Helly condition. Every edge outside all four-cliques already has fixed coverage: it is either a maximal edge or lies in a triangle that cannot extend to a four-clique and hence is maximal.

## 4. Deterministic outside marks and independent local tests

### 4.1. Maximal triangle condition

Call an edge private to a triangle \(T\) if it belongs to no other triangle of \(G\).

**Lemma 4.** Let \(\mathcal F\) consist of \(\mathcal F_0\) and any variable subfamilies satisfying mandatory local edge coverage of Lemma 3 in every cluster. Then the test (3) for a maximal triangle \(T\) holds iff \(T\) has a private edge.

**Proof.** \(T\) belongs to \(\mathcal F_0\), so a common hub lies in \(T\). Any other member of \(\mathcal F_T\) meets \(T\) in an edge, never all three vertices by maximality. Thus such a member excludes the opposite vertex. For an edge \(e\subset T\), another member covering \(e\) exists iff \(e\) is not private. In the forward direction a different member containing \(e\) supplies a different triangle, since no nonmaximal edge is included as a two-vertex member. In the reverse direction another maximal triangle containing \(e\) is fixed; another nonmaximal triangle containing \(e\) belongs to a four-clique, and mandatory local coverage in its cluster supplies a variable member covering \(e\), necessarily different from \(T\). If no edge is private, each of the three opposite vertices is excluded, so (3) fails. If \(e\) is private, its opposite vertex belongs to every member of \(\mathcal F_T\), as the remaining two edges both contain it. \(\square\)

### 4.2. Nonmaximal triangle marks

For a nonmaximal triangle \(T\), flag an edge \(e\subset T\) when either:

* \(e\) lies in the edge union of a triangle-connected four-clique cluster different from its home cluster \(C(T)\); or
* \(e\) lies in a fixed maximal triangle of \(G\).

If no edge is flagged, mark \(T\) unrestricted. Otherwise give it the allowed mark
\[
 A_T=\bigcap_{e\subset T:\ e\text{ flagged}}e\subseteq T ,
\tag{4}
\]
an intersection of vertex pairs, possibly empty.

**Lemma 5.** Suppose every cluster's variable subfamily meets the mandatory coverage of Lemma 3. Then the full test (3) for a nonmaximal triangle \(T\) is equivalent to the existence of a common vertex \(h\in W_{C(T)}\) in all chosen variable members from its home cluster meeting \(T\) in at least two vertices, with the extra requirement \(h\in A_T\) if its mark is restricted.

**Proof.** In \(\mathcal F_T\) call a member outside if fixed or assigned to a variable cluster different from \(C(T)\). No fixed maximal edge can contain an edge of \(T\), and no outside member contains all of \(T\) by its nonmaximality and unique home cluster. Thus any outside member intersects \(T\) precisely in one edge. An outside member covering \(e\subset T\) exists exactly when \(e\) is flagged: necessity follows from its type and cluster assignment, sufficiency from inclusion of every fixed maximal triangle and mandatory variable coverage of every edge in every cluster.

There is at least one chosen home-cluster member meeting \(T\) in an edge because of mandatory coverage, so a hub lies within \(W_{C(T)}\). If there are no outside members, there is nothing more to prove. Otherwise take such a member \(F\), and rename \(T=abc\), \(F\cap T=ab\). By the argument of Lemma 3 no \(x\in F\setminus T\) is adjacent to \(c\): otherwise \(abcx\) would be a four-clique in \(C(T)\), contradict maximality if \(F=abx\) is fixed, or place the variable \(F\) in \(C(T)\) via the common triangle \(abx\). A full common hub therefore cannot be in \(F\setminus T\) since a home-cluster member covers \(ac\). It belongs to \(T\), within which membership in all outside members is exactly membership in the intersection (4). Conversely a home-cluster hub in this intersection is in every outside member because each contains its flagged edge. This proves the equivalence. \(\square\)

### 4.3. Exact decomposition

For any graph, the following two conditions together are necessary and sufficient for clique-graph recognition:

1. Every maximal triangle has a private edge.
2. For each triangle-connected cluster \(\mathcal D\), a subfamily of its variable candidates covers every edge in \(E_\mathcal D\) and meets the local common-hub test of Lemma 5 for each nonmaximal triangle with home cluster \(\mathcal D\).

Necessity follows by taking an RS-family and applying Lemmas 3--5. For sufficiency take the union of all locally chosen families and \(\mathcal F_0\). Every edge is covered, maximal triangles pass Lemma 4, and nonmaximal triangles pass Lemma 5. The latter conclusion holds irrespective of how other clusters made their independent local choices, because their presence at a given edge is deterministic from the flags and mandatory local coverage. Thus the triangle criterion proves that the family is Helly, and Roberts--Spencer proves that \(G\) is a clique graph. Add isolated singleton sets if needed. This is exact cluster independence despite edge overlaps, without any degree or planarity assumption.

## 5. The fixed-parameter algorithm

Enumerate four-cliques and find their triangle-overlap components, by naive polynomial enumeration if desired. Enumerate triangles, determine which extend to a four-clique, verify the private-edge tests of maximal triangles, and compute the flags (4) from the cluster list and the fixed maximal triangles containing each edge. These steps are polynomial without listing the possibly exponentially many larger cliques of an unrestricted graph.

For \(\mathcal D\), compute a bounded-width tree decomposition of \(J_\mathcal D=(W_\mathcal D,E_\mathcal D)\) using the standard fixed-parameter treewidth algorithm of Bodlaender [5]. For a given width it constructs a decomposition or reports correctly that treewidth exceeds that bound. If the parameter \(w=w_3(G)\) is unknown, increasing trial widths until success costs at most a sum of finitely many parameter-dependent running times, still fixed-parameter in \(w\). Every clique of a graph occurs in some bag of a tree decomposition: the connected subtrees of bags for its vertices meet pairwise by edge coverage, hence have a common node by the Helly property of subtrees.

Every variable candidate assigned to \(\mathcal D\), edge in \(E_\mathcal D\) and nonmaximal triangle in the home cluster is a clique in \(J_\mathcal D\). Therefore enumerate possible selected candidates from subsets of the bounded-width bags, eliminate repeats, and keep only variable sets assigned to this cluster. Determine assignment by a containing four-clique for nonmaximal triangles or any four-subset for larger candidates. This takes \(f_1(w)n^{O(1)}\) time. Every complete set of order at least four in the entire input belongs to a cluster and has size bounded by \(w+1\).

Build a labelled incidence structure for \(\mathcal D\), with four kinds of nodes: original vertex nodes for \(W_\mathcal D\); variable-candidate nodes; edge-test nodes for \(E_\mathcal D\); triangle-test nodes for the nonmaximal triangles with home cluster \(\mathcal D\). Each non-original node is incident to every original vertex of its represented set. Add an unrestricted unary mark to triangle-test nodes where appropriate, and a binary allowed relation from a restricted triangle-test node to the vertices of its allowed set \(A_T\). That relation is a subset of the ordinary incidence relation, so adds no new Gaifman adjacency.

All represented sets are cliques in \(J_\mathcal D\). Attach a new leaf bag containing each non-original node and its represented vertices to an existing bag containing those vertices. The incidence structure thus has decomposition width at most one more than that of the cluster. Original graph edges can be omitted; no exterior or fixed-clique nodes are needed, since their entire effect was compressed into the marks.

Use a single fixed monadic second-order sentence on this labelled structure. Existentially quantify a subset \(S\) of variable nodes, and require:

* Every edge-test node has a selected candidate node incident to both its original vertex neighbors.
* Every triangle-test node has an original vertex \(h\) incident to every selected candidate sharing at least two distinct original vertex neighbors with that triangle-test node. If that triangle is not unrestricted, the allowed relation must hold between the triangle-test node and \(h\).

Both conditions are first-order after specifying \(S\), using two quantified unequal original vertices for “at least two”. Their equivalence to the local condition is exactly Lemma 5, including empty allowed sets and unrestricted hubs outside the triangle. By Courcelle's bounded-treewidth MSO theorem [6], the constant-length sentence is decidable in \(f_2(w)n^{O(1)}\) deterministic time on these explicitly bounded-width structures. Unary and binary relations are the standard finite relational signature form of the theorem. The number of clusters is at most the number of four-cliques, and the sum of the explicitly constructed structures is polynomial in \(n\) times a function of \(w\). Hence the global decision algorithm is fixed-parameter tractable by \(w_3(G)\). Correctness follows from Section 4. This proves Theorem 2.

## 6. Planar induced clusters are stacked 3-trees

Assume \(G\) is planar. Fix any cluster and traverse all its four-cliques in a connected order, such that every later four-clique shares a triangle with an earlier one. At each stage consider the induced graph \(G[W]\) of all vertices introduced thus far.

Initially it is \(K_4\), with \(6=3\cdot4-6\) edges. Suppose \(G[W]\) on \(s\ge4\) vertices has \(3s-6\) edges. Since the next four-clique shares an old triangle, it adds either zero or one vertex. With zero new vertices there is no change. With one new vertex \(z\), it supplies three new edges to that shared triangle. The simple planar graph on \(s+1\) vertices has at most \(3(s+1)-6\) edges by Euler's bound, so \(z\) cannot have any other old neighbor. Its exact three old neighbors form the shared triangle, and the new induced graph has \(3(s+1)-6\) edges. Induction proves that the final induced cluster graph \(G[W_\mathcal D]\) is obtained from \(K_4\) by successive attachment of one vertex to the three vertices of an old triangle. This is a 3-tree and is planar, hence a stacked planar triangulation.

Its width-three decomposition is explicit: begin with a bag of the four initial vertices, then attach a bag containing each new vertex and its three old triangle neighbors to any preceding bag containing that triangle. This covers all edges and preserves the connected occurrence subtrees of each vertex. The edge-union graph \(J_\mathcal D\) is a subgraph of the induced cluster graph, so has width at most three. Thus \(w_3(G)\le3\) for every planar graph. Theorem 2 gives polynomial recognition for all planar input graphs, using no supplied planar embedding. If membership of the planar input class itself is part of the total language, first perform an ordinary polynomial planarity test.

This answers literally the open planar restriction in [2,3]. It requires neither a planar clique root nor a planar root recognition algorithm. The coarser edge-overlap decomposition would not alone give this conclusion: planar graphs can have unbounded-treewidth edge-connected four-clique clusters, e.g., by adding a private apex to each triangular face of a suitable large planar triangulation. Triangle-overlap clusters are the essential refinement.

## 7. Bounded Euler genus

Suppose \(G\) embeds in a surface of Euler genus \(g\), i.e., twice orientable genus or the nonorientable genus. Every simple connected cluster subgraph on \(s\ge4\) vertices satisfies the elementary surface Euler bound
\[
                  |E(G[W_\mathcal D])|\le3s-6+3g .
\tag{5}
\]
This is the usual inequality for simple graphs embeddable on a surface, valid also for noncellular induced embeddings.

Traverse a triangle-connected cluster as in Section 6. Choose the six edges of the initial four-clique and the three edges from each later newly introduced vertex to its shared old triangle, and call them parent edges. There are exactly \(3s-6\) distinct parent edges in the final induced graph: the three later edges at each step have the newly introduced vertex as one endpoint and an old designated parent as the other. Other edges of the induced graph are called extra edges, and (5) bounds their number by \(3g\). Let \(Z\) be the set of their endpoints, of size at most \(6g\).

We claim the graph induced on cluster vertices outside \(Z\) has treewidth at most three. Retain the introduction order with the deleted vertices omitted. The surviving initial vertices form a complete graph of order at most four. A later surviving vertex has as its earlier neighbors exactly the surviving members of its designated parent triangle: any other earlier adjacency would be an extra edge, impossible at a surviving vertex. Those surviving parents form a clique of order at most three in the previous surviving induced graph, since they were pairwise adjacent in the designated triangle and have not been deleted. Thus construct a width-three tree decomposition inductively: append a bag with the new vertex and its surviving parents to a bag containing that clique; if it has no surviving parents use any bag or start a decomposition if none exists. The initial surviving clique fits in one bag. This covers the entire surviving graph even if it is disconnected.

Add all vertices of \(Z\) back into every bag. Every omitted edge and connectedness of occurrence sets is now satisfied, and the resulting width is at most \(3+|Z|\le3+6g\). If no vertex survives, a single bag \(Z\) suffices. The original induced cluster has this decomposition width and so does its edge-union subgraph \(J_\mathcal D\). Therefore \(w_3(G)\le3+6g\). By Theorem 2, the recognition running time is fixed-parameter in Euler genus, with no embedding need: its treewidth construction already runs within a function of the actual bounded parameter. For each fixed genus the promised-class algorithm is polynomial; conventional fixed-genus embeddability tests can also verify a specific class promise if desired. This proves Theorem 1.

## 8. Sources and scope

[1] F. S. Roberts and J. H. Spencer, *A characterization of clique graphs*, Journal of Combinatorial Theory Ser. B 10 (1971), 102--108. Classical Helly complete-set edge-cover equivalence.

[2] L. Alcón, L. Faria, C. M. H. de Figueiredo and M. Gutierrez, *The complexity of clique graph recognition*, Theoretical Computer Science 410 (2009), 2072--2083, DOI 10.1016/j.tcs.2009.01.018, actual PDF https://sedici.unlp.edu.ar/bitstream/handle/10915/82662/Documento_completo.pdf?sequence=1 . Printed p. 2082 leaves recognition on planar graphs open. General NP-hardness is prior.

[3] Same four authors, *Split clique graph complexity*, Theoretical Computer Science 506 (2013), 29--42, DOI 10.1016/j.tcs.2013.07.020, actual PDF https://sedici.unlp.edu.ar/bitstream/handle/10915/84984/Documento_completo.1016_j.tcs.2013.07.020.pdf?isAllowed=y&sequence=1 . Lemmas 2--3 give the classical triangle and forced-member criteria. Printed p. 42 reiterates planar clique graph recognition as a challenging open problem; split-graph hardness is prior.

[4] L. Alcón and M. Gutierrez, *Cliques and extended triangles. A necessary condition for planar clique graphs*, Discrete Applied Mathematics 141 (2004), 3--17, DOI 10.1016/S0166-218X(03)00369-X, actual PDF https://www.ic.unicamp.br/~meidanis/PUB/Papers/Alcon-Gutierrez-2004-extended-tri.pdf . The earlier necessary extended-triangle condition and classification of planar extended triangles are credited. Their discussion gives a planar graph all of whose extended triangles are clique graphs but which itself is not, so the local condition alone did not provide general recognition.

[5] H. L. Bodlaender, *A linear-time algorithm for finding tree-decompositions of small treewidth*, SIAM Journal on Computing 25 (1996), 1305--1317. Classical fixed-parameter treewidth construction.

[6] B. Courcelle, *The monadic second-order logic of graphs. I. Recognizable sets of finite graphs*, Information and Computation 85 (1990), 12--75. Standard bounded-treewidth finite-state MSO decision theorem, used only after proving the explicit cluster width bounds.

The new structural step is mandatory **per triangle-connected cluster** edge coverage and the resulting deterministic outside marks and independent choices. These yield the general local parameter algorithm, the full planar recognition result and bounded-Euler-genus extension. No new claim is made for the classical Helly criterion, planar clique-Helly recognition, recognizing clique graphs of planar roots, or general NP-completeness. We do not settle degree-six clique graph recognition or the unrestricted degree threshold. Current targeted exact searches and live registry gate GREEN for the literal planar recognition scope (WRS 14,045, AIRR 5,298, author/recognition aliases). The root's latest full canonical own tree at 6b7afd122ca62069615dbb927f13a5ed3fb0daf0 returned no matching clique graph recognition / author aliases. Prior and root both directly checked the 2009 and 2013 concluding remarks and 2004 necessary-only scope, with no later exact matching recognition result found.

## 9. Independent verification and exact diagnostic

The frozen 26,382-byte mathematical manuscript was independently reconstructed in full by the root, prior, and discovery lanes, all HARD. They checked the per-cluster mandatory coverage for outside candidates of every size, the fact that an outside candidate's external vertex adjacent to the opposite vertex would merge the triangle-connected clusters, exact structural flags and their hub intersection, complete enumeration with the bounded-width incidence model and fixed sentence, exact planar Euler saturation, and the genus extension deleting endpoints of extra edges. The local private-edge criterion, decomposition and parameter scope were also checked against the preceding companion.

The accompanying standalone JavaScript diagnostic, AlconPlanarCliqueGraph-ExactTriangleClusterCriterionCheck.js, compares two independent finite tests: an all-complete-set edge-cover search with the exact triangle criterion, and the new private-edge and triangle-connected-cluster criterion including mandatory coverage and compressed flags. Actual V8 execution checked all labelled graphs on one through six vertices (33,867 graphs), with no discrepancy. Recognized counts by order were 1, 2, 8, 64, 1,024 and 32,093 (the last out of 32,768). It is a supplementary exhaustive diagnostic, not a substitute for the proofs for arbitrary graphs. The script uses exact small integer bit masks and is directly runnable with stock Node.js.
