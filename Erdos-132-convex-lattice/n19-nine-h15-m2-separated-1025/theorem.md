# Fifteen-hull two-diameter matchings need adjacent active hull sites

**Theorem.** Suppose a nineteen-point Erdős–Pach132 counterexample has exactly nine distances, fifteen strict hull vertices, and exactly two diameter pairs. If the two diameters are disjoint, at least two of their four endpoints are consecutive along the hull.

Equivalently, two disjoint diameters whose four endpoints are pairwise nonadjacent on the hull are excluded. This packet covers exactly ten of the twenty possible diameter-graph orbits. The other ten, with a shared endpoint or with adjacent diameter endpoints, remain outside its claim. No unfinished searches in those cases are used.

## A one-contact ear lemma

Let d be the second-largest distance, and let V be the strict hull vertices. Every d-neighbor of a nonextreme site Q is diameter-active: otherwise the radius-d disk about that inactive neighbor contains the entire configuration, and strict convexity places Q strictly inside. No d-pair joins two nonextremes.

For a diameter-active vertex A having exactly one diameter partner B, every hull vertex except B lies in the closed radius-d disk about A. If Q has |Q−A|=d, then Q cannot belong to conv(V\{B}): a convex combination of at least two distinct points in that disk is strictly inside it, and Q is not a hull vertex. Hence Q lies in the open hull ear at B, namely conv(V)\conv(V\{B}). This ear is contained in the triangle formed by B and its two hull neighbors, strictly beyond that triangle's base chord.

Open ears at nonadjacent hull vertices B,C are disjoint. The triangle of C and its neighbors has no vertex B, so the entire C-ear belongs to conv(V\{B}), disjoint from the B-ear.

In the stated two-diameter matching, every active vertex has a unique partner, and all four partner ears are pairwise disjoint. Therefore each nonextreme Q has at most one d-neighbor. There are four nonextremes. Every nondiameter class in a counterexample has at least20 pairs, so at least20−4=16 d-pairs lie on the hull.

This argument establishes off-hull capacity4 directly. The independently implemented ear/wedge profile census also gives4 on precisely these ten graph orbits; its agreement is a check, not a substitute for the preceding ear proof.

## Complete diameter and d-mask census

The population-independent strict-convex cap/diagonal/SSS framework is inherited from published commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, specifically [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md). None of their h16 population counts is imported.

For nine ordered ranks, a diameter cap has span at most10; span10 forces both neighboring span9 chords to be diameters. Exactly two diameters cannot include such a chord, as it would force two more. Disjoint diameter chords cross. Fresh Python and JavaScript enumerations retain all full two-edge graphs satisfying these conditions, quotient only by geometric rotations and reflections, and agree on twenty types. Exactly ten are disjoint matchings with no consecutive active hull sites.

For each selected type, enumerate every full d-edge set of size at least16, including nonmaximal sets. The necessary conditions are:

* A d-edge disjoint from a diameter crosses it. If they were noncrossing, at most one of their two diagonals could be the other diameter, so their diagonal sum would be at most D+d, violating the strict diagonal-sum inequality.
* Disjoint noncrossing d-edges have at least one diameter as a diagonal.
* Inside an oriented diameter cap, a proper span9 chord is a diameter, and a proper span8 chord is d unless already one of the chosen diameters.
* A d-edge with two diameter-inactive endpoints crosses both diameters. Neither cap contains a whole D-edge, so its cap spans are at most9; at span9 its two near-full span8 chords are d.

The independently written generators agree on all ten full-mask counts:

|Diameter edges|Full d-masks|Grouped visits|Unresolved chamber rows|
|---|---:|---:|---:|
|(0,6),(2,8)|15,073|254|0|
|(0,6),(2,9)|32,160|3,066|0|
|(0,6),(2,10)|37,518|4,608|0|
|(0,6),(2,11)|23,444|672|0|
|(0,6),(3,9)|24,992|490|0|
|(0,6),(3,10)|46,416|6,144|0|
|(0,7),(2,9)|36,164|28,538|10|
|(0,7),(2,10)|52,462|34,832|10|
|(0,7),(3,10)|71,233|44,782|10|
|(0,7),(3,11)|78,066|46,690|10|
|Total|417,528|170,076|40|

Hull labels are0,…,14 in strict cyclic order. The largest in-memory mask list belongs to one graph and has78,066 masks; no giant persistent list is shipped.

## Rank exclusions and exact circle dependency

Each pure-JavaScript engine creates exactly105 pair variables dynamically from n=15. Exactly the chosen D-pairs have rank9; the full d-mask has rank8 and every other upper bound is7. Global ranks may be absent on the hull. Strict quadrilateral diagonal sums and ordered-anchor SSS equalities are propagated in all ten top-four-gap chambers. The standard strict-inequality palette perturbation covers chamber walls.

Circle pruning invokes the published n19 exactly-nine counterexample circle cap9, pinned to commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`: [`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md), [permanent source](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md). Fixed equal diagonals and a fixed equal opposite-side pair force a four-vertex circle. Circle blocks merge only across at least three distinct hull vertices. Only blocks of at least10 sites are rejected. This is explicitly a counterexample restriction, not a general prohibition on circular nine-distance sets.

Grouped-mask propagation fixes the intersection of its masks and permits their union, removes unsupported masks, and explores both branches of every split. Any surviving singleton is recorded as unresolved. All417,528 masks are thereby covered. The forty surviving graph/chamber rows correspond to exactly twenty distinct full masks, five for each of the last four diameter graphs.

For each full residual mask, a separate terminal search fixes all its d-edges and branches through every rank value on the other pair intervals. A complete rank word not contradicted is unresolved, not discarded. All twenty inputs close in all ten chambers, using3,604 visits in total. A second run reverses rank-value order and again closes all200 graph/chamber cases in3,604 visits. Both runs are unbudgeted. The alternate order is a traversal cross-check, not an independent geometric implementation.

Thus every selected diameter graph and every possible full d-mask is excluded. Any remaining h15 two-diameter counterexample must have the endpoint adjacency or shared-endpoint property stated in the theorem.

## Portable replay and exact scope

Run `python verify.py`. It checks all twenty diameter types, identifies the ten selected by the direct endpoint predicate, compares the independent JavaScript census and all mask counts, regenerates masks one graph at a time, and replays every grouped search. It reconstructs the twenty terminal inputs from the exact residuals, then runs both unbudgeted terminal orders and compares all receipts. Temporary files are cleaned.

Fourteen files: `theorem.md`, `generate.py`, `independent.cjs`, `independent.json`, `rank-masks.cjs`, `grouped.json`, `grouped.txt`, `terminal-inputs.json`, `rank-terminal.cjs`, `rank-terminal-alternate.cjs`, `terminal.txt`, `alternate.txt`, `verify.py`, `replay.txt`.

This is an exact classical computational proof, not Lean. No n18 uniqueness, n17 forest/nine-core, n19 eight-distance cover, or uncompleted h15 cap2 search is used.
