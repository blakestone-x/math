# One unsupported site at seventeen spokes rules out nine centers

**Theorem.** Consider a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices and three hull pairs at
the second-largest distance. If one off-hull site has no spoke, then
exactly eight hull centers have spokes. In particular the
`(c,t,j)=(9,1,8)` case of the
[seventeen-spoke theorem](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md)
is impossible. This does not exclude eight centers or all seventeen-spoke
cases.

Normalize the second distance to one, write D for the diameter, m for
the minimum, H for the strict hull vertices. A spoke is a unit distance
joining H to another site. Each off-hull site has at most two spokes.
In particular seventeen spokes imply `17 ≤ 2(10−t)`, hence **t ≤ 1**;
equivalently the occupied junctions are distinct supported sites, so
`j ≤ 10−t`. With t=1 we have eight occupied junctions and one singly
supported site. Since j≤c, it remains to exclude c=9.

## Setup and an angular bound

Assume c=9. Let Y consist of the eight junction sites and the single
site S on an open arc; Z is the unsupported site. The nine points Y
are strictly convex, in cyclic order on the boundary of the unit disk
intersection. One junction is missing, meaning unoccupied. We use the
[endpoint geometry](../n19-h9-two-second-pair-endpoint-reduction-1329/theorem.md)
and [unsupported-site geometry](../n19-h9-two-second-pair-unsupported-excluded-1337/theorem.md):
all hull vertices have diameter degree one or two, disjoint diameters
cross, no hull side is a diameter or a unit pair, and the two neighbors
of every degree-two vertex are consecutive on the hull. These facts
require nine centers but not a particular number of marks. A cycle
would be odd and use all vertices, since no outside edge can cross an
odd cycle. Otherwise the active graph is a union of paths of order at
least two. Call a degree-two vertex a pivot, its two neighbors its
flank pair, and their junction its flank junction. Two pivots cannot
share a flank pair, by the four-cycle obstruction.

If **no** pivot has an occupied flank, there is exactly one pivot
(by odd order and a single missing junction). The graph is a three-site
path and three disjoint edges. Its crossing order gives diameters
04,05,16,27,38 and missing junction 45 as in the nine-center row
of the seventeen-spoke theorem. The very same 56 three-mark masks there
apply: their generation uses the hull graph and centers only. Its
54 wing and two joint witnesses use only hull vertices and occupied
junctions, not the number of singly supported or unsupported sites.
This case is therefore already excluded.

We henceforth have an occupied flank. Put
```
 l(x)=sqrt(1−x²/4),             b(x)=2 asin(x/2),
 w(x)=sqrt(D²−x²/4)−l(x),      δ(x)=asin(x/2)−asin(x/(2D)).
```
At a pivot P with flank length x<1, the nearest point in the two
flank disks to P is the unit-circle intersection toward P, at
distance w(x): in coordinates on the bisector from the midpoint
toward P the axial coordinate is at most l(x), attained only there.
For an occupied flank this is the actual junction since the other
intersection is farther than one from P. Both w and δ increase
strictly on (0,1). Thus
```
 m < w(1),    D²−1 > m²+sqrt(3)m,    mD < D²−1.                    (1)
```

We also have **D<59/50**. For two disjoint diameters orient their vectors
to have smaller line angle γ in [0,π/2]. Their sum has length
2D cos(γ/2), bounded by the sum of two opposite side lengths of
their quadrilateral. At most one side of that pair is a diameter,
since both cannot cross. Thus
```
 γ ≥ 2 acos((D+1)/(2D)).
```
Four disjoint diameters suffice: their unoriented directions on the
circle of length π have a gap at most π/4, giving
D ≤ 1/(2 cos(π/8)−1) < 59/50.
For the other graphs put k equal to the number of path components.
For k≥3 pick one edge from each of three components; now the two
opposite sides are both at most one, giving D≤1/cos(π/6)<59/50.
For one or two paths covering nine vertices the sum of the floors
of their half-orders is four; the cycle also has four disjoint edges.
In particular m < w(1) ≤ 2(D−1)/sqrt(3) < 21/100 by concavity.

## Minimum bookkeeping

Every distance except D must occur at least twenty times. Define
```
 h = number of minimum pairs within H;
 u = number of minima from pivots to Y;
 r = number of minima from diameter endpoints of degree one to Y;
 a = number of minimum pairs within Y.
```
Here are the local facts we use.

* By (1), the common-neighbor and cone arguments of the endpoint
  geometry apply. Each hull minimum is the end pair of an isolated
  three-vertex path; each hull vertex has at most one minimum neighbor
  off H. Also, two hull vertices with a common diameter partner cannot
  share a minimum neighbor off H: from that neighbor both rays make
  angles strictly below 30 degrees with the direction opposite the
  common partner by (1), as in the
  [sterile reduction](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md).
