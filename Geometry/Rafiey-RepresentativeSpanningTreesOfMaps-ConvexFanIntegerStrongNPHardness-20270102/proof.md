# Strong NP-hardness of representative spanning trees of convex fan maps

January 2, 2027. Strictly stronger geometric special case of the already established NP-hardness of CCCG 2025 Question 6. All cells are convex, every occupied cell has at most two special points, and all coordinates can be integral of polynomial magnitude.

## 1. Exact source and earlier results

Arash Rafiey, “Spanning Trees of Maps,” Question 6 in H. Akitaya, S. Kamali, S.-M. Seyed-Javadi, F. Stock, *Open Problems from CCCG 2025*, printed p.375, https://cccg-wads-2025.eecs.yorku.ca/CCCG_2025_Open_Problems.pdf, actual question: find a minimum-weight representative spanning tree in a rectangular map subdivided by finitely many line segments into connected regions, each containing finitely many designated special points (possibly none). Every two special points whose distinct regions share a boundary point are connected by an edge of Euclidean length. Exactly one special point must be selected per nonempty region. The source asks the computational complexity. In particular the adjacency convention explicitly allows a single common boundary point, not necessarily a boundary segment of positive length; empty regions contribute no vertices to the representative tree.

The repository already contains an exact prior-derived NP-hardness result for the literal question: immutable https://github.com/blakestone-x/math/blob/d3d61b1560a27086e69144311aeae820f5e675a7/Geometry/Rafiey-CCCG2025-Q6-Representative-Spanning-Trees-NPHardness-20261227/paper.md (December 27, 2026). Its theorem uses arbitrary connected generally nonconvex polygonal ribbon regions, with at most two special points per region, O(1) rational edges per occupied region, and a common hub point. It transfers the 2006 geometric generalized MST X3C reduction of Corinne Feremans, Alexander Grigoriev and René Sitters, DOI 10.1007/s10288-006-0012-6, to literal map adjacency. Section 5 of that prior manuscript explicitly distinguishes convex-region hardness, strong NP-hardness after map realization, and unrestricted NP membership as not established there.

The present result is an independent direct reduction from Vertex Cover, proving the stricter convex-region and bounded-integer geometry class. It does not claim the first resolution of Question 6 or of Euclidean generalized MST hardness. The earlier at-most-two-points and common-hub restrictions are also explicitly credited, not new in isolation.

**Theorem.** The decision version of representative minimum spanning tree for maps is NP-hard even under all of these simultaneous restrictions:

* the rectangular map is subdivided into convex triangles and two convex quadrilaterals by a fan of straight segments emanating from a single boundary point of the rectangle;
* every nonempty region is a triangle containing one or two special points strictly in its interior;
* every two nonempty regions have the common fan apex as a boundary point, so all cross-region pairs of special points are allowed;
* after a common dilation all map vertices, special points and the budget are integers of magnitude polynomial in the input size of the original Vertex Cover instance;
* for every valid representative selection in the constructed map, its exact minimum spanning tree cost is an integer after that dilation and is computable by a particularly simple formula.

Thus the decision is strongly NP-hard in the stated geometric restriction. On the explicit recognizable coordinate template constructed below the decision is NP-complete, with no issue of irrational Euclidean-length comparisons. We make no assertion of NP membership for arbitrary rational-input maps, or hardness for positive-length-only region adjacency.

## 2. Vertex Cover and facility choices on integer columns

Let the Vertex Cover instance be a finite simple graph H, with M≥1 vertices indexed by i=1,...,M, N≥1 edges indexed by j=1,...,N, and integer cover budget k, 0≤k≤M. This restricted Vertex Cover problem is NP-complete; the cases with no edges or trivial k can be handled before making the reduction.

Associate a facility to each vertex i. Place its mandatory anchor a_i at

    a_i=(x_i,0), x_i=10i.                                  (1)

Each anchor will lie alone in its own region and must be selected.

