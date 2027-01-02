# A parity-complexity separation for strongly balanced spanning trees: one determinant with a specified side, ⊕P-completeness without it

Blake Stone, January 2, 2027.

## Abstract

We study the parity of the count of strongly balanced spanning trees as introduced by Bérczi, Király, Kobayashi, Yamaguchi and Yokoi. A balanced bipartite graph admits two possible choices of the color class whose tree-degrees are two except for a unique leaf. We prove an exact characteristic-two determinant formula for the weighted tree enumerator when the constrained color class is specified, and hence a deterministic polynomial-time parity algorithm. However, parity of the number of distinct tree edge-sets satisfying either color-class condition is ⊕P-complete under polynomial-time many-one reductions, even on balanced connected simple planar bipartite graphs of maximum degree three. The distinction comes from the overlap: trees satisfying both conditions are precisely Hamiltonian spanning paths. We use an odd-degree obstruction to force both specified-side parities to vanish, so the unlabelled parity equals the Hamilton-path parity without an oracle postprocessing correction.

The earlier companion exact integer counting result and reported matroid-intersection FPRAS are credited separately. This is an additional modular separation, not a new exact integer counting or approximation claim.

## 1. Definitions and theorem

A strongly balanced spanning tree of a graph is a spanning tree T whose bipartition includes a side with precisely one vertex of tree-degree one and all other vertices of tree-degree two. In a connected bipartite graph B on two nonempty sides L and R, the bipartition of a spanning tree agrees with that of B up to interchange. The degree sum on a constrained side S would be \(2|S|-1=|V(B)|-1\); thus only balanced bipartite graphs can have such trees. We take \(|L|=|R|=n\ge1\). Disconnected or unbalanced bipartite inputs have count zero.

For a fixed side \(L\), let \(\mathcal F_L(B)\) consist of the spanning trees having exactly one degree-one vertex on L and all remaining L vertices of degree two. Define \(\mathcal F_R\) symmetrically. The unlabelled count in [B] and the companion integer paper is
\[
                 S(B)=|\mathcal F_L(B)\cup\mathcal F_R(B)| .
\tag{1}
\]
It does not count a tree twice if both sides satisfy the requirement.

**Theorem 1.** 
1. Over any field \(\mathbb K\) of characteristic two, the weighted generating polynomial of \(\mathcal F_L(B)\) at arbitrary edge weights in \(\mathbb K\) equals a single explicit \(n\times n\) determinant. Consequently the ordinary specified-side parity is computable in deterministic polynomial time, and is zero whenever that side contains at least two vertices of odd graph-degree.
2. The decision problem \(S(B)\equiv 1\pmod 2\) is ⊕P-complete under deterministic polynomial-time many-one reductions even for balanced connected simple planar bipartite graphs of maximum degree at most three. It is polynomial-time solvable for maximum degree at most two.

The two assertions are not contradictory: the unlabelled union can have a computationally hard overlap even when the parities of each of its members' families are tractable.

## 2. The determinant formula for one specified side

Index the columns by \(x\in L\). Give each edge \(xy\), \(y\in R\), weight \(w_{xy}\in\mathbb K\), and put \(w_{xy}=0\) for a nonedge. Set
\[
 \sigma_x=\sum_{y\in R}w_{xy},\qquad
 c_x=\sum_{y<z}w_{xy}w_{xz}(e_y+e_z)
     =\sum_{y\in R}w_{xy}(\sigma_x-w_{xy})e_y\ \in\mathbb K^{R},
\tag{2}
\]
where \(y<z\) refers to any fixed ordering of R and \(e_y\) are the standard basis vectors. The last equality simply collects the coefficient of each \(e_y\), once for every distinct other neighbor. Its minus sign may of course be written as plus in characteristic two.

Choose an arbitrary reference vertex \(r\in R\) and let \(\overline c_x\) be \(c_x\) with the r-coordinate omitted. Form the matrix
\[
                 D_L(B,w)=
              \begin{pmatrix}
                      (\overline c_x)_{x\in L}\\
                      (\sigma_x)_{x\in L}
              \end{pmatrix}
                 \in\mathbb K^{n\times n}.
\tag{3}
\]
For n=1 its top part has no rows. We claim
\[
             \sum_{T\in\mathcal F_L(B)}\prod_{e\in T}w_e
                       =\det D_L(B,w).
\tag{4}
\]

