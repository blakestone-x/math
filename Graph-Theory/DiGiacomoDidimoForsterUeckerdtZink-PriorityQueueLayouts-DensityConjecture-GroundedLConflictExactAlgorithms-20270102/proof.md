# Priority-queue layouts: linear density bound, complete-graph improvements, and an exact grounded-L conflict model

## 1. Source questions and statements

The primary source is Emilio Di Giacomo, Walter Didimo, Henry Förster, Torsten Ueckerdt and Johannes Zink, *Linear Layouts of Graphs with Priority Queues*, WADS 2025, LIPIcs 349, 29:1–29:17, DOI https://doi.org/10.4230/LIPIcs.WADS.2025.29, full author version https://arxiv.org/pdf/2506.23943, especially §2 (pp. 3–5) and §7 (pp. 14–15). Their §7 asks among other things whether edge density is bounded by universal priority queue number (iv), whether the conflict graphs of a fixed weighted vertex order are χ-bounded and whether finding maximum cliques is NP-complete (v), and about complete graphs (i) and fixed-number recognition (ii). Sergey Pupyrev's July 21, 2026 bibliography of open linear-layout problems, https://spupyrev.github.io/layoutproblems.html, independently records (iv) as the exact question of a function f such that |E(G)|≤f(k)|V(G)| whenever pqn(G)≤k.

We prove the following, for finite simple graphs. In a vertex order, an edge e has left and right endpoints l(e)<r(e), and a real priority w(e). A page is valid when no pair e,f has

    l(e),l(f)<r(e)<r(f) and w(e)>w(f).                 (1)

This is exactly the source's F.1: edges ending at a given vertex are extracted before any edge starting there is inserted; among simultaneously active edges with different right endpoints the earlier-ending one must not be heavier. Ties in the priority are permitted, as in the source. Write p(G,w,≺) for the minimum pages for a prescribed order, p(G,w) for the minimum over orders, and `pqn(G)=max_w p(G,w)` for the universal priority queue number. The maximum exists, being over finitely many weak priority orders. All of our algorithms on numerical weights use comparisons and hence apply to any exactly comparable finite priorities, with polynomial bit complexity for rational inputs.

**Theorem A (source §7(iv), complete affirmative answer).** If pqn(G)=k≥1, then G is (5k−1)-degenerate. In particular

    |E(G)| ≤ (5k−1)|V(G)|.                             (2)

Thus bounded universal priority queue number implies bounded density, uniformly for all subgraphs. The dependence O(k) has optimal order, since pqn(K_{k+1})≤k by assigning each right endpoint a separate page. For graphs with at least one edge the degeneracy lower bound is equivalently pqn(G)≥ceil((degeneracy(G)+1)/5). Edgeless graphs have pqn(G)=0.

**Theorem B (source §7(i), improved bounds).** For n≥2,

    pqn(K_n)≥ceil(n/5),     pqn(K_{n,n})≥ceil(n/3).      (3)

The second inequality in fact holds for n≥1. The source Theorem 3 and Corollary 4 gave leading constants (3−√5)/4 ≈0.191 for K_{n,n}, and (3−√5)/8 ≈0.0955 for K_n. We improve those constants using an elementary grid bound and arbitrary interleaved cuts. We do not determine exact priority queue numbers.

**Theorem C (source §7(v), complete answers).** The conflict graphs whose vertices are edges of a weighted graph in a prescribed vertex order, with adjacency (1) in one direction, are exactly the grounded L-graphs. In fact every grounded L-graph has such a realization by a weighted *matching* with distinct integer priorities. Consequently, with ω the maximum clique size,

    ω ≤ p(G,w,≺)=χ(conflict graph) ≤17 ω^4.            (4)

Maximum clique (and maximum weight clique with arbitrary rational profits) is computable in polynomial time from the ordered weighted instance. This answers both questions in §7(v), using the published theorem of Davies–Krawczyk–McCarty–Walczak for the upper coloring bound.

