# Sixteen spokes at seven centers with one unsupported site: both noncenters must be inactive

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting, suppose there are nine strict hull vertices,
sixteen spokes at the second length, seven centers and one unsupported
site outside the strict hull vertex set. Then the two noncenters in
the hull vertex set both lack a diameter partner. There is no
assumption on the number of second-length hull pairs.

The companion *Sixteen spokes at seven centers with one unsupported
site: an inactive hull vertex is necessary* excludes the all-active
case. Here we exclude exactly one inactive vertex T, not the case
of two inactive vertices.

## Geometry retained with one inactive vertex

Use the companion's notation. H is the nine-vertex hull set,
A=H−{T} the active set, C the seven centers. The other ten sites
are the unsupported site Z and the nine-site supported polygon Y
with seven occupied junctions and two singles. We write D for
diameter, one for second length, m for minimum. A pivot is a vertex
with two center partners at D; the set of pivots is B. Write U
for the pivots having a minimum to Y.

Every vertex in A has a center partner by
[1379](../n19-h9-at-least-four-second-pairs-1379/theorem.md).
The disk, fan and odd-center arguments in the companion do not
require T active. Repeat the enumeration with just eight active
vertices. All the same graph assertions hold, including the
absence of triangles and four-cycles, the consecutive center
flanks, and the angular packing certificates (160 four-edge
and 240 three-edge certificates). Thus again
```
  D<6/5,   D²−1>m²+sqrt(3)m,   D>1+.86m,   m<.23.
```
As in the companion, the only minima within A join consecutive
hull vertices with identical singleton diameter neighborhoods.
Call the actual set of these pairs M. All minima from A to Y are
either from pivots to their own flank junctions or from nonpivots
to singles on their unique center partner's arc. In particular the
short flank bound AR<2−D of the companion holds for an active
nonpivot with center partner P and a different center R with PR=D
(R distinct from the nonpivot); its proof uses just the center
graph and the one active nonpivot, not activity of the other
noncenter. All 1,504 such tests are also repeated directly.
Each single can serve at most one active nonpivot. The
companion's two-active-neighbor argument applies verbatim to
active vertices: Z has at most one minimum to A. Pivots cannot
attain a minimum at Z or T, since both belong to the disk
intersection and the unique nearest point of the two flank
disks is already an occupied junction.

## Extending the bound at Z

Again Z has at most three minimum neighbors **in total**.
For a minimum at T, choose as its representative a unit outward
supporting normal n of the whole hull there. In any selected set
of minimum neighbors at Z containing T, n belongs to the angular
Voronoi cell of ZT by the supporting inequality. For each center R,
```
                n·q_R = n·(Z−T)+n·(T−R) ≥ −m,     q_R=Z−R.
```
Suppose four neighbors are chosen. With none active, the Y-sites
still have their supports farthest at them since T belongs to
every center disk. Their representatives have lengths at least
1−m and pair angles below 120 degrees, and the angle of n to
each is also below 120 degrees by m/(1−m)<1/2. Thus the four
represented cells are impossible as in the companion.

If one active neighbor occurs, use its center partner P. The
other three sites are all in P's disk, so their rays lie within
100 degrees of −q_P just as before. For the middle ray, its
representative is within 70 degrees of −q_P by the two adjacent
angular midpoints. A Y-site is impossible by the same acute
angle estimate. For T the angle to q_P is also below 110 degrees:
the cosine is at least −m/|q_P|>−1/4 since |q_P|>.96, and
sin(20 degrees)>1/4 by tripling. This proves the bound.

## Insertion cost

The set J=Y union {T} is strictly convex, since T is a strict
hull vertex and all of Y retain their exposing unit disks.
Every minimum within J is a side. This is the normal test as
before for two points of Y, and for T and a supported neighbor X
at m use `n·(X−R)>−m>−1/2` for any support R of X.

At most one active vertex has a minimum to T. Indeed for any
such i and a diameter partner v the angle iTv exceeds 150
degrees by the strict cone and Tv≤1. All rays at T lie within
an open semicircle; thus i,v occupy opposite outermost 30-degree
zones. Two minima cannot use the same zone, and if in opposite
zones their partners would make angle over 120 degrees with
lengths at least D−m, impossible since sqrt(3)(D−m)>D.

