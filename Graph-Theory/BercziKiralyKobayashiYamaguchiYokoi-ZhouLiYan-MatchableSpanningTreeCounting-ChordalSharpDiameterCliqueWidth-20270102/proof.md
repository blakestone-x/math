# Counting matchable spanning trees: sharp diameter hardness and exact clique-width algorithms

## Abstract

A matchable spanning tree is a spanning tree that contains a perfect matching. This combines two polynomial-time decision problems, and recent enumerative work supplies formulas for complete bipartite graphs, complete split graphs and some joins. We prove that exact unweighted counting is #P-complete under polynomial-time Turing reductions even on connected split graphs of diameter at most two and connected chordal bipartite graphs of diameter at most three. The latter diameter bound is sharp as a threshold for counting hardness, since a connected bipartite graph of diameter at most two is complete bipartite, for which the exact count is known. We give a direct polynomial-time interpolation reduction from perfect-matching counting that increases supplied (linear) clique-width only by a constant, with linear-size query graphs. Conversely, on a supplied k-expression we count matchable spanning trees in n^{O(k)} polynomial-bit time. More generally the algorithm computes the entire polynomial counting pairs of a spanning tree and one of its matchings, by matching size. It combines directed-cycle inclusion-exclusion, a matching-incidence budget, and exterior minors of a label-refined adjacency matrix. A direct determinant-square method also gives a single-exponential treewidth algorithm for the full polynomial with arbitrary rational edge weights. The former extends the exact Li–Yan contraction identity, while the latter builds on our earlier signed forest-counting interface; both antecedents are explicitly credited.

## 1. Statements and related work

All graphs used as input or oracle queries are finite, simple and undirected. During the proofs of contraction formulas, parallel edges are retained as distinguishable edge choices. Let
\[
 m(G)=|\{M\subseteq E(G):M\text{ is a perfect matching}\}|,\qquad
 t_m(G)=|\{T\subseteq E(G):T\text{ is a matchable spanning tree}\}|.
\]
For a nonempty graph also let
\[
 P_G(z)=\sum_{T\text{ spanning tree of }G}\sum_{M\subseteq T\text{ matching}} z^{|M|}.
\tag{1}
\]
For the one-vertex graph, the unique tree and its empty matching give P_G=1 and t_m=0. For a disconnected graph on at least two vertices both counts are zero. A tree has at most one perfect matching: the symmetric difference of two distinct perfect matchings would contain an alternating cycle, impossible in a tree. Consequently, for an even-order graph of order n, the coefficient of z^{n/2} in (1) is exactly t_m(G); for odd order t_m=0.

**Theorem A.** Computing t_m is #P-complete under polynomial-time Turing reductions, even restricted separately to:
1. connected split graphs of diameter two;
2. connected chordal bipartite graphs of diameter three.

The restriction to a diameter of at most two for bipartite graphs is polynomial-time solvable by the known complete-bipartite formula. Diameter at most one is trivially polynomial for any graph; thus the split threshold two and the bipartite threshold three are the first hard diameter bounds, under the usual distinction FP versus #P.

**Theorem B.** Given a graph G on n vertices with a supplied k-expression, one can compute m(G) by polynomial-time arithmetic and at most n/2 evaluations of t_m on connected simple graphs on at most 2n vertices, supplied with expressions of width at most max(k,4). If the original expression is linear, the output expressions are linear. Consequently every exact algorithm for t_m with running time f(k)n^{g(k)} polynomial in the expression length yields one for m(G) with running time polynomial in the original input length times f(max(k,4))(2n)^{g(max(k,4))}, with the usual monotone envelopes if necessary. This is an unconditional algorithmic transfer, not an unconditional time lower bound.

**Theorem C.** Given a supplied k-expression for G, the entire polynomial P_G can be computed using 2^{O(k log(k+2))}(n+1)^{O(k)} polynomial-bit operations, polynomially in the expression length. Thus matchable spanning-tree counting is polynomial on graphs of fixed supplied clique-width, including cographs. The algorithm also permits rational edge weights constant on each complete join of an irredundant expression: a spanning tree then receives the product of its weights, irrespective of its matching, and the exact rational coefficient table has polynomial bit complexity for each fixed k. No claim is made for arbitrary independently weighted edges in a bounded clique-width graph. On a supplied tree decomposition of width w, the full polynomial (1) with arbitrary binary rational edge weights can be computed in deterministic 2^{O(w)} poly(|I|) bit time.

The decision question whether a connected graph admits a matchable spanning tree is exactly whether it has a perfect matching: extend any perfect matching, a forest, to a spanning tree. Bérczi–Király–Kobayashi–Yamaguchi–Yokoi [B] study the different problem of minimizing edge cost over matchable spanning trees. Our theorem concerns exact counting even with all weights one; it does not claim the first optimization hardness or improve their weighted complexity bounds. Simion's 1984 enumerative work and the subsequent literature are surveyed by Zhou–Li–Yan [Z], who give closed formulas for several join classes; the contraction identity of Li–Yan is explicitly quoted in their Lemma 2.1. We give that identity's short proof and use it as the starting tool. Our examples are arbitrary split or chordal bipartite inputs with specified attachments, not just the complete split/complete bipartite special cases of [Z].

## 2. An interpolation identity from matching contraction

Let n=2r>=2. For each M perfect in G, contract all r matching edges to r vertices, deleting loops but retaining parallel edges with multiplicity. For a spanning tree T containing M, the contraction T/M is a spanning tree of G/M. Conversely every spanning tree of G/M, with its individual parallel-edge choices, lifts along with M to a spanning tree of G containing M. Thus, by uniqueness of the perfect matching in a tree,
\[
 t_m(G)=\sum_{M\text{ perfect in }G}\tau(G/M),
\tag{2}
\]
where \tau is the ordinary spanning-tree count. This is exactly the earlier Li–Yan identity [Z, Lemma 2.1], not a novelty claim.