Fix the unique L-side leaf \(s\). There is exactly one selected edge incident to s, with arbitrary neighbor \(y\); its choice contributes \(\sigma_s\) upon summing weights. Delete s and its tree edge from any such tree. Each of the remaining L vertices x has tree-degree exactly two, joining two distinct R neighbors y,z. Suppress that vertex to an edge \(yz\) labeled by x. This yields a spanning tree on R in the multigraph whose potential edges of color x are all unordered pairs of distinct R neighbors of x. Edges with identical endpoints from different x's remain distinct: if chosen together they form a 2-cycle and are disallowed in a tree. The resulting spanning tree uses exactly one edge of each x-color, for \(x\ne s\). Conversely any such colored spanning tree on R expands uniquely to a tree on \(R\cup(L\setminus\{s\})\) by subdividing each colored edge by its own vertex x, and adding the chosen leaf s-edge gives a unique T with prescribed s. The product of the two incident selected edge weights at x is precisely \(w_{xy}w_{xz}\). This gives a weight-preserving bijection for each fixed s, including n=1 where the reduced tree is the empty tree on one vertex.

For a choice of one edge from every one of the \(n-1\) colors, form the square matrix whose columns are the reduced unoriented incidence vectors \(e_y+e_z\), with the r-coordinate omitted. Over characteristic two these are also signed incidence columns. Its determinant equals one if the chosen multigraph edges form a spanning tree and zero otherwise. Indeed, for a tree delete nonreference leaves inductively to get determinant \(\pm 1=1\) in characteristic two. If the edges do not form a spanning tree, their number is n−1; disconnectedness gives a nontrivial row dependency (the component indicator of a component not containing r), and a cycle also supplies a column dependency, including a pair of parallel edges. Thus the indicator claim holds directly. The empty determinant for n=1 equals one.

Multiply this determinant by the product of the color-pair weights. Sum over all possible pair choices, with the ordering of columns fixed by their x-labels. Multilinearity independently in every column turns this sum into \(\det(\overline c_x)_{x\ne s}\) by (2). Therefore the weighted sum of the T with unique leaf s is
\[
             \sigma_s\,\det(\overline c_x)_{x\ne s}.
\tag{5}
\]
The classes for different leaves s are disjoint. Summing (5) over s gives exactly the Laplace expansion of (3) in its last row, because every cofactor sign is one in characteristic two. This proves (4).

In particular take \(\mathbb K=\mathbb F_2\) and each existing edge of weight one. If \(d_x=\deg_B(x)\), then
\[
 \sigma_x=d_x\bmod2,\qquad
 c_x=(d_x-1)\sum_{y\in N(x)}e_y\quad\text{in }\mathbb F_2^{R}.
\tag{6}
\]
Thus any vertex of odd graph-degree on L gives the same last-unit column of (3): its top entries are all zero and its bottom entry one. If L contains at least two such vertices, the determinant is zero. The formula for R is symmetric. All matrices can be formed and evaluated by ordinary binary Gaussian elimination in polynomial time (e.g. \(O(n^3+|E|)\) elementary field operations after the binary adjacency matrix is formed). We claim no corresponding determinant identity over characteristic other than two, where the signs of the reduced incidence minors need not all agree.

## 3. The overlap is Hamiltonian paths

For any balanced connected bipartite graph B of order at least two,
\[
              \mathcal F_L(B)\cap\mathcal F_R(B)
                    =\mathcal H_{\rm path}(B),
\tag{7}
\]
where the right side denotes spanning Hamiltonian paths counted as edge-sets. A tree in the intersection has all vertices of degree at most two and exactly two leaves (one on each side), so is a spanning path. Conversely a spanning path on \(2n\) vertices has endpoints in opposite color classes and all internal degrees two; hence it belongs to both families. This includes \(n=1\).

Consequently, over \(\mathbb F_2\),
\[
 S(B)\equiv\det D_L(B,1)+\det D_R(B,1)
                            +|\mathcal H_{\rm path}(B)|\pmod2.
\tag{8}
\]
The positive sign on the third term is the negative sign of ordinary inclusion-exclusion reduced mod two. In particular, if each side has at least two odd-degree vertices, both determinant terms vanish and
\[
                      S(B)\equiv|\mathcal H_{\rm path}(B)|\pmod2.
\tag{9}
\]
We now force precisely this vanishing on a hard source; it is what makes the reduction many-one rather than merely a parity oracle followed by answer negation.

