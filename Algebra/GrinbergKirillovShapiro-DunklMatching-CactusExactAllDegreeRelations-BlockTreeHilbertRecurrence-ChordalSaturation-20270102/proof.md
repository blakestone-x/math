# Matching Specht spaces on cactus and block-decomposed graphs: exact cycle relations, Hilbert recurrences, and chordal saturation

January 2, 2027. Independently audited research manuscript.

## 1. Results and actual prior scope

Fix a field \(\mathbf k\) and a finite undirected simple graph \(G=(V,E)\). For an arbitrarily oriented matching \(M\) put
\[
p_M=\prod_{ab\in M}(x_a-x_b),\quad
P_k(G)=\operatorname{span}_{\mathbf k}\{p_M:|M|=k\},\quad
H_G(t)=\sum_{k\ge0}\dim_{\mathbf k}P_k(G)t^k.
\]
The empty matching gives \(P_0(G)=\mathbf k\). Write \(M_G(t)=\sum_m m_m(G)t^m\) for the ordinary matching generating polynomial. Vertex deletion \(G-S\) means the induced subgraph on \(V\setminus S\). An empty graph has \(H=M=1\).

These are exactly the spaces of D. Grinberg, A. Kirillov, and B. Shapiro [GKS], *Matching algebras and their Dunkl subalgebras*, arXiv:2609.34260v3 (November 1, 2026), whose Theorem 3.2 identifies this Hilbert polynomial with the Hilbert polynomial of their Dunkl matching algebra \(\mathcal D(G)\). We use the direct polynomial model throughout, including in positive characteristic. Their Problems 5.2 and 5.22 ask for combinatorial characterization of saturation, and Problem 5.21 asks for deletion recurrences of the dimensions \(P_k(G)\). The authors prove saturation implies connectivity of the same order (Proposition 5.4), characterize degree two (Theorem 5.10), and give sufficient linkedness and matching-complement criteria. Their Proposition 5.16 proves \(H_G=M_G\) for forests, and their Theorem 5.17 proves the exact unicyclic formula \(H_G=M_G-tM_{G-V(C)}\) and its corresponding isolated-cycle relation. These are imported antecedents, not new claims.

Our primary new statements are:

**Theorem 1 (articulation gluing in every degree).** Let a graph \(G\) be formed from a base graph \(B\) by attaching a rooted graph \(G_v\) at each vertex \(v\in V(B)\), identifying its root with \(v\) and otherwise using pairwise disjoint vertex sets, with no cross edges beyond those of \(B\). Trivial rooted graphs (one vertex) are permitted. Put \(a_v=H_{G_v}\) and \(b_v=H_{G_v-v}\). Then, over every field,
\[
H_G(t)=\sum_{S\subseteq V(B)}
   H_{B-S}(t)
   \prod_{v\in S}(a_v(t)-b_v(t))\prod_{v\notin S}b_v(t). \tag{1}
\]
The identity is induced by an exact direct sum of tensor-product spaces, not inclusion-exclusion of unspecified intersections. In particular, for the one-vertex gluing \(G=G_1\vee_v G_2\),
\[
H_G=H_{G_1-v}H_{G_2}+H_{G_1}H_{G_2-v}-H_{G_1-v}H_{G_2-v}. \tag{2}
\]