Construct H_t(G), for each integer t>=1, by adding two disjoint sets H and P of t vertices apiece. H induces a clique, P is independent, all edges H×P and H×V(G) are present, and there are no edges P×V(G). Every vertex in H is universal and hence H_t is connected of diameter at most two. Every perfect matching matches all t vertices of P to H, leaving no H vertex for G, so its restrictions are a bijection between P,H (t! possibilities) and a perfect matching M of G.

After contraction of such a matching, the r original pairs give precisely the old multigraph G/M; the t new pairs give a complete multigraph with three edges between each pair of vertices (one from H×H and two from H×P). Each original pair has two parallel edges to each new pair. This contracted multigraph does not depend on the chosen bijection between H,P except for renaming the new vertices.

Let L_M be the usual multigraph Laplacian of G/M, and let its eigenvalues be \lambda_1=0,\lambda_2,\dots,\lambda_r, with the choice of one zero eigenvector proportional to the all-ones vector. Additional zeros are allowed. In the order original pairs, new pairs, the Laplacian has blocks
\[
 \begin{pmatrix}
 L_M+2tI_r & -2J_{r,t}\\
 -2J_{t,r} & (2r+3t)I_t-3J_t
 \end{pmatrix}.
\]
On the old mean-zero space it has eigenvalues \lambda_i+2t for i=2,...,r. On the new mean-zero space it has eigenvalue 2r+3t with multiplicity t-1. On vectors constant separately on the two blocks, the residual 2×2 matrix acts on those constant values as
\(\begin{pmatrix}2t&-2t\\-2r&2r\end{pmatrix}\), with eigenvalues zero and 2(r+t). This accounts for every eigenvalue, also when r=1 or t=1 (empty products and zero multiplicities). Kirchhoff's matrix-tree theorem yields the product of nonzero eigenvalues divided by r+t. Combining with (2),
\[
 \frac{t_m(H_t(G))}{\,2t!(2r+3t)^{t-1}\,}
   =\sum_{M\text{ perfect in }G}\prod_{i=2}^r(2t+\lambda_i(L_M)).
\tag{3}
\]
The right side is a polynomial in t of degree at most r-1; its leading coefficient at degree r-1 is 2^{r-1}m(G). If m(G)=0, the polynomial is identically zero and this coefficient is still correct. Evaluate at t=1,...,r and interpolate over the rationals to obtain m(G). The case n odd is returned as zero without queries, and n=0 as one. The formula does not require any spectral computation in the reduction: all left denominators are known positive integers, and the polynomial property alone is used.

Each query graph has n+2t<=2n vertices and O(n^2) edges; oracle answers have O(n^2) bits, by the trivial bound 2^{|E|}, and denominators have polynomial bit length. Interpolation of degree r-1 at r consecutive integers with polynomial-bit values has polynomial bit complexity, for example via the explicit Lagrange formula, whose denominators and numerator coefficients have polynomial bit length. The graph itself is generated in polynomial time.

For the clique-width transfer, first evaluate the supplied expression for G. Relabel every remaining original label to one common label, retaining the already built graph. Make H as a clique with a persistent hub label and a temporary label for each new vertex; create P with a fourth label and no internal edges; join H to the old label and to P. This uses max(k,4) labels, O(k+t) new operations, and preserves linearity. The construction proves Theorem B.

### 2.1. Split graphs

Given a balanced bipartite source B with parts X,Y of size r, make X a clique, retaining every original edge and adding no edge within Y. The resulting graph G is split. A perfect matching must match every vertex of Y to a different vertex of X, so uses exactly the edges of a perfect matching of B. This is the known parsimonious reduction of Okamoto–Uehara–Uno [O, Theorem 3]. Now H_t(G) is again split, with clique X∪H and independent set Y∪P. Its diameter equals two: H is universal and P has a nonedge to every old vertex. Formula (3) recovers the source matching count. Since the permanent of a binary matrix is #P-complete [V], this proves the first hardness restriction in Theorem A. We use interpolation and explicitly do not claim a parsimonious reduction for the final tree counts.

### 2.2. Chordal bipartite graphs

A bipartite graph is chordal bipartite if it has no induced cycle of length six or more. Theorem 6 of [O] proves #P-completeness of counting perfect matchings even for chordal bipartite graphs. We preserve this graph class while achieving diameter three.

Given a balanced bipartite source B=(X,Y,E), |X|=|Y|=r>=1, add four disjoint sets H_X,H_Y,P_X,P_Y, each of size t>=1. The new bipartition is
\[
  X\cup H_X\cup P_X,\qquad Y\cup H_Y\cup P_Y .
\]
Keep B unchanged and add exactly the complete joins
\[
 H_X\times H_Y,\quad H_X\times Y,\quad H_Y\times X,\quad
 H_X\times P_Y,\quad H_Y\times P_X .
\tag{4}
\]
In particular every hub is adjacent to every vertex of the opposite part, whereas private vertices P_X have only H_Y as neighbors and P_Y have only H_X. Denote this graph B_t.

The graph is connected. Any two vertices of the same part have a common opposite hub, and any two vertices in opposite parts are joined by a path of length at most three through the two opposite hubs. It is not complete bipartite, since P_X misses Y, so its diameter is exactly three. If B is chordal bipartite then B_t is chordal bipartite: an induced cycle of length at least six cannot include a hub, since it would contain at least three vertices of the opposite part and the hub is adjacent to every one, giving a chord. After deleting hubs, the graph is B with isolated private vertices, so no such cycle exists there either.