## 4. Exact hardness reduction

Use the MIT Hardness Group [H, Theorem 18] (FUN2024, §4.3) which proves ASP-completeness of ordinary Hamiltonian cycle search on undirected maximum-degree-three grid graphs. Their definition of ASP-completeness in the actual primary abstract and p.2 includes a polynomial-time bijection of solutions from every NP search problem. In particular odd parity of the number of Hamiltonian cycle edge-sets on these graphs is ⊕P-hard under deterministic polynomial-time many-one reductions, by composing a parsimonious reduction from a Boolean satisfying-assignment search problem. The grid graphs are induced finite square-lattice subgraphs and hence simple planar bipartite. The proof below does not even need [H]'s additional forced-edge promise at every vertex, because a finite grid graph has a degree-at-most-two extreme vertex.

Let G be such a source. If it is disconnected, is unbalanced between its two bipartition classes, has fewer than four vertices, or has a vertex of degree less than two, its Hamiltonian cycle count is zero. Map any such instance to the fixed even-parity SBST instance \(C_4\). Now assume G has none of these defects: its degrees are two or three, the sides are equal and it is connected. If either color class has no degree-three vertex, every vertex of that class has degree two, and therefore every edge of G must be in any Hamiltonian cycle (each edge has one endpoint in that class). As G is connected, its Hamiltonian cycle count is exactly one if all vertices have degree two, and zero otherwise. In these polynomial-time recognizable cases output \(K_2\) for count one and \(C_4\) for count zero. These fixed target instances have respectively one strongly balanced spanning tree and four, since every spanning tree of the even cycle C4 is a spanning path. Both graphs obey the asserted target restrictions.

It remains to handle the source instances in which each color class contains at least one degree-three vertex. Since G is a finite square-lattice graph, a vertex minimizing the sum of its two lattice coordinates has at most two neighbors. (Even without supplied coordinates, we can find a degree-two vertex by scanning graph degrees.) With our minimum-degree assumption there is such a vertex u of degree two. Choose either of its incident edges \(e=uv\). Every Hamiltonian cycle of G must contain e, simply because both edges incident to u are compulsory. If e is a bridge, there is no Hamiltonian cycle and again output \(C_4\). Otherwise \(G-e\) is connected.

Build B from \(G-e\) by adding one new leaf at u and a different new leaf at v, with no further edges. Denote the leaves by \(u'\) and \(v'\). This is plainly simple, connected and planar, since one may delete an edge in a planar embedding and attach leaves locally. The two old endpoints retain their original degrees: each loses e and gains a new leaf edge. Other old degrees are unchanged. The new leaves have graph-degree one. Thus the maximum degree is still at most three. Because u,v are opposite bipartition vertices, the two leaves enlarge the two classes by precisely one each, so B is also balanced bipartite. Moreover each class contains at least two distinct odd-graph-degree vertices: one of the retained degree-three old vertices and one of the new leaves. This statement holds even if the old degree-three vertex is v, because its degree was preserved.

Every Hamiltonian cycle of G contains e. Delete e from it and append the two new leaf edges. This yields a Hamiltonian path in B. Conversely any Hamiltonian path in B must have the two graph-degree-one leaves as its endpoints. Delete the two leaf vertices and their edges and restore e. The resulting graph is a Hamiltonian cycle of G, and the operations are inverse on edge-sets. In particular there is no factor of two from path or cycle orientations. Hence
\[
                      |\mathcal H_{\rm path}(B)|
                                =|\mathcal H_{\rm cyc}(G)|.
\tag{10}
\]
Using (9) for this B,
\[
                          S(B)\equiv|\mathcal H_{\rm cyc}(G)|\pmod2.
\tag{11}
\]
All easy branches have exactly this same parity property by construction of the fixed outputs. The transformation is deterministic and polynomial-time (indeed except for the constant easy outputs it adds only two vertices and one net edge). Thus it is a many-one reduction from the ⊕P-hard source decision problem to odd unlabelled SBST count on the asserted restricted class. No graph query, parity postprocessing outside the reduction, edge-weight interpolation, or unverified counting multiplicity is required.

Membership in ⊕P follows by guessing the tree edge-set uniquely through a binary choice per input edge. Verify that it is a spanning tree and that at least one class meets the strongly balanced condition, accepting once if it does. Do not additionally guess a side or a matching certificate. The acceptance parity is exactly (1). This proves the hardness and completeness assertion in Theorem 1.

