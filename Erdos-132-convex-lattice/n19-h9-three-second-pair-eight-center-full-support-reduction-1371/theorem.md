# A sterile vertex must be diameter-active in the eight-center, three-mark row

Consider the [seventeen-spoke sector](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md)
of a nineteen-point exactly-nine-distance counterexample to
Erdős–Pach #132. There are nine strict hull vertices H and exactly
three hull pairs at the second length, called marks. We take only
the row with eight centers, all ten other sites I supported, and
seven occupied junctions: c=8, t=0, j=7.

Label the hull cyclically 0 through 8, with T=8 the unique vertex
having no unit contact to I; put C=H minus T. Normalize the second
length to 1, and let D>1 be the diameter and m the minimum.

**Theorem.** T has a diameter partner. Moreover
```
                       D²−1 ≤ m²+sqrt(3)m,
```
and any two members of C with a common diameter partner meet at
the **missing** junction. At most 30 labeled diameter/mark/gap
assignments remain. This is a necessary reduction, not an assertion
of realizability or a closure of this row.

## Geometry and a strict-cone hypothesis

The ten sites of I are strict vertices of their own convex hull
in boundary order on the intersection K of the closed unit disks
centered at C. There are eight positive short arcs in center order,
seven occupied junctions and three single contacts on open arcs.
All I pairs are low (below 1), and m<π/10<1/3 by the perimeter
bound. Every length below D must occur on at least twenty pairs.

Call a hull vertex active when its set N(i) of diameter partners
is nonempty. Every member of C is active. As in the
[sterile-vertex lemma](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md),
disjoint diameters cross, each diameter neighborhood contains
at most two centers, and any middle neighbor in angular order must
be T. There is no diameter triangle or four-cycle. These facts
require no junction occupancy. A diameter cannot be a hull side,
since by the degree bound of three its ends could then account for
at most six active vertices.

Suppose, towards contradiction, that
```
                  p = D²−1 > m²+sqrt(3)m.                   (1)
```
Use the local strict-cone estimates of the sterile-vertex lemma
under (1), **not** its two-single counting argument. To fix their
scope, the estimates used here are:

1. A minimum between two active hull vertices joins consecutive
   hull vertices with identical singleton diameter neighborhoods.
   The radius-D normal test gives consecutiveness. For coordinates
   (0,0),(m,0), an exclusive partner of the first has first
   coordinate at least sqrt(D²−1/4) and absolute second coordinate
   at most 1/2. Two exclusive partners would be farther apart than
   D; a common and an exclusive one would force a diameter triangle.
2. Each active i has at most one neighbor at m among points whose
   distance to every member of N(i) is at most one.
   The angle from any chosen
   diameter at i is strictly below 30 degrees. If two active vertices
   share a diameter partner, they cannot share a minimum neighbor
   in I: as viewed from that neighbor, both are within an open
   30-degree cone around the direction opposite the partner.
3. If i has a minimum neighbor Y in I, every center c supporting
   Y satisfies
   ```
      c≠i,    ic≠m,    c∈N(i) or c∈N(v) for every v∈N(i).   (2)
   ```
   Indeed ic=m would give cY≤2m<1. For v in N(i), the disk
   margin argument of the linked lemma excludes c with both
   ci,cv≤1 distinct from i,v: the radial projection of Y on v's
   unit circle is strictly inside c's unit disk.

For these estimates (1) gives m<w(1), where
```
       w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
```
It gives mD<p by rationalization and
(p+m²)/(2m)>sqrt(D²−1/4) by monotonicity up to sqrt(p).
These are the bounds used in the cited local proofs. They do not
use the reason why (1) might hold or how many singles are present.

Let k count minima between active hull vertices. The graph test
below bounds k by three when T is active; when inactive, the active
graph on the eight centers consists of paths, so k≤2. Indeed its
maximum degree is two and an odd diameter cycle could have no
disjoint edge; an even one is impossible by crossing. If D>1+m,
no minimum can join an active vertex to I or to an inactive T.
The other ten or eleven sites form a strictly convex layer, including
T when inactive since T is then in K and each member of I is exposed
by its supporting disk. Within this layer each point has at most
three minimum neighbors by 60-degree separation in an open
semicircle. This bounds the total by 3+16=19. Hence D≤1+m.

For a minimum between sites of I the outward unit normals given
by their supports differ by at most D+m<sqrt(3). By the
[normal test](../n19-h9-at-least-two-second-pairs-1325/theorem.md),
it must be a polygon side, in I if T is active and in I union
{T} if T is inactive. There are at most ten or nine such pairs
respectively.

## Inactive T: a fourth single at most