Associate an element region to each graph edge j. It will have exactly two candidate special points, one at each column corresponding to the two endpoints of that edge. Set

    D=1000 M², ε=1/(16 M N), O=(−D,−1).

For each edge j define slope

    s_j=(2+jε)/D.

If vertex i is an endpoint of edge j, place the special point

    p_{ij}=(x_i, −1+s_j(D+x_i)).                           (2)

Thus selecting exactly one representative of edge j amounts to assigning that edge to one of its endpoints.

The y-coordinate in (2) is

    h_{ij}=1+jε+(2+jε)x_i/D.                              (3)

In particular

    1≤h_{ij}≤1+1/(16M)+(2+1/(16M))/(100M)<1+1/(8M)<2.    (4)

The inequality uses j≤N and x_i≤10M; indeed the increment beyond 1 is at most (1/16+2.0625/100)/M<1/(8M). Both candidate points of a given edge lie on the same ray of slope s_j from O; at a fixed column candidates of distinct edge indices have distinct heights; anchors have height zero. All designated points are distinct.

For any representative choice, let S be the set of facility columns occupied by at least one selected edge candidate. Then S is a vertex cover of H, since every graph edge has one selected endpoint. Conversely every vertex cover gives an assignment of each graph edge to an endpoint in that cover, with occupied set contained in the cover.

## 3. Convex triangular regions with common point-contact adjacency

We now realize the designated groups as a map of precisely the type asked for in Question 6. The anchor a_i lies on the ray from O with slope

    b_i=1/(D+10i).

The b_i are all distinct and smaller than 1/D. All the s_j are distinct and greater than 2/D. To obtain a common integer scaling without taking a possibly enormous least common multiple of the denominators of the b_i, define the polynomial integer

    Q=100(D+10M)² · (16 M N D).

It is divisible by 4 and by 16 M N D, the common denominator of all s_j. Round each b_i to a closest multiple of 1/Q, denoted b'_i (break ties arbitrarily). Thus |b_i−b'_i|≤1/(2Q). For every anchor ray use interval [b'_i−2/Q,b'_i+2/Q], and for every edge ray use interval [s_j−2/Q,s_j+2/Q]. These closed intervals are mutually disjoint with positive separations. To verify:

* Adjacent anchor slopes have difference 10/[(D+10i)(D+10(i+1))] ≥10/(D+10M)², which is greater than 5/Q; rounding can reduce it by at most 1/Q, leaving more than 4/Q.
* Distinct edge slopes have gap at least ε/D=1/(16 M N D)>4/Q.
* Anchor and edge centers differ by more than 1/D−1/(2Q), which exceeds 4/Q because Q>5D.

Each true anchor slope b_i is strictly inside its assigned interval, and each s_j is inside its edge interval. All intervals have strictly positive endpoints.

Let B=10M+1. Take rectangle

    R=[−D,B]×[−2,4].

Its left boundary contains O=(-D,-1). For every slope endpoint t=c±2/Q of every one of the M+N assigned slope intervals, insert the finite line segment from O to (B,−1+t(D+B)) on the right boundary. All these right endpoints lie strictly between vertical coordinates −2 and 4: the smallest slope is positive; the largest is at most (2+1/(16M))/D+2/Q, giving a right endpoint less than 2, since (D+B)/D≤1+11M/(1000M²)≤1.011 and the extra term 2(D+B)/Q is less than 1/10. Thus the fan is entirely inside R and the segments have no crossing except their common endpoint O.

The map cells between successive fan rays are triangular sectors with apex O and vertical bases on the right boundary. Each assigned slope interval is between two consecutive rays; no other endpoint lies between them because assigned intervals are disjoint. Its triangular cell is therefore an individual region. The two end cells below the lowest ray and above the highest ray are convex quadrilaterals. Cells between assigned intervals are empty triangular cells.

