# Eighteen fully supported spokes force a matching at eight active hull sites

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132. Let H be the eight strict
hull vertices, all incident with a diameter pair, and I the
eleven other sites. Suppose exactly eighteen spokes (pairs at
the second-largest length from H to I) occur and every I-site
has a spoke. Then the diameters form a matching.

This does not exclude that matching, the eighteen-spoke case
with one unsupported site, or smaller spoke counts.

## Setup and an occupied flank

Normalize the second length to 1 and write D>1 for the diameter,
m for the minimum and p=D²−1. Every length other than D must
occur at least twenty times. Use the contact and fan facts of the
[nineteen-spoke reduction](../n19-h8-eight-active-nineteen-spoke-matching-1355/theorem.md),
now with eighteen spokes. An I-site has one or two unit contacts
in H, so seven are doubles and four are singles. The centers C
having contacts supply positive short arcs on the boundary of
the intersection K of their unit disks, in cyclic center order;
the doubles occupy seven junctions. Either

* |C|=8, with one unoccupied junction, or
* |C|=7, with all junctions occupied and one **sterile** hull
  vertex T outside C.

In both cases I is strictly convex in its own right, in boundary
order. All distances to I are at most 1, and those in I below 1.
The perimeter bound gives m<π/11<2/7.

Write N(i) for the diameter partners of i. All eight hull
vertices are active. Disjoint diameters cross. Each vertex has
at most two partners in C, since a middle diameter neighbor
in the fan has no spoke. At degree three, necessarily T is
the middle neighbor, with the two outside neighbors in C.
There is no larger degree. The neighbors in C of any one
vertex P with two such neighbors A,F are consecutive in C:
a hull site strictly between them on the chain avoiding P
could join only P at D, since its diameter must meet or cross
both PA and PF. Consequently that site, if present, can
only be T, with N(T)={P}. In particular at most one vertex
can have degree three. No hull side is a diameter, as then
every diameter would touch its ends, which can account for
at most six vertices. There is no diameter triangle since
each vertex could have at most one further partner and no
disjoint edge could cross all three sides. A four-cycle is
impossible by crossing.

Suppose henceforth the diameters are not a matching. At least
one pair of neighbors in C of the same vertex shares an
occupied junction. For |C|=8 there are at least two degree-two
vertices by parity; different ones have different flank pairs
by absence of four-cycles. For |C|=7, if every vertex had at
most one neighbor in C, then T could have just one neighbor
and the other six centers besides that neighbor would have
to be paired: the seven centers require at least three edges
among themselves, and at most three are possible. Since a matching on seven centers uses at most three edges, the
neighbor of T must be the unpaired center.

At every such flank the separation h=AF is below 1. It cannot
be D by the triangle exclusion. If AF is a genuine hull side
of length 1, every disjoint diameter would force both diagonals
to be diameters by strict diagonal sums. This would put all
eight sites in {A,F} union N(A) union N(F), impossible since
the two degrees are at most three with a common neighbor.
If T is between them with only partner P, the same argument
applies to disjoint diameters avoiding T. Every center other
than P has a partner in C, and P is already a partner of A,F.
The seven centers would be covered by A,F and their center
neighbors, at most six sites.

## Consequences for minimum pairs

For any occupied flank A,F of P and junction X, the two
unit disks at A,F have X as their unique point nearest P.
Indeed on the perpendicular bisector of AF the offsets from
the midpoint toward P are sqrt(D²−h²/4) and sqrt(1−h²/4)
for P and X respectively (the opposite choice gives PX>1).
The latter offset is the maximum possible projection in the
intersection, uniquely there. Hence
```
  m <= PX=w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4) < w(1),
  p>m²+sqrt(3)m,      mD<p.
```
The function w is strictly increasing. If P has a mixed
minimum (neighbor in I at m), it must therefore be this
junction and m=w(h).

We spell out the transfer used from the
[endpoint proof](../n19-h9-two-second-pair-endpoint-reduction-1329/theorem.md)
and its [sterile-center version](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md).
Only the strict displayed gap, m<2/7, the distance bounds
to I and the local diameter facts above are needed.

* Each hull vertex i has at most one mixed minimum Y. For
  each v in N(i), vY<=1 puts iY strictly within 30 degrees
  of iv. At Y the angle iYv is greater than 150 degrees
  (allow also 180) by
  `cos(angle iYv)<−sqrt(3)/2`.
  In particular two hull sites with a common diameter
  partner cannot have the same mixed minimum Y: the two
  directions at Y would be separated by less than 60 degrees.
