# Four directions and a ten-edge obstruction

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose there are
nine strict hull vertices, exactly seven diameter endpoints
and all seven are centers (have a unit contact to a nonvertex,
normalizing the second-largest distance to one).

1. The diameter satisfies D<8/7. If the diameter path sizes
   are 5+2 or 3+2+2, then D²<5/4.
2. Five nonvertex doubles and one unsupported nonvertex
   cannot coexist.
3. Consequently at exactly six unit pairs on the hull all ten
   nonvertices are supported, with four doubles, six singles
   and fourteen spokes. In this case the diameter path sizes
   are 3+2+2 and the weak gap holds.

This does not exclude seven unit hull pairs, or the remaining
six-pair case.

## Four line directions

Write C for the seven centers and X,Y for the two remaining
hull vertices. The disk and graph setup in
[1641](../n19-h9-seven-active-two-vacant-junctions-1641/theorem.md)
and [1646](../n19-h9-seven-active-at-least-six-marks-1646/theorem.md)
does not require full support for the following facts:
XY=1, and every diameter crosses XY. Disjoint diameters cross.
Thus the diameter graph is bipartite without cycles, and with
degree one or two by the fan bound. The path sizes can only
be 7, 5+2, 4+3 or 3+2+2.

Choose three disjoint diameters inducing at most one more
diameter on the six ends: take edges 1,4,6 along the long
path in size 7; take both end edges of the longer path plus
an edge of the other path in 5+2 and 4+3; and take one per
path in 3+2+2. In 5+2 and 3+2+2 there is no extra diameter.

Set
```
    g = 2 acos((D+1)/(2D)),
    h = 2 acos(1/D),
    γ = acos((3−D²)/(2D)).
```
Here D≤2 by comparison through X. The smaller angle between
two of the selected diameter lines is at least h, relaxed to
g for a pair having an extra diameter among its four ends.
Indeed, orient the two vectors at this angle and add; the
norm of their sum is bounded by the sum of two cross-pair
lengths. The shorter line angle between XY and **each**
diameter is at least γ: the same vector sum has norm at most
two since X and Y are inactive, so
D²+1+2D cos(angle)≤4.

Order the four lines modulo π, cutting the cyclic list at
XY. Its first and last gaps cost at least γ each. The two
internal gaps join distinct pairs of diameters. If the
exceptional diameter pair is consecutive in this list,
one internal gap costs g and the other h. If it is separated
by the third diameter or there is no exception, both cost h.
These bounds apply to the gaps themselves since they are
at least the smaller angles. In particular
```
    2γ+g+h ≤ π,     and without an exception 2γ+2h ≤ π.
```
All three functions increase strictly with D. At D=8/7,
```
    cos((g+h)/2) = (105−sqrt(465))/128 < 84/128,
    sin γ = sqrt(5655)/112 > 75/112.
```
This gives γ+(g+h)/2>π/2. At D=sqrt(5)/2 we have
cos h=3/5 < sqrt(31)/(4sqrt(5))=sin γ. This proves part 1.

## Budget at five occupied junctions and one unsupported site

Suppose there are five doubles (nonvertices with two unit
contacts) and one unsupported nonvertex Z. The other four
nonvertices are singles. Let B be the nine supported
nonvertices together with X,Y.

By the insertion argument of 1646 the two distinct slots of
X,Y between consecutive centers have junctions vacant of
nonvertices. This used only XY=1, low distances from X,Y
to all nonvertices and an actual spoke at every center.
Therefore all other junctions are occupied by nonvertices.
Each pivot (degree-two vertex) has its two partners
consecutive in center order, in the same open chain of XY
and at distance f<1, as in 1646. Thus their junction is
occupied. There is at least one pivot by parity.

Write m for the minimum. For every such flank of length f,
```
    m ≤ w(f) = sqrt(D²−f²/4)−sqrt(1−f²/4) < w(1).
```
Here w(f) is the unique nearest distance from that pivot to
the intersection of its partners' unit disks, attained at
the occupied junction, by axial projection as in 1646.
The strict increase of w and part 1 give
```
    D²−1 > m²+sqrt(3)m,       m<1/6,
```
since 15/49 < 1/36+sqrt(3)/6. A pivot having a minimum
to a supported nonvertex must use its own flank junction,
and w(f)=m in that case.

We count all minimum pairs.

* As in 1646, B is strictly convex since each point is
  supported by a unit disk containing B. At a minimum the
  corresponding outward normals differ by at most D+m
  below sqrt(3); on the shorter normal turn the intervening
  sites would see the minimum chord under more than 60°.
  Thus all minimum pairs in B are sides. Not all eleven
  sides are minima: XY=1 and the shorter chain contains
  at most five sides. At most ten minima are inside B.