An anchor a_i is in the interior of its own triangular cell because its ray slope b_i lies strictly in the assigned interval and its x-coordinate is strictly between −D and B. Likewise each p_{ij} lies strictly inside the cell for edge j, because its true slope is s_j and −D<x_i<B. No designated point lies in a filler cell. Each occupied cell contains exactly the intended point or pair of points, and the region interiors are pairwise disjoint.

Every occupied cell has O on its boundary. The full graph of special points therefore has every cross-region edge, exactly as allowed by the literal source boundary-point convention. The filler is harmless: none of its cells contain designated points. The source imposes no noncrossing requirement on the edges of the representative tree beyond their endpoints' allowed region adjacency. Even if one separately required noncrossing tree edges, the optimum tree used below is noncrossing (vertical subtrees over each facility and horizontal anchor links, meeting only at the intended endpoints).

The construction uses O(M+N) line segments and O(M+N) special points. Its rational coordinates have common denominator dividing Q: all ray endpoints follow from integer D,B and centers c that are multiples of 1/Q; candidate heights have denominator dividing 16 M N D; anchors and rectangle vertices are integer. Common dilation by Q therefore makes all coordinates integer. Since D, Q, B and every original coordinate have polynomial magnitude in M+N, the dilated integer coordinates do also. All steps are rational arithmetic with polynomial bit complexity.

## 4. Exact optimal tree cost for a selection

Fix any representative selection. It contains all anchors and exactly one candidate per edge region. All cross-region edges on selected points are allowed by the shared apex. Hence the minimum tree for the selection is its ordinary Euclidean MST.

For each column i, points are collinear with distinct y-coordinates, include a_i at 0, and are all between 0 and 2 by (4). Every within-column edge has length less than 2; every between-column edge has length at least 10, simply by the difference of their x-coordinates.

It follows by Kruskal's MST algorithm (or the cut/exchange property) that the vertices in each column form a connected MST before any intercolumn edge is added. The cost of the MST in a fixed occupied column is its vertical range, because consecutive points can be joined vertically with that total length, and any connected tree contains a path from bottom to top of total length at least that range. The range is zero if no edge candidate is selected there. Otherwise it is the maximum h_{ij} among selected edge candidates at that column.

After contracting each column's vertical tree, connecting M components requires M−1 intercolumn edges, each of length at least 10, and there exists a chain of consecutive anchors using M−1 edges of length exactly 10. Thus the intercolumn optimum is exactly 10(M−1). The exact cost for the selection is

    C=10(M−1)+Σ_{i∈S} max{h_{ij}:p_{ij} is selected}.       (5)

Equivalently,

    10(M−1)+|S| ≤ C < 10(M−1)+|S|+1/8,                  (6)

because (4) bounds each excess over one by strictly less than 1/(8M), and |S|≤M.

The tree realizing (5) uses adjacent vertical points in each column and the anchor chain. Its edges meet only at shared vertices and never cross transversely; it has no edges passing through other selected vertices, since each internal vertical edge connects consecutive points and each horizontal anchor edge connects consecutive columns, with all other selected vertices at positive height. Thus optimality still holds if crossing-free straight-line tree edges are additionally required in this restricted class, although this extra restriction is not needed for the literal source.

Take the decision cost threshold

    T=10(M−1)+k+1/4.                                     (7)

If H has a vertex cover of size at most k, assign each edge to one endpoint in that cover. The resulting selection has |S|≤k and cost <T by (6).

Conversely, if some representative tree has cost ≤T, its representative selection has minimum cost at most that same value. Equations (5)–(6) imply |S|≤k because |S| is integer and |S|≥k+1 would force cost at least 10(M−1)+k+1>T. Its S is a vertex cover, so the original instance is YES.

This is an exact many-one decision reduction. After the common dilation by Q, multiply T by Q; the desired threshold is then integral, since Q is divisible by 4. All relevant numerical magnitudes, including the scaled threshold, are polynomially bounded in M+N. This proves the stated strong NP-hardness under bounded integer coordinates.

