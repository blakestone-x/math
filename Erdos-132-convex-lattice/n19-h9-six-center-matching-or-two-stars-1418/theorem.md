# Six occupied arcs force either a matching or two diameter stars

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose there are nine strict hull
vertices, six centers and sixteen spokes. Write C for the six
centers, normalize the second length to one, and let D be the
diameter and m the minimum. Exactly one of the following two
structural alternatives is necessary:

1. If D²−1≤m²+sqrt(3)m, **every diameter-active hull vertex
   has exactly one diameter partner in C**. In particular the
   graph induced on C is a matching of three edges.
2. If D²−1>m²+sqrt(3)m, **the entire active diameter graph
   consists of two disjoint stars**. Both hubs belong to C
   and each has exactly two leaves in C. All other active
   vertices are additional leaves of these stars.

These are necessary conditions only; neither family is asserted
realizable or excluded. They apply in particular with four
second-length hull pairs, but the proof needs no count of them.

## The full disk intersection and the graph census

Let H be the nine strict hull vertices, I the ten remaining
sites, and V=H−C. As in
[1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md),
all distances to I are at most one and all pairs within I
are below one. A spoke is a unit pair from H to I. Each I-site
has at most two spokes, and the number of spokes is the number
of supported sites plus the number of occupied junctions of
the intersection K of unit disks centered at C. The six arcs
are positive and shorter than semicircles in cyclic center
order. Thus all ten sites are supported, with all six junctions
occupied and four singles on open arcs. I is strictly convex
in contact order and m<π/10<.315 by its perimeter.

Every center is active by the farthest-point argument. Every
active vertex has a partner in C by the disk absorption proof of
[1379](../n19-h9-at-least-four-second-pairs-1379/theorem.md):
K lies in each noncenter's unit disk since this holds at all
arc endpoints and extends over each short arc. A vertex with
no center partner belongs to K and cannot be diameter-active.

Use cyclic labels 0 through 8. For the three noncenters take
0,u,v with u≤v−u≤9−v, since rotation and reversal permit every
permutation of the three cyclic gaps. Enumerate simple diameter
graphs G in increasing edge order. Require disjoint edges
to cross, the preceding activity and partner conditions,
at most two center partners and no intermediate diameter
neighbor in C by the [fan bound](../n19-h6-diameter-fan-1198/theorem.md).
Write N(i) for diameter partners, A for active vertices,
z=9−|A|, and B for pivots (two center partners). The checker
verifies on all 1,745 graphs:

* No triangle or four-cycle; no consecutive centers at D.
  Every pivot flank (the pair of center partners) is consecutive
  in C. A pivot with all partners in B has just two partners.
* There are two disjoint diameters with no further diameter
  on their four ends. Orienting these vectors to the smaller
  line angle, their sum has length at least sqrt(2)D but is
  a sum of two vectors of length at most one. Thus D≤sqrt(2)
  and D+m<sqrt(3).
* There are at most five hull sides whose ends have identical
  singleton diameter neighborhoods.

For a pivot with flank length x≤1, the uniquely nearest point
in the two flank disks is its occupied junction, at distance
```
              w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4) ≥ m.
```
This is the perpendicular-bisector projection argument of
[1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md);
the other intersection is farther than one. The function w
is strictly increasing. In the nonstrict alternative m≥w(1),
so every pivot flank would have length one. Against each
disjoint noncrossing diameter this would require both diagonals
to be diameters by strict diagonal sum. The checker finds that
in every graph having pivots at least one flank fails this test
(`near_mark`). Thus there are no pivots, proving alternative 1.

## Minimum diagonals at three insertions

For the remainder suppose
```
                D²−1>m²+sqrt(3)m,       D>1+.86m.               (1)
```
Let J=I∪(H−A). This is a strictly convex polygon since inactive
vertices lie in K and are globally exposed, while I-sites remain
exposed by their disks. The inactive vertices are insertions into
sides of I. Each side XY of I lies on one common supporting arc
at a center P. Insertions there are in the unit disk at P and
strictly beyond chord XY opposite P, by the contact order and
convexity. The total exterior turn at the insertions on this
side is at most 2 asin(XY/2)<60 degrees by the tangent argument
of 1377: the first and last edges are between the endpoint
tangents and the chord on the minor-segment side.

