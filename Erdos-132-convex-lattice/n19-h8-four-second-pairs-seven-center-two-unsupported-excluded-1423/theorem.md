# Two unsupported sites at four marks require all eight centers

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting for Erdős–Pach #132 suppose the eight
strict hull vertices H are all diameter-active, and exactly four
hull pairs have the second length. If two of the eleven remaining
sites have no hull contact at that length, **all eight** hull
vertices have such contacts to the eleven.

There are sixteen hull-to-other contacts by
[1413](../n19-h8-four-second-pairs-seventeen-spokes-excluded-1413/theorem.md),
and at most two unsupported sites by
[1419](../n19-h8-four-second-pairs-three-unsupported-excluded-1419/theorem.md).
With two unsupported, there are seven occupied junctions and
two singles among nine supported sites J. We exclude the
seven-center row only. Eight centers with two unsupported
and the rows with fewer unsupported remain separate.

## Setup and budget

Use the second length as unit, call unit hull pairs marks,
let D be the diameter and m the minimum, and put e=D−1.
Assume seven centers C={1,...,7} in cyclic hull order,
with 0 the omitted hull vertex and Z,W the unsupported sites.
J lies in strictly convex order on the boundary of the
intersection K of the unit disks at C. The seven positive
short arcs have cyclic center order; all junctions are
occupied and two single sites are on open arcs. All distances
touching J,Z,W are at most one; among those eleven they are
below one.

The diameter graph reduction of
[1406](../n19-h8-three-second-pairs-seven-center-one-unsupported-excluded-1406/theorem.md)
applies: neither the number of singles nor a specific mark
count enters the missing-disk argument. For clarity, require
all vertices to have a center neighbor by full occupation,
disjoint diameters to cross, at most two center partners at
any vertex and no intermediate diameter neighbor to be a
center. These 50 graphs have three disjoint diameters, so
D≤1/(sqrt(3)−1) and D(D−1)<1. The missing-disk projection
of 1406 requires every diameter partner of 0 to have two
center partners. This leaves 16 graphs. In all of them 0 is
a leaf between its partner's center rays. All other vertices
are leaves or pivots (two center partners). Each pivot's
center partners form a consecutive pair, called its flank.
No C-side is a diameter. There is no triangle or four-cycle.

Test four marks off the diameter graph, requiring two diameter
diagonals for a noncrossing disjoint mark and diameter, at least
one for two such marks, by strict diagonal sum. In each row
at least one flank is unmarked. With
```
      w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4),    b(x)=2 asin(x/2)
```
every flank length h has m≤w(h): the occupied junction is
the unique nearest point to its pivot in the two disks,
as in 1406. Thus m<w(1). A pivot with a mixed minimum
(hull to non-hull) is ordinary; its minimum is to that
junction with w(h)=m. The strict monotonicity makes ordinary
flanks equal and shorter than the others. The same
three-disjoint-edge test of 1406 gives
```
       D<1.19656,   D²>1+sqrt(3)m+m²,   m<.22107,
       e>sqrt(3)m/2.                                           (1)
```
Indeed in each graph three disjoint diameters induce at
most four on their ends. The last inequality follows by
squaring 1+sqrt(3)m/2.

Use the minimum tests of 1406 and
[1411](../n19-h8-at-least-four-second-pairs-1411/theorem.md):
hull minima M are hinges (hull sides with identical singleton
diameter neighborhoods), at most two by the graph check;
each hull vertex has at most one mixed minimum. Minima
within J are sides by the unit-normal bound D+m<sqrt(3).
At least one J-side is longer than m since otherwise
per(K)=9b(m)<2.44, whereas the difference-polygon bound
in 1406 on the center polygon gives per(K)>2.46. Each of
Z,W has at most three J-neighbors at m, at most two if
it has a hull neighbor at m, by the angular cell estimates
of 1406 under (1). These statements require neither a tenth
supported site nor a bound on the other unsupported site.

Let k=|M|, r count hull vertices without mixed minima, L
count J-sides longer than m, and ε count Z,W having a hull
minimum neighbor. Allow ZW as a minimum. Since every length
other than D occurs at least twenty times,
```
     20 ≤ k+(8−r)+(9−L)+(6−ε)+1,    r+L+ε ≤ k+4.               (2)
```
In particular a mixed minimum exists, so D≤1+m by comparison
with a diameter partner.

## Projection localization

For a leaf A with diameter partner P put Q on PA one unit
from P. Q is in the open P arc. This is the leaf projection
in 1406: a center T other than P,A is within one of A,
and if PT=D then TQ²=e²+TA²/D<1 by D(D−1)<1.
The other cases follow by strict convexity or AQ=e.
For any mixed minimum AY=m, expanding PY²≤1 gives
```
          D·QY² ≤ m²−e² < m²/4.                              (3)
```

