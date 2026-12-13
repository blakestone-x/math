# Five diameter endpoints: an eight-site cell and 25 necessary hull assignments

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose there are
nine strict hull vertices and exactly five diameter endpoints.
Normalize the second length to one. Write D for diameter and m
for minimum. Then either
```
                 D²−1 ≤ m²+sqrt(3)m                     (weak)
```
or some nonvertex has no unit contact. There are at most 25
dihedral assignments of diameter and unit hull pairs passing
the tests below, each with at least eight unit hull pairs.
The degree profiles are P₃ + P₂ (16 assignments) and P₅ (9).

This does not exclude these assignments. The proof does not
require that all diameter endpoints have nonvertex contacts.

## Two crossing inactive chords

Write H for the strict hull vertices, A for the five diameter
endpoints, B for the fourteen other sites and I for the ten
nonvertices. Let G be the diameter graph, M the unit pairs in H,
and L the unit pairs in H minus A. Every distance from a site
in B is at most one, so any unit pair inside B has both ends
strict by strict convexity of squared distance. These pairs
are exactly L. All lengths but D occur at least twenty times
by the planar diameter bound.

By the [cover bound](../n19-nine-core14-unrestricted-1024/README.md)
L is nonempty, and by
[1228](../n19-h7-active-centers-1228/theorem.md) it is not
a star even allowing isolates. Every edge of L crosses every
diameter, since otherwise both diagonals in that quadrilateral
meet B, contradicting strict diagonal sum. Hence L is bipartite.
So L contains two disjoint edges, necessarily crossing each
other. On four vertices there is no four-cycle of L since its
two pairs of disjoint edges cannot both cross. Thus |L|=2 or 3
and all four inactive hull vertices are incident. The diameter
graph is a forest: across a fixed edge of L its edges join two
ordered blocks of A, with disjoint edges crossing, so sorting
by one endpoint then the other gives two nondecreasing indices.
Each new edge introduces a new endpoint. Hence |G|=3 or 4.

A unit pair touching I is a spoke to A. Each inactive site has
at most two unit neighbors in A by 1228. If an inactive vertex
b has an L-neighbor c of L-degree two, b has at most **one**
active unit neighbor: two would place c between them in b's
fan by the middle-neighbor proof in 1228. The other L-neighbor
of c is within one of both active neighbors and hence strictly
within one of c, impossible. Here the short unit circle arc
between the active neighbors lies strictly inside that unit
disk away from its endpoints, by the positive dot-product
inequality on the circle.

## Slots

Write j for nonvertices with two spokes, t for those with none.
Then
```
                j ≥ 10−|M|+t.
```
Every spoke crosses each edge of L: among its four endpoints
with that edge only one is active, so both are diameters of
that four-set. Thus a double's two supports are on the same
open side of each L-edge. Their mutual distance is below one
by strict diagonal sum against an L-edge. The same support
pair cannot give two doubles, since the common unit circle
points would be more than one apart.

Delete the leaves intermediate in each diameter fan as in
[1710](../n19-h9-six-diameter-endpoints-strict-gap-1710/theorem.md).
The proof that these are leaves and their disks strictly
redundant uses just crossing and the positive dot-product
bound with the two outer partners. In a star only the two
surviving leaves could give a double together; they are
consecutive in the reduced three-letter order.

Otherwise there are two disjoint diameters. As in
[1714](../n19-h9-six-endpoint-full-support-excluded-1714/theorem.md),
their lines and one edge of L imply D<4/3: there is no
four-cycle of diameters, and the inactive endpoints of
the third segment are within one of all sites. Thus
D(D−1)<1, and the reduced active disks have positive
arcs in cyclic order by 1710. This uses only that each
remaining vertex has a remaining partner and the reduced
graph has maximum degree two. All B belong to the disks,
ensuring nonempty interior (fourteen collinear sites would
have at least thirteen lengths). So a double uses a pair of
successive survivors in this case too.

Let S be the successive pairs meeting the same-side tests.
Remove the pair of remaining partners at each reduced
degree-two pivot to get K. Under the weak gap no such
flank in S can be occupied, since for its length f<1 the
contact would be at distance
```
     w(f)=sqrt(D²−f²/4)−sqrt(1−f²/4) < w(1) ≤ m
```
from the pivot by bisector heights (the sum is above one).
Thus j≤|S| always and j≤|K| in the weak gap.

## Incidence ledger

Enumerate A containing 0 in cyclic order 0 through 8 and
all three- or four-edge G on it without isolates. Test
the stated L possibilities, then all remaining mark subsets
with |M|+|S|≥10. For every disjoint noncrossing pair from
G,M impose strict diagonal sum: two diameters impossible,
diameter and mark need both diagonals diameters, two marks
at least one. Apply the inactive degree restrictions above.
Identify assignments only under shifts and reversal of all
nine letters. The result, by sorted positive degree list of G,
is:
```
        profile       all     |M|+|S|≥11     |M|+|K|≥10
        11112          56          16             16
        11123           2           0              0
        11222          30           9              0
```
In particular no star survives. The last column is contained
in the preceding one as actual lists. The 25 printed rows
show G,M,L,S,K (each by digit pairs, dash for empty), then
the applicable tests: “weak/unsupported” means both count
tests pass, not that either condition is realizable. It
remains to exclude a strict gap together with full support.