If there is such an active minimum at T, at least one of the two
sides of J incident to T exceeds m. This is the local insertion
argument of [1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md):
if both have length m, their ends X,Y' are consecutive in the
supported polygon on the same unit arc, with XY'≤2m<1. The turn
at the inserted T is bounded by the difference of the two arc
tangents, at most 2 asin(XY'/2)<60 degrees, since T is in the
disk on the exterior side of the chord. Thus TX,TY' span more
than 120 degrees. A third minimum ray in the inward semicircle
would have to lie between them, at least 60 degrees from both,
incompatible with its angle over 150 degrees to a partner ray.
This costs a **side incident to T**, independently of any lost
side of Y not interrupted by T.

## A stronger regular-side loss

For a center P without singles, count its side in Y as lost if
it has any diameter partner outside B, by Loss 1 of 1377 under
the bounds above. We also count it as lost if P is a pivot, all
its partners are pivots, and **at least one** belongs to U.

Here is the latter proof. The graph test gives just two partners
of P in this case, both centers. Their two flank junctions are
the endpoints of P's arc, since their other center partners are
distinct by absence of a diameter four-cycle and each is adjacent
to P in C. Put x equal to P's flank length and
```
 β=2 asin(x/(2D)),       δ(y)=asin(y/2)−asin(y/(2D)).
```
The partner in U has flank length at most x by the strictly
increasing junction distance w of the companion, and the other
has flank length at most one. As in Loss 2 of 1377, use the
three-edge diameter path through P and the partner in U.
The two outer edges have smaller line angle at most 2β and at
least 2 acos((D+1)/(2D)). Thus x≥x₀=sqrt(D(D−1)). The junction
rays differ from the corresponding partner rays by δ of the
respective flank lengths. Since δ increases, the arc angle is
at least
```
        β−δ(x)−δ(1)=3 asin(x/(2D))−asin(x/2)−δ(1).
```
This increases with x by direct differentiation for D<6/5,
x≤1. Write e=D−1. At x₀ we have β≥sqrt(e/D),
δ(x₀)≤.52e sqrt(e/D) since the derivative of asin up to x₀/2
is below 1.04, and δ(1)≤e/sqrt(3). Therefore the arc angle is
at least
```
      .896 sqrt(e/D)−e/sqrt(3) > 2.02 e/sqrt(3) ≥ 2 asin(m/2).
```
Indeed .896²>(7/4)²(6/5)(1/5) and 7/4>3.02/sqrt(3).
The last inequality uses m<w(1)≤2e/sqrt(3) by concavity and
the derivative of asin through m/2 below 1.01. Hence the side
is lost.

## Ledger

For every graph take all subsets M of eligible pairs, all
subsets U of B and every multiset S of two single centers.
Write R(c) for the number of active nonpivots with center
partner c. If b regular sides are lost by the preceding tests,
at most one of them is interrupted by T. Together with the
separate insertion cost this bounds the number of minima not
involving Z by
```
       10 + |M| + |U| + sum_c min(R(c), multiplicity_S(c))
             − max(0,b−1).
```
Across 209,664 ledgers the maximum is seventeen, attained
108 times. Two further necessary tests remove them:

* If a pair of M lies within C, it is the flank of a pivot, so
  w(m)≥m. Every pivot in U must then have flank length m and
  its flank must itself belong to M. This removes 72 ledgers.
* If a pivot in U has exactly three diameter partners and two
  pairs among them are in M, its flank has length at most 2m.
  All pivots of U have the same flank by length, since w is
  strictly increasing. Two of them cannot be diameter partners:
  otherwise taking one other center partner at each end gives
  disjoint outer diameter edges by absence of a triangle.
  The angle argument above gives flank length at least
  sqrt(D(D−1))>2m, since .86(1+.86m)>4m for m<.23.
  This removes the remaining 36.

Run `python3 verify.py` with assertions enabled. The maximum
after these exclusions is at most sixteen; adding the bound
three at Z contradicts the required twenty minima. This leaves
only two inactive hull vertices in this occupancy.