If Y belongs to J it must be a single on P's arc. Indeed
if it had a supporting center S other than P, the two
unit normals Q−P,Y−S would differ by at most
D+m/2<sqrt(2). Follow the boundary in the direction
of the shorter normal turn. It contains an occupied junction
between Q and Y (possibly Y itself). In a turn of less
than π/2 the chord between any two intermediate points
is no longer than the full chord: all tangent directions
lie in that sector, so successive displacement vectors
have nonnegative dot products. An intermediate junction
other than Y would therefore be closer than m to Y.
If Y itself is a junction with P as a support, the strict
support test of 1406 also requires its other center to be
a diameter neighbor of P; that would be a C-side diameter.

If Y is unsupported, charge the P arc **one loss**
(one of its J-sides exceeds m), even with singles present.
The J-sites bracketing Q on this arc are each farther than
m−m/(2 sqrt(D)) from Q by (3). In fact this exceeds
2 sin(b(m)/4), the chord for half a minimum arc. To see
this, 1−1/sqrt(D)=e/(sqrt(D)(1+sqrt(D)))>.36m by (1),
whereas 1/cos(b(m)/4)≤1/sqrt(1−m²/4)<1+m².
Thus the angular separation of the two sites exceeds b(m).

Finally two leaves cannot use the same mixed site. This
holds for a common partner by the strict cone of 1406.
For distinct partners P₁,P₂ and a supported site, use
the single-site conclusion above. For an unsupported site
the sharing test of 1419 gives P₁P₂=D; its proof uses only
(1), the unit distances as upper bounds from the partners
and the absence of a common partner. Their projections Q₁,Q₂
are less than m/sqrt(D) apart. The normals again differ by
less than sqrt(2), since D+.22107/sqrt(D) increases through
the range (1) and stays below sqrt(2). But the arcs are
nonconsecutive, so there are at least two occupied junctions
between the projections in this short normal turn. The
chord bound contradicts minimum separation.

## Further arc losses

Write β(h)=2 asin(h/(2D)), δ(h)=asin(h/2)−asin(h/(2D)),
and A₀=π/3−acos(D/2). A leaf projection has angular
margin at least A₀ at either end of its partner's arc
by the margin calculation of
[1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md):
the adjacent center is within one of both the partner
and the leaf. For a pivot partner of a center the corresponding
flank junction is an endpoint of the center arc, with angular
displacement δ(g) from that partner's ray for partner flank
g, by the two right triangles at the flank midpoint.

1. A center with a leaf partner loses a side if it has no
   single. This is Loss 1 of
   [1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md):
   the two margins give chord greater than w(1).
2. A pivot with an ordinary partner loses a side if it has
   no single. Indeed unless rule 1 already suffices, both
   its partners are center pivots. They give distinct arc
   endpoints by no four-cycle. Write h for the current
   flank and g for the ordinary partner's flank; g≤h.
   The two outer diameters of the resulting three-edge
   path have line angle at least 2 acos((D+1)/(2D)):
   orient them to their smaller line angle and bound their
   vector sum by D+1 from the opposite sides, at most one
   a diameter by crossing. Their line angle is at most
   β(h)+β(g), so β(h)≥acos((D+1)/(2D)). The center arc
   spans at least β(h)−2δ(1)>b(m) by (4) below.
3. When a pivot with a center leaf partner has another
   center partner which is a pivot of flank no larger
   than its own, the arc loses a side **even with one
   single**. Indeed β(h)≥acos((D+1)/(2D)) as above,
   and its span is at least β(h)−δ(h)+A₀. The final arc
   estimate of [1409](../n19-h8-three-second-pairs-eight-center-one-unsupported-excluded-1409/theorem.md)
   gives more than 2b(m): it uses only this lower bound,
   (1), and h≥sqrt(D(D−1)), not equality of the flanks.
   In particular use this when the other partner is ordinary.
   Also, in P3+P4 on C, if each P4 pivot has at most one
   single then at least one loses by taking the larger flank.
4. A pivot having at least two leaf partners loses even
   with one single. For h≤.47 the two leaf projections
   are separated by at least m/D, so use m/D+2A₀>2b(m)
   from (5). For h≥.47 at least one center partner is a
   leaf. If both are leaves use their angular separation
   β(h); otherwise use the other partner's endpoint.
   In either case the span is at least
   h/D+A₀−δ(1)>2b(m) by (6).

### Scalar checks

