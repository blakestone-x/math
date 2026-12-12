# The seventeen-point residual has no degree-four diameter vertex

**Theorem (strict long-middle case).** A seventeen-point planar set determining at most eight distances and whose diameter graph has vertex-cover number at least four cannot contain a degree-four diameter vertex with successive unit-neighbor gaps \((a,b,a)\), \(0<a<b\).

Normalize the diameter to one. The [degree-four star theorem](diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support) supplies strict aperture \(2a+b<\pi/3\) and a three-edge matching after deleting the center. The [full-palette reduction](d4-symmetric-long-middle-requires-three/README.md) shows that some true crossing reveals all three novel distances in its eight anchor incidences. In particular its seven-point support determines the complete eight-distance palette. We do not assume that every crossing does so.

Each endpoint needs at least one novel incidence by the [primary ledger](d4-symmetric-long-middle/README.md#2-exact-scarce-novelty-reduction), and each list is strictly monotone. If \(j\) labels are shared, the two lists show \(3+j\) novel incidences total. Up to exchanging endpoints the only possible classes are disjoint \(1+2\), one shared \(1+3\) or \(2+2\), two shared \(2+3\), and all shared \(3+3\). In the last class [the primary span argument](d4-symmetric-long-middle/README.md#3-both-ends-see-all-three-exact-symmetry) forces reflection, so one contact cannot occur. Count signed necessary angular rows, not directed phase boxes or radial refinements:

| Novel incidences | Zero contacts | One contact | Two contacts |
| --- | --- | --- | --- |
| \(1+2\) | [147](d4-symmetric-long-middle-disjoint-three-one-plus-two/README.md) | [96](d4-symmetric-long-middle-disjoint-three-one-plus-two/README.md) | [76](d4-symmetric-long-middle-disjoint-three-one-plus-two/README.md) |
| \(1+3\) | [80](d4-symmetric-long-middle-shared-one-one-plus-three-zero/README.md) | [103](d4-symmetric-long-middle-shared-one-one-plus-three-one/README.md) | [7](d4-symmetric-long-middle-shared-one-one-plus-three-double/README.md) |
| \(2+2\) | [315](d4-symmetric-long-middle-shared-one-two-plus-two-zero/README.md) | [226](d4-symmetric-long-middle-shared-one-two-plus-two-one/README.md) | [42](d4-symmetric-long-middle-shared-one-two-plus-two-double/README.md) |
| \(2+3\) | [119](d4-symmetric-long-middle-shared-two-two-plus-three-zero/README.md) | [88](d4-symmetric-long-middle-shared-two-two-plus-three-one/README.md) | [0](d4-symmetric-long-middle-shared-two-two-plus-three-double/README.md) |
| \(3+3\) | [10](d4-symmetric-long-middle-reflected-three-zero/README.md) | 0 | [1](d4-symmetric-long-middle-reflected-three-double/README.md) |
| **Total** | **671** | **513** | **126** |

These totals match the primary exact ledger. Each packet either makes its crossing impossible or bounds the size of any extension below seventeen under the stated hypotheses. Thus the full-palette crossing forced above cannot exist.

**Corollary (all degree-four cases).** Under the same seventeen-point, eight-distance and cover-number hypotheses, no degree-four diameter vertex is possible. The [four-chord reduction](diameter-degree-four-at-most-four-neighbor-chords.md) leaves four angular shapes up to reflection. The three other shapes were excluded in the [equal-gap](ap4-two-old/ap4-exclusion.md), [equal-double](d4-equal-double/README.md), and [strict short-middle](d4-symmetric-short-middle-shared-one-two-plus-two-one/closure.md) packets. With the separate exclusion of degree greater than four in the original residual, it follows that any still-possible counterexample there has maximum diameter-graph degree at most three. The lower-degree cases and the full Erdős–Pach #132 problem are not resolved by this result.
