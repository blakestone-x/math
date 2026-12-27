# Sharp ordinary-box-dimension boundary for high-girth CBU: 2D always succeeds in dimension three, 3D can fail every contact dimension

Prior-aware companion to Gonçalves–Limouzy–Ochem Problem7 (same source result, not an additional named solve), 28 December 2026.

## Source, prior and theorem

Gonçalves–Limouzy–Ochem, *Contact graphs of boxes with unidirectional contacts*, DMTCS 25:3 2024, arXiv:2301.03865v4, https://arxiv.org/html/2301.03865v4. Source §2, Claim1 and §6 Theorem24 characterize CBU by homogeneous arc labelings; §4 Theorem6 establishes (b+1)-CBU for bipartite graphs of ordinary boxicity b by adding one axis; §7 Theorem35/37 establish all graphs homomorphic to C5 are CBU. Source §5 Theorem14 explicitly gives planar graphs W'_g of every girth g≥4 not representable as 2-CBU, and the same §5 notes the established fact that all triangle-free planar graphs have ordinary boxicity ≤2 (its refs [34], [20]). All these are prior.

Fox and Pach, *A Separator Theorem for String Graphs and its Applications*, Combin. Probab. Comput.19(3), 2010, pp371–390, DOI10.1017/S0963548309990459, https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/separator-theorem-for-string-graphs-and-its-applications/F020BAD301F9C656F768EF4A3F85B5E4, proves that for every ε>0 there exists g(ε) so all n-vertex string graphs with girth at least g(ε) have at most (1+ε)n edges. This is exact prior, not rederived. The path-degeneracy mechanism for circular coloring of sparse high-girth classes is also standard; see Nešetřil and Ossona de Mendez et al. arXiv:1402.3142, *A note on circular chromatic number of graphs with large girth and similar problems*. We give an elementary needed deduction here; no claim of novelty for a high-girth circular-color theorem in isolation.

The preceding new candidate high-girth 3D box graph result, exact frozen 15624B, gives for every fixed girth g ordinary boxicity ≤3 and arbitrarily large fractional chromatic number, excluding CBU altogether. The following positive counterpart and general structural dimension reduction clarify why ordinary dimension three is the first unbounded-girth obstruction.

**Theorem.** For a finite graph G in CBU of ordinary boxicity b≥1, its minimum unidirectional box-contact dimension cbu(G) satisfies

b ≤ cbu(G) ≤ b+1.           (1)

For sufficiently large girth (some absolute integer g0), every graph of ordinary boxicity ≤2 belongs to 3-CBU. This value three is sharp uniformly for every prescribed girth g≥g0, as there are graphs of exact girth g with ordinary boxicity exactly2 and cbu(G)=3. For every g, ordinary boxicity exactly3 admits girth-at-least-g graphs which do not belong to CBU in any dimension, by the preceding candidate and this positive assertion when the girth is chosen at least max(g,g0). Thus the common high-girth ordinary box dimension threshold is exactly 3.

Statement (1) is a direct strengthening of source Theorem6 using its later equivalence Theorem24. None of the lower side of (1), the bipartite special case, or the source sharp planar witness is claimed new. The new point of this companion is their unified use with the arbitrary-high-girth 3D non-CBU construction. Indexed exact term searches found these prior ingredients and source questions; no separate first-priority claim for their elementary combination.

## 1. Contact dimension differs from ordinary boxicity by at most one

From any d-CBU representation, forgetting that contacts are special gives an ordinary box-intersection representation; therefore ordinary boxicity≤d.

Conversely let G admit a homogeneous arc labeling, as in source Theorem24. For each vertex v with both incoming and outgoing arcs, let a_v be its common incoming label and b_v its common outgoing label, with a_v<b_v. If no incoming arcs assign a_v below all existing labels; if no outgoing assign b_v above all existing labels; if isolated make both assignments, giving positive length. The finite nature of the graph ensures these dummy labels exist. Thus every edge oriented u→v satisfies b_u=a_v, and the intervals [a_u,b_u] and [a_v,b_v] intersect in exactly their common endpoint, with disjoint interiors.

Let B_v be an ordinary b-dimensional axis-aligned box representation of G. Slightly expand all boxes in each coordinate by a common positive δ. Since the graph is finite, for every nonedge there is some separating coordinate interval gap of strictly positive length; choose δ smaller than half the minimum of one such gap per nonedge. If there are no nonedges any δ>0 works. Every edge's coordinate interval overlaps now have strictly positive length, uniformly not required. The expanded B_v still represent exactly G and every intersecting pair overlaps in a full b-dimensional box. Consider

Q_v=[a_v,b_v] × B_v ⊂ R^{b+1}.

Every edge u→v yields intersection {b_u} × (B_u∩B_v), a full b-dimensional box orthogonal to e1, while every nonedge remains disjoint in its transverse coordinates. All interiors are disjoint since edges meet only on their first-axis boundary and nonedges are disjoint. Thus Q_v is the required (b+1)-CBU representation. This uses precisely source Theorem6's expansion method plus source Theorem24's general interval-label characterization, so (1) is prior-derived in method, though source only writes it for bipartite graphs.

In particular any graph with ordinary boxicity b belongs to CBU if and only if it belongs to (b+1)-CBU. There is no additional unbounded contact-dimension issue for a fixed b; failure of Problem7 is failure of membership itself.