**Theorem D (fixed-order further algorithms and complexity).** For each fixed k≥4, deciding p(G,w,≺)≤k is NP-complete even for a matching with all endpoint positions distinct and integer priorities. For k≤2 it is polynomial. The k=3 case and recognition without a supplied order are not resolved here. For every supplied weighted order, the independent-set generating polynomial of its conflict graph has a polynomial-size arithmetic circuit, and can be evaluated exactly on arbitrary rational vertex activities, in O(m³) arithmetic operations, where m=|E(G)|. In particular the number of all single-page compatible edge subsets, their complete size distribution, a maximum-profit such subset, and an exact uniform sample are polynomial-time computable. The same holds directly from a supplied grounded L representation. We make no claim about recognition of grounded L-graphs without a representation or counting full proper colorings.

These are separate statements: universal worst-case weights in A–B are essential, since any graph has a one-page layout if all priorities are equal; C–D are fixed input weight and fixed order statements.

## 2. The inversion grid inequality

Consider a cut between consecutive vertices of an arbitrary spine order. Suppose every crossing edge under consideration has a weight from an ordered set of s values, and at each of the r chosen right endpoints the crossing edges under consideration have pairwise distinct weights. Use a grid with r columns (these right endpoints in spine order) and s rows (weights in increasing order). Put a black cell in column j and row i for the unique corresponding crossing edge, if present. For any black cells on a common anti-diagonal i+j=c, the right endpoints increase as weights strictly decrease. All of their left endpoints belong to the prefix side of the cut, before all these right endpoints. Thus every pair of those edges is forbidden by (1), even if their left endpoints coincide. At most k black cells occur on each anti-diagonal if the order has a k-page layout.

For 0≤k≤min(r,s), the resulting total bound is

    #black ≤ k(r+s−k).                                (5)

Indeed the grid anti-diagonal lengths increase from 1 to min(r,s), have a plateau at that value, and then decrease to 1. Exactly two diagonals have each length 1,...,k−1, and r+s−2k+1 diagonals have length ≥k. Summing the upper bounds min(k,length) gives k(k−1)+k(r+s−2k+1)=k(r+s−k). The case k=0 is immediate. This argument needs no assumption on which cells are present, whether the original graph is bipartite, or whether some different cells in one row represent tied weights.

## 3. A bounded local priority palette forces density

We show that if a simple graph H has minimum degree d≥1, there exists a single weight assignment from {1,...,d+1} such that no order admits k pages whenever d≥5k, k≥1.

At each vertex v, choose exactly d distinct incident edges and call those edges marked at v. Each edge can be marked at zero, one, or both endpoints. Consider the graph H_2 consisting of edges marked at both endpoints. Its maximum degree is at most d, because a mutually marked edge at v must be one of v's d marks. By Vizing's classical edge-coloring theorem, H_2 has a proper edge-coloring with colors {1,...,d+1}. Give each mutually marked edge this color as its numerical priority.

At each vertex v, give its remaining singly marked edges pairwise distinct colors not yet used by mutually marked edges at v. This is possible: there are d marked edges and d+1 colors. These assignments are independent across vertices, since an edge that is singly marked is assigned a priority only by its marking endpoint. Its color at the other endpoint may coincide with some colors there, but that other endpoint did not mark it, so this does not affect our requirement. Color any unmarked edges arbitrarily, for example 1. We have achieved the sole property needed below:

    every vertex has exactly d selected incident edges,
    with pairwise distinct priority values in {1,...,d+1}.      (6)

We do not require the entire graph's coloring to be proper, nor that unselected edges incident to a vertex have colors distinct from its selected edges.

