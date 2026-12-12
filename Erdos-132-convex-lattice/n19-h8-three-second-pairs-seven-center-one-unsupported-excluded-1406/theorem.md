# The seven-center row with one unsupported site is impossible

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 suppose all eight
strict hull vertices H are diameter-active, with three hull
pairs at the second length. Then **all eight hull vertices
have contacts at that length to the eleven remaining sites**.

Indeed the [full-support exclusion](../n19-h8-three-second-pairs-fully-supported-excluded-1403/theorem.md)
left (c,t,j)=(7,1,7),(8,1,7),(8,2,8), with c the number of such
centers, t the number of unsupported remaining sites and j
the number of occupied junctions. We exclude only the first
row, not the two eight-center rows or larger mark counts.

## Seven arcs

Take the first row. Normalize the second length to 1, call
the three such pairs in H marks, and write D for the diameter
and m for the minimum. Label H cyclically 0 through 7 with
C={1,...,7} the centers. Write Z for the unsupported site
and J for the ten supported sites. By
[1389](../n19-h8-three-second-pair-seventeen-spoke-nonmatching-eight-center-excluded-1389/theorem.md),
J is strictly convex in boundary order on the intersection K
of the seven unit disks at C, with all seven junctions
occupied and three singles on the open arcs. Every distance
touching J or Z is at most one; within their union all are
below one. The perimeter bound gives m<π/10<.315.

As in the [six-center reduction](../n19-h8-three-second-pairs-fully-supported-12-labels-1401/theorem.md),
every hull vertex has a diameter neighbor in C since K lies
in the omitted disk. Enumerate diameter graphs with this
requirement, disjoint edges crossing, at most two center
neighbors at each vertex and no intermediate diameter neighbor
in C in radial order. The 50 graphs all have three disjoint
edges. As in [1395](../n19-h8-three-second-pair-seven-center-excluded-1395/theorem.md)
this gives D≤1/(sqrt(3)−1), hence D(D−1)<1. The missing-disk
projection of 1401 now applies: if a diameter neighbor P of
0 had only one center partner V, then the unit projection
on VP from V would belong to K but not to the disk about 0.

Requiring two center partners at each such P leaves 16 graphs.
Vertex 0 is a leaf between its partner's two center rays.
On C there are five paths P7, one cycle C7, six P3+P4,
three P2+P5 and one P2+P2+P3, subscripts counting vertices.
There is no triangle, four-cycle or diameter on a side of C.
Each graph contains three disjoint diameters inducing at most
four diameter edges on the six ends. The two center partners
of any pivot (a vertex having two such partners) form a
consecutive pair in C called the flank. In each graph at least
one flank must be unmarked: for every triple of nondiameter
edges as marks require two diameter diagonals for disjoint
noncrossing diameter/mark pairs and at least one for disjoint
noncrossing mark/mark pairs, by strict diagonal sum. No such
triple covers all flanks.

Thus by the nearest-junction calculation in 1401 every flank
of length h satisfies
```
       m ≤ w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4),
       m < w(1),       D²>1+sqrt(3)m+m².
```
The nearest point to the pivot in the two partner disks is
unique and is the occupied junction itself. A pivot has a
mixed minimum (to J or Z) exactly when w(h)=m, necessarily
to that junction. Mixed pivots have equal flanks, shorter
than any remaining ones. By the three-direction bound of
[1395](../n19-h8-three-second-pair-seven-center-excluded-1395/strict.md)
on the three disjoint diameters above,
```
              D<1.19656,      m<.22107.                    (1)
```

## Counting through the unsupported site

Minima in H are hinges (consecutive H vertices with identical
singleton diameter neighborhoods), and each hull vertex has
at most one mixed minimum. Two leaves of the same vertex
cannot use the same mixed neighbor. These are the local
strict cone facts of [1371](../n19-h9-three-second-pair-eight-center-full-support-reduction-1371/theorem.md)
used in 1401: the cone tests use only the unit bound from
a diameter partner to a mixed site, not a support at that site.
Minima within J are sides by the
[normal test](../n19-h9-at-least-two-second-pairs-1325/theorem.md)
since the supporting unit normals differ by at most D+m<sqrt(3).