Let L count sides of J longer than m and let d count minimum
diagonals between inactive vertices. We claim **L≥d**.
For an insertion alone in its slot and incident to such a
diagonal, at least one neighboring side exceeds m. Otherwise
the triangle argument of 1377 puts its diagonal neighbor inside
the triangle PXY. That local argument uses only m<.315, the
common arc and the two incident minimum sides.

If all insertions have distinct slots, charge one such loss
at each vertex incident to a diagonal. These losses are
distinct and suffice since z≤3. If all are in one slot, a
diagonal requires three insertions. With L=0, the two steps
between the three would both be m with exterior turn below
60 degrees, and the outer separation would exceed m.

It remains to consider two insertions T,T′ together in one
slot and S alone in another. Any diagonal uses S, so at least
one loss is charged there if d>0. If d=2 and L=1, then
```
               XT=TT′=T′Y=TS=T′S=m.
```
In coordinates T=(−m/2,0), T′=(m/2,0) with J above TT′,
the other insertion S=(0,sqrt(3)m/2). Write
```
  X=(−m/2−m cos α,m sin α),   Y=(m/2+m cos β,m sin β),
  P=(x,y),
```
where α,β are exterior turns below 60 degrees. P is on the
inner side of directed chord XY. The vertical component from
the chord midpoint to P is
`sqrt(1−XY²/4)·(Y_x−X_x)/XY`.
As XY≤3m and the horizontal span exceeds 2m, y>.88·2/3>m.

Reflect if necessary so x≥0. From PT′≤PY=1 we obtain
```
          (x−m/2) cos β ≤ m/2−y sin β ≤ (m/2) cos β.
```
Hence x≤m, so |Y_x−x|≤3m/2 and y≥sqrt(1−9m²/4)>.88.
Consequently y>sqrt(3)(|x|+m/2), which puts S strictly
inside the triangle PTT′, contradicting global exposure.
This proves L≥d in all cases.

## The strict ledger

We specify the transfers of the local estimates of 1377 and
[1397](../n19-h9-sixteen-spoke-seven-center-one-inactive-strict-cone-1397/theorem.md).
They use (1), the size and graph properties above, not the
previous number of centers.

* The actual minimum set M inside A consists of hull sides
  with identical singleton diameter neighborhoods. Each active
  vertex has at most one minimum to J (a mixed minimum), and
  two active vertices at D or with a common partner cannot
  share a mixed neighbor. These are the radius-D normal,
  exclusive-partner and open 30-degree cone bounds of 1377.
* All minima within J except possibly between insertions are
  sides. The unit disk normals at a minimum within I differ
  by at most D+m<sqrt(3). A globally exposing unit normal at
  an insertion at m from an I-site has dot product greater
  than −m with the site's supporting unit normal. Thus the
  strict normal test applies in each case.

If r active vertices lack a mixed minimum, count the required
twenty minimum pairs:
```
 20 ≤ |M|+(9−z−r)+(10+z−L+d),   0≤L−d≤|M|−1−r.                 (2)
```
In particular |M|≥1 and r≤4. Some active vertex has a mixed
minimum, so D≤1+m because its partner is within one of that
neighbor.

**Every mixed minimum is to I.** A pivot must use its own
occupied junction by uniqueness above. Any other active i has
just one center partner P. Both arc ends at P are occupied,
the adjacent centers are within one of P, and i is within one
of every other center. The local projection argument of 1397
therefore forbids a minimum to any insertion. Explicitly, the
unit projection along Pi lies on the open arc of P, with
angular margins at least π/3−acos(D/2). For an insertion T
with Ti=m, angle iTP would exceed 150 degrees, placing PT
inside those margins by the same disk-margin estimate. The
two occupied endpoints give an arc span below 120 degrees
since both are in i's unit disk. A globally exposing normal
at T makes angle strictly between 60 and 90 degrees with T−P;
the occupied endpoint on its side would project beyond T.

