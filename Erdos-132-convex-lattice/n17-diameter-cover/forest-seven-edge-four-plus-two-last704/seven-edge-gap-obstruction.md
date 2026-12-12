# A connected seven-edge diameter support cannot have exactly two gap values

**Conditional obstruction for the seventeen-point Erdős–Pach #132 residual.**
Let a 17-point configuration have at most eight distance values. Normalize
its diameter to one. Assume the diameter graph is a forest of maximum degree
at most three with at most ten edges. Choose any seven diameter edges forming
a connected subgraph, and lift their directions to the projective
semicircle using the diameter staircase. Then the six successive
direction gaps in this selected support do not take exactly two distinct values.
If, additionally, no eight points are cocircular, those six gaps must take
at least three distinct values.
The selected edges need not be consecutive in the full diameter staircase.

## Exhaustion of the possibilities with fewer than three values

A connected support has eight strict hull vertices and its seven diameter
edges are induced on those vertices: another unit between them would
complete a forest cycle. At most three of the nine exterior points can
have any unit edge to a selected vertex. These are the shared hypotheses
of the constituent certificates.

If only one gap value occurs, the [monochromatic support certificate](../forest-monochromatic-seven-edge/README.md)
rules it out in the additional no-eight-cocircular residual. Otherwise the multiplicities of the two values, up to
renaming, are exactly \((5,1),(4,2),(3,3)\).

| Multiplicities | Verified exclusions |
| --- | --- |
| \((5,1)\) | The [complete profile certificate](../forest-seven-edge-five-plus-one-complete/README.md) rules out this profile. |
| \((4,2)\) | The [finite reduction](../forest-seven-edge-four-plus-two-finite/README.md) has 2,307 finite-core rows and two remaining periodic charts. Of the finite rows, [1,603](../forest-seven-edge-four-plus-two-finite-nine-clique/README.md) were excluded by prior sign and nine-distance tests; the [new checker](README.md) rejects the other 704. The [previous periodic proof](../forest-seven-edge-four-plus-two-periodic-exclusion/README.md) covers both periodic charts separately. |
| \((3,3)\) | The [finite reduction](../forest-seven-edge-three-plus-three-finite/README.md) has 1,654 finite-core rows: [96 vertical](../forest-seven-edge-three-plus-three-vertical-exclusion/README.md), [80 horizontal](../forest-seven-edge-three-plus-three-horizontal-exclusion/README.md), [375 mixed-linear](../forest-seven-edge-three-plus-three-mixed-linear-exclusion/README.md), and [1,103 mixed-nonlinear](../forest-seven-edge-three-plus-three-last43/README.md). All have separate exact exclusions. The sole [periodic curve](../forest-seven-edge-three-plus-three-periodic-exclusion/README.md) had already been excluded in an earlier proof and is not part of the 1,654 count. |

The classes in each finite census are chart rows rather than distinct
geometries. The profile reductions dispose of trivial angles, zero or extra
unit distances, and their remaining exceptional curves as specified in each
certificate; no discarded row is counted twice.

This does not exclude supports with three or more gap values, forest
configurations with no connected seven-edge subgraph, or the entire
seventeen-point problem. In particular, the theorem is a structural
obstruction on any remaining large diameter tree, not a diameter-forest
classification.