Every perfect matching of B_t must match P_X bijectively to H_Y and P_Y bijectively to H_X, leaving the perfect matching M of B. Both bijections are independent (t!)^2 choices. After contraction the old r vertices give B/M. The two new groups each have t vertices: every two within the same group have two parallel edges, from their complete private-hub join; every pair across the two groups has one edge, from H_X×H_Y. Each old matched pair has exactly one edge to every new group vertex (its appropriate half to the appropriate hub). There are no other edges. The contracted graph, again independent of the two private bijections up to renaming, has eigenvalues on the following invariant subspaces:
- old mean-zero space: \lambda_i(L_M)+2t, i=2,...,r;
- each new group mean-zero space: r+3t, multiplicity t-1 each;
- group-constant difference vector, zero on old vertices and opposite constants on new groups: r+2t;
- remaining two-dimensional space, constant on the old set and with a common constant across both new groups: zero and r+2t.

The first three assertions follow immediately by summing the constant multiplicity edges; for the last space, the matrix acting on the old and new constant values is
\(\begin{pmatrix}2t&-2t\\-r&r\end{pmatrix}\).
These spaces exhaust dimension r+2t. Dividing the nonzero eigenvalue product by r+2t and applying (2) gives
\[
 \frac{t_m(B_t)}{(t!)^2(r+3t)^{2t-2}(r+2t)}
   =\sum_{M\text{ perfect in }B}\prod_{i=2}^r(2t+\lambda_i(L_M)).
\tag{5}
\]
Again interpolate at t=1,...,r, now with at most 3n vertices per query. Equations (4),(5) prove the second hardness restriction from [O, Theorem 6]. If desired, a supplied clique-expression for B can be refined by bipartition (split each label into its X and Y versions, implement each original join between opposite versions, and each relabeling within the two parts), using at most 2k labels. After constructing B merge all X labels, all Y labels, and use four more labels for (4). This provides an explicit supplied (linear if original linear) expression of width max(2k,6) for B_t, though the stronger additive transfer for arbitrary G in Theorem B uses (3).

Membership in #P requires only guessing a set of edges and verifying it is a spanning tree and has a perfect matching, all in polynomial time. Thus both reductions establish #P-completeness under polynomial-time Turing reductions. For a connected bipartite graph of diameter at most two, two opposite-part vertices must be adjacent: any path between them has odd length. Such a graph is complete bipartite. If its two parts have unequal sizes its matchable-tree count is zero. If both are of size r>=1, [Z, Corollary 1.2] gives the explicit polynomial-time count r!2^{r-1}r^{r-2}, with the r=1 value one. This proves the claimed diameter transition; the same formula can be recovered from (2), since contraction of any perfect matching of K_{r,r} gives the complete multigraph with two parallel edges per pair. Connected graphs of diameter at most one are complete, and the classical Simion complete-graph formula quoted in [Z] gives the split-side easy case (odd order zero).

### 2.3. Consequences of the width transfer

Curticapean–Marx [CM, Theorems 1.3, 1.4] give an n^{k+1} upper algorithm for #PerfMatch with a supplied clique expression and a matching-exponent conditional lower bound up to additive constants in the exponent under #SETH. They also report W[2]-hardness of the counting task in this parameter. The unconditional Turing reduction (3) preserves the parameter up to the fixed maximum with four, and the order at most doubles. Thus every FPT algorithm for matchable-tree counting would give an FPT algorithm for #PerfMatch, and every algorithm n^{o(k)} (up to parameter-only and polynomial factors) would give one for #PerfMatch. The known W[2]-hardness in the oracle-counting sense transfers. We do not assert a #SETH-based exclusion as an unconditional lower bound, and do not adjudicate the independently reported 2026 ETH challenges. The reduction itself makes no computational assumption.

## 3. A signed directed determinant for the spanning-tree matching polynomial

We now establish Theorem C. Fix a nonempty graph G and an arbitrary designated root r0. The choice of root is fixed, not summed over. A function f on V\{r0} chooses one directed edge v→f(v) incident to every nonroot vertex. The root has no outgoing edge. Its underlying directed graph consists of directed cycles, if any, with inward-directed hanging trees, plus one possible inward-rooted component containing r0. In particular it has no directed cycle if and only if every vertex reaches r0, in which case forgetting the arrows gives exactly a spanning tree, oriented uniquely toward the designated root. Opposite arrows v→w,w→v are a directed cycle of length two and are included in the cancellation below.

Let A be the adjacency matrix, or a symmetric matrix of rational weights on the graph edges for the weighted variant. Distinguish four intrinsic roles for each vertex:
- O: its outgoing edge is chosen as a matching edge;
- D: its single incoming matching edge is on a determinant-marked cycle;
- I: its single incoming matching edge is an ordinary arrow;
- U: it is unmatched.

Choose a determinant set S of vertices not containing r0. The role D is allowed only in S, and the root can have only role I or U. Build a directed matrix B on S whose entry at (v,w) is -A_{vw} if the following compatibility holds, and zero otherwise:
\[
 v\in O,\ w\in D \quad\text{or}\quad
 v\notin O,\ w\notin D.
\tag{6}
\]
Thus determinant rows of type O must end at a D column, and all other determinant rows must end at a non-D column. Self-loops are absent because A_{vv}=0.

For each nonroot vertex not in S choose one ordinary arrow; if its type is O the target must be type I, with exactly one such incoming arrow at each I vertex. If its type is not O, the target is unrestricted (it can be any vertex, including one in S or the root, provided there is an actual graph edge). No D vertex receives an ordinary matching arrow; no U or O vertex receives any matching arrow. Give each chosen ordinary arrow its edge weight (one in the unweighted case). Multiply the determinant det B by the product of all ordinary arrow weights and by z^{|O|}, and sum over all S, all four-role assignments, and all complete compatible ordinary-arrow choices. The determinant of the empty matrix is one.

