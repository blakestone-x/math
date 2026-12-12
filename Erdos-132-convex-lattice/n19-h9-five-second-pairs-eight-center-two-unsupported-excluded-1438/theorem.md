# Two unsupported sites are impossible at five marks and eight centers

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting for Erdős–Pach #132, suppose there are nine strict hull
vertices, five second-length pairs among them, and eight hull
vertices with second-length contacts to the ten other sites.
At least **nine of the ten** other sites have such contacts.

This excludes just the last row of
[1437](../n19-h9-five-second-pairs-eight-center-fifteen-spokes-1437/theorem.md).
The other rows, with zero or one unsupported site, remain separate.

## Geometry and the minimum budget

Suppose there are two unsupported sites Z,W. Use 1437 and its
notation. Normalize the second length to one. In cyclic order the
strict hull H has vertices 0 through 8; C={0,...,7} are centers
and T=8 has no spoke (unit contact to a site outside H). The
eight supported sites Y lie on the boundary of the intersection
K of the unit disks centered at C, with eight positive short arcs
in center order. Seven junctions between successive arcs are
occupied, one is vacant at the pair g. One single site S lies on
the open arc centered at P. Pairs touching Y,Z,W have length
at most one.

Write G for the diameter graph, N(i) for its neighbor sets, A for
its nonisolated vertices, and B for the pivots, those vertices
with exactly two partners in C. Each pivot has a flank: its two
center partners form a consecutive pair in C of length h<1.
Let X denote the pivots with occupied flank junction. By 1437
X is nonempty. Write D for the diameter and m for the minimum.
We have
```
   D<1.18,     m<w(1)<.21,      D²−1>m²+sqrt(3)m,
   w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
```
For a pivot of flank length h, the unique nearest point of the
two partner disks is their near intersection, at distance w(h),
the geometric flank junction as in 1437. Thus a pivot in X has
m≤w(h) and can have a minimum to any site in K only at that
junction. A pivot with a minimum to a site in K has w(h)≤m,
whether or not its flank is occupied.

Consider the minimum edges
```
    M inside A,    L between A and Y,    R within Y,
    E = M union L union R.
```
By the strict-cone facts in 1437, M consists of hinges (H sides
with identical singleton diameter neighborhoods). By the
[projection theorem](../mixed-minimum-projection-vacant-junctions-1434/theorem.md),
L is a matching. Indeed no diameter triangle or four-cycle
exists, and each open hull chain between diameter ends has a
center since neither an H side nor a C side is a diameter
and T is the only noncenter. Every support of a site used in L
is a diameter partner of the active endpoint: for leaves this
is the projection theorem; with two or more partners, any other
support would form a diameter four-cycle by the support test
in 1437. If some flank in X belongs to M then m≤w(m). In
that case any pivot contributing to L must have flank length m,
by strict increase of w, and must use the actual junction by
uniqueness. Hence only the pivots in X with flank in M can so
contribute.

Each of Z,W has at most three minimum neighbors in **A union Y
including also T if inactive**, by part 3 of the projection
theorem (D≤1.2). Including ZW allows seven minimum pairs
altogether meeting Z or W. At least twenty minima are required.

* If T is active, we need |E|≥13.
* If T is inactive, it is a **strict hull vertex** and has at
  most three minimum neighbors, by the open inward semicircle and
  60° separation. Thus |E|≥10. No edge from T to Z,W will be
  used in E or as an extra edge of T: those are already allowed
  in the seven.

In either case Y is strictly convex. For inactive T, T lies in K
but is extreme in the original set, and Y union {T} is also
strictly convex: every supporting disk still exposes its
contact. In the respective polygon every minimum is a side.
For two Y sites at m their outward normals differ by at most
D+m<sqrt(3); for inactive T take an outward unit normal n
exposing T globally. If Ty=m at a site y supported by c,
then n·(y−c)>−m, again giving normal difference below sqrt(3).
Thus on the shorter normal turn any intervening vertex would
subtend a minimum chord at more than 60°, as in 1434.
In particular R consists of Y sides.

## Which sides must be lost?

For a center arc count a Y side as touching it if the boundary
chain between those successive Y sites uses any positive portion
of the arc. A side at m uses only pieces of chord length at most
m: the two supporting normals at its endpoints turn through
less than 90° on their shorter interval since D+m<1.39<sqrt(2).
This short turn must trace the portion without other Y sites by
the preceding angle argument. All forward chord vectors on
the portion lie in a sector of width below 90° by tangent
integration, so no partial chord is longer than the full one.
In particular if g occurs between those endpoints this applies
to **both pieces**, without a site at g.

Put
```
 b(h)=2 asin(h/2),    β(h)=2 asin(h/(2D)),
 δ(h)=asin(h/2)−asin(h/(2D)),    A₀=π/3−acos(D/2).
```
An arc of span above b(m) with no single, or above 2b(m)
with one single, therefore touches a lost side (a side not in
R). Only the side crossing g may pay for two arcs.

