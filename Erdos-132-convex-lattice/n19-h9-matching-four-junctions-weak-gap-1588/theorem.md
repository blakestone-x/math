# A perfect matching with fourteen spokes requires the weak gap

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, take nine strict
hull vertices, exactly six second-length spoke centers and
a perfect matching in the diameter graph induced by the centers.
If there are fourteen spokes, then, normalizing the second
length to one, the diameter D and minimum m satisfy
```
                      D²−1 ≤ m²+sqrt(3)m.
```
Equivalently the result applies to four occupied junctions
and full support. In particular it applies to **six unit hull
pairs** in this matching branch. It does not exclude the weak
case, fewer spokes, or other center graphs.

## Setup and local tests

Use H for the nine strict hull vertices, C for the six centers,
V=H−C, and I for the ten remaining sites. A mark is a unit pair
in H; a spoke a unit pair between H and I. Let K be the
intersection of the six closed unit disks at C. Use the setup of
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md):
all distances touching I are at most one, pairs within I are
below one, the arcs of K are positive and short in cyclic
center order, and a double contact of an I-site is exactly a
junction between consecutive centers. With j occupied junctions
and t unsupported I-sites the spoke count is 10−t+j.
By 1430 and [1457](../n19-h9-six-centers-five-junctions-pivot-required-1457/theorem.md)
we have j≤4. Thus fourteen spokes mean j=4, t=0.
Every nondiameter length occurs at least twenty times, so
there are at least six marks; conversely exactly six marks
require fourteen spokes.

The matched diameters in center order are 03,14,25 by crossing.
As in [1442](../n19-h9-six-center-vacancy-matching-weak-gap-1442/theorem.md),
each smaller line angle between two matched diameters is at least
δ=2 acos(1/D): the sum of the suitably oriented diameter vectors
has norm at most two by the two cross distances. Three such
lines modulo π give p=D²−1≤1/3.

Assume for contradiction p>m²+sqrt(3)m. Thus
```
     m < sqrt(3/4+p)−sqrt(3)/2 < 7/40,   D+3m<sqrt(3).
```
For the first numerical bound substitute m=7/40 in m²+sqrt(3)m
and use sqrt(3)>1.732. For the second use D<1.16.

Let A be the diameter-active hull vertices, Z=H−A and z=|Z|≤3.
The polygon J on I∪Z is strictly convex: its I-sites are exposed
by their unit disks and Z-sites globally exposed. All its sites
are within one of every hull vertex. A mixed minimum joins A to
J. Write B for the pivots (vertices with two center diameter
partners), b=|B|. They belong to V, since each center has just
one matched center partner.