**Lemma 1.** This signed sum equals P_G(z).

**Proof.** Expand the determinant on S. A nonzero permutation term gives disjoint directed cycles covering precisely S, with no one-cycles. The sign of its permutation times the minus sign per entry is (-1)^{number of these cycles}. All ordinary arrows and the determinant arrows together give a function f as above. Within this function declare each arrow out of O to be a matching arrow. The compatibility conditions require that every head of such an arrow is distinct and not itself in O; no vertex can have more than one matching incidence. Every vertex of type D is the head of exactly one O determinant arrow by its column condition, and every I vertex the head of exactly one ordinary O arrow. Conversely for any fixed f and set of matching arrows with distinct endpoints (as directed incidences), and for any subset of the directed cycles of f chosen to be determinant-marked, there is a unique determinant set and role assignment: choose S to be those cycles' vertices, O to be matching tails, D to be matching heads whose incoming matching arrow lies in the marked cycles, I to be the other matching heads, and U all other vertices. In particular a role D may have its own outgoing arrow not in O, as required; and a vertex in O or head cannot have the other matching incidence. The root is excluded from marked cycles automatically. Every chosen matching arrow has one edge weight, as does every ordinary unmarked or determinant unmarked arrow; these weights depend only on f and its matching arrows, not the marking of cycles.

Therefore a fixed such object with c directed cycles contributes its weight and z power multiplied by
\(\sum_{j=0}^c\binom cj(-1)^j=(1-1)^c\).
This remains valid if a directed two-cycle has one marked matching incidence: the opposite arrows are distinct directed choices, and the same matching arrow is retained under both choices of cycle marking. They cannot both be matching arrows because endpoints must be distinct. If f has no cycle, its undirected edges give exactly one rooted spanning tree and each matching of that tree corresponds uniquely to a choice of matching arrows. Those objects survive once with positive sign, yielding (1). QED.

The important point is that marking directed cycles for the determinant is completely separate from choosing matching arcs. The two different roles D and I record exactly how the matching head arose, and when a cycle is toggled between the two representations these roles change deterministically, preserving the cancellation. This avoids any assumption of independence between a spanning tree and a matching of it.

## 4. Exact exterior-minor information in a clique expression

We give the details of the determinant interface before coupling it to the elementary ordinary-arrow budgets. A supplied clique expression uses single-vertex creations with labels in [k], disjoint unions, uniform relabelings, and complete joins between two different labels. We may first make it irredundant by deleting each complete join whose every inserted edge is also inserted at a later ancestor operation. This works because any two endpoints of a join remain label-indistinguishable within their original endpoint classes at every later ancestor: their current two labels are the images of the original labels under the intervening uniform relabelings. If a later join adds any of these edges, it adds all of them. Thus all edges of each original join have the same last insertion ancestor. Delete precisely the joins that have such a later original insertion. Every edge retains its last original insertion and no other insertion. Checking the two propagated labels against each ancestor gives a polynomial-in-expression-length algorithm. This does not change labels or any other operations. In the weighted variant we require the supplied expression already irredundant with its join weights.

Use refined determinant labels (a,role) where a is one of k graph labels and role is one of the four intrinsic roles; only vertices of S have determinant rows/columns. Write K=4k. For a partial graph at an expression node, a particular chosen S and role assignment give the current partial matrix B on S, defined by (6) using the graph edges already inserted. Let U be the |S|×K indicator matrix of the refined labels. Introduce a K×K symbolic matrix Z of independent commuting variables. For this partial choice store the polynomial
\[
       D_{B,U}(Z)=\det(B+UZU^\top).
\tag{7}
\]
The sum of such polynomials, weighted by ordinary-arrow contributions with a fixed counter state, is the table entry to be described. The constant term of (7) is the desired determinant. A shift variable acts on a whole block from one refined source label to one refined target label, precisely the effect of a complete join on B when restricted to compatible roles. Importantly (7) is merely an algebraic summary; it does not add edges to ordinary-arrow choices.

For any B, including singular B or the empty matrix, there are coefficients c_{I,J}(B,U) indexed by equally sized subsets I,J⊆[K] such that
\[
       D_{B,U}(Z)=\sum_{|I|=|J|}c_{I,J}(B,U)\det Z[I,J].
\tag{8}
\]
For nonsingular B, the determinant lemma yields
\[
  D_{B,U}(Z)=\det B\det(I_K+Z\,U^\top B^{-1}U),
\quad
 c_{I,J}(B,U)=\det B\det((U^\top B^{-1}U)[J,I]).
\tag{9}
\]
This follows by principal-minor expansion of I_K+ZK_0 and Cauchy–Binet. The coefficient in (8) is polynomial in B and U: for every pair I,J, the determinant monomial matching the increasing orders of I and J appears only in the displayed minor, with coefficient +1. Consequently these coefficients can be taken by reading those monomial coefficients of (7). Formula (8) and any polynomial identities proved from (9) for nonsingular B extend to all B by polynomial identity (or by perturbing B by an indeterminate scalar times the identity). The empty case yields unit coefficient at the empty index pair.

The following implementation operations are exact.