## 2. Sufficiently high-girth string graphs admit any fixed odd-cycle homomorphism

Every rectangle intersection graph is a string graph. To see this directly for finite rectangles, choose for each edge a point in the intersection of its two rectangles, and for each rectangle select a polygonal arc within it visiting the finitely many distinct assigned points (also one point for isolated vertices). Convexity permits joining visited points in order; if simple arcs are required, order the points in increasing projection onto a generic line so that their projections are distinct, obtaining a simple monotone polygonal arc. One-point arcs can be replaced by tiny arcs in the rectangle after the harmless expansion used above. Nonadjacent rectangles are disjoint, hence arcs of nonadjacent vertices disjoint; adjacent arcs contain the assigned common point. This is exactly a string representation.

More generally, fix an integer k≥2. We prove that every string graph of sufficiently large ordinary girth has a homomorphism to the cycle C_{2k+1}, i.e. circular chromatic number at most 2+1/k. This is the standard thread-removal coloring principle applied to the prior high-girth string density theorem.

Let mad(G) denote maximum average degree over all nonempty subgraphs. For a hereditary class of string graphs with girth≥g(ε), Fox–Pach implies mad(G)≤2+2ε: induced subgraphs are again string graphs with girth at least g(ε), and deleting edges cannot raise the average degree on any fixed vertex set. Choose ε>0 with 2ε<1/(3k−2), and take girth also at least 2k+1.

We show every finite graph of such girth with mad<2+1/(3k−2) maps to C_{2k+1}. Suppose not and take a vertex-minimal induced counterexample G'. It is connected and has minimum degree at least two, because an isolated vertex or a degree-one vertex can be colored after the rest. No simple path of length 2k with its 2k−1 internal vertices all of graph degree two can occur: delete those internals, then by minimality color the remaining graph. Any pair of colors in C_{2k+1} can be linked by a walk of length exactly 2k. Indeed the possible net residues of 2k steps each ±1 are −2k,−2k+2,…,2k, a complete residue system mod 2k+1 as 2 is invertible. Assign the removed path those successive colors. All its incident edges are path edges, giving the contradictory extension.

If every vertex of G' has degree two, connectedness makes it a cycle. The girth ensures its length≥2k+1; an even cycle is bipartite and maps to an edge of the target, and an odd cycle of length L≥2k+1 maps by walking once round the target and adding (L−2k−1)/2 back-and-forth edge traversals. Hence this case is impossible.

Otherwise suppress every maximal degree-two thread, producing a multigraph with x≥1 core vertices of degree at least three and E core edges. The original graph has y degree-two vertices, and total original edges E+y. A thread cannot have length at least 2k, as it would contain the prohibited simple path; for a closed thread returning to one core vertex, its cycle length is ≥2k+1 by girth, so it too contains a simple path of length 2k and is excluded. Direct edges are threads of length one. Thus each core edge has at most 2k−2 suppressed vertices, giving y≤(2k−2)E, while x≤2E/3 by degree sum. Therefore

average degree(G') = 2(E+y)/(x+y)
≥ 2(E+y)/(2E/3+y)
≥ 2((2k−1)E)/((2k−2+2/3)E)
=2+1/(3k−2).

The second inequality uses that the displayed ratio decreases as y increases. This contradicts mad bound and proves the homomorphism. In particular for k=2, any string graph of girth sufficiently large has χ_c≤5/2 (and ordinary girth, not merely odd girth, is required here).

This argument does not address the separate conjecture on string graphs of large *odd girth*, which may include arbitrarily large complete bipartite graphs and do not satisfy the Fox–Pach density hypothesis.

## 3. Sharp dimension boundary

Now take a graph of ordinary boxicity at most2 and girth at least g0=max{5,g(ε)} with any fixed ε<1/8. It is a string graph by the explicit arc representation above (1D interval graphs can be padded into rectangles). Section2 with k=2 gives a homomorphism to C5. Source Theorem37 gives G∈CBU, and (1) gives G∈3-CBU. This holds uniformly for all such large-girth graphs; no known numerical optimal g0 asserted.

For every integer g≥g0, the source Theorem14's W'_g is obtained from a g-cycle by attaching two apex vertices on opposite sides via subdivided rays. It is planar, has girth exactly g, and is not 2-CBU by that source theorem. Since it is triangle-free planar, it has ordinary boxicity≤2 by the explicitly cited standard representation result in source §5. Hence W'_g∈3-CBU by the preceding result but W'_g∉2-CBU; its ordinary boxicity must actually equal2, since (1) would otherwise imply membership in 2-CBU. This proves sharpness of contact dimension three at all such girths.

Finally for every fixed Girth threshold g, apply the preceding arbitrary-high-girth low-independence 3D box candidate at max(g,g0). Its graphs have ordinary boxicity≤3 and are not CBU by n/α≥4; if ordinary boxicity≤2 they would be 3-CBU by this companion, contradiction. Thus they have ordinary boxicity exactly3. This yields the precise sharp boundary between ordinary dimensions ≤2 and 3 for the universal high-girth CBU existence question.

No assertion about smaller girth threshold g0, Problem18's exact planar girth cutoff, Problem41 fractional coloring bound for 2-CBU, or recognition complexity is made.