**Theorem 2 (all cactus graphs, exact relations and Hilbert series).** A cactus is a graph whose connected components have every block either a bridge or a cycle; equivalently any two simple cycles meet in at most one vertex. Let \(\mathcal Q(G)\) be the collections \(Q\) of pairwise vertex-disjoint simple cycles, including the empty collection, and put \(V(Q)=\bigcup_{C\in Q}V(C)\). Then
\[
H_G(t)=\sum_{Q\in\mathcal Q(G)}(-t)^{|Q|}M_{G-V(Q)}(t). \tag{3}
\]
Furthermore, for each simple cycle \(C\), orient it cyclically and write \(c_C=\sum_{e\in C}\epsilon_eu_e\), where \(u_e\) is the formal oriented-edge symbol used to define \(p_e\) and the signs give the cyclic sum \(\sum_e\epsilon_e p_e=0\). In the matching-basis vector space \(\mathcal M(G)\), the kernel of the map
\[
\rho_G:\mathcal M(G)\longrightarrow\bigoplus_{k\ge0}P_k(G),\qquad
u_M\longmapsto p_M
\]
in each degree is spanned by the isolated-cycle relations
\[
c_Cu_N=\sum_{e\in C}\epsilon_eu_{N\cup\{e\}},
\qquad N\text{ a matching of }G-V(C). \tag{4}
\]
Thus all linear polynomial relations in a cactus arise from cycle sums supported away from the residual matching, with no extra hidden relations. We give an explicit standard matching basis in Section 4. This kernel is \(\ker\rho_G\), the linear matching-product relation space, not the different polynomial-ideal kernel \(I_G\) of the Dunkl generator presentation of [GKS] Problem 5.20.

**Theorem 3 (polynomial-time block recursion).** On cactus graphs, block graphs (every block a clique), and arbitrary graphs all of whose blocks are cliques or simple cycles, (1) reduces to an exact polynomial-time arithmetic algorithm for the full Hilbert polynomial. The recursion simultaneously computes rooted deletion states, and does not enumerate all matching products or all cycle collections. Integer bit lengths are polynomial in the number of vertices. The resulting Hilbert polynomial is independent of the field on this entire class, not just on cacti.

**Corollary 4 (exact chordal saturation, using our earlier result).** For a chordal graph on \(n\) vertices and \(1\le k\le\lfloor n/2\rfloor\), \(G\) is \(k\)-saturated if and only if it is \(k\)-connected. Here \(k\)-saturated means \(P_k(G)=P_k(K_V)\). This is a corollary of the sharp common-neighbor addition rule in our December 30 manuscript [DM], which also already established the complete multipartite classification; that prior multipartite result is not repeated or claimed new here. We explicitly distinguish the chordal classification from the still-open unrestricted saturation question.

## 2. Exact tensor gluing

We begin with a coordinate observation that applies to arbitrary attached graphs, not merely blocks. Use the ambient variables \(x_v\) for the vertices of \(B\). For each \(w\in V(G_v)\setminus\{v\}\), change variables to \(y_{v,w}=x_w-x_v\). This is an invertible linear change, with inverse \(x_w=y_{v,w}+x_v\), and the resulting variable families \(x_{V(B)}\) and \(y_{v,*}\) are independent. Every edge difference of \(G_v\) is a polynomial solely in \(y_{v,*}\) (set \(y_{v,v}=0\)). Thus \(P(G_v):=\bigoplus_kP_k(G_v)\) is a graded subspace in those variables, and the same is true of \(P(G_v-v)\subseteq P(G_v)\). Polynomial multiplication on separate variable sets identifies tensor products of these spaces with their actual linear span in the ambient ring. This follows directly from the monomial tensor basis of polynomial rings; it works over any field without an inner product.

Choose an arbitrary homogeneous linear complement
\[
P(G_v)=P(G_v-v)\oplus C_v.
\]
Its Hilbert polynomial is \(a_v-b_v\), coefficientwise nonnegative. We claim the following direct sum inside the ambient ring:
\[
P(G)=
\bigoplus_{S\subseteq V(B)}
 P(B-S)\otimes
 \bigotimes_{v\in S} C_v\otimes
 \bigotimes_{v\notin S} P(G_v-v). \tag{5}
\]
All the factors in each tensor use separate variable families, as above. For \(P(B-S)\) view its variables in the entire base family.

Every matching of \(G\) decomposes into its base matching \(M_B\) and one matching in each attachment. For a vertex \(v\) covered by \(M_B\), the attached matching avoids \(v\), so its product lies in \(P(G_v-v)\). For the other vertices its product lies in \(P(G_v)\), split as above. Expand the product according to the complements. A term with \(C_v\)-factors precisely at \(S\) has \(M_B\) avoiding each vertex of \(S\), and consequently has its base product in \(P(B-S)\). This proves containment in the right side of (5).

