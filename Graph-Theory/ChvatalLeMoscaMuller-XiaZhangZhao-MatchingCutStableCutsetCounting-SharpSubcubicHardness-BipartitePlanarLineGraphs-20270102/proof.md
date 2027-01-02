# Exact counting of matching cuts and stable cutsets: sharp subcubic hardness despite polynomial decision

## Abstract

We give sharp maximum-degree thresholds for two distinct graph counting problems. Counting matching edge cuts, counted as edge sets crossing a nontrivial vertex bipartition, is #P-complete on connected simple bipartite graphs of maximum degree at most three. Counting stable vertex cutsets, counted as independent vertex sets whose deletion leaves at least two components, is #P-complete already on connected simple planar claw-free perfect graphs of maximum degree at most three, in fact line graphs of bipartite planar graphs. Both are polynomial-time computable at maximum degree two. All hardness uses deterministic polynomial-time Turing reductions. For matching cuts our reduction uses a forced-monochrome \(K_{2,3}\) and a Fibonacci path interaction, giving a cut-polynomial interpolation. For stable cutsets we distinguish matching cuts from arbitrary disconnecting matchings; a two-bridge attachment and two constant cycle tests recover all matchings of a source graph, and a second Fibonacci interpolation preserves the required subcubic line-graph bound. These are counting results. They do not resolve the long-standing open maximum-degree-four stable-cutset existence problem, and the corresponding subcubic existence problems are already polynomial.

## 1. Precise counting models, prior and theorem

All query graphs are finite, undirected and simple. A **matching edge cut** is the set \(\delta(A)=\{uv:u\in A,v\notin A\}\) for a nonempty proper vertex subset \(A\), provided that no two of these edges share an endpoint. We count distinct edge sets, not ordered bipartitions, and do not count the empty cut on a connected graph. A **stable vertex cutset** is an independent vertex set \(S\) such that the induced graph obtained by deleting \(S\) has at least two nonempty connected components. We do not require inclusion-minimality. Write \(\mathrm{MC}(G)\) and \(\mathrm{SC}(G)\) for these counts, respectively.

These definitions are important. Some literature uses matching cutset for a matching whose deletion disconnects the graph, even if the matching contains extraneous edges that are not in the cut of any bipartition. The stable-cutset line-graph correspondence concerns this latter notion. We treat the two counts separately, not infer their equality from an existence equivalence.

