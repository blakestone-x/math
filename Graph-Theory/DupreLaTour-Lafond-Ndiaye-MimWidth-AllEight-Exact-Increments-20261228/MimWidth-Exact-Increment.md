# Exact one-unit increases of mim-width and linear mim-width; all fixed thresholds at least two

Two independent mathematical audits passed. Direct specialist priority gate found no matching exact increment theorem; historical novelty remains provisional.

## 1. Exact source and scope

Max Dupré la Tour, Manuel Lafond, Ndiamé Ndiaye, *On the hardness of recognizing graphs of small mim-width and its variants*, arXiv:2512.06186v1 (5 December 2025), final ICALP 2026 Article 83, https://doi.org/10.4230/LIPIcs.ICALP.2026.83. Final open access proceedings text https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.83/LIPIcs.ICALP.2026.83.html. Theorem 2 (lines 54–56) establishes that testing either mim-width or linear mim-width at most 2 is NP-complete and rules out deterministic time 2^{o(n)} under ETH, where n counts vertices. Section 5 (lines 482–487) explicitly asks whether testing at most c is NP-hard for every fixed c>2 and asks for a graph operation increasing mim-width by exactly one (or multiplicatively), noting similar issues for other width variants. This packet supplies two explicit operations, separately for the ordinary and linear parameters, and derives NP-completeness and the same vertex-parameter ETH lower bound for every fixed integer c≥2.

Not claimed: width-one recognition, analogues for sim-width or either one-sided variant, arbitrary approximation factor impossibility, or that the same operation simultaneously increases both widths. The approximation question has separate recent literature, notably Édouard Bonnet, *Constant-Factor Hardness of Treewidth and Related Parameters*, arXiv:2612.04558 (2 December 2026), https://arxiv.org/abs/2612.04558, including mim-width and sim-width. The original para-NP-completeness comparison is due to B. Bergougnoux, É. Bonnet and J. Duron, *Mim-Width Is paraNP-Complete*, ICALP 2025 Article 25, https://doi.org/10.4230/LIPIcs.ICALP.2025.25. Their separation 1211 vs 1216 is credited, as is the source's exact threshold 2. Neither is asserted novel here.

## 2. Setup and a cut lemma

All graphs are finite simple undirected. For a partition (A,B) of V(F), μ_F(A,B) is the maximum size of a matching induced in the CROSS-EDGE bipartite graph F[A,B]; within-side edges are ignored. Ordinary mim-width m(F) is the minimum, over trees of maximum degree 3 with leaves bijective to V(F), of the maximum cut value over tree edges. Degree-two internal vertices can be suppressed; for n≥3 one can use ternary trees (degrees 1 or 3), as in source §2. Linear mim-width ℓ(F) is equivalently the minimum, over linear vertex orders, of the maximum cut value over prefixes. The first and last singleton prefix cuts and all individual leaf cuts have width at most one, so the prefix and caterpillar formulations agree, including small graphs under the natural conventions. A graph with 0 or 1 vertices is assigned width zero. Edgeless graphs have width zero; every graph with at least one edge has both widths at least one by a cut isolating an endpoint. Both widths are at most floor(n/2) (and n is a safe crude upper bound).

For any graph F, define its paired-clique extension C(F) by adjoining one new vertex p_v for each v∈V(F), joining p_v to v, and making all the new vertices a clique. There are no other new edges. Call v original and p_v its mate. In particular, despite calling the construction a pendant-clique extension, the mates are not leaves in the resulting graph. Every mate has exactly one original neighbor.

Lemma (extension-or-attachments). Suppose a cut (A,B) of C(F) contains a cross induced matching M consisting of h original-original edges, and both sides contain at least h+1 original vertices. Then μ_{C(F)}(A,B)≥h+1.

Proof. If each side contains an original vertex whose mate lies on that same side, select one such mate p_a∈A and p_b∈B. Their clique edge crosses. It is disjoint from the original-only M, and neither of its endpoints has any original neighbor on the opposite side: its only original neighbor is its own original vertex on the same side. Thus no cross edge joins distinct edges of M∪{p_ap_b}. This gives h+1 edges. If either side has NO original whose mate is aligned on that side, every original v of that side has p_v on the opposite side. The edges vp_v over all these originals form a cross induced matching: the original endpoints lie together on one side, the mate endpoints together on the other, and the only original-mate adjacencies are the own pairs. Thus its size is the number of originals on the unaligned side, at least h+1. This proof specifically uses the bipartite crossing definition of mim-width, not induced matchings of the full graph.

The following standard observation will also be used: an induced subgraph H of F has m(H)≤m(F) and ℓ(H)≤ℓ(F). Restrict a branch tree or order to the surviving vertices, remove empty branches and suppress unary/degree-two internal vertices; each resulting cut is the restriction of an original cut and any induced matching persists in the original cross graph because inducedness is tested only among its endpoints.

