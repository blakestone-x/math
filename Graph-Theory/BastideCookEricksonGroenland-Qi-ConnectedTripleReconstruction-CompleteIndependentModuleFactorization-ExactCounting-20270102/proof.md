# Complete factorization of all labeled graph realizations from connected triples

## Scope and main result

A finite simple undirected labeled graph (G=(V,E)) determines the set (T_3(G)) of 3-element subsets inducing a connected subgraph, equivalently containing at least two edges. Bastide, Cook, Erickson, Groenland, van Kreveld, Mannens and Vermeulen [B] gave a 2-SAT recognition and reconstruction algorithm and polynomial-delay enumeration. Qi [Q] characterized uniquely reconstructible graphs (Theorem 4.12, six families) and explicitly asked in Section 5 for other equivalent characterizations. We answer that question with a much simpler module criterion and, more generally, a full decomposition of every fiber of the map (G\mapsto T_3(G)). We treat arbitrary graphs, not only connected graphs, and labeled rather than unlabeled reconstruction.

A nonempty subset (M\subseteq V) is a **module** if every vertex outside it is adjacent to all or none of it. Call a module with at least two vertices admissible if its induced graph is one of:
* a matching with possibly isolated vertices (type M);
* the complement of a matching with possibly isolated vertices (type A);
* a four-vertex path (type P).

For a two-vertex module both M and A apply; choose M in this case. No larger module can be both M and A, as its internal degree plus internal nondegree at each vertex is at least two, and the three-vertex simultaneous case would require every vertex to have degree one, impossible.

**Theorem 1.** Let (G) realize a specified triple system, and let \(\mathcal M\) denote its inclusion-maximal admissible modules. They are pairwise disjoint. Every graph (H) with (T_3(H)=T_3(G)) is obtained uniquely by fixing all edges outside the internal pairs of these modules and making the following independent choices inside each:
* M: any matching on the labeled module vertices;
* A: the complement of any matching on those vertices;
* P: either of two labeled paths, the original path (1-2-3-4) or (1-3-2-4), with these names taken in the original path order.

Conversely, all such choices give realizations.

In particular the triple system determines a direct product description of all labeled realizations. If (a_m) denotes the number of matchings on the complete graph on (m) labeled vertices, with (a_0=a_1=1) and (a_m=a_{m-1}+(m-1)a_{m-2}), the exact number is
\[
 2^{|\{M\in\mathcal M:\operatorname{type}(M)=P\}|}
 \prod_{M\in\mathcal M:\operatorname{type}(M)\in\{M,A\}}a_{|M|}.
\]
There is a polynomial-time algorithm to recognize the triple system, compute this decomposition from it, count and exactly sample its realizations; indeed one possible implementation computes the modules in (O(n^4)) graph operations, after 2-SAT. Exact edge-count and degree-sequence distributions, and arbitrary rational additive edge-cost optimization, follow explicitly.

**Corollary 2 (alternative characterization asked in Qi §5).** A finite simple graph is uniquely reconstructible on its given labels from its connected triples if and only if (i) it has no twins, meaning no distinct (u,v) with (N(u)\setminus\{v\}=N(v)\setminus\{u\}), and (ii) it has no module inducing a four-vertex path. In particular this criterion applies to connected graphs on (n\ge5) in [Q], without testing six local families. The theorem does not address reconstructibility from larger connected sets alone.

## 1. The symmetric-difference structure

For two realizations (G,H), put (D=(V,E(G)\triangle E(H))). Give a changed edge sign minus if deleted from (G) and plus if added. At each vertex there is at most one incident changed edge of either sign. Indeed, two simultaneous deletions incident with the same vertex change a connected triple to a disconnected triple, independently of the third edge, and the reverse argument holds for two additions. Hence the nontrivial components of (D) are paths or even cycles with signs alternating along them: a connected graph of maximum degree two is a path or cycle, and alternating signs force each cycle to have even length.

If (C) is the vertex set of a nontrivial component, then (C) is a module in both (G) and (H). To see this, take any (z\notin C) and changed edge (uv) in (C). The two pairs (zu,zv) are unchanged. If their adjacency bits differed, the majority of the three bits on \(\{u,v,z\}\) would equal the bit on (uv), and changing it would change triple connectivity. Thus their adjacency bits agree. Apply this along the connected difference component to see that (z) is adjacent uniformly to every vertex of (C).

We now identify the possible induced graphs on (C).

### Paths

