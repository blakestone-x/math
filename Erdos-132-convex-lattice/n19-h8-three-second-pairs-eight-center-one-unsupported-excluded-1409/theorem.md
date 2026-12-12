# Eight centers at three marks require two unsupported sites

**Theorem.** For a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with eight diameter-active
strict hull vertices H forming the entire strict hull and exactly
three pairs among H at the second length, there must be **two**
unsupported sites among the eleven remaining sites. All eight
junctions are occupied, with one single contact.

Indeed [1406](../n19-h8-three-second-pairs-seven-center-one-unsupported-excluded-1406/theorem.md)
leaves (c,t,j)=(8,1,7),(8,2,8), where c counts centers in H
with second-length contacts to the other sites, t those other
sites without contacts, and j occupied junctions. Here we
exclude only (8,1,7). The other row and larger mark counts
are not excluded here.

## Diameter and minimum estimates

Normalize the second length to one and call such pairs in H
marks. Write D for the diameter and m the minimum. Assume
(8,1,7). By the occupancy facts in
[1389](../n19-h8-three-second-pair-seventeen-spoke-nonmatching-eight-center-excluded-1389/theorem.md)
there is one unsupported site Z, and the supported set J
is a strict ten-gon in boundary order on the intersection
K of the eight unit disks about H. Its sites are seven occupied
junctions and three singles on open arcs. All distances touching
J or Z are at most one and those within their union are below
one. In particular m<π/10.

Label H in cyclic order 0 through 7. The diameter graph has
no isolates, disjoint edges cross and degrees are at most two
by the fan bound of 1389. It is not a matching by
[1384](../n19-h8-three-second-pair-seventeen-spoke-matching-excluded-1384/theorem.md).
The checker generates all such graphs and reduces by rotations
and reflections. There are seven path-forest types: P8, P3+P5,
P2+P6, P4+P4, two P2+P3+P3, and P2+P2+P4.

Each has no triangle, four-cycle or diameter on a hull side.
No hull side can be marked: test all mark triples, requiring
two diameter diagonals for a disjoint noncrossing mark and
diameter and at least one for two disjoint noncrossing marks,
by strict diagonal sum. A pivot is a degree-two vertex; each
pair of diameter partners of a pivot (its flank) is a hull
side. There are at least two distinct flanks, so at least
one has its junction occupied despite the single vacancy g.
At a pivot of flank length h put
```
      w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
```
By the axial calculation of
[1401](../n19-h8-three-second-pairs-fully-supported-12-labels-1401/theorem.md)
this is the least distance to the two partner disks together,
attained uniquely at the nearer intersection. Whenever occupied
the junction is this point. Thus m≤w(h) for occupied flanks,
while a pivot having a mixed minimum (to J or Z) has w(h)≤m.
Call such a pivot with an occupied flank **ordinary**; it has
w(h)=m and its mixed neighbor is the junction. All ordinary
pivots have the same flank length by strict monotonicity.

Since h<1, we have m<w(1), i.e. D²>1+sqrt(3)m+m². In each
graph there are three disjoint diameters with at most four
diameters on their six ends in total. The three-direction
estimate of [1395](../n19-h8-three-second-pair-seven-center-excluded-1395/strict.md)
gives
```
                     D<1.19656,      m<.22107.               (1)
```

Use the counting argument of 1406. Its bound of three Z-to-J
minima uses only the ten supported sites, their unit normals
and D+2m<sqrt(3); its improvement to two when Z has a hull
minimum neighbor uses also the strict gap above. Neither
needs every junction occupied. Let ε indicate the latter
event. Minima within J are consecutive sides by the same
normal test. Each hull vertex has at most one mixed minimum
and hull minima must be hinges (consecutive hull vertices
with identical singleton diameter neighborhoods), by the
strict cone tests cited in 1406. There are at most two
hinges. With M the actual hull minima, k=|M|, r the number
of hull vertices without mixed minima and L the number of
J-sides longer than m, we have
```
      20 ≤ k+(8−r)+(10−L)+(3−ε),     r+L+ε ≤ k+1.            (2)
```
Hence D≤1+m by any mixed minimum against a diameter partner.

Again L≥1, now allowing for g. The difference-polygon bound
of 1401 on the center polygon, with (1) and all sides below
one, yields per(K)>2.46. Write b(x)=2 asin(x/2). If L=0
nine sides use arc length b(m) each. The tenth crosses g
on two arcs meeting with normal turn at most π/3. Its total
arc length is at most 2 asin((1+m)/2)−π/3 by the two-piece
chord bound in 1395, which requires only a missing junction
with center separation at most one and all the other junctions
occupied. Thus per(K)≤9b(m)+2 asin((1+m)/2)−π/3<2.46.

## Assignment rules

