
# Four seven-chord singleton progressions in the seven-circle rank-one case

The 46-template classification leaves four torsion-free seven-chord seven-anchor templates. Up to reversal their exponent sets are

    0,1,2,3,4,5,7
    0,1,2,3,4,6,7
    0,1,2,3,5,6,7
    0,2,3,4,5,6,8.

For these templates, any planar set with at most eight distances has at most two points off the anchor circle. This extends the prior generic exclusion to every parameter realizing the seven distinct nonzero old chord distances, including all algebraic steps.

There are at most two uses of the single new color in the seven anchor incidences of a noncentral candidate, so at least five old incidences. Select a partition of the seven anchor positions into a group of four and a group of three. Designate the four triples within the first group and the entire second group. Every selection of five old positions contains a designated triple: either it contains the second group intact, or at least three of the first group. The chosen partition minimizes the sum of squared spans of its designated triples plus one, but this choice only affects efficiency.

Enumerate each designated triple's ordered old labels and apply the exact Laurent Cramer method from the previous seven-circle note. Of the four remaining anchor incidences, choose zero, one, or two to be new; require all others old via lcm of gcds, and impose equality on two chosen new incidences. Remove determinant and unit-norm factors. For an irreducible parameter factor surviving those tests, reject vanishing or coincident old labels, and count a solution only at its first viable designated triple. The same procedure also allows identically satisfied conditions: if all necessary conditions vanished identically for an outsider, it would be a generic attachment; the exact check asserts this never occurs. The center is handled separately.

Reduce each profile's normalized radii modulo its parameter factor. Group by a common single new squared radius, permitting the center whenever its one radius matches. Overcounting nonphysical roots is harmless because the result is an upper bound. The respective numbers of retained factors and profile classes are (1,1), (1,1), (3,3), and (1,1). Capacities are 2, 2, 2, 2. Exact Python/SymPy command:

    python verify_seven_rankone_seven_old_singleton.py

This standalone checker is the hardened five-pin replay run to completion. Combined with the already verified two antipodal seven-chord masks, the positive-rank seven-circle residual is now ten templates: two with six old colors, four with order-three torsion and seven old colors, and four with order-five torsion and seven old colors. Their degree bound sharpens to 60 (maximum from the six-chord torsion-free progression of span six). The pending ten are not disposed of by this note.
