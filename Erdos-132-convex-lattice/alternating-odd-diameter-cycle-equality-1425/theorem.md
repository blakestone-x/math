# A sharp family at N=h=2k for the alternating odd diameter-cycle bound

**Proposition.** For every odd k≥5, the upper bound 2N−h−k in
[batch 1364](../alternating-odd-diameter-cycle-bound-1364/theorem.md)
is attained at N=h=2k. In the examples below, the largest and
second-largest distances each occur on exactly k unordered pairs.

Write x=π/(2k), and choose any real radius ρ with

    cos(2x) < ρ < 2 cos(x)−1.

This is a nonempty interval: its width is 2 cos(x)(1−cos(x))>0.
Place the outer points Aᵢ at angles 2πi/k on the unit circle
and the inner points Bᵢ at angles 2πi/k+π/k on the circle of
radius ρ, for i=0,…,k−1.

Every point is a strict vertex of the convex hull. For an outer
point its radial supporting line is strict because ρ<1 and the
other outer points have smaller projection. For an inner point
its own radial direction has projection ρ, its closest outer
directions are at angle 2x, and every outer projection is at most
cos(2x)<ρ. The other inner points have smaller projection as
well. The hull order thus alternates in the listed angular order.

On the outer ring the maximum chord is D=2 cos(x), at index
difference ±(k−1)/2, making the exact k-edge odd diameter cycle.
Every other outer chord is at most 2 cos(3x)<1+cos(2x)<1+ρ:
cos(3x)<cos(2x)<cos²(x). On the inner ring the maximum
is ρD<1+ρ, because ρ<1 and D−1<1. The mixed maximum is
1+ρ<D, by the triangle inequality and the upper bound on ρ.
For each Aᵢ it is attained only at the antipodal B point,
which exists exactly because k is odd. These are k distinct
unordered pairs. Therefore D is the diameter, with precisely
the advertised cycle, and the second distance is 1+ρ with
multiplicity k=2N−h−k. Every gap between successive active
outer sites contains its alternating inactive inner site,
as required by batch 1364.

At k=7 the midpoint choice has ρ≈0.925412 and distances
D≈1.949856 and 1+ρ≈1.925412. The configuration illustrates
sharpness at N=h=2k only. No literature-priority claim is made.
Run `python3 verify.py` for a finite numerical illustration;
the inequalities above, not the floating-point check, prove
the result for all odd k.
