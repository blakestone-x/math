# Hujter–Lángi Problem1: a uniform fractional gap for all finite K4-free diameter graphs in R³

Internally independently audited theorem; external priority provisional. Source Mihály Hujter and Zsolt Lángi, *On the multiple Borsuk numbers of sets*, arXiv1206.0892v2 (Oct12 2012) https://arxiv.org/pdf/1206.0892; physical p8 Problem1 asks whether every finite S⊂R³ with fractional Borsuk number4 has K4 in its diameter graph. Their physical pp8–9 Theorem5 proves for triangle-free diameter graph that χ_f<4, specifically bound4−1/m for shortest odd cycle length2m+1; physical pp9–11 Theorem6 treats at most seven vertices. We strengthen to an explicit uniform gap for EVERY number of points, and improve the triangle-free estimate. Their diameter-graph equivalence and Dol'nikov's no disjoint odd cycles already known/credited.

Important priority: the qualitative Problem1 is actually a direct consequence of Gimbel–Kündgen–Li–Thomassen, *Fractional Coloring Methods with Applications to Degenerate Graphs and Graphs on Surfaces*, SIAM J. Discrete Math. 2019, DOI10.1137/18M1177317, Theorem6.1, https://orbit.dtu.dk/files/197272054/fractionalColoring_SIAM_final1.pdf. Their theorem says every K_k-free (k−1)-degenerate graph has χ_f<k (the proof is in physical p13). All induced subgraphs of a diameter graph in R³ have at most2m−2 edges (Vázsonyi theorem, or fewer edges if actual diameter of subset smaller), hence graph 3-degenerate. Thus K4-freeness implies χ_f<4 by prior. We do NOT claim first qualitative solution. The new content is uniform constant11/3 with explicit small multicoloring of all triangle cases, plus improved shortest odd cycle bound and sharpness of a broader graph class. Exact source ID query zero on live main; conventional and specialty queries fractional Borsuk, diameter graphs, 11/3, source title, found source and prior degeneracy theorem but no exact uniform bound of this form. Recent fractional coloring and odd-cycle transversal literature checked indexed; priority provisional. No broad planar graph claim.

## 1. Statements

For every finite point set S⊂R³ of positive diameter, let G be its diameter graph, and a_f(S)=χ_f(G) the source fractional Borsuk number.

If G has a K4, a_f(S)=4. Otherwise
a_f(S) ≤ 11/3 < 4.
More precisely:
* If G contains a triangle but no K4, it admits a 3-fold coloring by 11 colors, hence a_3(S)≤11.
* If G has no triangles but a shortest odd cycle of length2m+1, m≥2, then it admits a (2m)-fold coloring using 6m+2 colors, hence a_f(S)≤3+1/m≤7/2, as compared with source's 4−1/m. If bipartite then a_f=2.
* For all k, a_k(S)≤4k by ordinary 3D Borsuk, and in triangle/K4-free case a_{3q+r}(S)≤11q+4r for r=0,1,2. In triangle-free nonbipartite case a_{2mq+r}(S)≤(6m+2)q+4r for 0≤r<2m. These follow from combining independently labeled colors.

The 11/3 bound is exactly sharp in the broader abstract class of K4-free graphs having a triangle whose deletion is bipartite (explicit 17-vertex extremizer below). We do not claim optimality in actual 3D diameter graphs: the broader extremizer has disjoint odd cycles. The entire 11/3 bound also holds for all K4-free graphs with no two vertex-disjoint odd cycles, by the same proof. No upper-bound improvement for Borsuk's arbitrary dimension problem asserted.

## 2. Source graph reductions

For finite S, distance between any two of its points is at most its diameter d. A subset has diameter strictly below d iff it contains no diameter edge: finiteness makes the maximum attained. A k-fold cover by such subsets is exactly independent-set multicoloring (assign k labels to each vertex by choosing any k covering sets). Thus a_k(S)=χ_k(G), directly source p8. Fractional as inf χ_k/k. Ordinary a_1≤4 known for all R³ (Borsuk theorems by Heppes and Révész, or Vázsonyi bound; source p7). Therefore a_f≤4. If K4 present, each of its vertices must have k distinct labels disjoint from others, giving lower4k and exact. Hereafter no K4.