Take each vacancy g, each subset M of hinges and each set
U of r≤k hull vertices without mixed minima. The ordinary
pivots are now known. If M contains any occupied flank,
m≤w(m), so every pivot outside U must have its flank in M,
whether or not occupied.

Place three singles on the eight arcs with repetition. Assign
each vertex outside U other than the ordinary pivots one of
those three single slots or Z. Here is why there are no other
possibilities, and the restrictions used.

* Write N(i) for the diameter neighbors of i. By the strict
  support test of [1371](../n19-h9-three-second-pair-eight-center-full-support-reduction-1371/theorem.md),
  each supporting center c of a mixed site assigned to i
  differs from i, cannot be at m from i and must lie in
  N(i) or in N(v) for every v in N(i). For a leaf this
  permits its partner and possibly that partner's other
  neighbor, which cannot support jointly since their pair
  is a diameter. For a pivot the four-cycle prohibition
  leaves only its two partners, and a pivot still needing
  assignment has the junction of those partners vacant.
* Diameter partners and vertices sharing a diameter partner
  cannot share a mixed site, by 2m<D and the strict cone
  argument of 1406. If M contains an occupied flank, two
  vertices using Z must have all cross-pairs of their
  diameter partners at D. Indeed the shared-site argument
  at the end of 1406 uses just
  D²≥1+m²+2m sqrt(1−m²) and (1), when the two partners
  are at most one apart and one partner is at most one
  from the other's assigned vertex. Here the former bound
  on D² follows even with sqrt(1−m²/4) from m≤w(m);
  the latter two pair bounds hold if a cross-pair is not
  a diameter, since a common partner was already excluded.
* Charge a lost side to each arc with both endpoints occupied,
  no single and either (a) a leaf diameter partner or (b)
  a pivot as center with occupied flank and both partners
  ordinary. These are Loss 1 and Loss 2 of
  [1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md).
  Loss 1 uses the unit projection toward the leaf and
  margins at the two occupied endpoints. Loss 2 uses only
  the two ordinary partner junctions, the central flank
  comparison and a three-step diameter chord. Their inputs
  here include the strict gap, (1), D≤1+m and absence of
  neighboring-center diameters; no endpoint of these arcs
  is the vacancy.
* If i uses a single at c and the ic junction is occupied,
  charge c: the junction is at least 1−m from the single,
  and there are at most three steps along this arc to it,
  with 3m<1−m. This charge uses only the occupied end,
  even if the opposite end is g.

Charge each center at most once. Distinct charges are distinct
sides entirely on the indicated arcs. Use the larger of one
and the charge count for a lower bound on L. Applying (2)
leaves four assignments on P8 and four on P4+P4, counting
single slots as distinguished. The next rule removes all eight.

## A leaf next to two ordinary pivots

Let P be ordinary, with one leaf partner A and one ordinary
partner Q, and suppose both endpoints of the P arc are
occupied. **If there is at most one single on this arc,
it loses a side.**

Write h for the common flank and β=2 asin(h/(2D)).
The diameter path A,P,Q and the other partner of Q has
same-signed turns by crossing, so its end chord is
2D cos β−D=D−h²/D>0. As it is at most one, h≥h₀=sqrt(D(D−1)).

The unit projection on PA from P lies in the interior of
P's arc. As in Loss 1 of 1377, the angular margin from
that ray to either arc endpoint is at least
`π/3−acos(D/2)`: the adjacent center has distances at most
one to P and A. The occupied flank junction of Q lies on P's
arc and its ray differs from PQ by
δ=asin(h/2)−asin(h/(2D)) by the two right triangles at
the flank midpoint. Thus the arc spans at least
```
                   β−δ + π/3−acos(D/2),
```
using the margin on the side opposite this junction.
The function β−δ=3 asin(h/(2D))−asin(h/2) increases on
[0,1] by differentiation for D<1.2. Put e=D−1<.2 and
x=sqrt(e/D), so h₀=Dx. At h₀, β≥x and δ≤.52ex
by bounding the derivative of asin by 1.04 through
sqrt(.24)/2. The margin is at least e/sqrt(3)>.57e by
differentiation. Since x/e=1/sqrt(eD)>1/.49, the arc spans
more than
```
    (.896/.49+.57)e > 2.02·1.16e > 2b(m).
```
Indeed m<1.16e by the strict gap and the derivative of asin
is at most 1.01 through .22107/2. At most two slots of
length m cannot fill this arc, proving the rule. Counting
it together with the preceding charges contradicts (2)
in every remaining assignment.

## Replay

Run Python 3 with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
Each line gives path orders, diameter pairs and assignment
counts before and after the last rule. For asin the checker
uses twenty positive terms with tail bounded by x⁴¹/(1−x²),
and the bound π>3.14159 from 1395.

