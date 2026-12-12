# Six centers at three marks force two three-vertex diameter paths

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with eight strict hull vertices
H, all diameter-active, and exactly three hull pairs at the second
length. Normalize this length to 1 and call these pairs marks.
Assume all eleven other sites I have a unit contact to H.

By [1395](../n19-h8-three-second-pair-seven-center-excluded-1395/theorem.md)
exactly six centers C in H have contacts to I. We prove that
**the diameter graph on C consists of two three-vertex paths**.
The two remaining hull vertices are leaves, each attached to a
path midpoint. After the normalization below only three labeled
diameter graphs remain, each with four mark triples in the
diagonal relaxation. The twelve rows are listed in `receipt.txt`.
This is a necessary reduction only; neither these rows nor cases
without full support or with more marks are excluded here.

## Missing disks with every junction occupied

Write D for the diameter and m for the minimum. By
[1389](../n19-h8-three-second-pair-seventeen-spoke-nonmatching-eight-center-excluded-1389/theorem.md)
all six junctions of the unit disk intersection K at C are
occupied. The remaining five I-sites lie on open arcs, and are
called singles. The positive short arcs have cyclic center order;
the eleven sites are strictly convex in boundary order. We have
m<π/11<2/7 by the inner perimeter bound. All distances to I are
at most one; those within I are below one. Every length other
than D occurs at least twenty times.

Every hull vertex has a diameter neighbor in C by 1389, since
the two omitted unit disks at H contain K by endpoint containment.
In fact **every diameter neighbor P of either omitted vertex T
has two diameter neighbors in C**. First, every possible graph
at this stage has two disjoint diameters on C inducing no other
diameter on their ends, as checked below. Orient their vectors
to an angle at most π/2. Their sum has length at least sqrt(2)D
and at most two by using the two cross-endpoint vectors instead.
Thus D≤sqrt(2), in particular D(D−1)<1.

If P had just one neighbor V in C take Z on VP one unit from V,
as in 1395. Then TZ>1 by the reverse triangle inequality, since
equality would give T=V. But Z lies in K: it is within one of
V,P, and for any other center Q we have PQ≤1. If VQ≤1 use
convexity, otherwise VQ=VP=D gives
```
                 ZQ²=(D−1)²+PQ²/D < 1.
```
This contradicts containment. At most two neighbors can be
centers by the fan bound of 1389.

## Exact graph reduction

Label H cyclically 0 through 7, with omitted vertices 0,u,
1≤u≤4, by rotation and reflection. The checker generates graphs
in increasing edge order subject to disjoint diameter edges
crossing, every vertex having a center neighbor, at most two
center neighbors per vertex, and no intermediate diameter
neighbor in angular order belonging to C (1389). This gives
133 graphs, each with the induced pair of disjoint diameters
used above. Applying the new two-neighbor test leaves:
```
     diameter graph on C         graphs     graph/mark rows
           P6                       12              120
           P4 + P2                   4               40
           P3 + P3                   3               12
```
Pj denotes a path on j vertices. In all cases both omitted
vertices are leaves strictly between the two center neighbors
of their partner. There is no triangle or four-cycle and no
diameter on a side of C. Call a vertex with two center neighbors
a pivot and that pair of neighbors its flank. Every flank is a
side of C. The checker tests mark triples disjoint from the
diameter edge set: for a mark and a diameter on four ends that
do not cross both diagonals must be diameters; for two such
marks at least one diagonal must be a diameter, by strict
diagonal sum. Each row has at least one unmarked flank.

At a pivot P with flank length h≤1, the occupied junction of
the two partner disks lies at distance
```
          w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4)
```
from P. Indeed the other intersection is more than one away,
and the stated intersection uniquely minimizes the distance
over those disks by axial projection. Thus m≤w(h), with equality
exactly when P has a mixed minimum (a minimum pair from H to I).
Since w increases strictly, the unmarked flank gives
```
       m<w(1),    D²−1>m²+sqrt(3)m,    D>1+.86m.             (1)
```

