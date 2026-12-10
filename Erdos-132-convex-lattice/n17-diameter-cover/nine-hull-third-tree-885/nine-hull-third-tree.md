# A third nine-hull diameter tree is excluded

## Statement and dependencies

In a hypothetical 17-point Erdős–Pach #132 counterexample, let D>d>t be its three largest lengths, with exactly eight lengths in all and every non-D length occurring at least 18 times. Suppose there are nine strict hull vertices labeled 0,...,8 in counterclockwise order.

**Theorem.** Its complete diameter-edge set cannot be
03,04,05,15,16,17,27,38.

This is one further full diameter-type exclusion at h=9,m=8. It does not close all h=9 configurations or #132.

Inputs:
- The [nine-point-core theorem at 1fb9376](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-nine-point-core/README.md).
- The active equal-radius disk adjacency lemma and elementary multi-ear, induced-matching, and extreme-neighbor checks used in the [preceding two nine-hull tree exclusions](https://github.com/blakestone-x/math/blob/857be4212461f2fbb04229264ca1105400305f50/notes/Fathom-proof-batch-2026-12-10-877utc.md).
- The elementary [Hall-compression identity](../degree-two-hall-885/hall-compression.md) stated below.
- The exact radial-order, strict crossed-diagonal, and disk-containment tests used in the [fourteen-hull paired-profile checker](https://github.com/blakestone-x/math/blob/7cc92f45953dd80c5e9c88a35afce0936ddb2cd6/Erdos-132-convex-lattice/n17-diameter-cover/fourteen-nine-five-861/verify-h14-nine-five-components.cjs). The geometry is reused, not its census.

No global nine-hull census or no-three-diameter-cover theorem is needed for this specific tree.

## All second-distance attachment patterns

As before, the eight nonextreme points have no D or mutual d pairs, and every hull vertex has a nonextreme d-neighbor by nine-core. Multi-ear and diameter-wedge enumeration gives at most two d-neighbors at each nonextreme point. There is an induced matching of two diameters, so d>=D/sqrt(2), making repeated d-doubles impossible. A double with a common diameter center must be its two extreme diameter neighbors.

Combining those checks with active-disk cyclic order leaves exactly the following possible consecutive doubles:
78,23,12,08,01.
These form the seven-vertex path 7-8-0-1-2-3, while 4,5,6 are isolated.

The strict opposite-side test leaves at most six hull d pairs, in the fixed order
06,14,26,28,37,48.
Because there are at most five distinct interior doubles, the eight nonextremes supply at most 13 d incidences. Thus at least five of the six hull pairs must be d. There are exactly seven full hull assignments: all six or any five.

For clarity, encode an interior double as an edge on the nine hull centers and a singleton as a loop. An interior point with no d-neighbor contributes nothing. In the union of hull D,d edges and these attachments, alpha<=8 is equivalent to every loop-free tree component of the attachment multigraph containing a hull D or d chord. This is the degree-two attachment identity alpha(G)=8+alpha(C), where C records independent tree components and the hull edges between them.

Each actual double subset must have at least four edges; a five-edge hull d assignment requires all five doubles. For the six-edge assignment the checker considers all subsets with four or five doubles. It computes their path components and verifies that at most one contains a hull D/d chord. Every other component needs a singleton, and the total number of available nonextremes is eight. Hence there is exactly one chord-containing component with no singleton, exactly one singleton on every other component, and no d-isolated nonextreme point. The singleton may be any vertex of its component; all choices are enumerated.

This gives seven attachment patterns for the six-edge hull assignment and one for each five-edge assignment, thirteen in total.

All eight nonextremes now lie on the boundary of K=intersection B(H_i,d). This intersection is strictly convex with interior. Consequently these eight points themselves are in strict convex position, and their cyclic order is known: a singleton at i lies in center i's arc, and a double i,i+1 lies at the transition between those arcs. The checker sorts those labels, including the wraparound double 8,0.

## Third-distance checks

The checker tests every third-distance hull marking in a necessary candidate pool. Its sizes for the seven d assignments are 8,7,7,7,7,8,8, so 1,280 full t subsets are considered. It does not silently force unspecified hull pairs to be equal: pairs outside D,d,t have rank at most five.

### Complete weak radial signatures

For one nonextreme point, the hull rays occur in hull order. Splitting them at a half-turn and interleaving the rays with the antipodal rays enumerates all cyclic sign patterns; equality in the interleaving retains antipodal ties. A gap larger than a half-turn is discarded, while an equal half-turn is kept for hull-edge points. There are 1,384 signatures at nine hull vertices.

A d-neighbor forces the point strictly outside the hull obtained after deleting that center's diameter neighbors. A t-neighbor forces it strictly outside the hull after deleting that center's D,d neighbors. These use strict convexity of the corresponding closed disk. Nonincident known-rank hull edges impose the strict crossed-diagonal inequality.

### Conservative monotone pruning

For a fixed signature and d-neighborhood, begin with every hull t-neighbor allowed by the radius-t disk condition. Whenever such a choice would make two known opposite sides at least as long, in sorted order, as both crossing diagonal upper bounds, remove it. Repeat. If a fixed d incidence fails the same test, discard that signature.

This pruning is safe: the true t-neighborhood starts inside the candidate set, and removing a candidate only lowers diagonal upper bounds. A candidate rejected even with the current optimistic diagonals cannot belong to the actual neighborhood. Retain every subset of the final candidate set in subsequent checks; some subsets need not satisfy the one-site constraints, which only overcounts. Also retain every radial signature producing a candidate superset. Thus an actual realization is never removed by assuming a maximal t-neighborhood.

The optimistic hull-to-inner capacities, together with the inner t-edge bound below, leave fifteen hull t masks and twenty-one attachment-pattern instances to test jointly.

### Inner t-edge bound and coupled pairs

Every mutual nonextreme distance is at most t. Thus any two disjoint inner t edges must cross in the known convex cyclic order.

A mutual t edge X,Y requires a d-neighbor of X and a d-neighbor of Y joined by a hull D or d edge. This is the opposed-hull-witness lemma: choose hull support maximizers in the directions Y-X and X-Y. Both incidences are strictly longer than t and therefore d, while the hull witnesses are separated by more than t. For each attachment pattern, the checker enumerates the largest pairwise-crossing-or-meeting subset of this necessary bridge graph and verifies its size is at most eight.

For two selected nonextreme profiles, the checker first tests the affine perpendicular-bisector signs of their known d/t ranks around the hull. It then couples their retained radial signatures by inserting the XY ray in every open angular slot and every tie slot at X, with the reversed ray at Y. Every joint placement is tested against known-rank crossed-diagonal inequalities and the impossibility of a nonextreme point lying on a known-radius disk while being a nontrivial convex combination of three points of that disk. These are necessary pairwise tests; consistency of all eight points is not presumed from pairwise consistency.

A pair is tested separately as length t or as an unspecified length at most rank five. For a complete profile assignment, any pair failing the latter test is a required t edge. Required t edges must be pairwise crossing or meeting. The remaining possible t edges are searched exactly for the maximum compatible set. If hull t pairs plus hull-inner t incidences plus this optimistic inner maximum total less than 18, the assignment is rejected.

## Certificate outcome

The search retains no assignment. The seven rows below list:
hull-d mask, surviving hull-t masks, coupled attachment instances, search nodes, complete profile assignments examined.

- 63: 3,9,8554,185.
- 31: 2,2,1170,12.
- 47: 2,2,62,0.
- 55: 2,2,1170,12.
- 59: 2,2,944,12.
- 61: 2,2,630,12.
- 62: 2,2,630,12.

All 21 coupled instances fail. There are 13,160 search nodes and 245 complete profile assignments, with no retained realization. This is a finite necessary-condition certificate, not a floating-point coordinate search.

Run `node verify-nine-hull-third-tree.cjs`. The script asserts the initial degree and induced-matching checks, the six hull d candidates, the inner bounds, and every final count above.
