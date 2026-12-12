# Contact matching: a fresh global off-hull incidence bound

Let a nineteen-point exactly-nine-distance counterexample have fourteen strict hull vertices, and let its complete diameter graph be a two-edge matching. Its four active vertices occur alternately around the hull because disjoint diameters cross. Every diameter has cyclic step at least5: a rank-nine diameter cap has span at most10, and span10 would force two additional diameter edges, impossible when there are only two.

Let d be the second-largest length. All inactive sites have closed radius-d disks containing the entire configuration. A nonextreme lies strictly inside each such disk. Thus its d-neighbors are active, and there are no nonextreme–nonextreme d-pairs.

If Q is nonextreme and |Q−A|=d, and B is A's unique diameter partner, then Q is outside the convex hull with B omitted. Indeed all retained hull vertices lie in A's radius-d disk, and a nontrivial convex combination lies strictly inside. Thus Q lies in the open ear at B, contained in the triangle of B and its two neighboring hull vertices.

Open ears at nonadjacent vertices are disjoint. The triangle at C uses no B when C and B are nonadjacent, so it belongs to the convex hull with B omitted, disjoint from the open ear at B. Distinct d-neighbors have distinct partners. Hence Q's possible partner ears are pairwise adjacent. Three distinct vertices of a cycle on fourteen vertices cannot be pairwise adjacent, so Q has d-degree at most two.

Suppose Q has two d-neighbors A,C, whose partners B,D are adjacent. Their diameter edges AB and CD cross. The cyclic order is A,C,B,D or its reverse, so B,D lie on the same open side of line AC. Neither target A nor C belongs to either ear triangle as a vertex: each is at cyclic distance at least5 from its own partner, and if it were adjacent to the other's partner, adjacency of B,D would put its own partner at distance at most2, a contradiction. Therefore the three consecutive vertices of each ear triangle avoid A,C and lie on the same AC arc. Both whole ear triangles are strictly on the same side of line AC.

The equal-radius circles centered at A and C have at most one intersection in that open half-plane. Thus a fixed adjacent partner pair B,D can support at most one nonextreme of d-degree two. Every degree-two nonextreme determines exactly one such pair. If a is the number of adjacent unordered pairs among the four active hull vertices, at most a nonextremes have d-degree two.

There are five nonextremes, each with degree at most two; hence their total d-degree is at most5+a. No off-hull pair was double-counted because two nonextremes cannot be at distance d. In the present one-adjacency sector a=1, so at most6 d-pairs are off the hull and at least20−6=14 are on it. The computation uses only this a=1 sector; no claim about excluded configurations in the a=2 sector follows from the incidence lemma alone.
