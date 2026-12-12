# Two unsupported sites and a ten-site boundary ledger

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices and exactly seven
diameter endpoints, suppose each diameter endpoint has a contact
to a nonvertex at the second-largest length (normalized to one).
Then **at most one nonvertex is unsupported**. In all remaining
cases the gap is weak, the diameter graph has paths of sizes
3+2+2, and the pivot flank junction is vacant of nonvertices.
This is a reduction, not an exclusion of this hull setting.

## The two-unsupported case

Use the setup in
[1653](../n19-h9-seven-active-four-directions-1653/theorem.md).
The seven diameter endpoints are the seven centers C; the other
strict hull vertices X,Y satisfy XY=1. All diameters cross XY.
Write D for the diameter, m for the minimum, j for the number
of nonvertices with two unit supports and t for the number
with none. These unit supports are in C. There are six or seven
unit hull pairs, as recalled in
[1650](../n19-h9-seven-active-full-support-weak-gap-1650/theorem.md).
There are 10−t+j spokes (unit pairs touching nonvertices), with
j≤5 by [1641](../n19-h9-seven-active-two-vacant-junctions-1641/theorem.md).
At least twenty unit pairs are required. Thus t≤2.

Suppose t=2. There are seven unit hull pairs, five nonvertex
doubles and three singles. The two vacant junctions of the
seven center disks are exactly the slots of X,Y, as in 1653.
Every pivot (degree-two center) has consecutive diameter
partners on the same open chain of XY; their pair, its flank,
has length below one and its junction is occupied by a
nonvertex. With
```
        w(f)=sqrt(D²−f²/4)−sqrt(1−f²/4)
```
the distance from the pivot to this junction is w(f) for
flank length f, and no site common to the partner disks is
closer. There is a pivot by parity. From 1653,
```
    D<8/7,   D²−1>m²+sqrt(3)m,    D>1+.86m,
    m<.162,  D/m>7.
```
Indeed .162²+1.73·.162>15/49 and 1/.162+.86>7.

## Counting the external pairs

Put B equal to the eight supported nonvertices together with
X,Y. Write Z,Z' for the two unsupported sites. Write M,L,R
for minimum pairs inside C, between C and B, and inside B
respectively. As in 1653, the following local statements
apply independently of the number of unsupported sites.

* M is empty or a single **hinge**, the two leaves of a
  three-vertex path.
* L is a matching to supported nonvertices. A matched leaf
  uses a single at its diameter partner and a matched pivot
  uses the double at its flank junction. In particular
  w(f)=m for every matched pivot. If M contains a hinge,
  its junction gives m≤w(m); by strict increase of w, any
  matched pivot must then have that hinge as its flank.
* R uses only sides of the strictly convex B, and |R|≤9
  since at most five sides separate X,Y on their shorter
  chain by edge count.