Now take any vertex order and suppose its weighted graph admitted a k-page layout, where d≥5k≥5. Set r=2k and take as right block its rightmost r vertices. This makes sense since |V(H)|≥d+1>r. At each right vertex v, at most r−1 of its selected marked edges can have their other endpoint in the right block, by simplicity. Therefore at least d−r+1 selected marked edges from that vertex cross our cut. They are pairwise distinct in priority by (6). Even if such an edge was marked additionally on the left, we count it only in the column of its unique right endpoint. With s=d+1, (5) gives

    r(d−r+1) ≤ k(d+1+r−k).                           (7)

Substitution r=2k yields

    2k(d+1−2k) ≤ k(d+1+k),
    hence k(d+1−5k) ≤ 0.

This contradicts d≥5k, because k≥1. Thus the weighting is independent of the proposed layout, and it prevents all k-page orders simultaneously.

Universal pqn is subgraph-monotone: extend any priority assignment of a subgraph to the remaining edges and restrict the resulting layout. Criterion (1) is preserved by deleting edges and vertices. Hence if pqn(G)=k≥1, every subgraph H of G must have minimum degree at most 5k−1, by our construction. This is precisely degeneracy≤5k−1, proving (2) by the usual deletion order in which each vertex contributes at most 5k−1 edges to not-yet-deleted vertices. No unweighted density claim for a single favorable weight function is made. This completes the literal source §7(iv).

For a sharp-order lower example, K_{k+1} has universal pqn at most k: assign all edges ending at the j-th vertex to its own page, for j=2,...,k+1. There are no two distinct right endpoints on such a page, independent of priorities. It has edge density k/2. Therefore the best possible density function is at least linear and our linear upper bound has the correct order. We do not claim sharp leading constant 5.

Vizing's theorem is the classical result for simple graphs, V. G. Vizing, *On an estimate of the chromatic class of a p-graph*, Diskret. Analiz 3 (1964), 25–30. One could avoid it and still obtain an O(k) bound by greedily coloring H_2 in at most 2d−1 colors. The d+1 palette is responsible for the coefficient 5 above.

## 4. Complete and balanced complete bipartite graphs

Since K_n has minimum degree n−1, Theorem A yields n−1≤5k−1 and k≥ceil(n/5). In the bipartite case use a proper edge-coloring of K_{n,n} by n priorities directly, e.g. on indexed parts A={a_i}, B={b_j}, the edge a_i b_j has priority 1+(i+j mod n), with i,j=0,...,n−1. At every vertex the n priorities are distinct.

Suppose an arbitrary order has k pages with 1≤k<n/3. Use right block of size r=2k, and let a,b be its vertex counts in parts A,B. All edges crossing from its vertices to the left block produce distinct priority cells within each column. Their count is

    a(n−b)+b(n−a) = rn−2ab ≥ rn−r²/2,               (8)

where ab≤r²/4. We deliberately use every right endpoint in both parts, not just one separated bipartite component. The anti-diagonal conflict condition uses only which side of the order cut contains the endpoints, not the original bipartition. Here s=n, so (5) with r=2k implies

    2kn−2k² ≤ k(n+k),
    hence k(n−3k)≤0,

contradicting n>3k. The graph has at least one edge, hence k≥1, so all small n are also covered. Thus pqn(K_{n,n})≥ceil(n/3).

The original authors' Thm 3 uses a half-by-half separated sublayout after a proper matching-color assignment. The grid itself is an antecedent and explicitly credited. The improvement is the simultaneous inclusion of both parts and freely sized final cut, and the arbitrary graph local palette of §3 is a distinct extension. The upper bounds n−1 and n, respectively, from the source still apply, and the exact constants remain open here.

## 5. Exact grounded L model, including all degeneracies

Let H denote the conflict graph of a fixed ordered weighted instance. Each of its m vertices represents an edge of the original graph. We first eliminate ties without changing H, by replacing the ordered instance by a matching with distinct endpoint coordinates and weights.

