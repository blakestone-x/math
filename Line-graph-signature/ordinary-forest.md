# A matching bound for loopless cubic expansions with a forest of ordinary vertices

Let \(G\) be a finite connected simple graph, \(c=|E(G)|-|V(G)|+1\), and \(s(L(G))\) the positive minus negative adjacency inertia of its line graph. Suppose a cubic expansion \(C\) of the suppressed 2-core is loopless and has \(J=2c-2\ge6\) vertices. A *double unit* is a pair of vertices joined by parallel edges. All vertices not in double units are *ordinary*. Let \(B\) be the subgraph on ordinary vertices.

**Theorem.** If \(B\) is a forest, then \(s(L(G))\le\lfloor c/2\rfloor\). More generally, if \(B-x\) is a forest for some ordinary vertex \(x\), then \(s(L(G))\le\lfloor(c+1)/2\rfloor\). The stronger \(\lfloor c/2\rfloor\) bound still holds in the latter case if the simple contraction \(U\) defined below stays connected after deleting \(x\).

This controls ranks 14 and 15 for these classes without restricting the orders of the original graphs or their pendant trees. The forest case gives 7 at both ranks as an upper bound, not an assertion of sharpness. It includes expansions of graphs of unbounded treewidth: in any simple cubic graph replace every edge by a chain containing a new doubled pair; now \(B\) is edgeless, and the original cubic graph is still a minor. No conclusion is claimed for unrestricted rank 14 or 15.

## Matching lift

Form \(U\) by shrinking each double unit, deleting its two internal edges and simplifying any resulting parallel links. It is a connected simple subcubic graph. A *qualifying acyclic matching* in \(C\) is a matching of single edges whose endpoints induce a multigraph forest. The [cubic-form and acyclic-matching lemmas, Sections 1–2](https://github.com/blakestone-x/math/blob/e4f5c2489caca4624e5b0d4ecfe08abee8157e8f/Line-graph-signature/forest-bounds.tex) give \(s(L(G))\le c-1-h\) from such a matching of size \(h\). This is why the result applies to arbitrary permitted subdivisions and pendant trees.

In fact, the maximum qualifying acyclic matching size is
\[
 h=\max\{|M|: M\text{ is a matching of }U,\ 
 B[V(M)\cap V(B)]\text{ is a forest}\}.
\]
A qualifying matching cannot select both constituents of a double unit, since their two parallel edges form a cycle. Thus it projects to a matching of \(U\), and its induced ordinary subgraph is a forest. Conversely, choose one original single link for each edge of a matching in \(U\). Only one constituent in each selected double unit occurs. Its mate is absent, and its only other neighbor is its matching partner. It therefore has degree one among the selected endpoints. Every cycle would have to consist entirely of selected ordinary vertices, proving the formula.

## Degree accounting

Give a vertex of degree \(0,1,2,3\) weight \(0,1,2,1\), respectively, and write \(W=n_3+2n_2+n_1\) for total weight. Before parallel external links are simplified, the degree sum with these weights is \(b+2d=J\), with \(b\) ordinary vertices and \(d\) double units. A duplicated external adjacency must join an ordinary vertex to a double unit: parallel ordinary edges would themselves be a double unit; two double units with both outside links to one another would form an isolated four-vertex component. A triple edge would likewise form an isolated two-vertex component. In the only possible simplification, the degrees of the ordinary vertex and double unit change from \(3,2\) to \(2,1\). The total weight is unchanged. These simplifications have disjoint endpoints. Hence \(W(U)=J\).

By [Haxell and Scott, Theorem 3, inequality (3)](https://arxiv.org/pdf/1406.7227), a simple subcubic graph with \(k\) components has matching number at least \((W-2k)/4\). If \(B\) is a forest all matchings of \(U\) lift, so \(h\ge\lceil(J-2)/4\rceil=\lfloor J/4\rfloor\). Substitution in \(s(L(G))\le c-1-h\) proves the first claim.

If \(B\) is not a forest but \(B-x\) is, choose a cycle through \(x\) in \(B\) (indeed every cycle contains \(x\)). The vertex \(x\) and its two ordinary cycle neighbors have degree three in \(U\): the simplification above needs two incidences, which these vertices cannot spare. Deleting \(x\) loses its unit weight but gains one unit at each of these cycle neighbors. The third neighbor loses at most one unit. Thus \(W(U-x)\ge J\). There are at most two components in \(U-x\): the two cycle neighbors are still joined around the cycle. All matchings in \(U-x\) lift to qualifying acyclic matchings. For \(k\le2\) components we have \(h\ge\lceil(J-2k)/4\rceil\); the bounds in the theorem follow. In particular a bridgeless loopless cubic expansion has \(U-x\) connected for a cycle vertex as above: the double-unit simplification at a pendant balloon cannot occur, external bridges of \(U\) would be bridges in \(C\), and a bridgeless subcubic connected graph with at least three vertices has no cut vertex.

## Exact checks and scope

The [standalone Node checker](verify_ordinary_forest.js) enumerates all 640 connected labeled loopless cubic multigraphs of order six, comparing the original-edge qualifying matching maximum with the projected formula. Exactly 390 have \(B\) a forest; 180 more become forests after one ordinary vertex deletion, in each of which some such deletion leaves \(U\) connected. It also constructs two nonplanar kernels by inserting at least one double unit along each \(K_{3,3}\) edge. With 10 and 11 double units these have ranks 14 and 15. Their explicit lifted matchings both have size 7, bounding the respective line-graph signatures by 6 and 7. These are upper certificates, not claimed extremizers. The finite tests illustrate and cross-check the all-ranks proof; no novelty priority, Lean formalization, or independent refereeing is claimed.
