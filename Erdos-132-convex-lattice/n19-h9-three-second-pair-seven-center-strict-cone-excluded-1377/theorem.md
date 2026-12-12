# The seven-center, fully supported branch cannot have a strict diameter cone

**Theorem.** For a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices and exactly three
hull pairs at the second length, consider the fully supported row
`c=7,t=0,j=7` in [1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md).
Normalize the second length to one, let D be the diameter and m the
minimum. Then
```
                       D²−1 ≤ m²+sqrt(3)m.
```
Consequently, whenever two centers have a common diameter partner,
their mutual distance is one.  This is a restriction on the seven-center row, not its
exclusion.

## Setup and diameter graphs

Let H consist of the nine strict hull vertices (labels 0 to 8), C the
seven centers with a spoke, and I the ten remaining sites off H.
By full support and the cyclic disk argument of 1360, I has seven
sites at the seven successive junctions of the unit disk intersection
centered at C, and three single sites on open arcs. The disk arcs are
shorter than a semicircle, in cyclic center order. Every off-hull
distance to H is at most one and every pair in I is below one.
The sites I are in strictly convex position by the supporting disks,
so `m<π/10<.315` by the perimeter bound.

Let N(i) denote the diameter neighbors of i, A the set of active
vertices (nonempty N), and B the set of pivots i with exactly two
diameter neighbors in C. As before, C is contained in A. Put
`z=9−|A|` and `J=I ∪ (H−A)`. Each inactive hull vertex lies in
every center disk, whereas every member of I is exposed there,
so J is strictly convex. Its order restricts to the given order on I.

By rotation and reflection take the two noncenters in H to be 0 and
v with 1≤v≤4. Enumerate diameter graphs by requiring disjoint
edges to cross. By the
[fan bound](../n19-h6-diameter-fan-1198/theorem.md), every intermediate
diameter neighbor in radial order is outside C, and there are at most
two neighbors in C. We require all centers active. The verifier gets
1,538 labeled graphs and checks that each has three disjoint edges,
no triangle, no four-cycle, and that at each pivot the two center
partners (the flank) are consecutive in C. That last condition also
follows by crossing as in [1342](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md).

The smaller line angle γ between disjoint diameters satisfies
`2D cos(γ/2)≤D+1`: orient the diameter vectors to that angle,
add them, and bound by the sum of two opposite sides of the
quadrilateral. At most one side in that pair is a diameter.
The three unoriented directions modulo π have a gap at most π/3,
hence D≤1/(sqrt(3)−1)<1.37.

At each pivot P with flank length x≤1, the two center disks give
```
  m ≤ w(x) = sqrt(D²−x²/4)−sqrt(1−x²/4),   β = 2 asin(x/(2D)).
```
Here β is the angle at P between the two center partners. As in
[1337](../n19-h9-two-second-pair-unsupported-excluded-1337/theorem.md),
the occupied junction is the nearer intersection to P and uniquely
maximizes the axial projection of the two disks toward P. In particular
w(x) is the least possible distance from P into those disks. Both
w and β increase strictly in x. Every pivot having a minimum in J
therefore has w(x)=m and all such pivots have the same x.

## Counting under the contrary strict inequality

Suppose
```
                    p = D²−1 > m²+sqrt(3)m.                       (1)
```
Use only the local cone and disk arguments of 1342, which need (1),
m<.315 and the triangle and four-cycle exclusions, not the number of
noncenters. In particular (1) gives m<w(1), mD<p and the projection
lower bound `(p+m²)/(2m)>sqrt(D²−1/4)`.

* A minimum pair within A must be a hull side with identical singleton
  diameter neighborhoods, by the radius-D normal test followed by the
  exclusive-partner argument. Let M consist of the actual such minima,
  k=|M|. The graph check gives k≤3, and k≤1 if z=2.
* Each active vertex i has at most one minimum to J, since for any
  diameter partner the directions are strictly within 30 degrees of
  that diameter by the projection bound. Two active vertices at
  diameter distance or having a common diameter partner cannot
  share a minimum neighbor in J. For the latter claim the rays
  from the shared site to the two vertices both lie strictly within
  30 degrees of the direction opposite the common partner by (1).
* For any minimum from i to a site of I all its supporting centers
  c must satisfy the disk-margin restriction of 1342:
```
           c≠i,    ic not in M,    c in N(i) ∪ N(v) for every v in N(i).
```
  This uses only the unit bound on the other hull distances in
  the margin test, and 2m<1.
