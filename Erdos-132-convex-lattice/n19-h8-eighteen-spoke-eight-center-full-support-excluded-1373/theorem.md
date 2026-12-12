# A single missing junction is impossible in the eight-hull matching

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting for Erdős–Pach #132, suppose all eight
strict hull vertices H are diameter-active and exactly eighteen
spokes (second-length pairs) join H to the other eleven sites I.
If every I-site has a spoke, **one hull vertex must have no
spoke**. This does not rule out that seven-center case or the
case of an unsupported I-site.

Normalize the second length to 1. Write D for the diameter, m
for the minimum, p=D²−1. By the [fully supported reduction](../n19-h8-eighteen-spoke-supported-matching-1362/theorem.md),
the diameters form a perfect matching. In particular partners
are opposite in hull order, so consecutive vertices have
consecutive partners. Assume all eight centers have spokes.
The intersection K of their closed unit disks has eight positive
short arcs in cyclic center order. Seven junctions are occupied;
the remaining four I-sites are singles in open arcs. Write E
for the sole missing junction, between centers O,C, and A,B
for the diameter partners of O,C respectively. Let X be the
last actual contact on O's arc before E, and Y the first on
C's arc after E, in that sense of traversal. Both exist since
the other endpoints are occupied. The eleven I-sites are
strictly convex, in boundary order; m<π/11<2/7. All distances
to I are at most 1; those in I and all hull sides are below 1.

## Minimum pairs across the gap

Call a minimum pair between H and I *ordinary* if its I-site
is on the closed unit arc of the hull site's partner. We first
prove two facts:

1. The only possible nonordinary mixed minima are AY and BX.
   At most one of these is a minimum.
2. If either is a minimum, then XY>m.

For the first statement use the normal argument of
[1357](../n19-h8-eight-active-nineteen-spokes-excluded-1357/theorem.md).
In detail, if U in H has partner P and minimum neighbor V in I
with PV<1, the segment UV enters K at a point Z strictly
between U and V on the open arc of P. All other disks contain
U and V and hence contain Z strictly. Any supporting center
of V differs from U,P and is at most one from P, so outward
unit normals at V,Z differ by at most 1+VZ<sqrt(2). The
short-side boundary chain of the normal argument contains
at least one junction since V is not on P's arc. Every point
strictly along that chain is closer to V than VZ: the two
supporting tangents bound the sum of base angles at V,Z by
less than 90 degrees. Thus no actual I-site lies strictly
along it. The only possible intervening junction is E,
and V must be the nearest contact along the arc on the
other side. This gives AY or BX; in the first case YE<m,
in the second XE<m.

Put h=OC, γ=asin(h/2)<30 degrees and use
```
        O=(−h/2,0),  C=(h/2,0),  E=(0,cos γ).
```
The sites lie on or above the hull side OC. The sign of E
is forced: if E were below OC, all centers would be in
the cap of its unit disk above OC, of diameter h<1. Indeed
the cap is the convex hull of a minor arc with chord OC.
We have x_A>0>x_B and x_X>0>x_Y from the opposite disk
inequalities (equality for X or Y would give E).

Suppose both AY and BX are minima. We show that, relative
to E, all four points satisfy
```
                        |y−cos γ| < |x|.                    (1)
```
For X the angle from OE to OX is less than 2 asin(m/2)
since EX<m. Therefore the slope of EX has absolute value
at most tan(γ+asin(m/2))<1. The same holds for Y. For A
the ray OA is to the right of OE, while OY is to the left:
Indeed CY=1, and Y moves left and down along C's circle from
E by angle less than 2 asin(m/2); the chord EY has slope
of absolute value below 1. As OE is steeper than this
chord, Y is strictly to the left of OE. Also OA is right
of OE because A lies in the C disk and AO>1: if its
angle to the upward vertical were at most γ, the squared
distance AC²=D²+h²−2Dh sin(angle) would exceed 1.
Hence the angle α between OA and OE is bounded by angle
AOY, at most asin(m/D) since AY=m<D. In particular
γ+α/2<45 degrees. The radial point A' on OA at unit
distance from O has x-coordinate between 0 and x_A and
height at most y_A. The chord EA' thus gives
y_A−cos γ>−x_A. The tangent bound in the C disk gives
y_A−cos γ≤x_A tan γ<x_A. This proves (1) at A, and
similarly at B. It follows that (A−B)·(X−Y)>0. But
```
       AY²+BX²−AX²−BY² = 2(A−B)·(X−Y),
```
impossible if AY=BX=m.

For the second fact assume AY=XY=m. Write r=OY<1; then
r≥1−m since OX=1. At Y the directions to both A and X
are within angle δ=acos(m/2) of YC since CA,CX≤1, but
at least angle
```
         λ(r)=acos((r²+m²−1)/(2rm))
```
from YO since OA,OX≥1. The angle between YO and YC is
strictly below acos(r/2) by OC<1=CY. We have λ(1)=δ and
```
             λ(r)−δ ≥ acos(r/2)−60 degrees.
```
Indeed the magnitude of the derivative of λ in radians
is at least (1+(1−m²)/r²)/(2m)>1, while that of acos(r/2)
is below one; use continuity at r=1−m. The two allowed
directions are therefore confined to an interval of width
strictly below 60 degrees: the cone around YC of half-angle
δ can protrude on only one side of the excluded YO cone
since λ≥δ, and the protrusion is at most the axis separation
plus δ−λ. This gives AX<m, impossible. Reflection treats BX.

