# Parity paths on cactus graphs: exact affine structure and polynomial counts, versus a sharp color-multiplicity threshold for shortest paths

## 1. Statement and relation to Question 7.8

We use the parity-path definition of Bunde, Milans, West and Wu [BMW], arXiv:math/0602341v1 (2006), Question 7.8: a nonempty simple path in a given edge coloring is parity if it uses each color an even number of times. A path is counted modulo reversal. A cactus graph is a simple graph in which every edge belongs to at most one simple cycle; equivalently, each block of any nontrivial connected component is a single edge or a cycle. Disconnected graphs are permitted in the polynomial algorithms. A pair of neighboring vertices may have multiple alternative paths around a cycle, but each path remains simple.

The [immutable companion Question 7.8 hardness theorem](https://github.com/blakestone-x/math/blob/783f2bc2bb5376499efff8cdb0cb0aaf73d32d88/Graph-Theory/BundeMilansWestWu-ParityPath-Question78-CompleteComplexity-PairedColors-PlanarSubcubicSeriesParallel-20270102/proof.md) gives NP-completeness and parsimonious #P-completeness for detecting and counting parity paths even on connected planar bipartite subcubic two-terminal series-parallel graphs, with exact color multiplicity two and bounded pathwidth. We identify an adjacent tractable structural class, and show a different sharp boundary within that class for optimizing length.

**Theorem 1 (affine path characterization and count).** A finite simple graph \(G\) is a cactus if and only if for every pair of distinct vertices \(s,t\) in the same connected component, the family of incidence vectors over \(\mathbb F_2^{E(G)}\) of its simple \(s\)-to-\(t\) paths is an affine subspace. For a cactus, this affine subspace is explicitly a translate of the span of the edge-disjoint cycle incidence vectors of its block route between the endpoints. Consequently for any edge coloring, the number of parity paths between specified distinct endpoints can be computed exactly in polynomial time, and so can the total number of unoriented nonempty parity paths over all endpoints. If there are any, one can also construct one or sample uniformly from the full set in polynomial time (the latter with standard unbiased random bits and expected polynomial running time).

**Theorem 2 (shortest path color-multiplicity threshold).** For any cactus graph with an arbitrary edge coloring in which each used color occurs at most twice, a minimum-cost nonempty parity path (with arbitrary endpoints or specified distinct endpoints) can be found in polynomial time, for rational edge costs given in binary, or nonexistence reported. However, deciding whether a parity path between specified distinct endpoints has length at most a given integer is NP-complete even for connected simple planar bipartite subcubic cactus graphs, under a proper edge coloring in which each used color occurs at most three times. The number of parity paths of length at most the input bound is #P-complete under a parsimonious reduction, in the same class, with or without specified endpoints. Both the decision and counting hardness hold also without specified endpoints by the explicit all-endpoint reduction of Section 5.3. The girth can exceed any prescribed fixed constant.

Thus on cacti, finding a shortest parity path is strictly different from detection or counting without a length bound: the latter are polynomial regardless of color multiplicity. Section 5 proves the prescribed-terminal hardness directly and Section 5.3 gives a separate endpoint-forcing reduction for unrestricted endpoints. We do not infer the latter merely from the former.

## 2. Exact characterization of the path-incidence family

Fix distinct connected vertices \(s,t\) in a cactus. The block-cut tree gives a unique route of blocks from \(s\) to \(t\); for endpoints that are not articulation vertices, use their unique containing block. Every simple \(s\)-to-\(t\) path traverses exactly this route. A block not on the route connects to it through an articulation vertex; entering and leaving that side branch would repeat the attachment vertex. In each bridge block the traversal edge is forced. In each cycle block \(C_i\) on the route, the entrance and exit vertices \(a_i,b_i\) are distinct and precisely the two arcs of \(C_i\) between them are possible. If they were equal, that block could not lie on the simple block-cut route between distinct endpoints. These choices are mutually independent: different blocks share at most their common route articulation vertices, and concatenating chosen arcs and bridges along the route never repeats a vertex. In particular if there are \(q\) cycle blocks on the route, there are exactly \(2^q\) simple terminal paths.

Choose an arbitrary reference arc in every such cycle and let \(x_0\in\mathbb F_2^{E(G)}\) be the incidence vector of the resulting reference path. Let \(c_i\) be the vector of all edges of \(C_i\). Changing the arc in \(C_i\) adds \(c_i\) over \(\mathbb F_2\), since the two arcs partition the cycle edges. Different cycle blocks are edge-disjoint, so the \(c_i\) are linearly independent. The family of incidence vectors is exactly
\[
                  x_0+\operatorname{span}\{c_1,\ldots,c_q\}.
                                                               \tag{1}
\]
This proves one direction.

Conversely, in a noncactus graph some edge lies on two distinct simple cycles \(C,D\). There is a nonempty subpath of \(D\) outside the edges of \(C\) whose distinct endpoints \(a,b\) belong to \(C\) and whose internal vertices do not belong to \(C\): take a maximal segment between consecutive vertices of \(D\cap C\) using an edge outside \(C\). The common edge ensures that \(D\cap C\) contains at least two vertices, while distinctness of the cycles ensures some edge outside \(C\). This segment and the two arcs of \(C\) between \(a,b\) form three edge-disjoint \(a\)-to-\(b\) paths \(P_1,P_2,P_3\) with disjoint internal vertices. Their three incidence vectors belong to the same \(a,b\) path family. Their XOR is the incidence vector of their union, which has degree three at each of \(a,b\) and therefore is not a simple \(a\)-to-\(b\) path. Any nonempty affine subspace over \(\mathbb F_2\) is closed under triple XOR, since for \(x_i=x_0+v_i\), \(x_1+x_2+x_3=x_0+(v_1+v_2+v_3)\). Hence this path family is not affine. This proves the converse, including arbitrary disconnected input by working in the relevant component.

The condition is about distinct endpoints in the same connected component; it is not a statement about arbitrary flows or walks having repeated vertices.

## 3. Counting and uniform sampling by binary elimination

Let there be \(k\) used edge colors. Define the linear map
\[
 L:\mathbb F_2^{E(G)}\longrightarrow\mathbb F_2^k,\qquad
                  Le_e=e_{\operatorname{col}(e)},
\]
where \(e_e\) and \(e_{\operatorname{col}(e)}\) are the respective unit vectors. Then \(Lx=0\) is exactly the parity condition. With the path-incidence description (1), the parity paths between \(s,t\) correspond bijectively to binary solutions \(y\in\mathbb F_2^q\) of
\[
                M y=Lx_0,\qquad
                M=(Lc_1\ \cdots\ Lc_q).                       \tag{2}
\]
The sign is immaterial in characteristic two. If this system is inconsistent, the count is zero. Otherwise if \(r=\operatorname{rank}M\), its solution set is one particular solution plus a kernel of dimension \(q-r\), so the exact count is \(2^{q-r}\). The binary choices are recovered uniquely from the incidence vector by the edge-disjointness of the cycle blocks; with endpoints specified, each edge set is one path modulo reversal. Gaussian elimination and the explicit block route therefore compute the count and find a path in polynomial time. This is true regardless of the number of colors or their occurrence multiplicities.

To count all unoriented paths, sum this integer over all unordered pairs of distinct connected vertices. Every nonempty path appears exactly once because it has exactly two distinct endpoints. The sum has polynomial bit length: each route has at most \(|E(G)|\) cycles, so the full count is at most \(\binom{|V(G)|}{2}2^{|E(G)|}\). Repeating the computation for all pairs remains polynomial in input size.

For uniform sampling conditional on fixed endpoints, choose the free kernel coefficients as independent fair bits. For uniform sampling over the full path family, choose an unordered endpoint pair with probability proportional to its exact integer count and then sample its solution set uniformly as above. An exact uniformly distributed integer below the total count can be generated by rejection from a fair-bit binary range of the next power of two, with expected at most two attempts. This proves the sampling assertion.

## 4. Polynomial minimum cost with color multiplicity at most two

Retain the fixed terminal route of Section 2. For each cycle traversal write \(y_i=0\) for the reference arc and \(y_i=1\) for the other arc. The indicator of usage of an individual edge is either always zero (outside the route), always one (forced bridge), \(1-y_i\) (edge in the reference arc of cycle \(C_i\)) or \(y_i\) (edge in its other arc). Hence if a color occurs globally at most twice, its even-usage equation is a binary linear equation involving at most two distinct variables; constants and repeated variables cancel in the usual fashion. Equivalently, each reduced row of (2) has support of size at most two. Indeed a cycle column is nonzero in a given color row only if the number of that color's edges in the cycle is odd, and at most two occurrences are available.

A zero-variable equation is either redundant or inconsistent; a one-variable equation pins a bit; and a two-variable equation
\[
                       y_i+y_j=b,\qquad b\in\{0,1\},
                                                               \tag{3}
\]
pins equality or inequality. Build a constraint graph on the cycle-choice variables using an edge labeled \(b\) for each relation (3). In each connected component choose one reference variable, propagate relative parities by graph search and reject inconsistent cycles or incompatible pinned values. In a consistent component, either the reference bit is fixed by a pin, or it may be freely set to zero or one, determining all other bits there. Isolated cycle variables are one-vertex components. This is an explicit polynomial-time algorithm for the feasible solutions of these special linear systems.

If \(w_e\) are the rational edge costs, the total path cost is
\[
                   W_0+\sum_{i=1}^q \Delta_i y_i,
\]
where \(W_0\) is the reference-path cost and \(\Delta_i\) is the alternate arc's cost minus the reference arc's cost. Different constraint components affect disjoint variable sets, so the minimum is attained by independently choosing the cheaper of the two reference assignments in each unpinned component and using the forced assignment in every pinned component. All arithmetic and comparisons of sums of the input rationals require polynomial bit complexity. This proves the specified-terminal optimization statement for color multiplicity at most two. Taking the best solution over all unordered connected pairs proves the arbitrary-endpoint assertion, including nonexistence if no system is consistent.

## 5. Prescribed-terminal NP-completeness at multiplicity three

We reduce from positive exact-one-in-three satisfiability (1-Ex3MonoSAT). In this problem every clause has three positive occurrences and exactly one must be true. The actual Hunt–Marathe–Radhakrishnan–Stearns paper [HMRS], Definition 2.9 and Corollary 3.11, proves NP-completeness and #P-completeness even for its planar version. The reduction below works for every such formula; we do not require planarity of its incidence graph, nor do we need bounded variable occurrence.

Let there be \(n\) variables and \(m\) clauses. For each variable \(x_i\), let \(d_i\) be its total number of literal occurrences, counting positions even if repeated. Thus \(\sum_i d_i=3m\). Give each clause \(C_j\) two distinct global colors \(b_j^0,b_j^1\), disjoint across clauses. Designate any one of its three literal positions as the first position. For each occurrence of variable \(x_i\) in \(C_j\), assign a signal pair \(b_j^0,b_j^1\) to the **false** route of variable \(i\) if this occurrence is the first position of clause \(j\), and to the **true** route otherwise. Multiple occurrences in a route are represented by separate signal pairs, not merged; every global color appears on exactly three edges overall.

### 5.1 Properly colored binary cycles realizing length and parity

Each variable has a gadget consisting of two internally disjoint paths between distinct terminals \(u_i,v_i\). They are labeled choice zero (false) and choice one (true), and contain the signal pairs specified above, each as consecutive edges \(b_j^0,b_j^1\). List these pairs in arbitrary order on each route. Adjacent signals are distinct even if a clause name repeats, because each pair is ordered superscript zero then one. Let the route contain \(a\) pairs, \(0\le a\le d_i\), so there are exactly \(2a\) signal edges.

Fix the prescribed girth bound \(g\ge3\). Choose
\[
                         L_i=2d_i+4+2g.
\]
The false route shall have length \(L_i\), and the true route length \(L_i+2d_i\). For a route of desired even length \(L\), introduce \(q=(L-2a)/2\ge2\) fresh private colors \(r_1,\ldots,r_q\), belonging only to this route, and use the color word
\[
          r_1,\ldots,r_q,\quad
          (\text{list of }2a\text{ signal colors}),\quad
          r_1,\ldots,r_q.                                     \tag{4}
\]
The empty-signal case is allowed; \(q\ge2\) makes \(r_q,r_1\) distinct. All private colors occur twice and consecutive edges always have different colors. The whole route has exactly the prescribed length, and its parity vector equals the XOR of its signals. The two route color sets of private colors are disjoint, so their first and last edges incident at shared terminals also have different colors.

Join the variable gadgets consecutively by length-four connector paths from \(v_i\) to \(u_{i+1}\), each with color sequence \(p,q,p,q\) for a fresh private pair of colors, and take terminals \(s=u_1,t=v_n\). Assume \(n\ge1\); an empty formula is trivial. All connector vertices and route internal vertices are new. Each connector is a chain of bridges, private colors used twice, parity vector zero, and has proper coloring at its own edges and at the incident variable terminals.

The result is a connected simple planar cactus: each variable gadget is a single cycle and distinct cycles have disjoint vertices, joined only by bridge chains. Every variable terminal has degree at most three; all other vertices have degree two. Both arcs of each cycle have even length, so the cycle is even and the entire graph bipartite; its cycle lengths are at least \(g\) by the choice of \(L_i\). The coloring is proper and every used color has multiplicity two or three, with the clause colors precisely three. The total graph size is polynomial (indeed linear for fixed \(g\)), since \(L_i=O(d_i+g)\), and the formula has \(\sum d_i=3m\).

### 5.2 Exact length-bounded path correspondence

Every simple path from \(s\) to \(t\) traverses all variable gadgets in their chain order, selecting one of the two whole routes in each, and uses all connector bridges. Conversely each truth assignment gives exactly one such path modulo reversal. For a clause with three occurrence bits \(x_{i_1},x_{i_2},x_{i_3}\), its global color usage, for either superscript, modulo two is
\[
                 (1-x_{i_1})+x_{i_2}+x_{i_3}
                 \equiv 1+x_{i_1}+x_{i_2}+x_{i_3}\pmod2.       \tag{5}
\]
It vanishes exactly when that clause has an odd number of true occurrences (one or three). All private colors cancel on these full traversals. Thus the parity condition alone is the affine odd-satisfaction condition, not exactly-one satisfaction.

The length of the path chosen by \(x\) is
\[
         T_0+2\sum_{i=1}^n d_i x_i,\qquad
                  T_0=\sum_{i=1}^n L_i+4(n-1).               \tag{6}
\]
Impose the bound \(T=T_0+2m\). The sum \(\sum_i d_i x_i\) is precisely the total number of true literal occurrences over all clauses, including multiplicities. By (5), every clause of a parity path has at least one true occurrence. Thus \(\sum_i d_i x_i\ge m\). Inequality (6) with length at most \(T\) is equivalent to \(\sum_i d_i x_i\le m\); together these force exactly one true occurrence in every clause. Conversely an exact-one satisfying assignment of the source produces a parity path satisfying the length bound with equality.

Hence the length-bounded prescribed-terminal parity paths correspond bijectively to the source assignments; the reduction is parsimonious for paths modulo reversal. Variables with no occurrences give two distinct equal-length routes, corresponding to their two freely assignable bits, so isolated variables pose no issue. The decision problem is in NP and the count is in #P by a canonical path certificate as in the parent theorem. This proves NP- and #P-completeness for max color multiplicity three, and combined with Section 4 gives the claimed sharp threshold in the prescribed-terminal setting. Even though some path with no length bound may always exist for an input, the length bound is essential to this reduction.

### 5.3 Stronger counterpart without specified endpoints

The preceding reduction already proves the claimed prescribed-terminal threshold without the parent construction. We can additionally force **every** parity path to join specific terminals, giving NP-completeness and parsimonious #P-completeness of the length-bounded decision and count even when the endpoints are not specified. This extension uses the independently audited mirror-chain and duplicated-bit lemmas from the parent *The complexity of detecting a parity path* proof (Bunde–Milans–West–Wu Question 7.8), [immutable proof, Sections 2.2–3](https://github.com/blakestone-x/math/blob/783f2bc2bb5376499efff8cdb0cb0aaf73d32d88/Graph-Theory/BundeMilansWestWu-ParityPath-Question78-CompleteComplexity-PairedColors-PlanarSubcubicSeriesParallel-20270102/proof.md), and here spells out their applicability to the length objective and multiplicity-three target.

Use one vector-labeled two-choice gadget per variable with disjoint false and true terminal routes, each route having at least two edges and sufficiently many distinct edges to assign its designated occurrences separately. Allocate one global coordinate \(b_j\) per clause, occurring once for each of its three literal positions: place it on its variable's false route for the first position, and on the true route for the other two positions. Use distinct edges for distinct positions, including if repeated occurrences of the same variable have the same clause coordinate. All these occurrence coordinates are different from other markers. A traversal of one full gadget route per variable has clause coordinate \(1+\sum_{\text{positions in }C_j}x_i\) modulo two, as before.

Take the original chain of \(n\) variable gadgets and then the mirror chain in the **same order**; assign a fresh marker coordinate to every internal edge of every original gadget and to the corresponding mirror edge, but put no clause-occurrence coordinates on any mirror. Place each gadget in its own zone between two separator vertices joined by entrance and exit bridges labeled by a fresh zone coordinate unique to those two bridges. This is exactly the parent's construction with all binary route gadgets, hence its graph is a cactus (each gadget is just one simple cycle, others are bridge edges), planar, simple, connected and subcubic. Every edge vector is nonempty. All markers and zone coordinates occur exactly twice, and each clause coordinate occurs exactly three times.

The parent's zero-XOR path argument did not depend on the number of occurrence-coordinate uses: it first forces endpoint zone equality, excludes same-zone endpoints by the unique internal-edge markers and bridge structure, then requires a consecutive block of fully traversed zones closed under the original/mirror index exchange because each used marker has its only matching occurrence in the corresponding copy. Since copies are in the same order, this is only possible for the whole chain. Marker equality pins the mirror route to the original route. Therefore all zero-XOR paths are entire-chain paths, correspond bijectively to variable assignments satisfying every clause with odd true-occurrence count, and have the same two degree-one end separators.

Next apply the parent's duplicated-bit edge expansion. Its proof of exclusion of partial endpoints is independent of the multiplicities of global coordinates, as are the doubled-vector and private-prefix tests. Each original clause coordinate is replaced by two global colors occurring exactly three times each, while every marker and zone color occurs twice and all edge-private colors occur twice. This gives proper ordinary coloring, an even subdivision of every edge, arbitrarily high fixed girth and the exact path bijection, preserving the cactus and subcubic properties.

We may choose the replacement path lengths to encode our objective exactly. For an original edge with vector-label size \(k\), the expansion allows every length \(2q+2k\) with \(q\ge2k+1\) and \(2q+2k\ge g\). Thus every even length greater than or equal to a specified even minimum is possible, simply by increasing the number of fresh private colors. Initially choose each edge's minimum permitted length. For each variable \(i\), the four routes (false and true, in original and mirror) have even total lengths. Choose \(L_i'\) to be the maximum of these four even totals. In each copy lengthen one edge of the false route by the nonnegative even difference needed to make that route's total \(L_i'\). Independently lengthen one edge of its true route to make that route's total \(L_i'+2d_i\). These changes are possible because the routes of each gadget are edge-disjoint, and increasing any one edge's permitted length by an even integer leaves the private-prefix and parity proof unchanged. Use the minimum permitted lengths of the boundary bridges and write \(B\) for the sum of all their replacement lengths. Every parity path now has length
\[
               B+2\sum_i L_i'+4\sum_i d_i x_i .
\]
The bound \(B+2\sum_i L_i'+4m\) again forces exactly one true occurrence in each clause by odd satisfaction and the total occurrence budget. Conversely such an assignment achieves that bound and yields exactly one unoriented parity path, including the uniquely matched mirrors. No unwanted partial path can meet the length condition because no partial path can be parity at all. The output size stays polynomial: each vector-labeled branch uses \(O(d_i+1)\) edges of label sizes at most two, all minimum expansion lengths are bounded by \(O(g+1)\), and padding adds \(O((g+1)(d_i+1))\) total edges per gadget. This proves unrestricted-endpoint length-bounded hardness as well, even with the two end separators being the only possible parity path endpoints. The unbounded counting algorithm of Section 3 still applies to these graphs.

## 6. Prior and scope

The original source [BMW] distinguished parity paths from parity walks and asked the recognition complexity question. The recent Bradshaw–Norin–West paper, *Strong parity edge-colorings of graphs*, EJC 134 (2026), 104343, concerns the strong walk color-number questions; those are not reproved here. The independent companion resolves Question 7.8 for simple paths on low-width graphs via an explicit same-order mirror and duplicated-bit expansion. The present affine characterization is a direct graph-theoretic statement about incidence vectors, with elementary linear-algebraic algorithms; the minimum-length theorem is a new distinct complexity direction. We credit elementary binary linear algebra, block-cut trees, and [HMRS] exactly-one SAT hardness. The unrestricted-endpoint hardness uses the additional endpoint-forcing argument in Section 5.3, not merely the specified-terminal construction. Likewise the counting hardness is for paths meeting a length bound, not unbounded parity-path counting on cacti, which is polynomial.

## Diagnostic

Standalone `ParityCactus-ShortestMultiplicityThreeExactDiagnostic-20270102.js` independently implements the all-endpoint mirrored vector construction and exact even-length expansion. For five small formulas it enumerates every simple path from every possible endpoint, checks that any parity path has the specified terminal separators, checks proper coloring and multiplicities two or three, and compares the unbounded count to the number of odd-clause assignments and the length-bounded count to the number of exactly-one assignments. Exact replay PASS, 2,616,997 expanded path DFS states. The diagnostic is finite validation only, not the proof.

## References

[BMW] D. P. Bunde, K. Milans, D. B. West, H. Wu, *Parity Edge-Coloring of Graphs*, arXiv:math/0602341v1, Question 7.8. https://arxiv.org/html/math/0602341v1.

[HMRS] H. B. Hunt III, M. V. Marathe, V. Radhakrishnan, R. E. Stearns, *The Complexity of Planar Counting Problems*, SIAM J. Comput. 27 (1998), 1142–1167, Definition 2.9 and Corollary 3.11, DOI https://doi.org/10.1137/S0097539793304601 . Actual full text https://rangevoting.org/HuntMRS98.pdf.

Independent root and three independent peer audits reconstructed the full mathematical argument. Scoped direct searches for cactus parity-edge path counting, affine simple-path incidence spaces and length-bounded parity-path optimization found no exact result. Fresh normalized unordered WRS title index (14,045 entries) and AIRR title/abstract catalogue (5,391 entries) screening cactus/cacti/theta graph/block-cut against parity/XOR/binary-space/affine-incidence/shortest-path/path-counting/color-multiplicity returned zero relevant WRS and three unrelated AIRR records. This is a scoped prior check, not exhaustive worldwide priority.
