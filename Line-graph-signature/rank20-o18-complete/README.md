# Rank 20: complete ordinary-order-18 short seeds

**Theorem.** Every connected bridgeless simple cubic graph on 18 vertices has a nine-edge acyclic matching after any ten distinct edges are subdivided once. This closes ordinary order 18 in the [rank-20 reduction](../rank20-reduction/README.md), not the unrestricted rank-20 case.

## Cut and triangle reductions

A two-edge cut has an even smaller shore of order four, six, or eight. The first two are covered for every internal marking by the [rank-independent local port comparisons](../rank-eighteen-port-refinement.md). In an 8+10 split, either the 8-side has at most seven internal marks, or the 10-side has at most two, within its cap three. The smaller unit graph in these comparisons has fictitious rank 18 or 19 and thus an eight-edge acyclic matching by the corresponding [rank-18](../rank-eighteen-exact-max.md) and [rank-19](../rank-nineteen-exact-max.md) matching theorems. Restoring the module gains one matched edge.

In the remaining 3-edge-connected case, a marked triangle is covered by the port comparison. For a sterile triangle, its exterior neighbors are distinct by the diamond two-cut argument. Contract the triangle and add one artificial spoke mark to the ten common marks. The resulting simple bridgeless order-16 seed is covered by the [order-16 theorem](../rank20-o16-exact/README.md). [Absorb the artificial subdivision](../rank18-sterile-triangle-absorbs-spoke-subdivision.md) to lift the nine-edge matching back. Thus only triangle-free seeds remain. Nontrivial 3-edge cuts with a five- or seven-vertex shore use the full internal-mark caps in the same portable port proofs.

## The remaining 9+9 cut

A 3-edge cut in a 3-edge-connected graph has two connected shores. For a nontrivial such cut, the three boundary vertices on each shore must be distinct: moving a vertex incident to two crossing edges to the other shore would leave a cut of size at most two, and incidence to all three would make its connected shore a singleton.

At order 18 any still-unhandled nontrivial 3-edge cut is 9+9. The existing nine-side cap four handles any shore with at most four internal marks. With ten marks total, the only leftover assignment is exactly five internal marks on each shore and no marked crossing edge. Apply the [pinned exact nine-side module catalogue](https://github.com/blakestone-x/math/blob/34b171f493b32af20ca5dc1423530048d7c853e9/Line-graph-signature/rank-eighteen-nine-side-transfer.md). The catalogue and profile comparisons are local; only the rank of the invocation is new:

1. Complete either shore by putting an apex at the three distinct ports. This is a connected simple cubic order-10 graph, and deleting the apex gives a triangle-free interior. All 190 rooted completions are examined. The three exterior incidences are modeled as distinct port vertices, not as a common vertex in the profile.
2. A repeat exterior neighbor of a square strictly inside the shore gives an already settled five-side cut. Otherwise the square port conditions hold; a pentagon is used only if its ports are distinct. The exterior of each tested square or pentagon is connected in the original 3-edge-connected graph. The proven rank-drop-two square or pentagon comparisons handle any mask violating their local rules. Thus the same catalogue excludes these masks at rank 20 using an eight-edge rank-18 input.
3. Exactly one five-marked local state remains in that catalogue. Its 14 internal vertices are replaced by a star with one center, three ports and seven units. This removes six vertices and four independent cycles, dropping fictitious rank by two, now from 20 to 18. The replacement graph is simple, connected and bridgeless: the ports are distinct and the exterior connects all of them. The exact boundary profiles lift every acyclic matching with a gain of one, for all 36 placements of seven units. The stronger rank-18 eight-edge witness gives nine after the lift.

A fresh exact replay reproduced the catalogue's 71 connected triangle-free interiors, the 56 with valid square ports, the unique five-marked state, and all 36 passing seven-unit profiles. See [literal output](nine-side-replay.txt). The prior checker also verified 45 optional eight-unit profiles; those are not needed here.

## Cyclically-four-edge-connected residual

With no remaining nontrivial 3-edge cut, the triangle-free seed is covered by the [exact-girth-four theorem](../../notes/Fathom-proof-batch-2026-12-08-359utc.md) or [higher-girth theorem](../../notes/Fathom-proof-batch-2026-12-08-360utc.md). Together those verify all 6,100 cyclically-four-edge-connected seed types and all 56,811,957 masks retained after the proved marking transfers.

The ordinary order-18 case is therefore fully covered. In the unrestricted rank-20 reduction, ordinary orders 20, 22, 24 and 26 remain.
