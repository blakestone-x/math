# A second-distance spoke induces a longest-side cap after deleting diameter neighbors

Let a planar set have nine distinct distances, largest D and next largest d. Write H for its cyclically ordered strict hull vertices. Suppose A in H and p not in H satisfy Ap=d. Delete from H all D-neighbors S of A; suppose at least three hull vertices remain. A deleted gap is one maximal consecutive block of S. The statement includes p on a hull side.

**Spoke-cap rule.** Insert p in its deleted gap among the retained hull vertices. On either chain from A to p at most eight retained intermediate vertices occur. If there are eight, the first, B, necessarily satisfies Bp=d and the last, C, satisfies AC=d. Thus a spoke can force another spoke at an entirely specified center.

**Proof.** Diameter endpoints are strict extreme points by strict convexity of a disk. All retained hull points lie in the closed radius-d disk centered at A, so p, a distinct point of its circumference, is outside their convex hull and extreme after insertion; the retained vertices stay extreme. In particular S is nonempty. Cutting off all deleted gaps by their flank chords partitions the original polygon into the retained polygon and the closed gap polygons, with disjoint interiors. A point outside the retained polygon lies in exactly one gap polygon, strictly beyond its flank chord. This identifies the insertion gap, including points on old hull sides.

Choose a deleted vertex w in that gap. No diameter can lie within either closed A-to-p chain. Indeed p is not a diameter endpoint, A has lost every diameter neighbor, and a remaining diameter wholly on that chain would be disjoint from and not cross Aw. Two disjoint diameters cross, by the strict diagonal-sum inequality for a convex quadrilateral. Each chain with chord Ap is therefore a longest-side cap with at most eight lengths.

