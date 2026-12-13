# Nine diameter endpoints allow at most seven second-length hull pairs

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, assume that
there are nine strict hull vertices and every one is a
diameter endpoint. At most seven hull pairs are at the
second-largest length.

We do not assume that the diameter endpoints have any
particular incidence with the ten nonvertices. The new
chart below uses just two double contacts. The theorem
is not an exclusion of nine diameter endpoints.

## From contacts to hull sides

Normalize the second length to one. Write D for diameter,
p=D²−1 and G,M for the hull diameter and unit graphs.
Call a unit hull pair a mark. By
[1592](../n19-h9-nine-marks-at-most-seven-diameter-endpoints-1592/theorem.md)
there are at most eight marks; suppose there are eight.
The seven lengths below one (low lengths) start at or
above 1/128 and have successive ratios up through one
at most two. Every length but D occurs at least twenty
times; all pairs touching a nonvertex are at most one
and pairs among nonvertices are low. A nonvertex has
at most two unit neighbors by the local degree bound
used in 1592. Thus at least twelve unit contacts to
ten nonvertices force at least two different double
contacts.

Repeat the diagonal enumeration of 1592 at **exactly eight**
marks on nine active hull letters. Enumerate diameter
sets in increasing edge order, retaining sets covering
all letters, with disjoint diameter edges crossing.
Choose the least edge list up to shifts and reversal.
Try all eight-mark sets outside G, keeping the least
under the stabilizer of G. Disjoint noncrossing pairs
from G,M require both diagonals in G, and two disjoint
noncrossing marks require at least one diagonal in G,
by strict diagonal sum. No center test occurs. The five
dihedral lists of G and M, in digit pairs, are
```
 P9    0405151626273738   0306141725283648
 C9    040515162627373848 0306141725283647
 P7+2  04051516262738     0306141725283748
 F5    040515162738       0306141726283748
 F3    0405162738         0306151726283748
```

All have four disjoint diameters, no four-cycle, only
degrees one and two in G, and low hull sides. Two disjoint
diameter directions modulo π are separated by at least
2 acos((D+1)/(2D)): orient them at the smaller angle,
sum their vectors and regroup using the two cross lengths,
at most D and one by absence of four-cycles. Four directions
therefore give D≤1/(2 cos(π/8)−1)<4/3.

Every hull disk of radius one contributes a positive arc
to the common intersection, even without a prescribed
contact. Indeed the intersection has interior since it
contains ten nonvertices with only seven distances, hence
not collinear. For a disk at Z take a diameter partner P.
With no other partner, P violates precisely the disk at Z.
If P has a second partner R, use q=(1−a)P+aR, a=1−1/D.
Then qR=1, qP=D−1<1 and qZ>1 by the distinct rays of
length D. Every other hull letter L satisfies
```
 |qL|² ≤ 1−a+a² D² < 1
```
by the squared convex combination formula and D(D−1)<1.
A segment to an interior point proves positivity, as in
[1710](../n19-h9-six-diameter-endpoints-strict-gap-1710/theorem.md).
Each circle receives just one short arc by the other
unit disk cuts. Triple boundary contacts would force the
middle disk redundant: on the unit circle at that contact
the three centers lie in an open semicircle by comparison
with an interior point. Any other point in the two flank
disks is then strictly in the middle disk by the short
circle cut centered there. Normals on open arcs strictly
minimize their dot product on hull letters at the disk
center, so those arcs occur in cyclic hull order. Thus
a double uses a hull side, and only the inward common
unit intersection can be a nonvertex. The two doubles
supply **distinct** sides, regardless of other contacts.

## Three local transfers

Only the following parts of the earlier papers are used,
not their hypotheses that all nine hull letters give
contacts or that there are precisely twelve contacts.

* C9: the eight step-three equalities already force the
  regular nonagon by
  [1485](../n19-h9-nine-centers-twelve-spokes-noncyclic-1485/theorem.md).
  In fact then the ninth step-three chord is also unit,
  contrary to exactly eight marks.
* P9: the path order 4,0,5,1,6,2,7,3,8 and its six
  third steps and two extra marked chords are precisely
  those of
  [1488](../n19-h9-nine-centers-twelve-spokes-p9-excluded-1488/theorem.md).
  Its polynomial isolation and seven forced low ranks
  use those hull distances alone. Its final contradiction
  needs one inward double on any hull side, now proved.
