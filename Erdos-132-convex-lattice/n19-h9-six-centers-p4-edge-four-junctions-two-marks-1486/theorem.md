# Four junctions on the path-plus-edge graph force two center marks

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, let H be the nine strict hull vertices, C
the six second-length spoke centers and suppose the induced diameter
graph on C is P₄ plus P₂. Suppose exactly four junctions of the six
center disks are occupied. Then **at least two pairs in C have the
second length**. No vertex in H−C with zero diameter partners in C
can have that length to more than one center.

This is a necessary condition and does not exclude four junctions.
The case of five or more was excluded in
[1480](../n19-h9-six-centers-p4-edge-at-most-four-junctions-1480/theorem.md).
We use its normalization and setup: D is the diameter, the second
length is one, the minimum is m. A unit H-pair is a mark and a unit
pair from H to the other ten sites I is a spoke. Write V=H−C.
Label the centers P₀ through P₅ in counterclockwise order with
diameters 02,03,14,25. Only 04,13,15,24,35 can be marked on C, by
the strict diagonal sum test of 1480. Call the first four ordinary.
Reflection relabels i to 2−i modulo six. For K the intersection of
the six closed unit disks let X_i denote the junction of arcs i
and i+1; reflection takes its index to 1−i. The two indices whose
junctions are not in I are the gaps. If t sites in I have no spoke,
there are 14−t spokes, hence e≥6+t marks by richness. I-pairs are
below one; each center has at least one supporting contact from I.

## Multiple gaps and an extra measured junction

Let W consist of noncenters on the union of the two open gap chains
on H. For T in V−W, K lies in T's open unit disk. Indeed the proof
of [1405](../n19-h9-four-second-pairs-seven-center-gap-localization-1405/theorem.md)
works with any number of gaps provided each center arc contains
a specified contact strictly inside T's disk. Here use all I-sites
with spokes, including open-arc contacts. If a point of K is at
least one from T, perturb T slightly away from it to make this
strict while preserving the order and all specified inequalities.
Intersect K with the new disk. Every old arc retains positive
length near its specified contact even when both its ends were
vacant. The new arc has positive length by joining a nearby
interior point to the point now outside the disk. The arc order
still follows center order by the exposing normals as in 1405.
Since every occupied junction retains its adjacency, the new disk
must have entered at a gap, a contradiction.

Consequently each diameter partner of T has at least two diameter
partners in C, by the projection in
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md).
Indeed a partner with none belongs to K, and with one its unit
projection from that center belongs to K since D(D−1)<1, but is
at least one from T. Also T has no mark to a vertex in K.
Here D≤sqrt(2) already follows from the two disjoint diameters
14,25 with all four cross lengths at most one.

A vertex Y in V without a diameter partner in C belongs to K.
If marked to two or more centers, it must be exactly a gap
junction with exactly its two contacts: all arcs are positive
and short in cyclic order, each circle contributes only one
arc, and Y cannot equal a junction occupied by an I-site.

**Transfer.** Such a Y is impossible whenever there is an
ordinary mark. Count Y just for measurement as a fifth junction.
It is low to the other four measured junctions since Y has no
spokes; all its nonincident center distances are low. The
junction orientations, contact exclusions and pivot projection
formulas are unchanged. Thus the ordinary local certificates of
1480 apply: after orientation to 04 or 13 marked, use the
four-junction words of
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
if the one remaining gap is 4 or 5, and the ordinary chart of
1480 otherwise. At least one pivot junction is measured, so
the same bound on m applies. Those tests require only the stated
center and junction distances, not five actual I-junctions.
No spoke count or minimum incidence is transferred by this step.

## Sparse incidence census

Suppose at most one center mark. In `masks.py` place center 0
first, choose the three V positions among the other eight,
and assign the remaining centers in order. Enumerate additional
diameters incident to V recursively, requiring disjoint diameters
to cross and allowing a stop at each node. Reject any intermediate
center in the diameter fan at any vertex, as in 1435. Try all
mark sets of size at least six with at most one center mark.
Against a disjoint noncrossing diameter a mark forces both
diagonals to be diameters, and two noncrossing disjoint marks
require at least one diameter diagonal, by strict diagonal sum.
For every gap pair impose the preceding localization, projection
and contact tests, reserving the transfer for later.

There are 1,856 diameter assignments before the fan test. On all
retained graph-mark-gap assignments the checker verifies:

* no diameter triangle or four-cycle; each open chain of every
  diameter contains a center;
* the gaps are not 2 and 5 together, so at least one center pivot
  (0 or 2) has an occupied flank junction (X₂ or X₅);
* e=6 or 7.

Both flanks 23,50 are shorter than one by the possible center
marks. For a flank of length x the nearest distance from the
pivot to the two flank disks together is
```
            w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4),
```
attained uniquely at the near junction. The occupied one gives
m≤w(x)<w(1). The four-diameter-directions argument of
[1441](../n19-h9-six-center-vacancy-path-perimeter-excluded-1441/theorem.md)
uses only this induced graph for D<1.2 and xy≥D(D−1), with
x,y the two flank lengths. Hence
```
   D²−1>m²+sqrt(3)m,    D>1+.86m,    m<.23,    D+m<sqrt(3).
```

## Six marks: no minimum diagonal

Only here use full support: e=6 forces t=0. Let A be the
diameter-active vertices, Z=H−A, and J the polygon on I∪Z.
It is strictly convex by the supporting disks at I and global
exposure at Z. Every distance touching J is at most one.
Use the local strict-gap tests of 1435 and 1441, including
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md):
minima inside A are among the H-sides with identical singleton
diameter neighborhoods (call this list M₀); mixed minima from A
to J form a matching. An inactive target is a hull neighbor.
A diameter leaf with a mixed target in I has that target on the
open arc of its sole partner. These are local tests: the strict
gap, bounds on m,D, triangle and four-cycle exclusions, the
two open-chain conditions and support of I were just verified.
They do not require five occupied junctions.

