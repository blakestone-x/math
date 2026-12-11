# A forced inactive chord removes 52 of 65 eleven-hull five-diameter types

**Theorem.** In the h11,m5,f3 sector of a hypothetical 17-point Erdős–Pach #132 counterexample, at least one pair of diameter-inactive hull vertices has the second-largest distance d. That chord crosses every diameter. Of the 65 no-three-cover diameter types, exactly13 admit such a chord, so 52 types are excluded without distance-rank search. The three-component sector as a whole is not yet excluded by this theorem.

Here h11 means 11 strict hull vertices, m5 means five diameter pairs, and f3 means three nontrivial components of the diameter forest. Consequently there are eight active and three inactive hull vertices, with six nonextreme sites.

## Geometric argument

If a point A has no diameter incidence, every point lies in its radius-d closed disk. Every nonextreme site X is a convex combination of at least two distinct hull vertices; strict convexity of the disk gives AX<d. All diameter endpoints are extreme, so the same reasoning shows that every nonextreme–nonextreme pair has distance strictly less than d. This argument is independent of diameter multiplicity and applies to sites lying on hull edges as well as to sites in the hull interior. It is the disk argument in the first paragraph of the pinned [batch 966 lens theorem](https://github.com/blakestone-x/math/blob/c86b2ee2a452917d4992d30e4d94fe966be576ad/Erdos-132-convex-lattice/n17-diameter-cover/h10-two-inactive-lens-966/theorem.md).

The six nonextremes together with the three inactive hull vertices form nine sites. No pair involving a nonextreme has distance D or d, and no inactive pair has distance D. The established nine-point-core condition forbids nine sites independent in the D-or-d graph. Thus some inactive pair AB has distance d.

Consider any diameter UV. Its endpoints are disjoint from A,B. If AB and UV do not cross, they are opposite sides of a convex quadrilateral. Both its diagonals have an endpoint in {A,B}, hence length at most d. But their sum must strictly exceed |AB|+|UV|=d+D>2d, impossible. Therefore AB crosses every diameter.

Equivalently, the half-lens argument puts four diameter-active vertices on each side of AB: each side is a diameter vertex cover, so no-three-cover requires at least four, and there are only eight active vertices. This is a necessary condition, not an assumed coordinate realization.

## Exact finite census and mask reduction

`lens.py` enumerates the 65 diameter types using the existing independent Python census. For each it finds the three inactive vertices and lists precisely those inactive pairs crossing all five diameter edges.52 types have no such pair; nine have exactly one and four have two. `lens-types.json` pins all 65 diameter edge lists, inactive sets, and candidate chord lists.

The baseline hull second-distance census admits 192,487 necessary masks. `count.py` independently regenerates these and retains exactly those containing at least one inactive pair. It retains 17,462 masks across 13 types; `lens-counts.json` records exact before/after counts. This is only a necessary filtering rule, and does not claim that any retained mask is geometrically realizable.

All-active support bounds, no-three-cover, and the nine-point-core hypotheses retain their established scope. In particular this argument does not apply unconditionally to f4: six nonextremes plus only two inactive sites make eight rather than nine sites. A safe conditional extension is: if the two inactive sites are not d-neighbors, every active hull vertex must have a d-neighbor among the nonextremes or the inactive sites, by adjoining that vertex to make nine.

Replay the analytic census with `python3 lens.py --check` and the independent hull-mask reduction with `python3 count.py --check`. Neither step uses a floating-point test or a search-budget cutoff.