## 3. Universal operation for ordinary mim-width

For integer t≥2 define B_t(G) by replacing each vertex v of G by an independent set V_v of t false twins: every edge uv of G is replaced by all t² edges between V_u,V_v; a nonedge stays empty. Define H_t(G)=C(B_t(G)). This is a simple graph with 2tn vertices. We prove:

(A) For all G with at least one vertex and every t≥2, m(H_t(G))≤max{m(G)+1,2}. If G is edgeless, m(H_t(G))=1.
(B) For every h≥2 and t≥h, if m(G)≥h, then m(H_t(G))≥h+1.
(C) If G has an edge and t≥2, then m(H_t(G))≥2.
Consequently, choosing t=max{2,n}, one obtains m(H_t(G))=m(G)+1 for every nonempty G. For the empty graph one may separately define the output K_2, also increasing the width from zero to one. Construction is polynomial time, at most O(n²) vertices, O(n⁴) edges.

### 3.1 Upper bound

Let k=m(G). Choose an optimal branch tree T for G. Replace each leaf v by a rooted binary subtree whose tips are t cherries, one per clone w∈V_v. Each cherry is an internal node with exactly two leaves w,p_w. The subtree connects to the old incident edge at its root so all internal degrees remain at most 3. This description is immediate for n≥2; for n=2 the original branch tree is the single edge joining leaves, to which the two rooted replacement subtrees attach; for n=1 take a single subcubic tree grouping all pairs as cherries. In all cases suppress any degree-two internal vertices.

Examine all tree edge cuts:

* Between replacement subtrees, every fiber V_v and its corresponding mates is entirely on one side. No own-pair edge crosses. The induced matching among original-original crossing edges has size at most the cut value of G, at most k. Indeed cross edges between two adjacent fibers are complete bipartite, so distinct matching endpoints cannot have the same original preimage on one side: if two selected edges begin at twins of the same v, their other endpoints are both adjacent to all twins of v, giving a forbidden cross edge. Different endpoint preimages on opposite sides are automatically distinct, since whole fibers are on one side. A selected matching therefore projects injectively to an induced cross matching of G. The mates form a clique and contribute at most one crossing edge. Thus the total matching size is ≤k+1.
* Inside a replacement subtree but not an edge incident to a single leaf, the side away from the original tree comprises a subset of whole cherries from one fiber. For n=1, one may take either side, with all originals in the unique fiber. No own-pair edge crosses. All originals on the chosen side belong to a single independent false-twin fiber (or, for n=1, are isolated in B_t). They have identical neighborhoods in the opposite side. Hence the original-original induced cross matching has size at most one. The clique of mates contributes at most one edge, so total ≤2.
* Any leaf edge cut has one vertex on one side, hence cut value ≤1.

This covers all cuts and proves (A) upper. If G is edgeless, no original-original edges exist, so both whole-cherry categories have width at most one and leaf cuts at most one; a nonempty graph H_t(G) has own-pair edges and so width at least one. If k≥1 the upper bound is exactly k+1.

### 3.2 Lower bound from a Hall transversal of small tree sides

Fix h≥2, t≥h, and m(G)≥h. Then n≥2h, since every cut matching uses at least 2h vertices. Consider an ARBITRARY branch tree T' of H_t(G). Let X be its set of nt original leaves. A small side means the subset of X lying on one component of T'-e for some tree edge e, of size between 1 and h inclusive. (The other leaves are mates and are ignored for counting.) There are finitely many such sides. Every original leaf belongs to a small side, namely its own leaf-edge singleton.

The inclusion-maximal small sides are pairwise disjoint; in particular they partition X. For proof, two oriented sides of edges of a tree are either disjoint, nested, or their union is the full leaf set. This elementary fact follows by considering the unique path connecting the two edges: if both chosen sides face away from that path they are disjoint, if one faces toward and the other away they are nested, and if both face toward they have union all leaves. For the same edge the two sides are disjoint or identical. Intersecting with X preserves these three alternatives. The union-full alternative is impossible since nt≥2h²>2h while both original-leaf counts ≤h. Thus the family of small sides is laminar as a family of subsets of X. Its maximal members are disjoint; all singleton original leaves are included, so they cover X. Zero-original sides may simply be omitted.

Construct a bipartite auxiliary graph between the n fibers V_v and the maximal small sides, adjacency if a fiber meets that side. For any set of r fibers their rt distinct clone leaves lie in a union of auxiliary neighbors, each maximal small side containing at most h clones. There are at least rt/h≥r such neighbors. Hall's marriage theorem gives a choice of one distinct small-side block for each fiber and one representative clone r_v from its fiber in that assigned block. This implies that EVERY edge cut of T' with at most h original leaves on one side contains AT MOST ONE representative on that side (zero for an empty-original side). Each small side is contained in a maximal small side by finiteness, and chosen reps occupy distinct blocks.

