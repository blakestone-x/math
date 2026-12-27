# The sharp planar scramble-number exponent is two thirds: simple planar boundary-port counterexamples to Connor–DiSilvio–Kononova–Morrison–Singal Question 7.7

**Two independent internal mathematical/source audits passed; 2026-12-27.** Root checked the original v4 question and exact December AIRR prior, plus current indexed searches; first priority remains provisional. No priority certificate or external acceptance claimed.

## 1. Problem and precise result

Connor, DiSilvio, Kononova, Morrison and Singal, *On the size and complexity of scrambles*, arXiv:2311.17342v4 (27 November 2026), direct primary PDF https://arxiv.org/pdf/2311.17342, printed page 19, Question 7.7 asks whether every **simple planar** graph on \(n\) vertices has scramble number \(O(\sqrt n)\). The paper notes the elementary failure if parallel edges are allowed, and why subdividing the parallel edges in its path example does not refute the simple-graph question. Rivera Laboy, *The scramble number of outerplanar graphs*, arXiv:2609.03755 (v1 3 September 2026; v2 15 September 2026 retains global planar question), https://arxiv.org/pdf/2609.03755, physical pages 1 and 12, repeats the unrestricted planar problem and proves results for outerplanar/near-outerplanar graphs.

Importantly, Lluis Eriksson's recent December 5 2026 preprint *Treewidth-Packing Bounds, the Hereditary-Separator 1/(2-theta) Law, Universal O(n^(2/3)) Planar Scramble Bounds, and Exact Theta(n^(d/(d+1))) Rigidity for Apex and Minor-Free Graphs*, AIRR exact record ARR-2026-7VSD5G2CSW93E8R4 v1, https://airr.science/papers/ARR-2026-7VSD5G2CSW93E8R4/, already derives the all-simple-planar upper bound \(O(n^{2/3})\) and a matching construction for **1-apex planar** graphs. Its conclusion explicitly leaves the genuinely planar gap open. We credit this upper bound and its row/column egg motif; we establish the missing genuinely planar lower bound by attaching only to accessible boundary ports and amplifying each such connection by internally disjoint two-edge paths. The graphs remain simple and planar, unlike the universal-apex interior-grid attachment of the prior construction.

**Theorem.** For every integer \(r\ge2\) there is a connected simple planar graph \(G_r\) on
\[
 n_r=5r^3-4r^2+1
\]
vertices with
\[
 \boxed{\operatorname{sn}(G_r)\ge r(\lfloor r/2\rfloor+1)\ge r^2/2.}
\]
Therefore the answer to Question 7.7 is negative. Indeed, if \(M(n)\) is the maximum scramble number over all connected simple planar \(n\)-vertex graphs, then
\[
 M(n)=\Theta(n^{2/3}).
\]
The same maximum order holds if restricted to maximal simple planar graphs (and hence 3-connected planar graphs for \(n\ge4\)); the leading constant is not claimed. Since scramble number lower bounds divisorial gonality, the construction also gives simple planar graphs of gonality \(\Omega(n^{2/3})\). It does not address the separate outerplanar gonality question.

The upper exponent is expressly prior Eriksson, not claimed new. Section 5 supplies a short independent planar proof based on recursive separators and the sparsity of the induced component-plus-separator graph, to make the sharp-order statement self-contained modulo the classical planar separator theorem.

## 2. Definitions and graph construction

Work with finite connected simple undirected graphs. The original source, §2.3, printed page 4, defines a scramble \(\mathcal S\) as a nonempty family of nonempty connected subgraphs (eggs). Its hitting number \(h(\mathcal S)\) is the minimum cardinality of a vertex set meeting every egg. An egg-cut is a set of edges whose deletion disconnects the graph into two components each containing an entire egg; the egg-cut number \(e(\mathcal S)\) is the least cardinality of such a cut, with \(+\infty\) if none exists. The scramble order is \(\min(h,e)\), and \(\operatorname{sn}(G)\) is the maximum order of a scramble on \(G\). We use this literal connected-component convention; no replacement by vertex-cut or pairwise-distance separation.

