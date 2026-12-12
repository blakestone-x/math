# Eight centers and one unsupported site are incompatible at seventeen spokes

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 with nine strict hull vertices and exactly
three second-length hull pairs, the case `(c,t,j)=(8,1,8)` of
[1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md)
is impossible. The companion result
*One unsupported site at seventeen spokes rules out nine centers*
therefore implies that every off-hull site must have a spoke.
This does not settle the remaining fully supported cases.

## Contact data

Use second length one, diameter D, minimum m. In cyclic hull order
0 through 8 let the eight centers be C={0,...,7} and the remaining
hull vertex T=8. The supported set Y consists of eight occupied
junctions between successive centers (including 7 and 0), and a
single site S in an open arc. The unsupported site is Z. Every
off-hull site has distance at most one to every site. The set Y is
a strict convex nine-gon, in cyclic order on the boundary of the
unit disk intersection. These facts follow from the contact setup
of 1360.

Use the [sterile reduction](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md)
only for local geometric facts. Write N(i) for the diameter neighbors of i,
A for the diameter-active hull vertices (including C), and
```
                B = {i in A : |N(i) ∩ C| = 2}.
```
Call the vertices in B pivots, even if they have degree three
or are T themselves. Disjoint diameters cross; at every vertex every
intermediate diameter neighbor in angular order must be T, by the
fan argument. Thus no vertex has more than two diameter neighbors
in C. There is no diameter triangle or four-cycle by the crossing
and degree argument in the sterile reduction. That argument uses
at least eight active hull vertices, not the number of single
contacts. At each pivot its two center partners are consecutive in
C and have an occupied flank junction. These are the only contacts
we require at this stage.

We enumerate the same diameter graphs directly by choosing mutually
meeting or crossing edges, limiting the neighbors in C and requiring
every center active and every intermediate neighbor to be T. For
B empty the only possibilities are
```
            04 15 26 37,   with optionally 38 or 48.
```
They are already excluded by the three eight-center rows in 1360:
the incidence lists use only the diameter graph, marks and occupied
junctions. In particular if T is inactive it still lies in every
center's closed unit disk, with all junctions already occupied.
Neither the wing nor the joint certificate uses any single site.
Hereafter B is nonempty. There are 211 graphs: 119 with T active
and maximum degree two, 28 with T active and maximum degree three,
and 64 with T inactive. On every graph the checker verifies that
two consecutive members of C cannot be diameter partners.

## Geometric bounds for the ledger

For a pivot i let x be the separation of its two center partners.
Write β for the angle between the two corresponding diameter rays.
The distance from i to their occupied junction is
```
 w(x) = sqrt(D²−x²/4)−sqrt(1−x²/4),      x=2D sin(β/2).
```
It is the minimum possible distance from i into those two disks,
and both w and β increase strictly with x. We have x≤1. The strict
flank selection in 1342 gives some such x<1: a genuine hull side
cannot be a unit pair by the disjoint-diameter diagonal test, and
if an across-T flank is a unit pair, T itself has two center partners
forming a genuine hull side. This selection uses only the diameter
fan and full occupancy of the eight junctions. Thus
```
 m<w(1),       D²>1+sqrt(3)m+m²,        mD<D²−1.                  (1)
```
The checker also finds either four disjoint diameters (157 graphs)
or three disjoint diameters with no other diameter among their six
endpoints (54 graphs). As in the nine-center companion, the smaller
line angle between disjoint diameters is at least
2 acos((D+1)/(2D)), or at least 2 acos(1/D) when all four cross
pairs have length at most one. This is obtained by bounding the length
of the sum of the suitably oriented diameter vectors by the sum of
two opposite sides. Packing the directions modulo π gives
D<59/50 in both cases, hence m<21/100.

Use the following consequences of (1) from 1342. They do not require
all sites to be supported.
* Any minimum pair within A must be a hull side whose ends have
  identical singleton diameter neighborhoods. Denote the set of
  such actual minimum pairs by M.
* Any i in A has at most one mixed minimum (a minimum to an off-hull
  site); two active vertices with a common diameter partner cannot
  share one. For a minimum to a site in Y every actual support
  center c of that site must satisfy
```
   c≠i,   ic not in M,    c in N(i) ∪ N(v) for every v in N(i).
```
  For i not in B we nevertheless allow a minimum to a junction
  whenever the allowed list contains consecutive centers. In
  particular this handles i=T with a degree-three partner; it
  would not be safe simply to require a single site for every
  degree-one vertex.
* The minimum pairs within Y are sides by the normal-direction
  test of [1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md):
  the outward unit normals differ by at most D+m<sqrt(3).
  An inactive T is treated separately: being a strict hull vertex,
  it has at most three minimum neighbors in total by 60-degree
  separation in an open semicircle.

## At most four minima from Z to A and Y

We adapt the angular test of
[1368](../n19-h8-eighteen-spoke-unsupported-minimum-degree-1368/theorem.md);
we do **not** use its eight-hull theorem as a black box.
Suppose there are five such neighbors, including an active vertex if
present. Their directions from Z are separated by at least 60 degrees.
For each chosen Y-site choose a support center R, and for each chosen
active vertex choose a diameter partner R. Put q_R=Z−R. Its length
is at least 1−m>.79, and for a diameter support at least
D−m>1−.14m>.97 by (1). Thus any two support vectors make an
angle less than 100 degrees: their cosine exceeds
`(2(.79)²−(1.18)²)/(2(.79)²)>−1/6`
by the cosine law (a nonnegative numerator needs no estimate).
Here sin(10°)>1/6 by tripling. If one vector is a diameter support
their angle is acute since `.97²+.79²>1.18²`.