For each original vertex position, create separate endpoint copies for all edges incident there. Place right-endpoint copies before left-endpoint copies in that position's group. Among the right-endpoint copies at the same position use nondecreasing original weight, breaking equals arbitrarily. Left-endpoint copies can be put in any order. Original vertex positions remain consecutive groups in their original order. Assign positive distinct integer weights by ranking original weights and breaking equal-weight ties in **increasing order of the new right-endpoint position**. Each original edge becomes one edge of the matching joining its two new endpoint copies. Consequently all endpoint coordinates are distinct, and priorities are distinct.

This preserves conflict adjacency exactly. If two original right endpoints were equal, their new positions are in increasing weight order; they cannot form a strictly decreasing pair, and no conflict was present originally. If two right endpoints differ, their relative order is unchanged. For such a pair with original r(e)<r(f), the left endpoint of f is before the new right endpoint of e if and only if its original position was strictly before r(e), including precisely the requirement that an edge starting at the same original vertex where one ends is not simultaneously active (right copies first). The condition that the priority of e exceeds that of f is preserved for unequal weights, while equal weights acquire increasing priority with increasing new right endpoint, producing no new conflict. Thus (1) holds for the matching exactly when it held originally.

Write `a_i<b_i` for the resulting endpoints and `h_i>0` for distinct priorities. For edge i take the compact geometric set

    L_i = ({b_i} × [0,h_i]) ∪ ([a_i,b_i] × {h_i}).      (9)

It consists of a vertical segment up from the x-axis and a horizontal segment extending left from its top. Reflection in a vertical axis turns these shapes into the usual common-grounded upside-down L of the literature. If b_i<b_j, the two distinct vertical segments cannot intersect, and their horizontal segments lie at different heights. The horizontal segment of i cannot reach the vertical segment of j. The only possible intersection is the vertical segment of i with the horizontal segment of j. It occurs exactly when

    a_j < b_i < b_j   and   h_j < h_i.                 (10)

All coordinates and heights are distinct so non-strict endpoint versions are equivalent. Since a_i<b_i is automatic, (10) is precisely the conflict criterion (1). This proves that H is a grounded L-graph, even with the source's possibly equal right endpoints, shared endpoints, and tied weights before the normalization.

Conversely consider any finite grounded L-representation; reflect if necessary so every horizontal segment extends left, and identify shapes with coordinates (a_i,b_i,h_i), a_i≤b_i and h_i≥0, using (9). If all endpoint x-coordinates and heights are distinct, we immediately realize its intersection graph by a matching with an edge from a_i to b_i and weight h_i. Ranking the coordinates gives integer endpoints and priorities. To cover all potentially degenerate representations, first consider distinct b_i values and equalities. For b_i<b_j (before perturbation), two shapes intersect if and only if a_j≤b_i and h_j≤h_i: the ordinary possible vertical/horizontal intersection gives this condition; if h_i=h_j their horizontal segments intersect under the same condition. For b_i=b_j they intersect at their shared anchor, independently of their heights and left endpoints.

To preserve these adjacencies while making all coordinates strictly ordered, at each common old x-coordinate place all left-endpoint copies before all right-endpoint copies. Order common old right-endpoint copies by nonincreasing old height, with arbitrary fixed tie-breaking. Order all remaining left-endpoint copies arbitrarily within their group. Rank these endpoint copies by their new unique positions. Rank heights positively, breaking equal old heights in **decreasing** order of new right-endpoint positions. Every individual edge has new a_i<b_i even if its original horizontal segment had zero length. For a pair with old b_i<b_j the new strict inequality a_j<b_i is equivalent to old a_j≤b_i, and new strict h_j<h_i is equivalent to old h_j≤h_i; therefore its adjacency is preserved. For a pair with old b_i=b_j, whichever new right endpoint comes first has strictly greater new height, and each new left endpoint precedes that pair's right endpoints (its old left endpoint was ≤ their old common anchor). Consequently (10) holds in the appropriate direction, preserving that edge of the intersection graph. This proves the converse, including all degeneracies.

This two-way equivalence is representational and exact, not only an embedding into a larger class. Its forward conversion uses 2m distinct integer endpoint coordinates and m distinct positive integer priorities.

