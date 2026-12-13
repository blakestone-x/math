# At most two third-distance contacts per unit support arc

Let S be a finite planar set with at least three distinct positive
distances, the three largest being D>1>d. Call the diameter
endpoints A active and the remaining sites inactive. Assume

    D²<1+d²,

and that every P in A is visible at scale one: there is a disk
of radius at most one containing S with P on its boundary.
This includes diameter matchings by the
[pinned visibility theorem](../exposed-targets-pinned-distance-degree-1899/theorem.md).
Visibility witnesses need not be sites.

Let K be the intersection of the closed unit disks centered at A,
assumed to have interior. All inactive sites are in K. A selected
boundary site is an actual site of S on its boundary. Such a
site is a **single** if it has exactly one active unit neighbor,
and a **junction** if it has two. Let s,j count these respectively,
and let t count sites of S interior to K. Write a=|A|, and let c
count the positive-length circular arcs of the boundary.

**Arc theorem.** Between A and selected boundary sites there are
at most 2c≤2a unordered pairs of length d. More precisely these
pairs can be assigned to incident support arcs, with capacity
two per arc:

* A single charges its own arc. An arc with a single making two
  charges has no other single making a charge.
* A junction charges at most one pair to each incident arc, and
  a charged arc contains **no** selected single.

In particular singles alone contribute at most min(2c,s+c).
No regularity, equal arc lengths or bound on n=|S| is assumed.

**Rarity corollary.** Suppose the entire diameter graph consists
of at least three independent edges and isolated vertices.
Read A in cyclic order. For each active side BP let F,Q be
the diameter partners of B,P respectively; FQ is its opposite
side. Suppose

    |PF|=|QB|=1,         1/2 < |BP|/|FQ| < 2

for every side. Retain D²<1+d². Let e₃ be the number of d-pairs
within A. Then the total number of d-pairs is at most

    e₃ + 2a + j + t + a · 1_{t>0}.                          (1)

Thus the third distance is rare (occurs at most n times) when
s≥2a+e₃, or already s≥a+e₃ if t=0. In this criterion one may
use e₃≤a from the pinned visibility theorem. This gives two rare
distances since the diameter occurs a/2 times. It is a sufficient
condition, not a general assertion about matchings.

## The angular constraint

No active site belongs to K because of its diameter mate.
Each defining circle contributes at most one positive arc:
the other disks cut out short arcs of width <π, with connected
intersection if nonempty. Selected boundary sites have at most
two active unit neighbors. For clarity, suppose three such
neighbors lie on the unit circle about X. They lie in an arc
of width <π/2 since D<√2 (unwrap about one direction).
Take a diameter mate T of the middle neighbor. The direction opposite
XT must lie between the extreme rays, since the middle neighbor
is a farthest of the three from T and hence angularly nearest
that direction. All three make acute angles with that opposite
ray, so are farther than one from T. They must all be at the
diameter from T, impossible since three noncollinear points
have a unique circumcenter. In this argument T≠X since X
is inactive, so the competing circumcenters are distinct.

Consequently a selected boundary site is either on an open
arc or where exactly two circles meet transversely; in the
latter case both incident arcs have positive length. At a
selected site X choose any active unit neighbor P. By the
pinned visibility theorem there is at most one active d-contact
on each side of XP, none on its ray. Moreover, the d-contacts
must be **outside** the angular interval spanned by the unit
contacts. Indeed all rays to active unit and d-contacts make
acute angles with XP by D²<1+d², and the two unit rays
themselves have separation below π/2. A visible d-contact
strictly between them would, by the same theorem's ordered
statement starting at one unit ray, force the second contact
to be strictly shorter than d. Coincidence with either unit
ray is impossible by visibility. So at a junction there is
at most one d-contact on each exterior side of its unit rays.

## The arc charge

On an arc of support P write X=P+u(α), with u the usual unit
direction. For every other active vertex Q the function

    f_Q(α)=|X−Q|²=1+|Q−P|²−2u(α)·(Q−P)

is strictly convex there, including up to the endpoints. Indeed
f_Q''=2u(α)·(Q−P)≥|Q−P|²>0 by |X−Q|≤1. Hence
F=max_{Q≠P} f_Q is strictly convex on the same angular interval.
At a single that makes a d-pair, F=d², since any nonunit
distance there is at most d. Thus at most two single locations
on this arc can make such pairs. If a single makes two, the
two active contacts are on opposite sides of XP. Their
derivatives have opposite signs: for angular velocity X′
they are −2X′·(Q−X), and X′ is perpendicular to XP.
One function strictly increases to the right from the tie
and the other strictly increases to the left. Thus this site
is the unique minimizer of F and no other single on the arc
can contribute. This gives at most two charges by singles,
and at most one excess over the number of singles on the arc.