For \(r\ge2\), take \(r\) mutually vertex-disjoint copies \(H_i\) of the usual square grid \(P_r\square P_r\), \(1\le i\le r\). Use coordinates \((a,b)\in[r]^2\), with row \(a\) and column \(b\) having the evident meanings. Let \(B_i\) be the ordinary grid boundary: vertices with \(a=1\) or \(a=r\) or \(b=1\) or \(b=r\). Its size is \(4r-4\), including the case \(r=2\) in which every grid vertex is on the boundary.

Add one common vertex \(z\), the hub. For each boundary vertex \(v\in B_i\) and each \(\ell\in[r]\) add a fresh vertex \(w_{i,v,\ell}\) and the two edges
\[
 v w_{i,v,\ell},\quad w_{i,v,\ell}z .
\]
There are no other non-grid edges. In particular no direct edge \(vz\) is needed and no parallel edge is retained: all the newly introduced path interiors are pairwise distinct. Thus the resulting graph is simple and connected. It has
\[
 1+r\cdot r^2 + r(4r-4)r=5r^3-4r^2+1
\]
vertices.

**Planarity is essential.** Draw each \(H_i\) in a topological closed disk with precisely its boundary cycle on the disk boundary. On the complementary disk on the sphere, place a copy of a hub vertex and draw one arc from it to every boundary vertex, with the arcs internally disjoint; this is just a star with its leaf order given by the boundary cycle. For example use a disk homeomorphism sending the hub to the center and boundary points to distinct prescribed angular directions, and draw the radial arcs. The completed single-grid drawing on the sphere is planar. To glue its hub to the hub of the other copies, use the standard one-vertex sum of planar embeddings: choose a face incident to each hub as its outer face, and place the drawings in wedges or disjoint small closed disks tangent at the common hub, with all incident half-edges of a given piece consecutive in the cyclic rotation there. This gives a planar embedding of all grids plus the one common hub and one edge from every port to it. Finally replace each such edge by \(r\) parallel arcs in a narrow strip about that edge (pairwise disjoint strips away from small endpoint disks, and consecutive incident arcs in the endpoint sectors). Insert a distinct subdivision vertex on every new arc and remove the original edge. These replacements preserve planarity and give exactly the specified simple graph \(G_r\). Equivalently, planar edge duplication followed by one subdivision of every duplicate is a standard planar operation. No adjacency from the hub to a grid interior vertex is used.

## 3. A high-order scramble: hitting and edge separation

Put \(k=\lceil r/2\rceil\). An egg in grid \(H_i\) is the subgraph induced by the union of \(k\) distinct complete rows and one complete column, for any choice of those rows and any column. Each is connected: the chosen column intersects every chosen row in a grid vertex. Denote by \(\mathcal S_r\) the family of all these eggs in every grid \(H_i\). The eggs contain only original grid vertices; neither the hub nor any subdivision vertex belongs to any egg.

### Hitting number

Suppose a vertex set \(T\) has fewer than \(r-k+1\) vertices in a given grid \(H_i\). Each deleted grid vertex can touch at most one row and at most one column. So at most \(r-k\) rows are touched, leaving at least \(k\) entirely untouched rows. Also \(r-k<r\), so at least one column is entirely untouched. The union of those rows and that column is an egg disjoint from \(T\cap V(H_i)\). No vertices outside \(H_i\) can hit that egg. Therefore every hitting set of \(\mathcal S_r\) contains at least \(r-k+1\) vertices in each of the \(r\) disjoint grids:
\[
 h(\mathcal S_r)\ge r(r-k+1)=r(\lfloor r/2\rfloor+1).
\]
This is in fact equality. In each grid choose one vertex from each of \(r-k+1\) distinct rows. Every set of \(k\) distinct rows must meet the chosen row-index set, because its complement has size \(k-1\). Since an egg includes the whole of its selected rows, the chosen vertex in the intersected row hits it. Summing over grids gives a hitting set of the stated cardinality.

### Egg-cut number

Every egg contains at least \(2k\) **distinct** boundary vertices: the two endpoints \((a,1)\) and \((a,r)\) of every selected row. These are distinct since \(r\ge2\), and different rows give disjoint pairs. We use only these ports.