## 6. Clique, coloring, and fixed k

A p-page partition for the input ordering is exactly a proper p-coloring of H, by (1). James Davies, Tomasz Krawczyk, Rose McCarty and Bartosz Walczak, *Grounded L-Graphs Are Polynomially χ-Bounded*, Discrete & Computational Geometry, DOI https://doi.org/10.1007/s00454-023-00592-z, arXiv https://arxiv.org/pdf/2108.05611, Theorem 1, prove χ(H)≤17 ω(H)^4 for this exact class of grounded shapes. Their definition on p.1 uses vertical segments grounded on x-axis, with horizontal segments extending right from their top; this is precisely the reflection of (9). This theorem proves (4) and answers the first part of §7(v). We make no claim to a new coloring theorem for geometric graphs. The equality of classes shows that bounds for this priority-queue conflict class and grounded L-graphs are equivalent questions.

There is a direct polynomial maximum-clique algorithm with no geometric theorem needed. Normalize to unique endpoints and priorities as in §5. A clique's intervals (a_i,b_i) have a common interior point: take the smallest right endpoint b_* of its edges; for every other edge the left endpoint is strictly smaller than b_* by pairwise conflict, and its right endpoint exceeds b_*. The edge giving b_* has a_i<b_* itself. Thus any cut just to the left of b_* and past the largest selected left endpoint crosses all clique edges. Conversely at any cut, edges in increasing right-endpoint order form a clique exactly when their priorities are strictly decreasing. This is a longest decreasing subsequence problem.

Enumerate the O(m) gaps in the normalized endpoint sequence; at each gap keep the edges crossing that cut, sort by increasing right endpoints and find the longest strictly decreasing priority subsequence. Standard dynamic programming using a range maximum indexed by compressed priority rank takes O(m log m) time per cut, so O(m² log m) total (or ordinary quadratic subsequence DP suffices for a polynomial bound). Tracking predecessors gives a maximum clique and its size. With arbitrary rational profits on the conflict vertices, replace length by profit and allow the empty subsequence; range maxima still apply, including negative profits. This answers the second half of §7(v): computing ω is in P, not NP-complete unless P=NP. In fact ω is exactly the maximum inversion length in their sense, as they observed; the active common-cut computation makes the polynomial algorithm explicit.

For the fixed-order part of §7(ii), k=0 is trivial, k=1 asks whether H is edgeless, and k=2 is bipartiteness of H. For NP-hardness at any fixed k≥4 use the classical k-coloring hardness of circle graphs given a chord diagram. Walter Unger, *On the k-colouring of circle-graphs*, STACS 1988, LNCS 294, 61–72, DOI https://doi.org/10.1007/BFb0035832, is the standard source. The exact input convention and fixed-k scope are corroborated in the modern author papers: Patricia Bachmann, Ignaz Rutter and Peter Stumpf, *On 3-Coloring Circle Graphs*, JGAA 28(1) (2024) 389–402, p.390, https://jgaa.info/index.php/jgaa/article/download/2991/2994/2998; and Haun, Merker and Pupyrev, *Forbidden Patterns in Mixed Linear Layouts*, arXiv:2412.12786, p.25, https://arxiv.org/pdf/2412.12786, explicitly describing Unger's source problem as distinct-endpoint ordered chords and equivalently ordered matchings. The original Unger chapter was not retrievable directly in our web access, so we cite the classical result with these accessible corroborations rather than implying direct full-text inspection.

Cut the circle at a nonendpoint to list all endpoints on a line. For chord i write a_i<b_i, and use it as an edge of an ordered matching, with priority h_i=2m+1−a_i, where a_i is its integer position. For b_i<b_j, (10) is equivalent to

    a_i<a_j<b_i<b_j,

