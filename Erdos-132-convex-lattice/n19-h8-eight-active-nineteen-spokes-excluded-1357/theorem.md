# Eight active hull sites: full occupancy with a diameter matching is impossible

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting, suppose the eight strict hull vertices
are all diameter-active. At most eighteen spokes join them
to the eleven remaining sites at the second distance.
In particular at least two pairs inside the hull vertex set
have the second distance. This does not exclude fewer spokes
or settle the eight-hull case.

The [nineteen-spoke reduction](../n19-h8-eight-active-nineteen-spoke-matching-1355/theorem.md)
leaves only a diameter matching at nineteen spokes. Use its
notation: second length 1, diameter D>1, minimum m<2/7,
eight hull vertices H and eleven other sites I. Every
distance except D has at least twenty pairs. The unit disks
centered on H intersect in a convex body K with eight
positive short arcs in the cyclic order of H. All eight
junctions and three further singles on open arcs are exactly
I. These are strict vertices of their own convex hull.
All distances from I are at most 1. Hull sides are below 1.
In the matching, disjoint diameters cross, so every diameter
joins opposite vertices of H and consecutive vertices have
consecutive partners. We use **no** small-cone hypothesis.

## No minimum within H

A minimum pair A,B in H would have to be consecutive, by
the [normal test](../n19-h9-at-least-two-second-pairs-1325/theorem.md)
with radius-D disks at their partners O,P: the outward unit
normals differ by at most 1+m/D<sqrt(3). Let T be the occupied
junction supported at O,P. Write the directions TO,TP as
−t,+t from their internal bisector, with 0<t<30 degrees
since OP<1.

As AO=D>AP, the direction TA is on P's side of the
bisector line, at angle α in (0,180 degrees). Since AP<=1
and TP=1, its angle with TP is less than 90 degrees,
so α<90 degrees+t. But AO>1 and TA<=1 imply angle
ATO>60 degrees by the cosine rule. Hence α>60 degrees−t.
Symmetrically TB is at angle −β, where β has the same
bounds. Thus 60 degrees<α+β<240 degrees. The smaller
angle ATB exceeds 60 degrees, impossible for a minimum
side AB.

## Mixed minima must use the partner's own arc

Suppose A in H has AX=m with X in I. Let O be its diameter
partner. We claim OX=1.

If OX<1, the segment AX enters the closed unit disk at O
at a point Z strictly between A and X. Every other unit
disk contains A and X by the matching, hence Z is strictly
inside each of them. Thus Z is on the open arc of O.
Choose any support C of X; C differs from A,O by m<1
and the supposition OX<1. Then CO<=1 by the matching.
The outward unit normals at X,Z from C,O differ by at
most CO+XZ<1+m<sqrt(2).

Here is the needed strict version of the normal argument.
Place XZ horizontally with X on the left. At X the normal
points strictly leftward and at Z strictly rightward
because both supporting disks contain both points. The
angle between the normals is less than 90 degrees; hence
their vertical components have the same nonzero sign,
which we take positive. Their deviations from the upward
vertical have sum less than 90 degrees. The boundary arc
of K above the chord XZ contains a junction E strictly
between X and Z: X is not on the closed arc of O, while
Z is in its open part. The boundary is strictly convex
as an intersection of finitely many strictly convex disks,
so E is strictly above the chord. The two supporting
tangents at X,Z bound the two base angles of XEZ by the
respective deviations just described. Thus angle XEZ
exceeds 90 degrees. In particular XE<XZ<m. But E is an
occupied junction, hence a different actual site in I,
a contradiction.

## A second mixed minimum spends an inner slot

With no mixed minima, strict convexity bounds the number
of minimum neighbors within I by three at every vertex, giving at most
sixteen pairs. Otherwise D<=1+m, and the normal test of
1325 at each inner minimum uses supporting unit disks
whose normals differ by at most D+m<=1+2m<sqrt(3).
So every inner minimum is one of eleven consecutive slots.

Each A in H has at most two mixed minimum neighbors:
they must be on the unit circle of its partner O, as
just proved, as well as the radius-m circle about A.
If there are two, X,Y, then they are consecutive on the
closed short arc of O. Indeed the two directions from O
are symmetric about OA and make acute angles with OA
by m<1. Every point strictly between them on the short
arc is closer to A than m. Thus the slot XY cannot
contain any intervening site. These slots are distinct
for different A: the partners are distinct and two
distinct closed arcs cannot share two contacts (the
two unit intersections are farther apart than 1 when
the centers are at distance at most D<=1+m<sqrt(3)).

If every such slot is longer than m, subtract one potential
inner minimum for every second mixed minimum. The resulting
total is at most 11+8=19, impossible. This includes the
case with no second mixed minimum.

## The equilateral exception makes every mixed neighbor a single

It remains that AX=AY=XY=m for at least one such pair.
Write δ=asin(m/2). The perpendicular bisector of XY
contains A and O. Their offsets from the midpoint are
sqrt(3)m/2 and cos δ; the difference is below 1, so
```
             D=cos δ+sqrt(3) sin δ.
```
This value is global. For **any** mixed minimum A'X'
with diameter partner O', the sides O'A'=D, O'X'=1,
A'X'=m force angle A'O'X'=δ by congruence with AOX
at O.

If X' is a junction, write C for its other center and
h=O'C<1 since the centers are consecutive. In coordinates
O'=0, X'=(1,0), take A'=D(cos δ,sin δ) by reflection.
The two unit conditions give
C=(h²/2,±h sqrt(1−h²/4)). As C differs from A' and
is not its diameter partner, A'C<=1, but
```
 A'C² >= D² + (1−D cos δ) h² − 2D sin δ h sqrt(1−h²/4)
       > D² + 1−D cos δ − sqrt(3)D sin δ = 1.
```
Indeed D cos δ>1 since 0<δ<60 degrees, and
h sqrt(1−h²/4) is strictly increasing on [0,1].
This contradiction proves every mixed minimum neighbor
is a single contact. Each of the three singles can
serve at most one hull vertex, the unique diameter partner
of its center. There are at most 11+3 minimum pairs,
again impossible.

This rules out the final nineteen-spoke case. The proof
uses no restriction on which hull pairs are at length 1.