## 5. Restricted decision membership and exact scope

On this coordinate template, a certificate consists simply of the chosen endpoint for each two-point edge region. Formula (5) allows its minimum attainable tree cost to be computed exactly by rational arithmetic; after dilation it is an integer. Verification against the threshold is polynomial time. In particular the decision restricted to this template is NP-complete, with no sum-of-square-roots barrier.

The template can, if desired, be defined explicitly by supplying the list of facilities and groups with the map and checking the prescribed formulas (1)–(4), the fan endpoints and threshold. It is a polynomial-time recognizable subclass: from a map in the prescribed orientation the singleton anchor cells give the facility coordinates, the other cells supply each two-element edge group, and D, ε, Q and all slope intervals are fixed arithmetic formulas, with the common scaling recoverable from rectangle dimensions or allowed as a supplied template parameter. A looser recognizable subclass suffices as well: maps with all occupied cells sharing an apex, a singleton anchor at each separated column, and all other special points in a thin strip just above the anchors, with within-column distances less than the constant column separation and equal-spaced column anchors. Every selected MST there has the same rational cost structure (5), whether or not the map comes from the exact Vertex Cover template.

For arbitrary maps with arbitrary rational Euclidean distances the decision upper-class problem is different; the general optimum entails sums of square roots. This proof neither asserts membership in NP for arbitrary inputs nor invokes it. It establishes hardness even with convex regions and integer polynomially bounded coordinates, a stricter geometric scope than the earlier repository transfer via generally nonconvex ribbons. The earlier at-most-two-points, common-point adjacency and rational map hardness are explicitly prior credited.

We do not address variants that disallow point-only adjacency, that require a bounded number of cells incident to any map vertex, or that restrict cells to a rectangular unit grid. The example has a single shared vertex of unbounded degree by design.

## References

* A. Rafiey, “Spanning Trees of Maps,” in H. Akitaya, S. Kamali, S.-M. Seyed-Javadi and F. Stock, *Open Problems from CCCG 2025*, Question 6, printed p.375. https://cccg-wads-2025.eecs.yorku.ca/CCCG_2025_Open_Problems.pdf.
* C. Feremans, A. Grigoriev, R. Sitters, “The geometric generalized minimum spanning tree problem with grid clustering,” 4OR 4 (2006), 319–329. DOI 10.1007/s10288-006-0012-6. Earlier complete geometric generalized MST hardness, including at most two points per occupied cell.
* M. Mirzanezhad and A. Rafiey, “Approximate and Exact Geometric Generalized Minimum Spanning Trees,” CCCG 2025, pp.173–180. Grid-neighbor PTAS/FPT results, a distinct restriction.
* Own December 27, 2026 prior-derived Q6 result and formal hub-ribbon geometry companion: https://github.com/blakestone-x/math/tree/d3d61b1560a27086e69144311aeae820f5e675a7/Geometry/Rafiey-CCCG2025-Q6-Representative-Spanning-Trees-NPHardness-20261227. Its proof and README were read at that immutable pin and the prior scope is explicitly distinguished.


## Final independent verification and prior-scope receipt (2027-01-02)

Four independent mathematical reconstructions of the frozen 16,232-byte proof passed: the director, combinatorial reviewer, discovery reviewer, and prior reviewer each checked integer scaling, disjoint rational fan slope intervals, convex cell partition and point-contact adjacency, strict interior representatives, exact Kruskal column cost and anchor-chain cost, and the Vertex Cover gap. The prior reviewer additionally confirmed the current literal CCCG question (boundary point contact), and screened all 14,045 WRS and 5,340 AIRR title/abstract records for representative spanning trees of maps and Rafiey, without an exact matching convex-fan strong NP-hardness result. The earlier December 27 nonconvex common-hub reduction is credited explicitly above. The novelty scope is the convex-cell and polynomial-magnitude integer-coordinate restriction, not the first negative answer to Q6 nor the first two-candidate result.
