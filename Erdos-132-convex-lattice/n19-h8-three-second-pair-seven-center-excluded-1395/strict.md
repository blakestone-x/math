# Seven centers at eight active hull vertices: a strict diameter gap is impossible

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 suppose all eight strict hull vertices
are diameter-active and exactly three pairs between them have the
second length. Normalize that length to 1, and let D be the diameter
and m the minimum. In the fully supported seven-center row of the
[occupancy reduction](../n19-h8-three-second-pair-seventeen-spoke-nonmatching-eight-center-excluded-1389/theorem.md),
```
                      D²−1 ≤ sqrt(3)m+m².
```
This does not rule out the row when the inequality holds.

## Graphs and minimum counts

Label the hull H cyclically 0 through 7, with C={1,...,7} the
centers, so 0 alone has no unit contact to the eleven non-hull
sites I. As in 1389, all eleven are strictly convex on the boundary
of K, the intersection of the seven unit disks. Six consecutive-
center junctions are occupied; five sites are singles on open arcs.
Inner distances are below one, all distances to I at most one,
and m<π/11. Every nondiameter length has at least twenty pairs.

Let N(i) be the diameter neighborhood. The checker generates
every graph in increasing edge order with disjoint edges crossing,
all vertices active, at most two neighbors in C per vertex and
no intermediate neighbor in C in radial order (the fan condition
of 1389). Exclude a matching by
[1384](../n19-h8-three-second-pair-seventeen-spoke-matching-excluded-1384/theorem.md).
The resulting 80 labeled graphs have no triangle, four-cycle or
diameter on a side of the C polygon. A hinge here means a hull
side whose endpoints have identical singleton diameter
neighborhoods. There are 37,20,23 graphs with respectively
zero, one and two hinges, and no others.

Suppose to the contrary
```
                      p=D²−1 > sqrt(3)m+m².                    (1)
```
Use the local strict-cone estimates of
[1371](../n19-h9-three-second-pair-eight-center-full-support-reduction-1371/theorem.md).
They apply under (1), m<.315 and the same triangle and four-cycle
exclusions. In particular:

* A minimum pair within H is a hinge, by the radius-D normal
  test and exclusive-partner argument.
* Each i in H has at most one mixed minimum to I by the open
  30-degree half-cone about any diameter. Vertices sharing a
  diameter partner cannot use the same mixed minimum site, by
  the reverse cone at that site. Diameter partners cannot share
  either, since 2m<D.
* If i has mixed minimum Y then each supporting center c of Y
  must be in N(i) or in N(v) for every v in N(i), by the
  projection margin test. It cannot be i.

There must be mixed minima: otherwise at most sixteen minima in
the strict eleven-gon I and two in H would suffice as an upper
bound. Hence D≤1+m and the unit normals supporting the endpoints
of an inner minimum differ by at most D+m<sqrt(3). By the
[normal test](../n19-h9-at-least-two-second-pairs-1325/theorem.md)
such a pair is one of eleven consecutive sides. There must be
a hull minimum too, since 8+11<20.

## Three disjoint diameters

For every graph with a hinge, the checker verifies the existence
of three disjoint diameters inducing at most four edges on their
six ends. For a pair of disjoint diameters at smaller line angle
θ, their vectors oriented to this angle sum to a vector of
length 2D cos(θ/2). The same sum uses two cross-endpoint vectors,
each of length at most 1 except for a possible additional
diameter. The three unoriented directions lie on a circle of
length π. At least two of their three gaps are therefore at least
2 acos(1/D), and the other at least 2 acos((D+1)/(2D)).
Consequently
```
   4 acos(1/D)+2 acos((D+1)/(2D)) ≤ π,
   D < d = 1.19656,             m < .22107.
```
For the strict comparison at d use
4(2−d²)²<d²(d−1)(3d+1), comparing the cosine of twice
the first inverse cosine to the sine of the second. Both
angles increase with D. The bound for m follows from (1).

## The eleven inner sides cannot all be minima

Set b(x)=2 asin(x/2) and let h₁,...,h₇ be the sides of the C
polygon, each at most one. Total turning gives
```
                      per(K)=2π−Σ b(hᵢ).                      (2)
```
Assume all eleven inner sides have length m. Ten boundary
pieces have arc length b(m). The piece crossing the missing
junction has two arc lengths x,y, each below b(m), by the
two-normal argument in 1389: the adjacent center separation
is at most one, so the difference of the normals is below
sqrt(2). Write θ≤π/3 for the normal turn at this junction.
The chord vectors of the two arcs have lengths 2 sin(x/2),
2 sin(y/2), with angle θ+(x+y)/2 between them. For fixed
s=x+y, the magnitude of their sum is smallest for x=y.
Indeed in its squared magnitude the coefficient of
cos((x−y)/2) is 4(cos(θ+s/2)−cos(s/2))≤0.
Thus
```
 m ≥ 4 sin(s/4) cos(θ/2+s/4)
   ≥ 2[sin(π/6+s/2)−1/2],
 per(K) ≤ 10 b(m)+2 asin((1+m)/2)−π/3.                        (3)
```
Here π/6+s/2<π/2. If m≤.208, the right side is below
2.34, whereas (2) gives at least 2π−π²d/3>2.34 by
b(h)≤πh/3 and the perimeter bound πD for C.