## Counting and hinge charges

Use the local strict cone and support tests of
[1371](../n19-h9-three-second-pair-eight-center-full-support-reduction-1371/theorem.md)
under (1), m<.315 and the triangle and four-cycle exclusions,
as in [1395](../n19-h8-three-second-pair-seven-center-excluded-1395/strict.md).
A minimum pair in H is a hinge: consecutive hull vertices with
identical singleton diameter neighborhoods. Each hull vertex
has at most one mixed minimum. In particular, if a leaf i at
diameter from P has mixed minimum Y, every supporting center
of Y is P or another diameter neighbor of P. These cannot
both support Y since a diameter is not a C-side. Two leaves
of P cannot have the same mixed neighbor.
Inner minima are consecutive I-pairs: the two supporting unit
normals differ by at most D+m≤sqrt(2)+2/7<sqrt(3), so apply
[1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md).

Let k count actual hull minima, r the hull vertices without
mixed minimum, L the sides of I not at m. Thus
```
                   20 ≤ k+8−r+11−L,     r+L ≤ k−1.          (2)
```
For the rest of the proof consider only P6 and P4+P2.
The graph check gives at most two hinges, each involving
an omitted vertex, and no hinge is a pivot flank. Thus
1≤k≤2 and at least one pivot has a mixed minimum. Its
flank is longer than m, whence w(m)<m. All mixed pivots
have the same flank length and every other flank is longer.

Here are two details on leaf supports.

* For an omitted leaf T at P with mixed minimum Y the only
  support is P. For either flank end F put t=TF. Along the
  radius-D circle about P the omitted ray lies strictly between
  its two center rays, which span less than π/3. Hence
  t≤1−sqrt(3)m/2 by integrating the chord derivative
  D cos(angle/2) over the remaining angular gap of at least
  m/D. The ray TY makes angle below π/6 with TP by (1) and
  PY≤1. As angle PTF is acute,
  FY²≤t²+m²+tm<1 for 0<m<2/7.
* For a center leaf i at a pivot P, the only alternative to P
  is the opposite flank end F. If FY=1 then the flank h=iF
  satisfies h²≥1−m². Indeed with β=2 asin(h/(2D)) the angle
  PiY is at most β/2: its cosine is at least
  (D²−1+m²)/(2Dm)≥cos(β/2) by m≤w(h), or equivalently
  m²−2m sqrt(D²−h²/4)+D²−1≥0. Since PiF is π/2−β/2,
  the angle YiF is at most π/2.

If a hinge ij of length m has both leaves mixed to sites X,Y
supported by their common pivot P, charge one lost I-side.
To see this put θ=2 asin(m/(2D)) and b=2 asin(m/2).
At X the angle iXP is greater than 150 degrees by (1)
and PX=1, hence the angle iPX is below θ/2 by the sine law
(it is acute). Likewise for jPY. The rays PX,PY have the
same order as Pi,Pj and are separated by less than 2θ<2b.
They lie on P's short arc, so X,Y are consecutive. If XY=m
then i,j,Y,X form a rhombus: the two distinct intersections
i,Y of circles of radius m at j,X are opposite about the
midpoint of jX. Its parallel chords ij,XY have a common
perpendicular bisector through P. Their midpoints are m apart
and the two offsets from P cannot sum to m, giving w(m)=m,
a contradiction. Charges from distinct hinges are distinct
by uniqueness of the supporting arc of the two singles and
the distinct mixed neighbors within a fan.

## Excluding P6

