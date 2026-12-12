# An incident step-six diameter with partner separation three at fifteen hull vertices

**Theorem.** A nineteen-point Erdős–Pach132 counterexample having exactly nine distances and fifteen strict hull vertices cannot have exactly three diameter pairs which form a matching, have exactly one adjacent pair among their six hull endpoints, and exactly one has cyclic step six, with one of its endpoints belonging to the unique adjacent pair, whose two diameter mates have cyclic separation three.

Cyclic step means the smaller number of hull edges between the endpoints. This excludes precisely three dihedral graph types listed below. No broader three-diameter closure is claimed.

## Geometry of the population bound

Let d denote the second-largest distance. Every nonextreme site's d-neighbors are diameter-active: a radius-d disk about an inactive site contains the entire configuration, and strict convexity places every nonextreme strictly inside that disk.

For a diameter matching, if A has unique diameter partner B, every hull vertex except B is in the radius-d disk about A. A nonextreme Q with |Q-A|=d must therefore lie outside conv(V\{B}), in B's open ear. This ear lies in the triangle formed by B and its two hull neighbors. Open ears at nonadjacent vertices are disjoint.

There is just one adjacent pair of potential partner vertices. Thus every nonextreme has at most two d-neighbors. A site with two must belong to the ears at that unique adjacent pair C,D, and its two d-neighbors are their diameter mates A,B. The disjoint diameters AC and BD cross, so C,D lie on the same open hull arc determined by A,B. In these selected graphs all diameter cyclic steps are at least six, so neither C nor D is adjacent to its mate. Since C,D are consecutive, both ear triangles lie on the same closed side of line AB. Each triangle has the two distinct vertices C,D strictly on that side and at most one other vertex on AB. Consequently any nonextreme in the ears is strictly on that side: its only possible on-line point in either triangle would be a hull vertex.

Two equal-radius circles about A and B have at most one intersection strictly on either given side of AB. Hence at most one nonextreme can have d-degree two. Four nonextremes account for at most five d-pairs; there is no d-edge between two nonextremes. Since each nondiameter length in a counterexample occurs at least20 times, at least15 d-pairs occur on the hull. This proof needs neither the later global nonextreme degree theorem nor an n18 population assumption.

The same one-adjacency ear bound was published in [`../n19-nine-h15-m3-adj1-step6-1031/theorem.md`](../n19-nine-h15-m3-adj1-step6-1031/theorem.md), commit `d7021f4474c8997f2935514f8189eebb13d95035`. Its geometric proof is reproduced above; its all-step-six exclusion is not rerun or included in this three-type count.

## Independent graph and full-mask census

Disjoint diameters cross by the strict quadrilateral diagonal-sum inequality. Pairwise-crossing chords on six cyclic endpoints form their opposite matching. Enumerating all six-subsets with exactly one adjacent pair gives1050 labeled endpoint sets and38 dihedral forced-matching shapes. The selected subfamily is further distinguished by its cyclic steps as follows.

The inherited nine-rank diameter-cap rule forbids a matching diameter of cyclic step five: its opposite directed cap has span ten and forces the two near-full diameter chords sharing its endpoints. These cannot belong to a matching. Smaller steps are already forbidden by the cap bound. Consequently every diameter in the selected matching has step six or seven.

Among the38 raw endpoint shapes, select matching chords of step at least six, exactly one of step six, such that this chord meets the unique adjacent active endpoint pair, and the diameter mates of that pair have cyclic separation three. Exactly three shapes remain. Independently, the generic diameter-graph census with nine-rank cap restrictions has123 three-edge types; the same literal predicate selects those three shapes (indices82,85,86). Only cyclic rotations and reflection identify types; no arbitrary relabeling is used.

This is a proper subgroup of the seven admissible one-adjacency matchings with exactly one step-six chord meeting the adjacent pair. The other four, whose adjacent-pair mates have cyclic separation two, are outside this packet. No previously closed all-step-six, two-step-six, or disjoint-one-step-six family is rerun.

Enumerate every full hull d-mask of size at least15, including nonmaximal masks. The population-independent cap, crossing, diagonal-sum and ordered-anchor SSS restrictions are inherited from commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, particularly [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md). All dimensions and populations here are n19,h15,off5.

The Python include/exclude generator yields520,166 full masks. A separate pure JavaScript implementation independently counts the families, matching by dihedral canonical form. The stream is split into consecutive chunks of at most20,000 masks; nonmaximal full masks are retained.

|Diameter matching|Full masks|Chunks|Grouped visits|Residual chamber rows|Terminal masks|
|---|---:|---:|---:|---:|---:|
|(0,6),(1,9),(3,11)|158,213|8|16,104|0|0|
|(0,6),(1,9),(4,11)|167,770|9|25,658|13|8|
|(0,6),(1,9),(4,12)|194,183|10|26,704|2|1|
|Total|520,166|27|68,466|15|9|

## Complete rank exclusion

The rank engine has105 hull-pair variables and nine global ranks. Exactly the selected three diameter pairs have rank9; mask pairs have rank8; every other pair has upper bound7. It does not require every global rank to appear on the hull. Strict diagonal-sum constraints and ordered-anchor SSS equalities are propagated in all ten top-four-gap chambers; strict palette perturbation covers chamber boundaries.

The only circle threshold is the published counterexample cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, [`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md). Fixed equal diagonals and equal opposite sides force cyclic quadrilaterals. Circle blocks merge only across at least three distinct hull vertices; a block of ten invokes that counterexample theorem.

Grouped propagation fixes mask intersections and permits unions, removes unsupported masks and follows both branches of every split. It has no node budget. Surviving singletons would be unresolved, not excluded. The27 chunks use68,466 grouped node visits. Fifteen chamber rows remain and deduplicate to nine full masks. These residuals are retained explicitly rather than treated as exclusions.

The terminal search fixes each entire mask and branches over every remaining rank in its interval, in all ten chambers, without a node budget. A full unexcluded word would remain unresolved. Every terminal closes all ten chambers:90 chambers in180 visits. Reversing rank-value order also closes all90 chambers in180 visits. This is a traversal check, not an independent geometric implementation. The complete terminal proofs exclude every grouped residual and finish the scoped theorem.

## Portable replay

Run `python verify.py`. It independently recreates the endpoint census and selected graphs, matches the generic graph census, invokes the separate JavaScript mask count, regenerates the full Python stream in27 bounded chunks, compares every grouped receipt and its exact residual list, derives all terminal inputs, and replays both complete terminal orders.

Fourteen required files: `theorem.md`, `streamgen.py`, `independent.cjs`, `independent.json`, `rank-masks.cjs`, `grouped.json`, `grouped.txt`, `terminal-inputs.json`, `rank-terminal.cjs`, `rank-terminal-alternate.cjs`, `terminal.txt`, `alternate.txt`, `verify.py`, `replay.txt`.

This is an exact classical computational proof, not a Lean formalization. Broader h15 or three-diameter closure is not claimed.
