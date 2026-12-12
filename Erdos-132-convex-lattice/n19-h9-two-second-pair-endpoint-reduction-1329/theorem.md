# A mixed-minimum endpoint test with one missing junction

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices H
and exactly **two** hull pairs at the second-largest length.
Let I be the other ten sites, c the number of hull centers with a
spoke (a second-length pair to I), t the number of sites of I with
no spoke, and j the number of junctions occupied between successive
contact arcs of the c centers. There must be exactly eighteen
spokes. Only the following cases remain under this test:

| c | t | j | Further necessary condition |
|---|---|---|---|
| 8 | 0 | 8 | No further condition here |
| 9 | 1 | 9 | No further condition here |
| 9 | 0 | 8 | The diameter graph is an isolated three-vertex path and three single edges. The two ends of that path are the centers at the unique unoccupied junction. |

This is not a closure of two hull pairs. The last condition
uses a new endpoint argument, not a finite search of incidence
labels.

## Accounting

Use the notation and [bounds of batch 1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md):
normalize the second length to 1, and let D be the diameter,
p=D²−1, and m the minimum. The diameter is rare so each other
length occurs at least twenty times. At least eighteen spokes
are needed. The same local degree and cyclic contact argument
applies: at least eight sites have two spokes, so at least three
centers are needed by circle intersection. Within I there are
at most seven lengths. The c centers have c positive arcs in
their cyclic order, with exactly j occupied junctions, giving
10−t+j spokes. In particular there are at most nineteen.

At nineteen spokes all nine hull vertices have spokes, every
junction is occupied and there is one extra inner site on an
open arc. This is precisely the occupancy contradicted in 1325:
the hypothesis of at most one unit hull pair there was used only
to force nineteen spokes and infer the number of unit hull pairs.
After occupancy, the fan and diameter-crossing arguments use
only that all centers have spokes, the minimum count uses only
the rarity of D and the lower bound of twenty on the multiplicity
of m, and the turning bound uses just the nine junctions and
one extra site. Every nondiameter hull pair has length **at most**
one, regardless of how many attain one. Thus nineteen spokes are
also impossible here. At eighteen, j=8+t≤c≤9 gives the three
rows stated.

## One missing junction, all nine centers present

From now on take only the last row. The sites of I are strict
vertices of their own hull by the supporting disks; exactly
two have a single spoke. As in 1325, all hull vertices have
diameter degree one or two, no diameter is a hull side, and the
two diameter neighbors of a degree-two vertex are consecutive.
No triangle of diameters is possible: its vertices would have
used their full degrees and no disjoint segment crosses all three
sides. There is at least one degree-two vertex by parity.

Nor is a hull side AB a unit pair. Otherwise every diameter
disjoint from AB has to form two diameter diagonals together
with AB: the diagonals have sum greater than D+1 so both
exceed 1. Thus every endpoint of such a diameter is already
a diameter neighbor of A or B. Together with A and B this
accounts for at most six active vertices, not nine.

Assume that at least one degree-two vertex has its two diameter
neighbors meeting at an **occupied** junction. This single
assumption suffices for the small cone in 1325. In detail, if h
is the distance between the two neighbors, then h<1 and
```
  m ≤ w(h) < w(1) = sqrt(D²−1/4) − sqrt(3)/2,
  p > m² + sqrt(3)m,      mD < p,
  (p+m²)/(2m) ≥ sqrt(D²−1/4).                              (1)
```
Here mD<p follows by rationalizing w(1); the last inequality
follows by decrease of (p+x²)/(2x) up to sqrt(p). As before
m<π/10<63/200. Any hull vertex has at most one mixed minimum
neighbor: the directions to such neighbors make angles strictly
below 30 degrees with any fixed outgoing diameter by (1).

### A shortest hull pair need not have a junction in this argument

Let U=(0,0), V=(m,0) be a shortest pair within H of length m.
A diameter partner Q of U not of V would have
Q_x≥sqrt(D²−1/4), |Q_y|≤1/2 by (1). If V also has an exclusive
partner W, then
```
 QW ≥ 2 sqrt(D²−1/4) − m > D
```
since sqrt(D²−1/4)≥sqrt(3)D/2. Otherwise V has a common partner
P=(m/2,±sqrt(D²−m²/4)). But then
```
 PQ² ≥ 2D² − mD − D > 1
```
by mD<p and D>1, forcing a diameter triangle with U.
Thus by symmetry U,V have identical diameter partners. Two
common partners would force a four-cycle, impossible since the
two disjoint edge pairs would both have to be crossing diagonals.
Every hull minimum therefore comes from the two ends of an
isolated three-vertex diameter path. At most three occur.