* By the strict cone and exclusive-partner arguments of 1646
  at most one minimum lies in C, only between leaves of a
  three-vertex component. No minimum joins C to X or Y,
  since XY=1. These arguments use the strict gap, m<3/10,
  D<5/4 and the graph conditions, not full support.
* Use parts 2 and 3 of
  [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md).
  There are no diameter triangles or four-cycles, and both
  open hull chains between any diameter ends contain a center:
  a center side at diameter would meet all diameter edges,
  impossible by maximum degree two and seven active vertices.
  The required strict gap was just proved and D<8/7<1.2.
  Hence minima from C to nonvertices form a matching, and a
  leaf can use only a single at its partner when the other
  end is supported. At most three minima touch Z: the cited
  degree bound covers C, all supported nonvertices and one
  of X,Y, and Z cannot have minima to both since 2m<1.

If there is a minimum within C, its two ends form a pivot
flank of length m and m≤w(m). Every pivot using a mixed
minimum to B has w(f)=m, hence f=m by monotonicity and f≥m.
Only the one minimum flank is possible (two pivots sharing
it would give a four-cycle). Thus at most one pivot and
four leaves have minima to B. This gives at most
1+5+10+3=19 minima, impossible.

Otherwise at least twenty minimum pairs require ten within
B, three at Z, and seven between C and B. In particular
each i in C has its own distinct minimum neighbor Sᵢ in B,
a supported nonvertex. For every diameter ij,
```
                       iSⱼ=jSᵢ=1,
```
by the single-support rule for leaves and the occupied
flank rule for pivots. All pivot flanks have a common
length f by strict increase of w.

## All pivots mixed forces m<1/7

If D²≤5/4 the strict gap implies m<1/7 directly, since
1/49+sqrt(3)/7>1/4. Thus suppose D>sqrt(5)/2, leaving
path sizes 4+3 or 7. Every pair of successive edges of
a path turns through the same smaller line angle
```
                  β=2 asin(f/(2D)) < π/3.
```
These turns are **gaps** in the list modulo π of all
diameter lines and XY. Indeed at a common pivot the two
outgoing rays make angle β. Every other diameter as
well as XY intersects both positive rays, possibly at an
outer endpoint but not the pivot, by crossing or incidence.
Its direction cannot lie in their smaller angular sector
modulo π: the difference of two points at positive
distances on the respective rays is a linear combination
of their directions with strictly opposite coefficient
signs. Thus the rays supply consecutive directions.
Distinct consecutive-edge pairs supply distinct gaps.

There are adjacent pivots in either remaining path type.
The first and third edges of three successive edges are
disjoint and have smaller line angle at least g by the
vector-sum argument. Therefore 2β≥g.

In 4+3 there are five diameter lines. Three gaps cost β;
the two adjacent to XY cost γ each, and the remaining
gap joins the two different path components, costing h.
Indeed each path forms a block of consecutive directions
by the preceding argument. Thus
```
                      3β+2γ+h ≤ π.
```
At D=sqrt(5)/2 one has g/2>.32, γ>.65, h>.91
(in radians), since cos v≥1−v²/2 at .32,.65,.455
respectively gives values above (D+1)/(2D), (3−D²)/(2D),
1/D. The resulting sum is above 3.17>π, impossible.

In size 7 all five turns are gaps, giving
```
                       5β+2γ ≤ π.
```
At D=25/22, g/2>.345 and γ>.71: indeed
1−.345²/2>47/50 and
1−.71²/2+.71⁴/24−.71⁶/720>827/1100, using the alternating
cosine lower bound. Then 5(.345)+2(.71)=3.145>22/7.
This proves D<25/22. Since γ>.65, we also have
β<(22/7−1.30)/5<.369, hence f<Dβ<.42. Consequently
```
   m=w(f) ≤ (D−1)/sqrt(1−f²/4) < (3/22)/.97 < 1/7,
```
using sqrt(D²−f²/4)≥D sqrt(1−f²/4) in the rationalized
formula. This finishes the sharper bound in all cases.

## No room on the path

The ten minimum sides on B form a single path with vertices
indexed 0 through 10. For diameter partners i,j, a subpath
of at most six edges between Sᵢ and Sⱼ would join i to
Sⱼ by at most seven minimum edges, impossible since iSⱼ=1
and 7m<1. Hence every one of the seven Sᵢ has a path
vertex at index distance at least seven. X,Y also have this
property since XY=1. The nine indicated vertices are distinct
but only eight positions allow it: 0,…,3 and 7,…,10.
This contradiction proves part 2.

For part 3 write j for the double count and t for the
unsupported count. With six marks we have 10−t+j≥14
and by 1641 j≤5. If t=1 then j=5, now impossible;
larger t cannot occur. Thus t=0, and
[1650](../n19-h9-seven-active-full-support-weak-gap-1650/theorem.md)
forces j=4, the path partition 3+2+2, and the weak gap
D²−1≤m²+sqrt(3)m.