Now let J be a selected junction with unit contacts P,T and
a d-contact Q. One of the unit rays, say JP, lies between
JT and JQ. Charge JQ to the P arc. At J, moving along this
arc into its relative interior, f_T decreases with nonzero
derivative by transversality. The derivative of f_Q is strictly
positive by the same opposite-side sign rule. By strict
convexity f_Q>d² on the entire open arc. But there it is
strictly below one, so there can be no selected single on that
arc. By the angular constraint at most one d-contact charges
this end of the arc. Its two ends thus contribute at most two
in total and cannot compete with single charges. This proves
the arc theorem, including the case of unselected endpoints.

## Excluding inactive competitors at a single

We prove (1). The active sites are strictly convex by their
diameter disks. Disjoint diameters cross, hence in a matching
each diameter splits the other active vertices equally, so
the mate of each vertex is the opposite vertex in cyclic
order. For a side BP take the notation of the corollary. In
the cyclic quadrilateral B,P,F,Q the two diameters are equal,
as are the two cross legs. Reflection in the perpendicular
bisector of BP interchanges F,Q by their distances to B,P
and common side of the line. With x=|BP| and y=|FQ| write

    B=(−x/2,0),   P=(x/2,0),   F=(y/2,H),   Q=(−y/2,H),
    H²=1−(x−y)²/4.

The midpoint of BP projects to the centerline and every point
in K has height at least H−√(1−y²/4)>0, since it lies in both
unit disks at F,Q and 0<x<2y. Thus K is strictly inside the
active polygon. It has interior: for example, by the planar
enclosing-circle bound the active set fits strictly inside
a unit disk since D<√2. Equivalently take a smallest enclosing
circle, supported by an antipodal pair or three points not in
an open semicircle; in the latter case a central angle ≥120°
and ≤180° yields radius ≤D/√3.

Fix a single X, with active support T and its diameter mate U.
Let T₋,T₊ be the two active neighbors of T in polygon order.
Then UT₋=UT₊=1 by the cross-leg hypothesis. For every Y∈K,

    |X−Y| < max_{Q∈A, Q≠T}|X−Q|.                         (2)

This is immediate by strict convexity of squared distance if
Y lies in the convex hull of A without T, since Y cannot be
an active vertex. Otherwise Y lies in the cut-off cap of the
unit disk at U on the T side of the chord T₋T₊. The ray UT
lies between UT₋ and UT₊ by strict convex order, and each
extreme ray makes an angle <π/2 with UT since TT₋, TT₊≤1
and UT=D. Thus the outward circular arc of the cap is the
short arc between T₋ and T₊ facing T. Also UX makes an
acute angle with UT since XT=1<D and X≠U. The angular
separation from UX on the short arc never reaches π,
and is greatest only at one or both endpoints. Hence the
maximum distance from X over that arc is attained only at
its endpoints, and the same holds on its convex hull, the
cap. Neither endpoint can be Y. This proves (2). Since the
right side for X is at most d, no inactive d-pair meets
a single.

## Remaining counts

An interior site cannot have a d-neighbor in K either,
since all its active distances are at most d and K lies
strictly inside the active polygon. Thus all inactive
d-pairs join junctions, and are diameters among the j
junctions since all inactive distances are below one
(strict convexity using K inside the active polygon).
Their number is at most j by the planar diameter bound.

Interior sites make at most t+a active d-pairs when t>0.
Indeed all t lie in the intersection of disks of radius d
at A. If t=1 the assertion is immediate; otherwise the
intersection has interior by strict convexity at a midpoint.
Each defining circle contributes at most one connected arc
or point. The positive arcs cover the boundary; their cyclic
transitions number at most the number of positive arcs.
Each site thus has at most one ordinary contact plus one
extra per transition on it, and the isolated-circle contacts
add at most one per remaining circle over the whole count.
This gives t+a even with multiple equalities. Adding e₃
and the arc theorem proves (1).

## Sharpness of the arc count and nonvacuity

Take a regular octagon with its next-to-largest chord unit
and include the eight singles on rays opposite each active
vertex (radius 1−R where R=1/(2 cos(π/8))). Include one
junction as well. In the notation of the
[regular even proof](../regular-even-unit-polygon-third-rare-1892/theorem.md),
the single-to-adjacent lengths are M=d(0), strictly above
all subunit active and junction-to-active lengths and all
inactive pairs involving singles. Thus d=M, with two contacts
per single and 2a charges. Here D²=sec²(π/8) and d≥cos(π/8),
so D²<1+d². The second distance is rich by one, e₃=0 and
s=a, meeting the t=0 criterion exactly. For a t>0 example, include also the origin and a second,
adjacent junction. Their additional subunit lengths lie below
M by R<M and 2r cos(π/8)<M in that proof. The excess stays
one. Add eight or more further distinct singles: the unit
excess is unchanged, d cannot decrease and e₃ stays zero.
Thus s≥2a+e₃ is also nonvacuous with an interior site.

For background on large-distance counts see
[Vesztergombi, 1987](https://doi.org/10.1016/0012-365X(87)90027-6),
[Vesztergombi, 1996](https://doi.org/10.1016/0012-365X(95)00202-8)
and [Clemen, Dumitrescu and Liu](https://arxiv.org/abs/2505.04283).
This result concerns a constrained mixed contact count, not
a claim of priority or a general bound of n at the third rank.
