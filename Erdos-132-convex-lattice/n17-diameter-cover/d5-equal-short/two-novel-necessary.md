# Adjacent-equal short gap: both distinct novel labels must be revealed

**Proposition.** In the five-chord degree-four short-arc setup with gaps \((a,a,z)\), \(0<z<a\), every true crossing in a set with at most eight distances reveals **two distinct** novel lengths among the eight incidences to its four anchors. This includes zero, one, and two extreme contacts. The reversal \((z,a,a)\) is equivalent.

The arc offsets are \(0,a,2a,\delta=2a+z<\pi/3\). The old nonunit labels have order \(z<a<a+z<2a<\delta\). The near-to-far steps at \(P\) are \((a,a,z)\), and at \(Q\) are \((z,a,a)\), with the unit tag only at a final contact. Each endpoint's incidence labels are strictly increasing in its own direction.

## Profile and geometric cover

Use the [one-novel exact profile method](../d5-sum/README.md#2-exactly-one-distinct-novel-label-in-the-two-lists) with this changed old order. Generate all-old lists, a single novel tag at either endpoint, or the same tag at each endpoint. The four contact flags are independent. Impose contraction, and with novelty use the rotor for each actual contact whenever its opposite-endpoint incidence is an old label no greater than the chord offset. The all-old case does not need the rotor. After projection of the unknown angle, the normalized ratio line runs from \((1/2,1/2,0)\) to \((1/3,1/3,1/3)\); equality of the first two gaps is imposed identically, while \(0<z<a\) remains strict. Use the two signed radius branches and the explicit equalities of shared angular spans for equal radii, including the unit or the novel label when shared. Any isolated equality phase satisfying all strict inequalities is checked.

The lower scale bound \(1/2\) follows from contraction between an old nonunit tag and a unit contact if present. Otherwise at least two unchanged anchors have two known nonunit incidences, and the triangle through either gives \(1<2\ell_\delta<2\delta\). Use \([1/2,22/21]\). Recover the clockwise arc in diameter coordinates from the first and last unchanged anchors' two squared distances using the [directed exact support formulas](../d5-sum/README.md#3-directed-exact-geometry). The redundant full-span calculation uses the projected novel interval at a missing extreme. Check all specified incidences, common novel box if present, half-planes and radius order. If the novel label occurs at the same anchor from both endpoints, that anchor lies on the perpendicular bisector of \(PQ\). For distinct slots use the horizontal sum of their two equations to cancel the shared novel square, as in the cited proof. Incomplete revealed palettes are not used to constrain the radial labels. These checks exclude the seven-point support itself in the stated slices; no enlargement count is used.

## Replay

| Number of incidences of the sole novel label | Strict profiles | After rotor | Radius/span exclusions | Exact closures | Directed cells |
|---|---:|---:|---:|---:|---:|
| None | 4 | 4 (not applied) | 2 | 2 | 18 |
| One | 84 | 57 | 26 | 31 | 1,163 |
| Two | 146 | 117 | 64 | 53 | 2,307 |

Maximum depths are 3, 16 and 13. The standalone checks use only the standard Python 3 library and return a hard failure at any unresolved limit.

`python diameter-degree-four-d5-equal-short-old.py | diff -u diameter-degree-four-d5-equal-short-old-replay.txt -`

`python diameter-degree-four-d5-equal-short-single-incidence.py | diff -u diameter-degree-four-d5-equal-short-single-incidence-replay.txt -`

`python diameter-degree-four-d5-equal-short-duplicate-novel.py | diff -u diameter-degree-four-d5-equal-short-duplicate-novel-replay.txt -`
