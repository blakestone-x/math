
# Six chords from a full square and three of a rotated square

The order-four torsion six-chord template is
`{1,i,−1,−i,t,it,−t}`.
Whenever these seven distinct anchors realize six chord distances, a planar set containing them and realizing at most eight distances has at most eight points off their circle. In particular this template cannot occur in a 17-point counterexample with no eight concyclic points.

At most two new colors are available, each occurring on at most two anchor incidences of a noncentral outsider. Use the exact three-old-pin algorithm in `seven-rankone-finite-followon.md`, including monic finite-field prefilter with exact factor-field post-checks. In this template rotation through i^b sends the parameter τ to t=i^b τ, cyclically shifting the full-square indices and fixing the three labeled indices of the rotated square. The 35 possible pin triples have exactly 11 orbits under this action. Solve the representative profiles and restore each distinct actual triple by substituting τ=i^(−b)t and rotating the coordinates. A point is counted only at the lexicographically first triple of its old anchor incidences. Rephasing handles the complete parameter factor as well as the coordinate and distance expressions.

The 11 exact representative scans restored 104 irreducible parameter factors and 608 noncentral profiles. Over any one factor, the maximum number fitting a common two-new palette, with the center included if compatible, was eight. No outsider pair-distance fallback was needed. Run the standalone checker without arguments:

    python verify_seven_rankone_six_old_square.py
