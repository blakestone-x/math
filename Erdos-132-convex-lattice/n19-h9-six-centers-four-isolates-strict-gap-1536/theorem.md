# Four isolated centers: a strict-gap constraint and 781 labels

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose there are nine strict hull vertices
and six second-length spoke centers, with just one diameter between
centers. Normalize the second length to one; let D be the diameter,
m the minimum and t the number of unsupported nonvertices. For a
parameter k≤3 determined by the hull diameter graph with the centers
distinguished, we have
```
 D²−1 > m²+sqrt(3)m    implies    5 ≤ k+2t+t(t−1)/2.          (1)
```
In particular a strict gap requires t≥1, and t≥2 if k≤2.
Using occupied flanks, this reduces 4,606 graph/mark/gap labels
to 781. These are necessary conditions, not a realization test.

## Diameter data and the exceptions

Write H for the strict hull vertices, C for the centers, V=H−C
and I for the other ten sites. Use
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md):
all distances touching I are at most one; those within I are below
one. A spoke is a unit H-to-I pair. Let Y consist of sites in I
with a spoke, so t=|I−Y|. There are j≤5 occupied junctions of
successive center unit disks; the spoke count is 10−t+j. Thus
the number e of unit H-pairs (marks) satisfies e+j≥10+t. Also
e≥6: e=5 would force fifteen spokes and our graph is not on the
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md)
list.

Let S(i) be the diameter partners of a hull vertex and N(i)=S(i)∩C.
Write A for the diameter-active vertices, Z=H−A, F for the four
centers with no center diameter partner. Define:

* M₀ consists of the hull sides whose endpoints have identical
  singleton diameter neighborhoods.
* E consists of the f in F with a unique diameter partner P such
  that some R in N(P)−{f} has this property: at least one open
  hull chain between P and R contains no member of C−N(P).
* k=|M₀|+|E|+|Z|.

Repeat the full-hull graph census of
[1532](../n19-h9-six-centers-diameter-graph-census-1532/theorem.md).
On cyclic labels 0,...,8 enumerate graphs recursively in increasing
edge order, allowing a stop at every node and requiring disjoint
diameters to cross. Take the three noncenters 0,u,v with
u≤v−u≤9−v by rotations and reversal. Require all centers active,
no center intermediate in a diameter fan, and exactly one
center-center diameter. Its step h is taken in the six-center order.
There are 66 graph-placement labels:
```
 h \ k     0    1    2    3
   1       3   11    5   10
   2       2    9    0    0
   3       0   17    2    7
```
In all of them |Z|≤1, there is no diameter triangle or four-cycle,
and there are three disjoint diameters with no other diameter on
their six endpoints. Orient two of their vectors to make angle
at most 60° (three lines modulo 180°). The norm of their sum is
at least sqrt(3)D and at most two by the two cross lengths, giving
D≤2/sqrt(3)<1.2.

The checker also confirms: whenever two leaves f,g in F have
distinct diameter partners P,Q with PQ=D, **Z is empty and both
open hull chains between P and Q contain a center**. This local
test avoids assuming such a chain condition for every diameter.

## Minimum count under the strict inequality

Assume the left side of (1), and put p=D²−1 and J=Y∪Z.
Use the estimates in
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md);
in particular D−1>sqrt(3)m/2, m<.225 and D+m<sqrt(3).

The sites of J are strictly convex: at W in Y choose a supporting
center R and the unit normal W−R of its closed disk containing J;
at a possible z in Z use a unit vector n exposing it on the full
hull. Any two sites of J at distance m have normals making an
angle below 120°. For two in Y their normals differ in norm by
at most D+m, and for z,W use n·(W−R)>−m. Hence a minimum pair in
J is a side: the shorter turn between the normals traces a chain
with directed edges in a sector narrower than 120°. Any intermediate
vertex would see the endpoints at angle above 60°, impossible by
the cosine rule. Thus there are at most |J| such pairs (trivial
also for |J|≤2).

As in [1529](../n19-h9-six-centers-two-stars-no-zero-center-marks-1529/theorem.md),
a minimum within A is a hull side, using diameter-disk outward
normals differing by at most (D+m)/D. At i in A with partner P,
a minimum neighbor W with PW≤1 makes angle below
30°−asin(m/(2D)) with iP: its cosine is at least (p+m²)/(2mD)
and
```
   (2p+m²)²−3m²(4D²−m²) = 4[(p−m²)²−3m²] > 0.
```
Consequently each i in A has at most one minimum to I∪Z.
Two active sites at distance m must have a common partner:
otherwise their partners project along the joining line from
opposite ends toward each other by more than sqrt(3)D/2 each
and are separated by more than sqrt(3)D−m>D. A common partner
makes angle 90°−asin(m/(2D)) with the joining segment at either
site, excluding an exclusive partner there by the 60° maximum
between diameter rays. The four-cycle test now puts this minimum
in M₀.

We need three local applications of 1434; its global chain
hypothesis is **not** being assumed.

