# Neither six-vertex path nor four-vertex path plus edge at six diameter endpoints

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 suppose there are
nine strict hull vertices and exactly six diameter endpoints.
On those endpoints the diameter graph cannot be P₆ or
P₄ + P₂. Here Pᵢ is a path on i vertices. No contact at
every diameter endpoint is assumed.

This does not treat two three-vertex paths or graphs of
maximum degree at least three.

## Inputs

Use [1710](../n19-h9-six-diameter-endpoints-strict-gap-1710/theorem.md)
for the following. One is the second-largest distance, D
the diameter, p=D²−1 and m the minimum, with
```
             p > m²+sqrt(3)m,             m≥1/128.
```
One and all seven lower lengths occur at least twenty times
each, with consecutive ratios through one at most two.
Write A for the six active sites (diameter endpoints),
I for the ten nonvertices, X,Y,Z for the three inactive
strict hull vertices with XY=XZ=1, YZ<1. The thirteen
inactive sites have all distances at most one to the entire
configuration, and those involving I and another inactive
site are low (below one). A mark is a unit hull pair. With
e marks, j double contacts in I to A and t unsupported
members of I, we have
```
               j ≥ 10−e+t.
```

Both proposed diameter graphs contain three disjoint edges.
As in 1710 all diameters cross both XY and XZ. Thus A is
split into two blocks of three sites separated by X and
the consecutive pair Y,Z. Disjoint diameters cross, so
the matching joins corresponding positions in the blocks.
In particular there is no diameter triangle or four-cycle.

Write g=2 acos((D+1)/(2D)), h=2 acos(1/D),
γ=acos((3−D²)/(2D)). We have D<4/3. Indeed two disjoint
diameter lines make smaller angle at least g: the sum of
vectors oriented at that angle has length at most D+1
by the two cross lengths and absence of four-cycles.
The angle of either line with XY is at least γ by the
same argument using the bound two. Thus 2γ+g≤π; at
D=4/3 the increasing angles violate this since
cos γ=11/24 < sqrt(15)/8=sin(g/2).
In particular D(D−1)<1.

The six active unit disks therefore give six positive
short arcs in center order with only two supports at a
junction. Use the irredundancy proof of 1710: there are
no intermediate partners to delete, and D(D−1)<1 is the
needed size bound, not the weak gap. Each double uses
a successive pair in the same block, so there are at
most four. Four would give a contact in I to every
active site, impossible by
[1699](../n19-h9-six-diameter-endpoints-at-most-five-centers-1699/theorem.md).
Thus j≤3. The hull census of 1710 **before** its
transition-slot cut gives e≤9. Its diagonal, inactive
degree and order tests are independent of the gap; the
counts are printed in the hull-count line of its receipt.
Consequently t≤2.

## Minimum budget at full support

The following estimates also apply with one unsupported
site. Put B equal to the supported nonvertices together
with X,Y,Z. Its 13−t sites are exposed by unit disks
containing B: take supporting active disks and for each
of X,Y,Z take the opposite endpoint of an inactive unit
pair. Thus B is strictly convex with diameter one,
m≤π/(13−t)<3/10, and D+m<sqrt(3).

* The minimum pairs in B are polygon sides: the chosen
  unit outward normals differ by at most D+m, hence turn
  by less than 120° on their shorter interval. As in
  [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md),
  an intervening site on that portion of the intersection
  of all hull unit disks would see the chord at more than
  60°, impossible for a minimum.
* At most six minima join A to B, and none ends in X,Y,Z.
  Indeed for a minimum iW with i active, P a diameter
  partner and l=PW≤1, the angle between i−W and W−P has
  cosine (D²−l²−m²)/(2lm)>sqrt(3)/(2l). This gives angle
  PiW below 30° too, allowing at most one minimum per
  active vertex by ray separation. If W has an inactive
  unit neighbor R then angle PWR has cosine at least l/2
  by PR≤1. Thus angle iWR exceeds 90° and iR>1, impossible.
* There is no minimum inside A. Use the exclusive-partner
  test as in [1685](../n19-h9-seven-active-five-centers-1685/minimum.md).
  For endpoints (0,0),(m,0), a diameter partner Q exclusive
  to the first has abscissa at least (p+m²)/(2m), strictly
  above sqrt(D²−1/4) by the strict gap, so |Qᵧ|<1/2.
  An exclusive partner of the second would be too far
  from Q since 2 sqrt(D²−1/4)−m>D. A common partner
  R has abscissa m/2 and QR²≥2D²−Dm−D>1 (use
  D−1<p/2, D<4/3 and p>sqrt(3)m). This would force
  a diameter triangle. Thus the endpoints must share
  identical singleton partner sets, since two common
  partners give a four-cycle. Neither graph has two
  leaves at a common pivot.

At t=0 these give at most 13+6=19 minima, a contradiction.

## P₆: the nonexceptional two-junction test

If t≥1 then e≥8 and j≥2. Label A counterclockwise 0,…,5
with diameters 02,03,13,14,25, as in
[1473](../n19-h9-six-centers-path-at-most-one-junction-1473/theorem.md).
For this numbering, put one three-site block at 2,3,4
and the other at 5,0,1. Beyond the opposite matching,
the two extra edges must cross all disjoint matching
edges: they are between adjacent matching rows, one
between the first and second, one between second and
third by connectivity. They use distinct ends of the
middle matching edge by the degree bound, giving this
order up to reversing both blocks.

