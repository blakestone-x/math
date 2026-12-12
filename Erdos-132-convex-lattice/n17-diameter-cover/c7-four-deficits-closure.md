# Four distinct turn deficits are excluded on a diameter seven-cycle at seventeen points

**Theorem.** If a planar set has at least seventeen points and at most eight distinct distances, no diameter seven-cycle in it has exactly four distinct turn deficits. The theorem places no bound on diameter degree, diameter multiplicity, or vertex cover number.

Normalize the diameter to one. The multiplicities of four distinct deficits on seven cycle vertices must be \(4,1,1,1\), \(3,2,1,1\), or \(2,2,2,1\). The [first profile](c7-four-deficits-4111.md) cannot occur on a bare trunk at this distance budget. The [second profile](c7-four-deficits-3211.md) allows only bare trunks. In the third profile the [nonpalindromic exclusion](c7-four-deficits-2221-nonpalindromic.md) leaves the reflected word \(\mathrm{ABCCBAD}\).

The reflected core has nine formal squared labels: the diameter, four turn chords, and \(AB,BC,CC,AD\) corresponding to three consecutive star edges. At least one equality is required. [The exact collision cuts](c7-four-deficits-2221-reflected-collision-cuts.md) leave the eleven comparisons below. Different short labels cannot agree, no noncycle chord equals the diameter, and distinct long comparisons with a common deficit fail strict monotonicity. The table contains every surviving comparison, so no disjointness assumption on the cases is needed.

| Remaining comparison | Maximum size allowed by the cited proof |
| --- | --- |
| \(A\)-short = \(AD\) | [15](c7-four-deficits-2221-reflected-a-ad.md) |
| \(B\)-short = \(AB\) | [9](c7-four-deficits-2221-reflected-b-ab.md) |
| \(B\)-short = \(CC\) | [7](c7-four-deficits-2221-reflected-b-cc.md) |
| \(C\)-short = \(BC\) | [15](c7-four-deficits-2221-reflected-c-bc.md) |
| \(C\)-short = \(CC\) | [7](c7-four-deficits-2221-reflected-c-cc.md) |
| \(D\)-short = \(AB\) | [7](c7-four-deficits-2221-reflected-d-ab.md) |
| \(D\)-short = \(AD\) | [7](c7-four-deficits-2221-reflected-rational-pair.md) |
| \(D\)-short = \(CC\) | [7](c7-four-deficits-2221-reflected-d-cc.md) |
| \(AB=CC\) | [7](c7-four-deficits-2221-reflected-ab-cc.md) |
| \(AD=BC\) | [16](c7-four-deficits-2221-reflected-ad-bc.md) |
| \(AD=CC\) | [7](c7-four-deficits-2221-reflected-rational-pair.md) |

Every cap is below seventeen. The proof covers exactly four distinct deficits, not all possible diameter seven-cycles. In the seventeen-point Erdős–Pach residual, the [regular](diameter-regular-seven.md) and [three-deficit](c7-three-deficit-seven-label-exclusion.md) [cases](c7-three-deficit-eight-label-exclusion.md) were excluded earlier, while [offset maxima](diameter-odd-trunk-offset-maxima.md) rule out seven distinct deficits. Thus any remaining seven-cycle there must have five or six distinct deficits. The [large-angle restriction](c7-five-six-deficit-aperture.md) further forces one larger than \(\pi/5\).
