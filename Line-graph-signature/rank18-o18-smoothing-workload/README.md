# Exact sizing of the order-18 smoothing generation route (no child catalogue)

The [smoothing lemma](https://github.com/blakestone-x/math/blob/020998331464e20057666b8344f5c8168c208dc1/Line-graph-signature/rank18-o22-two-triangles-highcore-exact/o18-cyclic4-smoothing-lemma.md) reduces every triangle-free cyclically four-edge-connected cubic order-18 graph to a simple 3-edge-connected cubic order-16 parent and an unordered disjoint pair of its links. The two exact parent-side pretests are that every parent triangle is hit by the pair and that each nontrivial parent three-cut has the chosen links internal to opposite shores. This note counts exactly the prospective pairs satisfying those tests, including their parent-automorphism orbits. **No order-18 graph is constructed** by the checker. No unrooted order-18 catalogue, marking count, or witness result is claimed here.

## Exact split by future child girth

A child that passes the triangle test is triangle-free. It has a square if and only if at least one of the following parent-side events occurs:

1. a parent square uses neither chosen edge, hence survives;
2. a parent triangle exists (all must be hit, and a triangle cannot use two vertex-disjoint edges); subdividing its one selected edge makes it a square;
3. an old edge joins an endpoint of one selected edge to an endpoint of the other, making a square through the new connector and the two old endpoints.

To see exhaustiveness, a new square using neither new vertex is a surviving old square. One using exactly one new vertex corresponds to a parent triangle restored by smoothing. One using both new vertices either uses their connector (case 3) or makes them opposite with two common old neighbors, impossible for disjoint selected edges. Thus exactly-girth-four vs. girth-at-least-five is determined by these tests on the parent, with no child generation.

## Exact workload and what it does not count

The program independently regenerates the [pinned 4,060 order-16 cores](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md), with their exact 3,311,918 BFS codes. Exactly 2,828 are 3-edge-connected. Each contributes 228 disjoint edge pairs. Compute all triangles, squares, and nontrivial three-edge cuts of those parents exactly. Require the pretests and then identify all unordered selected-pair orbits under the exact parent automorphism group. For each of the 2,401 active parents, Burnside's fixed-pair sum independently verifies the orbit count of each prospective girth class. The measured counts are:

| Stage | Pairs / orbits |
| --- | ---: |
| Raw prospective disjoint pairs on 2,828 parents | 644,784 |
| Hit every parent triangle | 235,770 |
| Also satisfy every nontrivial parent three-cut | 201,252 |
| Of those, child would have a square | 186,698 |
| Of those, child would have girth at least five | 14,554 |
| Parent pair orbits for square children | **134,783** |
| Parent pair orbits for high-girth children | **9,214** |

There is an exact interpretation of the last two numbers: **child isotypes with a distinguished unordered edge**, not unrooted child counts. Expansion distinguishes the added connector. Smoothing a designated edge is its inverse, and a child isomorphism preserving the designated edge induces a parent isomorphism preserving the selected unordered pair. Conversely every parent-pair isomorphism extends to such a rooted child isomorphism. Each unrooted child accounts for at most 27 edge-rooted types. Consequently, already there are at least \(\lceil134783/27\rceil=4{,}992\) cyclically-four exactly-girth-four order-18 cores, and at most 7,350 by the [prior complete exact-girth-four census with no connectivity restriction](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-eighteen.md). These bounds are not an unrooted exact count.

For a later generation run this is a concrete upper bound of 134,783 calls to exact child canonicalization, instead of storing 16 million or more order-18 BFS labels. An exact individualization/refinement or isomorphism filter is still required. No such child canonicalization is performed in this workload replay.

## Exact bounded replay

The known order-16 generation is capped at 60 million prefixes (actual 54,800,818), 3.4 million exact labels, 4,060 cores, and 20 internal wall seconds. The pair scan is capped at exactly 644,784 candidates; no mark masks are considered.

~~~sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o18_smoothing_workload.cpp -o count_o18_smoothing_workload
(ulimit -v 120000; ulimit -t 20; timeout 25 ./count_o18_smoothing_workload > smoothing-workload-final.txt)
sha256sum count_o18_smoothing_workload.cpp smoothing-workload-final.txt
~~~

Source SHA-256 **f178d652705474b6871b41be53fa750146b36bfa833c569f500d1db31e2a8c3b**. Output SHA-256 **7f30e5447c7d7acd2400851c9a215655916e746984e9b519bf710f5befc46756**.
