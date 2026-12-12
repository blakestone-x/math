# Sixteen spokes at seven centers with one unsupported site: an inactive hull vertex is necessary

**Theorem.** Consider the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132. Let H be the nine
strict hull vertices, I the other ten sites. Normalize the second length
to one and write D>1 for the diameter. A unit pair from H to I is a
spoke; the hull vertices with spokes are the centers C. Suppose
there are sixteen spokes, seven centers and just one site Z of I
without a spoke. Then **some vertex of H has no diameter partner.**

There is no hypothesis on the number of unit pairs in H. This
excludes the all-active subcase only. Neither the inactive cases
nor other occupancies are excluded here.

## Setup and angular packing

Assume to the contrary that all nine vertices are diameter-active.
Let m be the shortest distance and Y=I−{Z}. The diameter is rare,
so in particular at least twenty pairs must be at m. As in
[1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md),
each I-site is at distance at most one from every site, and the
local bound of two spokes at a site of I gives seven doubles and
two singles in Y. The unit disks at C have a common intersection
K with interior (the ten sites of I cannot be collinear with only
seven available lengths below one). The positive short arcs in
center order and the seven junctions follow by the disk argument
in [1375](../n19-h8-at-least-three-second-pairs-1375/theorem.md).
Thus all junctions are occupied, and Y is strictly convex in
boundary order. **Z is not counted in this polygon.**

By [1379](../n19-h9-at-least-four-second-pairs-1379/theorem.md)
every active vertex has a diameter partner in C. For each i in H
let N(i) be all its diameter neighbors and let B be the set of
pivots, those vertices with two neighbors in C. There are at most
two by the fan bound; intermediate diameter neighbors cannot be
centers. The graph on C has minimum degree one and odd order,
so some pivot belongs to C.

These are precisely the graph inputs of the checker, together
with crossing of disjoint diameters. Place the two noncenters at
0,v in cyclic labels 0 to 8, with 1≤v≤4 up to symmetry. The
checker gets 261 labeled graphs. It checks absence of triangles
and four-cycles, that consecutive centers do not form a diameter,
and that each pivot's two center partners are consecutive centers.
Such a flank has length x<1 by the center-polygon diagonal argument
of 1379, which uses only the center degree bounds.

For disjoint diameters the smaller line angle is at least
`g=2 acos((D+1)/(2D))`, by adding the suitably oriented diameter
vectors and using the lengths of two opposite sides. Both those
sides cannot be diameters by the absence of a four-cycle. With no
other diameter among those four ends the lower bound is
`h=2 acos(1/D)`. In 177 graphs four disjoint diameters give
4g≤π by packing modulo π. In the other 84 graphs three disjoint
diameters have at most one further diameter among their six
ends, giving g+2h≤π since two of the three pairs enjoy the stronger
bound. Both imply D<6/5: at 6/5 one has cos g<.7 and
`cos h=7/18<sin(g/2)`, and both bounds increase with D.

At each pivot P, its two center disks give the least possible
distance from P into their intersection, attained uniquely at the
occupied junction:
```
   w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4).
```
Indeed the nearer of the two circle intersections uniquely
maximizes the axial projection toward P, and the other has
distance greater than one from P. Hence m≤w(x)<w(1), giving
```
   p=D²−1>m²+sqrt(3)m,     D>1+.86m,      m<.23.                 (1)
```
In particular no pivot has a minimum to Z, and a minimum from a
pivot to Y requires w(x)=m and the pivot's own junction.

We use the following local consequences of (1) from
[1342](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md).
They need the triangle and four-cycle exclusions and the upper
bound one on nondiameters, not the earlier occupancy. Every
minimum in H joins consecutive vertices with identical singleton
diameter neighborhoods. Every A in H has at most one minimum to I;
for each partner P the ray from A to such a neighbor is within
30 degrees of AP, and at that neighbor the angle subtending AP
exceeds 150 degrees, by the cosine law. If a center R supports
that neighbor, either AR=D or PR=D by the disk margin estimate
(2) of 1342. Within Y the minimum pairs must be sides by the
[normal test](../n19-h9-at-least-two-second-pairs-1325/theorem.md):
the outward unit normals from supporting disks differ by at most
D+m<sqrt(3).

## A short flank forces the correct support

Suppose A has exactly one **center** diameter partner P. If R
is a different center from A with PR=D and R≠P, then
```
                             AR < 2−D.                           (2)
```
Indeed AR is a side on C union {A}: a center strictly between A
and R on the chain avoiding P would require a diameter meeting
both PA and PR, hence a diameter to P by crossing, making that
center an intermediate fan neighbor. There is a center diameter
avoiding A,R and all their center partners. For clarity, the
excluded set within C has size at most four: A if present, R, P
and at most one additional center partner of R. At least three
centers remain, none incident to A or R by construction. Of
these at most one can be a partner of P since PR is a diameter,
and at most one a partner of the additional center since it is
paired to R. Thus some remaining center must be paired within the
remaining set. The diagonals of its quadrilateral with AR are
both at most one, whence D+AR<2 by strict diagonal sum. The
checker also confirms these side and avoidance assertions directly.