Label the consecutive vertices (1,\ldots,m). All nonconsecutive pairs are unchanged. The adjacency bits of all these pairs agree: from a pair (i<j) with (j-i\ge2), repeatedly decrement (i) until it is 1, then increment (j) until it is (m). Each move changes the endpoint along an edge of (D), while the two pairs before and after the move are unchanged. The same triple-majority argument therefore identifies their bits. All moves preserve the required separation. When (m=2) there are no nonconsecutive pairs and the conclusion below is immediate. When (m\ge3), let (b) denote the common bit.

If (b=0), the induced graph (G[C]) has precisely the minus edges, which form a matching because signs alternate. The induced graph (H[C]) is another matching. If (b=1), the only absent pairs of (G[C]) are the plus edges, which form a matching, and the analogous assertion holds in (H[C]). So both induced graphs are matching or complement-of-matching types.

### Even cycles of length at least six

Index vertices modulo (m). The same argument shows that all nonconsecutive pair bits agree. In detail, any pair has an oriented representation \((i,i+t)\), (2\le t\le m-2). Decrease (t) to 2 by moving the second endpoint along edges of the cycle; all intermediary pairs are unchanged. Then
\[
(i,i+2)\longrightarrow(i,i+3)\longrightarrow(i+1,i+3)
\]
moves the short nonconsecutive pair one index forward. Each constituent step has unchanged before/after pairs and a changed edge between moving endpoints, so the triple-majority argument applies. Since (m\ge6), offsets 2 and 3 are permitted. These moves identify all nonconsecutive pair bits. Alternating changed edges now give the same matching or complement-of-matching classification as for paths.

### Four-cycles

There are two unchanged diagonal pairs and two alternating changed matchings of size two. If both diagonal pairs are absent, both induced graphs are matchings; if both are present, they are complements of matchings. If exactly one is present, each induced graph is a four-vertex path. The two paths share the middle edge (the present diagonal) and have the same two endpoints (the absent diagonal).

This completes the classification of every nontrivial difference component as an admissible module in (G).

## 2. Disjoint maximal admissible modules

First recall an elementary fact on modules. If modules (A,B) overlap without either containing the other, set (I=A\cap B), (U=A\setminus B), and (W=B\setminus A), all nonempty. Every cross pair between distinct sets among (I,U,W) has a common adjacency bit (\epsilon). Indeed a vertex in (U) sees (I\cup W=B) uniformly; a vertex in (W) sees (I\cup U=A) uniformly. Symmetry of adjacency and nonemptiness force a single bit throughout. Their union is also a module, since an outside vertex sees each of (A,B) uniformly and those bits agree on (I).

Suppose first that both overlapping modules are M or A types. If (\epsilon=0), any type A module among them must have size two: its two nonempty parts are entirely joined by nonedges, yet each vertex may have at most one nonneighbor inside the module. Thus its parts are singletons and its induced graph has no edge, so it is also type M. Both modules are type M, and their union is a matching (all cross edges among (I,U,W) are absent). If (\epsilon=1), the complementary argument makes both type A and the union type A. Hence in both cases their union is admissible.

A four-vertex path and its complement are connected. Consequently no nontrivial partition of its vertices can have all cross bits equal, and an admissible type P module cannot overlap any module without containment (apply the previous common-bit fact to the split (I,U) of the path). Also a type P module cannot be properly contained inside a type M or A module, because each of those induced-graph properties is hereditary and a four-vertex path has neither. A proper containment between two type P modules is impossible because both have size four. Thus any P module is maximal among admissible modules.

For completeness, a four-vertex path has no nonsingleton proper module: no pair has identical outside neighborhoods, as inspection in path order (1,2,3,4) shows; no triple is a module because its omitted vertex has one or two, but not zero or three, neighbors inside. Therefore every module of (G) contained in a path module either is a singleton or the whole path (its restriction is a module of the path). Distinct maximal admissible modules therefore cannot overlap, whether the overlap is nested or not, and every admissible module is contained in a unique maximal one by finiteness.

## 3. Necessity and sufficiency inside the blocks

Every changed edge belongs to a nontrivial difference component, which Section 1 places inside an admissible module and thus inside one maximal block. So all other pairs are fixed. On any given maximal M (respectively A) module the original triple restriction is empty (respectively complete), since a graph with maximum degree at most one has no connected triples; conversely a graph with no connected triples has maximum degree at most one, since two incident edges would give one. Complementing swaps connected and disconnected triple status. Thus the restriction on an M or A block is precisely the allowed choice announced in the theorem, including size two.