For m≥.208 we sharpen (2) using a difference polygon:
```
                     Σ asin(hᵢ/(2d)) ≤ π/2.                    (4)
```
To see this, any convex polygon in a radius-d disk has sum
of asin(side/(2d)) at most π. One can move a strictly interior
vertex of the disk along a line until it hits the circle or
convex position degenerates, choosing the end of the feasible
segment that does not decrease the sum. Indeed all oriented
triple inequalities are linear in that vertex, and the two
affected entries are convex along the segment by composition
of a norm with an increasing convex function. At a degeneracy
merge collinear consecutive sides, which cannot decrease the
sum by superadditivity, or delete a duplicate. In a collapse
to a segment the two traversals give at most π as well.
Iterating leaves vertices on the circle, where minor angles
give the claimed bound. Now the polygon conv(C)−conv(C) lies
in the radius-d disk. Its oriented side list merges the sides
of conv(C) and their negatives in direction order, adding any
parallel codirected edges: for each outer normal the exposed
face of a sum is the sum of the two exposed faces. By the
same superadditivity its sum is at least twice the left side
of (4).

Write a=asin(.208/(2d)), b₀=asin(1/(2d)). The seven variables
uᵢ=asin(hᵢ/(2d)) lie in [a,b₀]. The function asin(d sin u)
is increasing and convex there (the second derivative has
the sign of (d²−1) sin u). By (4) the largest possible sum
occurs with sum π/2 and all but at most one variable at a
bound: move any two interior variables apart at fixed sum.
Since 5a+2b₀<π/2<4a+3b₀ this means two upper bounds, four
lower bounds and one value z=π/2−4a−2b₀. Thus
```
 per(K) ≥ 4π/3−8 asin(.208/2)−2 asin(d sin z) > 2.482.
```
But (3) is below 2.482 even at m=.22107.

The rational checker uses Machin's π identity and alternating
arctangent bounds. For asin it sums twenty positive terms,
bounding the tail by x^41/(1−x²). It uses z<.3606 with the
fifth-degree sine upper bound. Thus no rounded inverse
trigonometric value is used in the comparisons.

## The single possible lost side

Since at least one inner side exceeds m, attaining twenty
minimum pairs requires both hinges at m, every hull vertex
having a mixed minimum, and exactly one lost inner side:
2+8+10=20. Write M for the two hinges, J for the occupied
junctions indexed by their supporting pairs. A pivot is a
vertex i with two diameter partners in C, with flank length
h their separation. The intersection of the two partner
disks puts every inner site at least
```
          w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4)
```
from i by axial projection. Thus w(h)≤m, and equality is
forced if the flank is in J, by the occupied intersection
itself. The other intersection is above one from i.
The function w is strictly increasing. In particular if
some occupied pivot flank lies in M, no pivot flank can
lie outside M.

For each of the 23 graphs with two hinges the checker
chooses the missing junction in seven ways and assigns
five singles to the seven centers with repetition. For
each of the resulting 74,382 ledgers give each hull vertex
one mixed site from these singles and the occupied junctions,
obeying the support and sharing rules above. No supporting
center of the site assigned to i can be one or two M-edges
away from i, since 3m<1.

Three tests charge a lost side to a specific center arc.
Distinct such arcs require distinct lost sides.

1. If i uses a single Y on arc c and ci is occupied, that
   junction is at least 1−m from Y, requiring at least four
   minimum sides to reach Y along c since 4m<1. Fewer than
   four singles there force a loss. Likewise if ij belongs
   to M and cj is occupied, the lower bound 1−2m requires
   at least three minimum sides, so fewer than three singles
   force a loss.
2. If ij in M uses the only two singles X,Y at its common
   partner v, they are consecutive. If XY=m the quadrilateral
   i,j,Y,X is a rhombus (two intersections of equal-radius
   circles). Its parallel chords ij and XY have the same
   perpendicular bisector through v, and the midpoints are
   m apart. Their offsets from v cannot add to m, hence
   m=w(m). This contradicts a pivot flank outside M when
   present, so in that event charge v.
3. If c has no single, both arc endpoints are occupied, its
   two adjacent centers are not diameter partners of c, and
   some diameter partner W of c has no other center partner,
   the endpoint chord exceeds m. This is Loss 1 of
   [1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md).
   Only the two endpoints of this arc need be occupied:
   the projection along cW is interior, and each margin is
   at least π/3−acos(D/2), giving chord at least
   (sqrt(3)D−sqrt(4−D²))/2>w(1)>m.

Finally suppose an occupied pivot flank has both ends
within one M-edge of a common vertex, hence length at most
2m. Then all pivot flanks have length at most 2m by the
w comparison. If two pivots in C are joined by a diameter,
their two other center partners complete a three-step
diameter path. Its end chord has square at least D²−8m²
by the three-step identity of
[1337](../n19-h9-two-second-pair-unsupported-excluded-1337/theorem.md)
with both flanks at most 2m. This exceeds one by (1) and
7m<sqrt(3), impossible since a diameter four-cycle is excluded.

The completed assignments give 1,584 rejections by two or
more charged arcs and 792 by the last path test, with none
left. Run Python 3 with assertions enabled:
```sh
python3 strict.py | diff -u strict.txt -
```
Together with the perimeter bound this proves the necessity
claimed at the start; the complementary weak inequality is
not excluded here.