Now consider any egg-cut \(F\subseteq E(G_r)\) in the source's sense. At least one of its two egg-containing components does not contain the common hub \(z\). Let \(E\) be a whole egg in that component. For each of the at least \(2k\) ports \(v\in E\), the graph originally has \(r\) paths \(v-w_{i,v,\ell}-z\), \(\ell\in[r]\). Each of those paths must use a deleted edge, or else \(v\) and \(z\) would still lie in the same component. Crucially all these \(2kr\) paths, including paths for different ports, are **edge-disjoint**: their internal vertices are all distinct, and they share at most the hub or their port endpoints. A single edge deletion can therefore block at most one of them. It follows that
\[
 |F|\ge 2kr\ge r^2,\qquad e(\mathcal S_r)\ge r^2 .
\]
The same bound holds if more than two resulting components were allowed. If the egg-cut family were empty the desired bound is automatic under the convention \(+\infty\), though in this construction cuts certainly exist by disconnecting one whole grid from the hub.

For \(r\ge2\), \(r-k+1\le r\), and thus the hitting number is at most \(r^2\). We conclude
\[
 \|\mathcal S_r\|=\min(h,e)=r(r-k+1),\qquad
 \operatorname{sn}(G_r)\ge r(\lfloor r/2\rfloor+1).
\]
The displayed equality is for the order of this explicit scramble, **not** a claim of the graph's exact scramble number.

Since \(n_r\le 5r^3\), this gives
\[
 \operatorname{sn}(G_r)\ge \frac{n_r^{2/3}}{2\cdot5^{2/3}} .
\]
In particular \(\operatorname{sn}(G_r)/\sqrt{n_r}\to\infty\), a direct counterexample to the original simple-planar Question 7.7.

## 4. Every sufficiently large order and maximal planar subclass

For arbitrary \(n\) sufficiently large, take \(r=\lfloor(n/5)^{1/3}\rfloor\ge2\), so \(n_r\le n\) and \(r\ge (n/5)^{1/3}/2\). Add \(n-n_r\) new pendant vertices joined to the hub. This preserves simplicity, connectedness and planarity. Keep the same scramble. The hitting number does not change because the new vertices are in no egg. The original port-path argument continues to hold, so its egg-cut number is at least \(r^2\). This gives the explicit all-orders lower bound \(M(n)\ge n^{2/3}/(8\cdot5^{2/3})\) once \(r\ge2\).

One may then complete the graph to any maximal simple planar supergraph on the same vertex set. Existence follows by repeatedly adding edges as long as a simple planar supergraph with another edge exists; the finite process terminates and a maximal simple planar graph on \(n\ge3\) vertices is a triangulation (and 3-connected for \(n\ge4\)). This need not retain the coordinates of a particular plane embedding, but planarity as a graph property suffices. The old eggs are still connected; even if one insists on induced subgraphs on their vertex sets, adding edges cannot destroy connectedness. Hitting numbers depend only on those sets. All old hub-port paths remain edge-disjoint in the new graph, so every egg-cut still has size at least \(r^2\). Thus the same lower order occurs even among maximal and 3-connected planar graphs. This does not assert a triangulation of prescribed edge set with no graph-theoretic choice of embedding.

## 5. Matching upper order (prior; elementary independent alternative)

Eriksson's 2026 prior gives \(\operatorname{sn}(G)<37n^{2/3}\) for every simple planar graph; the sharp-order conclusion follows with that bound. Here is a separate short proof of the same exponent, not claiming the earlier global upper result was unknown.

Use the classical Lipton–Tarjan planar separator theorem: any planar graph of order \(m\) has a vertex set of size at most \(C_0\sqrt m\) whose deletion leaves components each of order at most \(2m/3\), for a universal \(C_0\) (allow a larger constant for small \(m\)). Fix an integer \(p\ge1\). Recursively apply it to every remaining component of order greater than \(p\), and collect all deleted vertices into \(S\). At the end every component of \(G-S\) has at most \(p\) vertices, and
\[
 |S|\le C_1 n/\sqrt p,\qquad C_1=C_0/(1-\sqrt{2/3}).
 \tag{1}
\]
Indeed at an internal recursion node of size \(m>p\) charge its separator cost evenly to its \(m\) current vertices, at rate at most \(C_0/\sqrt m\) each. A particular vertex's charged nodes form a nested chain until it is removed or reaches a stopped component. Along that chain sizes decrease by a factor at most \(2/3\) each step; working backwards from the last charged node of size \(>p\), the sum of rates is at most \(C_0 p^{-1/2}\sum_{j\ge0}(2/3)^{j/2}\). Sum over all original vertices to obtain (1). If there is no charged node, the vertex contributes zero.

