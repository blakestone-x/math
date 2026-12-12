# A sharp multiplicity bound for alternating odd diameter cycles

**Theorem.** Keep the geometry of
[batch 1364](../alternating-odd-diameter-cycle-bound-1364/theorem.md):
the entire diameter graph on its active vertices is the odd cycle on
k≥5 vertices in the stated star order, and at least the gap opposite
one minimizing pivot is occupied by a strict inactive hull vertex.
In a planar set of N points with h strict hull vertices, the
second-largest distance d has multiplicity at most

    m(d) ≤ min(2N−h−k, N).

Thus the two largest distances are rare throughout this class,
without a restriction on N−h. Moreover, for every odd k≥5 and every
h≥2k, N≥h, this minimum is attained by a configuration alternating
between the active outer vertices and positive-size clusters of
inactive hull vertices. This extends
[batch 1425](../alternating-odd-diameter-cycle-equality-1425/theorem.md).

## Counting double contacts

Let L=N−h. Batch 1364 gives at most h−k pairs at d among the
strict hull vertices. Every pair at d meeting a nonstrict site
joins it to an active site, and each nonstrict site has at most
two such neighbors by the local degree lemma used there. In
particular the only possible double contacts are the nonstrict
sites lying on exactly two boundary circles of

    K = intersection of the closed radius-d disks about the k active sites.

Every nonstrict site belongs to K: its distance from an active
site cannot be the diameter. The same applies to inactive strict
hull sites, since their distances to any other site are below
the diameter. If L>0, a nonstrict site and the stipulated inactive
strict site are distinct members of K, so their midpoint belongs
strictly to every disk by strict convexity. Thus K has interior.
If L=0, the desired bound already follows from batch 1364.

On the circle of one disk, membership in any other disk means
that a unit direction has a prescribed positive lower bound on
its dot product with the direction to the other center:
the bound is their separation divided by 2d. Thus each such
constraint gives an arc shorter than a semicircle, and their
intersection is empty, a point, or a single closed arc of length
less than π. For the last assertion two points common to all
constraints have their entire short connecting arc in each
constraint. Consequently each circle contributes at most two
endpoints of a positive arc on the boundary of K.

At a nonstrict double contact the two tight circles cross
transversely: they have distinct centers, and their centers are
less than 2d apart because K has interior. Every other disk is
strict at the point. Hence locally the point is an endpoint of
one positive arc on each tight circle. Distinct double contacts
give distinct endpoints on a given circle. There are therefore
at most k nonstrict double contacts. The number of pairs at d
meeting nonstrict sites is at most L+min(L,k), proving the bound.
The diameter has multiplicity k≤N.

## Outer vertices and interior double contacts

Put x=π/(2k), u=cos x, and v=cos(2x)=2u²−1. Let A_i be the regular
unit k-gon at angles 2πi/k. Choose ρ with v<ρ<2u−1 as in 1425,
and put d=1+ρ, D=2u. The k original alternating vertices B_i
have radius ρ and angles 2πi/k+π/k.

For each i define P_i along the same ray as A_i, with radius

    R = sqrt(d²−1+v²)−v.

For every ρ in the stated interval, 0<R<1: the function
f(r)=1+2vr+r² increases for r≥0, and
f(0)=1<d²<D²=4u²=f(1).

For P_i the two farthest A-sites have angles relative to A_i
equal to ±(π−π/k): they are A_(i±(k−1)/2). Their distances
from P_i are both d since R²+2vR+1=d². Every other outer site
is strictly closer. Each P_i is strictly inside the convex hull
of the outer ring: the origin is interior and P_i lies strictly
between the origin and A_i. Among the P-sites every distance is
at most 2uR, since they lie on the same odd k-gon rays. This is
strictly below d by

    d²−(2uR)² = (1−R)(1+(1+2v)R) > 0.

The mixed P–B distances are also below d
since R+ρ<1+ρ. Select any min(N−h,k) of the distinct P-sites.

The P-sites are the only points within distance d of all A-sites
and exactly distance d from two of them. Indeed for a nonzero
point its farthest A-sites minimize the radial dot product; for
a regular polygon a tie can be attained only by two adjacent
vertices, in the antipodal mid-direction. For odd k these directions
are precisely the k A_i rays, and on each the increasing distance
sqrt(R²+2vR+1) reaches d at the unique positive radius above.
The origin is at distance one from every A-site, below d.
Thus the range N−h≤k is the range of distinct double contacts
available for this fixed outer ring and d.

## Splitting the inactive hull sites

We need h−k inactive strict hull vertices. Distribute that count
into k positive integers, one for each B_i (possible since h≥2k).
Replace B_i by that many distinct nearby points on the circle of
radius d about its antipodal A-site. At B_i the outward normal
of this circle is precisely its radial normal from the origin.

In the unsplit configuration this normal strictly exposes B_i
among every other site. The outer-ring projections are at most
v<ρ, other B-sites have lower projections, and the P-site
projections are at most Rv<ρ because their nearest angular
separation is π/k. Now choose sufficiently small circular arcs
around all B_i. For each new cluster point its own outward circle
normal exposes it strictly among the other points of its cluster,
by strict convexity of the circle, and among all other points by
continuity of the finitely many strict supporting inequalities.
Similarly the outer A_i remain strict hull vertices, using the same
radial directions and strict slack before the split. The P-sites
are still interior to the original outer polygon. The clusters
are in their original alternating angular order when the arcs
are sufficiently small; the origin remains interior to the hull,
so this is also their cyclic hull order.

Before splitting, every B-site is at d from its antipodal A and
strictly closer to all other sites (except itself), as in 1425
and the bounds above. Strict inequalities persist between distinct
clusters and with all non-antipodal sites for sufficiently small
arcs, and within a cluster distances are small. Every cluster point
stays exactly distance d from its own antipodal A by construction.
The outer diameter D>d and its k edges are therefore unchanged.

## Adding more interior sites if N−h>k

If L≤k, the above set already gives one second-distance pair per
inactive hull site and two per selected P-site. If L>k, keep every
P-site and add L−k distinct sites near one chosen P_i. Take these
on the radius-d circle about one of its two tight active sites,
on the side strictly inside the disk of the other tight active
site. There is an open one-sided arc with endpoint P_i: the
two circles are transverse (their positive center separation is
less than 2d). Every distance from P_i to a site other than those
two active sites was strictly below d, so by choosing the arc
sufficiently small all these inequalities persist at the new
sites. This includes distances to P_i, and distances between
new sites are also small. As P_i lies strictly inside the outer
polygon, all new sites do too. Hence each new site contributes
exactly one additional pair at d and changes neither h nor
the diameter graph.

In both cases the number at d is (h−k)+L+min(L,k), the asserted
minimum. The positive-size inactive hull clusters supply all
gaps of the alternating hypothesis. This is an analytic
sharpness result in the stated parameter range; no literature
priority or general solution to Erdős #132 is claimed.

Run `python3 verify.py` for a finite numerical illustration,
not a substitute for the proof.
