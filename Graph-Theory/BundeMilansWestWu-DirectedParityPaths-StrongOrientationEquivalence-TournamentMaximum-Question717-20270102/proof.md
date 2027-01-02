# Directed parity paths versus parity walks: exact recognition complexity and the strong-parity tournament maximum

## 1. Statement and scope

Bunde, Milans, West and Wu [BMW], arXiv:math/0602341v1 (2006), Section 7, introduce the directed versions of their parity edge-coloring parameters. A **directed parity path** is a nonempty simple directed path using each arc color an even number of times, and an **open directed parity walk** is a directed walk, with distinct endpoints but possibly repeated vertices and arcs, with the same even-usage condition. A directed parity coloring forbids the first and a directed strong parity coloring forbids the second. Write \(p(D)\) and \(\widehat p(D)\) for the minimum number of colors over such colorings, respectively. The original Question 7.17 asks for their maximum values over \(n\)-vertex tournaments. We answer its strong-parity part exactly and obtain a recognition-complexity separation for the directed notions. The maximum of the ordinary parameter \(p(T)\) is not resolved here.

The accompanying [Question 7.8 proof](https://github.com/blakestone-x/math/blob/783f2bc2bb5376499efff8cdb0cb0aaf73d32d88/Graph-Theory/BundeMilansWestWu-ParityPath-Question78-CompleteComplexity-PairedColors-PlanarSubcubicSeriesParallel-20270102/proof.md) proves the undirected decision and exact counting complexity, with proper edge coloring, exact color multiplicity two, planar bipartite subcubic underlying graph of treewidth two and bounded pathwidth, and arbitrary prescribed fixed girth. We use its explicit construction, not merely its undirected complexity theorem, to prove directed hardness. In this manuscript a digraph is an orientation of a simple graph, and proper arc coloring, when mentioned, means the stronger condition that any two arcs incident at one vertex have distinct colors, regardless of their directions. Thus all hardness statements apply even to this restricted coloring convention.

**Theorem 1 (strong orientation equivalence).** For any strongly connected orientation \(D\) of an undirected connected simple graph \(G\), with any fixed coloring of its edges/arcs, the coloring has an open directed parity walk in \(D\) if and only if it has an open undirected parity walk in \(G\). In particular
\[
                           \widehat p(D)=\widehat p(G).
                                                               \tag{1}
\]
Recognition of a given directed strong parity coloring on a strongly connected digraph is polynomial, with an explicit binary-linear-algebra criterion.

**Corollary 2 (Question 7.17, strong part).** For every integer \(n\ge1\),
\[
              \max\{\widehat p(T):T\text{ an }n\text{-vertex tournament}\}
                       =2^{\lceil\log_2 n\rceil}-1.           \tag{2}
\]
Indeed every strongly connected \(n\)-vertex tournament (when \(n\ge3\)) attains (2).

**Theorem 3 (directed recognition and counting).** Given an arc coloring, detecting a nonempty directed parity path is NP-complete, and counting such paths as directed vertex sequences is #P-complete under parsimonious reductions, in each of the following four classes:
1. acyclic orientations of connected planar bipartite subcubic simple graphs of treewidth at most two and pathwidth at most ten, with a proper coloring in which each used color occurs exactly twice;
2. strongly connected orientations of connected planar bipartite subcubic simple graphs of treewidth at most two and pathwidth at most eleven, with a proper coloring in which each used color occurs exactly twice;
3. properly arc-colored transitive tournaments with each used color occurring at most twice;
4. properly arc-colored strongly connected tournaments with each used color occurring at most twice.

In classes 1 and 2 the girth of the underlying graph can exceed any fixed prescribed integer. In all four classes every directed parity path of the constructed instance has the same specified ordered endpoints, so the reductions work also for the prescribed-terminal version. The corresponding recognition problem of whether the input is a directed parity coloring is coNP-complete. In classes with maximum color multiplicity one the decision/count are identically false/zero, respectively, since a simple path cannot repeat an arc; hence multiplicity two is the sharp upper-multiplicity threshold.

Since in an acyclic digraph any directed walk is simple, the same decision hardness for open parity-walk detection and coNP-hardness for strong parity-coloring recognition hold in classes 1 and 3; in these classes the open parity-walk count is finite and #P-complete as well. In contrast Theorem 1 gives polynomial strong recognition in classes 2 and 4. No finite count of arbitrary open parity walks is asserted in cyclic digraphs.

These statements concern given colors, not the optimization of \(p(D)\) over arc colorings. In particular [BMW] already prove \(p(D)=\widehat p(D)=\lceil\log_2 m\rceil\) for an acyclic digraph whose longest directed path has \(m\) vertices (2006 source, lines preceding Question 7.17). Thus the minimum number of colors can be easy even when recognizing whether supplied colors have the defining property is hard.

## 2. Strong parity on strongly connected orientations

Represent any color usage parity by its binary vector over the set of used colors. The vector of a concatenated walk is the sum of its constituent vectors in \(\mathbb F_2^k\), where \(k\) is the number of used colors. Every directed walk is an undirected walk of the same parity in the underlying graph.

For the opposite implication, let \(e\) be an arc from \(u\) to \(v\) and let an undirected walk traverse its underlying edge in the reverse direction, from \(v\) to \(u\). Since \(D\) is strongly connected, choose a directed path \(R\) from \(v\) to \(u\). Replace this reverse traversal by the directed walk
\[
                              R\, e\, R .
                                                               \tag{3}
\]
It starts at \(v\) and ends at \(u\), and its parity vector is the vector of the original color of \(e\), because the parity vectors of the two copies of \(R\) cancel. The replacement need not be simple; this is precisely why the argument concerns walks rather than ordinary parity paths. Forward traversals are kept as they are. Replacing every reverse traversal in any undirected walk yields a directed walk between its same ordered endpoints with exactly the same parity vector. In particular, if the undirected walk is open and has zero parity, so does its directed replacement. This proves the coloring-wise equivalence and hence equality of the minima in (1).

For completeness we give the explicit recognition algorithm, using the same standard cycle-space parity framework as [BMW]. For a connected edge-colored graph choose a spanning tree rooted at \(r\). Let \(\lambda(v)\in\mathbb F_2^k\) denote the parity vector of the tree path from \(r\) to \(v\). For every graph edge \(uv\) of color \(c\), form
\[
                       w_{uv}=\lambda(u)+\lambda(v)+e_c,
                                                               \tag{4}
\]
where \(e_c\) is the color's unit vector. The tree edges contribute zero vectors, and the other vectors are those of fundamental cycle walks. Let \(L\) be their linear span. For any walk \(W\) from \(x\) to \(y\), summing (4) along its traversals gives exactly its parity vector plus \(\lambda(x)+\lambda(y)\); the root-tree labels at internal visits cancel. Thus any such parity vector belongs to the coset
\[
                            \lambda(x)+\lambda(y)+L.
\]
Conversely every element of the coset can be realized by a walk \(x\)-to-\(y\): start with their tree path, and prepend a combination of fundamental cycle walks based at \(x\), transporting each to its start and back along the same tree path, whose parity contribution cancels. Therefore an open undirected parity walk exists if and only if two distinct vertices have \(\lambda\)-labels in the same coset of \(L\). Gaussian elimination on the vectors (4) followed by comparison of the reduced coset labels decides this in polynomial time. This is the elementary undirected strong recognition criterion already implicit in [BMW, Theorem 3.13], credited here; combining with (3) yields the directed strong-connected criterion. It also recovers a witness walk if desired via the corresponding span coefficients and then the directed replacements (3), with polynomial length because only a basis-sized number of fundamental cycles is needed.

It is not valid to apply (3) to a general acyclic orientation: return directed paths need not exist.

## 3. Tournament maximum

The underlying graph of every \(n\)-vertex tournament is \(K_n\). Any undirected strong parity coloring of \(K_n\) is a directed strong parity coloring of every orientation, so
\[
                  \widehat p(T)\le \widehat p(K_n).
\]
Bunde, Milans, West and Wu's known complete-graph theorem gives \(\widehat p(K_n)=2^{\lceil\log_2 n\rceil}-1\). Their theorem is fully credited; we do not reassert this undirected result as new. For \(n\ge3\), a strongly connected \(n\)-vertex tournament exists: orient a Hamilton cycle cyclically and all remaining unordered edges arbitrarily (for \(n=3\), the directed triangle). Theorem 1 gives equality for this tournament, and indeed for every strongly connected tournament. For \(n=1\) there are no arcs, so the parameter is zero, while for \(n=2\) the single arc requires one color and with that color no nonempty walk is parity. Both agree with (2).

This solves precisely the strong-parity half of Question 7.17. Simulating reversed arcs by walks cannot give the ordinary directed-path half, because the simulation repeats directed paths and need not yield any simple parity path. We leave that maximum unclaimed.

## 4. Orienting the mirror-chain hardness construction

We recall the specific properties of the immutable parent proof in Section 1. From a positive exact-one-in-three SAT instance, it constructs a chain of variable and clause choice gadgets followed by a mirror copy in the same order, separated by bridge pairs with fresh zone markers. Original variable gadgets have two routes and clause gadgets three routes, with all designated choices oriented from first to last terminal. Each occurrence coordinate lies on one variable choice and its matching clause choice; edge markers synchronize the mirror routes and zone coordinates force path endpoints to be separators. The same-order mirror property then forces every nonempty zero-XOR simple path to traverse the whole chain from the first separator \(s\) to the last separator \(t\), up to reversal. Exactly one such route per satisfying assignment exists. The parent's duplicated-bit replacement converts all vector labels to properly colored edge paths of arbitrarily large even length, with each color appearing exactly twice, and excludes any extra parity path ending in a replacement's interior.

Every edge of every small choice gadget can be oriented forward so that the result is acyclic and every terminal route is directed forward. In the two-choice gadget orient both length-two branches from \(u\) to \(v\). In the three-choice gadget orient \(u\to w\to v\), \(u\to a\), each diamond branch \(a\to c\to b\) and \(a\to d\to b\), then \(b\to v\), using the parent's vertex notation. Orient both zone bridges forward and every replacement path consistently with its core edge. This gives an acyclic orientation of the entire graph: each local gadget has an indicated topological order and the zones concatenate in forward order. Moreover **every vertex and edge** belongs to at least one directed \(s\)-to-\(t\) path, not necessarily a parity path, because each edge of a small gadget lies on some terminal route, every route is directed, and the bridge chain supplies the remaining zones.

The resulting digraph \(D_0\) is in class 1. Every directed parity path is an undirected parity path of the parent construction, and therefore must join \(s,t\) and correspond to one satisfying assignment. Conversely each assignment gives one parent terminal-to-terminal route modulo reversal; precisely its forward orientation from \(s\) to \(t\) is a directed path. Thus the number of directed parity paths as vertex sequences is exactly the number of satisfying assignments, without the factor of two from counting two directions in the undirected graph. This proves the directed existence and exact counting reduction in class 1. Since any walk in a DAG has no repeated vertex (a repetition would supply a directed closed walk containing a directed cycle), this is also exactly the reduction for open directed parity walks in class 1.

## 5. Strong connectivity and tournament completions

### 5.1 A strongly connected sparse orientation

Embed the parent graph as a two-terminal planar series-parallel graph with \(s,t\) on its outer face, as is possible directly by its recursive series-parallel construction. In \(D_0\) add two internally vertex-disjoint directed return paths \(R_1,R_2\) from \(t\) back to \(s\) on that outer face, each of the same even length \(L\ge g\ge3\). Their internal vertices are new, disjoint from \(D_0\), and their arcs in order from \(t\) to \(s\) both have the color word
\[
                            r_1,r_2,\ldots,r_L ,
\]
using \(L\) fresh pairwise distinct colors, each once on each return path. The order is the same in both copies. At the shared endpoints \(t,s\), the two arcs of the new paths incident to each endpoint would have the same color (\(r_1\) or \(r_L\)), so to preserve **proper** arc coloring we use the following two-edge interchange on the second return path: exchange its first two colors, and exchange its last two colors. This keeps all multiplicities two, and makes all its endpoint colors at \(s,t\) distinct from those of the first return path. To avoid overlap of these interchanges take \(L\ge6\) even.

We verify the endpoint exclusion with this precise color permutation. Any simple directed path using arcs of both return paths must use a suffix of one return path, then go from \(s\) through \(D_0\) to \(t\), then use a prefix of the other return path. Indeed there is no way to switch from one return path to the other without reaching \(s\) and subsequently \(t\); traversing \(t\) or \(s\) twice is disallowed. Hence the two used portions must be nonempty proper suffix and nonempty proper prefix (a full first portion would start at \(t\) and repeat \(t\); a full second portion would end at \(s\) and repeat \(s\)). A parity path using any return color must use its other occurrence on the other return path, so it would require equality of these two color sets.

Such equality is impossible. The portions must have equal length \(j\) with \(1\le j<L\), since all colors within a return path are distinct. If \(j=1\), the suffix colors are \(r_L\) or \(r_{L-1}\) while the prefix colors are \(r_1\) or \(r_2\), disjoint for \(L\ge6\). If \(2\le j\le L-2\), both prefix sets of length \(j\) equal \(\{r_1,\ldots,r_j\}\), because the interchanges are internal to the prefix or its complement. Both suffix sets equal \(\{r_{L-j+1},\ldots,r_L\}\), distinct from the prefix because the former contains \(r_L\) and the latter does not. If \(j=L-1\), a prefix omits one of \(r_L,r_{L-1}\), while a suffix omits one of \(r_1,r_2\); these omitted colors are distinct. Again the sets cannot equal. Thus no simple directed parity path can use any return arc. A path using only one return path's arcs is also excluded by the same multiplicity constraint, since every such color's only mate is on the other return path. Conversely all original directed parity paths in \(D_0\) are still present.

Every vertex of \(D_0\) can reach \(t\) and be reached from \(s\), by the property just proved. Either return path then makes all vertices mutually reachable, including the added internal vertices. The underlying graph remains simple and planar. The original terminals had degree one, so their degrees become three; each added internal vertex has degree two, and all other degrees remain at most three. Since every original-edge replacement path of \(D_0\) has even length, its original core vertices \(s,t\) lie on the same side of the bipartition. Both even return paths preserve bipartiteness. Any new cycle uses an entire return path, of length at least \(g\), and all old cycles already meet the prescribed girth bound. Hence no shorter cycle is introduced. As the new underlying graph is a parallel composition of the parent two-terminal series-parallel graph and the two return paths, it is itself series-parallel, of treewidth at most two.

We explicitly retain bounded pathwidth. The parent provides a path decomposition of width at most ten. To handle the added return paths, retain \(s\) in every old bag (increasing its width by at most one), retaining \(t\) in a final old bag at its final zone. Add a final bag \(\{s,t\}\) and then a sequence of bags \(\{s,t,w_i,w_{i+1}\}\) along each return path in turn, where \(t=w_0,w_1,\ldots,w_L=s\) are the vertices of the respective return path, omitting repetitions of vertices in these sets. Every old edge coverage and connected bag-interval property is retained, every new edge is covered, and the occurrence intervals of \(s,t\) stay connected. This gives width at most eleven.

Proper coloring holds by the endpoint interchanges above and the freshness of all return colors, and every used color occurs exactly twice. The directed parity path set in the resulting strongly connected digraph \(D_1\) is exactly that in \(D_0\), with the same endpoints and counts, completing the reduction for class 2. Theorem 1 applies to \(D_1\) for strong recognition; it does not assert that its parity-walk sets coincide with those of \(D_0\), nor does our path-hardness argument use such an assertion.

### 5.2 Transitive tournament

Take any topological ordering of \(D_0\) and add an arc between every unordered nonadjacent pair of vertices, oriented forward in that order. The output is a transitive tournament, and all original arcs retain their directions. Give every added arc its own new color, distinct from every old color and every other added color. This is proper and every color occurs at most twice.

Every simple parity path must avoid all new arcs, because each has a unique color. Conversely all original directed parity paths remain. The path set is exactly the parent set, so the existence and counting reductions hold in class 3. This tournament is acyclic and hence the same holds for open directed parity walks, proving the stated strong-recognition hardness. There is no contradiction with the known easy optimization formula for a transitive tournament: the input coloring here need not be optimal.

### 5.3 Strongly connected tournament

Starting with \(D_1\), complete every unordered pair still lacking an arc by either orientation (arbitrarily and never changing existing arcs). The resulting tournament is strongly connected because it contains the spanning strongly connected subdigraph \(D_1\). Again give each added arc a separate new unique color. All directed simple parity paths avoid those new arcs and remain exactly the old ones, establishing class 4. This coloring has maximum multiplicity two and is proper; without the unique-color convention completeness of the tournament would introduce uncontrolled paths.

For each of these reductions, decision membership in NP and counting membership in #P follow as usual by guessing the directed sequence of vertices of a nonempty simple path in a canonical encoding and verifying directions, adjacency, no repeated vertices, even usage of every color, and, when required, its ordered endpoints. The primary source HMRS positive exact-one-in-three SAT is NP-complete and #P-complete (their Corollary 3.11). The exact path bijections above prove the NP- and #P-hardness, and complementing the decision problems gives the claimed coNP-complete recognition problems. For DAGs the simple-path and open-walk certificates coincide. This proves Theorem 3.

## 6. Prior and precise limits

The actual directed extension and Question 7.17 in [BMW] Section 7 (2006) were inspected directly. The same authors' undirected binary-cycle-space criterion and exact strong parity number of complete graphs are expressly used as prior results. Bradshaw–Norin–West, *Strong parity edge-colorings of graphs*, EJC 134 (2026), 104343, arXiv:2411.11124, solve several other undirected questions, including the complete bipartite Hopf–Stiefel formula and a negative answer for a proposed equality of ordinary and strong parity parameters on bipartite graphs. None of those results is claimed here. The new elementary reverse-arc simulation and its directed tournament consequence concern the explicit directed question; the given-coloring recognition hardness deductions are separate from minimizing colors.

Classical directed **EvenPath** problems (e.g. Lapaugh and Papadimitriou, 1984, and recent planar single-crossing-minor-free work arXiv:2407.00237) test only the total length modulo two, not the entire color parity vector. Directed colored path optimization by the number of distinct colors is also a different criterion. The construction here uses unboundedly many colors with an exact small multiplicity cap on every individual color.

We assert no resolution of the ordinary \(p(T)\) maximum in Question 7.17, no lower bound for an algorithm parameterized only by the total number of colors, and no finite counting interpretation of unrestricted parity walks in cyclic digraphs. Weak connectivity alone does not suffice for the strong orientation equivalence (1).

## Diagnostic

The standalone exact checker `DirectedParityPaths-StrongOrientationTwinReturnsExactDiagnostic-20270102.js` independently orients the parent core/expansion and tests the swapped-end twin-return construction. For five small formulas it exhaustively enumerates all directed simple paths from every possible endpoint, checking proper coloring, exact color multiplicity two, strong reachability, and the satisfying-assignment cardinality and terminal endpoints of parity paths. It checks all proper suffix/prefix lengths for even return lengths from six to one hundred; it also compares full binary parity reachability state sets in random small strongly connected orientations and their underlying graphs. Exact replay PASS: 7,293,443 DAG and 101,783,651 strongly connected directed DFS states, 4,992 return suffix/prefix tests, and 1,000 source-state parity reachability comparisons. This is a finite diagnostic, not the general proof.

## References

[BMW] D. P. Bunde, K. Milans, D. B. West, H. Wu, *Parity Edge-Coloring of Graphs*, arXiv:math/0602341v1 (2006), especially Section 7 Questions 7.8 and 7.17 and the paragraph on the directed variant. https://arxiv.org/html/math/0602341v1 . The authors' subsequent papers *Parity and Strong Parity Edge-Coloring of Graphs* and *Optimal Strong Parity Edge-Coloring of Complete Graphs* are explicitly antecedent; https://faculty.knox.edu/dbunde/pubs/parityedge.html and https://faculty.knox.edu/dbunde/pubs/parityedge-Kn.html .

[BNW] P. Bradshaw, S. Norin and D. B. West, *Strong parity edge-colorings of graphs*, European Journal of Combinatorics 134 (2026), 104343, https://doi.org/10.1016/j.ejc.2026.104343 ; https://arxiv.org/abs/2411.11124 .

[HMRS] H. B. Hunt III, M. V. Marathe, V. Radhakrishnan, R. E. Stearns, *The Complexity of Planar Counting Problems*, SIAM J. Comput. 27 (1998), 1142–1167, Definition 2.9, Corollary 3.11. DOI https://doi.org/10.1137/S0097539793304601 ; actual full text https://rangevoting.org/HuntMRS98.pdf.

Scoped direct current queries of directed parity edge-color path/walk recognition, tournament strong parity, and strongly connected orientation parity located BMW's actual source, recent undirected strong parity work, and distinct parity-of-length/individual-arc-label problems. The fresh normalized unordered WRS title index (14,045 records) produced no exact directed-parity edge-path/color match; AIRR title+abstract catalogue (5,391 records) gave 18 incidental matches, none on every-color-even directed path recognition. This is scoped prior screening, not exhaustive worldwide priority.