**Disjoint union.** For two disjoint choices, B is block diagonal B_1⊕B_2 and U is their vertical stack with the same K label columns. In the nonsingular case the matrix inside (9) is the sum K_1+K_2 of the two matrices U_i^\top B_i^{-1}U_i. Expanding a minor of K_1+K_2 by the columns contributed by K_1 and then by Laplace expansion in its rows expresses c_{I,J} as a signed sum of products
\[
 c_{I_1,J_1}(B_1,U_1)c_{I\setminus I_1,J\setminus J_1}(B_2,U_2),
 \quad I_1\subseteq I,\ J_1\subseteq J,\ |I_1|=|J_1|.
\tag{10}
\]
The sign is the product of the row and column shuffle signs bringing each designated subset first, in the inherited increasing order. This holds for singular matrices by the polynomial identity above. It is bilinear in the child coefficient arrays, so it applies also when they are sums over many prior choices. Empty child matrices pose no issue.

**Relabeling.** If old refined labels map to new ones by a map a↦g(a), new U is old U times the corresponding 0–1 label-map matrix. Replace each Z_{ab} in the old polynomial by Z_{g(a),g(b)}. This is exactly (7) for the relabeled partial choices, even when different old labels merge. Counts with merging labels sum, as described below.

**Complete join.** At an irredundant join between graph labels i,j, the increment of B is U C U^\top, where the constant matrix C has entry -w for each refined source label with graph label i and target refined label with graph label j, or conversely, satisfying (6). Here w=1 for an unweighted join and is its rational edge weight otherwise. Every other entry is zero. Substitute Z+C for Z in (7). This is correct exactly because the join is irredundant and no already inserted edge is counted a second time.

**Singleton.** If the created vertex is not in S, the determinant matrix is empty and polynomial one. If it is in S, its determinant is the single Z_{aa} variable corresponding to its refined label, because no actual self-loop exists.

There are \binom{2K}{K} index pairs in (8). Expanding each minor into its at most K! monomials gives at most 2^{O(K log(K+2))} monomials in total. Relabeling, shift substitution (each degree at most K), and the bilinear union (10) can all be carried out in 2^{O(K log(K+2))} arithmetic operations per table-entry pair: for substitutions expand into monomials and recover the minor coefficients from the canonical monomials defined above. Degree growth never exceeds K, by (8). The algebra is valid for general directed B, not just symmetric adjacency; the row and column subsets are retained separately.

The determinant/exterior-minor interface is the same basic mechanism used in our earlier exact bounded-clique-width forest polynomial [F]. Here the matrices are label-refined by matching roles and may be nonsymmetric, and the ordinary-arrow incidence constraints are new; no first low-rank determinant principle is claimed.

## 5. Combining the algebra and the choice of matching arrows

We spell out a complete dynamic program to ensure that no hidden choice of vertex identities causes an exponential state or a multiplicity ambiguity. Each graph vertex is distinguished by its creation node; permutations within a label are not assumed to be graph automorphisms. We sum over assignments of S membership and roles at creation. The root creation is known and its choices are restricted to not-in-S, role I or U. Every other vertex may have role O,D,I,U with D only allowed if in S. A tree edge oriented from the root is never chosen.

At an expression node keep, for each current graph label i, a constant number of counters:
1. N_i, the number of all vertices of that graph label (regardless of S, roles or choices of ordinary arrows; this counter may alternatively be computed deterministically from the expression);
2. o_i, the number of O vertices outside S whose ordinary marked outgoing arrow has not yet been chosen;
3. v_i, the number of I vertices whose unique incoming marked ordinary arrow has not yet been chosen;
4. u_i, the number of nonroot vertices outside S, not in O, whose ordinary unmarked outgoing arrow has not yet been chosen.

All counters lie between 0 and n. In addition keep an integer b between 0 and n, the total number of vertices assigned role O so far, including those in S. This tracks the power z^b. The table entry for a state is the sum of polynomials (7), each multiplied by the product of weights of the ordinary arrows already chosen on actual edges. Ordinary arrows are selected only at the unique complete join that inserts their edge. Thus a partial object includes specific chosen ordinary arrows, S and all intrinsic roles, not just abstract choices of budgets. No ordinary arrow is permitted to occur twice as an outgoing arrow. Each target I has at most one ordinary matching arrow entering it. Those objects contribute only to the counters they actually have. As usual impossible states have zero table.

The determinant label refinement includes intrinsic role but not open or filled budgets; this is essential. For example an I vertex in S chosen as the endpoint of an ordinary matching arrow still permits exactly the same determinant incoming edges as before, namely edges from non-O vertices under (6); the fact that its ordinary incoming budget is now filled does not change B. Consequently the determinant polynomial of a partial object stays unchanged when we choose ordinary arrows, except for simultaneous actual graph-edge insertion, whose shift is independent of the arrow choices. The counts of open endpoints within S and outside S need not be tracked separately for role I because both have exactly the same ordinary incoming requirement, and graph-label joins never distinguish them.

At a creation node set N_i=1. If the newly assigned vertex is O, add 1 to b; if also not in S, set o_i=1. If it is I, set v_i=1 whether or not it is in S. If it is neither O nor root nor in S, set u_i=1. D vertices are in S and contribute no ordinary outgoing budget. All other counters are zero. The determinant initialization is as in Section 4. Sum if different choices yield the same state.

For disjoint union, add each child counter componentwise, including b, and combine the determinant arrays via (10); multiply ordinary weights through bilinearity. There are no actual ordinary cross edges at that operation. At a relabeling merge counts through the label map and apply the determinant relabeling formula.

At a complete join of distinct graph labels i,j, the newly available ordinary arrows are exactly the directed versions of all edges between those label sets. For marked ordinary arrows from i to j, choose any number a with 0<=a<=min(o_i,v_j). A partial object has exactly o_i distinct open source vertices and v_j distinct open receiving vertices, whose roles differ, so the number of ways to select and pair them is
\[
             \binom{o_i}{a}\binom{v_j}{a}a!.
\tag{11}
\]
Reduce those two counters by a. Independently choose ordinary marked arrows from j to i with the reversed counters. The relevant source/target roles are disjoint, so these two choices cannot violate each other's bounds at a vertex.

