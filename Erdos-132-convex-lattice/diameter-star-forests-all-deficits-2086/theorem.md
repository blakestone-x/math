# Two rare distances for diameter star forests with four or more components

Let S be n distinct planar points whose **whole** diameter graph,
apart from isolated vertices, consists of h≥4 disjoint stars.
A single edge counts as a star. Write tᵢ≥1 for the number of
edges of star i and put

    b = Σᵢ max(tᵢ−3,0).

Write D,1,d for the largest three distinct lengths in decreasing
order (existence below), normalizing the second to one, and μ for
multiplicity on unordered pairs. Call diameter endpoints active.
A **cut** is a unit pair of inactive sites. The active vertices
and cut endpoints have a strict polygonal order, and each cut
connects two opposite open gaps between consecutive star blocks,
as specified below. For each such pair of gaps carrying cuts, take
the number of connected components of those cuts on their own
endpoints, minus one. Their sum is ℓ≥0, zero if there are no cuts.

**Theorem.** Under these assumptions,

    μ(1)>n  ⇒  μ(1)+μ(d) ≤ 2n−ℓ−2b,
                 hence μ(d) ≤ n−1−ℓ−2b.

In particular **two of the three largest lengths have multiplicity
at most n**, since μ(D)=Σᵢtᵢ≤n−h. There is no condition on
the lengths of the star blocks, their adjacencies, the number
of isolates, cuts or other unit contacts, or the two gaps between
successive lengths. This is not a claim about fewer components
or a diameter graph containing a nonstar component.

## Reduction

This is a synthesis of the two deficit regimes. We use the local
angular deletion argument of [2043](../high-deficit-separated-diameter-stars-2043/pruning.md),
checking the loss for simultaneous pruning without a separation or
deficit hypothesis. In particular, the loss in d-pairs is **at
most two per pruned star**, not two for each removed vertex.

Active vertices are strictly exposed by their mates' diameter
disks. Disjoint diameters cross by the strict diagonal-sum test.
At a star centered at U, all leaves lie on one short arc of
radius D: their pairwise angular distances are ≤π/3 by the
diameter bound. They form a consecutive block in the active
order because any diameter from a different component must
cross every spoke. In fact it has one end in each of the two
open chains from U to the extreme leaves avoiding the other
leaves. The same conclusion holds for a cut. For this last
crossing test, both ends of each diameter are in the closed
unit lens at the cut ends. A closed half of this lens has all
distances ≤1: with lens centers at (±1/2,0), take the point
farther above the axis in the upper half, and compare to its
farther center using the horizontal range [−1/2,1/2]. Thus the
diameter crosses the cut line, inside the cut segment, and
strictly so since the cut endpoints are distinct from the
active sites and no point in the open diameter segment can
be a strict vertex. Cut endpoints are indeed strictly exposed
by the unit disks at their inactive partners.

Keeping one spoke from each star gives a matching whose edges
cross pairwise. Its cyclic vertex list has mate shift h. Thus
the 2h blocks, each a leaf block or a singleton pivot (two
singletons at a single edge), have opposite blocks h steps
apart. A cut crosses all the retained spokes, so connects
opposite gaps; its endpoints cannot fall within a leaf block.
These facts also show that the set has at least three lengths:
the matching transversal has two-step cross chords strictly
below one by the [pinned distance scan](../exposed-targets-pinned-distance-degree-1899/theorem.md)
at the diameter scale, or equivalently the two-step argument
of [2064, geometry §1](../low-deficit-single-fan-diameter-2064/geometry.md).
Indeed the first step away from the mate gives a nonmate
distance ≤1, the next gives a strictly smaller one. A nonmate
already supplies a second length before normalization.

Assume μ(1)>n. If D²−1≤1−d² the theorem follows, with
exactly this b and ℓ, from the [high-deficit star bound, 2046](https://github.com/blakestone-x/math/blob/6093914190a20eb685762ac83acb88f01cc84946/Erdos-132-convex-lattice/high-deficit-adjacent-diameter-stars-2046/theorem.md).
For the remaining case we give the proof for 1−d²≤D²−1,
including equality.

Delete all but the two extreme leaves at every star with
at least three leaves. Put u=Σᵢmax(tᵢ−2,0) and let q be
the number of such stars. Thus b=u−q and the retained order
is n′=n−u. For one of these stars list its leaves in order as
L₁,…,Lₜ. For any X other than U the function

    |X−L|² = UX²+D²−2D·UX cos θ,

where θ is the directed angle from UX to UL, is strictly
convex in the angular parameter on the entire leaf interval.
Indeed each ray ULᵢ makes an acute angle with UX by the
diameter bound, so the interval unwraps inside (−π/2,π/2).
The endpoint values are at most one because the leaves have
no other diameter mate. This comparison includes X itself a
leaf. Consequently no deleted leaf has a unit partner.
If XLⱼ=d for 1<j<t, at least one of XLⱼ₋₁,XLⱼ₊₁
is strictly greater, hence one. The only possibilities are

    XL₁=1, XL₂=d,        or        XLₜ=1, XLₜ₋₁=d.

For the first put L₁=(0,0), L₂=(w,0), U=(w/2,H) with
0<w≤1 and H>0. Then X=(x,y) satisfies 2wx=w²+1−d².
If y≤0 we would have

    UX² = 1+D²−wx−2Hy ≥ 1+D²−(w²+1−d²)/2 > D².

Thus y>0 and there is at most one such X by the two
circle equations. Reverse for the other end. These two
bounds concern **all** sites X in the original configuration,
even a leaf at an immediately adjacent long star, and remain
valid when t=3 and the two tests refer to the same removed
leaf. Summing is an upper bound even without excluding duplicate
counts. No unit is lost and at most 2q pairs at d are lost.

## Retained ranks and conclusion

Every retained active still has a diameter partner, and no
inactive changes status. The gaps carrying cuts and all their
component counts are unchanged because the extreme leaves
remain. The retained set therefore has the same D and second
length one with μ′(1)=μ(1)>n′. Its third length d′ exists
by the same matching transversal, and d′≤d.

* If d′=d, the low-deficit inequality persists. If some star
  originally had at least two edges, at least one two-edge
  star remains, and all others are two-edge stars or edges
  with arbitrary adjacencies. Apply [the adjacent-fork theorem, 2083](https://github.com/blakestone-x/math/blob/f9930486f4ea30a6b5165c3af9e697f49f920ef7/Erdos-132-convex-lattice/low-deficit-adjacent-diameter-forks-2083/theorem.md)
  to get μ′(1)+μ′(d)≤2n′−ℓ. If all stars were edges, use
  [the matching theorem, 2057](https://github.com/blakestone-x/math/blob/e0373f02967c8bc4fedeecae2aa024596c1bd885/Erdos-132-convex-lattice/pure-diameter-matchings-four-or-more-2057/theorem.md)
  instead.
* If d′<d then **no retained d-pair exists**, since such a
  pair would place the largest length strictly below one at
  d. Here 1−(d′)² can be larger than D²−1; we do not infer
  the low-deficit condition at d′. Instead, if the retained
  components are not all edges, use 2046 when 1−(d′)²≥D²−1
  and 2083 otherwise, or use 2057 for all edges. Applied to
  the literal retained ranks, these give

      μ′(1) ≤ μ′(1)+μ′(d′) ≤ 2n′−ℓ.

  In this inequality μ′(d′) is not being identified with
  the original third-length count.

In both cases adding at most 2q gives the claimed upper bound
2n′−ℓ+2q=2n−ℓ−2b. No claim is made for the sum when μ(1)≤n.