For an original path (1-2-3-4), the connected triples are 123 and 234; 124 and 134 are disconnected. We show there are exactly two possibilities, even without requiring connectedness. Let (a) be the bit on 14. If (a=1), the two disconnected triples force 12,24,13,34 all absent, contradicting connected 123. Thus (a=0). Let (b) be the bit on 23. If (b=0), both connected triples force 12,13,24,34 all present, contradicting disconnected 124. Thus (b=1). The remaining constraints are
\[
(12\lor13),\quad(24\lor34),\quad
\neg(12\land24),\quad\neg(13\land34).
\]
Choosing both members of either positive disjunction forces the other disjunction false, so precisely one member of each is chosen. The two valid combinations are 12 and 34, or 13 and 24. This gives exactly the two asserted paths, with fixed middle edge 23 and fixed absent pair 14.

Conversely, replace all maximal-block induced graphs independently by the allowed choices. Triple connectivity is preserved for triples lying wholly within a block by construction. A triple with two vertices in one block and a third outside has two equal fixed cross bits by the module property; its majority is independent of the internal bit. A triple whose vertices belong to three distinct blocks or singleton vertices has all three bits unchanged. Hence every choice realizes the same triple system. Distinct choices give distinct edge sets.

This proves the classification and product count. The same maximal blocks can in fact be recovered from the triple system itself as the connected components of the graph of variable adjacency pairs, after discarding isolated vertices: every internal pair in an M or A block is variable (take an empty matching versus its single specified edge, or complement them); the four variable pairs in a P block form a connected 4-cycle. All other pairs are fixed. Thus the product block sets are canonical across all starting realizations; the harmless convention on type for size-two blocks can be chosen once.

## 4. Algorithms and exact distributions

### Recognition and module computation

Given a labeled vertex set of size (n) and a prescribed set of connected triples, introduce a Boolean variable for every unordered vertex pair. For a measured connected triple whose pair variables are (x,y,z), impose ((x\lor y)\land(x\lor z)\land(y\lor z)). For a disconnected triple impose ((\neg x\lor\neg y)\land(\neg x\lor\neg z)\land(\neg y\lor\neg z)). This is the known 2-SAT reduction [B], with (O(n^3)) clauses, and is equivalent to the requested majority statuses. If unsatisfiable return zero; otherwise construct one realization (G) using the standard strongly-connected-component algorithm.

For each pair \(u,v\), find the smallest module containing both by a splitter closure: start with \(S=\{u,v\}\), and repeatedly add an outside vertex having both an adjacent and a nonadjacent vertex in \(S\). Every module containing the pair must contain each forced splitter, inductively. The terminal set is a module and is therefore the unique smallest such module. Maintaining two seen-bit flags for each outside vertex gives (O(n^2)) work per pair: each vertex added requires scanning all remaining vertices once; initial flags and a queue of newly mixed vertices cost no more. Test the terminal induced graph for M, A, or P in (O(n^2)) work.

Build an auxiliary graph on \(V\) with edge \(uv\) iff its closure is admissible. If \(u,v\) lie in a maximal M or A block, their closure is contained in that module and is admissible by heredity. If they lie in a P block, their closure is the whole block since the path has no proper nonsingleton module. Conversely any admissible closure is contained in one maximal admissible module, by Section 2. Thus the nontrivial connected components of the auxiliary graph are exactly those maximal blocks. This computes the decomposition in (O(n^4)) operations, with a polynomial-size adjacency representation. Much faster modular decomposition could also be used but is not needed for the stated bound.

The connected-graph promise in [B,Q] introduces no complication for (n\ge3): the hypergraph of connected triples, with isolated vertices retained, is connected if and only if a realization graph is connected. One direction is immediate because every connected triple lies in one graph component. For the other, in a connected graph on at least three vertices every edge lies in some connected triple: if neither endpoint had another neighbor, that edge would be a separate two-vertex component. The hypergraph 2-section therefore contains the connected realization graph. For (n=1,2), connected realizations can be directly tested. We otherwise count all realizations.

### Counting, uniform sampling, edge counts

