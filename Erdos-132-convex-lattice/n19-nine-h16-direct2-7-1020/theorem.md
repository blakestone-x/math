# Nineteen points, nine distances, sixteen hull vertices: diameter counts two through seven excluded

**Theorem.** A nineteen-point planar Erdős–Pach counterexample with exactly nine positive distances and sixteen strict hull vertices cannot have2≤m_D≤7 diameter pairs. Together with the separate complete unique-diameter [unique-diameter packet](../n19-nine-h16-m1-1020/theorem.md), this excludes the entire contiguous band1≤m_D≤7. Since171 unordered pairs minus eight nondiameter classes of at least20 leaves m_D≤11, the remaining h16 multiplicities are8,9,10,11. Those are not claimed closed here.

## Correct population and explicit dependency

There are three nonextreme sites, not the two in the h17 calculation. For a given diameter graph let C be the generic ear/wedge upper bound on a nonextreme site's d-degree, where d is the second-largest distance. A diameter-inactive center contains the whole configuration in its radius-d disk, and strict convexity puts every nonextreme point strictly inside. Thus each d-neighbor of a nonextreme is diameter-active; no d-pair joins two nonextremes. At least20−3C d-pairs lie on the hull. The input field `off` is exactly3C in both independently written generators.

Circle pruning uses the explicitly published batch1018 theorem that a nineteen-point exactly-nine-distance counterexample has at most10 points on any circle. Its proof combines the independently verified eleven-site regular-grid extension theorem with the separate eleven-site two-hexagon branch. This is a counterexample restriction at nineteen points, not a prohibition on circular geometry generally. No diameter-cover, diameter-degree, n18 population or n17 forest result is used.

## Complete graph/cap census

The generic rank-nine cap-descent rule bounds a diameter cap by span10. On16 cyclic hull sites, a diameter chord has cyclic step at least6. A step6 chord forces its two adjacent longer diameter chords, because the complementary cap has span10 and its two near-full span9 subchords must be D. Disjoint diameter chords cross. Enumerate all full m_D-edge graphs satisfying these necessary conditions, then quotient by all rotations and reflections, retaining forests and cycles alike.

The Python and JavaScript generators independently agree orbit-by-orbit on every full graph and its ear/wedge cap3C. They use the size-generic strict convex cap, side-signature ear/wedge and two-circle-neighbor rules already audited in the preceding rank framework. The graph counts for m_D=2,...,7 are15,71,314,1097,3063,6967, totaling11,527. No bound from the h17 nonextreme population is retained.

## Direct exact ranks

The pure JavaScript engine constructs exactly120 hull-pair variables dynamically from n=16. There is no fixed h17 native array. Ranks are1,...,9; exactly the chosen diameter edges are fixed at9 and all other upper bounds are8. Proper subchords of span8 within each oriented diameter cap have lower bound8, and proper subchords of span9 lower bound9. Missing global ranks on the hull are allowed.

The engine propagates strict quadrilateral diagonal-sum inequalities and ordered-anchor SSS equalities in all ten top-four-gap chambers. Strict inequalities persist under a small order-preserving palette perturbation into an open chamber, so walls lose no geometric case. Let Q be the variables whose intervals contain rank8. If |Q|<20−3C the second-distance count fails; at equality all Q are forced to8. Otherwise branch over every rank value in a non-singleton interval. An unexcluded complete word is unresolved, never discarded.

A quadrilateral with fixed equal diagonals and a fixed equal pair of opposite sides is an isosceles trapezoid and is cyclic, by the SSS/isometry argument. Circle blocks merge only when they share three distinct strict hull vertices; such vertices have no collinear triple. A block of at least11 sites invokes the batch1018 circle-cap10 theorem. Smaller blocks are not rejected by cardinality. This is the only circle pruning.

The shared rank tables are immutable and reused only among graphs with the same n=16. All geometry is exact integer interval logic. No full d-mask family is materialized.

## Complete ledgers and budget discipline

The first pass has200 visits per graph/chamber. A budget exit is explicitly unresolved. Three m_D=2 graphs need retries; each is rerun at20,000 visits per chamber and closes. All higher cases close in the first pass. A full second pass reverses rank-value order at20,000 visits per chamber and also closes every case. It is a traversal cross-check, not an independent geometry implementation; the graph/cap census is independently implemented.

|m_D|Graph orbits|Initial visits|Retry graphs|Retry visits|Reverse visits|
|---|---:|---:|---:|---:|---:|
|2|15|2,630|3|5,109|5,583|
|3|71|1,244|0|0|1,244|
|4|314|3,284|0|0|3,284|
|5|1,097|10,970|0|0|10,970|
|6|3,063|30,630|0|0|30,630|
|7|6,967|69,670|0|0|69,670|
|Total|11,527|118,428|3|5,109|121,381|

Every final unresolved list is empty. Both traversals cover all115,270 graph/chamber cases. No cutoff is used as an exclusion.

## Replay and scope

`verify.py` regenerates all six multiplicity censuses, independently compares every graph/cap, replays all initial searches, complete retries and reversed searches, and compares the exact losslessly compressed receipts. It uses cleaned temporary graph inputs, batches200, and512MB JavaScript heap limits. `receipt-check.py` provides an executed fast exact integrity/completion check of fixed counts, matching input graphs across traversals, retry coverage and empty final unresolved lists; its output is `receipt-check.out`. Every component run finished before freezing. The full wrapper is supplied for independent regeneration; parsing saved receipts alone is not presented as a fresh full replay.

The separate m_D=1 proof uses525 full d-masks and420 grouped visits with no circle pruning. Do not substitute the unfinished direct m_D=1 trial: that exploratory trial had explicit budget exits and is not a proof. The compact packet here covers exactly m_D=2,...,7, independently of ongoing higher-band work.