which is exactly alternation of the two chord endpoints. Thus the matching's conflict graph is the given circle graph, with its proper k-colorings equal to its fixed-order k-page layouts. The construction takes polynomial time and uses distinct positive integer priorities. Membership in NP follows from checking each pair of edges assigned to the same page. This proves the asserted fixed-k hardness. It does not address the k=3 case, for which one should not assume circle-graph 3-colorability to be NP-complete, nor the unprescribed-order problem (an unordered matching has universal pqn=1).

## 7. Direct weighted single-page counting and optimization

The normalized matching representation of §5 gives a particularly simple additional algorithm using its highest-priority vertex as a separator. Use integer endpoints 1,...,2m and heights h=1,...,m, each occurring once. Let i(h) be the unique edge of height h. For assigning arbitrary rational activities z_i to edges, let

    F(A,B,h) = sum_{I independent} ∏_{i∈I} z_i,       (11)

where I ranges over the subsets of edges with A≤a_i<b_i≤B and height h_i≤h, that form one valid priority queue (equivalently independent sets of H). Use F=1 for h=0 or A≥B; otherwise if i(h) does not have both endpoints in [A,B], use F(A,B,h)=F(A,B,h−1).

When i=i(h) is eligible, split by whether i is selected. Excluding i gives F(A,B,h−1). If it is included, every remaining edge j has strictly lower height. If b_j<b_i, it cannot conflict with i because the earlier-ending edge j has lower priority. If b_j>b_i, then i and j conflict precisely when a_j<b_i. Therefore the only permissible later-ending edges are wholly to the right of b_i. All permitted earlier-ending edges are wholly to its left, since a_j<b_j<b_i. These two families have disjoint endpoint intervals; pairs drawn one from each family never conflict. Accordingly, exactly

    F(A,B,h) = F(A,B,h−1)
       + z_i F(A,b_i−1,h−1) F(b_i+1,B,h−1).           (12)

No independent set is duplicated: whether the highest edge is included is unique, and if included, its two subfamilies are recovered by the side of b_i. Note that the left subinterval need not exclude edges intersecting the interval [a_i,b_i], since their lower priority and earlier ending prevent conflict with i. In contrast, the right subinterval condition is on the entire edge and not merely its right endpoint.

There are O(m³) triples A,B,h and O(1) additions/multiplications per, in bottom-up order of increasing h. The target is F(1,2m,m). This is a polynomial-size arithmetic circuit for the multivariate independent-set generating polynomial. Evaluating with all z_i=1 counts all compatible subsets in exact integers (at most 2^m); with all z_i=z, retaining coefficients gives their size distribution in polynomial time. For rational z_i, numerator/denominator bit lengths remain polynomial: each monomial is square-free; every state can be brought to a common denominator given by the product of all relevant input denominators, and the absolute numerator is bounded by a product of (|numerator|+denominator) over the same edge list. This also handles signed rational activities. The arithmetic operation count is O(m³); polynomial bit complexity follows from these bounds.

The analogous max-plus recurrence replaces the multiplication of the two independent subfamilies by addition, and the sum of excluded/included cases by maximum, assigning the chosen edge its profit. It yields maximum-weight single-page compatible subset for arbitrary rational profits, with the empty subset permitted. Backtracking gives a witness. For nonnegative integer counts z_i=1, choosing inclusion with probability equal to its branch count divided by the whole state's count and independently drawing the two states in the included branch gives an exact uniform sampler. It uses polynomially many random bits in expectation via exact sampling of finite uniform integers, or equivalently is an exact Las Vegas randomized algorithm. For positive rational activities the same construction samples the normalized product-weight distribution.

Classical adjacent results: the polynomial maximum-weight independent-set algorithm for supplied outerstring representations is due to J. Mark Keil, Joseph S. B. Mitchell, Dinabandhu Pradhan and Martin Vatshelle, *An algorithm for the maximum weight independent set problem on outerstring graphs*, Computational Geometry 60 (2017), 19–25, https://www.sciencedirect.com/science/article/pii/S092577211630044X, with O(N³) segment complexity. That already implies the optimization result since (9) is a two-segment grounded string. More recent exact/fine-grained optimization appears in *Computing Maximum Independent Set on Outerstring Graphs and Their Relatives*, https://arxiv.org/abs/1903.07024. Our specific recurrence is a direct weighted counting/circuit version, not a first maximum-independent-set algorithm for geometric graphs. We do not infer counting for arbitrary outerstring graphs or any result about optimizing the spine order.

