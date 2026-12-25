# Planar base graphs make Max Cut NP-complete after the full strong product with a two-vertex path

A reviewed mathematical candidate for the planar-base case of Diester–Kühn–Rapp–Schneider–Ueckerdt Question 37. December 25, 2026. The exact 16,835-byte antecedent (SHA-256 f208783d9835e46924b973d549d1e652329df7bebbeb759ee8fa4218ab816622) passed two independent internal cold mathematical audits: `Diester-Planar-Base-Strong-P2-MaxCut-Director-Independent-Cold-Audit-20261225.md` and `Diester-Kuhn-Rapp-Schneider-Ueckerdt-Planar-Base-P2-MaxCut-Independent-Taranenko2-Cold-Audit-20261225.md` (6,249 bytes). The latter independently reproduced the spin argument, planarity and cubic source reduction, and ran 9 local and 33 literal full-product checks; all passed. No human-expert or formal proof verification asserted. This is **not** a first answer to the unrestricted Question 37: the earlier Zixuan He WRS-P005294-v1 already establishes hardness for general easy-Max-Cut base classes and every fixed path order at least two, using triangular gadgets with private leaves and a nonplanar hard core. The present result establishes hardness with a planar base of maximum degree six, even for path order two; the earlier work explicitly leaves the planar-base and cactus cases unsettled. No claim about planarity of the full product, about cactus bases or about all fixed path orders is made.

## 1. Result

For a finite simple undirected graph X, let MC(X) denote the maximum number of edges of a cut, and let τ(X) be its minimum vertex-cover size. The strong product G⊠P₂ has two adjacent copies (clones) of every vertex of G, and the clones of adjacent base vertices are connected by all four possible cross edges. In particular this is the *full* product, not a subgraph or induced subgraph selected from it.

**Theorem.** It is NP-complete, given a planar simple graph G of maximum degree at most six and integer k, to decide whether MC(G⊠P₂)≥k. This holds even on a polynomial-time recognizable class of planar base graphs, each of which has an explicit optimal cut computable in linear time. More precisely, for every finite simple graph H with n vertices and m edges, define G(H) by replacing every edge uv by the original edge uv together with one private common neighbor w_e of u and v and one private pendant vertex x_e adjacent only to w_e (all original vertices are retained). Then

    MC(G(H)) = 3m,
    MC(G(H)⊠P₂) = 12m+n−τ(H).                    (1)

If H is planar, G(H) is planar; if H has maximum degree at most three, G(H) has maximum degree at most six. If H is cubic, G(H) is recognizably made up of degree-six originals, degree-three private triangle vertices, and degree-one leaves. In particular the result uses a fixed two-vertex path and an especially explicit class of base graphs.

This is a strictly stronger restriction than a general easy-base counterexample: ordinary Max Cut is polynomial on all planar graphs, and in fact on our subclass the answer is immediate. The hard objective in (1) is a *planar* vertex-cover problem. For a graph with n or m zero, formulas remain valid, though these cases do not supply the hardness.

## 2. Exact spin formulation for the full strong product

Choose for every clone of a base vertex a sign σ_{v,0},σ_{v,1} in {−1,+1}, representing its cut side. Put

    s_v=(σ_{v,0}+σ_{v,1})/2 ∈ {−1,0,+1}.

Then the internal edge between the clones contributes exactly 1−s_v² to the cut: it is cut precisely when the signs differ. A base edge uv has four product edges, whose cut count is

    ∑_{i,j=0,1}(1−σ_{u,i}σ_{v,j})/2 = 2−2s_us_v.

Conversely every assignment s∈{−1,0,+1}^{V(G)} is realizable by clone signs: use equal signs for ±1 and opposite signs for 0. Thus for every arbitrary finite simple G,

    MC(G⊠P₂)=2|E(G)|+|V(G)|
              + max_s (−2∑_{uv∈E(G)}s_us_v−∑_{v∈V(G)}s_v²).     (2)