On any subset of the chosen rays, if a neighbor supported by R
is farthest from R among that subset, its ray is angularly nearest
to q_R among that subset, by expanding squared distances. Thus q_R
lies in the closed cell between adjacent angular midpoints.

If all five neighbors belong to Y, each is farthest for its own
support, so all five cells are represented. But all q_R directions
fit in an arc of length less than 100 degrees. Indeed lift them
within 100 degrees on either side of one of them; the two extremes
then differ by less than 200 degrees and hence less than 100 by
their pairwise angle bound. Such an arc cannot meet all five cells:
the three intervening cells between first and last each have width
at least 60 degrees. Equivalently, ordering one representative per
cell around the circle, their span omitting any one cyclic gap is
at least 180 degrees, even if some representatives coincide.

Otherwise let an active neighbor have diameter partner V. For
r=|q_V|≤1 its ray makes angle below 30 degrees with q_V, since
`(D²−r²−m²)/(2rm)>sqrt(3)/2`. Thus no other neighbor is at D
from V; the other four lie in its unit disk. Their directions
lie within 100 degrees of −q_V, since their cosines against −q_V
are at least
`(r²+m²−1)/(2rm)>−.14/.97>−1/6`.
Order them in that interval. The two extremes cannot both be
active vertices: their directions have smaller angle greater
than 160 degrees (span at least 180 and below 200), whereas their
diameter supports make an acute angle and differ from their rays
by less than 30 degrees each. Choose a middle active vertex if
possible; otherwise both middle sites lie in Y and we can choose
a middle one flanked by two Y-sites. Within that triple the
middle site is farthest for its own support. Both adjacent angular
midpoints are within 70 degrees of −q_V, by 60-degree separation.
The support vector makes angle greater than 110 degrees with q_V,
a contradiction.

## Lost sides

A center P is regular if it does not support S. Its two arc endpoints
then form a side of Y, different for different regular centers.

* If W is a diameter partner of P not in B, every center other
  than P has distance at most one to W. The regular endpoint-loss
  argument in the nine-center companion applies with disks only
  at C. To spell this out, the unit projection along PW is inside
  P's arc: centers other than P,W and P's other diameter partners
  contain the open segment; W itself, if a center, is within
  D−1. For any other center partner F of P the squared distance is
  `(D−1)²+FW²/D<1`. Each adjacent center has distance at most one
  to P and W. Hence the angular margin on each end is at least
  `π/3−acos(D/2)`, giving a chord strictly larger than w(1).
  Thus this regular P loses its minimum side.
* Now suppose P is regular, belongs to B and every diameter partner
  of P lies in B. There can only be two partners. Indeed each such
  partner has P and a consecutive center as its two center neighbors;
  three partners would repeat the consecutive center, giving a
  four-cycle. The angular short-turn argument in the companion now
  applies. Explicitly, a minimum side at P requires
```
 β_P ≤ 2 asin(m/2) + 2 (asin(1/2)−asin(1/(2D)))
     < acos((D+1)/(2D)).
```
  The two flanking junctions are those of the two partner pivots;
  each junction ray differs from its partner ray by at most the
  displayed asin difference. The final bound is (2) of the
  companion: the first line is at most
  `(2/sqrt(3))(D−1)(1.01+1/D)<sqrt((D−1)/D)` for 1<D<59/50.
  Each partner W has a second center neighbor, and the
  outer diameters on the resulting three-edge path are disjoint
  (no diameter triangle). Hence β_W>β_P by the line angle bound.
  Its w value strictly exceeds that at P, which is at least m by
  occupancy. Thus W cannot have a minimum to Y. Equivalently if
  such a partner has a minimum to Y, P loses its minimum side.

## Complete ledger

For each graph take every subset M of the candidate active hull
minima and every choice of the support c of S. Take every subset U
of B to represent the pivots with a minimum to Y, with one restriction:
if M contains a pivot's flank, then w(m)≥m, so only pivots whose
own flank belongs to M can be in U.

For i in A outside B form the allowed center list above. If it
contains consecutive centers, credit a mixed minimum without
checking any conflict. Among the other vertices try every subset Q
whose lists contain c. They need S, so forbid two of Q with a
common diameter partner. This can only overcount.

Apply the two lost-side rules, using U in the second. Subtract
the number of distinct lost regular sides from nine. Add |M|, |U|,
the unchecked credits, |Q|, and three when T is inactive.
On 50,968 active-T and 18,564 inactive-T ledgers the total is
always at most fifteen. This covers every minimum except those
joining Z to A or Y, already bounded by four. In particular a
possible ZT pair when T is inactive belongs only to the three
extra credits. The total is at most nineteen, contradicting the
required twenty.

Run `python3 verify.py` with assertions enabled. The checker
enumerates the diameter graphs, the angular matching certificates
and the relaxed minimum ledgers. The only earlier mark-mask
exclusions needed are the three no-pivot graphs specified above.