## 8. Scope and exact source separation

The core density proof is new relative to the original question as stated: the source itself establishes a universal linear lower bound on complete graphs through a proper matching-colored grid and asks whether density is bounded. Our local marked-edge construction uses only d+1 ranks regardless of the graph's maximum degree; it is the step that extends that grid argument to arbitrary graphs with unbounded maximum degree and yields a degeneracy bound. In the complete case we improve their lower constants, not the original scale Θ(n). The exact conflict model connects their literal two-part question (v) to the earlier independent geometric theory; that earlier theorem and the classical circle-graph hardness are essential explicitly credited dependencies. The independent-set circuit generalizes just the supplied-order selection problem. The source's outerplanar bounded-number question, exact complete-graph constants, universal fixed-k recognition, and the unresolved fixed-order k=3 question are not claimed here.

Source and current-prior checks, independent mathematical audits, and finite exact diagnostics will be appended on freeze. No external peer review or Lean formalization claim.

## 9. Independent audits and exact finite diagnostic (January 2, 2027)
The 27,279-byte mathematical manuscript was independently reconstructed by the research director, prior and discovery agents. All three verified the full grid/density proof, local marked-edge palette, both complete-graph constants, exact two-way geometric model including tied weights and coincident endpoints, clique and fixed-k hardness, and weighted independence circuit/bit complexity without finding a gap. The actual DKMW arXiv:2108.05611 p. 1 Theorem 1 was inspected and states the exact (17\omega^4) bound for the reflected grounded L-shapes. The corresponding published theorem is DCG 70 (2023), 1523–1550, Theorem 1.1. The actual author version of Haun–Merker–Pupyrev, arXiv:2412.12786, p. 25 Theorem 22 proof, explicitly states Unger's supplied distinct-endpoint chord hardness for every fixed k≥4, as does the BRS 2024 source cited in §6. The original Unger chapter was inaccessible directly. The actual DDFUZ full author version pp. 3–5 and 14–15 and WADS proceedings §7 were directly checked.

The portable exact diagnostic `PriorityQueue-ExactGridGroundedLCountingDiagnostic-20270102.js` (4,858 bytes) passed 1,000 ordered or grounded representations (including equality degeneracies), 11,583 pair comparisons, all 74,954 binary grids of dimensions 1–4 by 1–4, 35 marked-palette instances and 7,200 complete spine order tests. For the represented instances it independently compared exact signed-integer activity sums, maximum independent profit, maximum clique and weighted clique by exhaustive subset enumeration. The finite checks are diagnostic, not substitutes for the proof.

The complete own-tree search at main pin 13bc15db found no DDFUZ, priority-queue conflict or grounded-L packet. Broad fresh current and last-90-day source queries for universal priority queue density/degeneracy, grounded-L conflict graph and independent-set enumeration located the cited classical and 2025 sources, Pupyrev's July 2026 still-open density question, and distinct geometric optimization results; no matching current solution was located. The prior-agent raw WRS/AIRR gate at 11:10 UTC searched 14,045 and 5,377 records and found no matching priority queue or grounded-L conflict result. These scoped current checks are not guarantees of priority, external peer review, or machine formalization.

Final expanded prior-agent raw gate at 11:15 UTC: WRS 14,045 records and AIRR 5,377 records, author combinations Di Giacomo/Didimo/Ueckerdt/Zink and topic aliases priority queue layout/density/number/graph, grounded L, conflict graph independent set/queue, returned zero matching records. Final scoped GREEN. Mathematical text unchanged.
