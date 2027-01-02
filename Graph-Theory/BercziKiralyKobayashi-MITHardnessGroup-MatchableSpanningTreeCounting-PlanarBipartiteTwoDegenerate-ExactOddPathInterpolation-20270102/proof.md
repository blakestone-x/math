# Counting matchable spanning trees is #P-complete on planar bipartite 2-degenerate graphs

Blake Stone — January 2, 2027.

## Abstract

Counting spanning trees that contain a perfect matching remains #P-complete under exact deterministic polynomial-time Turing reductions even on connected simple planar bipartite graphs of degeneracy at most two. Thus hardness persists when both ordinary spanning trees and ordinary perfect matchings are individually polynomial-time countable. We first turn the #P-complete Hamiltonian cycle count on maximum-degree-three grid graphs into a single coefficient of the edge-weighted matchable spanning tree polynomial, with an exact factor \(2n\). We then give a general interpolation replacing every source edge by a bundle of internally disjoint odd paths. The resulting graph is simple, planar and bipartite whenever the source is planar and bipartite; a second interpolation extracts the desired weighted polynomial from entirely unweighted matchable spanning tree counts. We explicitly credit the 2025 weighted MinPMST hardness construction of Bérczi et al., the established grid-Hamiltonicity hardness of the MIT Hardness Group, and the prior enumeration on join graphs. The new counting reduction has no requirement of high vertex degree except that the path multiplicities may increase the degrees of the old vertices; no maximum-degree bound is claimed.

## 1. Statement and antecedents

A matchable spanning tree of a graph is a spanning tree containing a perfect matching on all its vertices. Every tree has at most one perfect matching, because the symmetric difference of two distinct perfect matchings contains an alternating cycle, impossible in a tree. Thus the number \(N_{\rm PMST}(G)\) of matchable spanning trees is also the number of pairs \((T,M)\) of a spanning tree T and a perfect matching M contained in T. The objective of counting matchable spanning trees is distinct from existence (polynomial time by connectivity and perfect matching) and from the minimum-weight problem.

**Theorem.** The function \(N_{\rm PMST}\), on connected simple planar bipartite graphs with degeneracy at most two, is #P-complete under deterministic polynomial-time Turing reductions. More generally, for a connected graph with a fixed number of edge types, its exact matchable spanning tree polynomial by type counts is polynomial-time Turing reducible to unweighted \(N_{\rm PMST}\) on simple 2-degenerate graphs, preserving planarity and bipartiteness of the source.

The recent primary paper K. Bérczi, T. Király, Y. Kobayashi et al., *Finding spanning trees with perfect matchings*, Discrete Applied Mathematics 371 (2025), 137–147, DOI 10.1016/j.dam.2025.04.001, actual full PDF https://real.mtak.hu/236608/1/1-s2.0-S0166218X25001702-main.pdf , Theorem 2.2(2a) and Claim 3.5, proves minimum-weight PMST NP-hard even on cubic planar bipartite graphs with weights 0/1. Its construction replaces each cubic vertex by a three-arm star and introduces two parallel choices of high-weight edge per source edge, in order to keep the resulting graph cubic. We use the same central star idea, explicitly credited, but do not require cubic output. A single high-weight edge per source edge and one dummy arm at a degree-two vertex suffice, which give an exact multiplicity reduction rather than only a decision equivalence. The source's observation that unweighted existence is polynomial-time remains valid, and our theorem is about counting, not the decision problem.

The prior *Counting matchable spanning trees of join graphs*, actual https://www.sciencedirect.com/science/article/pii/S0096300325004977 , studies exact enumerative formulas for graph joins and special complete-join classes. The planar counting hardness here is distinct. Our own companion on split and chordal-bipartite counting and bounded-width algorithms is also adjacent; neither supplies the planar result.

## 2. A precise coefficient equal to the grid Hamiltonian count

Use as source the #P-complete problem of counting Hamiltonian cycles of undirected grid graphs of maximum degree three. The MIT Hardness Group (Josh Brunner, Lily Chung, Erik D. Demaine, Jenny Diomidova, Della Hendrickson, and Andy Tockman), *ASP-Completeness of Hamiltonicity in Grid Graphs, with Applications to Loop Puzzles*, FUN 2024, actual primary PDF
https://erikdemaine.org/papers/GridGraphs_FUN2024/paper.pdf ,
Theorem 18 in §4.3, states ASP-completeness even when every vertex has a forced edge. Their §1 defines ASP-completeness as including a polynomial-time solution bijection and expressly notes its #P-completeness consequence. We import that exact counting hardness; no new Hamiltonicity reduction is claimed. Grid graphs are simple planar bipartite graphs. We may answer zero directly on disconnected inputs, those with fewer than three vertices, or with a vertex of degree less than two, since these have no Hamiltonian cycle. Thus all nontrivial source instances used below are connected and have every degree two or three.