Finally, any connected simple graph of maximum degree at most two is a path, a cycle, or a single vertex. For positive even order, an ordinary spanning tree of such a graph is always a spanning path and hence satisfies the strongly balanced condition. The path input has one spanning tree, and the cycle on \(2n\) vertices has \(2n\) spanning trees, each obtained by deleting one edge. Odd-order inputs have no strongly balanced spanning tree by the equal-side degree sum. Disconnected inputs contribute zero. Therefore the exact count, and in particular its parity, is polynomial-time computable when the maximum degree is at most two. This makes the maximum-degree threshold three sharp in the stated parity-complexity sense, subject to the usual complexity-class separation.

## 5. Antecedents and scope

[B] Bérczi, Király, Kobayashi, Yamaguchi and Yokoi, *Finding spanning trees with perfect matchings*, Discrete Applied Mathematics 371 (2025), 137–147, DOI 10.1016/j.dam.2025.04.001; actual primary PDF https://real.mtak.hu/236608/1/1-s2.0-S0166218X25001702-main.pdf , §4 Observation 4.1. Their strongly balanced spanning-tree definition and polynomial-time weighted optimization on balanced bipartite graphs are explicitly prior. The latter follows from common bases of a graphic and a truncated partition matroid. Our integer-count companion uses a different hard source (chordal bipartite perfect matchings) and exact interpolation; its theorem does not imply parity hardness under polynomial-time many-one reductions. It also records the direct FPRAS and approximate sampler from the reported general matroid-intersection approximation theorem, which does not decide exact parity.

[H] MIT Hardness Group (Brunner, Chung, Demaine, Diomidova, Hendrickson and Tockman), *ASP-Completeness of Hamiltonicity in Grid Graphs, with Applications to Loop Puzzles*, FUN 2024 paper 30, DOI 10.4230/LIPIcs.FUN.2024.30; actual primary PDF https://erikdemaine.org/papers/GridGraphs_FUN2024/paper.pdf , abstract and p.2 explicitly state ASP and parsimonious counting, Definition 9 defines square-lattice induced grid graphs (PDF p.8), Theorem 18 in §4.3 (PDF p.14) proves the undirected max-degree-three result, indeed with stronger forced-edge promises than used here.

We use only ordinary multilinearity of the incidence determinant, not a novel general rainbow tree determinant identity or any permanent approximation. The original adjacency matrix weights may be arbitrary elements of a characteristic-two field for (4). No exact integer algorithm is concluded from that identity. We do not claim hardness for a specified side, a side-labeled pair count, graphs with all degrees exactly three, or modular counts modulo odd primes. The target planar hard class in Theorem 1 permits leaves and degree-two vertices.

Current prior check: fresh WRS 14,045 and AIRR 5,340 full records at 05:19 UTC found only WRS-P008130, *Strongly balanced spanning tree existence is NP-complete on planar cubic graphs*, a distinct decision result. Targeted exact searches for strongly balanced/rainbow tree parity, modulo-two tree enumerators and the named authors found no matching specified-side versus unlabelled modular split. The Director's own broad current tree gate found no prior strongly balanced parity paper. Independent prior, discovery and Director cold mathematical audits of the full 16,851-byte manuscript were all HARD, checking the weighted characteristic-two incidence determinant, odd-degree column vanishing, exact intersection, forced grid edge and degree-preserving leaf extension, easy output graphs and ASP parsimonious source.

The exact diagnostic StronglyBalancedTreeParity-ExactF4DeterminantAndForcedEdgeRegression-20270102.js (2,423 bytes) independently enumerates spanning-edge subsets, evaluates both specified-side formulas over F4 and F2, checks the binary union/path inclusion-exclusion identity on all 530 Boolean balanced bipartite masks of orders n=1,2,3, and checks 27 actual forced-edge extensions including old graphs with both sides containing degree-three vertices. All PASS; these finite checks supplement rather than replace the proof. The companion integer counting manuscript is archived at 20,408 bytes, with its own exact audit receipts; its immutable canonical publication is at https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/BercziKiralyKobayashi-OkamotoUeharaUno-StronglyBalancedSpanningTreeCounting-ChordalBipartiteDiameterFour-20270102/proof.md . It addresses exact integer counting and derivative approximation, not this modular separation.