When T is inactive, it has at most two minimum neighbors in I by
the middle-ray argument of the sterile-vertex lemma. In detail,
in the inward open semicircle at T, measured from its central
axis, three such rays have angles a<b<c with gaps at least 60
degrees. The outward disk normal at the middle site must have
angle between (a+b)/2 and (b+c)/2, since its dot product with
the middle ray is largest. Then |b|<30 degrees puts the normal
within 60 degrees of the inward axis, and the disk center projects
from T by at most m−1/2<0 on that axis, impossible.

Also T has at most **one active** minimum neighbor. For such A and
any diameter partner V, the angle ATV is strictly above 150 degrees:
TV≤1 and the cosine at T is at most (m²−p)/(2m) by increase in TV.
Both rays lie in the inward semicircle at T. Thus their angles
must lie on opposite sides of the central axis, each more than
60 degrees from it. Two distinct minimum neighbors cannot be on
the same side since their rays need 60 degrees of separation.
On opposite sides their corresponding partner rays would themselves
be more than 120 degrees apart, with lengths at least D−m.
The partners would be separated by more than sqrt(3)(D−m)>D.
This proves the assertion.

There are therefore at most eleven minima inside I union {T}.
Each of the eight active vertices has at most one minimum to that
layer by (1). Thus k≥1. A minimum pair among active vertices must
be the two ends of an isolated three-vertex diameter path. Every
leaf of the active graph needs a single contact for a minimum to I:
by (2) the only possible supports are its partner and the partner's
other neighbor, when present. They cannot form a double contact,
since their diameter would be a side of the active octagon. Such a
diameter side is impossible by crossing and the degree bound.

For the two ends of any path counted by k the single must be at
the middle vertex: the other end is too close to support it.
They cannot use the same single by the common-partner exclusion.
Endpoints in different components also cannot share a single by
(2). T can serve as an extra option for at most one endpoint.

If k=2 the graph consists of two three-vertex paths and one edge.
The two ends of that edge need different singles as well. Thus at
least two of the six leaves fail to attain a minimum to the other
layer, and at most 2+6+11=19 minima occur.

If k=1 all eight active vertices need minima to the other layer.
The remaining five vertices cannot split as a three-vertex path
and an edge, as the ends within each of those components again
cannot share. They form one five-vertex path. Its ends cannot
share either: in path order A,B,C',E,F a shared single would
have to be supported at C' by (2). The pairs A,C' and C',F are
consecutive on the active octagon, being diameter neighbors of
B,E respectively. Thus the ray C'B lies inside angle AC'F and
angle AC'B exceeds 60 degrees by AB=BC'=D and AC'≤1.
But A,F within m of one point at distance one from C' would
subtend at most 2 asin(m)<60 degrees.

All three singles and T are therefore required by the four leaves.
If the flank of the distinguished three-vertex path is occupied,
its length m gives m≤w(m): the middle vertex and junction have
offsets sqrt(D²−m²/4) and sqrt(1−m²/4) from the flank midpoint
on the same side by the hull-inner distance bound. Any internal
vertex on the five-vertex path has two partners at separation
h>m, since their pair is not a minimum. Its distance to any
point of the other layer is at least w(h): the intersection
of the two unit disks projects toward that vertex by at most
sqrt(1−h²/4) from their midpoint. As w is strictly increasing,
w(h)>w(m)≥m, a contradiction. If the distinguished flank is
missing, the middle vertex of the three-vertex path has no double
available by (2), and all singles are already supported at that
middle vertex or in the other component. None can serve it, and
T is also taken. This finishes the inactive case under (1).

## Active T: a finite assignment test

Now k≥1 since at most nine mixed minima join H to I and at most
ten are within I. Let M be the actual k-element minimum set within
H. We enumerate each subset of consecutive hull pairs with identical
singleton diameter neighborhoods. Assign the three singles to
centers with repetition; distinguish the singles even when supported
at the same center. For each hull vertex choose either no mixed
minimum or a single site of I satisfying (2) for all its supports.
Disallow sharing that site by two vertices at distance D or with a
common diameter partner. To reach twenty minima, at most k−1
vertices may have no mixed minimum. If fewer than ten inner minima
occur, reduce the allowance to k−2.

In the other branch **all ten inner sides have length m**. Add
these two restrictions:

* If i has a mixed minimum to a single Y on c's arc, an occupied
  junction X between c and i would give XY≥1−m>2m. Hence at least
  three consecutive sides are needed from X to Y on c's arc, so
  there must be at least three singles at c counting Y. Likewise,
  if ij is in M and the junction of c and j is occupied, then
  XY≥1−2m>m for that junction X, requiring at least two singles
  at c. The intervening sites are singles since X is an endpoint
  of the arc and Y lies in its open part.