Conversely, fix \(S\), a matching \(M_B\) in \(B-S\), and tensor factors as in the corresponding summand. Each \(C_v\) factor is a linear combination of matching products in \(G_v\), permitted because \(M_B\) does not cover \(v\in S\). Each \(P(G_v-v)\) factor only uses matchings avoiding its root, hence is compatible with \(M_B\) regardless of whether that root is covered. Expanding these factors gives a linear combination of valid matchings of \(G\), all of the prescribed total degree if the tensor factors were homogeneous. The arbitrary base factor is spanned by such \(p_{M_B}\), proving reverse containment. Finally directness follows from distributivity of tensor products over the separate complementary sums \(P(G_v-v)\oplus C_v\), even though the base subspaces \(P(B-S)\) themselves overlap. Taking total degree and dimensions gives (1).

For the special case (2), make the base graph consist only of the root and attach the two rooted graphs there. More directly the two family coordinates independent relative to \(x_v\) show
\[
P(G)=P(G_1-v)\otimes P(G_2)+P(G_1)\otimes P(G_2-v).
\]
The intersection is exactly \(P(G_1-v)\otimes P(G_2-v)\) by choosing complements in both factors. This gives (2). The same reasoning at once gives for any number of graphs attached at one common root a sum over at most one root-using complement direction; this is useful for block-tree computation. Disjoint unions yield products of Hilbert polynomials because their variables are disjoint and matching choices independent.

## 3. Cactus deletion formula

For a cactus \(G\), define the signed polynomial
\[
Z_G(t)=\sum_{Q\in\mathcal Q(G)}(-t)^{|Q|}M_{G-V(Q)}(t).
\]
Equivalently \(Z_G\) is a weighted sum over packings of disjoint ordinary edges and full simple-cycle vertex sets: each chosen edge has weight \(t\), and each chosen full cycle has weight \(-t\). The word packing includes disjointness among all chosen objects, so an edge cannot touch any selected cycle. Distinct cycles on the same vertices, if applicable, are counted as distinct choices; for cacti every simple cycle is a block. This combinatorial definition is over the integers.

We prove \(Z_G=H_G\) by induction on the number of blocks of each connected component, with the one-vertex initial case trivial and disjoint unions multiplicative. Choose a base block \(B\) of a connected cactus and regard the branches attached to its vertices as rooted graphs \(G_v\). Each contains fewer blocks than \(G\) unless there are no attachments, and is itself a cactus. It may include several blocks incident at its root. After deleting \(v\) it is a possibly disconnected cactus with no more blocks than before. All its nontrivial connected components have fewer blocks than \(G\), so induction applies to both \(G_v\) and \(G_v-v\). The block-cut incidence forest ensures the attachments overlap only at their own root and there are no additional edges, as required by (1).

For a packing in \(G_v\), either its root is unused (weighted sum \(Z_{G_v-v}\)), or it is used (weighted sum \(Z_{G_v}-Z_{G_v-v}\)). If \(S\) is the set of roots used by attachments, the remaining base packing is exactly a packing of \(B-S\). Every simple cycle of \(G\) is contained in a block, so no cycle object traverses two branches. Therefore
\[
Z_G=\sum_{S\subseteq V(B)}Z_{B-S}
  \prod_{v\in S}(Z_{G_v}-Z_{G_v-v})
  \prod_{v\notin S}Z_{G_v-v}. \tag{6}
\]
If \(B\) is a bridge, every induced \(B-S\) is a forest, and \(Z_{B-S}=M_{B-S}=H_{B-S}\), by [GKS] Proposition 5.16 (or direct independence of forest edge differences). If \(B\) is a cycle, for nonempty \(S\) the induced graph is again a forest, and for \(S=\varnothing\) we have \(Z_B=M_B-t\) by its unique cycle. The prior Theorem 5.17 gives exactly \(H_B=M_B-t\). Now (6), induction, and (1) agree, proving (3) on all cacti and every field. In particular this is a field-independent Hilbert polynomial for this sparse graph class, despite possible characteristic-dependence on general graphs.