Let \(G=(V,E)\) be such an instance, \(n=|V|\). Construct a graph \(Q_G\) as follows.

* For each source vertex \(v\), make a private three-edge star with center \(v_0\) and leaves \(v_1,v_2,v_3\), called low edges.
* Associate each incident source edge with its own distinct leaf of this star. If the source degree is two, the third leaf is dummy and has no external edge.
* For each source edge \(uv\), add a high edge joining the corresponding unique incidence leaves of the two stars.

The graph \(Q_G\) has \(4n\) vertices and \(3n+|E|\) edges, no loops or parallel edges, and is connected because the stable collection of stars is joined exactly as the connected source graph. It is planar by replacing each source vertex by a small disk containing its star, with ports in the order of incidences in a planar embedding (place a dummy leaf anywhere in an unused local sector). Outside disks draw the high edges along the original edge arcs. It is bipartite: color the center \(v_0\) by the original bipartition class of v, and all its leaves by the opposite color. Every low edge joins opposite colors, and a high edge connects two leaves of centers of opposite colors. The center degrees are three, genuine leaf degrees two, dummy leaf degrees one. Thus \(Q_G\) is simple planar bipartite and subcubic (we do not need cubic).

Let
\[
                    F_Q(y)=\sum_{T\ {\rm matchable\ spanning\ tree\ of}\ Q_G}
                                     y^{h(T)},
\tag{1}
\]
where \(h(T)\) counts its high edges. We prove the exact coefficient identity
\[
                [y^n]F_Q(y)=2n\,\#\operatorname{Ham}(G)
\tag{2}
\]
when the Hamiltonian cycles are counted as undirected edge sets. If a source convention counts oriented traversals or choices of initial vertex, it differs by the known scalar \(2\) or \(2n\), which does not affect #P-hardness; we count each edge set once.

Indeed, in a perfect matching M of \(Q_G\), each center must be matched to exactly one private leaf via a low edge, and its other two leaves must be matched via their respective high incidence edges, since these are their only remaining possible incident edges. A dummy leaf forces the center to be matched to it. At every source vertex precisely two real ports are consequently used by high matching edges. Each high edge connects two different stars, so their projected edge set is exactly a spanning 2-factor of G, and exactly n high edges and n low edges belong to M. Conversely every spanning 2-factor of G specifies a unique perfect matching of \(Q_G\): use its high ports, and match each center to the sole unused leaf, including any dummy. This is a bijection.

Now suppose a matchable spanning tree T has exactly n high edges, and let M be its unique perfect matching. It contains all n high matching edges and cannot contain any other high edge. Contracting all the low stars in \(Q_G\), or just looking at connections between the stars, shows that the projected 2-factor of M must be connected, because T is connected. Hence it is one Hamiltonian cycle of G.

Conversely fix one Hamiltonian edge set of G and its unique corresponding M. The graph \(L\) consisting of all \(3n\) low edges and the n high matching edges is a connected spanning graph on \(4n\) vertices with \(4n\) edges. Its sole cycle is explicitly the source Hamiltonian cycle expanded by, at each visited star, the unique two-edge low path joining the two used high leaves through their center. Thus its cycle contains n high edges and 2n low edges. None of these 2n low edges belongs to M, since the center's low matching edge joins the third, unused leaf. Deleting any one of the 2n low cycle edges therefore gives a spanning tree containing M, with exactly n high edges. Conversely such a tree with this matching must contain all n high edges, and because a spanning tree on \(4n\) vertices has \(4n-1\) edges, it omits exactly one of the \(3n\) low edges of L; it must omit a cycle edge, or the remaining graph would retain a cycle and be disconnected. There are precisely 2n choices. As distinct perfect matchings cannot belong to the same tree, the contribution sets for distinct Hamiltonian cycles are disjoint. This proves (2).

