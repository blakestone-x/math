# Eighteen points, eight distances, and fifteen strict hull vertices are impossible

**Theorem.** A hypothetical eighteen-point Erdős–Pach #132 counterexample with exactly eight positive distances cannot have fifteen strict hull vertices. The three nonextreme points may be anywhere in the closed hull, including on its sides.

Use [batch 994's eighteen-point diameter-cover theorem](../n18-diameter-cover/eight-distances-cover4-994/theorem.md), which forces cover number at least five, and the classical crossing or incidence property for diameter edges. There are between five and fifteen diameter edges, the latter by applying Hopf–Pannwitz to the fifteen hull vertices, since all diameter endpoints are strict hull vertices. The seven smaller distances each occur at least nineteen times. No forest or no-nine-cocircular result for seventeen points is used.

## Exhaustive marked hull search

Use the generic convex-cap, ear/wedge, strict diagonal-sum, trapezoid/product, and ordered SSS necessary conditions from [the earlier exact rank framework](../n17-diameter-cover/h12-m10-complete-926/theorem.md), with the site population eighteen and strict hull size fifteen. For each diameter graph, if its single-site ear/wedge upper bound for the d-degree of a nonextreme site is C, at most 3C d-pairs involve the three nonextreme sites. A d-pair cannot join two nonextremes by the strict-disk observation, so at least 19−3C d-pairs lie on the hull. The eight ordered ranks, ten gap chambers and strict convex-order rules need no population-specific change. Both forest and cyclic types are allowed. All cocircularity pruning is disabled.

The independent Python diameter and d-mask generator reconciles orbit-by-orbit against the JavaScript index. The exact first pass covers 5,796 admissible diameter types and 362,231 candidate masks across the eleven diameter counts. Pure JavaScript and native ledgers match. The ten residual rows all finish in ten exact chambers, with 244 total retry visits and 38 full-word occurrences. There are no budget exclusions. The counts by multiplicity are in word-proof.out.

The sole remaining fifteen-edge row has a connected 2-regular graph on all fifteen vertices. Thus it is the [already excluded C15 diameter cycle](../n18-eight-c15-995/theorem.md). Each of the other nine rows has one full chord rank word. Each such word forces the entire hull onto a circle. In a strict convex quadrilateral, equal diagonals and an equal pair of opposite sides force an isosceles trapezoid. For example, with AC=BD and AB=CD, reflection across the perpendicular bisector of BC interchanges A and D by SSS and their same side of BC. Thus AD and BC are parallel and the quad is cyclic; relabel for the other pair of sides. Two circles sharing three distinct vertices are identical. The verifier constructs the quadruples solely from each full word and merges shared triples until all fifteen vertices are on one circle.

## Fifteen cocircular sites cannot occur in eighteen points with at most eight distances

Normalize the circle to radius one. Let S be its fifteen angles as elements of R/Z. Each chord length arises from at most two angular differences, so the difference set S−S has size at most seventeen, including zero. With H its stabilizer, [Kneser's addition theorem](https://doi.org/10.1007/BF01174162) gives
\[
|S-S|\ge 2|S+H|-|H|\ge30-|H|.
\]
The finite difference set thus has a stabilizer of size at least thirteen. It is a union of H-cosets and has at most seventeen elements, so it is exactly H. Therefore S lies in one coset of H, a regular polygon of order 15, 16, or 17.

For order 15 all vertices occur. The [regular-fifteen-gon saturation proof](../n18-eight-c15-995/theorem.md#excluding-the-eighteen-point-extension) permits at most its center as an extra site with at most eight distances.

For orders 16 and 17, any fifteen selected vertices already determine the complete eight chord lengths, checked by the generator. No new length can occur. For each possible dihedral omission pattern (one vertex at order 16, two at order 17), assign three base anchors squared distances from the eight old values. Noncollinearity makes the two subtracted equations invertible over the cyclotomic field. The modular calculation checks this determinant nonzero and all eight old residues and zero distinct. It checks all distances to selected base vertices. Only the omitted vertices' residues are retained. Any actual point mapping to such a residue has the very same three old distances as the corresponding omitted vertex by injectivity, so is that vertex by uniqueness. Only omitted vertices can be added; there cannot be eighteen total sites.

This eliminates all circular residuals and completes the case. It does not rule out the remaining hull sizes.

## Verification

Run python3 verify.py for the independent input crosswalk, complete pure rank replays, comparison of every retry, exact circle inference, and modular saturation. Native production receipts are included. No Gram-rank or floating-point cutoff is needed.