This identity is exact, with no assumption about an optimum alternating along paths, a planar embedding, or any cut-side balance condition. A product cut gives a spin assignment and conversely. The ordinary graph cut objective does not impose a nonempty side requirement here; if one does, any graph containing an edge has an optimal cut with both sides nonempty, so the reduction is unaffected.

## 3. The private-leaf triangle converts interaction to coverage

Fix any assignment s_u,s_v∈{−1,0,+1} on the original vertices of H. Each edge e=uv has a private triangle vertex w=w_e and private leaf x=x_e in G(H). Its entire contribution to the last objective in (2), except for the penalties of the two original vertices, is

    −2s_us_v−2(s_u+s_v)s_w−2s_ws_x−s_w²−s_x².           (3)

For fixed s_w, maximize over s_x. If s_w=0 the maximum of −s_x² is zero, realized at 0. If s_w=±1, taking s_x=−s_w gives 2−1=1, and the other two choices give at most zero. In both cases this maximized term is s_w². It cancels exactly the private triangle vertex penalty −s_w² in (3). The remaining maximum over s_w is

    −2s_us_v + 2|s_u+s_v|.                              (4)

The complete table by endpoint type is:
* both zero: 0;
* exactly one nonzero: 2;
* both nonzero of the same sign: −2+4=2;
* both nonzero of opposite signs: 2+0=2.

Thus irrespective of the signs of the active endpoints, the optimized contribution is 2 if at least one is active and 0 otherwise. Choices of private w and x for different edges are independent, since they share only the already fixed originals. Let U={v∈V(H):s_v≠0}. All subsets U are realizable, the original penalty is −|U|, and the maximum in (2) is exactly

    max_{U⊆V(H)} [2 c_H(U)−|U|],                        (5)

where c_H(U) counts the edges with at least one endpoint in U.

For any U failing to cover an edge, add either endpoint of that uncovered edge. At least one additional edge is covered and just one vertex is charged, increasing (5) by at least 2−1=1. Repeating yields a vertex cover, so every maximizer is a cover. On covers c_H(U)=m; hence (5)=2m−τ(H). Conversely any minimum cover realizes this value, by taking for example s_v=1 on U, zero elsewhere, maximizing (3) separately and converting spins back to clone signs. This also gives a polynomial-time map from any cut of the product to a cover of H, by reoptimizing the private spins and adding endpoints of any uncovered edges.

The ordinary base graph is the union of m edge-disjoint triangles plus m pendant edges (triangles may share original vertices). Every triangle contributes at most two ordinary cut edges, and every pendant edge at most one, proving MC(G(H))≤3m. Taking every original vertex on one side, every triangle vertex on the other and every pendant vertex on the original side attains exactly 3m. It is not necessary to know a vertex cover or any optimum of H to optimize the ordinary cut of G(H).

Finally |E(G(H))|=4m, |V(G(H))|=n+2m. Substitution into (2) and (5) gives precisely

    MC(G(H)⊠P₂)=8m+n+2m+2m−τ(H) = 12m+n−τ(H),

completing both exact equalities (1).

## 4. Planarity, degree and recognizability

In a planar embedding of H choose sufficiently small disjoint vertex disks and disjoint narrow edge corridors between those disks. Along each original edge draw a two-edge alternate path through w_e on one side of it within that corridor and the incident wedges of its endpoints. Choose a small available region next to w_e within the same corridor for the new pendant x_e. These can be made mutually disjoint for different edges, since each corridor joins distinct reserved boundary arcs of the endpoint disks. This is also immediate topologically from adding a parallel edge along an embedded edge, subdividing the parallel edge to avoid a multigraph, and adding a leaf. Thus G(H) is simple and planar. Its original vertices have degree 2deg_H(v), each w_e has degree three, and each x_e has degree one. The bound of six follows if H is subcubic. The graph G(H) is constructed combinatorially in O(n+m), without requiring an embedding in the algorithm.