Thus exact evaluation/interpolation of the **weighted** matchable spanning tree polynomial on the graphs \(Q_G\) is #P-hard. It remains to remove weights without destroying planarity or introducing a forbidden graph class.

## 3. Exact removal of edge weights by odd-path bundles

Let Q now be an arbitrary connected simple graph on \(N\ge2\) vertices and m edges, with its edges in a fixed number c of types \(E_1,\ldots,E_c\). Choose positive integers \(r_1,\ldots,r_c\), and assign \(r_e=r_i\) when \(e\in E_i\). Also choose an integer \(k\ge1\). Replace each edge \(e=uv\) by \(r_e\) internally vertex-disjoint private paths between u and v, each of length \(2k+1\), hence with \(2k\) new internal vertices. All internal vertices across all edges and paths are distinct. No original edge is kept. Let the resulting entirely unweighted graph be \(Q_{\mathbf r,k}\).

This graph is connected. Since every path has length at least three and is private, there are no parallel edges or loops. If Q is planar, draw the paths parallel to each other inside the strip of the original edge in any planar embedding, meeting other strips only at the original endpoints. Thus planarity is preserved. If Q is bipartite, color each odd path alternately, using the original opposite endpoint colors; the internal paths are disjoint, so this consistently proves bipartiteness. All internal vertices have degree two. Delete all of them in any order, when each still has degree at most two; the remaining original vertices are an independent set, because no original edges were kept. This is a 2-degenerate deletion order. These facts are independent of the magnitudes of \(r_e,k\).

