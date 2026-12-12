
# Sharp off-circle cap for the rank-two eight-chord rectangle family

The conservative four-point bound in [the base algebraic calculation](six-circle-rank-two-rectangle-geometry.md) sharpens to **exactly two as a universal maximum**. That proof gives 160 finite parameter fibers, of which eight support two pin profiles and 152 support one. The only continuous profile is on s=2; the center is independent and requires one old squared length to equal 1.

For the eight double-profile fibers, the pairs (irreducible polynomial of r, s) are

    (r−4/3, ±2),
    (r²−2, ±1/2),
    (r−7/4, ±1/2),
    (r−2, ±4/7).

Negative s is nonphysical. The pair (r,s)=(4/3,2) is also nonphysical because the two positive ratios cannot both exceed 1: (C²+D²=r²A²+s²B²=A²+B²=1). In the remaining three double-profile fibers s≠2 and none of the old radii equals 1, checked exactly in the respective irreducible-factor field. Thus no third outsider occurs there.

For a singleton finite fiber, a third outsider could occur only if both the continuous profile and the center attach. Set s=2 and require one old squared radius to be exactly 1. The physical range is 0<r<1. Factoring the eight center equations gives just r²−4/5 and r−4/5 as positive-domain irreducible factors. Checking all 512 pin assignments over those two rational polynomial fields leaves only (5,6,5), the continuous profile itself. There is no additional noncentral point in that case. Away from the finite fibers, the original curve/center count is already at most two.

The bound is attained. Take

    A²=3/7, B²=4/7, C²=6/7, D²=1/7

with positive square roots, and take the six anchors (±A,±B),(C,±D). The eight old squared chords are

    4,12/7,16/7,4/7, 2±(6√2+4)/7, 2±(6√2−4)/7.

Add the two off-circle points (±A,0). Their distances to the rectangle corners have squared values 4/7 and 16/7. Their distances to (C,±D) have squared values (10±6√2)/7, among the listed mixed old chords. The squared distance between the two new points is 12/7. Thus the enlarged eight-point set still has precisely the old eight distance colors.

Exact replay:

    python verify_six_circle_rank_two_rectangle_sharp.py

It reproduces the full finite support histogram and additionally checks the eight double fibers, their possible center and curve intersections, and the center-on-curve two-factor profile check.