Let k count hull minima, r hull vertices without mixed
minima, and L sides of J not at m. The graph test gives
k≤2. We have L≥1. In fact by the difference-polygon
perimeter estimate of 1401, valid for any center polygon
of diameter below 1.19656 with sides at most one,
```
                     per(K)>2.46.
```
If L=0 this perimeter would be 20 asin(m/2)<2.44 since
all junctions are occupied.

At most **three** minima join Z to J. For four such neighbors
on the m-circle about Z, their four chosen supporting unit
normals differ pairwise by at most D+2m<sqrt(3) by (1).
Thus they fit in an open 120-degree sector: relative to one
normal the deviations lie between −120 and 120 degrees, and
the two extremes must be less than 120 degrees apart as the
complementary separation exceeds 120. But on a circle any
supporting normal at one of four cyclic sites lies in its
angular cell bounded by the midpoints of its adjacent ray
gaps. Each gap is at least 60 degrees by minimum separation.
Traversing the four ordered normals requires at least half
the first gap, the whole second gap and half the third, at
least 120 degrees, no matter which gap is cut. This contradicts
the sector. The normals support J and hence those four sites;
Z need not be inside their convex hull.

If some hull vertex U has UZ=m, at most **two** minima
join Z to J. Let V be a diameter partner, q=Z−V,
s=|q|≥D−m>1−.14m>.96. For a J-neighbor Y of Z at m,
VY≤1, so the cosine of ZY against −q is at least
(s²+m²−1)/(2sm)>−.14/.96>−1/6. Thus all such rays
lie within 100 degrees of −q, using sin(10°)>1/6.
If three occur, take the middle one on this interval.
For its supporting center W, the vector Z−W is in its
angular cell among these three, because the middle site
maximizes distance from W. Both adjacent gap midpoints
are within 70 degrees of −q by the 60-degree separations.
But Z−W has length at least 1−m>.77, and
.96²+.77²>D²≥VW². It thus makes an acute angle with q,
impossible.

Let ε=1 if Z has any hull minimum neighbor, zero otherwise.
Counting all minimum pairs gives
```
     20 ≤ k+(8−r)+(10−L)+(3−ε),     r+L+ε ≤ k+1.             (2)
```
In particular there is a mixed minimum, giving D≤1+m by
comparison with a diameter partner.

## The finite assignment test

The checker takes every subset M of the possible hinges,
k=|M|, and every multiset of three single-site centers.
Choose the pivots without a mixed minimum, then assign each
leaf a single slot, Z (slot labeled 10), or no mixed minimum,
pruning r>k by (2). The following tests are necessary:

1. If a pivot flank is in M, no mixed pivot can have a flank
   outside M by w-monotonicity. For a leaf i with partner P,
   the support test of 1371 permits only P or another center
   partner F of P. For a center leaf i these are at most two
   options; they cannot support jointly as PF=D is not a
   C-side. If iF=m, F is not possible by 2m<1. For the
   omitted leaf 0, only P is possible by 1401: for t=0F
   the intermediate ray gives t≤1−sqrt(3)m/2, so any
   mixed neighbor Y has FY²≤t²+m²+tm<1 by the cone test.
   Thus every leaf minimum to J really uses a single.
   Leaves at D or with a common diameter partner may not
   share a slot.
2. Charge an arc a loss if its center has no single and either
   has a leaf partner or is a pivot whose partners are all
   mixed pivots. These are Loss 1 and Loss 2 of
   [1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md).
   Their inputs are the strict gap, m<.315, D≤1+m, the
   fully occupied arcs, no adjacent-center diameters and
   the stated partner conditions. There is no inserted
   vertex in our count of J-sides. The omitted leaf counts
   as a leaf for Loss 1: its only center partner is the
   center of the arc. For Loss 2 all partners are centers
   and their flanks are no longer than the current flank.