The number of (j)-edge matchings on (m) vertices is
\[
c_{m,j}=\frac{m!}{2^j j!(m-2j)!},\qquad0\le j\le\lfloor m/2\rfloor.
\]
Let (e_0) be the number of fixed edges except those internal to the maximal blocks. The exact edge-count generating polynomial for the fiber is
\[
 z^{e_0}
 \prod_{B\text{ of type M}}\sum_jc_{|B|,j}z^j
 \prod_{B\text{ of type A}}\sum_jc_{|B|,j}z^{\binom{|B|}{2}-j}
 \prod_{B\text{ of type P}}(2z^3).
\]
Its degree is at most \(\binom n2\), all coefficients have (O(n\log(n+1))) bits (bound the total count by the product of (m^m), times (2^n)), and it can be computed by polynomially many exact integer operations. Exact minimum and maximum edge counts follow from factor extrema. In particular all edge counts between the minimum and maximum occur, since each factor has consecutive supported exponents and their Minkowski sum is again consecutive.

The ordinary count recurrence follows by leaving one specified vertex unmatched or matching it to one of the other (m-1) vertices. To sample exactly uniformly, choose independently inside each block. On a matching block draw a uniform integer from 1 to (a_m), split these integers into one branch of size (a_{m-1}) (the specified vertex unmatched) and (m-1) branches of size (a_{m-2}) indexed by its partner. Recurse on the remaining vertices with the residual integer. On complement blocks complement the sampled matching; on a path block use a fair coin. This gives uniform sampling by a bijection from rank integers to choices, with polynomial expected bit-time using rejection from random bits. All counts have polynomial bit length. The same representation permits exact unranking of all realizations by mixed radix.

### Degree constraints and rational edge-cost optimization

The degrees outside blocks are fixed, as are the degrees on a path block (the two paths have the same degree at each label). Inside an M block, a vertex has degree zero or one, according to whether it is matched. In an A block its degree is (m-1) or (m-2), again according to matching status. A specified labeled degree sequence therefore fixes the required matched subset in each block; reject if any degree is outside its two permitted values, if a singleton or path label fails its fixed degree, or if any required subset has odd size. Otherwise the number of possibilities on a block with required matched set of size (2j) is ((2j)!/(2^j j!)), times the two choices on every P block. This gives exact count and realizability for any prescribed degrees simultaneously. More generally any independent per-vertex allowed-degree list only labels each vertex as required, forbidden, or optional for the matching; sum the same expression over allowable even-sized matched subsets by choosing the number of optional vertices, using binomial coefficients.

Any arbitrary rational additive edge objective can also be optimized in polynomial time. On an M block optimize the corresponding weighted matching in the complete graph; on an A block subtract the weighted matching from the fixed total pair weight; on a P block compare two candidate paths. Standard polynomial weighted matching applies to arbitrary rational weights (scale by the product of denominators, whose bit length is polynomial). With per-vertex degree restrictions, remove forbidden vertices and reward required coverage with a sufficiently large additive endpoint bonus, dominating the full range of original rational edge weights; then reject if all required vertices cannot be covered. This also permits prescribed fixed or forbidden edges by fixing disjoint required edges and deleting their endpoints, and removing forbidden edges (reverse these roles on A blocks). Path blocks are checked directly. This last weighted optimization statement is not a polynomial exact weighted-counting claim: arbitrary edge-by-edge restrictions lead to matchings in arbitrary graphs rather than complete matchings.

## 5. Literal alternative uniqueness criterion

A pair of twins is exactly a module of size two and is admissible, so its internal adjacency can be switched independently of all triples. If an M module has at least two vertices, either it contains a matching edge (its endpoints are twins both inside and outside the module) or it contains no edge (any two vertices are twins); the same holds in the complement case. Thus a nontrivial M or A module exists if and only if there are twins. A P module gives two labeled realizations by the explicit toggle. Conversely Theorem 1 states that all ambiguity occurs inside these modules. Therefore absence of twins and of a P module is necessary and sufficient for uniqueness, as claimed.

This answers the alternative-equivalent-characterizations question in [Q, §5]. It does not assert that the published six-family criterion is novel here, nor that the bigger-(k) questions are resolved. The decomposition is stronger: it describes every labeled realization at once, including ambiguous inputs on exponentially many graphs. Generic 2-SAT counting is hard, whereas this full triple-majority system has the explicit independent factors above. No complexity claim about arbitrary partial triple measurements is made.

**Corollary 3 (uniqueness up to ordinary graph isomorphism).** A realizable triple system has just one ordinary graph-isomorphism class of realizations if and only if one (equivalently every) realization has no twins. If a realization has twins, toggle only the edge between them. This preserves every triple status but changes the total edge count, so the graphs are nonisomorphic. Conversely, if it has no twins then there are no M or A blocks, by the preceding argument. Every P block can switch its two paths by the transposition of middle vertices 2 and 3, which preserves all external adjacencies by the module property. Independent such transpositions are graph isomorphisms from the original graph to every allowed realization. In particular all realizations are twin-free as well. This ordinary isomorphism statement is distinct from Qi's labeled uniqueness convention in Remark 1.6.