* Every minimum pair within Y is a side: outward normals of supporting
  unit disks differ by at most D+m<sqrt(3), so the normal test of
  [1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md) applies.
  In particular a≤9. At most five minima touch Z. Six would give a
  regular hexagon of minimum neighbors. A hull site on it already has
  Z as a mixed minimum and cannot have two hull minimum neighbors;
  if all six lie in Y, their edges cannot all be sides of a convex
  nine-gon.
* If i in H has a minimum neighbor in Y, every supporting center of
  that neighbor belongs to `N(i) ∪ N(v)` for every diameter partner
  v of i, where N denotes diameter neighbors. This is the disk
  estimate (2) in the sterile reduction, using only (1) and the
  diameter incidences. For a pivot i the possible centers are therefore
  just N(i) (the only common neighbor of its two partners is i,
  which cannot be a support). Thus a minimum to a junction from a
  pivot requires its own occupied flank and w(x)=m. A pivot with
  w(x)>m cannot attain a minimum even at S.
* A degree-one vertex i can have a minimum in Y only at S: the
  possible centers are its partner and possibly that partner's
  other neighbor; they cannot share a junction since they form
  a diameter. In particular all such i belong to the same component
  as S's center. Hence r≤2. Equality requires the two ends of a
  path on four vertices. Indeed each end must be one or two edges
  from S's center. For two vertices one end would be the center;
  for three vertices sharing is impossible by the common-partner
  rule. For five vertices the center must be the middle P. The two
  ends are its adjacent hull vertices since each forms a flank pair
  with P. The angle at P between the ends exceeds 60 degrees: it
  contains the ray to the second path vertex, and the isosceles
  triangle with equal legs D and base less than one has base angle
  greater than 60 degrees. But the ends lie within m of S at unit
  distance from P, giving angle at most 2 asin(m)<60 degrees.

It suffices to prove **h+u+r+a≤14**. We call a center regular here
if both its junctions are occupied and S is not on its arc. At most
three centers are irregular. Each regular center contributes a
distinct candidate side of Y between its junctions.

## Regular centers and short turns

**Endpoint loss.** A regular center P with a diameter partner W of
degree one cannot contribute a minimum side. The point at unit
distance on ray PW lies strictly inside P's contact arc. Indeed all
other centers except W and possibly P's second diameter partner F
have distances at most one to P and W. The projected point is at
distance D−1 from W, and if F exists its squared distance to F is
`(D−1)²+FW²/D < 1`, since D(D−1)<1. For either adjacent center T
the angular margin between PW and the arc endpoint is at least
```
 M(PT,D) = acos(PT/2) − acos((PT²+D²−1)/(2 PT D))
         ≥ M(1,D) = π/3−acos(D/2)
```
by TW≤1 and the monotonicity proved in 1325. Thus the endpoint
chord has length at least
```
 2 sin M(1,D) = (sqrt(3)D−sqrt(4−D²))/2 > w(1).
```
The two expressions agree in value and derivative at D=1;
the left is strictly convex and the right strictly concave.

**Short turns.** Put β at a pivot for the angle between its diameter
rays, so its flank length x satisfies x=2D sin(β/2). Write
```
 B = b(m)+2δ(1).
```
If a regular pivot contributes a minimum side, both its diameter
partners are pivots by endpoint loss. The two endpoints of its arc
are the flank junctions of those partners: each partner has the
original pivot and a consecutive center as its neighbors, and the
two consecutive centers so obtained are distinct. At the original
pivot the ray to each partner differs from the ray to its junction
by δ of that partner's flank length, by right triangles at the
flank midpoint. The short arc angle is b(m); the angular triangle
inequality gives β≤B.

Two neighboring pivots in the diameter graph cannot both have β≤B.
Indeed the outer two diameters of this three-edge subpath are
disjoint; their smaller line angle is at most the sum of the two
turns. But
```
 B ≤ (2/sqrt(3))(D−1)(101/100 + 1/D)
   < sqrt((D−1)/D) ≤ acos((D+1)/(2D)).                              (2)
```
For the first inequality use b'(m)<101/100 when m<21/100 and
δ(1)≤(1−1/D)/sqrt(3) by bounding the derivative of asin up to 1/2.
For the strict middle inequality, after squaring and dividing it
suffices that
`(4/3)(D−1)((101/100)²D+202/100+1/D)<1`;
both factors increase for D≥1 and this holds at 59/50. The last
inequality follows from cos z≥1−z²/2. Now the disjoint-diameter
angle bound gives the contradiction.