For ordinary unmarked arrows from i to j pick 0<=c<=u_i. Choose their sources and, separately for each source, any one of the N_j actual target vertices, with no incoming bound: there are
\[
                       \binom{u_i}{c}N_j^c
\tag{12}
\]
possibilities. Reduce u_i by c. Use 0^0=1 when no arrows are chosen; if N_j=0 and c>0 the multiplicity is zero. Likewise choose the arrows from j to i. All these choices are independent of (11): the ordinary unmarked sources are non-O, and unrestricted targets can be any vertex without consuming the marked incoming budget. Opposite arrows along a newly inserted edge are allowed at this intermediate signed stage, and are handled exactly by Lemma 1, not by an implicit suppression rule. Every chosen ordinary arrow uses its edge weight w multiplying the transition by w raised to the number of new ordinary arrows.

For any fixed prior partial object the numbers (11),(12) depend exclusively on its counters, even if the abstract labels have complex past adjacency. Indeed all newly created edges between the two labels exist and were absent before the operation. One source's outgoing choices are exclusive, while incoming choices are either the explicit marked capacity or unrestricted. New assignments are exactly all ways to choose the newly available ordinary arrows; no future transition distinguishes two vertices with the same current graph label and same open budget type except through the determinant matrix, which is unchanged by these selections. The ordinary choices do not relabel determinant vertices, and thus do not change the old determinant polynomial beyond the common shift Z+C for the actual edge insertion. Multiplying the count/weight factors by the shifted entry and adding to the output counter state is therefore exact.

At the root of the expression retain only states with all open counters o_i,v_i,u_i=0. Evaluate the determinant polynomial at Z=0 and sum over these states, multiplying each value by z^b. Now all ordinary arrow rules are fulfilled, every I vertex has its assigned single marked incoming arrow, and the determinant has exactly the actual graph matrix on S. Thus the resulting polynomial is precisely the sum of Lemma 1, i.e. P_G. This proves correctness by induction on expression nodes; each particular complete choice of ordinary arrows, S and intrinsic roles has exactly one history because an edge is inserted at a unique join. No assumption about a canonical labeling or a particular expression shape is needed.

There are at most (n+1)^{4k+1} counter states. Pairing all child states at a union costs at most the square of this count. Each complete join has four independently chosen integers (two marked and two unmarked arrow counts), so at most (n+1)^4 transitions per state. Their arithmetic multipliers have polynomial bit length. Each state stores up to \binom{2K}{K} minor coefficients and is manipulated at the cost established in Section 4 with K=4k. These bounds give the claimed 2^{O(k log(k+2))}(n+1)^{O(k)} arithmetic-time upper bound times a polynomial in expression length.

For clarity, all integer intermediate values have polynomial bit size, not merely the final answer. An unweighted partial object has at most 8^n possibilities for S/roles, and at most (n+1)^n possibilities for its already chosen ordinary arrows (each source may remain open or choose one target); these crude bounds suffice. The coefficient of any monomial of its determinant polynomial is bounded in absolute value by n!2^n, since every individual determinant entry is one actual constant plus at most one Z variable, in the partial unweighted graph. Thus sums of coefficients have O(n log(n+1)) bits. Intermediate substitution and union arithmetic use only 2^{O(k log(k+2))} terms of polynomial-bit coefficients; if k>n, discard unused labels and bound K by O(n) at each node, or allow polynomial dependence on input k and expression size. Even without discarding, the logarithm of the algebraic term count is O(k log(k+2)), polynomial in the supplied encoding after ignoring unused declared labels.

For rational join weights, let L be the product of their denominators throughout the expression, of bit length at most the total input bit length. Every term has at most n directed edge factors (including chosen ordinary and actual determinant entries), even if a repeated graph edge appears in a directed 2-cycle. Therefore the common denominator L^n suffices for every partial table coefficient. Absolute numerators have polynomial bit length (bounded by the above combinatorial term count times products of at most n scaled edge numerators). Rational arithmetic with reduction, or explicit common-denominator operations within each node, remains polynomial-bit. Relabeling, determinant shifts and union operations as specified compute exact partial objects rather than artificially changing their weights. The same elementary bound applies to all intermediate arithmetic. This completes the proof of Theorem C.

### 5.1. Single-exponential treewidth algorithm with arbitrary rational edge weights

The matching-pair polynomial also has a direct determinant-square exterior formulation on a supplied tree decomposition, yielding a deterministic \(2^{O(w)}\operatorname{poly}(|I|)\) exact algorithm at width \(w\), even for arbitrary independently given rational edge weights. We give the formulation and transitions; the elementary paired exterior incidence identity is the same root-reduced mechanism underlying the earlier FVS/hyperforest paper [G], not claimed as a first general Grassmann tree identity.