## Sources and antecedents

[B] Paul Bastide, Linda Cook, Jeff Erickson, Carla Groenland, Marc van Kreveld, Isja Mannens and Jordi L. Vermeulen, *Reconstructing Graphs from Connected Triples*, WG 2023; arXiv:2303.06609; author PDF https://jeffe.cs.illinois.edu/pubs/pdf/triples.pdf (Section 2, 2-SAT and enumeration). Recognition/existence, uniqueness decision, and output-sensitive enumeration are antecedents, not claimed here.

[Q] Yaxin Qi, *Graph reconstruction from connected triples*, Discrete Mathematics 349 (2026), 115058, DOI 10.1016/j.disc.2026.115058; actual preprint arXiv:2309.10113v1 https://arxiv.org/pdf/2309.10113 . Theorem 4.12 (p.14) gives the six-family criterion for strongly reconstructible connected graphs on (n\ge5); §5 (p.20) explicitly asks for other equivalent characterizations. The published abstract and introduction are accessible at https://www.sciencedirect.com/science/article/pii/S0012365X26000828 . The classification here is of all realizations; the alternative uniqueness criterion is its corollary.

[KLP] Kacper Kluk, Hoang La and Marta Piecyk, *Graph Reconstruction with Connectivity Queries*, arXiv:2407.07500, studies larger connected sets, bounded-degree local variation and output-polynomial enumeration, with distinct partial-input hardness. Our full triple factorization is not a claim for arbitrary (k\ge4).

[DLPS] Jamel Dammak, Gérard Lopez, Maurice Pouzet and Hamza Si Kaddour, *Boolean sum of graphs and reconstruction up to complementation*, Advances in Pure and Applied Mathematics 4 (2013), 315–349, DOI 10.1515/apam-2013-0010, and Maurice Pouzet and Hamza Si Kaddour, *Claw-freeness, 3-homogeneous subsets of a graph and a reconstruction problem*, arXiv:0812.1278. These investigate related Boolean-sum structure for graphs with the same homogeneous 3-subsets (cliques or independent triples, without distinguishing the two). That predicate differs from the connected-triple majority predicate here; the related paths/cycles mechanism is prior, but our full connected-triple module factorization addresses a different equivalence relation.

## Exact finite diagnostic

Companion `ConnectedTriples-ExactAllRealizationsModuleFactorizationDiagnostic-20270102.js` exhaustively computes all graphs through six labeled vertices, groups them by connected triples, and independently computes the splitter closures and predicted maximal-block factors for every graph. It checks exact count and every variable adjacency against the full fiber, and through five vertices additionally generates and compares every realization mask. Exact output:
```
n=0 graphs=1 signatures=1 maxfiber=1 generated=1
n=1 graphs=1 signatures=1 maxfiber=1 generated=1
n=2 graphs=2 signatures=1 maxfiber=2 generated=4
n=3 graphs=8 signatures=2 maxfiber=4 generated=32
n=4 graphs=64 signatures=16 maxfiber=10 generated=352
n=5 graphs=1024 signatures=444 maxfiber=26 generated=5184
n=6 graphs=32768 signatures=19628 maxfiber=76 (count and variable pairs)
```
All tests passed exact integer arithmetic. The finite diagnostic does not substitute for the unrestricted proof.

## Independent audit and current-source receipt, 2027-01-02

Root, discovery and prior independently reconstructed the full 22,238-byte mathematical core without a gap, including the component classification, module maximality, canonical variable components, exact counts and algorithms. The ordinary-isomorphism corollary follows directly by the middle-vertex transposition in the P block and edge-count change for twins; root independently checked this argument. The actual primary [Q] preprint Theorem 4.12 and Section 5, published abstract/intro, and Remark 1.6 labeled scope were checked; [B] and [KLP] author lists and source claims were verified from their arXiv records. Prior's full current WRS 14,045 and AIRR 5,377 title/alias scan at 11:36 UTC returned no corresponding connected-triple module factorization or counting theorem. Root screened the complete own tree at b9590397 for Bastide/connected-triple/T3 reconstruction/Qi aliases, with no matching theorem. Current targeted public searches found [B], [Q], [KLP] and distinct reconstruction-up-to-complementation work [DLPS], but no exact all-fiber factorization. This is a scoped screen, not an exhaustive priority certification. No Lean verification claim.