3. If i uses the alternative F of rule 1, the F arc loses a
   side: at most three steps separate that single from the
   occupied iF junction, which is at least 1−m>3m away.
   If a hinge in M has both ends mixed to singles of its
   common partner P, charge P whenever some mixed pivot
   has a flank outside M. Then w(m)<m, and the hinge
   calculation of 1401 applies unchanged: the two singles
   are consecutive since their angular distance is below
   4 asin(m/2); a minimum between them would give a rhombus
   forcing w(m)=m.

Use the larger of one and the number of distinct charged
arcs as a lower bound on L. All assignments satisfying (2)
are on P3+P4. The following counts are of assignments with
the single slots distinguished, not geometric configurations.
Write P for the P3 pivot.

* **296** have k=1. All three pivots are mixed and r+ε≥1.
* **670** have k=2 with both P4 pivots mixed.
* **32** have k=2 with P and one P4 pivot mixed, and Z
  has minimum neighbors among the leaves of both components.

In both k=2 groups the two hinges are 01,07 and the
neighbors of P are 0,1,7.

## The one-hinge group

Let h be the common flank, β=2 asin(h/(2D)). The two
outer P4 edges cross so the path turns have the same sign.
The three-step end chord is 2D cos β−D=D−h²/D, positive
since h≤1<D. Thus β≥acos((D+1)/(2D)).

The three turns from the two paths occupy 3β on the
circle of unoriented directions of length π. Indeed each
pair of incident diameters excludes the open interval
between its rays from any diameter crossing both: a line
parallel to a direction inside that interval cannot meet
both open arms since those arms would be on opposite
sides of the parallel through their pivot. The two P4
intervals concatenate by the same signed turn, with total
2β<π. The P3 interval is disjoint from them: neither
contains an endpoint of the other component, and disjoint
edges of different components cross strictly. The two
intervening gaps are each at least 2 acos(1/D), since
diameters from distinct components have cross-endpoint
distances at most one and the norm of their oriented sum
is at most two. Hence
```
         3 acos((D+1)/(2D)) + 4 acos(1/D) ≤ π.
```
At D=1.15 the angles exceed .361 and .516 respectively,
so D<1.15 and m<w(1)<.17. The same difference-polygon
bound now gives
```
     per(K) ≥ 2π−π²/(6 asin(1/2.30)) > 2.62.
```
But (2) gives L≤1, so at most one inner side is not at m.
Its length is below one and its arc shorter than a
semicircle, giving per(K)≤18 asin(m/2)+π/3<2.59.

## Two hinges

Here the P3 flank has length at most 2m. If both P4 pivots
are mixed then h≤2m by monotonicity. Their end chord
D−h²/D exceeds one since D²−D>D−1>.86m and more precisely
D²−D>(.86+.86²m)m>4m² by (1). This excludes the 670.

In the last 32 assignments P is mixed. Thus for its flank h
```
          D²=1+m²+2m sqrt(1−h²/4),    D>1+.97m
```
since h≤2m and sqrt(1−m²)>.97. Let T be a P-leaf and U
a P4 leaf both at m from Z, with W the diameter partner
of U. Both vectors q=Z−P, v=Z−W have lengths between
D−m>1−.03m>.99 and one. As PW≤1, their angle has
cosine greater than .48. The cosine between ZT and q
is at least (D²−1−m²)/(2m)=sqrt(1−h²/4)>.97, its
sine at most m. Thus the cosine between ZT and v exceeds
.48·.97−m>.2. Consequently
```
     WT² > (1−.03m)²+m²+2·.99·.2m > 1,
```
impossible between these two components.

## Replay

Run Python 3 with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
The scalar tests use the alternating cosine lower bound
through degree six, fifteen terms of asin with tail bounded
by x³¹/(1−x²), and 3.14159<π<3.14160 from 1395.