* Any supporting center S of Y must be in N(i) or be a
  diameter partner of every v in N(i). Indeed if iS,vS<=1
  and S differs from i,v, the unit-circle projection of Y
  from v turns away from vi by angle with sine less than
  m/(2D). The disk margin argument of 1329 puts that
  projection strictly inside the unit disk about S:
  its angular margin at vi is at least M(1,D), with
  sin M(1,D)>m/(2D). Thus SY<1. Of course S cannot be i.
  If i has two or more diameter partners the second
  possibility outside N(i) is excluded by the four-cycle
  obstruction.
* Every minimum within H joins consecutive vertices with
  identical singleton diameter neighborhoods. The normal
  test uses chosen diameter partners, with normal difference
  at most 1+m/D<sqrt(3); the exclusive-partner argument
  uses 2 sqrt(D²−1/4)−m>D and 2D²−mD−D>1 and excludes a
  triangle. Two common partners are impossible.

Write k for the number of minimum hull pairs. We have k<=2.
A two-leaf group with common partner uses at least three
vertices and contributes at most one pair. Such groups at
different partners are disjoint including the partners. A
three-leaf group uses four and contributes at most two by
consecutiveness; the remaining four cannot contain another
three-vertex component and leave a single active vertex,
and no other degree-three vertex is available.

Without mixed minima there are at most sixteen minima in I
by the maximum of three per vertex in strict convex position.
Otherwise D<=1+m and the normal test of
[1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md)
bounds inner minima by the eleven consecutive sides, since
supporting unit normals differ by at most D+m<sqrt(3).
Thus k>=1 and there must be at least 9−k mixed minima.
At equality all eleven inner sides have length m.

## Eight centers

Here the diameter graph is a union of paths with no isolates.
Indeed a cycle would be odd and admit no disjoint edge, as in
1355. A degree-one vertex can have a mixed minimum only to
a single: its possible supports are its partner and that
partner's other neighbor, which cannot share a junction since
they form a diameter, not a hull side. In an isolated three-
vertex path whose ends form a minimum pair, each such single
must be supported by the middle vertex, since the other end
is within 2m<1. The two ends cannot share a single.

For k=2 we have two such paths and a single edge. Each of
these six path endpoints with a mixed minimum consumes its
own single: the endpoints of the separate edge must use
opposite supports. Thus at most four endpoints and two
middle vertices have mixed minima, fewer than seven.

For k=1 all eight must have mixed minima. The distinguished
three-vertex path uses two singles at its middle vertex.
The remaining five sites cannot split as an edge and a
three-vertex path (their ends would need four more singles).
Name the remaining diameter path A,B,C₀,E,F in order.

The two endpoints cannot share a single. Their only common
possible support is C₀. But A and F are the two hull neighbors
of C₀ by diameter consecutiveness. The interior angle AC₀F
contains the ray C₀B and exceeds 60 degrees by AB=C₀B=D
and AC₀<=1. If A,F were both at m from a common site Y
with C₀Y=1, the angle would be at most 2 asin(m)<60 degrees,
impossible. Thus all four singles are allocated.

The middle vertex of the distinguished path must have a mixed
minimum to the junction of its two ends: none of the allocated
singles has a permissible support for that vertex. Hence
m=w(m). Likewise C₀ must use the junction of B,E: it cannot
share with either path endpoint by their common diameter
partner, and the singles in the other component have wrong
support. This gives m=w(BE), impossible since BE>m and w is
strictly increasing.

## Seven centers: a single must be on a partner's arc

Here every arc has both endpoints occupied. We strengthen
the support restriction: if iY=m and Y is a single on the
arc of S, then S belongs to N(i).

Otherwise for v in N(i) one has Sv=D. Let
β=2 asin(m/2). On the unit circle about S the unit disk
about v cuts out the angle interval of radius acos(D/2)
about Sv. The closed arc of S is contained in it (if v=T
is sterile, its two occupied endpoints are still in the
interval, and the short arc between them is contained).
As Y lies between its endpoints, each at distance at least
m from Y, its angle from Sv is at most acos(D/2)−β.
Consequently
```
 vY² <= 1 + D²m²/2 − 2D m sqrt(1−D²/4) sqrt(1−m²/4)
      < (D−m)².
```
For the strict inequality the radical product exceeds 7/10
by D<=1+m<9/7 and m<2/7. Thus the subtraction from
(D−m)² leaves at least
`p+(1−D²/2)m²−(3/5)Dm>0`.
This contradicts vi=D.

