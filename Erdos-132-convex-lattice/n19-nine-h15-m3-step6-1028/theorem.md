# A separated three-diameter matching at fifteen hull sites cannot contain a step-six chord

**Theorem.** Suppose a nineteen-point Erdős–Pach132 counterexample has exactly nine distances and fifteen strict hull vertices. Suppose its diameter graph is a three-edge matching and its six diameter endpoints are pairwise nonadjacent in hull order. Then all three diameter chords have cyclic step seven.

Here cyclic step is the smaller of the two numbers of hull edges between the chord endpoints. This packet excludes the four separated-matching types having at least one step-six diameter. The three all-step-seven separated types and every other m_D=3 graph are outside its claim.

## Independent endpoint census

Disjoint diameters cross, by the strict quadrilateral diagonal-sum inequality. A pairwise-crossing matching on six cyclically ordered endpoints must pair opposite endpoints: the partner of the first endpoint leaves two endpoints on either side, and the two other pairs must cross it. Thus the three pairs are positions(0,3),(1,4),(2,5) among the six selected endpoints.

There are140 six-element subsets of a fifteen-cycle with no adjacent members. For example, distinguish one endpoint and distribute three excess gap units among six gaps of minimum two: 15·C(8,5)/6=140. Direct enumeration of these endpoint sets and their forced matchings gives seven dihedral types. Each diameter cap comprises three gaps, so both its spans are at least six; its cyclic step is six or seven. Exactly four types have a step-six chord.

A second enumeration uses the general diameter-graph generator, independently retaining123 full three-edge graphs satisfying pairwise crossing and the generic nine-rank cap constraints. Filtering by the literal separated six-endpoint matching predicate and the step-six condition gives exactly the same four types. Only rotations/reflections identify geometric types; no arbitrary relabeling is used.

## Four nonextremes give at most four second-distance pairs off the hull

Let d be the second-largest length. A d-neighbor of a nonextreme site Q is diameter-active: a radius-d disk about an inactive point contains the whole configuration, and strict convexity places Q strictly inside it.

Each active vertex A has a unique diameter partner B. All hull vertices except B lie in the radius-d disk about A. If |Q−A|=d, strict convexity therefore implies Q∉conv(V\{B}), so Q lies in the open hull ear at B. Open ears of nonadjacent vertices are disjoint, since the triangle of one vertex and its two neighbors excludes the other vertex and is contained in the hull with that other vertex deleted.

The six possible partner ears are pairwise disjoint. Each nonextreme thus has at most one d-neighbor; no d-pair joins two nonextremes. There are four nonextremes, and d must occur at least20 times in a counterexample. Therefore at least16 d-pairs are on the hull.

This is the population-independent open-ear argument also used in the separated two-diameter packet, applied here to three disjoint diameters. It does not assume an n18 population or a diameter-cover bound.

## Exact full-mask census and bounded streaming

The inherited population-independent cap/diagonal/SSS framework is pinned at commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, particularly [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md). All dimensions and populations here are fresh for n19,h15.

Enumerate every full hull d-edge set of size at least16. The necessary restrictions are the previously audited ones: a d-edge disjoint from a matching diameter crosses it; two disjoint noncrossing d-edges require a D diagonal; proper span8/9 subchords of diameter caps have their required high ranks; and inactive d-chords cross the diameters and bound caps without a D edge, of span at most9 with the corresponding near-full d-subchords. Nonmaximal masks are included.

The Python generator yields masks directly from its include/exclude recursion rather than collecting a whole family. The pure JavaScript implementation independently counts the complete families. Their counts agree:

|Diameter matching|Full d-masks|Chunks≤20,000|Grouped visits|Residual chamber rows|
|---|---:|---:|---:|---:|
|(0,6),(2,8),(4,10)|32,124|2|20|0|
|(0,6),(2,8),(4,11)|78,784|4|312|0|
|(0,6),(2,9),(4,11)|138,829|7|11,442|2|
|(0,6),(2,9),(4,12)|168,917|9|12,058|0|
|Total|418,654|22|23,832|2|

The chunks are consecutive disjoint pieces of an exhaustive generator, and their total for each graph is checked against the independent count. Chunking may weaken propagation but cannot omit a mask. At most20,000 masks are materialized at once; no giant permanent mask file is needed.

## Rank and circle exclusions

There are exactly105 hull-pair variables, created dynamically from n=15. Exactly the three chosen D-edges are rank9; full-mask d-edges are8; every other pair has upper bound7. Missing global ranks on the hull are allowed. The engine propagates strict quadrilateral diagonal sums and ordered-anchor SSS equalities in all ten top-four-gap chambers. Strict palette perturbation handles chamber walls.

The explicit circle dependency is the n19 exactly-nine counterexample cap9, [`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md), pinned to commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`. Fixed equal diagonals and a fixed equal opposite-side pair produce a cyclic quadrilateral. Circle blocks merge only across at least three distinct hull vertices, and a block of at least10 sites invokes that counterexample theorem. This is not a general ban on circular configurations.

Each grouped search fixes mask intersections, permits unions, removes unsupported masks and follows both branches of every split. A surviving singleton is unresolved, not excluded. The two unresolved rows occur in chambers2,3 and share the following full16-edge d-mask, with diameters(0,6),(2,9),(4,11):

    (0,5),(0,7),(1,6),(2,6),(2,7),(2,8),(2,11),(3,9),
    (3,11),(4,9),(4,12),(4,13),(5,11),(5,13),(6,13),(6,14).

The terminal search fixes that whole mask and branches over every possible rank in each remaining interval. A complete unexcluded word would remain unresolved. It has no node budget. All ten chambers close in46 visits; reversing rank-value order also closes all ten in46 visits. Hence both outstanding chambers are excluded. The reverse order is a traversal check, not an independent geometric implementation.

This completes exactly the four selected graph types. No result from an unfinished all-step-seven or nonmatching m_D=3 search is imported.

## Portable replay

Run `python verify.py`. It independently enumerates the140 endpoint sets, matches their seven shapes and the four selected types against the general diameter census, invokes the separate JavaScript counts, and regenerates all418,654 masks in chunks of at most20,000. It replays all22 grouped searches, verifies their precise residuals, derives the terminal input, and runs both unbudgeted terminal orders. Temporary files are cleaned and every receipt is compared exactly.

Fourteen files: `theorem.md`, `streamgen.py`, `independent.cjs`, `independent.json`, `rank-masks.cjs`, `grouped.json`, `grouped.txt`, `terminal.json`, `rank-terminal.cjs`, `rank-terminal-alternate.cjs`, `terminal.txt`, `alternate.txt`, `verify.py`, `replay.txt`.

This is an exact classical computational proof, not a Lean formalization.