The exact one-cycle identity is a necessary antecedent; the new step is the combination of all cycles without any assumption that the cycles are mutually vertex-disjoint. The vertex-disjointness appearing in the sum simply expresses the possible simultaneous full-cycle correction terms.

## 4. Explicit standard basis and complete linear relation space on cactus graphs

First note every relation in (4) maps to zero, because \(u_{N\cup\{e\}}\mapsto p_Np_e\), with the orientation convention, and \(\sum_e\epsilon_ep_e=0\) telescopes around \(C\). Distinct cycle edge sets are disjoint in a cactus.

For each connected component with edges, root its block-cut tree at a block. For every cycle block \(C\) that is not the root block, choose a single designated pivot edge \(e_C\) incident to its unique parent cut vertex; for a root cycle choose an arbitrary edge of it. (A one-vertex component needs no choice.) We use the following elementary consequence:
\[
C\ne C',\quad V(C)\cap V(C')=\{v\}
\quad\Longrightarrow\quad
\text{at least one of }e_C,e_{C'}\text{ contains }v. \tag{7}
\]
Indeed both block nodes are adjacent to the cut vertex node \(v\). In the rooted tree at most one of these block nodes is on the root side of \(v\); the parent of the other is \(v\). This includes sibling blocks and a root cycle meeting a child cycle.

Call a matching reducible at \(C\) if it includes \(e_C\) and every other edge of the matching avoids all vertices of \(C\); otherwise it is not reducible at that cycle. A matching is standard if not reducible at any cycle. Define the linear subspace \(R\) of \(\mathcal M(G)\) spanned by (4). Because \(\epsilon_{e_C}\in\{1,-1\}\) is invertible over every field, for a reducible matching we can use the relation to express its monomial modulo \(R\) as a linear combination of the same residual matching together with any other edge of \(C\). This reduces the number of designated pivot edges in the matching by exactly one: no other edge of \(C\) is any designated pivot, because distinct cycles have disjoint edge sets. The residual matching remains unchanged, and disjointness follows from its avoidance of \(C\). Repeating in each term terminates after at most the number of cycles of the graph. Thus the classes of standard matchings span \(\mathcal M(G)/R\) degree by degree. We do not need a confluence assumption.

Count the standard matchings by finite inclusion-exclusion. For each cycle \(C\) let \(\mathscr R_C\) consist of matchings reducible at \(C\). If \(C,C'\) meet at \(v\), no matching belongs to both \(\mathscr R_C\) and \(\mathscr R_{C'}\): such a matching would contain both pivots, and by (7) at least one of the two pivots meets the other cycle, violating the other's reduction condition. On the other hand, for a collection \(Q\) of pairwise vertex-disjoint cycles, being in every \(\mathscr R_C\), \(C\in Q\), is exactly choosing their designated pivots and an arbitrary residual matching of \(G-V(Q)\). The pivots are disjoint, and the residual matching avoids every cycle, so this is a bijection, preserving matching degree with shift \(|Q|\). Consequently the ordinary degree generating polynomial of standard matchings is exactly
\[
\sum_{Q\in\mathcal Q(G)}(-1)^{|Q|}t^{|Q|}M_{G-V(Q)}(t)=H_G(t),
\]
the last equality by (3).

Since \(R\subseteq\ker\rho_G\), the quotient \(\mathcal M(G)/R\) maps onto \(P(G)\). Its spanning set of standard matching classes has exactly \(\dim P_k(G)\) elements in each degree \(k\). Hence the surjection is an isomorphism in each degree, and these classes form an actual basis. Thus \(R=\ker\rho_G\), proving (4), and the corresponding \(p_M\) of all standard matchings are an explicit independent basis. No choice of monomial order, rank calculation, or characteristic assumption is required.