Take every nonempty subset M of the candidate sides and assign
each active vertex to one of the six junctions or four singles,
or to no mixed minimum. Impose the sharing rules and r≤|M|−1.
Singles are introduced in order of first use, with repeated
centers permitted. For each support c of an assigned site at m
from i, the necessary tests of
[1388](../n19-h9-sixteen-spoke-seven-center-full-support-strict-cone-excluded-1388/theorem.md)
are
```
       c≠i,   ic not in M,   c in N(i)∪N(v) for every v in N(i).
```
When ic is not a diameter its local angle test gives ic>2−D,
so every disjoint noncrossing diameter requires at least one
diameter diagonal (`near`). Pivots are restricted to their
own junction, without needing to recheck its support tests.
If any pivot flank is in M, then w(m)≥m and only pivots
with flank in M can have a mixed minimum.

## Protected double losses

For z≤2 we use one more test. Suppose P is a center pivot
with no singles on its arc and every diameter partner is
a pivot assigned to its junction. There are exactly two such
partners, both centers. Write X,Y for the two junctions they
supply on P's arc; these are distinct by no diameter four-cycle.

First, XY>m by **Loss 2** of 1377. To check applicability,
if P's flank length is x, its partners' flank lengths are
at most x by w-monotonicity. On a three-edge diameter path
the two outer disjoint diameters give x≥sqrt(D(D−1)).
The same two angular displacement bounds give arc angle
```
       α ≥ 4 asin(x/(2D))−2 asin(x/2) > 2 asin(m/2).
```
The last inequality is precisely the scalar estimate there on
D≤1.315, m<.315, m<w(1). No other arcs or single counts
are used.

Second, no insertion in this side can be at m from X or Y.
Use the **double** argument of
[1385](../n19-h9-sixteen-spoke-seven-center-one-unsupported-excluded-1385/theorem.md)
with the following explicit range check. Both partner rays
at P point beyond their corresponding arc ends by the
bisector geometry there. Each assigned partner flank is
strictly below one since m<w(1); the angular displacements
are below 30 degrees. The endpoint chord is below one and
the two partners are at most one apart, hence
```
 α/2 ≤ asin(1/(2D)) ≤ π/6−(D−1)/(2D) ≤ π/6−η/2,
 η=asin(m/2).
```
Indeed (D−1)/(2D)>.86m/(2·1.315) and η≤1.013m/2.
Thus the earlier argument needs no smaller D cutoff. To see
the last step directly, if XT=m for an insertion write
P=(0,0), X=(1,0), Y=(cos α,sin α),
T=X+m(−sin τ,cos τ). Disk containment and the exterior side
of the chord give η≤τ<α/2. By (3) of 1385, using only this
triangle, a globally exposing normal at T makes angle
θ with X−P satisfying
```
              τ<θ≤α/2+η≤π/6+τ/2.
```
The active partner assigned to X is at m with direction from
X within 30 degrees of X−P by (1). It therefore projects at
least as far as T since θ+π/6≤π/2+τ−θ, a contradiction.

Consequently these distinct arcs cost at least one loss each,
or at least two when interrupted. Even after subtracting d
they cost one each: if d=1 with z≤2, the two insertions are
in different slots, each costing one loss by the earlier
triangle test, or two on a counted arc. The other possibility
is d=0. For centers with no **assigned** single the checker
allows each unused single to cancel one putative charge.
By (2) the rest cannot exceed |M|−1−r. No such test is
needed for z=3.

## Replay

Run `python3 verify.py` with assertions on. Among the 1,745
graphs, 158 have no pivot. In the strict ledger the assignment
counts before and after protected losses are
```
      z        before     after
      0          674        455
      1         1031        820
      2          217        185
      3          112        112
```
The checker asserts that every retained assignment has exactly
two pivots, both centers, that these are exactly the vertices
of degree at least two and that every diameter has precisely
one pivot endpoint. Thus the stars are disjoint and each has
two center leaves. There are 56 distinct retained labeled
diameter graphs with the noncenter positions included.
This proves alternative 2 without claiming the labels feasible.