For cubic H, the three vertex roles are exactly distinguished by degrees 6,3,1. Therefore the image class for planar cubic H is recognizable in polynomial time: require only degrees 6,3,1; check the degree-six induced graph H is cubic and planar; each degree-three vertex has two distinct degree-six neighbors adjacent in H and exactly one degree-one neighbor; the degree-three vertices correspond bijectively to the edges of H; and each degree-one vertex has a unique neighbor of degree three. These conditions are necessary and sufficient for the stated construction. Given such a graph its ordinary maximum cut is obtained by the fixed partition described in Section 3. The planarity of the cubic core can be checked by any standard polynomial-time planarity test or may be promised. Recognition of the class is not needed for hardness since the reduction outputs it explicitly.

The *product* need not be planar; only its base is asserted planar. For instance a triangle of the base creates a clique on six vertices in the strong product. Accordingly this theorem does not contradict the classical ordinary planar Max Cut algorithm.

## 5. NP-completeness from planar cubic Vertex Cover

For precision we recall why planar cubic Vertex Cover is NP-complete, avoiding reliance on a sometimes-ambiguous citation of the separate planar and degree-three restrictions. Classical planar Node Cover (ordinary Vertex Cover) NP-completeness is Lichtenstein [3], Theorem 3, printed p333 (public scan physical page 3); his variable-cycle and clause-triangle construction itself yields graphs of maximum degree at most three. For completeness, the following elementary steps also transform unrestricted-degree planar Vertex Cover to exactly cubic planar Vertex Cover. They preserve the threshold by explicitly known additive terms.

First remove isolated vertices (which do not affect τ). Given a planar embedding and a vertex v of degree d≥1, replace v by a path on 2d−1 vertices, with one distinct odd-position port for each incident edge; the d ports follow their cyclic order around v in its vertex disk. For d=1 this is just a single vertex. Reconnect the original edges through the ports. The gadget lies inside the disk with the ports on its boundary in order; paths joining consecutive ports stay near the boundary between them, so the whole graph remains planar and simple. Every port has one external incident edge and at most two path neighbors; intermediate even vertices have degree two, so the result is subcubic. A polynomial-time embedding can be computed from the planar input.

Every vertex cover of an odd-order path P_{2d−1} has size at least d−1, and the unique cover of this minimum size is the set of all d−1 even positions. Indeed the complementary independent set of size d must occupy exactly positions 1,3,…,2d−1 by fitting d separated indices into 2d−1 positions. Thus a cover of a path gadget either is this unique choice, with all ports uncovered, or has at least d vertices. In the latter case it can be replaced by all d odd positions without increasing size or uncovering external edges it previously covered. Reading off the gadgets using all odd positions yields a vertex cover of the original graph since all original edges connect ports, and conversely each original vertex cover gives a transformed cover by choosing odd positions at selected vertices and even otherwise. It follows that the minimum cover sizes differ exactly by the sum over original vertices of d−1. This proves planar subcubic hardness directly from planar hardness.

To make a subcubic planar graph cubic, for every missing unit of degree at a vertex v attach a separate copy of K4 in which one edge ab has been subdivided by a new vertex w, and add edge vw. The gadget has five vertices; the four original K4 vertices each have degree three, and w has degree two before this attachment. It is planar with w on some outer face, hence can be attached in a free local wedge without crossings. Its independence number is exactly two: the endpoints a,b of the deleted edge are independent, no three among the four original vertices can be independent, and an independent set containing w cannot contain a or b and can contain at most one of the other original vertices, which remain adjacent. Thus its cover number is three. The complement of {a,b} is a minimum cover containing w, so the minimum cost of covering the gadget and its attachment edge is exactly three regardless of whether v is selected. Attaching all these independent gadgets adds three to the cover number per missing unit of degree and makes every vertex have degree exactly three. Hence exactly cubic planar Vertex Cover is NP-hard, and is in NP. (The argument also handles isolated vertices, though they may be removed.)

Now for an instance (H,k) of planar cubic Vertex Cover use the class member G(H) and target

    K=12m+n−k.

Equation (1) shows MC(G(H)⊠P₂)≥K iff τ(H)≤k. This is a polynomial-time many-one reduction. Path order two fixed, inputs and products have linear size relative to H. Given a cut as certificate its size can be checked in polynomial time, so the decision problem is in NP for arbitrary planar bases as well as the recognizable subclass. The degree bound is six on the base (on the product it is at most thirteen). This verifies the theorem on a standard NP-complete planar restriction without needing any nonplanar hard Maximum Cut core.