If AX=m with X in Y, the support of X must be P alone. Otherwise
a support R distinct from P satisfies PR=D by the margin estimate.
The isosceles triangle APR gives angle RAP below 90 degrees,
so angle RAX is below 120 degrees. Writing r=AR, we get
```
    1=RX² < r²+rm+m² < (1−.86m)²+(1−.86m)m+m² < 1
```
by (1), (2) and m<.23. Thus each nonpivot needs a single on
its own partner's arc for a minimum to Y. Two such vertices with
the same partner cannot share one minimum neighbor, since both
rays from it would lie within 30 degrees of the same direction,
violating 60-degree minimum separation.

## At most three minima at Z

First, **at most one** active vertex can be at m from Z. Suppose
A,B' are two (we use B' for a vertex, not the pivot set). They
are nonpivots; let P,Q be their respective center partners. They
are distinct by the common-partner argument and neither is the
other active vertex since AB'≤2m. Define q_R=Z−R for any center R.

If PQ≤1 then
`|q_P|,|q_Q|≥D−m>u=1−.14m>.96`.
The angle between these vectors is at most 2 asin(1/(2u)), by
expanding the squared distance between them. The rays from Z
to A and B' are each within 30 degrees of the corresponding
vector. Therefore
```
 AB' ≤ 2m sin(π/6+asin(1/(2u))) < sqrt(3)m+m².
```
Indeed the sine argument is below π/2, and the increase of asin
from 1/2 to 1/(2u) is at most (5/4)(.14m)/(2u)<m/2 by its
derivative. But
```
     2(A−B')·(Q−P)=AP²−B'P²+B'Q²−AQ² ≥ 2p
```
would give AB'≥p, impossible. In the remaining case PQ=D,
(2) gives B'P,AQ<2−D. The same identity yields
`2mD≥AB'·D>4(D−1)` (products of lengths), again impossible
by (1) and D<6/5.

Now suppose there are four minimum neighbors at Z. For any
selection of rays to these neighbors and a Y-site farthest
from its support R among this selection, q_R is in that ray's
closed angular Voronoi cell: expand the squared distances to R
on the circle of radius m. Each gap between successive rays is
at least 60 degrees.

If all four lie in Y, each of their cells is represented in this
way. But all the support vectors have lengths at least 1−m>.77
and mutual distances at most D<1.2, hence pairwise angles
strictly below 120 degrees. They fit in an arc shorter than
120 degrees: lift around one direction within 120 degrees on
each side; the two extremes then differ by less than 240 and
hence by less than 120 degrees. Such an arc cannot meet all
four cells, since the two whole intervening cells between
first and last each have width at least 60 degrees.

Otherwise there is one active vertex with center partner P and
three Y-sites. Put r=|q_P|, so 1≥r>u. All three Y-rays lie
within 100 degrees of −q_P, since their endpoints lie in P's
unit disk and their cosines against −q_P satisfy
```
          cos ≥ (r²+m²−1)/(2rm) > −.14/r > −1/6
```
and sin(10 degrees)>1/6 by tripling. Order these three rays
in this interval. The two angular midpoints around the middle
one are within 70 degrees of −q_P. Its support R has the middle
site farthest among the three, so q_R lies between those
midpoints, giving an angle of at least 110 degrees to q_P.
This contradicts `.96²+.77²>1.2²`, which makes the angle acute.
This completes the count at Z.

## Counting away from Z

Use the regular-arc losses proved in
[1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md)
with **the nine-site polygon Y**. Here are the precise transfers.
A regular center i has neither single on its arc, and the
endpoints of its arc are one side of Y. All neighboring center
distances are below one, D<1.2, and (1) supplies the strict
cone with m<.23, inside the bounds D≤1.315, m<.315 there.
Write U⊆B for the pivots with a minimum to Y.

* If i has a partner outside B, that partner has no other center
  partner, so the projected diameter lies in i's arc, with
  angular margin at least π/3−acos(D/2) at each end. By Loss 1
  the chord exceeds w(1)>m.
* If i is a pivot with all its partners in U, it has just two
  partners (verified for every such i even with B in place of
  U). Both are centers, their flank junctions are the two arc
  endpoints at i, and their flank lengths are no greater than
  i's by w-monotonicity and occupancy. By Loss 2 the angle at
  i is at least
  `4 asin(x/(2D))−2 asin(x/2)>2 asin(m/2)`,
  where x is i's own flank length: the three-edge diameter
  path gives x≥sqrt(D(D−1)) as there. Again the side is lost.

Neither loss uses the total number of singles or the absence
of an unsupported site; no enlarged polygon, insertion estimate
or final assignment bound from 1377 is used.

Let M be all candidate hull minima (consecutive pairs with
identical singleton diameter neighborhoods), R the set of center
partners of nonpivots, and S the multiset of the two single-site
centers. For each graph try every U and S. If b regular centers
lose sides by the two tests above, the number of minima avoiding Z
is at most
```
             |M| + |U| + sum_{s in S} [s in R] + 9 − b.
```
The sum counts with multiplicity, allowing both singles on the
same arc to be used by different vertices. Each single can be
used by at most one vertex by the common-partner argument.

Run `python3 verify.py` with assertions enabled. Across 85,008
ledgers the maximum is sixteen. Adding at most three pairs at Z
gives at most nineteen minimum pairs, a contradiction.
