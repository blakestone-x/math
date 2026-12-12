# Nine strict hull vertices and seven diameter endpoints require six hull marks

**Theorem.** Suppose a nineteen-point set with exactly nine
positive distances violates the assertion of Erdős–Pach #132
that two distinct distances occur on at most nineteen unordered
pairs each. If there are nine strict hull vertices and exactly
seven diameter endpoints, then at least **six** pairs of hull
vertices realize the second-largest length.

The proof uses the earlier seven-active transfer through
[1641](../n19-h9-seven-active-two-vacant-junctions-1641/theorem.md).
There is no new interval search or assumption on the shortest
pairs beyond their required multiplicity.

## Two vacancies and a pivot

Normalize the second-largest distance to one. Call a unit
pair of hull vertices a mark and any other unit pair a spoke.
Let e count marks and suppose e≤5. Write D for diameter and
m for minimum. The diameter is already rare by the planar
diameter bound, so at least twenty pairs have length one
and at least twenty have length m.

As in 1641, write I for the ten nonvertices and C for the c
hull vertices having spokes, called centers. Each center is
a diameter endpoint, each nonvertex has at most two spokes,
and the two inactive hull vertices X,Y are at distance one.
All sites apart from the seven diameter endpoints have every
distance at most one.

There are at least fifteen spokes and hence at least five
nonvertices having two. In particular c≥5: with one center
none is double, with two at most two by circle intersection,
and for c≥3 there are at most c junctions in the unit disk
intersection K at C. The last assertion is the short-arc
argument recalled in 1641: the noncollinear I gives interior,
and actual spokes plus the degree bound give one positive
short arc per center. Every double is at its own junction.

By 1641 the double count j is at most c−2. Thus c=7, j=5,
all ten nonvertices are supported and exactly five are singles.
In particular C is the entire set of diameter endpoints.
Exactly two junctions are vacant of nonvertices.

The segment XY crosses every diameter. Otherwise a mark and
a diameter are opposite sides of their strictly convex
quadrilateral. Its diagonals have sum greater than D+1, so
both are diameters, contradicting inactivity of X,Y. Thus
each open hull chain between X and Y contains a center and
X,Y occupy different slots, where a slot is the open hull
chain between successive centers.

Both these slots have vacant junctions. Here is the insertion
argument of [1405](../n19-h9-four-second-pairs-seven-center-gap-localization-1405/theorem.md)
with two vacancies. X and Y belong to K. Move X a sufficiently
small distance directly away from Y, preserving the strict
order with C and its distances strictly below one to all of I.
Such a perturbation concerns only an auxiliary center. Its unit
disk now cuts K since Y is outside it. There are interior points
of K strictly inside the disk, near any site of I. A segment
to Y shows that the new circle has a positive arc in K. All
old arcs retain positive length by their nonvertex contacts,
including if a contact is an endpoint. The arcs occur in center
order: the outward normal u at a point A+u on the arc of
a center A satisfies u·(B−A)≥|B−A|²/2>0 for other centers
B. Thus −u strictly exposes A, and these normals traverse
the cyclic order of the centers. Each junction occupied by
a nonvertex keeps a neighborhood unchanged, so the arc
inserted in the slot of X requires a vacancy there. Repeat
separately for Y.

A center has at most two diameter partners by the
[fan bound](../n19-h6-diameter-fan-1198/theorem.md):
an intermediate partner could have no spoke. The diameter
graph has no isolates and is bipartite by the separation
at XY. It has no cycle: in a cycle of length at least four,
delete the ends of a chosen edge. The two end vertices of
the remaining path lie on the same side of its line, since
their respective edges to the deleted vertices cross. The
path alternates sides because each of its edges crosses the
chosen edge. This forces odd cycle length. Here and below
disjoint diameters always cross by strict diagonal sums.

Thus there is a degree-two center P, called a pivot. Its
partners U,V are consecutive on the center polygon. A center
strictly between them on the chain avoiding P would need
a diameter to P to meet both PU and PV, by crossing, giving
P a third partner. Both U,V are on the same open chain of
XY opposite P. Their connecting slot therefore contains
neither X nor Y, so their junction is occupied by a site of I.

Write h=UV. It is not a diameter. If h=1 then each center
diameter disjoint from UV has both crossing diagonals with UV
at length D by the strict sum (UV is a center side). Thus
every center belongs to U,V or their diameter neighborhoods,
at most six centers, impossible. Hence h<1.