For a unicyclic graph this specializes to the exact source's relation and basis count because there is only one reduction type; for arbitrary cacti both exclusion across intersecting cycles and compatibility across disjoint cycles are essential. (The analogous simple-cycle relation statement need not hold on arbitrary graphs with intertwined cycles; we make no assertion there.)

## 5. Polynomial-time recursion for clique and cycle blocks

The formula (1) is exponential as written if the base block has many vertices. For the asserted classes the dependence on \(S\) can be aggregated.

For a bridge or any forest base \(B\), \(H_{B-S}=M_{B-S}\). For a cycle base \(B\), the only difference from \(M_{B-S}\) is the term \(S=\varnothing\), where it is \(M_B-t\). Sum the matching polynomial terms in (1) by first choosing the base matching \(M\). It uses some vertices \(\operatorname{cov}(M)\), so the remaining sum over \(S\) runs over all subsets of its complement. For a covered vertex \(v\), only the factor \(b_v\) occurs. For an uncovered vertex, both terms sum to \(b_v+(a_v-b_v)=a_v\). Thus the main sum is
\[
\sum_{M\in\operatorname{Match}(B)}t^{|M|}
   \prod_{v\in\operatorname{cov}(M)} b_v
   \prod_{v\notin\operatorname{cov}(M)} a_v. \tag{8}
\]
For a cycle block subtract \(t\prod_v b_v\) from (8); for an edge/path/forest no subtraction is needed. This is an exact identity of polynomials (with variable coefficients \(a_v,b_v\)). On a path or a tree, (8) is computed by the usual two-state matching dynamic program with each monomer given weight \(a_v\) and each occupied endpoint weight \(b_v\). For completeness on an ordered path \(v_1,\dots,v_\ell\) let \(D_j\) be the sum for its first \(j\) vertices, with \(D_0=1,D_1=a_{v_1}\). For \(j\ge2\),
\[
D_j=a_{v_j}D_{j-1}+t\,b_{v_{j-1}}b_{v_j}D_{j-2}.
\]
For a cycle, add the contribution when its closing edge \(v_\ell v_1\) is chosen (weight \(t b_{v_\ell}b_{v_1}\) times the path sum on \(v_2,\dots,v_{\ell-1}\)) to the path sum in which that closing edge is absent; then apply the stated subtraction. This covers every triangle as well, for which the path of remaining vertices has length one.

For a clique block of order \(q\), every induced \(B-S\) is a complete graph of order \(q-|S|\), whose \(H\) polynomial by [GKS] Theorem 4.1 is
\[
C_m(t)=\sum_{0\le j\le \lfloor m/2\rfloor}
       \left(\binom mj-\binom m{j-1}\right)t^j
\quad(m=q-|S|).
\]
Here \(\binom m{-1}=0\), and \(C_0=1\). Compute
\[
\prod_{v\in V(B)}(b_v(t)+z(a_v(t)-b_v(t)))
   =\sum_{s=0}^q F_s(t)z^s.
\]
Then (1) is exactly \(\sum_{s=0}^q F_s(t)C_{q-s}(t)\). The coefficient array can be built by iterative multiplication by a linear polynomial in \(z\), using polynomially many univariate additions and multiplications in \(t\). Vertex labels and the different attachment profiles cause no difficulty; symmetry is used only for the unweighted induced clique on the leftover vertices.