For any scramble \(\mathcal S\) on the connected graph \(G\), either \(h(\mathcal S)\le |S|+p\), or the following cut exists. The latter inequality being false implies some egg avoids \(S\), and by connectedness it lies wholly in a component \(C\) of \(G-S\). Since \(|S\cup C|\le |S|+p<h(\mathcal S)\), another whole egg avoids \(S\cup C\), hence lies outside \(C\). All graph edges from \(C\) to the rest of \(G\) meet \(S\), and are edges of the induced simple planar graph on \(C\cup S\). Thus their number is at most \(3(|C|+|S|)\), using the elementary planar edge budget (valid in this non-strict form even for small vertex counts). 

To ensure the literal two-component egg-cut convention, let \(D\) be the connected component of \(G-C\) containing the second egg. Because \(G\) and \(C\) are connected, every connected component of \(G-C\) attaches to \(C\) by an edge. Therefore \(G-D\) is connected: it consists of \(C\) and the other components, each attached to \(C\). All edges from \(D\) to its complement go to \(C\). Thus the cut \(\delta(D)\) is contained in \(\delta(C)\) and deletes precisely the connections between two connected graph sides containing the distinct whole eggs. Consequently \(e(\mathcal S)\le3(|S|+p)\). In either case,
\[
 \|\mathcal S\|\le3(|S|+p)\le3(C_1n/\sqrt p+p).
\]
Take \(p=\lceil n^{2/3}\rceil\) to get \(O(n^{2/3})\), uniformly in the scramble and graph. This argument explains why the usual bounded-degree restriction is not needed for the prior exponent: instead of charging the degrees of all separator vertices, only the small component-plus-separator induced planar graph enters the edge count. Combined with Sections 2–4, the exponent is sharp in the planar class.

## 6. Source and prior-art gate

1. Primary Connor et al. direct 2311.17342v4, physical pp. 4 and 19, contains the exact definitions and Question 7.7; the paper explicitly restricts the question to simple graphs and supplies a multigraph counterexample only. Its Proposition/Corollary bounds in the preceding pages cover bounded maximum degree, and our growing hub degree is essential. Its November 2026 v4 retains the question.
2. Rivera Laboy direct 2609.03755v1 physical pp. 1 and 12 specifically says the all-planar question remains open, including after his outerplanar bound. This does not imply priority today.
3. **Material close prior expressly credited:** Lluis Eriksson, AIRR v1 2026-12-05, exact page and selected results https://airr.science/papers/ARR-2026-7VSD5G2CSW93E8R4/, Corollary 4.5 yields all-simple-planar \(O(n^{2/3})\), Theorem 5.3 uses multiple grids with one universal apex and row-column eggs for the matching 1-apex lower bound. Its actual public scope and screening record explicitly state the planar question is unresolved and the apex family not planar. The new change is to avoid every forbidden interior attachment, replace ports only by planar path bundles, and choose enough complete rows per egg that the hitting cost and edge-cut budget simultaneously scale as \(r^2\) with only \(O(r^3)\) total vertices. The previous upper theorem, row-column construction idea and simple subdivision operation are prior, not new here. The proof of the new graph is self-contained.
4. Current live repo search using source identifiers 2311.17342, 2609.03755, author Rivera Laboy, planar scramble and scramble number returned no exact matching resolution. Indexed conventional and specialist searches for planar scramble counterexample, Question 7.7, 2026, AIProofWatch/Hexagon/Left to Solve/WRS returned source, recent prior AIRR and unrelated results, no matching boundary-port resolution. The open-problem index https://www.emergentmind.com/open-problems/planar-graph-scramble-number-square-root-bound still indexes the open question. Registry coverage is incomplete and this negative check is provisional. Independent fresh prior gate is required.
5. No claim about exact optimal leading constants, fixed maximum degree, outerplanar graphs, or the separate Questions 5.1/5.2 of Rivera Laboy. No public edits or contact.