We use the following local facts of
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md),
[1434, part 2](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
and 1442's strict ledger, **not** the one-gap diagonal test or
its five-single count. Their geometric hypotheses hold: each
diameter has a center in both open hull chains by a disjoint
matching edge crossing it. A diameter triangle would have to
meet each matching edge (a disjoint segment cannot cross all
three sides), hence consist of centers, impossible. A diameter
four-cycle violates crossing. We have the strict gap, D<1.2,
m<.175 and D+m<sqrt(3). In particular:

* Minimum pairs within A are hull sides between vertices with
  identical singleton diameter neighborhoods. Their count k is
  at most 3−z−b: each nontrivial component is a path of leaves
  with one common partner, containing at most one center as
  justified below.
* Mixed minima form a matching. For targets in I this is 1434;
  the inactive-neighbor argument at the end of 1435 covers Z,
  and the strict cone at an active vertex applies to both sorts.
* A mixed minimum from outside B to I needs a single contact.
  For a leaf use 1434. For a nonleaf each support must be a
  diameter partner by the support test of 1435: otherwise that
  support would be adjacent by diameters to every partner,
  yielding a four-cycle through two of them.

For the first charge, any center among the
leaves must have its **matched center** as sole partner, so when
the common partner is not a center there are no centers in that
path. In either case the path has at least as many active
noncenters outside B as edges. A cycle of such sides is impossible
since it would require every hull vertex to have the same sole
partner.

Let r count the active vertices missing mixed minima. With
six singles (10−j), at most b junction targets and z inactive
targets, we have
```
                  9−z−r ≤ 6+b+z.                              (1)
```

## Minimum diagonals with two vacant junctions

Let L count the J-sides longer than m and d the minimum
diagonals of J. Counting all minima gives
```
   20 ≤ k+(9−z−r)+(10+z−L)+d,
   r+L ≤ k−1+d ≤ 2−z−b+d.                                    (2)
```

We give the normal argument in detail. At two vertices of J,
suppose chosen outward supporting normals make an angle less
than 120°. The corresponding shorter normal turn traces one
of the two polygon chains between the vertices: follow the
cyclic order of edge normals through the vertex cones, taking
only the necessary part of the first and last cones. All directed
edges of that chain lie in a sector of this same width rotated by
a right angle, choosing the traversal accordingly. They project
to more than half their lengths on its bisector. Also the two
successive chord vectors through any intermediate vertex are
in this sector, being sums of such edges. Thus the intermediate
vertex sees the endpoints at an angle greater than 60°. For a
minimum pair this is impossible by the cosine law. Consequently
the ends of a minimum diagonal must have **all** choices of
supporting normals at angular separation at least 120°.

Both ends must therefore be unmarked members of Z, as in
[1486](../n19-h9-six-centers-p4-edge-four-junctions-two-marks-1486/theorem.md).
Indeed each I-site or marked inactive has a unit supporting
disk centered at a hull vertex. At a minimum the two such
outward normals differ by at most D+m. If just X has such
a disk at P and T is inactive, its globally exposing unit
normal n gives n·(X−P)>−m, since n·(T−P)>0.

**A lone insertion costs a side.** Suppose TS is a minimum
diagonal and T has neighbors X,Y in I on J. If both adjacent
edges have length m, the supporting unit normals at X,Y
differ by at most D+2m<sqrt(3). The shorter turn must contain
T: the complementary chain has at least ten edges and would
give XY>5m, whereas XY≤2m. A globally exposing normal at T
is on that shorter normal arc. But a globally exposing unit
normal at S is within 120° strictly of both endpoint normals,
by the same dot-product argument since SX,SY≤2m<1/2.
It is therefore within 120° strictly of every direction on
the shorter arc: otherwise the antipodal closed 120°-wide
forbidden arc would have to fit strictly between its endpoints.
This contradicts the diagonal. Hence at least one of XT,TY
is longer than m.

If z=2 and d>0, the two inactive vertices are nonadjacent and
both lone insertions. They cost distinct sides. Then d=1 and
L≥2, impossible in (2).

## Three inactive vertices

Suppose z=3. By (2), d≥1+L. First suppose d=1, so L=0.
Neither endpoint can be a lone insertion. Since there are
only three insertions and the pair is not adjacent, they must
occur as X,T,W,S,Y with X,Y in I and T,W,S inactive.
Then XY≤3m using the diagonal TS. The normals at X,Y differ
by at most D+3m<sqrt(3); the shorter turn cannot use the
complementary nine edges since XY≤3m. Thus angle TWS
exceeds 60°, impossible.

If d≥2, all three inactive vertices are unmarked. At least
six marks therefore lie in C. A consecutive center pair
cannot be marked: against the disjoint matching diameter
on the remaining two vertices (for 01 use 25), both diagonals would need to be diameters by strict
diagonal sum, and neither is. Thus all six step-two pairs
are marked.

As in [1422](../n19-h9-six-centers-sixteen-spokes-excluded-1422/theorem.md),
the alternating triples form two concentric equilateral
triangles: the orientation-preserving isometry matching them
cannot be a translation by crossing, so is a rotation, and
the equal displacements force its center to be the common
circumcenter. The configuration of centers and K is invariant
under a third-turn. We do not assume full junction occupancy.

Every member of V lies in K but outside the center hexagon.
Choose a center side AA′ with K extending strictly beyond
its supporting line. Let B,B′ be the matched partners in
corresponding order, hence also a side. The pairs AB′,A′B
are marked. The swapped radii make BB′ parallel to AA′,
since B,B′ are reflections in the perpendicular bisector
of AA′. The junction of K at BB′ lies on the left of
directed BB′ in counterclockwise order, by center arc order.
It is the unique maximizer on K in the outward normal of
AA′: this is the inward normal of BB′, and already the
intersection of the two disks at B,B′ has this unique maximizer
by symmetry and the unit circle equations. So it lies strictly
beyond all of C in that direction. If occupied, the site would
be globally exposed, since every other site outside C belongs
to K, impossible for a site of I. The two third-turn images
are likewise vacant. This contradicts j=4 and settles z=3.

## Perimeter contradiction

We now have z≤2 and d=0. From (1) and (2),
```
             3−2z−b ≤ r ≤ r+L ≤ 2−z−b.
```
Thus z≥1. For z=1 both bounds coincide; for z=2 the upper
bound is nonpositive. In either case L=0 and r≤1.

Let Q be the convex polygon on the centers with mixed minima.
At least five centers qualify. Its perimeter is at most
per(J)+6m≤18m. Indeed on each outward normal interval of
Q, of width 2a_i, compare that vertex's support function
with that of its fixed mixed neighbor in J. Integrating the
difference bounds the contribution by 2m sin a_i. The a_i
sum to π and there are at most six, so their sines sum to at
most three by concavity (pad with zeros). Use the perimeter
support integral as in 1442 and per(J)=(10+z)m.

But Q contains two complete matched diameters. If their
smaller line angle is α, the perimeter of the quadrilateral
on their ends is at least
```
  2D(cos(α/2)+sin(α/2)) ≥ 2(1+sqrt(p)).
```
Indeed its two pairs of opposite sides bound the norms of
the sum and difference of the two diameter vectors by the
triangle inequality. The expression increases for δ≤α≤π/2.
Perimeter is monotone under inclusion. Finally, for
0≤w≤1/sqrt(3),
```
  2(1+w) > 18(sqrt(3/4+w²)−sqrt(3)/2).
```
The difference is concave and positive at both endpoints:
at the upper one use 1/sqrt(3)>23/40 and the bound 7/40
above. Taking w=sqrt(p) contradicts the upper bound 18m.
This proves the stated weak-gap necessity.