For a minimum diagonal in J **both ends must be inactive and
unmarked**. Indeed every I-site or marked inactive site has a
unit supporting disk centered at some hull vertex P, since all
J-sites lie within one of P. At two such sites at distance m the
outward unit normals differ in norm by at most D+m<sqrt(3).
If only T is so supported and S is inactive, a globally exposing
unit normal n at S satisfies
```
               n·(T−P)=n·(S−P)+n·(T−S)>−m,
```
since P differs from S. Either way the two normals are separated
by less than 120 degrees. Along the corresponding shorter turn
of the boundary the directed sides lie in that sector rotated by
a right angle. Any intermediate vertex therefore sees the two
endpoints at angle greater than 60 degrees, impossible for a
minimum pair by the cosine rule. Thus such a minimum is a side.

The checker verifies at most one unmarked inactive, so there are
no such diagonals. It gives 1,974 assignments with M₀ empty and
288 with a single pair; no others. Counting minima gives
```
              20 ≤ |M₀| + |A| + |J| = |M₀| + 19.
```
Thus the M₀ pair is present, every A vertex has a mixed minimum
and every J-side has length m. For the occupied center pivot
we now have w(x)=m by uniqueness. The other pivot also has a
mixed minimum to a site in K so w(y)≤m. Hence x≥y, giving
x≥sqrt(D(D−1))>2m since .86(1+.86m)>4m for m<.23.

For every singleton M₀ the checker verifies the common diameter
partner is in C and at least one of the leaves has no inactive
hull neighbor. Thus at least one of the two distinct mixed targets
is in I. Apply the linked-pair strip proof and consequence 2 of
1441: the targets are a side of J and w(x)=m, x>2m force this
side longer than m. The one-gap argument there to forbid two
inactive targets is not used: the direct adjacency check has
already excluded them. This contradicts saturation.

## Seven marks: four disjoint rows

No support assumption beyond the defining spokes of C is used.
The checker verifies one center mark and the following rows.

* 102 assignments have an ordinary mark and an extra measured
  junction in V, excluded by transfer.
* 42 have just 35 marked in C and gaps (0,3),(0,4),(1,3) or
  (1,4). Reflect to make 0 a gap and use X₁,X₂,X₅.
* Four have 13 or 15 marked and gaps (0,1). Reflect to 13
  and use X₂,X₃,X₄,X₅.
* Four have only 35 marked in C and gaps (0,1). The checker
  verifies, up to reflection, a T in V with just 3 as center
  diameter partner and marked to 2 and 4. The mirror chart
  `sole.cpp` of 1480 uses precisely X₂,X₃,X₄,X₅ and
  P₀,P₂,P₃,P₄,P₅,T; it uses neither X₁ nor P₁. Its conditions,
  including T5≤1 and the strict lows to T from I, all hold.

For row two, `chart35.cpp` uses x=23, q=01 and
```
  P₂=(−x/2,0),    P₃=(x/2,0),    P₀=(0,sqrt(D²−x²/4)),
  a=(D²−1)/(2x),  P₅=(a,sqrt(D²−(a+x/2)²)).
```
Indeed P₅ is above 23 with distances D,1 to 2,3, and 0≤a≤2.
With u=(P₂−P₀)/D, R a positive quarter-turn and b the half-angle
sine of angle 102,
```
          P₁=P₀+q((1−2b²)u−2b sqrt(1−b²)Ru).
```
The turn is clockwise by hull order, acute since 12≤1<D.
Use slots 6,7,9 for X₂,X₁,X₅ and omit P₄. All remaining
pairs except the three displayed-site diameters 02,03,25, mark
35 and six junction contacts are low.

For row three, `chart13.cpp` uses the 1480 ordinary mode 0
coordinates unchanged, with **both** X₀ and X₁ omitted; at
primary stage use X₂ and X₃, then extend by P₅,X₅,X₄. All
nondiameters except indicated contacts are tested, with center
pairs listed as low only when certified below one.

Both charts use the junction formulas, seven-rank test and dyadic
interval conventions of 1480: units 2^(−34), signed 128-bit
products, corrected integer square roots, positive divisors.
Use 1≤D≤1.415, 1/128≤m≤min(1/2,50(D−1)/43), x,q in [1/128,1],
half-angle sines in [0,.708] (slack at rounded endpoints), and
extension z=05/(2D) in [1/512,1/2]. The rank test bounds the
least squared rank by the least of the m² and listed upper
endpoints. Six times bound the next by the minimum of one,
four times this bound and the upper endpoints of all listed
intervals starting strictly above it. Reject if a listed minimum
exceeds the final bound or four times the final bound is below
one. This uses the rich factor-two rule of 1430.

Bisect four primary variables together to depth 11 for 35 and
12 for 13. For 13 at depth j≥7 test z by bisection through
depth j+1, rejecting on extension only if every z trial fails.
All child boxes are closed. With GCC C++20 and Python 3,
assertions enabled:
```sh
g++ -std=c++20 -O3 chart13.cpp -o chart13
g++ -std=c++20 -O3 chart35.cpp -o chart35
(python3 -B masks.py && ./chart13 && ./chart35) | diff -u replay.txt -
```
The two new charts have 10,810,217 primary leaves and none
unresolved. Thus at least two center pairs must be marked.
At least one is ordinary, so transfer also proves the second
conclusion.