A point in the unit disks at U,V is at distance at least
sqrt(D²−h²/4)−sqrt(1−h²/4) from P by projection onto
the perpendicular bisector. The nearer junction realizes
this distance, while the other is more than one from P.
The occupied junction therefore gives

    m ≤ sqrt(D²−h²/4)−sqrt(1−h²/4)
      < sqrt(D²−1/4)−sqrt(3)/2,

where the difference increases in h. Equivalently the
strict upper bound gives

    D²−1 > m²+sqrt(3)m.                                   (1)

## Size and side bounds

The path components have sizes 7, 5+2, 4+3 or 3+2+2.
There are three disjoint diameters with at most one additional
diameter induced on their six ends. For size seven take the
first, fourth and sixth edges in path order; for size five
take the two end edges and the separate pair; for size four
take both end edges and an edge from the other component;
the last partition is immediate.

Two diameter lines at smaller angle γ give a sum of suitably
oriented diameter vectors of length 2D cos(γ/2), bounded by
the sum of two cross-pair lengths. For two of the three
pairs of lines this is at most two, and for the other at
most D+1. If D≥5/4 then two smaller angles exceed 2π/5
since cos(π/5)>4/5; the third exceeds π/4 since cos(π/8)>9/10.
The three cyclic gaps modulo π are at least the respective
smaller angles, impossible. Thus D<5/4. By (1), m<3/10,
so D+m<sqrt(3).

The twelve sites B=I union {X,Y} are strictly convex: each
is exposed by a unit disk containing B, using an actual
support for an I-site and the disk of the other inactive
vertex for X or Y. At any minimum pair within B, the two
outward unit normals so obtained differ by at most D+m,
so their smaller angle is below 120 degrees. The boundary
chain between these sites following the shorter normal turn
can have no intermediate site: at such a site the chord to
the two endpoints subtends more than 60 degrees, impossible
for a shortest pair. Indeed all successive directed sides
on the chain have directions in a sector of width below 120
degrees by monotone turning, hence so do the two directed
chords through the intermediate site. There are thus at most
twelve minimum pairs within B.

## Minimum pairs involving centers

First, a minimum between centers forces identical singleton
diameter neighborhoods, as in
[1342](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md).
Here is the argument. Put these centers at (0,0),(m,0).
An exclusive diameter partner Q of the first has

    Qₓ ≥ (D²−1+m²)/(2m) > sqrt(D²−1/4),   |Qᵧ|<1/2,

by squaring and (1). An exclusive partner of the second
would be too far from Q since 2sqrt(D²−1/4)−m>D. A common
partner R has abscissa m/2, so

    QR² ≥ 2D²−Dm−D > 1,

using (1) and D<5/4. This would force a diameter triangle.
Hence no exclusive partner exists, and two common partners
would give a four-cycle. Such a minimum is possible only
between both leaves of a three-vertex path. There is at
most one such pair.

Next take A in C with diameter partner P, and S in B with
AS=m. Writing l=PS≤1 and γ for the angle between A−S
and S−P, (1) gives

    cos γ = (D²−l²−m²)/(2lm) > sqrt(3)/(2l)
          ≥ sqrt(1−l²/4),

since l²(4−l²)≤3. In particular γ<30 degrees. The angle
PAS is also below 30 degrees since angle ASP exceeds 150
degrees. Thus A has at most one minimum neighbor in B,
by the 60-degree minimum separation of rays.

There is a further useful obstruction. If SU=1 and PU≤1,
the angle ψ between U−S and P−S satisfies cos ψ≥l/2.
Consequently γ+ψ<90 degrees by the displayed estimate.
The angle ASU exceeds 90 degrees, forcing AU>1, hence
AU=D. Taking S=X,U=Y or conversely is impossible since
both are inactive. Every minimum from C to B therefore
ends in I.

## The equality obstruction

The three bounds are 12 within B, 1 within C and 7
between them. To attain twenty requires all three bounds
simultaneously. Thus the diameter graph consists of a
three-vertex path and two isolated edges, and each of its
six leaves A has a minimum neighbor S in I.

Every unit support U of such an S must be the sole diameter
partner P of A. Indeed PU≤1 implies AU=D by the obstruction,
so U=P. If PU=D, the only possibility other than A itself
is the opposite leaf of the three-vertex path. That leaf
is at minimum distance from A, giving SU≤2m<1, impossible;
A itself is also impossible. Thus S is a single. Different
leaves with the same S would have the same P and both rays
from S to the leaves would lie strictly within 30 degrees
of S−P, impossible. Six distinct singles are required but
only five exist. This proves the theorem.

The argument does not exclude six or seven marks or the
full nineteen-point case.
