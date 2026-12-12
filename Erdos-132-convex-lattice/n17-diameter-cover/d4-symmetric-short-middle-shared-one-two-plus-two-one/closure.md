# Exclusion of the strict short-middle degree-four chamber

**Theorem.** Let \(S\) be a seventeen-point planar set determining at most eight distances, and suppose its diameter graph has vertex-cover number at least four. A degree-four diameter vertex cannot have its four unit neighbors on a short angular arc with successive gaps \((a,b,a)\) and \(0<b<a\). This closes the entire **strict short-middle** chamber, not the long-middle, arithmetic-progression, unequal four-chord, or lower-degree alternatives.

## A crossing with the full palette is forced

Normalize the diameter to one. The [degree-four structure lemma](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support) gives strict aperture \(2a+b<\pi/3\) and a three-edge matching after removing the center. At most two of that matching's edges can meet the two extreme anchors; hence there is a true crossing, a unit edge whose endpoints are both outside the center's star. The four chord lengths on this star together with the diameter are five observed lengths.

The [short-middle primary result](../d4-symmetric-short-middle/README.md) excludes zero or one novel label on the crossing at seventeen points. The [two-reveal symmetry theorem](../d4-symmetric-short-middle-two-asymmetric/README.md), together with the [reflected two-reveal exclusion/matching argument](../d4-symmetric-short-middle-requires-three/README.md), proves that **some** true crossing reveals all three possible novel labels. The latter statement does not claim that every true crossing must have three. In the zero-contact two-reveal case the matching would force another true crossing, and two distinct reflected unit crossings do not coexist. This is why it suffices to exclude all three-reveal crossings.

## Exhaustive exact partition

For each endpoint's own near-to-far list, record which of the three novel length labels occurs and whether the unit contact is present. Each endpoint needs at least one novel label by the primary lemma. The primary paired-profile checker gives 1,668 three-reveal angular rows. Of the all-shared rows, 55 fail the [reflected-offset inequality](../d4-symmetric-short-middle-disjoint-two/README.md#1-fourteen-disjoint-assignment-profiles): identical lists force equal radius, hence reflection about the arc midpoint, and each non-near incidence must exceed the corresponding chord from the near extreme. This leaves **1,613** rows. These counts are reproduced as a hard assertion in the [balanced one-contact checker](../d4-symmetric-short-middle-shared-one-two-plus-two-one/verify.js).

| Distinct novel labels shared across endpoints | Number of novel incidences in the two lists | Primary rows after the reflected-offset guard | Exact exclusions |
|---|---|---:|---|
| 0 | \(1+2\) | 270 | [all contact flags](../d4-symmetric-short-middle-disjoint-three/README.md) |
| 1 | \(1+3\) | 211 | [zero: 107](../d4-symmetric-short-middle-shared-one-one-plus-three-zero/README.md), [one: 90](../d4-symmetric-short-middle-shared-one-one-plus-three-one/README.md), [two: 14](../d4-symmetric-short-middle-shared-one-one-plus-three-double/README.md) |
| 1 | \(2+2\) | 646 | [zero: 297](../d4-symmetric-short-middle-shared-one-two-plus-two-zero/README.md), [one: 293](../d4-symmetric-short-middle-shared-one-two-plus-two-one/README.md), [two: 56](../d4-symmetric-short-middle-shared-one-two-plus-two-double/README.md) |
| 2 | \(2+3\) | 438 | [zero: 239](../d4-symmetric-short-middle-shared-two-two-plus-three-zero/README.md), [one: 183](../d4-symmetric-short-middle-shared-two-two-plus-three-one/README.md), [two: 16](../d4-symmetric-short-middle-shared-two-two-plus-three-double/README.md) |
| 3 | \(3+3\) | 48 | [nonreflected zero/one: \(20+7\)](../d4-symmetric-short-middle-all-shared-three-zero-single/README.md); [reflected zero: 11](../d4-symmetric-short-reflected-three-contactless/README.md), [reflected two: 10](../d4-symmetric-short-reflected-three-double/README.md) |
| **Total** | | **1,613** | |

The distribution column counts one occurrence at each endpoint for each shared label. If \(m\) labels are shared, the two list lengths in novel tags sum to \(3+m\). Together with strict monotonicity and at least one novel incidence on each side, this gives precisely the five listed occupancy classes. A reflected crossing has equal lists, so cannot have exactly one extreme contact. In the all-shared sector the primary ledger contains no nonreflected double-contact rows. The table counts underlying angular rows, not bivariate charts, radius-branch refinements, or directed cells; an exclusion can replay an overinclusive directed or algebraic cohort without changing the partition.

Every exact packet either excludes the required support or bounds its total point count below seventeen under its stated hypotheses, which are available here. Consequently no three-reveal true crossing is possible, contradicting the forced full-palette crossing. The short-middle chamber is therefore empty under the theorem's hypotheses.

## Consequence for degree four

The [at-most-four-chord reduction](../diameter-degree-four-at-most-four-neighbor-chords.md) leaves the equal-gap star, the two unequal symmetric stars, and the equal-double star up to reflection. The [equal-gap proof](../ap4-two-old/ap4-exclusion.md), [equal-double proof](../d4-equal-double/README.md), and this short-middle proof exclude three of those four cases at seventeen points. The only remaining degree-four pattern is the [strict long-middle pattern](../d4-symmetric-long-middle-requires-three/README.md), with (b>a). The maximum-degree-at-most-three cases are not settled by this conclusion.
