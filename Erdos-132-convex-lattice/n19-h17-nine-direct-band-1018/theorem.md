# Nineteen points with nine distances cannot have seventeen strict hull vertices

**Theorem.** A nineteen-point planar Erdős–Pach counterexample with exactly nine positive distances cannot have seventeen strict hull vertices.

This packet closes the new contiguous diameter-multiplicity band5≤m_D≤11. The already published batch1017 exclusions of m_D=1,2,3 and m_D=4 supply the complementary lower band; their source is not duplicated here. The result is a complete h=17 exclusion, not a complete nineteen-point theorem or an unrestricted solution of Erdős132.

## 1. Completeness and explicit dependencies

There are171 unordered pairs. By Hopf–Pannwitz the diameter D occurs at most19 times, so it must be the allowed rare distance in a counterexample. Each of the other eight lengths occurs at least20 times. Therefore

    1 ≤ m_D ≤ 171−8·20 = 11.

All diameter endpoints are strict hull vertices. Thus no diameter multiplicity lies outside the union of the inherited1–4 band and the new5–11 band.

The exact dependencies are:

1. [Published batch 1017](../n19-h17-nine-through3-1017/theorem.md): complete h17-nine m_D=1,2,3 exclusion, via the independent full-marking census and all rank chambers. Its theorem does not use circle pruning.
2. [Published batch 1017](../n19-h17-nine-m4-1017/theorem.md): complete h17-nine m_D=4 exclusion, via direct ranks, independently reconciled diameter/cap census, and both rank traversals.
3. The separate [seventeen-circle theorem](../n19-nine-circle17-1016/theorem.md): any19-point set with at most9 distances containing17 cocircular sites is R19 or R18 plus its center. Both have multiple rare distances. Hence a counterexample cannot contain17 cocircular sites. This is explicitly a nineteen-point counterexample statement, not a prohibition on circular geometry generally.
4. The population-independent strict convex cap-descent, ear/wedge, crossing, quadrilateral-sum and ordered-anchor SSS rules used in the batch1017 rank framework, together with classical planar diameter extremality and crossing facts.

No n18 population bound, unique-diameter hypothesis, n17 diameter forest, n19 eight-distance cover theorem, or degree≥9 result is used.

## 2. Independent complete graph and off-hull-cap census

For nine ordered distances, a diameter cap has span at most10. On17 cyclic hull sites, a diameter chord therefore has cyclic step at least7. A step7 chord forces the two neighboring longer diameter chords: its complementary cap has span10, whose two near-full span9 subchords must also be D. Disjoint diameter chords cross. Enumerate all full m_D-edge graphs satisfying these necessary conditions, then quotient by all rotations and reflections. Both forests and cyclic graphs are retained.

For each graph, the independent Python and JavaScript programs compute the same ear/wedge upper bound C for the d-degree of a nonextreme site, where d is the second-largest length. Ear regions arise from consecutive diameter-neighbor runs and wedges from disjoint diameter edges. Intersect their weak side signatures to retain every possible nonextreme site, including a site lying on a hull edge; no diameter center can have three marked d-neighbors, because two distinct circles meet in at most two points. Empty disjoint-edge constraint families impose the full wedge rather than an invalid bound.

There are two nonextreme sites. A diameter-inactive point's radius-d disk contains the whole configuration, and its strict convexity places every nonextreme point strictly inside. Consequently each nonextreme d-neighbor is diameter-active and no d-pair joins two nonextremes. At least20−2C d-pairs lie on the hull.

Both implementations agree orbit-by-orbit on each full diameter graph and its off-hull bound2C, not merely on aggregate counts. The orbit counts for m_D=5,...,11 are246,586,1184,2051,3115,4044,4626, totaling15,852 graphs.

## 3. Direct rank certificate

There are136 hull chord variables, taking ordered ranks1,...,9. Precisely the chosen diameter graph is fixed at9; every other chord is bounded above by8. Proper subchords of each oriented diameter cap of span8 receive lower bound8 and those of span9 lower bound9. An inconsistent interval is rejected. Missing global ranks on the hull remain allowed.

The exact propagator checks all ten top-four-gap chambers. It uses strict quadrilateral diagonal-sum inequalities and ordered-anchor SSS identifications. Chamber walls lose no realization because all required inequalities are strict and persist under a sufficiently small order-preserving palette perturbation into an open chamber. This is only a necessary-condition argument, not a geometric perturbation claim.

Let Q be the chord variables whose current intervals contain rank8. If |Q|<20−2C, the second-distance count is impossible. If equality holds, all members of Q must be8 and are forced accordingly. Otherwise the search branches over every integer value of a non-singleton interval. A complete word not otherwise ruled out is reported unresolved.

The only additional pruning uses dependency3 above. A strict convex quadrilateral with fixed equal diagonals and a fixed equal pair of opposite sides is an isosceles trapezoid, hence cyclic, by the SSS/isometry argument. The program records its four-site circle and repeatedly merges circles sharing three distinct hull vertices. Strict hull vertices have no collinear triple. Only a resulting block containing all17 hull vertices permits rejection through the nineteen-point circle theorem; smaller blocks are never rejected on cardinality grounds.

The immutable quadrilateral rank tables are cached between graphs of the same fixed hull size. This optimization was byte-compared against the uncached complete m_D=4 first pass. It changes no branch, inequality or receipt. The source contains no native binary, fixed larger-hull array, or floating-point feasibility routine.

## 4. Budget discipline and exact results

An initial pass permits200 visits per graph/chamber. Every budget exit is explicitly unresolved and is not counted as proof. Only three graphs in the entire new band need retries, one each at m_D=5,6,7. Each is replayed at20,000 visits per chamber and closes with no final unresolved chamber. A second full pass reverses rank-value traversal for every graph, using the20,000 limit; all158,520 graph/chamber cases close. The reverse pass is a traversal cross-check, not an independently implemented geometry engine; the graph/cap census is independently implemented.

|m_D|Graph orbits|Initial visits|Retry graphs|Retry visits|Reverse visits|
|---|---:|---:|---:|---:|---:|
|5|246|12,986|1|470|13,013|
|6|586|14,843|1|1,466|15,452|
|7|1,184|17,845|1|294|17,894|
|8|2,051|23,802|0|0|23,802|
|9|3,115|32,278|0|0|32,278|
|10|4,044|40,450|0|0|40,450|
|11|4,626|46,264|0|0|46,264|
|Total|15,852|188,468|3|2,230|189,153|

All final unresolved lists are empty. No cutoff is used as an exclusion. Combining this full5–11 band with dependencies1–2 exhausts all possible m_D and completes h=17.

## 5. Replay and asset scope

`verify.py` regenerates each multiplicity's full graph census, independently compares every graph/cap against JavaScript, recreates all direct and reversed rank receipts, compares them with losslessly compressed originals, and checks every final chamber is closed. It uses tiny graph files in automatically cleaned temporary directories, batches200 graphs, and a512MB JavaScript heap limit. It never expands d-masks on disk.

`receipt-check.py` is a fast exact integrity/completion check of saved ledgers, fixed totals, graph identity across traversals, retry coverage, and empty unresolved lists; it is not a substitute for regeneration. Its executed output is `receipt-check.out`. `census-audit.out` records the independently executed orbit/cap reconciliations. Every ascending and reverse component run was completed before freezing this packet. The all-band wrapper is provided for independent replay; no claim is made that merely parsing saved receipts is a fresh full replay.

The hash-checked text parts in `packed.json` contain compressed exact JSON-lines receipts and no binary executable. Shared receipts are stored once. The verifier restores them in memory.