We next compute its exact \(N_{\rm PMST}\). Consider a spanning tree \(T'\) of the new graph. Inside each path it contains either all edges (a full path), or all except one (a broken path): if at least two edges were deleted, the segment of internal vertices between consecutive deleted edges would be disconnected from both original endpoints and from the rest of the graph. The segment is nonempty even for two adjacent deleted edges. Within a bundle there cannot be two full paths because together they form a cycle. Call a source edge selected if its bundle has a full path. These selected edges form a spanning tree T of Q: they connect all old vertices since broken paths attach only to one side and cannot provide a connection between old vertices; a cycle of selected source edges would lift to a cycle of full paths. Conversely any spanning tree T of Q, any choice of one full path in each selected bundle, and a choice of one deleted edge in every other path, yields a new spanning tree. It is connected by the tree of full paths, all internal vertices attach to it, and no cycle remains (a broken path is just two private attached path segments). This is an exact description, not a probabilistic model.

For a matchable \(T'\), let \(M'\subseteq T'\) be its unique perfect matching. A full path with \(2k\) internal vertices has exactly two possible local matching modes: either all internal vertices matched among themselves, with neither original endpoint consumed by this path, or both endpoints matched within the path. In either mode the internal pairing is unique by alternating along the path. Exactly one endpoint consumed is impossible by parity of the even number of internal vertices plus one. For a broken path, number its edges \(i=0,\ldots,2k\) in order from u. Deleting edge i leaves two segments with respectively i and \(2k-i\) internal vertices. If i is even, both segment sizes are even, the internal vertices can pair uniquely without consuming either endpoint, and consuming either would leave odd cardinality. If i is odd, both internal segment sizes are odd, so both original endpoints must be consumed within their respective segments and the pairing is unique. There are exactly \(k+1\) even break choices and k odd ones. These statements also cover deletions at an end of the path, where the segment on that side contains no internal vertices.

Call any full/broken path active in the matching if it consumes both old endpoints. Each old vertex is matched exactly once, through exactly one incident active path. Thus the source edges whose bundles contain an active path form a perfect matching M of Q, not initially required to be contained in T. At most one active path occurs in any bundle, and exactly one when its source edge belongs to M. Conversely choosing spanning tree T, perfect matching M of Q (independently), full-path choices in T bundles, active-path choices in M bundles, and the corresponding even or odd break choices gives a unique pair \((T',M')\) of the subdivided graph. The local rules above yield a unique pairing of internal vertices in each path, and the perfect matching M consumes each original vertex exactly once. The perfect matching \(M'\) is contained in \(T'\) by construction. Because a tree has at most one perfect matching, counting these pairs gives exactly \(N_{\rm PMST}(Q_{\mathbf r,k})\), with no additional multiplicity from matching certificates.

Put \(z=k+1\). For an individual bundle with r paths the number of choices depends only on the two membership flags \((e\in T,e\in M)\):
\[
\begin{array}{c|c}
\text{flags}&\text{bundle multiplicity}\\\hline
(0,0)&z^r\\
(1,0)&r z^{r-1}\\
(0,1)&r k z^{r-1}\\
(1,1)&r z^{r-1}+r(r-1)k z^{r-2}.
\end{array}
\tag{3}
\]
The first row breaks all paths at an even position. The second chooses one of r full paths, all others broken-even. The third chooses one of r active broken paths with k odd choices, all others broken-even. In the fourth row either the full path is the active path (\(r z^{r-1}\)), or select an ordered distinct pair of full and active-broken paths (\(r(r-1)\) choices), k odd choices for the latter and \(r-2\) broken-even paths. When r=1 the second term in the fourth row is understood to be absent; the expression with factor \(r-1=0\) gives the same value since \(z>0\). No assumption \(M\subseteq T\) was used in these product rules; that condition will be imposed exactly by the interpolation.

For any fixed positive integer tuple \(\mathbf r\), put
\[
 R=\sum_{e\in E(Q)}r_e,\qquad
 L_{\mathbf r}(k)=(k+1)^{2m-R}\,N_{\rm PMST}(Q_{\mathbf r,k})
 \quad(k\ge1).
\tag{4}
\]
The exponent \(2m-R\) may be negative, in which case it denotes division by the indicated positive integer power, done exactly. By (3), the expression extends to a polynomial in k of degree at most \(2m\): after factoring \(z^r\) for every edge, multiply the remaining factors by \(z^2\) per edge, obtaining respectively the four explicit polynomials
\[
                       (k+1)^2,\quad
                       r(k+1),\quad
                       r k(k+1),\quad
                       r(1+r k).
\tag{5}
\]
Then sum their products over all spanning trees T and all perfect matchings M of Q. This establishes polynomiality directly, even when Q has no perfect matching and the sum is zero. It also shows that the values in (4) are integers, although evaluating the displayed rational power is allowed.

At k=0 the factors in (5) equal respectively \(1,r,0,r\). Thus every term with some \(e\in M\setminus T\) vanishes, and every remaining term is exactly \(\prod_{e\in T}r_e\). Since for each spanning tree T containing a perfect matching M that matching is unique, we obtain
\[
                  L_{\mathbf r}(0)
                    =\sum_{T\ {\rm matchable\ spanning\ tree\ of}\ Q}
                                   \prod_{e\in T}r_e .
\tag{6}
\]
This is the wanted matchable spanning tree polynomial evaluated at the integer edge-type weights \(\mathbf r\). The extrapolation to k=0 is of the exact polynomial (5); it is not a call to an oracle on a multigraph with parallel single edges. Every actual query has k≥1 and is simple, planar/bipartite whenever Q is, and 2-degenerate. To determine (6), ask for the unweighted count on \(Q_{\mathbf r,k}\) for \(k=1,\ldots,2m+1\), compute (4) exactly, and interpolate the degree-at-most-\(2m\) polynomial at zero. All interpolation points are positive distinct integers.

To recover the full weighted type-count polynomial of Q, take \(\mathbf r\) on the Cartesian grid with \(r_i=1,\ldots,m+1\) independently for each i. The degree in each type variable is at most m (indeed at most the number of source edges of that type). The number of grid points is \((m+1)^c\) for fixed c, and (6) gives their exact values. Standard tensor-product univariate interpolation reconstructs all coefficients; fewer points suffice if some types are fixed to weight 1. This proves the more general weighted transfer in the theorem.

All query graph sizes are polynomial: \(r_e\le m+1\) and \(k\le2m+1\), so there are \(2kR=O(m^3)\) new vertices and \((2k+1)R=O(m^3)\) new edges. Counts of spanning trees are integers of at most \(O(|E(Q_{\mathbf r,k})|)\) bits by bounding with all edge subsets. The integer powers in (4) have polynomial bit length, and exact rational polynomial interpolation on integer grids of polynomial length with polynomial-height values has polynomial bit complexity by standard Vandermonde or fraction-free determinant bounds. Thus the entire procedure is a deterministic polynomial-time Turing reduction in the binary bit model, not merely a formal generating-function identity.

## 4. The final complexity result

Apply §3 to the simple connected planar bipartite source \(Q_G\) of §2. Fix the low type at \(r=1\) and vary only the high type over \(1,\ldots,m+1\); this recovers (1) from unweighted counts on connected simple planar bipartite 2-degenerate graphs. Extract its coefficient at degree n and divide by the known factor \(2n\) in (2). This recovers the #P-complete Hamiltonian cycle count of the maximum-degree-three grid source. The resulting unweighted target counts are therefore #P-hard under deterministic polynomial-time Turing reductions.

Membership in #P is immediate on this graph promise: guess exactly one edge subset by a binary branch for each edge, test that it is a spanning tree, and test existence of a perfect matching in it (e.g. the elementary leaf-forcing algorithm on trees, or any polynomial-time matching algorithm). There is precisely one accepting guess per matchable spanning tree, irrespective of how a matching witness is found. Consequently the target function is #P-complete under the asserted reductions.

This does not follow from hardness of ordinary perfect matching counting, which is polynomial on planar graphs (Pfaffian method), or from ordinary spanning tree counting (matrix-tree theorem). Nor does it assert that deciding existence of a matchable spanning tree is hard: the classical equivalence to connectivity and a perfect matching in the whole graph remains valid. It is the exact combined count that is computationally hard. The unweighted query graphs are 2-degenerate but may have high degree at the original vertices because of the edge-bundle multiplicities. We make no claim of #P-completeness for planar **subcubic** unweighted PMST, although the intermediate weighted graphs of §2 are subcubic. We also make no claim about approximate counting.

## 5. Source and audit boundary

[B] Kristóf Bérczi, Tamás Király, Yusuke Kobayashi et al., *Finding spanning trees with perfect matchings*, Discrete Applied Mathematics 371 (2025), 137–147, DOI 10.1016/j.dam.2025.04.001, actual primary https://real.mtak.hu/236608/1/1-s2.0-S0166218X25001702-main.pdf , Theorem 2.2, Observation 3.1, §3.2 Claim 3.5 on printed pp.142–143. The star idea and weighted planar bipartite decision hardness are prior. The source's doubled high-path construction is not invoked as a counting reduction; our one-port-per-incidence version yields the uniform multiplicity \(2n\).

[H] MIT Hardness Group: Brunner, Chung, Demaine, Diomidova, Hendrickson and Tockman, *ASP-Completeness of Hamiltonicity in Grid Graphs, with Applications to Loop Puzzles*, FUN 2024 paper 30, DOI 10.4230/LIPIcs.FUN.2024.30, actual https://erikdemaine.org/papers/GridGraphs_FUN2024/paper.pdf , p.2 definition and counting consequence of ASP-completeness, §4.3 Theorem 18 (actual PDF p.14). Exact parsimonious search-hardness antecedent for the required planar bipartite maximum-degree-three source.

Current public targeted searches of matchable/spanning-tree perfect matching counting on planar graphs located [B], the explicit join-graph enumeration and ordinary planar counting results, not the exact planar sparse PMST counting reduction. Fresh WRS 14,045 and AIRR 5,340 full-record caches queried for Bérczi/MinPMST/matchable spanning trees/spanning tree perfect matching, no exact planar sparse count matches. Actual primary [H] first-page abstract independently confirms the #P-completeness and all author details. Exact diagnostic PlanarPMSTOddPathBundleInterpolation-ExactRegression-20270102.js independently exhausts 222 small expanded bundle cases and 123 star/Hamilton-coefficient cases, all PASS; this verifies sample finite identities, not the full proof. The distinct earlier repository paper on chordal/split hardness and exact width algorithms is credited at immutable commit 3894ac2fee2f461827d49c32c8e6c6e6199376f0: https://github.com/blakestone-x/math/blob/3894ac2fee2f461827d49c32c8e6c6e6199376f0/Graph-Theory/BercziKiralyKobayashiYamaguchiYokoi-ZhouLiYan-MatchableSpanningTreeCounting-ChordalSharpDiameterCliqueWidth-20270102/proof.md . Its scope is not planar bipartite counting. The Director checked our current repository tree and found no earlier planar bipartite reduction. Independent prior, discovery and Director cold audits reconstructed the entire proof, including star coefficient 2n, path parity, normalized four signatures, k=0 matching containment and both interpolations; all HARD. The actual [H] abstract specifies ordinary Hamiltonian cycle counting on undirected maximum-degree-three grid graphs, not counting subject to a separately supplied edge list. The stronger capped-series subcubic extension is a separate proof.
