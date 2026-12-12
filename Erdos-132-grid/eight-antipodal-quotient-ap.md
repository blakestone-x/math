# Four antipodal pairs whose quotient is an angular progression

**Theorem (computer-assisted).** Let eight concyclic points form four antipodal pairs. Suppose their four images in the angular quotient by the half-turn are a four-term arithmetic progression with step of order at least seven. In a planar set with at most eight distinct positive distances, these anchors allow at most three off-circle points, including the optional center. By the [nine-concyclic theorem](nine-concyclic.md), a 17-point #132 counterexample has no further point on the same circle, so these anchors cannot occur in one. The analogous antipode-free quotient critical case lies inside the regular16 one-missing-chord classification (missing step four), already excluded.

## Normalization and old-distance palette

The anchors are ±z^(2a) for a=0,1,2,3, where t=z² and the quotient step has order ord(z⁴)≥7 (or infinite order). Multiplying t by −1 and conjugating do not change the core up to isometry, so choose arg z in (0,π/4); the omitted boundary has quotient order at most two. The quotient differences 0,±1,±2,±3 are distinct. Each of them lifts to both antipodal angular positions, giving 14 angular differences and exactly seven old squared colors:

    4 and 2 ± (z^(2j)+z^(−2j)),     j=1,2,3.

One new squared length is allowed.

## Off-axis guard

A point off all pair bisectors has eight distinct distances to the anchors, seven old. Of the four antipodal pairs, at least three then have both old radii. The sum of the squared radii to any antipodal pair equals 2(1+|q|²). Enumerate all pairings of six distinct old radii into three pairs, and equate both pair sums with the first. Work over ℚ(i)[z], with all distances scaled by Z=z⁶. The only identically equal pairing consists of the three complementary pairs, with unscaled sum four, which forces |q|=1. The nonzero gcds of the pair-sum equations have no factors left after removing z=0 and those enforcing the same unit-norm sum four. Thus no noncentral off-axis point with nonunit norm can occur.

## Axial projection and two finite fibers

A pair bisector has direction i^l z^k with l∈{0,1} using signed r, and k the sum of the two anchor cluster indices. Reflections reversing the progression reduce k to 0,…,3. Projection levels, after scaling by z⁶, have the form

    ±(i^(−l) z^(6+2a−k) + i^l z^(6−2a+k)).

There are no additional coincident physical levels beyond the symbolic ones: equality of two cosines up to sign would require t elevated to the difference or an appropriate sum of the cluster indices to be ±1; a nonzero exponent has magnitude at most six, contradicting the quotient step order. At most one level can be new. Among the first three distinct projected values choose two old assignments c₀↦d₀,c₁↦d₁. They give r=P/Q with P=d₀−d₁, Q=c₁−c₀. Enforce the first full squared radius equation and all but at most one other level by the exact gcd and root-set-union procedure used in the three-triangle and two-square scans:

    Z(Q²+P²)−PQc−dQ²=0.

After ignoring identities or factors whose norm forces r²=1 (i.e. they give a point on the anchor circle), the verifier records twelve distinct degree-two or degree-four axial field factors. Their field norms (resultants with X²+1) have ten distinct rational irreducible factors. Exclude cyclotomic factors of too small quotient step order. A remaining factor having a nonreal unit root must be reciprocal of even degree, since conjugation corresponds to inversion. Rewrite it in s=z+z⁻¹ after dividing out its middle monomial, and use exact Sturm counts on the larger interval [7/5,2], since the physical trace exceeds √2. This retains only

    z⁴−(3/2)z²+1 and z⁴−(1/2)z²+1.

Each corresponds to one irreducible field factor and four matching-profile rows. In each corresponding exact field ℚ(i)[z]/(g), construct the candidate signed radii P/Q and their images under negation and the progression reflection p↦z⁶·conjugate(p). Test all eight squared radii against the palette and count the center if possible. Each fiber has only three distinct nonunit candidate points, including the center. There is no need to assume pairwise compatibility among the three to get the theorem's upper bound.

## Replay

Run `python verify_eight_antipodal_quotient_ap.py` with SymPy 1.14. It checks projections, resultants and Sturm counts, then both exact candidate fields, giving the three-point cap in each. No floating point is used.