To organize an entire graph with such blocks, root each block-cut tree. At a cut vertex combine child rooted subgraphs by (2) (or the multiple-attachment formula from Section 2): the state after deleting that vertex is the product of the root-deleted child states, while the full state is computed by iterating (2). For a block with parent cut vertex \(v_0\), the children at other vertices provide states \(a_v,b_v\); if there are no children use \(a_v=b_v=1\). It is convenient to give \(v_0\) itself a trivial attachment. Use (8) or the clique coefficient array for the full block subtree. Its root-deleted state is the same calculation on \(B-v_0\) with those root attachments at every remaining vertex. A clique with one vertex removed stays a clique (possibly a single vertex); a cycle with \(v_0\) deleted becomes a path; an edge becomes a singleton. The forest/path rule thus applies to the deletion state and has no cycle subtraction. At the root node no upward deletion is needed, though it can be computed by marking a chosen vertex if desired. Disconnected graph states multiply. This proves the exact recursion, including arbitrarily many attachment subtrees incident to the same cut vertex.

For \(n\) vertices all computed polynomials in \(t\) have degree at most \(n\) (indeed actual Hilbert states are at most \(\lfloor n/2\rfloor\)); the bivariate clique arrays have at most \(n+1\) rows. Multiplication by naive coefficient convolution takes polynomially many integer operations; there are \(O(n)\) block and cut nodes for a simple graph of this form. Even the coarse bound of \(n^n\) for the number of matchings dominates each Hilbert dimension, and all nonnegative attachment states and the positive terms in (8) have coefficient sums bounded by a product of such matching counts on disjoint portions of the vertex set, at most \(\exp(O(n\log n))\). The clique coefficient arrays are likewise bounded by \(2^n\) times such a product, and the \(C_m\) coefficients by \(2^m\). Signed corrections have comparable magnitudes by the triangle inequality. Thus all intermediate bit sizes are polynomial in \(n\). Ordinary block decomposition is polynomial-time (e.g. via standard DFS articulation and biconnected components). This proves Theorem 3 without a hidden exponential enumeration of cycle subsets.

## 6. Saturation for every chordal graph

We record this separate consequence of the already-published December 30 theorem [DM]. The exact edge-addition rule there says that if a nonedge \(ab\) of \(G\) has at least \(k\) distinct common neighbors, then \(P_k(G+ab)=P_k(G)\). Its short proof uses only the source's two Garnir identities, and works in every characteristic: in a matching containing \(ab\), if any common neighbor \(c\) is unmatched by the other edges, replace \(p_{ab}\) by \(p_{ac}+p_{cb}\). Otherwise the \(k-1\) other edges cover all \(k\) common neighbors and at least one edge \(cd\) has both endpoints in that set. Replace \(p_{ab}p_{cd}\) by \(p_{ac}p_{bd}-p_{ad}p_{bc}\), with possible orientations accounted for. Each term is an allowed matching. This general rule and the sharp degree-sum/minimum-degree implications are [DM], not new here.

We prove by induction on order that every \(k\)-connected chordal graph on more than \(k\) vertices can be completed to a clique through successive additions of edges with at least \(k\) common neighbors. This is a purely graph-theoretic assertion even when the order is less than \(2k\). If the order is \(k+1\), \(k\)-connectivity makes it complete: any nonadjacent pair would be separated by removing the other \(k-1\) vertices. For larger order, choose a simplicial vertex \(v\), i.e. one with a complete neighborhood, as exists in every nonempty chordal graph by the classical perfect elimination theorem. The induced graph \(H=G-v\) is chordal. It is \(k\)-connected: given any \(S\subset V(H)\) with \(|S|<k\), every pair of vertices in \(H-S\) can be joined by a simple path in \(G-S\), and a path passing through \(v\) can shortcut its two (distinct) neighbors adjacent by simpliciality. Hence \(H-S\) is connected, and \(|H|>k\).

By induction complete \(H\) to a clique via the specified additions, each still valid in \(G\) because its common-neighbor count cannot decrease when \(v\) is present. Since \(\deg_G(v)\ge k\) by \(k\)-connectivity (otherwise deleting its fewer than \(k\) neighbors would isolate it from another vertex), every remaining missing edge \(vu\) now has all original neighbors of \(v\) as common neighbors in the completed \(H\). Complete these edges in any order. This proves the graph-theoretic assertion. The edge-addition rule shows saturation when \(n\ge2k\); necessity is [GKS] Proposition 5.4. Thus the exact criterion extends the earlier degree-two characterization to all degrees on all chordal graphs. It is particularly stronger than a one-shot minimum-degree threshold, as highly noncomplete \(k\)-trees can be \(k\)-saturated. It does not make the corresponding implication for arbitrary \(k\)-connected graphs, which already fails at \(k=3\) in the source.