1. **Only E among F can have a minimum to Y.** Suppose fW=m
   with f in F, W in Y and WR=1 for a supporting center R.
   For every diameter partner P of f we have P outside C,
   R≠f and fR≤1. Hence PR=D by the disk-margin calculation
   in 1434, Partner and support tests. Its leaf premise there
   is used only to get fR≤1 for that test; here it holds directly
   for each P. Two partners would give a four-cycle through f,R.
   So f is a leaf.

   Project f onto the intersection of the closed unit disks
   centered at **all H**. As in 1434, Proof of 2, the projection
   X is the point on Pf at unit distance from P; it is strictly
   in every other disk since for Q≠P
   ```
     QX²=(1−1/D)QP²+Qf²/D−(D−1) ≤ (D−1)²+1/D < 1.
   ```
   Moreover |XW|²≤m²−(D−1)²<m²/4. If f is not in E, both
   chains from P to R contain a center T with PT≤1. The shorter
   normal turn from X−P to W−R has width below 120° since those
   normals differ by at most D+m. By 1434, Boundary order, the
   corresponding boundary portion contains a contact U in Y
   of such an intervening T. It is not X by strictness, nor W
   by the same disk-margin test at T. Thus angle XUW exceeds
   60°, impossible since UW≥m and X lies within m/2 of W.

2. **Each site in (I−Y)∪Z has at most one minimum to F.**
   Suppose f,g in F share such a neighbor U. The partner test
   in 1434 gives leaves f,g with distinct partners P,Q at
   diameter. This calculation uses only the distances to U
   being at most one from H, minimum separation, the strict
   gap and absence of a four-cycle, so includes U in Z.
   The graph test now gives Z empty and the chain condition
   for PQ. As above the projections X,X' of f,g on the P,Q
   arcs are each within m/2 of U. The shorter normal turn has
   width below 120°, hence contains a contact W in Y of an
   intervening center. Neither projection equals W by strictness.
   Since U is unsupported, WU≥m, so directions WX,WX' each
   differ from WU by less than 30°. But angle XWX' exceeds
   60°, a contradiction.

3. **Each U in I−Y has at most three minimum neighbors in
   F∪J.** Apply the angular-cell proof of 1434, Proof of 3,
   to these neighbors only. The only use there of injectivity
   is that at most one selected neighbor is active, now supplied
   by step 2. To recall the argument: use vectors U−R for the
   centers of Y-neighbors, U−P for a partner of an active
   neighbor, and an exposing unit normal at a possible Z-neighbor.
   Their pairwise angles are below 110° by D≤1.2 and m<.225
   as in 1434. Without an active neighbor each vector is in
   the angular cell of its own ray by the unit disks or exposure;
   four cells would require a span of at least 120°. With an
   active neighbor the three others lie within 100° of the
   direction to P. Their middle ray has both midpoints with
   the other two within 70° of that direction by the 60°
   separation. Its assigned vector lies between those midpoints,
   contradicting the angle bound with U−P.

Count minima within A, within J, from A−F to I∪Z, from F to J,
from I−Y to F∪J and within I−Y. Since the minimum occurs at
least twenty times,
```
  20 ≤ |M₀|+|J|+(|A|−4)+|E|+|Z|+3t+t(t−1)/2
     = 15+k+2t+t(t−1)/2,
```
as claimed.

## Occupied flanks and replay

For each graph enumerate all e≥6 marks. A mark disjoint and
noncrossing with a diameter forces both diagonals to be diameters;
two disjoint noncrossing marks need at least one diameter diagonal,
by strict diagonal sum. For max(0,10−e)≤j≤5 try all gap sets
(the 6−j junctions not occupied by I).

Apply the multiple-gap argument of
[1486](../n19-h9-six-centers-p4-edge-four-junctions-two-marks-1486/theorem.md),
which does not require a specific graph or gap count. For a
noncenter T outside the open gap chains the full center-disk
intersection K lies in T's open unit disk: otherwise perturb T
slightly away from a violating point, preserving the strict
containment of all the specified spoke contacts and hull order.
Each positive center arc thus survives, and the new disk creates
an arc in hull order, necessarily at a gap, impossible. Hence
T cannot mark a vertex with no center diameter partner (it lies
in K). Every diameter partner of T must have at least two center
diameter partners: with just one, its unit projection from that
center belongs to K by 1435 using D(D−1)<1, but is at least one
from T. Further, any hull vertex with no center diameter partner
marked to two or more centers must be a gap junction with exactly
those two contacts, by the positive short arcs in center order.

For a noncenter with two center diameter partners separated by
x<1, if their junction is occupied the distance to it is
```
       w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4) ≥ m.
```
The other intersection is farther than one. The strict increase
of w gives w(1)>m, precisely the strict gap in (1). Call this
an occupied-flank witness and put b=e+j−10≥t. Discard labels
with a witness and k+2b+b(b−1)/2<5.
```
   h   discarded b=0   discarded b=1   left witnessed   left other
   1        2615              586              400           304
   2         241               40                3            27
   3         323               20               30            17
```
Run with assertions enabled:
```sh
python3 -B verify.py | diff -u replay.txt -
```
The 781 labels may include symmetries or further inconsistencies.
Absence of this witness does not assert failure of the strict gap.
