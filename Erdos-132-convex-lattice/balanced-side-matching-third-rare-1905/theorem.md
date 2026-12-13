# Third-distance rarity from a uniform local side condition on matching diameters

Let n distinct planar sites have diameter D and second-largest
distinct distance one. Suppose the whole diameter graph consists
of at least three independent edges and isolated vertices. Write
A for the a=2f diameter endpoints, in cyclic order T_i (indices
modulo a). The mate of T_i is U_i=T_(i+f), since disjoint
diameters must cross. Put

    h=√(D²−1),     p=h²,     x_i=|T_i T_(i+1)|.

**Theorem.** Suppose every pair of consecutive diameters is
fully cross-marked and the active side lengths satisfy

    |T_i U_(i+1)|=|T_(i+1) U_i|=1,     0<h≤1/10,
    6/7 ≤ x_i/h ≤ 7/6       for every i.                    (1)

If the unit distance occurs on more than n unordered pairs,
the third-largest distance exists and occurs on at most n.
Thus besides the diameter another length is rare.

The side test is local, with the same constants for all a.
There is no bound on the number of extra points, no assumption
of common midpoints, and no proximity test against a regular
polygon. The hypotheses allow nonregular examples of unbounded
size, detailed below. This is a restricted result for the
[Erdős–Pach question](https://www.erdosproblems.com/132).

## Disk geometry

Diameter endpoints are strictly convex by their mates' diameter
disks. For a side of length x=x_i, let y=x_(i+f), and use
coordinates on the two sides:

    T_i,T_(i+1) = (±x/2,0),      U_i,U_(i+1) = (∓y/2,H),
    H=√(1−(x−y)²/4),            xy=p.

Indeed reflection in the bisector of the first side exchanges
the two opposite endpoints by their distances to its ends;
the formulas follow by subtraction. Write K for the intersection
of all closed unit disks at A. By the
[support arc proof](../third-distance-support-arc-charge-1903/theorem.md),
K has interior and lies strictly inside the active polygon:
in these coordinates its height is at least

    b_i=H−√(1−y²/4)>0,

since x/y≤49/36<2. The enclosing-circle argument used there
only needs D<√2. Every inactive site (outside A) is in K,
and every mutual distance within K is strictly below one by
strict convexity, since each point of K is strictly inside the
active polygon and within one of its vertices individually.

Each center T_i contributes a positive boundary arc. Indeed
the unit step from T_i toward U_i lies in the open unit disks
at all other centers. To see this, write the point as
U_i+z(T_i−U_i), z=(D−1)/D; for every other center Q the
squared distance is at most

    (1−z)·1 + z D² − z(1−z)D² = 1−z+z²D² < 1,

since D(D−1)<1. This also proves that each active center
is visible at scale one in the sense of the
[pinned theorem](../exposed-targets-pinned-distance-degree-1899/theorem.md):
all inactive points are within one of the witness by convexity.

The arcs occur in active cyclic order. Indeed each is connected
by the short-arc disk cuts. Its outward normals strictly expose
its center in the negative direction among the centers, by
squaring the disk inequalities. These directions run in cyclic
order on the convex boundary. No three circles can meet in K:
their positive connected arcs would all have to terminate there
by transversality. Thus the transitions are exactly the junctions
J_i supported by T_i,T_(i+1). In the coordinates above J_i
has height √(1−x²/4) on the bisector, while J_(i+f) is at
height b_i. In particular, with M_i the first side midpoint
and n_i its inward unit normal,

    J_(i+f)=M_i+b_i n_i,     0<b_i/p=(2−(x/h)²)/
                        [4(H+√(1−y²/4))] < .16.             (2)

An active vertex has exactly two active unit neighbors:
U_(i−1), U_(i+1) contact T_i, and there are no more
by the diameter-source part of the pinned theorem at distance
one. Write j,s,t for the numbers of inactive sites which are
junctions, other boundary points (singles), and interior points
of K. Thus

    n=a+j+s+t,    # unit pairs = a+2j+s,     j>t             (3)

under the richness hypothesis. In particular there is a
selected junction. All references below to a pair at the
third length d mean actual sites, not auxiliary points.

## Local estimates

Use the scaled squared deficit

    B(X,Y)=(1−|X−Y|²)/p.

For a support T_i read angles relative to the ray to U_i.
The rays to the neighboring T vertices are on opposite sides.
For either neighbor T' at side distance hX (6/7≤X≤7/6),
its unsigned angle α satisfies

    cos α=hC,     C=(X+1/X)/(2D),     .995<C<1.012,
    sin α>.994,    .988<2XC−X²≤1.

The first identity uses |U_i T'|=1; the last bound follows
from 2XC−X²=1−(1−1/D)(1+X²). At a unit step Z from T_i
tilted by angle z≥0 toward T', one has

    B(Z,T')=2X(C cos z+sin α · sin z/h)−X².                 (4)

For a tilt away, reverse the plus sign on the sine term.

The junction with support T' is tilted **away** from T'
by

    δ=acos(hX/2)−α>0.

Indeed the radial unit step is strictly in the other disks,
and this is its angular travel to the endpoint of the
T'-disk cut on that side. More explicitly the unit circle
directions allowed by T' lie within acos(hX/2) of its ray;
the other endpoint lies outside the directions allowed
by the opposite neighbor (each α>π/3). The exact bounds are

    sin δ/h=C√(1−pX²/4)−(X/2)sin α ∈ (.409,.587),
    cos δ>.998.

Here √(1−pX²/4)>.998, and 0<δ<π/2. At the same junction,
(4) for the *other* neighbor now gives

    1.67 < B(J_i,T_(i−1)), B(J_i,T_(i+2)) < 2.37.           (5)

In this notation apply the two support frames separately:
T_i for the first and T_(i+1) for the second. The side ratios
in (4) need not equal the one defining δ. For the lower bound
use .988−2(7/6)(1.012)(.002)+2(6/7)(.994)(.409)>1.67;
the upper follows from 1+2(7/6)(.587)<2.37.

For a single on the T_i arc the signed tilt is between its
two junction tilts, so has cosine >.998. One neighbor is on
the side away from the tilt, hence gives B≤1. The other
gives B>.98 by (4), allowing either choice for zero tilt.

We also need the next active chord:

    B(U_i,T_(i±2))>2.4.                                    (6)

For the plus sign take support frame T_(i+1), in which U_i
is at unit distance and is tilted toward T_(i+2) by strict
cyclic order. If η is this tilt and
|U_i U_(i+1)|=hY, then

    cos η=1−p(Y²−p/(D+1)²)/(2D)>.992,
    (sin η/h)²=(Y²−p/(D+1)²)(1+cos η)/(2D)>.85².

Using (4) gives a lower bound
.988−2(7/6)(1.012)(.008)+2(6/7)(.994)(.85)>2.4.
The minus sign is the reversed order.

## Only flanking contacts can matter

By (3),(5) the third length exists and

    Δ=(1−d²)/p ∈ (0,2.37),     d>.98,     D²<1+d².         (7)

In particular the support arc theorem applies. We detail the
ordering argument since it avoids any estimate accumulating
around a large polygon.

For a single supported by T_i, an active contact at d must
be T_(i−1) or T_(i+1). Its ray makes an acute angle with
the unit ray since D²<1+d². A strictly intervening active
ray would come from a visible center at distance below one,
forcing every later site on that side in the acute sector
to be strictly closer by the pinned theorem. This would
require the intervening distance to be strictly between d
and one. Angular order about the single is the polygon
order since K is strictly inside the polygon. For J_i
the same reasoning, starting from the unit support on
the appropriate side, leaves only the two flanks in (5):
the supports are consecutive and the d-ray lies outside
their short angular interval by the support arc argument.

Within A, take source U_i with diameter target T_i. Rays to
the remaining vertices are in strict polygon order inside
its inward angle. Every ray to a vertex at d is acute to
the diameter ray, by the diameter bound. The first vertex
on either side has length one to U_i, and the next one has
length below d by (6),(7). Any later ray at d would
contradict the pinned theorem at scale D applied to that
next vertex. Hence there is **no** active pair at d.

For an interior site Z, every active distance is at most d.
There are at most two contacts at d. Suppose three were on
the circle of radius d centered at Z. They occupy an arc
of angular width at most β=2 asin(D/(2d))<π/2. If P is
the middle one, the direction opposite the ray from Z
to its mate U lies between the two outer rays: P has to
be angularly nearest that opposite direction. In particular
U cannot itself be either outer contact. At least one outer
contact Q is within β/2 of the opposite direction. Since
|ZU|≥D−d, we obtain

    |UQ|² ≥ D²−2d(D−d)(1−cos(β/2)) > 1,

using cos(β/2)>.85 and D−d=(1+Δ)p/(D+d)<1.71p.
This contradicts the matching since U is paired with P.

## Junction pairs and the charge for a lost flank

By the cap argument of the support arc theorem, within K a
pair of actual sites at d must consist of junctions. For a
selected J_i and a distinct selected J_(l+f), (2) gives

    B(J_i,J_(l+f))
      = [B(J_i,T_l)+B(J_i,T_(l+1))]/2 + C_il,
    C_il = x_l²/(4p) + [2b_l (J_i−M_l)·n_l − b_l²]/p.

We have

    .18 < C_il < .67,

since 0<(J_i−M_l)·n_l≤1 (use K inside A and the side
endpoint disks), and apply (1),(2). This calculation has
three immediate consequences.

* If the side at l contains neither support of J_i, the two
  endpoint deficits are each at least Δ. The pair cannot
  have length d.
* If l=i, the two junctions are opposite. Their deficit is
  less than .67.
* If l=i−1 or i+1, exactly one endpoint is a support and
  the other is one flank Q of J_i. The pair deficit is
  B(J_i,Q)/2+C_il, strictly **above one** and strictly
  **below B(J_i,Q)** by (5). Thus if this pair occurs at d,
  its corresponding flank does not. The two possible
  neighboring indices consume different flanks.

In particular these are purely local comparisons. No uniform
ordering of two unrelated adjacent-junction deficits is assumed.

## Final counts

If an opposite pair of junctions is selected, then Δ<.67.
No mixed junction contact contributes by (5). A single
cannot contribute twice, since its two possible flanks
include one of deficit >.98. Only opposite junction pairs
can contribute within K. The total count is at most
j/2+s+2t≤n by (3).

Otherwise j≤a/2. If s>0 then Δ≤1 by the single comparison.
Thus junctions give neither mixed pairs nor junction pairs.
Singles contribute at most s+a by the support arc theorem.
The total is at most s+a+2t≤n by (3).

Finally suppose there are no singles or opposite junctions.
Let F count d-pairs of two junctions and G d-pairs from
junctions to A. Each junction has just two possible flanks
for G, and each incident pair counted by F consumes one
different flank at that end. Hence

    2F+G ≤ 2j,        μ(d) ≤ F+G+2t ≤ 2(j+t) < n,

since t<j≤a/2 and n=a+j+t. This completes the proof.

## Scope and diagnostics

For every even a≥64 the regular polygon with next chord
unit has h=tan(π/a)<.1 and all x_i/h=1. The
[matching deformations](../fixed-size-second-excess-diameter-1897/theorem.md)
preserve the diameter and cross-leg pattern, with common
diameter allowed to vary. By continuity the strict margins
persist for sufficiently small nonzero deformations at each
such a. Selecting all junctions gives a rich unit distance.
Thus nonregular families exist at unbounded sizes.

Run `python3 -B verify.py` and compare with `replay.txt` for
exact rational checks of the numerical margins and a finite
check of the slot count. The proof is analytic and does not
extrapolate from those checks.