Here are the exact span tests. A partner of i outside B is
called loose for this argument. This need not mean a leaf
in the full graph. A pivot contributing to L is called mixed
in the span tests. Charge an arc at i in C if:

1. i≠P and i has a loose partner; or
2. i≠P, i belongs to X and i has a mixed pivot partner; or
3. i=P belongs to X, and has either two loose partners or a
   loose **center** partner and a mixed **center** pivot partner.

We use the scalar estimates in the arc-loss section of
[1423](../n19-h8-four-second-pairs-seven-center-two-unsupported-excluded-1423/theorem.md),
not its hull or occupancy reduction. We detail the geometric
transfer, including extra neighbors and the vacant junction.

* A loose partner U of i has **only i** as center partner.
  The unit projection along iU is interior to the i arc on K:
  for any other center V, VU≤1 and Vi≤D, giving projection
  distance squared at most (D−1)²+1/D<1 as in 1434. At
  either adjacent center also Vi≤1, since no C side is a
  diameter. The projection has angular margins at least A₀
  by the two-disk margin bound in 1434. This applies when U=T
  as well as when U is a center with an extra partner T. The
  two margins give span at least 2A₀>b(m) by rule 1 of 1423.
* A pivot partner of flank length f gives a geometric endpoint
  of the i arc, displaced from that partner's ray by δ(f) by
  the two right triangles in 1423. No occupation is needed
  for that endpoint calculation. If i belongs to X and has
  a mixed partner of flank f, then f≤h for i's own flank h
  by w(f)≤m≤w(h). For a mixed center pivot partner, the two
  outer diameters of the resulting three-edge path are
  disjoint by absence of a triangle. Their line angle is at
  most β(h)+β(f) and at least 2 acos((D+1)/(2D)): orient
  the diameter vectors to their smaller line angle and
  bound the sum by opposite sides, at most D+1 by crossing.
  Thus β(h)≥acos((D+1)/(2D)), giving h²≥D(D−1).
* For rule 2 unless rule 1 already applies, all partners
  are pivots. There can be at most two since they give
  distinct endpoints on this arc by the four-cycle exclusion.
  As i belongs to X these are its two center partners.
  The span is at least β(h)−2δ(1)>b(m) by (4) of 1423.
* For rule 3 with a loose center and mixed center pivot,
  use β(h)−δ(h)+A₀>2b(m), precisely the estimate in rule 3
  of 1423 since h²≥D(D−1). With two loose partners and
  h≤.47 their projections are at angular separation at least
  m/D, giving m/D+2A₀>2b(m) by (5) there since m≤w(.47).
  With h≥.47 at least one of the two center partners is
  loose. Use its margin, and either the projection of the
  other center partner or its geometric endpoint. This gives
  at least h/D+A₀−δ(1)>2b(m) by (6) there.

All these scalar estimates use D<1.19656 and m<w(1), true
here. Also D≤1+m: otherwise no minimum could join A to
any other site outside A by comparison with a diameter partner.
Then at most three hinges (1437), nine polygon sides and seven
edges meeting Z,W would suffice, fewer than twenty.

One further **end loss** uses the local triangle proof of
[1369](../n19-h9-three-second-pair-nine-center-one-unsupported-excluded-1369/theorem.md).
If a mixed pivot i with exactly two diameter partners has
its occupied flank UV in M, then w(m)=m. When U and V both
have their arc endpoints occupied and neither carries S,
their two arc sides cannot both be at m. Indeed the calculation
in the final section there uses only the three consecutive
junctions with both chords m, the two support distances to
U,V, and the fact that the two outer flanking centers are
within one of i. They cannot equal i since neither adjacent
center pair is a diameter, and i has no other diameter partner.
The center side bounds are at most one (sufficient since
3 asin(m/2)+π/3<π/2). It would give flanking centers with
projections separated by more than 1.22>D. This applies even
if i=T or if T lies between consecutive centers in hull order.

## The minimum census

Generate G by adding edges in increasing order, requiring
all centers active, disjoint diameters crossing, no vertex
with more than two center partners and every intermediate
diameter neighbor in a radial fan equal to T. Choose the one
gap g leaving X nonempty, the center P of S, and any subset
M of the hinges. Number Y from 9 through 16 in center traversal
order, inserting S before its center's outgoing junction if
the latter is occupied.

Choose every possible matching L under the support and pivot
constraints above. A branch can be dropped when even matching
every remaining eligible active vertex and taking all eight
Y sides would miss the bound on |E|. Choose every subset R
of polygon sides reaching that bound with M,L. A trial counts
G,g,P,M,L,R; the last two columns give the numbers remaining
after the indicated losses.