Fix the root \(r_0\). For every vertex \(v\ne r_0\) introduce two anticommuting generators \(\bar\psi_v,\psi_v\) of an exterior algebra over \(\mathbb Q[z]\); all generators, including across the two families, anticommute and square to zero. Put both root generators identically zero. Fix a global vertex order and use the paired order \(\bar\psi_v,\psi_v\) for the two generators of each successive vertex. Orient every graph edge arbitrarily just to define its incidence difference, and for \(e=(u,v)\) put
\[
 a_e=(\bar\psi_u-\bar\psi_v)(\psi_u-\psi_v).
\tag{13}
\]
These degree-two elements are independent of the edge orientation and commute, as all homogeneous even-degree exterior elements commute. Let \(\mathcal T\) be extraction of the coefficient of the product of the paired generators at all nonroot vertices, in the fixed paired order. For any edge set \(F\),
\[
 \mathcal T\left(\prod_{e\in F}a_e\right)
   = \begin{cases}
       1,&F\text{ is a spanning tree},\\
       0,&\text{otherwise}.
     \end{cases}
\tag{14}
\]
Indeed \(a_e\) is homogeneous of degree two, so only \(|F|=n-1\) can contribute. Order its edges arbitrarily. Move every \(\psi\) incidence factor past the subsequent \(\bar\psi\) factors; this introduces sign \((-1)^{(n-1)(n-2)/2}\). The resulting product in the family-grouped basis has coefficient \(\det D_F^2\), where \(D_F\) is the square root-reduced incidence matrix with the fixed vertex and edge orders (transpose has the same determinant). Returning from the family-grouped top monomial to paired order introduces the same sign, so the coefficient is \(+\det D_F^2\). A connected tree has reduced incidence determinant \(\pm1\), by repeatedly expanding along a nonroot leaf row. If \(|F|=n-1\) and \(F\) is not a spanning tree, it is disconnected and a nonroot component's vertex indicator is a nonzero vector in the left kernel of \(D_F\). These prove (14), including \(n=1\) with the empty top monomial. No rank approximation is involved.

Consequently for arbitrary rational edge weights \(w_e\), (1) with tree product weights is exactly
\[
 \mathcal T\left[
  \sum_{F\subseteq E(G)}\ \sum_{M\subseteq F\text{ matching}}
       z^{|M|}\prod_{e\in F}(w_e a_e)\right].
\tag{15}
\]
The exterior operation removes all non-tree edge subsets, not just their total contribution. It is unaffected by the matching choices.

To evaluate (15), make a supplied tree decomposition nice, with empty outer bags, vertex introduction/forgetting, binary joins and one edge-introduction operation for each edge in a bag containing its endpoints. Such a conversion preserves bag width and is polynomial in the supplied input. At a bag \(B\) store an exterior polynomial in the \(2|B\setminus\{r_0\}|\) active generators, separately for each matching-occupancy subset \(Q\subseteq B\). The invariant is the sum of the products in (15) over all edge and matching choices already introduced, subject to at most one selected matching edge incident to a vertex, with the occupancy recorded by \(Q\) at bag vertices. Extract the paired coefficient at each already forgotten nonroot vertex, and leave all other active generators in the fixed global paired order. Store also the ordinary univariate polynomial in \(z\) (degree at most \(\lfloor n/2\rfloor\)).

At a vertex introduction its occupancy is zero, and it has not appeared in any already introduced edge of that branch; add it with no exterior generator inserted yet. At an edge introduction \(e=uv\) choose one of three disjoint alternatives: absent, leaving the entry unchanged; present but not in \(M\), multiplying by \(w_e a_e\); or present in \(M\), permitted if both endpoints have occupancy zero, setting their occupancies to one and multiplying by \(z w_e a_e\). This includes the root in the occupancy test, although its exterior generators are omitted. At a forget node, extract the coefficient containing both generators for the vertex if it is not \(r_0\), removing that pair, and sum its two occupancy alternatives; no later edge can meet that forgotten vertex. For the root forget simply sum its occupancy alternatives. The sign in the extraction is exact: moving the two active generators of a vertex as a pair past any other ordered generators has positive sign, and one-variable or zero-variable terms are discarded when extracting that vertex's top pair. At a binary join, edge sets already introduced in the two child subtrees are disjoint; multiply the exterior polynomials and accept only disjoint child occupancy subsets, taking their union. This correctly permits at most one matching incidence across both child sides. A forgotten vertex not in the join bag belongs to at most one child subtree, by the connected-occurrence property; thus no matching-occupancy conflict involving it can appear in the other child. Extracting its paired coefficient before the product likewise commutes with multiplication by a term involving only the other child's generators, since the pair has even degree. These facts justify the invariant under both forgetting and joining, including all exterior signs. At the final empty bag the result is precisely (15).

There are at most \(4^{w+1}\) exterior monomials and \(2^{w+1}\) occupancy masks at any bag. Naive signed multiplication and joining all pairs of monomials and masks already cost \(2^{O(w)}\) operations per node with polynomial cost for the univariate degree table. No fast matrix multiplication or randomized isolation is necessary. Weighted rational bit bounds follow directly from (15): every selected edge occurs at most once in a partial product; its numerator and denominator contribute at most their input bit lengths, so the product of all input denominators is a common denominator for every partial coefficient. Each selected edge factor has at most four exterior terms; the sum runs over at most \(3^{|E|}\) choices. Thus numerator magnitudes have logarithm polynomial in input size, and the exact arithmetic is polynomial-bit. The perfect-matching coefficient again counts actual matchable spanning trees because the perfect matching of any tree is unique.

## 6. Sources and scope

[V] L. G. Valiant, The complexity of computing the permanent, Theoretical Computer Science 8 (1979), 189–201. Counting perfect matchings in a balanced bipartite graph is the binary permanent. This is the classical #P-hard antecedent.

[O] Yoshio Okamoto, Ryuhei Uehara and Takeaki Uno, Counting the Number of Matchings in Chordal and Chordal Bipartite Graph Classes, author PDF https://dopal.cs.uec.ac.jp/okamotoy/PDF/matchchordal.pdf . Actual Theorem 3 (printed p.7) gives the elementary clique-completion reduction for perfect matching counting in split graphs, and Theorem 6 (printed p.9) gives #P-completeness for chordal bipartite graphs by interpolation. Both are used as prior; our task is counting the trees that contain matchings.