For (1) the inequalities just used are
```
 b(w(1))+2δ(1) < acos((D+1)/(2D)),                             (4)
 m/D+2A₀ > 2b(m)                         (m≤w(.47)),          (5)
 h/D+A₀−δ(1) > 2b(w(h))                  (.47≤h≤1).           (6)
```
Here are details to reproduce the rational checks. Put
x=e/D, u(h)=w(h)/e extended at zero by rationalization;
u(h) decreases with D since w(h) is concave in D.
For y≤.22107 nonnegative,
b(y)≤y+.043y³<1.01y for y>0, by integrating
1/sqrt(1−t²)≤1+.516t² to y/2 (square to check).
By convexity of the asin derivative,
2δ(1)≤x(1/sqrt(3)+D/(2 sqrt(D²−1/4))).
The right side of (4) is 2 asin(sqrt(x)/2),
at least sqrt(x)(1+x/24). Divide by sqrt(x) and
use these bounds with b(w(1))≤e u(1)(1+.043w(1)²).
For (5),(6) use
```
 A₀/e ≥ .577+.096e+.064e²,      δ(1)≤.578e/D
```
by Taylor expansion through degree three of asin(D/2)
at D=1 (positive higher derivatives) and the maximum
asin derivative up to 1/2. For (5) bound
(2b(m)−m/D)/e by u(.47)(2+.086w(.47)²−1/D).
For (6) it suffices to compare with 2.02w(h) at .47,
since 2.02 w'(h)≤2.02/(2 sqrt(3))<1/D where the
prime differentiates in h. The checker uses 1024 equal
closed intervals for e in [0,.19656] and floors/ceilings
for square roots at denominator 10¹². The divided tests
extend to e=0; the proof itself has e>0.

## Ledger and the last placements

Try all hinge subsets M, all sets of r≤k+3 unmixed hull
vertices and all multisets of two single centers. Assign
each mixed leaf a distinct single on its partner's arc or
one of Z,W in first-use order. Slots of the two singles
are distinguished. If M contains any flank then ordinary
flanks must belong to M by m≤w(m). If k=2 without a
hinge flank, the checker verifies that 01 and 07 are the
hinges with a common partner, of flank length at most 2m.
Thus in either k=2 case ordinary flanks are at most 2m;
two adjacent ordinary pivots are impossible by
h²≥D(D−1)>4m² (use D>1+.86m and m<.22107).

Apply (2), charging each arc only once, including the
possible extra P4 charge in rule 3 when neither pivot
was charged. Of the 424 surviving assignments all use
their entire budget and none needs that extra unnamed
charge. Thus **no uncharged arc can lose a side**.
The checker groups these assignments as follows.

* **160 hinge assignments.** A hinge has both ends mixed
  to singles on its uncharged common partner's arc, while
  some ordinary pivot has flank outside M. Then w(m)<m.
  By the hinge argument of
  [1401](../n19-h8-three-second-pairs-fully-supported-12-labels-1401/theorem.md)
  the singles cannot be at m: the four equal sides would
  form a rhombus, whose parallel equal chords on the
  concentric circles force w(m)=m. They are the only two
  singles, hence consecutive. This charges another loss.

All others are on P3+P4 on C. Call the P3 pivot P.
The five edge directions from the P3 and P4 turns
are counted by their angular intervals on the line circle
of length π, as in 1406: the two P4 turns concatenate
since the outer diameters cross. No diameter from a different
component lies in a turn, by crossing both arms. Thus the
three turn intervals have disjoint interiors and there
are two intervening gaps at least 2 acos(1/D) each, by
the vector sum bound with both opposite sides at most one.

* **120 large-turn assignments.** All three pivots are
  ordinary. Their common β is at least acos((D+1)/(2D))
  by the P4 turns, so 3β+4 acos(1/D)≤π gives D<1.15
  as in 1406. The uncharged P arc contains both singles.
  Its span is at least β+2A₀, greater than 3b(m).
  Indeed β≥sqrt(e/D)>e/.416, A₀>.57e and m<1.16e,
  so use 1/.416+1.14>3·1.01·1.16.

In the last two groups M={01,07} with the three leaves
0,1,7 at P. P and exactly one P4 pivot are ordinary.
The P flank h is at most 2m and
```
      e≥m sqrt(1−m²)>.97m,       D<1.17,       m<.176.
```
Indeed w(h)=m gives D²=1+m²+2m sqrt(1−h²/4).
The P3 turn spans at least 2m/D≥2e/D by the two hinges.
The sum of the two P4 turns is at least
2 acos((D+1)/(2D)) as above. With the intervening gaps
this yields D<1.17 (at 1.17 the two acos values exceed
.38 and .54, respectively). Now (3) gives QY≤m²
for every mixed leaf.

* **32 outer-leaf assignments.** Leaves 1,7 are both
  mixed to singles on the uncharged P arc. Their
  projections have chord (2m/D)sqrt(1−m²/(4D²))
  by the two equal hinges, with 0 between them. Thus
  the two consecutive singles are separated by at least
  this chord minus 2m², greater than m.
* **112 split assignments.** The ordinary P4 pivot R
  is uncharged and has just one single Y, assigned to its
  leaf. The ray to Y differs from that leaf ray by at
  most b(m²)≤1.01m². The other P4 pivot gives an endpoint
  on the R arc displaced by at most δ(1) from its ray.
  Since R has the same turn as P, separation of this
  endpoint from Y along the arc is at least
  2m/D−.578e/D−1.01m²>b(m), using e≤m, D<1.17 and
  m<.176. This too loses a side.

This excludes the seven-center row. Run with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
The checker prints the diameter component orders on C (c
denotes a cycle), labeled diameter pairs and ledger counts.
Cosine comparisons use its alternating lower polynomial through
degree six, with π<3.14160 as in 1406.