* P7+2: the alternating path 4,0,5,1,6,2,7, the two
  intersections for vertices 3 and 8, and the sparse
  four-diameter clip hold as in
  [1490](../n19-h9-nine-centers-twelve-spokes-p7-edge-excluded-1490/theorem.md).
  The four diameters 04,16,27,38 have just one additional
  diameter on their endpoints. The two-variable certificate
  uses just the indicated hull distances, ranks at least
  1/256 in diameter units, and two different inward
  double contacts on sides, low to each other and to
  the remaining seven letters apiece. It tries every
  unordered pair of sides.

## Two chains with the ninth letter restored

F3 is mode 0 and F5 mode 1. Use clockwise order
```
       B P K Y F Q R Z A
       7 8 0 1 2 3 4 5 6 .
```
Temporarily omit Z. The remaining eight induce exactly
diameters BF,PQ,KR,YA and unit pairs BY,BQ,PF,PR,KQ,KA,FA,
plus YR in mode 1 only. Thus p≤3−2sqrt(2)<.172:
none of the cross lengths for any two of these four
diameters is a diameter, so the same line argument
gives 8 acos(1/D)≤π.

Use the first three trapezoids of
[1589](../n19-h9-eight-centers-low-spokes-excluded-1589/theorem.md).
These use only the high pairs just listed and cyclic order.
In a quadrilateral with equal diagonals D and two opposite
sides one, the other two sides of lengths x,y are parallel
with xy=p: place the first along the horizontal and subtract
squared lengths to the opposite letters, on the same
side, giving abscissas (x±p/x)/2 and equal heights.
Let l(z)=sqrt(1−z²/4), J be positive quarter-turn and
a=BP,b=FQ,c=PK,h=QR. Hence p=ab=ch. In the code c is
named g. As in 1589 use
```
 B=(0,0), P=(a,0), F=((a+b)/2,−l(a−b)), Q=((a−b)/2,−l(a−b)),
 v=((c+h)(Q−P)/2 + l(c−h) J(Q−P))/(1+p),
 K=P+c v,    R=Q−h v.
```
Here K is left of PQ. For any directed pair of points
u,v a distance r apart put
```
     j(u,v)=(u+v)/2−l(r) J(v−u)/r .
```
This is the right common unit intersection. Then
```
          A=j(K,F),         Y=F+(B−A) p/|B−A|²,
```
by the order KFA and the third trapezoid ABYF.
The first eight squared lows are a²,b²,c²,h², then
BK²,FR²,BR²,KF² computed as
```
   a²+c²+2ac v_x,   b²+h²+2bh v_x,
   1−p−2ah v_x,     1−p−2bc v_x.
```
Use all further lows to A and Y as well; check YR
against one in mode 1.

Now restore Z from KZ=D and YZ=1 in mode 0, D in mode 1.
Put
```
 f=KY,   e=(Y−K)/f,   u=(f²+p)/(2f) in mode 0, f/2 in mode 1.
 Z=K+u e−sqrt(1+p−u²) Je.
```
The sign is fixed because Z is right of KY. All six
remaining distances to Z are low. Retain any two side
junctions of the **nine-letter** order, each given by
j on successive letters, including the wrap pair. The
two must be low to one another and each low to all
seven hull letters not its supports.

## Exact replay

Use `python3 -B scan.py`, then
`g++ -std=c++20 -O3 chain.cpp -o chain && ./chain`,
with assertions enabled. Compare the concatenated output
to `replay.txt`. The three local transfers above use
existing certificates, not new runs of those programs.

Bisect a,b,c together starting on [1/128,1] through
depth 15, imposing h=ab/c in the same range. From depth
five restore Z and test all double pairs. Closed child
intervals cover the parent. Endpoint integers are in
units of 2^(−34), products widened, shifts and positive
reciprocals rounded outward, square roots corrected
against integer squares. Clip normalized directions
to component bounds [−1,1] and Y to [−2,2] since B is
the origin. Negative radicand upper bounds for Z
exclude the box; lower endpoints may be clipped to zero.

Clip squared lows to [1/16384,1]. Start an upper bound
on the first rank at their smallest upper endpoint.
At each next rank take the minimum of four times the
current bound, one and all upper endpoints of intervals
starting strictly above the bound. Each such interval
represents a rank at least the next, so this is a valid
upper bound. The seventh rank must reach all remaining
lower endpoints and its quadruple must reach one.
There are 875,771 and 700,722 rejected primary leaves,
respectively, none unresolved.