Any mixed minimum to a double must be to an occupied
diameter flank of its hull vertex. For degree at least two
this follows from the support restriction. For degree one
with partner v the only other possible supports are in N(v).
A double using v and a partner of v is impossible: their
diameter would be a side in C. In fact no diameter is a C-side,
since all disjoint diameter edges avoiding T would force a
crossing, impossible for two C-side endpoints. So all diameters
in C would touch those two ends, accounting for at most four
centers by the center degree bound; the others could not all
join T. If instead the two supports both belong to N(v), their
junction is within w(1)<1/2 of v (use D<9/7), impossible at
distance m from a diameter partner of v.

Thus singles give at most four mixed minima, since a shared
single would imply a common diameter partner. If a minimum
hull pair belongs to C it is an occupied flank, giving
m<=w(m). Every mixed double then needs a flank of length m
by monotonicity. There are at most k such flanks with unique
pivots. This gives at most 4+k<9−k mixed minima. Therefore
**every minimum hull pair involves T**.

## A three-neighbor pivot

Take a minimum pair A,T and their unique common partner P.
For k=1, P cannot have just these two partners. Otherwise the
three form a component; no degree-three vertex is possible
since it would need T as a middle neighbor. The remaining
five form a path, since a cycle cannot have a disjoint edge.
All eight mixed minima would be required. The four path
endpoints need distinct singles, and P needs another since
only A of its partners is a center. This is impossible.

We are left, for either k, with P having neighbors A,T,F in
that fan order. Thus A,F are consecutive in C, with occupied
junction and h=AF>m. For k=1, P and both A,T have mixed
minima, and all eleven inner sides are minimum. For k=2,
F also has P as sole partner, with TF=m. The remaining four
vertices are two edges or a four-vertex path. Since at least
seven mixed minima are required and only four may be singles,
there must be at least three mixed doubles. Thus the path
is necessary and all three vertices of degree at least two,
including P, must use mixed doubles. Exactly seven mixed minima
occur, so again every inner side is minimum. At least two of
A,T,F have mixed singles, both on P's arc. In all cases
```
            m=w(h)>w(m).
```

If two of those mixed singles serve ends at distance m
(including the required pair A,T for k=1), put
α=2 asin(m/(2D)). The two rays at P to these ends are
separated by α. Each ray to the corresponding single differs
from it by less than α/2 by the sine rule in the mixed
triangle, using the angle greater than 150 degrees at the
single and the acute or zero angle at P. Hence the singles
are separated by less than 2α<2β. They must be consecutive
on P's short arc, all occupied steps there having angle β.
Their distance is m. Together the two ends and two singles
make a rhombus: the four equal sides form a simple quadrilateral
since minimum edges cannot cross. In particular the two parallel
length-m chords of the concentric circles about P have corresponding
ends at distance m. Their midpoint offsets are sqrt(D²−m²/4)
and sqrt(1−m²/4), necessarily on the same side of P.
Thus m=w(m), impossible.

Only k=2 with A,F taking singles but T not doing so remains.
The two endpoints of the four-vertex path consume the other
two singles, away from P. Thus the two singles on P's arc
are consecutive, separated by angle β. On the other hand the
rays PA,PF are separated by 2α with PT between, so
h=2D sin α. Each ray to its mixed single deviates by
```
 δ = asin(h/2)−asin(h/(2D)) = asin(D sin α)−α.
```
Indeed at the junction of A,F the two right triangles to the
midpoint of AF give this angle at A between the rays to P
and to the junction. The triangle with P,A and the mixed
single has the same side lengths with P,A interchanged,
as P is at m from the junction. The two singles are therefore
separated by at least
```
 2α−2δ = 4α−2 asin(D sin α)
       >= 4m/D−2 asin(m)
       > m(28/9−14/sqrt(45)) > 7m/sqrt(48) >= β.
```
Here D sin α=m cos(α/2), and asin(x)<=x/sqrt(1−x²).
The strict numerical comparison follows for example from
14/sqrt(45)<2.09 and 7/sqrt(48)<1.011.
This last contradiction proves the theorem.