## The equality budget

Suppose the gap is strict and t=0. Each B-site is exposed
on the intersection of the nine closed unit disks at H:
the ten nonvertices have supports and the others have
L-neighbors. Thus B is a strictly convex fourteen-gon of
diameter one; m≤π/14<1/4 by perimeter. We have D<4/3 by
the nonstar property.

Apply the minimum bounds of 1714 with these counts. To
make the transfer explicit:

* Within B the unit support normals at endpoints of a
  minimum differ by at most D+m<sqrt(3); the short turn
  is below 120 degrees, so an intervening point would
  see the chord at more than 60 degrees. There are at
  most fourteen minima, all sides.
* Within A the exclusive-partner argument of
  [1685](../n19-h9-seven-active-five-centers-1685/minimum.md)
  uses the strict gap, D<4/3, m<11/42 and absence of
  diameter triangles and four-cycles. Only leaves with
  identical partners can be at m. In each of the three
  profiles there is at most one such pair.
* From A to B the strict 30-degree cone at any active site
  gives at most one minimum there. Its other end cannot be
  an inactive hull vertex, by the obtuse-angle argument of
  1685 with any incident L-edge. At a leaf the mixed
  neighbor must have the leaf's diameter partner as its
  only support. As in 1714, use the projection argument of
  [1674](../n19-h9-seven-active-six-centers-force-matching-1674/theorem.md)
  on **all** hull disks. Each open hull chain of every
  diameter contains an end of a fixed L-edge; its opposite
  end is a disk contact within one of all hull sites and
  low to every nonvertex. These are exactly the intervening
  normals used in the proof of the inactive-contact lemma;
  further inactive hull letters do not remove those normals.
  The projection bounds use the strict gap, D≤4/3 and the
  absence of diameter triangles and four-cycles, not the
  number of active sites.

Since 14+1+5=20, equality holds throughout. All sides of B
have length m, so m≥1/7 along the shorter side chain of a
unit chord. Let P,Q be the two minimum-separated leaves
with partner O. Their mixed minimum neighbors U,V lie on
the unit circle at O. They are distinct by the matching
argument of 1674 (or the 30-degree cones at the mixed
end relative to the same partner ray).

By the equal-chord argument in 1714, UV is a side of B:
the turn from each leaf ray to its mixed neighbor has the
same unsigned size α with
```
        4D sin²(α/2) = m²−(D−1)² < m²/4.
```
For β=2 asin(m/2) the leaf rays differ by less than β,
and α<β/2. Only opposite outward turns can separate U,V
by at least m. Their separation in angle is less than 2β;
there is no intervening B-site in the short disk cap at O
(each half-cap is within distance less than m of its
nearer endpoint, as in
[1650](../n19-h9-seven-active-full-support-weak-gap-1650/theorem.md)).
Thus UV=m and the equal chords PQ, UV have the same
bisector ray. Take coordinates with
```
 O=(0,0),   c=sqrt(1−m²/4),    U=(m/2,c),    V=(−m/2,c),
 P=(m/2,c+m),   Q=(−m/2,c+m).
```
The mixed minimum neighbor Z of O is then (0,m):
membership in the unit disks at P,Q requires height at
least m, and OZ=m.

## The eight-site obstruction

Both neighbors of Z on B have positive vertical displacement
from Z by the same two disks. Their rays from Z are separated
by at least 60 degrees by minimum separation. One ray is
within 60 degrees of a horizontal direction; reflect the
whole cell if needed, relabeling the two ends of each chord,
so it is within 60 degrees of the positive horizontal. This
gives a neighbor Y of Z. Let W be the neighbor of U other
than V. The segment VU is a polygon side with Z below, so
W is strictly below that side. Its ray from U makes at most
120 degrees clockwise from the positive horizontal since
VW≥m. These neighbors are distinct from each other and
from Z,U,V since UZ=VZ≥c−m>2m, and are inactive. Thus
for half-angle sines a,b,
```
    W=U+m(1−2a²,−2a sqrt(1−a²)),    0≤a≤7/8,
    Y=Z+m(1−2b², 2b sqrt(1−b²)),    0≤b≤1/2.
```
The first upper bound rounds sqrt(3)/2 upward.

The checker bisects these parameters and m in [1/7,1/4].
All distances from W,Y to the six displayed sites and
each other are between m and one. Retain only squared
intervals with upper end strictly below one. Include
also m², 2m² (from PV) and UZ², all necessarily low.
Eight disjoint intervals require eight low distances,
impossible. The scan selects intervals by increasing upper
endpoint, accepting each with lower endpoint strictly
above the last selected upper endpoint. Sixteen slots
suffice for the 3+12+1 intervals.

Dyadic endpoints use scale 2^34, with lower and upper
rounding by signed shifts and negation, widened products
and exact integer correction of square-root estimates;
the left end for m is rounded down. Children are closed
and cover the parent. There are 460 bound leaves and
2,075 palette leaves with none open. This proves the
stated exclusion independently of the detailed positions
of the inactive hull chords.

Run `python3 masks.py` with assertions, then
`g++ -std=c++20 -O3 cell.cpp -o cell && ./cell`.
Compare concatenated output with `replay.txt`.