* Each unsupported site has at most three external minimum
  neighbors, meaning sites in C or B. At most one is in C.
  In fact [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
  applies since the graph is a path forest with a center
  on each open chain of each diameter, the gap is strict
  and D<1.2. It allows either X or Y in the degree bound;
  both cannot be neighbors of the same site since 2m<1.

If both unsupported sites have three external minimum neighbors
then ZZ'>m. This uses **only** the section on adjacent saturated
sites of [1491](../n19-h9-nine-centers-exactly-twelve-spokes-1491/theorem.md).
Here are the details of that transfer, since B now includes
two hull vertices. At either unsupported site the types are
A (one neighbor in C and two in B) and B-type (three in B).
In the angular-cell comparison there use the rays to B and
to the other unsupported site, **not** the ray to C. For a
neighbor W in B take a supporting disk centered at S in C
or, when W=X or Y, at the other inactive vertex. All the
compared ray ends belong to this disk, and W is at unit
distance. Thus the direction of Z−S at Z lies in the
specified closed angular cell and its length exceeds .837,
exactly as required there. For type A use a diameter partner
P of the neighbor in C; the three compared ray ends all lie
in P's disk. The bound |Z−P|≥D−m>1−.14m holds. All defining
centers, including X,Y, are at pairwise distance at most D.
Thus the bounds D<1.143, m<.163, D>1+.86m and all disk
hypotheses of the two-end argument hold unchanged. The
A–A, B–A and B–B contradictions there apply.

Consequently at most six minimum pairs touch Z or Z', even
counting ZZ'. Since at least twenty are required, we have
```
                  |M|+|L|+|R| ≥ 14.
```

## Order and two tests

Use cyclic hull labels with X=0,Y=4. This is possible since
three disjoint diameters exist by 1653, so at least three
centers lie on each open chain of XY. Diameter pairs join
1,2,3 to 5,6,7,8. In increasing order of first endpoint,
sorting ties by second endpoint, second endpoints never
decrease by crossing. All centers occur, so successive
increments are exactly (0,1), (1,0) or (1,1), beginning
at 15 and ending at 38. Retain degree at most two.

To order B, take the intersection of the disks at **all nine**
hull vertices. Its interior contains the unsupported sites.
At a contact W of a disk centered at i, the outward normal
W−i strictly exposes i in the opposite direction among the
nine hull vertices, by the dot product argument in 1434.
Hence selected normals of distinct supporting centers follow
cyclic hull order. All B-sites lie on the boundary, including
X with selected support Y and Y with selected support X.
The disk intersection is strictly convex, so their boundary
order is their order on B. The nonvertex doubles at 12,23,
56,67,78 have both endpoint normals and no further support.
A single at a center lies between its incoming and outgoing
double when both exist: the normal cone at a double contains
both endpoint normals, so the single's normal cannot occur
between those two. The same reasoning with one neighboring
double gives the corresponding one-sided order. Thus scan
the hull labels in order, writing the singles at each center
followed by the outgoing double if present, and at X or Y
write the opposite inactive site instead. This remains
valid if X or Y has other disk contacts; no positive arc at
an inactive vertex is presumed.

**Path test.** No path of at most six minimum edges may join
a unit pair. If all pivots are matched, no such path of at
most **seven** edges is possible. Indeed m<1/7 then, by
the section “All pivots mixed forces m<1/7” of 1653:
D²≤5/4 suffices under the strict gap; otherwise the cases
4+3 and 7 have common pivot turns since every pivot has
w(f)=m. The same angular sum with XY applies. This step
does not require mixed minima at leaves or any minimum
polygon path. Test the recorded spokes and XY only.

**Turn test.** Suppose two matched pivots are adjacent by a
diameter. There cannot be a matched pivot whose two partners
are matched with their two mates in B joined in R. This is
the local incompatibility of
[1489](../n19-h9-nine-centers-thirteen-spokes-no-two-unsupported-1489/theorem.md).
In detail all matched pivots have the same flank length f.
Their common turn β=2 asin(f/(2D)) satisfies
2D cos β≤D+1 by adding the two outer diameters around
adjacent matched pivots. Thus f²≥D(D−1), and rationalizing
w gives
```
    (f/m)² ≥ (1−f²/4)D/(D−1) > (3/4)·8 > (17/7)².
```
But a three-edge minimum path across such a flank through
the two mates gives f≤3m. The first and last steps each
have forward projection at most m(f/(2D)+1/2): the ray
from each partner to the pivot has component f/(2D)
toward the other partner and the mixed ray deviates by
less than 30° by the strict cone estimate. Hence
f/m≤2+f/D≤2+3m/D<17/7, impossible.

## Exact finite ledger

For each diameter graph try the 84 multisets of three singles
on the seven centers. The boundary order above labels all
other sites. Try every possible M and L, then **retain only**
14−|M|−|L| minimum sides for R: if more were present one
could discard extras, since both tests concern only paths
or edges actually retained. The retained size must be at
most nine. Of 18,645 trials, 17,905 fail the path test
and 740 fail the turn test. No placement survives.

Replay with Python 3.10+ and assertions enabled:
```sh
python3 -B ledger.py | diff -u replay.txt -
```

This excludes t=2. For t=0 apply 1650 and for t=1 apply
[1655](../n19-h9-seven-active-one-unsupported-weak-gap-1655/theorem.md).
In both cases D²−1≤m²+sqrt(3)m, the diameter paths have
sizes 3+2+2, and the sole pivot flank junction is vacant
of nonvertices, as asserted.