Take any two of the actual junctions, even when j=3.
Their indices (starts of successive pairs modulo six)
are in 0,2,3,5 since the other slots cross blocks.
Thus both are pivot flanks. Use just the local
nonexceptional certificates of 1473 for occupied pairs
03,23,02,35 or their reflections under i↦2−i on
junctions. This is its omitted-mask list 54,51,58,23.
The hypotheses are as follows.

1. Among center pairs at least one of 04,12,15,24,35
   is marked. Indeed there are at most six other marks
   by 1710: two among inactive sites and at most four
   active-to-inactive. No pair in a common block is
   marked. A possible mark 45 against 03 would require
   both diagonals 04,35 at diameter, impossible.
2. Every nonincident distance from the measured junctions
   to A is low, as is their mutual distance. The six-site
   chart uses D≤sqrt(2), m≤1/2 and m≤50(D−1)/43,
   all supplied by our D bound, the inactive unit square
   as in 1710 and D>1+sqrt(3)m/2 by the strict gap.
   The two actual flanks have precisely the stated
   bisector signs since their other intersections are
   farther than one from their pivots.
3. The containment test needs a strict hull site outside
   the active hexagon but within all six disks: X is
   such a site. No exceptional support test (mask 45)
   is used. The six- and seven-rank cell tests in 1473
   require eight other nonvertices low to both measured
   sites and within one of all active vertices. This
   holds without any prescribed support, including if
   another is a double. No spoke at an unmeasured center
   is used by these charts.

This transfers the two-junction contradiction, not the
original theorem assuming six spoke centers.

## P₄ + P₂: five line directions

Here three disjoint diameters have only one extra
diameter among their ends. Both inactive unit lines
must be included. Put ω=angle YXZ<π/3. No diameter
direction modulo π is inside the ω sector: the diameter
crosses both positive segments XY,XZ, and the difference
of the crossing points has strictly opposite coefficient
signs in the basis of the two rays. Therefore the two
inactive lines are consecutive in this sector of the
cyclic order modulo π. The two adjacent gaps cost at
least γ each. Of the other two gaps, both joining
diameter lines, one costs at least g and the other at
least h since at most one pair has an extra diameter
between its endpoints. This is the argument of
[1653](../n19-h9-seven-active-four-directions-1653/theorem.md)
with the additional mandatory gap, yielding
```
                  2γ+g+h+ω ≤ π.
```
Hence **m<1/7**. Otherwise D>9/8 by the strict gap,
and ω≥YZ≥m. At D=9/8 one has γ>.690, g>.669 and
h>.951: for angles .690,.669/2,.951/2 respectively
the lower bounds 1−x²/2+x⁴/24−x⁶/720 on their cosines
exceed 111/144,17/18,8/9 respectively. Thus the left
side is above 3+1/7=22/7. Also D<8/7 by the same
inequality dropping ω and the endpoint evaluation in
1653.

Suppose t=1, with unsupported site T. At most three
minima touch T. Here are the substitutions in 1434.
Mixed minima to nonvertices form a matching by the
inactive-witness argument of
[1674](../n19-h9-seven-active-six-centers-force-matching-1674/theorem.md).
Both uses of an intervening contact have X or Y in
each open chain of every diameter, and the opposite
site lies in every hull disk, globally strict and low
to T. The extra inactive vertex Z does not alter either
normal argument. For the unsupported degree proof
(part 3 of 1434) treat **all** members of B as supported,
using their specified disks. Their unit contact vectors
translated to T have lengths at least 1−m and their
centers are pairwise within D. For the angular cells
when there is no active neighbor, all chosen neighbors
lie in each such disk. With an active neighbor the cells
are used only among three B-neighbors, all of which are
also within one of its diameter partner. These are
precisely the two cases of that proof with no extra
exposing vector needed. Its D≤1.2 bound holds.

At most eleven of the twelve polygon sides of B are
minimum, since the shorter chain by edge count between
X,Y has at most six sides. Thus 20≤11+6+3 forces
equality. The eleven minimum sides make a path indexed
0,…,11, and every active vertex has a minimum neighbor
in B. At position 5 a site is within at most six path
edges of every B-site. It cannot be X,Y,Z since each
has a unit neighbor in B. Nor can it have any active
support: it reaches that support via its minimum
neighbor within seven steps, contradicting 7m<1.

## Two unsupported sites

For P₄ + P₂ at t=2 we have exactly nine marks and three
doubles. With x=4 and nine marks, the four labels in
the “one” rows of 1710 are **all** such hull labels:
the pre-cut hull count at (4,9) is four. No use is made
of its weak-gap deletion of flank slots. Rather, among
four same-block slots, three occupied ones must include
at least one of the two listed bases. Use the exact
one.cpp chart of 1710 with the weak-gap lower bound
on low lengths **removed**. It uses just that one real
base junction and the nine hull sites. The strict gap
is not added to the test; all squared lows are clipped
only to [1/16384,1]. Both modes and sides and all other
operations remain the same.

Replay with assertions enabled:
```sh
g++ -std=c++20 -O3 one.cpp -o one
./one | diff -u replay.txt -
```
There are 3,600,293 terminal primary boxes and zero open.
This is the only new interval computation.
