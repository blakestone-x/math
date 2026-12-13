# Seven diameter endpoints require at least five centers

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull
vertices and exactly seven diameter endpoints, at least
five strict hull vertices have contacts to nonvertices at
the second-largest distance.

Normalize that length to one. Write D for the diameter,
m for the minimum, A for the seven diameter endpoints,
X,Y for the two other strict hull vertices, I for the
ten nonvertices and C for the centers, the strict hull
vertices at unit distance from some member of I. Every
center belongs to A: otherwise its contact would be a
farthest point and thus strictly extreme by strict
convexity of squared distance. In particular all
distances from X,Y to I and within I are below one.

## All centers would be on one side

Suppose c=|C|≤4. By
[1637](../n19-h9-seven-active-eight-marks-closed-1637/theorem.md)
we have XY=1 and at most seven unit hull pairs. The
diameter is rare by the planar diameter bound. Thus the
unit and minimum lengths each occur at least twenty
times. At least thirteen unit pairs touch I. Every
nonvertex has at most two such contacts by the
[local degree bound](../second-distance-local-degree2-1030/README.md).
Hence at least three have two contacts. In particular
c≥3 since two distinct circles meet at most twice.

Use the unit disk intersection at C. It contains I,
which is noncollinear (ten collinear points already
give nine distinct lengths below one). The short-arc
argument of [1641](../n19-h9-seven-active-two-vacant-junctions-1641/theorem.md)
applies before that paper's two-vacancy test: an actual
contact guarantees each disk a positive short arc, since
a singleton arc would require three supports at that
contact. The arcs occur cyclically in center order.
Each double contact occupies its own junction between
successive centers.

Identify a junction with the slot between successive
centers in strict hull order. The slots containing X
and Y are both vacant of nonvertices, **but may
coincide**. Indeed, as in the insertion argument of
[1646](../n19-h9-seven-active-at-least-six-marks-1646/theorem.md),
move X a little away from Y as an auxiliary disk
center, preserving strict order. Its unit disk strictly
contains I but cuts the old intersection at Y. It has
a positive arc by joining an interior point inside its
disk to Y. All old arcs retain positive length near
their contacts and all nonvertex junctions persist.
The new arc must insert in X's slot. Repeat separately
for Y. This uses no diameter between centers.

Since at least three junctions are occupied, c=4, and
X,Y lie in the same slot. All other three slots are
occupied, so there are exactly three doubles; the
thirteen-pair lower bound forces all ten nonvertices
supported. All four centers lie on one open chain of XY.
Two active vertices on the same open chain have distance
below one, since otherwise the two diagonals of their
quadrilateral with XY would have sum greater than two,
contrary to inactivity of X,Y. Thus no two centers are
diameter partners.

## Forcing the strict gap

Every diameter crosses XY, and disjoint diameters
cross each other. Thus the diameter graph on A is
bipartite, with no four-cycle, since the two disjoint
pairs of opposite edges of a four-cycle cannot both
cross. The four centers need partners across XY from
at most three remaining active vertices. Some pivot
P therefore has two center partners U,V, and cannot
have more by the [fan bound](../n19-h6-diameter-fan-1198/theorem.md).
They are consecutive on the open chain in center
order. A center strictly between them there would need
a diameter partner on the other chain, and that partner
must equal P to meet both PU and PV, impossible.
Their slot is occupied. Thus for f=UV<1 the site
at that junction has distance to P equal to the
difference of the bisector heights: the sum exceeds one.
In particular
```
 m ≤ sqrt(D²−f²/4)−sqrt(1−f²/4)
   < sqrt(D²−1/4)−sqrt(3)/2,
           p=D²−1 > m²+sqrt(3)m.                         (1)
```

There are disjoint diameters, since a pairwise incident
bipartite family would be a star violating the fan bound.
As in the direction proof of
[1653](../n19-h9-seven-active-four-directions-1653/theorem.md),
their lines and XY modulo π require
```
      2 acos((3−D²)/(2D)) + 2 acos((D+1)/(2D)) ≤ π.
```
Indeed orient each pair of vectors at the smaller line
angle. A diameter vector plus the XY vector has norm at
most two by inactivity. The two diameter vectors sum to
norm at most D+1 since the two cross lengths cannot both
be diameters by absence of four-cycles. The three cyclic
gaps cost at least these respective angle bounds. Both
bounds increase with D (and D≤2 by comparison through X).
At D=4/3 the first arccosine has cosine 11/24, below the
sine sqrt(15)/8 of the second, so D<4/3.

## No mixed minimum at a center

Put B=I∪{X,Y}. It is contained in the intersection K
of all nine hull unit disks. Each site of B has a unit
contact, using X,Y for each other, so is exposed on K.
For i in A with diameter partner P and Z in B at distance
m from i, put l=PZ≤1. The angle γ between i−Z and Z−P
satisfies
```
      cos γ=(D²−l²−m²)/(2lm)>sqrt(3)/(2l)
                                  ≥ sqrt(1−l²/4)
```
by (1). Thus angle PiZ is below 30°, allowing at most
one such neighbor Z per i by minimum ray separation.
If ZR=1 and PR≤1 then angle PZR has cosine at least
l/2, so angle iZR exceeds 90° and iR>1, forcing iR=D.
In particular Z cannot be X or Y: take R the other one.

Suppose i is a center. A leaf cannot have such a minimum
since it would require its sole diameter partner to be
a center, by the **inactive-contact lemma** of
[1674](../n19-h9-seven-active-six-centers-force-matching-1674/theorem.md).
Only its local lemma is used: D≤4/3 and (1) hold, the
graph has no triangles or four-cycles, the two inactive
vertices form a unit pair crossing every diameter, K
uses all hull disks, and every site of I is supported.
For a nonleaf i take any center R supporting Z. This is
not i since m<1. As iR<1 by the common chain, the angle
test above forces PR=D for **every** diameter partner P
of i. Two such partners give a four-cycle, impossible.
Thus at most three minima join A to B, one per active
noncenter.

## Finishing the budget

The twelve sites of B are strictly convex of diameter one,
so 12m≤π by the perimeter bound. In particular
D+m<sqrt(3). Every minimum in B is a side: chosen unit
contact normals at its ends differ by at most D+m, so
their shorter turn is below 120°. An intervening B-site
would see the chord under more than 60°, impossible at
the minimum; see the boundary proof in
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md).
Thus B contributes at most twelve.

For clarity the exclusive-partner test in A works
throughout this range, without assuming m≤D−1. Put
the two ends of a minimum at (0,0),(m,0). An exclusive
diameter partner Q of the first satisfies
```
    Qₓ≥(p+m²)/(2m)>sqrt(D²−1/4),    |Qᵧ|<1/2,
```
by squaring with (1). An exclusive partner of the other
end would be too far away since 2 sqrt(D²−1/4)−m>D
using D≥1, m≤π/12. A common partner R has abscissa m/2
and QR²≥2D²−Dm−D>1 using D−1<p/2, (1) and D<4/3.
This would force a diameter triangle. Thus the two
neighborhoods are identical and singleton, since
two common partners give a four-cycle.

Only leaves sharing a pivot can therefore yield minima.
At most five leaves can have a nonleaf partner: six would
require all six joined to the last vertex, a forbidden
star. Each nonempty group of r leaves at the same
nonleaf partner contributes at most r−1 minima, since
the leaves lie on its radius-D circle within a 60° arc
by pairwise distance at most D. Thus at most four
minima lie in A. The total is at most 3+12+4=19,
contradicting the required twenty.