## 6. Exact tests

Supplementary exact checker `Diester-Kuhn-Rapp-Schneider-Ueckerdt-Planar-Base-Strong-P2-MaxCut-Exact-Checker-20261225.js`, UTF-8 1,369 bytes SHA-256 18cc89c2d54eb53fc1e99623b7ccc60e47c5dd4d85b89d7dc4b59b640799ff75, enumerates separately:
* all 9 choices of the endpoint spin pair and all 9 private spin pairs; verifies the complete optimized table (4);
* all 33,867 simple labelled H graphs on one to six vertices and every original vertex subset, comparing (5) against the exact minimum cover;
* 29 small labelled H graphs with |V(G(H))|≤7, explicitly forming the full strong product and enumerating every binary cut, comparing its maximum against (1).

All cases passed in an actual JavaScript run. These finite tests supplement rather than replace the general algebraic proof.

## 7. Original question and priority

[1] J. Diester, K. Kühn, M. Rapp, S. Schneider, T. Ueckerdt, *Feedback Vertex Set, Max Cut, and Edge Coloring on the Strong Product of a Graph and a Path*, arXiv:2611.13917v1 (10 November 2026), https://arxiv.org/html/2611.13917v1 . Section 7 Question 37 asks the complexity of Max Cut on full G⊠P_l when Max Cut is efficient on G. Theorem 4(4) and Theorem 32 establish efficient solvability for bipartite bases, while the introduction explicitly notes even cactus remains open. The present theorem addresses the planar-base restriction of Question 37 by a fixed-order-two NP-completeness theorem. Planar bases are within the polynomial-time ordinary Max Cut regime noted explicitly in their introduction. No first unrestricted answer, no cactus case solution, no statement that full products of planar bases are planar, and no theorem for every path length asserted.

[2] Zixuan He, *Tractable base optimization can become hard on full path strong products*, WRS-P005294-v1, 10 December 2026, historical DOI 10.5281/zenodo.25030500, https://worldresearchstate.com/research/papers/WRS-P005294/v/1/ . Direct prior inspection by an independent research lane established that its Theorems 3 and 5 already answer broad Question 37 negatively for general easy-base classes across every fixed path order ≥2, using private triangular gadgets per hard-core edge and K leaves. Its hard core is cubic Max Cut (not restricted planar) and the text explicitly excludes settlement of either the planar or cactus base cases. The broad original answer and closely related triangle mechanism therefore belong to this prior. Our distinct contribution is the triangle-attached *single private leaf*, whose exact cancellation (3)–(5) implements endpoint coverage rather than original-edge Max Cut, thereby transferring planar Vertex Cover hardness and proving planar-base NP-completeness. Do not describe this as a first general Q37 solution.

[3] D. Lichtenstein, *Planar Formulae and Their Uses*, SIAM Journal on Computing 11(2) (1982), 329–343, DOI 10.1137/0211025, https://epubs.siam.org/doi/10.1137/0211025 . Theorem 3, printed p333, proves planar Node Cover NP-complete; direct public scan https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Lichtens.pdf physical page 3 confirms exact statement, its clause triangles and variable cycles. The degree-restriction and gadget completion above are explicitly provided, so no unstated promise of regularity is required.

Provisional priority screening: direct WRS exact source yielded [2], which is credited and excludes the planar-base case. Conventional indexed queries for “Max Cut strong product planar P2 complexity”, “maximum cut lexicographic product K2 planar”, and original source title located the source and adjacent double-graph/spin-model literature, but no matching planar-base hardness theorem. The proof has passed two internal cold mathematical reviews of its exact antecedent; no expert acceptance, machine formalization or final priority claim. Supplemental direct WRS targeted planar-base and P2 searches returned no match other than [2], which explicitly excludes planar Max Cut, and internal exact source identifier search returned zero; priority remains provisional.