* An inactive hull vertex T can have at most one active minimum
  neighbor. Indeed for such an i and any diameter partner v of i,
  the angle iTv exceeds 150 degrees since Tv≤1 and (1) gives
  `cos(iTv)≤(m²−p)/(2m)<−sqrt(3)/2`.
  All rays at T are in an open semicircle. The rays to i and v must
  lie within the outermost 30-degree zones at opposite ends.
  Two minima cannot use the same zone, and if on opposite ends,
  their two partner rays would be more than 120 degrees apart
  with lengths at least D−m, giving distance greater than
  sqrt(3)(D−m)>D.

All minima within J except possibly a pair of inactive hull vertices
must be sides of J. For two members of I, the supporting unit normals
differ by at most D+m<sqrt(3). For an inactive T and X in I at m,
choose a unit supporting normal n at T for the entire configuration;
for a supporting center R of X,
`n·(X−R)=n·(X−T)−n·(R−T)>−m>−1/2`.
Hence the normal difference again is below sqrt(3).
The [normal test of 1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md)
applies in both cases; its proof needs just strict supporting
half-planes.

Write d=1 if two inactive vertices form a minimum diagonal of J,
and d=0 otherwise. Let L count sides of J not at m and r count
active vertices with no minimum to J. Since at least twenty minima
are required, counting the pairs gives
```
   20 ≤ k + (9−z−r) + (10+z−L+d),       L+r ≤ k+d−1.             (2)
```
In particular there is an active minimum to J, so D≤1+m.

## Insertions of inactive vertices

In fact **d=0**. Otherwise z=2 and L≤1 by (2). The two inactive
vertices T,T' are nonadjacent in J, so at one, say T, both
neighboring sides have length m. Their other ends X,Y lie in I
and are consecutive in I, thus on a common unit circle centered
at a center R. Since T lies beyond chord XY opposite R, take
coordinates
```
   T=(0,0),  R=(0,s),  X=(−a,b),  Y=(a,b),  b>0,
   a²+b²=m²,    s−b=sqrt(1−a²),    s≤1.
```
Here is why the side choice is forced: all members of I other
than X,Y are on the R side of XY (the short contact arc runs
between consecutive sites and the boundary is convex). More
explicitly the open short arc lies on the disk-intersection
boundary and the other boundary chain lies in the opposite
half-plane by convexity. The intervening vertex T in the enlarged
convex polygon must lie on the arc side.

Thus s>.94 and `b=(s²+m²−1)/(2s)<.17m`, so a>.98m.
The ray TT' lies inside angle XTY, separated by at least 60 degrees
from both sides. It therefore lies within 30 degrees of the upward
axis, and T' has height between sqrt(3)m/2 and m and horizontal
coordinate of magnitude at most m/2. At this height the triangle
RXY has half-width at least
`a(s−m)/(s−b)>.98m(.94−.315)>m/2`.
This puts T' strictly inside the hull, impossible.

Next, if **L=0**, no active vertex can have a minimum to an inactive
one. Indeed a consecutive chain X,...,Y in J inserting one or two
inactive vertices between consecutive members X,Y of I lies in their
common unit disk centered at R, with XY≤3m<1. Traverse J
counterclockwise. The first edge lies angularly between the
counterclockwise tangent at X and chord XY, since it points into
the disk and the inserted vertices lie on the arc side. The last
edge lies between the chord direction and the corresponding tangent
at Y. Hence the sum of the exterior turns at the insertions is
at most 2 asin(XY/2)<60 degrees: it is this directed angle from
first to last edge, with no wrap since the total turning of the
strict polygon is 360 degrees. Both rays from an inserted T to
its two neighbors are thus separated by more than 120 degrees,
and both neighbors are at m. A third minimum ray would have
to lie between them in the inward semicircle at T, at least
60 degrees from each. It then cannot make an angle greater
than 150 degrees with any ray in that semicircle, contrary to
the active-partner estimate above.

## Side losses

For the next tests first use the polygon of I alone. A regular
center P here has no single site on its arc and no diameter to either
adjacent center. Its two junctions give one I-side. Distinct such
sides still give distinct sides of J unless interrupted by inactive
vertices, which can interrupt at most z sides.