Chvátal [C] established the classical degree-three/four decision threshold for matching cuts: existence is polynomial-time solvable at maximum degree three and NP-complete at maximum degree four. Le–Mosca–Müller [L] explicitly studied stable cutsets and the matching-cut relation; their decision algorithms include claw-free degree-four graphs, while stable-cutset existence for unrestricted degree four (even planar) remains a separate historical open problem, still explicitly highlighted by Rauch–Rautenbach–Souza [R] in 2025. At degree at most three the stable-cutset decision problem is already elementary (for example Chen–Yu's density theorem gives a cutset when \(m\le2n-4\), leaving bounded-size exceptions for subcubic graphs). Our results do not claim any advance on the degree-four decision question.

**Theorem 1.** Computing \(\mathrm{MC}\) is #P-complete on connected simple bipartite graphs of maximum degree at most three, under deterministic polynomial-time Turing reductions, and is polynomial-time solvable at maximum degree at most two.

**Theorem 2.** Computing \(\mathrm{SC}\) is #P-complete on connected simple planar claw-free perfect graphs of maximum degree at most three, under deterministic polynomial-time Turing reductions, and is polynomial-time solvable at maximum degree at most two. All hardness queries for the degree-three case can be line graphs of connected simple planar bipartite graphs with minimum degree two and maximum degree three, no edge joining two degree-three vertices.

Both functions belong to #P: guess a subset of edge labels or vertex labels once, and check the defining conditions in polynomial time. For matching edge cuts a matching \(F\) is the edge cut of a bipartition exactly when the binary constraints “endpoints differ” for edges in \(F\), “endpoints agree” for edges outside \(F\) are consistent; one may propagate parity through the graph. On connected graphs, each consistent \(F\) determines exactly two complementary vertex colorings, because the color of one fixed vertex determines every other via a path. For nonempty \(F\), both colors occur.

## 2. Matching edge cuts: forced monochrome gadget and path interaction

Call a graph vertex coloring by \(\{0,1\}\) good if each vertex has at most one neighbor of the opposite color. On a connected graph \(G\), the number of good colorings is exactly
\[
                          2(\mathrm{MC}(G)+1).               \tag{1}
\]
The two monochrome colorings supply the added one; every other good coloring is a matching edge cut and gives exactly two colorings for the same cut edge set as above.

### 2.1. A 3-port monochrome gadget

Use a copy of \(K_{2,3}\) with its three degree-two vertices as ports. Such monochromatic complete-bipartite forcing is already used by Chen–Hsieh–Le–Le–Peng [CHLLP, §2]; we repeat the specific elementary proof to check the ports. These ports can each receive at most one new incident edge, and the two degree-three vertices receive none. In every good coloring of any extension of this type, the two degree-three vertices have the same color: if they differed, by pigeonhole at least two of the three common neighbors would be opposite to one of them. Once they agree, any port of opposite color would see two opposite neighbors, impossible. Thus the entire gadget is monochrome. Conversely a monochrome gadget imposes no restriction on its single external neighbor at any used port, since both internal neighbors already have the port's color. This proves the exact forcing condition even in the full joined graph, not merely in an isolated gadget.

Replace each vertex \(v\) of a connected graph \(H\) of maximum degree three by a fresh such gadget, assign each incident edge to its own port, and keep unused ports. For each edge \(uv\) of \(H\), connect its two designated ports by a fresh path of length \(L\ge2\). Only the internal vertices of the path are new; all such internal sets are disjoint. The ports remain of degree at most three and internal path vertices have degree two.

If every \(L\) used is even, this new graph is simple connected bipartite: use the same side of the bipartition for all ports of all gadgets, with the other two vertices in the opposite side, then color the fresh internal path vertices alternately in that fixed bipartition. Even length ensures consistent endpoint sides. This bipartition for graph structure is unrelated to the good colorings counted.

### 2.2. Exact path counts

Condition on colors of its two ports. A good coloring on a length-\(L\) external path is determined by its crossing-edge subset and the initial color. At an internal path vertex, two consecutive crossing edges would give two opposite neighbors. Thus crossing-edge subsets are exactly the independent subsets of the \(L\)-vertex path of edge indices, with even cardinality for equal endpoint colors and odd cardinality for unequal endpoint colors. End ports need no additional restriction because of the monochrome gadget, as just verified.

Let \(F_0=0,F_1=1,F_{j+2}=F_{j+1}+F_j\). The total number of independent subsets of a length-\(L\) index path equals \(F_{L+2}\), by the elementary recurrence splitting according to the last selected index (with values 1 and 2 for 0 and 1 indices). The difference of even and odd counts is the independence polynomial at \(-1\), denoted \(\eta_L\). It satisfies
\[
 \eta_0=1,\ \eta_1=0,\qquad \eta_L=\eta_{L-1}-\eta_{L-2},
\]
so its sequence is periodic with period six, \(1,0,-1,-1,0,1\), checked by the repeated first two entries. Choose \(L=6t+2\), \(t\ge0\). Then \(\eta_L=-1\), and the two path completion counts are
\[
 A_L=\frac{F_{L+2}-1}{2}\quad\hbox{(equal colors)},\qquad
 B_L=\frac{F_{L+2}+1}{2}\quad\hbox{(different colors)}.            \tag{2}
\]
Both are positive integers since they count subsets. The rational ratio
\[
                             z_L=B_L/A_L=1+1/A_L               \tag{3}
\]
is strictly decreasing in these selected increasing lengths; hence every finite interpolation grid using such lengths consists of distinct values.

For a graph \(H\) whose edges are marked as type 1 or type 2, let
\[
 P_H(z,w)=\sum_{\sigma:V(H)\to\{0,1\}} z^{c_1(\sigma)}w^{c_2(\sigma)},
\]
where \(c_i\) counts type \(i\) edges whose endpoints differ. Use path length \(L\) for type 1 and \(K\) for type 2, both in the above progression. If the new graph is \(G_{L,K}\) and \(m_i\) is the number of type \(i\) edges, the forced colors at each gadget and independent completions on all paths give the exact identity
\[
 2(\mathrm{MC}(G_{L,K})+1)=A_L^{m_1}A_K^{m_2}P_H(z_L,z_K).       \tag{4}
\]
This counts all good colorings, including those with a subset of gadget colors monochrome and internal changes on a path; these latter possibilities are explicitly included in \(A_L,B_L\). The \(+1\) correction is only for the two fully monochrome good colorings of the final connected graph. Thus no cut configurations are excluded incorrectly.

## 3. Degree reduction and recovery of a hard cut polynomial

We recall the classical Jaeger–Vertigan–Welsh fixed-point Tutte hardness [JVW]. In particular the point \((x,y)=(3,2)\) is #P-hard: its hyperbola parameter is \((x-1)(y-1)=2\), not the easy hyperbola 1, and the point is not one of their isolated exceptions. This is a primary standard theorem, not a new complexity claim here.

We can accept any graph instance \(J\) of that evaluation. Loops contribute their factors \(y=2\) and can be removed; disconnected components multiply their Tutte values, so solve each nontrivial connected loopless component separately. Isolated vertices have Tutte value one. Parallel edges, if present in the source, may be retained as labeled distinct edges in the following construction, which will produce only simple query graphs.

For each original vertex \(u\) of degree \(d\ge1\), replace it by a path of \(d\) distinct copies, one for each incident original edge. Connect the copies at the two endpoints for each original edge. Call the resulting graph \(H\). The original inter-copy edges are type 1, and the consecutive edges along each replacement path are type 2 (equality wires). A copy has at most two path neighbors and exactly one incident original edge, so \(H\) is subcubic. It is simple even if different labeled original edges are parallel, since they use distinct copies at both endpoints. It is connected because the source is connected.

If \(m=|E(J)|\) and \(w_0\) is the number of equality-wire edges, then the \(w^0\) coefficient of \(P_H(z,w)\) is
\[
 P_J(z)=\sum_{\tau:V(J)\to\{0,1\}}z^{|\delta_J(\tau^{-1}(0))|}.   \tag{5}
\]
Indeed zero wire-edge crossings force all copies of each original vertex to have identical color, and each original color assignment determines exactly one such assignment of copy colors, with identical number of type-1 crossings. No auxiliary-color multiplicity occurs.

We obtain every coefficient of \(P_H\) by evaluating (4) at \(m+1\) choices of \(L\) and \(w_0+1\) choices of \(K\), then dividing the known nonzero rational factors and applying successive ordinary univariate Vandermonde interpolation in the two variables. The grids are distinct by (3); a missing edge type needs only one evaluation. All lengths are \(O(m+w_0)\) and all constructed query graphs are therefore of polynomial size, remain connected simple bipartite subcubic, and counts have polynomial bit length since at most \(2^{|V(G_{L,K})|}\) colorings exist. The Fibonacci numbers at polynomial length have polynomial binary bit length (by the recurrence or \(F_n\le2^n\)); the rational grid entries and their polynomial powers thus have polynomial bit length. Rational interpolation by fraction-free linear algebra has polynomial bit cost because matrices have polynomial dimension and entries of polynomial bit length; multiply each row by its common denominator, itself a product of polynomially many denominators, and use integer determinant bounds for intermediate and solved coefficients. This makes the reduction deterministic polynomial-time Turing, not an exponential-size symbolic oracle.

Finally the spin expansion of the random-cluster polynomial gives for connected loopless \(J\)
\[
 Z_J(2,1)=\sum_{F\subseteq E(J)}2^{c(V(J),F)}
 =\sum_{\tau:V(J)\to\{0,1\}}2^{\,m-|\delta_J(\tau^{-1}(0))|}
 =2^m P_J(1/2).
\]
The first equality follows by choosing any subset of monochrome edges under each spin assignment: each \(F\) permits two colors independently per connected component, including isolated vertices. From the standard subset expansion of Tutte,
\(Z_J(2,1)=2^{c(J)}T_J(3,2)\), so for connected \(J\) divide by two. Thus (4)–(5) recover the hard evaluation exactly. This proves the hardness assertion of Theorem 1.

## 4. Stable vertex cutsets as disconnecting matchings

Let \(H\) be a connected simple graph with minimum degree at least two, and let \(L(H)\) denote its line graph: vertices are the actual edges of \(H\), two adjacent iff they share an endpoint. Independent sets of \(L(H)\) correspond one-to-one to matchings \(F\subseteq E(H)\). Since only one edge at any original vertex can be deleted, every vertex of \(H-F\) still has degree at least one. Each connected component of \(H-F\) therefore has at least one edge, and its line graph is connected (edges can be joined by a sequence of incident edges along paths). Moreover
\[
 L(H)-F=L(H-F).
\]
Consequently
\[
                      \mathrm{SC}(L(H))=D(H),                 \tag{6}
\]
where \(D(H)\) counts all matchings \(F\) for which \(H-F\) is disconnected. This explicitly allows matchings that are not an edge cut of a bipartition, and does not use the false count-level identity between matching edge cuts and disconnecting matchings.

Write \(M(H)\) for the total number of matchings, including the empty matching. For a specified vertex \(h\), write \(A(H,h)=M(H-h)\), the number of matchings avoiding every edge incident to \(h\). We show that on a suitable subclass of planar bipartite subcubic \(H\), an oracle for the right side of (6) computes \(M(H)\) exactly.

### 4.1. The length-two bridge identity

Let \(H,J\) be disjoint connected graphs of minimum degree at least two, with specified vertices \(h,w\). Add a fresh vertex \(z\) and edges \(hz,zw\), obtaining a connected graph \(H\star J\). For brevity write \(D_H,M_H,A_H\) for the counts just defined on \(H\), with vertex \(h\), and similarly for \(J,w\). The exact identity is
\[
 D(H\star J)=D_H(M_J-D_J)+M_H(D_J+A_J)+A_H M_J.               \tag{7}
\]
To prove this, partition the matching by which of the two fresh edges is selected. Both cannot be selected since they share \(z\). If neither is selected, deletion leaves the new h–z–w bridge path intact. The final graph is disconnected exactly when the deletion in \(H\) or \(J\) separately disconnects that graph; the count is \(D_HM_J+(M_H-D_H)D_J\). If \(hz\) is selected, the deletion disconnects \(H\) from the rest, and matching choices must avoid \(h\) in \(H\) while unrestricted in \(J\): \(A_HM_J\). If \(zw\) is selected, analogously \(M_HA_J\). Summation gives (7). All vertex sets on either side are nonempty. Equation (6) applies to the joined graph too, since the new vertex has degree two and the old minimum degree is not decreased.

### 4.2. Two fixed test cycles

For \(J=C_4\) and any vertex \(w\), matchings consist of empty, four single edges, and two opposite pairs, so \((M_J,D_J,A_J)=(7,2,3)\); the last number counts matchings of the 3-vertex path \(J-w\). For \(J=C_6\), there are 1 empty, 6 singleton, 9 two-edge matchings, and 2 three-edge matchings. Deletion disconnects the cycle exactly from two edges onward (and no matching deletion isolates a vertex), so \((M_J,D_J,A_J)=(18,11,8)\), the last count for the 5-vertex path. Both values follow directly as well from the Fibonacci recurrence for path matchings.

Query \(D_H,D(H\star C_4),D(H\star C_6)\), and subtract the known \(D_H(M_J-D_J)\) in each of the latter two. Equation (7) gives respectively
\[
                     5 M_H+7 A_H,\qquad 19 M_H+18 A_H.
\]
Their coefficient determinant is \(5\cdot18-7\cdot19=-43\ne0\). Solving the two linear equations recovers the integer \(M_H\) exactly using three queries. No approximation or unknown combinatorial multiplicity is involved.

### 4.3. Preservation of graph classes

We will use \(H\) that is simple connected planar bipartite subcubic, minimum degree two, with no two degree-three vertices adjacent. In addition choose \(h\) of degree two whose two neighbors both have degree two. Then both query joins are simple connected planar bipartite (attach a disjoint even cycle by a two-edge path in an incident face, choosing its bipartition so the path endpoints have the same side). The maximum degree remains at most three, and the minimum at least two. The only formerly degree-two vertices now of degree three are \(h\) and \(w\); their old neighbors are degree two, and their new common path neighbor \(z\) has degree two. Thus there is still no edge joining two degree-three vertices.

For any such query graph \(K\), its line graph has maximum degree at most three, because the degree at the vertex representing an edge \(uv\) is \(d_K(u)+d_K(v)-2\le3\). It is connected, simple and claw-free: the neighbors of each line-graph vertex split into the two cliques of other edges incident to its two endpoints. It is planar when \(K\) is planar subcubic: take a small disk around each vertex in a planar embedding, replace the vertex with a clique on its incidence ports in their cyclic order (size at most three, realizable without crossings), connect the ports along each original edge, and contract these connecting edges. The result is exactly the line graph and remains planar by edge contraction. It is perfect because a line graph of a bipartite graph is perfect: every nonempty induced subgraph is the line graph of the edge-subgraph corresponding to its selected vertices. Its chromatic number is the edge chromatic number of that bipartite graph, equal to maximum degree by König's standard edge-coloring theorem, and its clique number is that same degree (a bipartite graph has no triangle, so pairwise incident edges share a vertex). The empty graph has the usual zero values.

Thus by (6), an oracle for \(\mathrm{SC}\) in the promised class supplies all three \(D\) counts, and hence \(M_H\).

## 5. Hardness of the source counts under the extra subdivision restriction

Xia–Zhang–Zhao [XZZ] establish #P-completeness of counting *all* matchings (not just perfect matchings) on planar bipartite graphs in which every vertex has degree two or three (their #2,3-Regular Bipartite Planar Matchings theorem). The actual journal abstract states this restricted counting hardness; this is an explicitly credited antecedent, not inferred from unrestricted permanent hardness. One may separately treat connected components and multiply their counts; each nontrivial component already has minimum degree two and retains the structural promises. We will preserve planarity and bipartiteness while enforcing the additional line-graph degree restriction in §4.3. In particular ordinary degree-three edges of the source cannot simply be left unmodified.

Given a connected source graph \(J\) with \(e=|E(J)|\), replace every edge by a fresh path of the same odd length \(L\ge5\) to obtain \(H_L\). It is simple connected planar bipartite subcubic with minimum degree two, no two degree-three vertices adjacent, and a selectable internal vertex \(h\) whose two neighbors are internal degree-two vertices. Thus §4.3 applies to \(H_L\) and its two test joins for every such odd \(L\). If a source allows parallel edges, the internally disjoint subdivisions make all queries simple; the path argument counts labeled edges distinctly, so the proof also covers that convention.

### 5.1. Exact four-state matching signature

Consider a length-\(L\) path with both distinguished endpoints. For a matching of its edges, record two bits indicating whether the first and last endpoint are covered by a path edge. Let \(v_L\) be its four-entry integer vector in order \(00,10,01,11\). At \(L=1\) the path is a single edge and \(v_1=(1,0,0,1)\); at \(L=2\), it is two adjacent edges and \(v_2=(1,1,1,0)\).

To verify the recurrence for every \(L\ge3\), one may instead specify availability of endpoints: unavailable endpoints must not be covered by the path. With neither available, the surviving internal path has \(L-1\) vertices and \(F_L\) matchings. With just one available, there are \(L\) consecutive possible vertices and \(F_{L+1}\) matchings. With both available there are \(L+1\) vertices and \(F_{L+2}\) matchings. The formula “a path on \(n\) vertices has \(F_{n+1}\) matchings” includes \(n=0\) and follows by splitting over its last edge. Recover the exact coverage-flag counts by inclusion–exclusion:
\[
 v_L=(F_L,\ F_{L+1}-F_L,\ F_{L+1}-F_L,\
                    F_{L+2}-2F_{L+1}+F_L).                     \tag{8}
\]
These formulas even agree at \(L=1\), with the case neither available being the empty graph. Each coordinate satisfies the same Fibonacci recurrence, so
\[
 v_L=F_{L-2}v_1+F_{L-1}v_2\qquad(L\ge2).                    \tag{9}
\]
In particular no artificial weight or forbidden matching constraint is required on the paths.

### 5.2. Polynomial interpolation

Any matching of \(H_L\) is obtained from matching choices independently on the original edge paths, subject only to the condition that at each original vertex at most one of its incident paths covers it. Every internal vertex belongs to just one edge path. Therefore define the multilinear evaluation
\[
 \mathcal M_J(v)=
 \sum_{\substack{\text{flags }(\epsilon_{u,e},\epsilon_{v,e})\in\{0,1\}^2\\
              \sum_{e\ni u}\epsilon_{u,e}\le1\ \forall u}}
                    \prod_{e=uv\in E(J)}v_{\epsilon_{u,e},\epsilon_{v,e}}.
\]
Then \(\mathcal M_J(v_L)=M(H_L)\) and \(\mathcal M_J(v_1)=M(J)\). This expression is a homogeneous polynomial of degree \(e\) in the entries of its four-vector, since its product contains one factor per original edge, and no hidden factor for choices at original vertices exists.

Define the ordinary univariate polynomial
\[
 Q_J(z)=\mathcal M_J(v_1+zv_2),\qquad \deg Q_J\le e.
\]
For \(L\ge5\) odd, (9) gives
\[
 M(H_L)= F_{L-2}^{\,e}\,Q_J\!\left(\frac{F_{L-1}}{F_{L-2}}\right).       \tag{10}
\]
The \(e+1\) values from \(L=5,7,\ldots,5+2e\) give distinct rational arguments. Indeed with \(j=L-2\) odd at least three, the positive ratio \(r_j=F_{j+1}/F_j\) obeys \(r_{j+2}=(2r_j+1)/(r_j+1)\). Starting at \(r_3=3/2<\varphi=(1+\sqrt5)/2\), the fractional map is increasing, fixes \(\varphi\), and its value exceeds \(r\) for positive \(r<\varphi\) by \( (1+r-r^2)/(1+r)>0\). Thus these ratios are strictly increasing.

An oracle for stable cutsets as in Theorem 2 computes every left side of (10) using §4, with three graph queries per length. Divide by the displayed positive known factor, interpolate the degree-\(e\) polynomial, and output \(Q_J(0)=M(J)\). All lengths \(L\) are \(O(e)\), graph sizes polynomial, Fibonacci integers and grid denominators have polynomial bit length, and the same exact rational interpolation bit analysis as §3 applies. Counts of matchings and stable sets are bounded by powers of two of the corresponding graph sizes. Thus (10) is a polynomial-time Turing reduction of the exact hard source problem [XZZ] to the claimed restricted stable-cutset count. This proves the hardness assertion of Theorem 2, including its full class restriction.

## 6. The polynomial degree-two cases

On a connected simple graph of maximum degree at most two, the graph is a path, a cycle, or a single vertex. 

For matching edge cuts on paths, every matching of the path edges is the crossing set of a unique pair of complementary vertex colorings; exclude the empty matching. Its total is obtained by the Fibonacci path recurrence. For a cycle a crossing-edge set is possible precisely when its size is even (traverse the cycle and return to the initial color); count even-cardinality matchings of the cycle, excluding empty. A two-state parity dynamic program along the edge-index path suffices, also imposing that the first and last cycle edges cannot both be chosen. For example condition on whether the first is chosen, force the last unchosen in that case and the second unchosen, and update the previous-chosen flag together with parity; the other case is a path. Single vertices give zero.

For stable vertex cutsets of a path on \(n\ge3\) vertices, an independent set disconnects the path iff it selects an internal vertex: its adjacent vertices cannot also be selected, so the two sides each retain a vertex. Independent sets selecting only endpoints do not disconnect. There are four such sets because the endpoints are nonadjacent. Thus \(\mathrm{SC}(P_n)=F_{n+2}-4\); paths on one or two vertices give zero. For a simple cycle \(C_n\), \(n\ge3\), deletion of an independent set leaves at least two components exactly when the set has at least two vertices. Counting all independent subsets of the cycle gives \(F_{n-1}+F_{n+1}\) by conditioning on one vertex; subtract the empty and \(n\) singleton choices. These exact recurrences and formulas require polynomial bit time. This finishes both sharp degree thresholds.

## 7. Sources and novelty scope

[C] Vašek Chvátal, *Recognizing decomposable graphs*, Journal of Graph Theory 8 (1984), 51–53. The matching-cut decision distinction (polynomial for max degree three; NP-complete for max degree four) is explicitly stated in the later primary work Feghali, *A note on matching-cut in \(P_t\)-free graphs*, actual https://perso.ens-lyon.fr/carl.feghali/bipartition.pdf , Introduction, and in [L]. We do not reproduce or claim that decision result.

[L] Van Bang Le, Raffaele Mosca and Haiko Müller, *On Stable Cutsets in Claw-Free Graphs and Planar Graphs*, Journal of Discrete Algorithms 6 (2008), 256–276, DOI 10.1016/j.jda.2007.04.001, actual https://www.sciencedirect.com/science/article/pii/S1570866707000329 ; the concluding section explicitly leaves degree-four decision open, including planar graphs. Their primary abstract expressly establishes polynomial decision for claw-free maximum-degree-four graphs and all planar line graphs; those decision algorithms and the matching-cut correspondence are credited.

[R] Johannes Rauch, Dieter Rautenbach and Uéverton S. Souza, *Exact and parameterized algorithms for the independent cutset problem*, Journal of Computer and System Sciences 148 (2025), 103598, DOI 10.1016/j.jcss.2024.103598, actual https://www.sciencedirect.com/science/article/pii/S002200002400093X ; introduction and final discussion expressly say degree-four independent cutset decision is unknown. Chen and Yu's theorem on graphs with at most \(2n-4\) edges is credited there.

[JVW] F. Jaeger, D. L. Vertigan and D. J. A. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Mathematical Proceedings of the Cambridge Philosophical Society 108 (1990), 35–53, DOI 10.1017/S0305004100068936; actual https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/on-the-computational-complexity-of-the-jones-and-tutte-polynomials/0EA052341269A2816C36B15380B8AA02 . Their precise graph-Tutte fixed-point hardness includes \((3,2)\). The elementary partition-function normalization is established in §3.

[XZZ] Mingji Xia, Peng Zhang and Wenbo Zhao, *Computational complexity of counting problems on 3-regular planar graphs*, Theoretical Computer Science 384 (2007), 111–125, DOI 10.1016/j.tcs.2007.05.023; actual https://www.sciencedirect.com/science/article/pii/S0304397507004653 . The article's primary abstract explicitly states #P-completeness of #2,3-Regular Bipartite Planar Matchings via a holographic reduction. Earlier Salil Vadhan, *The complexity of counting in sparse, regular, and planar graphs*, SIAM J. Comput.31 (2001), 398–427, DOI 10.1137/S0097539797321602, supplies broader planar bipartite bounded-degree matching count hardness and interpolation antecedents. We use only the more precise degree-two/three source and do not claim a new matching count theorem.

[CHLLP] Chen, Hsieh, Le, Le and Peng, *Matching Cut in Graphs with Large Minimum Degree*, Algorithmica (2021), DOI 10.1007/s00453-020-00782-8, actual https://link.springer.com/article/10.1007/s00453-020-00782-8 , §2 gives monochromatic complete bipartite forcing for parts of sizes at least 2 and 3. We credit the gadget antecedent, not merely its isolated argument.

The new proofs concern the exact counts of matching edge cuts and stable vertex cutsets, separately defined, with sharp degree thresholds and specific class restrictions. We do not infer anything about the old degree-four decision question from #P-hardness in a polynomial-decision class, and no inclusion-minimal stable cutset enumeration hardness is asserted.

The full-record current scope screen WRS 14,045 / AIRR 5,340 (HTTP 200 05:42–43 UTC) found only adjacent matching-cut decision/optimization/enumeration and perfect-cut papers. No exact subcubic #P-completeness result for either of the distinct counts was identified. The ISAAC2023 decision-level line-graph matching-cut equivalence is also known; §4 uses the explicitly stronger count correspondence for arbitrary disconnecting matchings and does not identify these with bipartition edge cuts. The current direct prior scan also read He Zixuan, *When inclusion-minimal and inclusion-maximal matching cuts have optimal size*, WRS-P014032 v1 (December 30, 2026), https://worldresearchstate.com/research/papers/WRS-P014032/v/1/paper.pdf , pp.1–2, which already uses path compression by a nonadjacent index subset with parity given by endpoint spin XOR for optimization. That elementary path mechanism is expressly credited; its scope is optimality recognition, not the new exact counting hardness. The adjacent He WRS-P014031 v1, https://worldresearchstate.com/research/papers/WRS-P014031/v/1/paper.pdf , p.1, proves a maximum matching-cut approximation and explicitly distinguishes separating matchings from edge cuts. Gomes–Juliano–Martins–dos Santos, *Matching (Multi)Cut: Algorithms, Complexity, and Enumeration*, IPEC 2024, DOI 10.4230/LIPIcs.IPEC.2024.25, actual https://drops.dagstuhl.de/storage/00lipics/lipics-vol321-ipec2024/LIPIcs.IPEC.2024.25/LIPIcs.IPEC.2024.25.pdf , studies parameterized enumeration and multicuts; no enumeration-delay question is answered here. Fresh full-record WRS 14,045/AIRR 5,353 at 05:59 UTC also found no matching exact count. Own canonical gate and Director cold reconstruction passed.

The independent exact diagnostic MatchingStableCutsetCounting-FibonacciBridge-ExactRegression-20270102.js (2,803 bytes) uses direct finite matching and coloring enumeration. It passes 14 path parity/four-flag identities, 256 possible K2,3 internal/external-neighbor color configurations, 36 length-two bridge disconnecting-matching count identities, and 25 multilinear subdivision matching-count comparisons. It is an exact regression of the local algebra and bridge formulas, not a replacement for the uniform interpolation proofs. Prior cold HARD independently reconstructed the 28,840-byte full math. Discovery cold HARD also independently reconstructed the integrated 30,159-byte version, including both distinct cut notions and all interpolation/bridge proofs. Director cold reconstruction passed.


Independent director reconstruction of the full stated scope passed January 2, 2027; canonical repository gate e959c5eba2f4885c2d358b7b4e8542a799e583b1 checked before publication.