[B] Kristóf Bérczi, Tamás Király, Yusuke Kobayashi, Yutaro Yamaguchi and Yu Yokoi, Finding Spanning Trees with Perfect Matchings, Discrete Applied Mathematics 371 (2025), 137–147, actual arXiv:2407.02958v2 https://arxiv.org/abs/2407.02958 . The optimization problem and its weighted hardness results are distinct and credited.

[Z] Jinqiu Zhou, Danyi Li and Weigen Yan, Counting matchable spanning trees of join graphs, Applied Mathematics and Computation 512 (2026), 129772, DOI 10.1016/j.amc.2025.129772, actual source https://www.sciencedirect.com/science/article/pii/S0096300325004977 . The directly accessible article text states Theorem 1.1 for G joined with an equal-size empty graph, Theorem 1.3 for complete split graphs, Corollary 1.2 for complete bipartite graphs, and Lemma 2.1 (attributed to Li and Yan) giving precisely (2). All these formulas and the Simion 1984 complete-graph formula are antecedents. We extend the contraction method by introducing forced matching blocks whose Laplacian spectrum allows recoverable polynomial interpolation for arbitrary source matching counts.

[CM] Radu Curticapean and Dániel Marx, Tight conditional lower bounds for counting perfect matchings on graphs of bounded treewidth, cliquewidth, and genus, SODA 2016, pp.1650–1669, actual author PDF https://www.cs.bme.hu/~dmarx/papers/curticapean-marx-soda2016-permanent.pdf . Theorems 1.3 and 1.4 (pp.1650–1651) and immediately following text give the known #PerfMatch width results, explicitly conditional for the fine-grained exponent. Our reduction only transfers them and establishes the unconditional oracle implication separately.

[F] Blake Stone, exact bounded-clique-width forest-counting methods, January 1, 2027, immutable proof https://github.com/blakestone-x/math/blob/b66d2640da20c9a704a542eda245767a7fa975ec/Graph-Theory/OkamotoGimenezHlinenyNoy-ForestCountingBoundedCliqueWidth-ExactPolynomialTime-ExteriorLabelMinors-20270101/paper.pdf ; bicircular Tutte-polynomial companion, January 2, 2027, immutable proof https://github.com/blakestone-x/math/blob/30be1ff2f8c41ef8b124f82bf957bb06bd544efb/Graph-Theory/GimenezNoyHlineny-BicircularMatroidTuttePolynomial-BoundedCliqueWidth-ExactSignedForestMarkedComponentAlgorithm-20270102/paper.pdf . The exterior-minor machinery of Section 4 is recalled with a full proof to avoid a black-box gap, not presented as independently new. The present directed-cycle/matching incidence formulation and forced-block hardness are the new scope.

[G] Blake Stone, exact single-exponential feedback vertex set and hyperforest counting, immutable earlier paper https://github.com/blakestone-x/math/tree/8877190209afc5e7369208f2b055854409b140a4/Graph-Theory/MannensNederlofCaracciolo-ExactFeedbackVertexSetHyperforestCounting-SingleExponentialWidth-CliffordExteriorDP-20270102 . The paired exterior incidence, variable projection and treewidth gluing methodology are earlier tools; Section 5.1 applies them with matching flags and arbitrary rational tree weights.

This paper concerns exact counting and polynomial evaluation. It makes no general approximation-hardness, planar hardness, or arbitrary edge-weight bounded-clique-width optimization claim. The exact binary arithmetic and source-to-query transformation are part of the proof. The independent current-source and live registry gate on January 2, 2027 checked WRS 14,045 and AIRR 5,322 complete records for matchable spanning tree and perfect matching in spanning tree aliases, finding no exact matching complexity result. Earlier special join counts and matching-contraction identity [Z], fixed matching counting hardness [O,V,CM] and own exterior methods [F,G] are explicitly credited. The Director's broad own-repository check at 7b5a735 found no matching PMST path. The Director independently returned HARD on the exact 49,584-byte integrated source, reconstructing both forced-block Laplacian spectra and interpolation, sharp diameter easy and hard regimes, signed directed matching roles/cycle cancellation, singular determinant minor basis and all clique-expression counters, weighted root-reduced paired incidence sign and exact joining/forgetting. No mathematical changes after that audit.

Independent exact V8 diagnostic `MatchableSpanningTrees-ExactForcedBlocksAndSignedRolesDiagnostic-20270102.js` (4,613 bytes): PASS on 75 full signed-role versus direct tree-matching polynomial comparisons (all labeled simple graphs of orders 1 through 4), 130 general forced-block query evaluations, and 175 bipartite forced-block query evaluations. The latter independently enumerate actual perfect matchings of each query graph and compute contraction Laplacian cofactors by exact Bareiss determinants, then verify both the normalization and leading-coefficient finite differences. The proof does not rely on these finite checks. Discovery peer cold HARD on the frozen 39,832-byte mathematical manuscript, including both complete Laplacian spectra, width and role determinant interface, exact incidence transitions and bit bounds. The only mathematical addition after that audit was §5.1, independently cold HARD both by discovery (the exact 6,717-byte delta) and by the prior reviewer, who also reconstructed the full 39,832-byte core. The weighted paired exterior sign, root-reduced incidence rank, matching occupancy and even paired-forget operations were explicitly checked by both; no subsequent mathematical edits.

The additional exact diagnostic `MatchableSpanningTrees-TreewidthExteriorMatchingMaskDiagnostic-20270102.js` (2,591 bytes) verifies the paired exterior weighted sum of Section 5.1 against independent direct enumeration of tree/matching pairs, with signed integer edge weights and both end-only and earliest possible paired-forget operations, on all labeled simple graphs of orders one through four. PASS on all 150 checks. This is a finite regression, not a substitute for the general exterior proof.
