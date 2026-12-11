# Nineteen points with nine distances: the sixteen-hull, eleven-diameter case is excluded

**Theorem.** A nineteen-point planar Erdős–Pach counterexample with exactly nine positive distances and sixteen strict hull vertices cannot have exactly eleven diameter pairs.

This packet proves only m_D=11. Combined with the separately frozen/published complete h16 band m_D=1,...,10, this closes all h16 possibilities: the diameter multiplicity is at least1, while 171 total pairs and eight other multiplicities at least20 imply m_D≤11.

## Same geometry, fresh full census

Use the explicitly audited strict convex cap, ear/wedge, quadrilateral diagonal-sum and ordered-anchor SSS framework from the prior h16 direct m_D=2,...,7 packet. All dimensions and populations are freshly correct for h16:120 chord variables, three nonextremes, nine ordered ranks, and at least20−3C second-distance hull pairs when C is the ear/wedge upper bound per nonextreme. No d-pair joins two nonextremes, by strict convexity of the radius-d disk around every diameter-inactive point.

A diameter chord has cyclic step at least6; each step6 chord forces its two neighboring diameter chords by the span10 cap rule. Disjoint diameters cross. The Python and JavaScript generators independently enumerate every full eleven-edge graph satisfying these necessary conditions, quotient by all16 rotations and both orientations, and agree orbit-by-orbit on all23,856 graphs and their off-hull caps3C. Forests and cyclic graphs are both retained. No degree, cover, or n18 population restriction is imported.

## Exact direct-rank exclusion and dependency

Exactly the eleven diameter edges have rank9; all other upper bounds are8. Proper subchords of span8 within every oriented D-cap receive lower bound8, and proper subchords of span9 receive lower bound9. Missing global ranks on the hull are allowed. Propagate the strict quadrilateral diagonal-sum inequalities in all ten top-four-gap chambers and all ordered-anchor SSS identifications. Chamber walls lose no actual configuration because strict inequalities survive a small order-preserving palette perturbation into an open chamber.

If fewer than20−3C variable intervals can contain rank8, reject. If exactly that many can, force each to8. Otherwise branch over all ranks in a non-singleton interval. A remaining full word is unresolved, not excluded.

The explicit additional dependency is published batch1018's n19 exactly-nine counterexample circle cap10, combining the eleven-grid and two-hexagon branches. From a strict convex quadrilateral with fixed equal diagonals and a fixed equal opposite-side pair, SSS yields an isosceles trapezoid and a four-site circle. Merge circles only across at least three distinct hull sites. Reject only a resulting circle block of at least11 sites, using the counterexample theorem; this is not a general prohibition on circular geometry. No smaller block is rejected by cardinality.

The entire engine uses dynamic n=16 arrays and exact integer interval logic. Immutable rank tables are shared only among inputs of this same hull size. No native binary or d-mask list is required.

## Completion, not cutoff exclusion

All23,856 graph orbits and their238,560 graph/chamber runs were checked. The initial200-node/chamber pass uses257,798 visits and leaves4 unresolved graphs. Each is retried with20,000 nodes per chamber; every retry closes, using1,526 visits in total. Budget exits are always unresolved and are never treated as exclusions.

A full descending-value traversal of every graph also closes all238,560 cases, in258,326 visits. It is a search-order cross-check, not an independent geometry implementation; the diameter/cap census is independently implemented. Every final unresolved list is empty.

## Streaming replay

The production run generates only200 small graph files at a time, runs initial, retry and reverse traversals, deletes that batch, and streams all receipts into compressed files. Each Node process has a512MB heap limit. There is no full d-mask expansion or unbounded disk accumulation.

`verify.py` regenerates the complete census and independent cap crosswalk, replays all searches, compares exact compressed receipts and asserts all final chambers closed. `receipt-check.py` is a fast fixed-count and input-identity audit of those receipts; its executed output is `receipt-check.out`. Every component search and census reconciliation finished before freezing this packet. The complete wrapper is supplied for independent reproduction, without pretending that parsing receipts alone is a new rank replay.

Files are source, theorem, summary, independent-census output, three lossless compressed JSON-line receipts and their exact manifest. This is the final scoped m_D=11 exclusion. Together with the separately verified band1–10 it closes the sixteen-hull, nineteen-point exactly-nine-distance branch; no other hull size is asserted.

The three gzip ledgers are stored as Base64 text parts; both replay scripts reconstruct them and verify their exact hash against packed.json.