The subgraph on the representatives is isomorphic to G, since each is drawn from a distinct fiber and different fibers are joined exactly if their underlying vertices are adjacent. Take minimal spanning subtree of T' connecting its representative leaves, suppress degree-two vertices, and remove any empty branches. This is a valid branch tree for G, including degree restrictions. Each of its edge cuts arises by restricting a cut of an edge of the original tree T'. Since m(G)≥h, one of these representative cuts has an induced cross matching of at least h edges. Fix h of them and a corresponding original-tree cut (A,B). Because h≥2, each side contains at least two representatives; therefore neither side of the original-tree cut can have ≤h original leaves. Both contain at least h+1 original leaves. The h edges are original-original edges of H_t(G), and remain induced among their endpoints in its cross graph. The extension-or-attachments lemma now gives μ_{H_t(G)}(A,B)≥h+1. Since T' was arbitrary, (B) follows.

This is a threshold transfer: t≥h is sufficient even for inputs with much larger true m(G), and no algorithm to find m(G) is required. The Hall argument is used only to show existence in an arbitrary decomposition, not to compute a new graph using an unknown optimal decomposition.

### 3.3 Small width and exact equality

If G has an edge uv and t≥2, choose two clones u_1,u_2 of u, a clone v_1 of v, and their mates p_{u_1},p_{u_2} (discard v_1's mate). They induce precisely the cycle
u_1 — v_1 — u_2 — p_{u_2} — p_{u_1} — u_1.
There is no edge u_1u_2 by independent blowup, no cross own-pair nonmate edge, and no edge v_1 to either selected mate. Thus this is induced C_5. Any tree with five leaves and maximal internal degree three, after suppressing degree-two vertices, has an edge cut separating two leaves from the other three (an internal node attached to a cherry, or direct counting three internal vertices in the ternary tree). In C_5 every 2-vs-3 cut has two induced matching edges, whether the two vertices on one side are adjacent or nonadjacent around the cycle. Therefore m(C_5)≥2; induced-subgraph monotonicity proves (C). This is also the elementary special case of the source's Vatshelle weakly-chordal necessary condition.

If k=m(G)=0, the upper check gave exact 1. If k=1, (A),(C) give exact 2. If k≥2 and t≥k, apply (B) with h=k and (A). Therefore the single polynomially computable operation t=max{2,n} increases m by exactly one for all nonempty G without evaluating k; map empty G to K_2. No branching-tree hypothesis on G, no connectivity assumption, and no need for input decomposition.

## 4. Universal operation for LINEAR mim-width

Separate construction. For integer r≥1 let D_r(G) be the disjoint union of r labeled copies of G, and let L_r(G)=C(D_r(G)). This has 2rn vertices. We prove:

(D) If G is nonempty and k=ℓ(G), then ℓ(L_r(G))≤k+1 for any r≥1.
(E) If h≥1, r≥2h+1, and ℓ(G)≥h, then ℓ(L_r(G))≥h+1.
Consequently r=2n+1 gives ℓ(L_r(G))=ℓ(G)+1 for every nonempty G. Map an empty graph to K_2. Again at most O(n²) vertices, O(n⁴) edges, no input layout required.

### 4.1 Upper

Order the r original copies one after another, within each using an optimal linear mim-width order of G. Extend to an order of all vertices by placing each original w immediately followed by its mate p_w. For any prefix cut, the original-original crossing graph has edges only in a single partially split copy; if no copy is split it is edgeless. Any induced cross matching using only these edges has size ≤k.

At most one original-mate own-pair edge crosses, since each pair appears consecutively. At most one mate-mate clique edge can belong to an induced crossing matching. Furthermore, if an own-pair edge wp_w crosses, its mate p_w lies on one side and an endpoint of any crossing mate-mate edge on the opposite side is also a mate, hence adjacent to p_w. If that edge shares p_w, it is not a disjoint matching; if it does not, this is a forbidden cross edge. Therefore no crossing induced matching can simultaneously use an own-pair edge and a mate-clique edge. At most one edge involving any mate can occur in such a matching, including the case of a cut within a pair. Total ≤k+1. Singleton leaf cuts in the equivalent caterpillar count at most one as usual.

### 4.2 Lower

Fix h≥1 and r≥2h+1. Given an arbitrary linear order of H=L_r(G), consider only the original vertices. The first h and last h among these original vertices touch at most 2h labeled copies of G; if h≤ℓ(G) then n≥2h, so these positions are well-defined. Choose a copy G_0 untouched by those positions. Restriction of the order to its original vertices is a linear order of G, and since ℓ(G)≥h some prefix cut of this order has a cross induced matching of h edges. Lift to a prefix of the full order by taking the cut after the last original of that prefix of G_0. Since G_0 avoids both extrema, all first h original vertices precede every vertex of G_0, and all last h follow every vertex of G_0. The chosen prefix and suffix each include at least one vertex of G_0 (since h≥1). Thus both sides of the lifted cut contain ≥h+1 original vertices. The h edges from G_0 remain induced crossing edges (among their own endpoints). The extension-or-attachments lemma gives h+1. This holds for every order, proving (E).

When ℓ(G)=0, the upper gives ≤1 and the nonempty output has an edge so ≥1. For k≥1 use h=k≤n and r=2n+1. This completes exact linear theorem, including graphs of order one, disconnected or edgeless.

## 5. All fixed thresholds, with linear vertex blowup and ETH

For each fixed integer c≥2, consider the decision problems m(G)≤c and ℓ(G)≤c, respectively. At c=2 NP-completeness and ETH bound are source Theorem 2, credited.

Let c>2 and start with source instance G for corresponding width ≤2. For ordinary mim-width apply the same H_c operation exactly c−2 times (false twin count t=c). For the linear width apply L_{2c+1} exactly c−2 times (number of copies r=2c+1). If G is empty, trivially YES source and can output a fixed edgeless YES instance; otherwise all outputs are nonempty. Claim final width ≤c iff input width≤2.

For YES, induct on j=0,...,c−2 that current width≤2+j. Ordinary bound m(H_c)≤max{m+1,2}≤3+j; linear bound ℓ(L_{2c+1})≤ℓ+1≤3+j. For NO, induct current width≥3+j. At stage j<c−2 use h=3+j≤c, so if ordinary apply (B) with t=c≥h and if linear apply (E) with r=2c+1≥2h+1. Thus next width≥4+j. Final NO has width≥c+1. This induction requires no knowledge of actual width: only the given fixed c determines the replication factor and number of operations.

Each ordinary operation multiplies vertex count by 2c; each linear operation by 2(2c+1). For fixed c, final vertex count is at most (2c)^{c−2}n or (4c+2)^{c−2}n, respectively, linear in n with a constant depending only on c. Explicit output graph construction takes polynomial time (at most quadratic in its number of vertices to enumerate all possible pairs). Each problem belongs to NP for fixed c: provide a branch decomposition of O(n) nodes (or a vertex order), and for each edge cut (or each prefix), verify no induced matching of size c+1 by exhaustively testing O(n^{2(c+1)}) choices of endpoints and pairings, polynomial for fixed c. The source hardness therefore transfers to NP-completeness for every fixed integer c≥2. If such fixed threshold recognition could run in deterministic 2^{o(N)} time for N vertices, then compose with the linear vertex reduction to solve the source threshold-two instance in time poly(n)+2^{o(n)}, contradicting its ETH lower bound. In particular the entire family retains the same qualitative vertex-count ETH barrier.

These operations do not work for general sim-width by the same proof: the clique endpoints of the unaligned attachment matching have many within-side adjacencies, which are ignored by mim-width but not by sim-width. Likewise the one-sided variants require separate arguments. No claim in those cases, nor at threshold one.

## 6. Priority and review gates

Source final proceedings §5 direct live read, confirms exact question and threshold-two predecessor. Source arXiv preprint identifier confirmed by proceedings related version and direct arXiv bibliographic search. Current public repository blakestone-x/math exact searches 2512.06186, Dupré la Tour, exact source title, and mim-width increase returned zero paths; broad mim-width yields unrelated UCT paths. Conventional searches exact source and graph-operation width increase, mim-width corona, all fixed thresholds, and author/followup names found source itself, previous para-NP-completeness, prior one-vertex at-most-one increase observation and a separate new Bonnet approximation hardness theorem, not the exact additive operation above. These are provisional negative screens rather than exhaustive proof of priority. Direct WRS, Diderot and Luminary specialty searches requested from independent prior lane; any overlapping work must be credited and novelty scope narrowed before publication. Avoid treating general approximability or previous threshold-two theorem as new.

Auditor checklist:
1. Candidate graph construction and all within-side edge conventions.
2. Extension-or-attachments lemma even if mates chosen belong to matching's original endpoint vertices: their sole original neighbor lies on the same side, hence no cross conflicts.
3. Upper decomposition all cuts from cherry expansion, no accidentally split pair except singleton leaf.
4. Hall family maximal small sides include no zero-original issues, all nonnested intersecting sides impossible because nt>2h; every original-tree edge representative cut arises by tree restriction.
5. k=0 and k=1 cases, induced C5 proof not dependent on a conjecture.
6. Linear prefix upper own-pair conflict with clique edge; lower choose copy away from first/last h original vertices, not positions in whole graph.
7. Constant t and r threshold transfer, linear vertex blowup vs quadratic edges, source ETH measured vertices.
8. Priority scope separate from earlier para-NP-hardness and Bonnet 2026 approximation.