If no mixed minimum occurs, the noncrossing triangulation test
from 1325 bounds inner minima by sixteen, enough. Otherwise
D≤1+m and the supporting normal test there bounds inner minima
by ten: the normal difference at any inner minimum is at most
D+m<sqrt(3). Neither argument uses an occupied junction between
each successive pair of centers. We do **not** use the full
turning identity (1) of 1325 in this missing-junction case.

### The endpoint test

Let U be a diameter degree-one vertex with partner V. Suppose
UY=m for Y in I. Then Y has only one spoke, and its center
belongs to the diameter component of U.

Indeed write ρ=VY≤1 and take V as origin. In the triangle UYV,
```
 cos(angle UYV) = (m²+ρ²−D²)/(2mρ)
                ≤ (m²+1−D²)/(2m) ≤ −sqrt(3)/2.
```
The first comparison uses increase in ρ. Thus φ=angle YVU
is acute or zero and sin φ≤m/(2D), by the sine rule (the
collinear case gives φ=0).

For any other hull center C apart from U,V and a possible other
diameter partner of V, both CU,CV≤1. Set z=CV. On V's unit
circle, membership in C's unit disk means angular distance from
VC at most acos(z/2). The ray VU has angular distance at most
acos((z²+D²−1)/(2zD)) by CU≤1. The difference of those bounds
is M(z,D) of 1325, which is at least M(1,D) by its derivative
calculation on the triangle-feasible domain (D≤1+z). And
```
 sin M(1,D) = (sqrt(3)D − sqrt(4−D²))/4
            ≥ (D−1)/sqrt(3) > m/(2D).
```
Use the tangent line at 1 to the convex expression in D and
p≥m²+sqrt(3)m. As 0<M(1,D)<π/2, φ<M(1,D). The radial
projection Y/ρ is strictly in C's disk. Since V also belongs
to that disk, CY<1. Of course UY=m<1. The only possible centers
of Y are V and V's other diameter partner if present. These
cannot both support Y: they form a diameter, not a hull side,
whereas any double contact joins consecutive hull centers.
Full support proves the assertion.

## Counting mixed failures

Call a three-vertex diameter component productive if its two
ends U,W have UW=m and each has a mixed minimum. Each such
neighbor is supported only at the middle vertex V:
the other end cannot support it either, being at distance at
most 2m<1 by the triangle inequality. They are distinct. If
they were the same point Y, then UWY would be equilateral and
VY=1. On the perpendicular bisector of UW the offsets of V and
Y have magnitudes sqrt(D²−m²/4) and sqrt(3)m/2. The former
exceeds one by (1), so their difference must be one. Squaring
gives p=m²+sqrt(3)m, contrary to the strict bound in (1).

A productive path thus consumes both available single contacts.
Every other diameter degree-one vertex must now lack a mixed
minimum because its single contact would belong to another
component. At least one other degree-one vertex exists: the
remaining six vertices have degrees one or two, and a diameter
cycle is impossible in the presence of a disjoint edge. Indeed
such an edge would have to separate every successive pair of
cycle vertices across its line, giving an even cycle, whereas
diameter cycles have odd length by the
[fan and crossing argument](../n19-h6-diameter-fan-1198/theorem.md).

Let k be the number of minimum hull pairs. If no path is
productive, at least k vertices lack mixed minima, one per
such pair. If there is a productive path, it is unique and all
other diameter endpoints of degree one lack mixed minima. For
k=1 at least one is lost, and for k≥2 at least 2(k−1)≥k
are lost. So in either case the total minimum count is at most
```
                k + (9−k) + 10 = 19,
```
a contradiction.

Thus no degree-two vertex has its two neighbors' junction
occupied. As there is only one missing junction, and two
vertices cannot share the same two diameter neighbors by the
four-cycle obstruction, there is exactly one degree-two vertex.
All others have degree one, giving precisely the last row's
condition. No numerical search is required for this endpoint
argument; the nineteen-spoke exclusion inherits the scalar
inequality check of 1325.

**Alternative at nineteen spokes.** The endpoint proof itself
works also at nineteen spokes, with all junctions occupied and
only one single contact. The small cone (1) is then automatic,
and no productive component is possible. All other steps through
the minimum count apply with no change. Thus one can dispense
with the scalar interval bound in this application of 1325;
only its elementary geometric arguments are needed.