* Suppose ij is in M with common partner v and the mixed minimum
  neighbors X,Y of i,j are the only two singles on v's arc.
  They are distinct and consecutive, so i,j,Y,X form a rhombus
  of side m. Indeed j and X are the two different radius-m circle
  intersections about i,Y. The parallel chords ij and XY have
  the same perpendicular bisector through v, with midpoint
  offsets sqrt(D²−m²/4) and sqrt(1−m²/4). Their midpoint distance
  is m by translation; the sum of the offsets exceeds m. Thus
  m=w(m). As before no vertex with two partners in C at separation
  greater than m can have a mixed minimum. This last test uses
  the disk intersection, not an assumed occupied junction.

The script generates every meeting-or-crossing diameter graph
by increasing edge order with the degree and middle-neighbor
restrictions above. It checks 149 active-T graphs, including 28
with maximum degree three. The 264,000 assignment tests are counted
by M, gap, single multiset and inner branch over these graphs.
No assignment survives. The checker uses no assumption that the
sterile hull vertex lies outside K when active.

## Diameter and mark reduction

We have proved the failure of (1) for both statuses of T. If two
centers have a common diameter partner, they are consecutive in C:
any intermediate center on the hull chain avoiding their partner
would have to be its diameter neighbor too, by crossing. Their
separation h is strictly below one. For an ordinary hull side this
is the disjoint-diameter argument of the sterile-vertex lemma. For
the pair 0,7 across T, a common partner cannot be T, since a diameter
cannot be a hull side. If 07 were unit, each disjoint diameter
not incident with T would require both diagonals to be diameters.
Thus all eight centers would be among 0,7 and their diameter
neighbors in C or those of T. The first two together have at most
three such neighbors because of the common partner, and T has at
most two. This accounts for at most seven centers. Finally h cannot
be D by the diameter triangle exclusion.

Consequently an occupied junction for these two centers would
give m≤w(h)<w(1), precisely the forbidden (1). Every such flank
must be the single missing junction. From the 65 inactive and
149 active diameter graphs, this leaves eleven graphs and 32
graph-gap pairs.

Generate all three-mark lists by the diagonal and fan tests of
the seventeen-spoke reduction. We now permit an inactive T to
have two marks, but only at the missing junction: T belongs to
K, and two tight disks there determine a junction, so it cannot
have three marks or coincide with an already occupied junction.
This gives 2,248 necessary labeled triples.

Apply the [nine-center local tests](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md)
as follows. We use their local formulas, not their nine-center
diameter restriction. Labels in the arc calculations run cyclically
through the **eight** centers, never through T. The perimeter
argument still uses exactly ten supported sites.

* For 1,934 triples the single-leg witness ABPFQ and either
  extra junction PT' or FT' apply directly. Here T' denotes an
  extra center, not the sterile vertex T.
* For 282 triples the full-pair test applies. In its notation
  S,B,P,C' are consecutive centers and E,F,Q,R' are consecutive
  centers. The four corners B,P,F,Q and S,C' are distinct,
  E,R' are distinct outside the corners, and the selected
  additional center from S,C' is distinct from E,R' and has
  all four corner distances low. We check the three occupied
  junctions SB,BP,PC' and at least two of EF,FQ,QR'. The other,
  unselected member of S,C' may coincide with E or R': it has
  no position variable in that test, its distances are never
  included, and the selected center is not a support of an
  opposite junction. The six junction labels are distinct.
  Thus all measured lengths and the two disjoint perimeter
  chains satisfy exactly the cited tests.

The receipt lists the 32 labels not covered by those searches
before their respective diameter summary. Use `--ledger` for all
witness words.

## The two remaining inactive labels

For the matching 04 15 26 37 with missing junction 34, the remaining
triples are 03 38 48 and 38 47 48. They are exchanged by reflection
i↦7−i modulo 9, fixing T. In both triples T lies in K and itself
is the junction 34, since it is at unit distance from 3 and 4.
For 03 38 48 use the original
[one-mark wing test](../n19-h9-two-second-pair-complete-1358/theorem.md)
with
```
       (A,B,P,F,Q)=(1,0,7,4,3),
       W=J01, X=J07, Y=T, Z=J76.
```
The required consecutive centers are read in decreasing order
modulo eight. Within the five-corner set the only diameters are
04,37 and the only mark is 03. Y has exactly the two required
unit distances; its distances to W,X,Z are low since T has no
spoke. Hence this local test uses the actual point at the required
junction, without assuming T was an inner site. It has no perimeter
or layer-cardinality condition. Both labels are excluded.

Thus T must be active and 30 labels remain, with no sufficiency
claim. Run with Python 3.10+ and assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
The new computation is the minimum assignment and labeled witness
search. The referenced interval certificates are not rerun here.