| T | Graphs with pivots | Graph-gap choices | Layouts through M | Trials | Span | End |
|---|---:|---:|---:|---:|---:|---:|
| Active | 147 | 1,168 | 22,280 | 61,482 | 308 | 0 |
| Inactive | 64 | 512 | 7,552 | 1,127,520 | 1,366 | 728 |

Thus only inactive T remains. The checker verifies **every**
surviving trial has |E|=10. Consequently T needs three
minimum neighbors in A union Y. Here we retain T as a strict
hull vertex, not as a site interior to the center polygon.

## The middle neighbor at T

At most one of these three neighbors can be active. Indeed
an active minimum neighbor U with partner Q makes angle UTQ
above 150°, as in 1434 since TQ≤1. In the inward semicircle
at T this puts TU and TQ within 30° of opposite ends.
Two active neighbors would have to lie at opposite ends by
60° separation, so their partner rays would also be separated
by more than 120°. Both partner distances are at least
D−m>.97, impossible at diameter D<1.18.

Thus exactly one neighbor is active, say U, and the two
others are the neighbors of T in the polygon Y union {T}.
They are consecutive in Y and their side F is not in R.
The checker tries all such F and U in A outside X unused
by L. Indeed X can use only its junction, and U cannot have
another minimum into K: any such direction at U lies within
30° of its diameter ray by the strict cone estimate in 1434.

Order the three rays in the open inward semicircle at T.
U is extreme among the three by the 150° argument and the
60° separations. Let y be the middle site. **Every support
of y must be a diameter partner of U.** Otherwise let c
be one that is not. It differs from U since Uy≤2m<1.
All three neighbors would be within one of c, so y is
farthest among them from c. By expanding squared distances
on the m-circle about T, the vector T−c (from c toward T)
would be angularly closest to Ty among the three rays. Its
direction would lie between the two adjacent angular midpoints,
strictly in the inward semicircle. But c is a site, so T−c
points into the opposite semicircle. This is impossible.

Of 5,764 extensions by U,F only 192 have a member of F with
all its supports in N(U). The checker verifies that in each
it is the unique single S, centered at P with PU=D. Indeed
a double with both supports in N(U) would give U in X.
The other member of F cannot also be supported by P: if
so, the two rays from T to these sites would make equal
and opposite angles with TP, whose cosine for r=TP is
```
       (r²+m²−1)/(2rm),       −.14/.97 < cosine ≤ m/2.
```
Here 1≥r≥D−m>1−.14m>.97. Both angles are between 80°
and 100°, while UT makes an angle above 150° with TP
at T. The four rays including TP cannot fit in an open
semicircle: with TP at zero and TU between 150° and 210°,
every successive gap is below 180°.

## The final 128 extensions

In each remaining extension the checker verifies all the
following:

* P belongs to X and uses its junction in L;
* some V distinct from U uses S in L, with N(P)={U,V};
* two adjacent pivots in G both have minima in L or to T.

Use a slightly stronger diameter bound for inactive T. The
checker verifies that each graph has three disjoint diameters
inducing only those three, or four disjoint diameters inducing
at most seven. In the former case the vector-sum angle bound
between any two is 2 acos(1/D), giving D≤sec(π/6)<1.155.
In the latter case the sparse-four packing of
[1414](../n19-h9-four-second-pairs-eight-center-excluded-1414/theorem.md)
gives D<1.143. In particular m<w(1)<.176.

Set P at the origin and project U,V radially onto the unit
circle there, obtaining U/D and V/D. The identities UT=TS=m,
VS=m, PT≤1 and PS=1 give
```
     |U/D−T|² ≤ (m²−(D−1)²)/D < m²/(4D),
     |V/D−S|² ≤ (m²−(D−1)²)/D < m²/(4D).
```
These follow by expansion, using D−1>sqrt(3)m/2. Thus the
flank h=UV satisfies
```
       h < 2Dm,        h² < D(D−1),
```
since 4Dm<4·1.155·.176<sqrt(3)/2. But w(h)=m at P.
Every pivot having a minimum into K has flank length at most
h by monotonicity. Apply this to the adjacent pair verified
above. The outer diameters are disjoint and their line angle
is at most 2β(h). As in the span argument it must be at least
2 acos((D+1)/(2D)), which forces h²≥D(D−1), a contradiction.

This exhausts the two-unsupported row. No assumption on
which five hull pairs are marked is needed after 1437.

## Verification

Run Python 3.10+ with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
python3 verify.py --ledger > ledger.txt
```
Each optional ledger line gives the diameter pairs, gap,
single center P, hinges, assignments L, sides R, active
neighbor U, bracketing side F, vertex V and adjacent pivot
edge. Read the first two and fourth fields in digit pairs.
The only new finite check is this combinatorial census;
the cited scalar inequalities and end loss are inherited.
