# The five-diameter case at nine hull vertices is impossible

**Theorem.** Every 17-point planar set with nine strict extreme points and exactly five diameter pairs has at least two distinct distances, each realized by at most 17 pairs. This excludes one entire diameter multiplicity for nine hull vertices, not the full nine-hull case or all of Erdős–Pach #132.

Suppose otherwise. Label its hull in counterclockwise order by 0,…,8. By [batch 928](https://github.com/blakestone-x/math/blob/ae7fe97038e23aca26492d9dd2c26e80a4fecd1e/notes/Fathom-proof-batch-2026-12-10-928utc.md), take the five diameter pairs as 04,05,16,27,38. All eight nonextreme sites lie on the boundary of the intersection of the closed hull-centered disks of radius d, where D>d>t are the three largest lengths. They have one or two hull d-neighbors. Label them 9,…,16 in their counterclockwise attachment order. By [batch 930](https://github.com/blakestone-x/math/blob/a9c1ce9e8c1a036a37f8ce1d04a160f8f707261b/notes/Fathom-proof-batch-2026-12-10-930utc.md), exactly five or six have two d-neighbors, and the others have one. Every non-D distance occurs at least 18 times.

## Exhaustive reduction

[The verification guide](frontier-replay.md) gives the offline enumeration, order and geometry inputs, and the stage counts. For six doubles, the computation excludes all 27,365 second-rank support/mask pairs. For five doubles, it reduces 10,539 pairs to four marked hull/support instances. Enumerating all joint completions of those four (not just the first admitted branch) yields exactly six necessary upper-three-rank markings in `complete-markings.json`. Neither the four instances nor the six markings are asserted realizable. The enumeration uses necessary constraints only and treats shorter distances as unknown.

## Four reflections finish every case

Write σ_ab for the reflection in the perpendicular bisector of the segment ab. If ax=by and bx=ay, with these two common lengths unequal, and the larger pair consists of the two maximal edges of the quartet {a,b,x,y}, then σ_ab sends x to y. Indeed, the four endpoints of the two disjoint maximal edges are strict extremes of their quartet, so the maximal edges cross by the strict convex quadrilateral diagonal-sum inequality. The segments ab and xy are opposite sides, so x and y lie strictly on the same side of ab. The reflection in its perpendicular bisector preserves that side; there is at most one intersection of the two specified circles on that side. If ax=bx, σ_ab instead fixes x directly.

The six markings consist of three representatives and their reversals of cyclic labeling: fix 0 and 9, send hull label i≠0 to 9−i and inner label i≠9 to 26−i. For the three representatives (mask 31 and the two mask-151 choices), the following tests use only the displayed D,d,t labels and the fact that all other distances are shorter:

1. σ_45 fixes 0 and swaps 12 and 14. Hence |0−12|=|0−14|.
2. σ_56 swaps 0 and 1, swaps 2 and 13, and fixes 14. Hence |0−14|=|1−14| and |0−13|=|1−2|.
3. σ_{5,10} fixes 1 and swaps 2 and 14. Hence |1−2|=|1−14|, giving |0−12|=|0−13|.
4. σ_{12,13} therefore fixes 0, and swaps 3 and 5. Thus |0−3|=|0−5|. The marking declares these two distances d and D, a contradiction.

Here |i−j| denotes the distance between the sites with labels i and j. The [small checker](check-four-axes.cjs) checks each reflection hypothesis on every row, including the relabeled variants. The optional [independent geometric replay](verify-reflections.cjs) recovers the same final contradiction via exact equality propagation and admissible convex orders rather than the hand-selected four-axis sequence. No polynomial feasibility solver or numerical comparison enters this proof.