## Counting

A minimum within H must join consecutive vertices by the
[normal test of 1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md)
using radius-D disks at their partners. If the partners
share an occupied junction, the bisector proof of 1357
excludes this minimum (its angle at the junction would
exceed 60 degrees). Thus the only possible hull minimum
is AB. Without mixed minima there are at most sixteen
minimum pairs in I by three neighbors per site in strict
convex position. Hence there are mixed minima and D≤1+m.
The normal test with supporting unit disks now confines
all inner minima to the eleven consecutive slots since
D+m<sqrt(3).

There are at most two ordinary minima per hull vertex,
by circle intersection. If there are two, they are
consecutive on the partner's closed short arc: they lie
symmetrically about its ray to the vertex and the open
intervening arc is closer than m. Such slots are distinct
for different partners and none is XY, which straddles E.
The equilateral exception when one such slot has length m
is impossible. Indeed by the local equilateral calculation
of 1357, in that case D=cos η+sqrt(3) sin η for η=asin(m/2),
and **every ordinary** mixed minimum is to a single, since a
junction would give a hull distance above 1 to a nonpartner.
This uses only the other support being a consecutive hull
neighbor, of distance below one from the partner. Each
single can serve only the partner of its own center in
an ordinary minimum. Even allowing one nonordinary pair
and AB gives at most 11+4+1+1<20.

Thus an ordinary second minimum costs a distinct slot, and
a nonordinary minimum costs the separate slot XY. Counting
at most eleven slots and one net mixed minimum per hull
vertex gives at most nineteen pairs apart from AB. We need
twenty, so AB=m and equality holds throughout this count:
every hull vertex has at least one ordinary minimum, and
there can be no further slot losses.

## The six intact arcs

Since the hull side OC cannot be a minimum, h>m. Ptolemy
for the crossing diameters AO,BC gives
```
             p=D²−1 ≤ mh+AC·BO−1 ≤ mh < m.
```
For a mixed ordinary pair U,V with partner P of U the
angle t=angle UPV therefore satisfies
```
    cos t=(D²+1−m²)/(2D),              t>asin(m/2).
```
To see the strict comparison, D²<1+m is below
(cos η+sqrt(3) sin η)² for η=asin(m/2), and the expression
for cos t increases in D≥1, reaching cos η at that
equilateral value.

For any center P other than O,C, the point on PU one unit
from P is strictly on the open P arc: each other disk
except U's contains both endpoints, hence the intervening
point strictly, and its distance to U is D−1<1.
Both ends of this arc are occupied. No actual contact
can be angularly closer than t to PU. Thus the two
consecutive contacts bracketing that ray span an angle
at least 2t, losing a slot. That slot cannot be XY, and
is not contained in any other center's arc. Equality in
the count requires that U have **both** ordinary minima
on this arc, precisely at the two bracketing contacts.

## The hull side opposite the missing junction

Apply this conclusion at centers A and B. In particular
O has two mixed neighbors symmetric about OA. Their two
rays at O make the same angle θ with OA, with
```
      cos θ = (p+m²)/(2Dm) > 0.
```
The hull edge OC cannot be strictly inside their wedge,
because both neighbors lie in the same closed half-plane
above OC. Yet
```
 cos(angle COA) ≥ (p+h²)/(2Dh) ≥ (p+m²)/(2Dm) = cos θ,
```
where the second comparison is (h−m)(mh−p)≥0. Thus
both inequalities are equalities: AC=1, p=mh and one
of O's mixed neighbors lies on OC, distance m from O.
Likewise BO=1 and C has such a neighbor toward O.

Temporarily use O=(0,0), C=(h,0), so that
```
        A=((h+m)/2,l),   B=((h−m)/2,l),
        l=sqrt(1−(h−m)²/4).
```
The neighbor (m,0) of O must lie in B's unit disk,
which intersects OC in the interval [0,h−m]. Hence
h≥2m. The junction of A and B is occupied; its height is
l−sqrt(1−m²/4), since the other sign would exceed one
in height and violate the O disk. It cannot be below
the hull edge. Thus h≤2m, proving h=2m.

Finally any contact on C's arc has x<m by the O disk
and the missing junction. In fact it has x<m/2: for
m/2≤x≤m its height would lie between sqrt(1−9m²/4)
and l=sqrt(1−m²/4), differing from B's height by at
most 2m² (rationalize). Together with horizontal
distance at most m/2 this would give distance below m
from B. By symmetry contacts on O's arc have x>3m/2.
In particular XY>m. But AY cannot be a minimum because
Y is strictly closer to B than to A, and similarly BX
cannot be a minimum. So the lost slot XY is not paid
for by a nonordinary pair, contrary to equality. This
proves the theorem.