**Loss 1.** If P has a diameter partner W not in B, no other center
is at D from W. The unit projection along PW lies in the interior of
P's contact arc. Indeed centers other than P,W and the other diameter
partners of P contain the open segment PW strictly in their disks;
the distance to W is D−1, and the squared distance to another center
partner F is
`(D−1)²+FW²/D<1`
because FW≤1 and D(D−1)<1. The two adjacent centers have distances
at most one to P and W. As in the margin estimate of 1325 each
end of the arc is therefore at least
`π/3−acos(D/2)` in angle from the projection. Its endpoint chord is at
least `(sqrt(3)D−sqrt(4−D²))/2>w(1)>m` (strict convexity versus
strict concavity and common tangent at 1).

**Loss 2.** Let P be a regular center in B with all its diameter
partners in B having minima to I. Each such partner has P and
a consecutive center as its two center neighbors; with three or
more partners two would repeat the latter center, a four-cycle.
Thus there are just two partners, both centers. Let x be P's
flank length. Its partners have flank lengths at most x, by
w-monotonicity and their minima. Along a three-edge diameter path
with P and one partner internal, the two disjoint outer edges
make smaller line angle at most the sum of the two turns, hence
at most 2β. The earlier angle inequality gives
```
           β ≥ acos((D+1)/(2D)),    x ≥ x₀=sqrt(D(D−1)).
```
The arc endpoints of P are the two partner flank junctions. At P
the ray to each such junction differs from its partner ray by
`asin(y/2)−asin(y/(2D))`, y the partner's flank length, by the two
right triangles at the flank midpoint. This increases in y, so
the arc angle is at least
```
        f(x)=4 asin(x/(2D))−2 asin(x/2).
```
The derivative `2/sqrt(D²−x²/4)−1/sqrt(1−x²/4)` is positive for
0≤x≤1 and D≤1.315. We give the strict estimate on the whole
needed range. For `e=D−1≤.315`, the derivative of asin through
x₀/2 is below 1.06. Thus
```
 f(x) ≥ f(x₀) ≥ sqrt(e/(1+e))(1−1.06e)
      > 1.013 min(.315,2e/sqrt(3)) ≥ 2 asin(m/2).
```
Indeed separate two copies of asin(x₀/(2D)) and bound the
remaining difference by its derivative estimate. For e≤.27
compare with `1.013·2e/sqrt(3)` at .27, since the ratio decreases.
For `.27≤e≤.315` the squared lower bound has its minimum at one
of the ends (the derivative has sign of
`1−3(1.06)e−2(1.06)e²`). The last inequality uses concavity
of w(1) in D, (1), and the derivative of asin through .315/2.
Consequently this I-side also exceeds m.

Thus at most **L+z** regular centers in total may trigger a loss.

## A short flank and a shared single

Suppose a pivot with three diameter partners has two pairs from M
among those partners. Its flank length is at most 2m by the triangle
inequality. If that pivot has a minimum in I, every pivot with
such a minimum has the same flank length x≤2m.
This cannot coexist with a four-vertex diameter path component
whose internal vertices are both such pivots and whose ends share a
minimum neighbor. Indeed the two equal turns give the end separation
```
                D−x²/D ≥ D−4m²/D > 2m,
```
by the three-step calculation of 1337, or by taking the middle edge
horizontal (the two ends are on the same side by crossing).
The last inequality uses D>1+.86m by (1) and
`1+.86m−4m²>2m` for 0<m<.315. The shared minimum neighbor
requires at most 2m instead. The checker uses only four-vertex components entirely within C.

## Replay

For each diameter graph take every nonempty subset M of eligible
active minima (k≥1 by (2)), the multiset of three single-site centers,
and each L from zero to k−1. Assign each active vertex at most one
minimum to I (three distinct single slots and seven junction slots)
subject to the support and sharing rules above. If a pivot flank is
in M, then w(m)≥m, so a pivot with a minimum to I must itself have
its flank in M. In this case no other pivot may be assigned.
When z=L=0, a single on a center c's arc assigned to i needs
at least three single slots there if i,c are consecutive centers:
the junction has distance one to i, so its distance to the single
is at least 1−m>2m. If c is instead consecutive to a center at m
from i, at least two singles there are necessary since 1−2m>m.

At most `k−1−L` active vertices may be unassigned, plus z extra
if L>0 to allow minima to inactive vertices. This is (2) and
the insertion bound. Test side losses and then the short-flank
contradiction. For the latter the checker requires i,j to be
degree-one ends with neighboring partners v,w in B; both internal
vertices have degree two and all four vertices are centers.

Run `python3 verify.py` with assertions enabled. The exact
counts are in `replay.txt`. Every assignment fails. This excludes
(1). Finally, at every pivot m≤w(x); if x<1 then m<w(1) and
(1) holds, so every flank must be marked as claimed.