## No hull minimum

Let s be the number of pivots. Orient every path or cycle in
graph order. Each regular pivot contributing a minimum side, except
possibly the one whose own flank junction is missing, has a successor
pivot with angle strictly larger than its own by (2). The successor
therefore has w strictly larger than the first pivot's w, which is
at least m because that first flank is occupied. So this successor
cannot contribute to u. Successors are distinct. Among all s pivots
at most three are irregular, and at most `s−u+1` regular ones
contribute minimum sides. The other regular pivots lose distinct sides
among the nine. Thus a≤13−u. For r≤1 we are done.

If r=2, there is a four-vertex path. For at least three paths s≤3,
so even a=9 suffices. Otherwise there is a four- and a five-vertex
path. Now s=5 and four pivots have an endpoint partner, giving
a≤8 by at least one regular endpoint loss. This suffices unless
u=5. In that case none of the five pivots can attain its minimum at S:
writing the four-vertex path as i,v,w,k, the center of S is v or w.
If v, the pivot w shares v with i as a common diameter partner and
cannot share S as a minimum neighbor; the case w is symmetric.
The other component cannot use S by the support rule. Thus all
five pivots have occupied flanks with w(x)=m and the same angle β.
No regular pivot can contribute a minimum side: it has either an
endpoint partner or a neighboring pivot of the same angle, which
precludes a short turn by (2). At least two regular pivots lose
sides, giving a≤7 as required.

## A hull minimum

Suppose h>0. If every three-vertex path yielding a hull minimum
has its flank missing, there is only one such path and h=1.
Its two ends are the centers incident with the missing junction.
Let k be the number of paths. Then k≥2 and s=9−2k. Each path
has at least one center with an endpoint partner; a path of order
other than three has two. There are at least three such centers
since the path orders sum to nine. None is an end of the specified
three-vertex path, so at most one of them is irregular (through S).
Endpoint loss gives a≤7. For k=2 the orders are three and six,
so r≤1 and u≤5; for k≥3 use r≤2 and u≤3. Either way the bound holds.

Otherwise a minimum hull pair has its junction occupied. Then
w(m)≥m, so the only pivots that can attain a minimum to Y have
flank length exactly m and w(m)=m. Consequently u≤h≤3. For h=1
use r≤2 and a≤9. For h=2 there is no room for a four-vertex
component, hence r≤1, again sufficient. For h=3 we have three
three-vertex paths and r≤1. If u=0 we are done. Otherwise w(m)=m.

In this last case every regular middle vertex of a path loses
a side by endpoint loss. We show that each path also supplies a
distinct end vertex which is irregular or loses its side. This
will give at least six such vertices in total, of which at most
three are irregular, so a≤6.

Suppose on the contrary that both ends U,V of the path U,P,V are
regular and both contribute minimum sides. Their junction X is
occupied, with PX=w(m)=m. Put θ=asin(m/2). Choose coordinates
```
 X=(0,0),   P=(0,m),   U=(sin θ,−cos θ),   V=(−sin θ,−cos θ).
```
The arc at U leaves X counterclockwise (toward the inside of V's
disk). Its other endpoint Y' and the next center T therefore satisfy
```
 Y'=(−m cos(2θ),−m sin(2θ)),
 T=Y'+(sin φ,−cos φ),      φ=3θ+b(UT)<π/2.
```
Indeed the outward normal X−U rotates through 2θ on the arc and
then b(UT) at the junction, with UT<1 and θ<π/18. The center T
is not P since UT is a hull side. As P has only U,V as diameter
neighbors, PT≤1. The vector P−Y' has direction π/4+θ, so projecting
onto the unit vector T−Y' gives
`φ≥π/4+θ+asin(PY'/2)≥π/4+2θ` since PY'≥m. Consequently
```
 T_x ≥ sin(π/4+2θ)−m cos(2θ)
     ≥ (1−m²/2 + m sqrt(1−m²/4))/sqrt(2) − m
     > 61/100,
```
using m<21/100, sqrt(1−m²/4)>99/100 and 1/sqrt(2)>7/10.
Reflection gives the other flanking center with first coordinate
below −61/100. Their separation exceeds D<59/50, impossible.

This proves h+u+r+a≤14 in every case. Adding at most five
minimum pairs at Z gives at most nineteen, the contradiction.

The only inherited finite masks used for exclusion are the 56
nine-center masks specified above. Run `python3 verify.py` with
assertions enabled for an independent check of the numerical
inequalities and the path-count ledger. These arithmetic checks
do not replace the geometric argument.