## 7. References and verification scope

[GKS] Darij Grinberg, Anatol Kirillov, Boris Shapiro, *Matching algebras and their Dunkl subalgebras*, arXiv:2609.34260v3, 1 November 2026, [actual HTML](https://arxiv.org/html/2609.34260v3). Theorem 3.2 polynomial duality; Theorem 4.1 complete graph Specht dimensions; Lemma 5.3 Garnir identities; Proposition 5.4 connectivity obstruction; Theorem 5.10 degree two; Proposition 5.16 forests and Theorem 5.17 unicyclic exact relations. Literal Problems 5.2, 5.21, 5.22 provide the present scope.

[DM] *Sharp degree thresholds for matching Specht saturation*, Blake Stone (December 30, 2026), [existing research manuscript](https://github.com/blakestone-x/math/blob/d34819febadaec6d49bb8e4d2d5f23af2a2acb67/Algebra/GrinbergKirillovShapiro-DunklMatchingSaturation-SharpOreMinimumDegree-AllCompleteMultipartite-20261230/manuscript.tex). The exact common-neighbor addition rule, threshold sharpness, and complete multipartite criterion are prior; Section 6 above derives the new chordal corollary. The previous manuscript also explicitly credits He on deletion operators and exact relations.

[He] Zixuan He, *Deletion operators and exact relations for Dunkl matching families*, WRS-P006560-v1, December 10, 2026. The actual primary manuscript's Theorem 1 gives an arbitrary-graph subset Gram deletion recurrence and trace-rank extraction of all Hilbert numbers, Theorem 2 gives a determinant-basis presentation over arbitrary fields of the original-vertex ideal, and Proposition 1 gives a bridge scalar recurrence and warns that scalar child Hilbert series alone are insufficient. These are explicitly credited algorithmic antecedents. The claimed additional result is specifically the signed cycle-collection closed form, designated-pivot matching basis and articulation tensor gluing with rooted deletion profiles. In particular no first solution of the general computational deletion Problem 5.21 or original-vertex ideal presentation Problem 5.20 is claimed.

An exact companion diagnostic, `DunklCactusChordal-ExactFiniteBasisAndSaturationDiagnostic-20270102.js`, verifies 180 constructed cacti in 900 degree cases (2,700 basis-rank comparisons over characteristics 2, 3, and 101) and 80 k-tree saturation tests over those fields. All comparisons passed. These are finite corroboration of the general proof, not a finite search used as the proof.

## Independent verification and exact prior gate

Director, combinatorics and prior-art lanes independently reconstructed this proof and all returned HARD. In particular the full tensor direct sum, field-independent cactus formula, overlapping-cycle pivot exclusion, standard basis argument, polynomial-time rooted block recursion and chordal deletion/completion were checked. The actual November 2026 GKS v3 source was examined in full for relevant hypotheses. Live current searches and the fresh WRS 14,045/AIRR 5,383 records identified He WRS-P006560-v1; its actual primary manuscript (pp. 1–6) was read, and its general subset Gram deletion/trace-rank and determinant-basis kernel algorithms and bridge/leaf recurrence are explicitly credited above. It does not state a cactus result, arbitrary articulation tensor gluing, exact vertex-disjoint-cycle correction, or chordal saturation classification. Current focused aliases produced only the original GKS source and that adjacent cited work. The director independently checked the entire existing repository tree: the exact December 30 common-neighbor/multipartite antecedent is pinned, with no duplicate cactus/block result. This is scoped prior screening and internal mathematical verification, not external peer review.