First suppose an actual minimum hinge has both ends mixed and
uses the alternative support above. At the common pivot P
the flank length is at least sqrt(1−m²). If P is mixed then
all flanks are at least that long. This is impossible even
along four consecutive edges of the center path. Along a path
the successive directed edge turns have magnitudes π−βᵢ and
the same sign: the two disjoint outer edges of each three-edge
segment cross, so their outer endpoints are on the same side
of the middle line. Here βᵢ is the corresponding pivot angle.
Each sum of two successive edge vectors is a flank vector.
The first two edges summed and the last two edges summed
make smaller angle (β₁+2β₂+β₃)/2≤4 asin(1/(2D)).
Hence the end distance of the four-edge segment is at least
```
         sqrt(1−m²)(2−1/D²) > 1.
```
For strictness use (1), sqrt(1−m²)≥1−m² and
1.72(1−m²)>m(1+.86m)² on [0,2/7]. The end pair is not a
diameter, a contradiction.

If P is not mixed then r=1,k=2,L=0. Both hinges have both
ends mixed. Each must use the alternative to avoid a charge;
thus both have the same nonmixed pivot. Its diameter
neighbors include at most one center leaf (a P6 pivot has
at least one pivot neighbor), and the omitted vertices
occur between its two center partners. Two hinges there
require one joining the two omitted vertices, impossible
by their support rule.

There is now no alternative support on a hinge with both ends
mixed. If r=0 then L≥k by the charges, impossible. Otherwise
k=2,r=1,L=0 and the same nonmixed leaf must meet both hinges.
All pivots are mixed. Write the directed path vectors as
e₀,...,e₄. All successive turns are the same signed angle
because the flank lengths are equal. Thus their Gram matrix
is invariant under reversal (entries depend just on index
difference). Squaring sums of consecutive vectors shows that
the path reversal preserves all six-center distances. It
extends to a plane isometry since the centers span the plane.
This involution pairs all centers without fixed center; indeed
it is a reflection since its linear part sends eᵢ to −e₄₋ᵢ
and reverses the signed turn. K is invariant and its arcs
come in equal pairs. But L=0 and all junctions occupied mean
each arc with s singles has length (s+1)b. The total number
of singles would be even, contradicting five.

## Excluding P4 + P2

The two outer edges of P4 together with P2 are three disjoint
diameters inducing only four edges total. The three-direction
bound of [1395](../n19-h8-three-second-pair-seven-center-excluded-1395/strict.md)
therefore gives D<d=1.19656 and m<.22107 under (1). We show
L≥1. Write hᵢ for the six C-sides, and uᵢ=asin(hᵢ/(2d)).
The difference-polygon bound of 1395 applies to any convex
polygon of diameter at most d, so Σuᵢ≤π/2. By convexity of
asin(d sin u) on [0,a], a=asin(1/(2d)), its value is at most
πu/(6a). Total turning now gives
```
      per(K)=2π−2Σ asin(hᵢ/2) ≥ 2π−π²/(6a)>2.46.
```
Yet L=0 would give per(K)=11b<2.44.

Thus k=2,r=0,L=1. Both pivots are mixed and have equal flanks.
At least one hinge uses an alternative support by the charges.
Hence h≥sqrt(1−m²)>.97 at both pivots. Each pivot's arc has
angular length greater than 3b. Indeed its two partners on
the center path are a leaf and the other pivot. The unit
projection toward the leaf lies on the arc by the same
segment calculation as for Z above. The occupied endpoint
corresponding to the other pivot's flank is displaced from
that pivot's ray by
asin(h/2)−asin(h/(2D)), by the two right triangles at the
flank midpoint (as in [1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md)).
The displacement increases in h,D and is at most
π/6−asin(1/(2d))<.10. Thus the arc length is at least
β−.10≥h/D−.10>.71>3b.

The two endpoints of P2 use one single each at the opposite
endpoint by the support test. Both P4 pivots use at least one
single on their arcs: for the hinge with alternative support,
its omitted leaf uses the common pivot and its center leaf
uses the other pivot. Hence at most two singles can be on
either pivot arc. Both arcs must lose a side, contradicting
L=1. This proves the reduction.

## Replay

Run with Python 3 and assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
The checker covers graph and mark incidences and rational
comparisons. For asin it sums fifteen positive terms and
bounds the rest by x³¹/(1−x²), with 3.14159<π<3.14160
as in 1395. The angular and minimum arguments are analytic.

