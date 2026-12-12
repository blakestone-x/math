
# Six chords on a length-seven angular arithmetic progression

Let seven distinct anchors on a circle be `1,t,t²,…,t⁶` after similarity, with six distinct old chords. Any planar set with these anchors and at most eight distances has at most nine points off the circle. This excludes the final six-chord rank-one seven-circle template from a 17-point counterexample with the verified eight-circle cap.

As in the finite follow-on algorithm, each noncentral outsider needs three old anchor incidences. Reflection about the ray through t³ sends anchor index j to 6−j and preserves the actual set at every unit parameter t. There are 19 triples up to this involution. Generate candidates from representatives only and choose the first viable representative to avoid counting an attached point repeatedly. Every actual outsider or its reflection has a selected triple. Counting each retained representative twice therefore covers all noncentral outsiders, conservatively, without having to distinguish reflection-fixed points.

For computational economy use x=t+t^(−1). An integer Laurent expression invariant under inversion is a polynomial in x, using t^j+t^(−j)=C_j(x). Check this invariance explicitly in the source for every scalar to be compressed. The Cramer denominator squared and the product of the two complex-coordinate numerators are reciprocal: inversion swaps the coordinates, and changes only the sign of the difference-system determinant before squaring. The normalized first incidence and each other anchor radius therefore compress to this univariate real variable. The monic finite-field compatibility screen and the characteristic-zero factor-field verification are as described in `seven-rankone-finite-followon.md`. A factor with no real x in [−2,2] cannot describe a unit parameter (exact rational root count).

The 19 exact scans produce 236 distinct rational factors and 386 candidate profiles, before the real interval filter. Exactly 231 factors meet the real interval. Over these factors, the maximum of twice the compatible noncentral representative count plus the center (when compatible with those same two new colors) was nine. This is an upper bound, not a nine-point existence claim. No pair-distance test is needed. Reproduce with Python/SymPy:

    python verify_seven_rankone_six_old_ap.py