Crucial known theorem, explicitly used by source p9 proof of Thm5 (their reference [6] Dol'nikov, *Some properties of graphs of diameters*, DCG24 (2000), 293–299): any two odd cycles of a finite diameter graph in R³ have a common vertex. It follows that deleting vertices of ANY odd cycle leaves a bipartite graph, even if disconnected.

## 3. Triangle case: explicit eleven-set triple cover

More generally let H be ANY finite K4-free graph with triangle T={t1,t2,t3} and H−T bipartite with parts X,Y. A part may be empty. For each outside vertex v, let M(v)={i∈{1,2,3}: v not adjacent to t_i}. This set is nonempty by K4-freeness. Define X_i={v∈X: M(v)={i}} and Y_i analogously.

The union X_i∪Y_i is independent: each part independent; if x∈X_i and y∈Y_i were adjacent, both adjacent to the two T vertices with other labels, making a K4 together with their edge. Every vertex of this union is nonadjacent to t_i.

Construct the following indexed family of eleven independent sets, allowing repetitions/empty sets:
(A) X and Y (2 sets).
(B) For each i, {t_i}∪{v∈X:i∈M(v)} and {t_i}∪{v∈Y:i∈M(v)} (6 sets).
(C) For each i, {t_i}∪X_i∪Y_i (3 sets).
Each set independent by bipartite parts or just-established independence. Each triangle vertex belongs to exactly the two B sets for its label and the corresponding C set, hence3. An outside vertex v belongs to one A set, exactly |M(v)| B sets, and one C set iff |M(v)|=1. Its total is 3 if missed-label size1 or2, 4 if3. Thus this is a 3-fold 11-cover and gives χ_f≤11/3. No use of finite-size enumeration or geometric embedding beyond no disjoint cycles. This is uniform even if T deletion leaves arbitrarily many components.

## 4. Triangle-free case: shorter odd cycle yields even stronger bound

Let H be ANY triangle-free finite graph with no two vertex-disjoint odd cycles. If bipartite ordinary2-color, done. Else let C be shortest odd cycle of length g=2m+1≥5, labeled 0,...,g−1 cyclically; C induced, since a chord splits into shorter cycles one odd. H−C bipartite X∪Y.

For any outside vertex v adjacent to two distinct cycle vertices a,b, the two arcs between a,b on C have opposite parity because g odd. If the odd arc length is ℓ, then that arc plus two edges to v is a simple odd cycle length ℓ+2, hence ℓ+2≥g. Consequently even other arc length g−ℓ≤2; being a positive even integer, it is exactly2. Thus each pair of neighbors is distance2 in cyclic order. There can be no three: the graph on cycle indices connecting i to i±2 modulo g is itself a cycle of length g (since g odd), hence triangle-free for g≥5. So v has at most2 cycle neighbors, and if two they differ by2 up to sign. This is the stronger exact pair-position consequence of source shortest cycle argument.

Let I_j, j=0,...,g−1, be the g cyclic translates of {0,2,...,2m−2}, independent sets in induced C. Each cycle vertex lies in precisely m translates, by symmetry. If outside v has no neighbor on C, compatible with all g shifts. If one neighbor, exactly g−m=m+1 compatible. If two neighbors distance2, each is in m shifts and they co-occur in exactly m−1 shifts: positions 2 apart in an m-term progression can be aligned in m−1 ways; no other modular pair of positions differing by2 since allowed positions between0 and2m−2, g=2m+1 odd. Thus the union of incompatible shifts has size 2m−(m−1)=m+1, and v compatible with g−m−1=m. In all cases at least m translates avoid every neighbor.

For each j, use two independent sets
I_j∪{v∈X:N(v)∩I_j=∅},    I_j∪{v∈Y:N(v)∩I_j=∅}.
Then add m copies of X and m copies of Y (all labels separate). Every cycle vertex in m shifts, twice each, total2m. Each outside vertex in at least m sets of its side among first2g, plus m full side copies, total≥2m. Total 2g+2m=6m+2. This supplies the claimed explicit fractional bound. It is valid irrespective of chordless even cycles or other graph structure. Comparison with source4−1/m: equal at m=2 (3.5), strictly stronger m≥3, and tends to3 rather than4 for large m.

Combining this result with the triangle argument gives uniform 11/3 for all K4-free graphs with no two disjoint odd cycles, hence for the diameter problem exactly. Again qualitative affirmative implication already follows from prior degenerate theorem cited above.

## 5. Sharpness of the triangle-plus-bipartite abstract reduction

Define graph U explicitly with 17 vertices: triangle t1,t2,t3; on each of two independent sides, one vertex for each nonempty subset M⊆{1,2,3}, denoted x_M,y_M. Connect each side vertex to t_i iff i∉M. Across sides add every edge except x_{ {i} }y_{ {i} } for i=1,2,3. There are no other edges. It is K4-free: one T vertex +3 outside impossible because bipartite; three T vertices +outside impossible because M nonempty; two T vertices +adjacent opposite-side vertices requires both miss the same singleton, precisely excluded; all outside clique≤2. T deletion bipartite. The above coloring applies. Every H in triangle case maps homomorphically to U by part and missing set, so U is an exact universal finite template for that broader class.

To certify χ_f(U)≥11/3 without LP solver, assign nonnegative weight 5/9 to each T vertex, 2/9 to each side vertex whose missing set has size1, 1/9 to each whose missing set size2, and0 to size3. Every independent set has weight ≤1:
* If outside vertices only from one side and no T vertex, weight at most 3(2/9)+3(1/9)=1.
* If also includes one T vertex t_i, allowed on one side exactly missing label i: one singleton, two doubletons and one tripleton, total weight≤5/9+2/9+2(1/9)=1.
* If outside vertices from both sides, the only nonedge across sides is matching singleton labels. Hence outside part exactly the two same-singleton vertices, and can include at most matching t_i. Weight≤2(2/9)+5/9=1.
* No independent set contains two T vertices. Empty outside case also valid.
Total weight 3(5/9)+6(2/9)+6(1/9)=11/3. Any k-fold independent family then has at least k times total weight sets by double counting these vertex weights. Thus χ_f(U)≥11/3, matching upper exactly. This sharpness is for the abstract triangle-plus-bipartite class ONLY; U contains disjoint triangles (e.g. T vertices t1,t2 distinct, choose opposite-side edges with omitted singleton pairs sharing t1 and t2 respectively and distinct outside vertices), so not realizable as finite 3D diameter graph. The actual geometric optimum might be smaller; known odd wheel on 6 vertices realizable as regular pentagon of diameter1 plus unit-distance apex gives χ_f=7/2 (source p11 W6). For explicit geometry, pentagon circumradius R=1/(2 sin(2π/5))≈0.5257, apex at height√(1−R²); all pentagon diagonals length1 forming C5, sides<1, apex distance1 all five. Fractional χ_f=1+χ_f(C5)=7/2 by disjoint colors of hub and rim and standard χ_f(C5)=5/2. Thus actual supremum belongs [7/2,11/3], not asserted exact.

## 6. Prior and verification scope

Source exact Problem1 and all graph reductions credited. Qualitative implication is an application of 2019 general degeneracy strict upper, not novel source priority. Our explicit uniform gap does not follow from a merely strict n-dependent bound. Triangle-plus-bipartite argument and new shortest cycle covering are elementary proofs, including sharp universal template dual. The direct primary source DOI for 2019 prior and current PDF §6 exact theorem consulted by indexed full text; no claims on its other open problems. No public edits or human acceptance.