As in [the batch 803 longest-side chain](https://github.com/blakestone-x/math/blob/cd0337210df11a1efbe5d137525d3f919cff4ebf/Erdos-132-convex-lattice/n17-diameter-cover/altman-isolated-chords-803.md), use [Altman 1963, Lemma 1](https://doi.org/10.1080/00029890.1963.11990057). Starting from a near-full subchord of a longest-side polygonal cap of span t, shorten one endpoint by one step at a time, always strictly decreasing the length, to obtain t−1 distinct lengths. Reverse the order for the other near-full subchord. Thus t≤9; at t=9 neither near-full subchord can be shorter than d, as only seven smaller lengths exist. These two chords are precisely AC and Bp. More generally for r global distance labels replace eight intermediate vertices by r−1.

**Redundancy check.** The hull mark AC is also forced by the original diameter cap on the corresponding A-to-w chain: the proper subchord AC has original span at least eight, hence rank at least eight by the same descent; C was retained. In the census below the explicit required-mark test is nevertheless performed. The new information is the compulsory spoke Bp, not another independent hull restriction.

## Applying it to nineteen points

Use the established second-distance degree bound (batch 1030, second-distance-local-degree2-1030): each of the four nonextreme points has at most two d-neighbors, all D-active hull vertices. We use h=15, six diameter pairs. For each active center A and deleted gap retain its list of compulsory spoke centers and required hull marks. Reject a gap with too many intermediates. A singleton at A is eligible only if its compulsory list is empty; a double at A,B is eligible only if each list is contained in the singleton consisting of the other center. In all cases each required hull mark must occur.

Keep the gap separate throughout the signed-ear test of batches 1087–1088. For each hull chord record the possible open sides and zero. For the convex hull of a subset of vertices an open side is possible if a vertex lies there; include zero when both sides occur or both chord endpoints belong (a lone touching extreme vertex cannot be p). On the gap flank chord keep only the strict gap side. For every nonincident diameter uv intersect these sign sets with those for the closed cap opposite A across uv, or separately with those for the closed triangle Auv when Au or Av is D. This is the inherited triangle-or-cap lemma. Keep both possibilities as separate rows. For a double intersect two surviving rows chord by chord. Empty coordinate sets are impossible; nonempty sets are necessary, not sufficient.

**Extra mask test.** For every hull d-mark uv not incident to A with neither endpoint in S, require the sign of p on uv to be strictly opposite A. Indeed A,u,v are retained, and remain extreme together with p. Collinearity of any three of the four is impossible. On the same side, Ap and uv would be opposite sides of a convex quadrilateral of diameter at most d, contradicting the strict diagonal-sum inequality. For a double use the common sign sets, imposing the requirement separately at both centers. Checking each independently overcounts when they demand conflicting signs, which is harmless for an upper bound.

For each distinct pair A,B take the union of possible signs across its surviving rows on the line AB. Two distinct points at distance d to both centers must lie on opposite strict sides, by circle intersection. Thus capacity is zero for an empty set, two for both strict signs, one otherwise. Write v for the sum over center pairs. The off-hull d count is at most min(8,4+v), or min(8,2v) if no singleton survives. This latter case does not assume any point has a positive degree. A mask of size m is impossible when m plus this bound is less than 20. These are necessary tests only; masks surviving them are not claimed realizable.

## Simultaneous insertion

For a fixed A insert **all** k of its nonextreme d-neighbors at once. They are all strict extreme points by the same supporting-disk argument; they occupy their respective gaps, possibly several per gap. Indeed the cyclic order restricted to any subset of a strict convex polygon is unchanged. No inserted point is a D endpoint. The two chains for each inserted p still have no D, by the same argument using a deleted diameter partner in p's own gap.

Write M=h−deg_D(A)+k. In the new polygon, index A by zero. Every inserted site has index from M−9 through 9, so 2k≤19−h+deg_D(A). A singleton can have neither chain of span nine, since that would force a d-neighbor other than A. Consequently no more than max(0,17−M) of the k sites can be singletons.

For the stronger test retain with each site profile at A the number l of retained intermediate hull vertices in the forward direction up to its gap. Write t=h−1−deg_D(A). Over the k positive-degree sites incident to A (if k>0), require
```
max(l)+k−1 ≤ 8,       t−min(l)+k−1 ≤ 8.
```
The left sides count the intermediates to the last inserted site in each direction. At equality on the left, some site with maximal l must also be incident to A+1; at equality on the right some site with minimal l must also be incident to A−1. Here the cyclic neighbors of A are retained because every diameter has cyclic step at least five. The conditions are necessary even with multiple sites in one gap; we do not have to decide their relative order. They permit early rejection of a partial selection: adding any site at a center already attaining equality necessarily breaks the bound at that center, and adding a site elsewhere cannot repair the failed equality test.

Enumerate multisets of up to four profiles, allowing repeated singletons but respecting the equal-circle sign test on doubles (at most one occurrence of each strict sign; zero cannot coexist with any other sign of that pair). Maximize total incidence count subject to the simultaneous test. The omitted sites have zero spokes. The joint test is computed once for the type, without mask-dependent pruning; the separately computed mask-dependent upper bound is intersected with it, not substituted into that enumeration.

## Replay

Run `python verify.py 3` and `python verify.py 4`, or omit the argument to combine both. The local generate.py is the h=15 generator used for the previous hull masks. In brief it enumerates dihedral representatives of six pairwise touching or crossing diameters of cyclic step at least five, forcing both span-nine subchords of each span-ten diameter cap. For full hull d masks it enforces strict diagonal sums on disjoint noncrossing D,d and d,d pairs, proper-subchord lower ranks on diameter caps, and the two near-full d marks on a span-nine cap bounded by a d edge with two D-inactive endpoints. The last edge must cross every diameter by strict diagonal sums, so its caps contain no D. Nonmaximal masks are included. The reported cuts use the baseline signed-ear capacity, then the one-site rule, required marks, d/d test, and finally simultaneous insertion. No extra cuts from marks or the d/d test occurred in this scope.

* Maximum degree 3, 986 types: 4,245,137 baseline masks, 573,153 removed by the one-site bound, 237,845 more by simultaneous insertion, 3,434,139 left. The one-site test empties 39 nonempty types and the joint test another 15.
* Maximum degree 4, 81 types: 226,596 baseline masks, 100,018 removed by the one-site bound, 70,109 more by simultaneous insertion, 56,469 left. The one-site test empties 11 nonempty types and the joint test no further types.

These counts are before the rank-search stage; the eliminated types may overlap earlier closures. They are not counts of new cases beyond the existing rank-based certificates.

An independent [explicit-sign replay](compare.py) for the one-site bound is available as `python3 compare.py ../n19-h15-m6-eight-degree-four-1114 4`. This omits the separate d/d check and simultaneous insertion. It finds improving caps in 48 of the 81 degree-four types and exactly 100,018 rejected masks, agreeing with the packaged [receipt](receipt.json).

A further rank consequence is independent of the count above. In a saturated ten-vertex cap written A,B,…,C,p, we know AC=Bp=Ap=d. The strict diagonal-sum inequality in the quadrilateral A,B,C,p gives AC+Bp>Ap+BC, so BC<d. Its cap span is seven, and Altman's descent produces seven distinct lengths starting there. With only seven labels below d, BC is therefore the global third-largest distance. This also applies in a simultaneous-insertion cap; B and C refer to the augmented order. Neither this rank condition nor a timing claim is used in the reported mask counts.

For an actual nonextreme p with d-degree at most two, two further exact labels follow. Write X₀=A, X₁=B, X₈=C and X₉=p for the saturated cap. The d-neighbors A and B exhaust p's d-degree, so X₂p has rank seven by its span. The diagonal-sum inequalities in the convex quadrilaterals (B,X₂,C,p) and (X₂,X₃,C,p) give respectively
[
BC+X_2p>Bp+X_2C,qquad X_2C+X_3p>X_2p+X_3C.
]
The first puts X₂C strictly below rank seven, so its span six fixes rank six. Since X₃p is at most rank seven, the second puts X₃C strictly below rank six, and its span five fixes rank five. These are exact rank deductions, not additional deductions counted by the mask replay.
