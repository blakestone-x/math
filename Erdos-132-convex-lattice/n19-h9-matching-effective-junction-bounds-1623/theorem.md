# Two-sided junction bounds for matched centers

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132, let the strict hull have
nine vertices. Assume exactly six vertices have second-length
spokes, and the diameter graph induced on those centers is
exactly three disjoint edges.

Count k second-length pairs among the six centers and t
unsupported sites among the ten remaining points outside
the strict vertex set. Count d **effective junctions** of
the six center disks: those occupied by one of these ten
sites or by a diameter-inactive hull vertex.

For 0≤k≤3 we have
```
          t + max(2,4−k) ≤ d ≤ max(4,6−k).
```
In particular at most **two** sites are unsupported.

Label the centers cyclically modulo six. Write e_i for
the center pair {i,i+2} and X_i for the junction at i,i+1.
A mark is a second-length hull pair. Also:

* For d=5, if X_g is not effective, the only possible
  center marks are e_(g+1), e_(g+4), and at most one
  of those may occur.
* For d=4, if the two ineffective indices are g,g+2,
  neither e_(g+2) nor e_(g+5) may be marked.

Thus at three center marks of cyclic gap type (1,1,4),
two ineffective indices cannot be at cyclic separation
two: the marks hit all three index classes modulo three.
For type (1,2,3), normalized to marks e₀,e₁,e₃, only
{0,2} and {3,5} remain possible among such ineffective
pairs at separation two. These are necessary conditions,
not existence assertions or a closure of either type.

## Counts and a guaranteed single

Normalize the second length to one. Write H for the hull
vertices, C for the six centers, V=H−C and I for the
remaining ten points outside H. Here H is a vertex set,
not the closed convex hull. A unit pair in H is a mark;
a unit pair meeting I is a spoke. Write D for diameter,
p=D²−1, e for the number of marks. The seven low lengths
(below one) and one each occur on at least twenty pairs.
By the [rich-gap bound](../rich-planar-distance-sharp-gap-1319/theorem.md)
all low lengths are at least 1/128 and successive lengths
through one increase by at most a factor two.

Use the opening geometry of
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md).
All pairs touching I are at most unit, within I low. The
intersection K of closed unit disks centered at C has
positive short boundary arcs in cyclic center order, with
exactly two contacts at each junction. Let j count junctions
occupied by I and n count singles (I-sites with just one
unit contact). There are n+2j spokes. By that result and
[1457](../n19-h9-six-centers-five-junctions-pivot-required-1457/theorem.md),
j≤4. An inactive hull vertex (no diameter partner) lies in
K and two marks to centers put it at a junction. Write q
for the number of these inactive doubles; call the d=j+q
distinct junctions occupied in these two ways effective.

Since n+j+t=10, the requirement e+n+2j≥20 gives
```
            e≥6,      d≥10+t−(e−q).
```

The finite check `masks.py` gives
```
                    e≤11,   e−q≤min(8,6+k).
```
This proves the lower bound on d. Also n≥20−11−2·4=1,
so there is a single, without requiring full support.

* Label H cyclically from 0 to 8 and take V={0,u,v} with
  u≤v−u≤9−v after dihedral symmetry (permuting the three
  spacings). Enumerate diameter sets with disjoint edges
  crossing. Require all centers active and not intermediate
  in a diameter fan by [1198](../n19-h6-diameter-fan-1198/theorem.md).
  Require diameters on C precisely 03,14,25 in C labels,
  the unique matching by crossing.
* A disjoint noncrossing diameter and mark require both
  diagonals to be diameters by strict diagonal sum; two
  such marks require at least one. Consecutive center pairs
  cannot be marked (test 01 against 25). Enumerate mark
  sets of every size e≥6 with k≤3 center marks. Exclude
  e≥9 with fewer than two inactive vertices by
  [1592](../n19-h9-nine-marks-at-most-seven-diameter-endpoints-1592/theorem.md).
  Compute q by counting inactives with two center marks.
* The same checker, even before imposing marks, verifies
  this fact: if every member of V has at least two center
  partners at D, these partner sets are three distinct
  consecutive pairs in C. We use this near the packing
  limit.

## Unit pairs between effective junctions

Such a pair X,Y must consist of two inactive hull vertices:
an I-pair is low and an inactive has no spoke. If A,B are
the contacts at X, the ray XY lies strictly between XA
and XB in their smaller sector.

Indeed place X at the origin. Choose an actual I-spoke
endpoint R of A. Since R is distinct from X it is strictly
inside B's disk (a contact there too would be the same
junction), and it is strictly inside Y's disk since Y
has no spokes. Hence
```
       B·R>A·R=|R|²/2>0,    Y·R>A·R.
```
All three of A,B,Y are unit vectors. With A horizontal
pointing right, each of B,Y must have vertical component
of the same strict sign as R's vertical component. Thus
B,Y are on the same open side of XA. Interchange A,B to
obtain the other side test, proving the sector assertion.
The same holds at Y.

In coordinates X=(0,0), Y=(1,0), the two contacts at X
are on opposite sides of XY at angles strictly below 60°
from XY, since AB is low. Similarly at Y. No contact
can be common, as this would require 60°. Take an upper
contact (cos α,sin α) at X and a lower one
(1−cos β,−sin β) at Y. Their squared distance exceeds one
by
```
       8 sin(α/2) sin(β/2) cos((α−β)/2)>0.
```
For contacts on the same side we get instead a negative
difference by replacing β by −β. The two opposite-side
pairs are therefore diameters and the same-side pairs
low. By the induced matching, a marked pair of effective
junctions must be X_i,X_(i+3) and forces **both**
e_(i+1),e_(i+4) low. Moreover at most one pair of
effective junctions can be marked: opposite pairs are
disjoint, and there are only three noncenters.

## A local obstruction

Take six cyclic centers A,B,P,U,F,Q. Thus BF=PQ=AU=D.
Assume the junctions at AB,BP,PU are effective, and at
least one of BQ,PF is marked. We prove:

1. The FQ junction cannot be effective.
2. If **both** BQ,PF are marked, the two junctions at
   UF,QA cannot both be effective.

All distances from a chosen effective junction to its
noncontact centers are low. In (1) all six distances
among the four chosen junctions are low: the only
opposite pair, at BP,FQ, is ruled out as a unit pair by
the lemma above. In (2), among the five junctions only
one of the opposite pairs AB with UF, PU with QA, can
have unit distance.

### The single marked flank

If exactly one of BQ,PF is marked, reflect to make it BQ.
For (1) apply the single-mark chart of
[1454](../n19-h9-six-matched-centers-fifteen-spokes-excluded-1454/theorem.md)
as used without any minimum-gap assumption in
[1457](../n19-h9-six-centers-five-junctions-pivot-required-1457/theorem.md).
Specifically `front.cpp` there in 1454 measures the
junctions at BP,AB,PU,FQ, the cyclic centers B,P,F,Q,A
and their prescribed pairs; the optional AP,AF may be
marked. The turns for AB and PU use the order on the disk
arcs, not interiority of the sites. At FQ the choice of
intersection uses its low distance to B. The other
junction-to-center and junction-to-junction measurements
are low as checked above. The bound p≤1/3 follows from the
three matching directions as in 1457. Thus all chart
conditions apply, even when an effective site belongs to
H. No spoke count or number of marks from the earlier
incidence searches is being transferred.

### Witnesses above the packing threshold

For the remaining case BQ=PF=1 we use the two additional
rank witnesses of 1457 whenever p>.33. We verify their
availability under the present hypotheses. In this
paragraph we have at least four effective junctions.

By the six-center packing bound detailed in 1457 (from
[1420](../n19-h9-four-second-pairs-six-center-matching-excluded-1420/theorem.md)),
p>.33 places all of K strictly inside the center hexagon
and forces **all** step-two center lengths above .98.
That argument uses only the six centers and their matching.
There is an unmarked step-two pair since k≤3; this gives
a low above .98. Every noncenter has a center partner at D
since otherwise it lies in K. Thus q=0 and j=d≥4.

If some T in V has just one such partner, the four-line
argument in 1457 gives a minimum m below .20. Indeed the
three matching lines and this fourth diameter have at most
one successive angle between arms with common endpoint.
All other gaps modulo π are at least
δ=2 atan(sqrt(p))>1 by bounding the sum of vectors
oriented to their smaller angle by two cross lengths at
most one (use atan x≥x−x³/3 at sqrt(.33)). The two arms
are separated by at least m/D by the chord bound and the
angle at most π/3. Hence π≥3δ+m/D, impossible if m≥.20
since D<6/5.

Otherwise the three distinct consecutive partner pairs
verified above must include one with occupied junction,
as j≥4. Its partner T and that junction are both
equidistant from the two centers of the pair of length
r<1, with radii D and one. They are on the same side of
the base since the other placement would exceed D. Thus
```
 m ≤ sqrt(D²−r²/4)−sqrt(1−r²/4)
   ≤ sqrt(4/3−1/4)−sqrt(3/4)<.20.
```
This supplies the small witness in either case.

### Revised two-mark chart

`joint.cpp` retains the primary and center steps of 1457.
Use its clockwise convention, writing X,W,Z for the
junctions at BP,PU,AB. Set h=XZ≤w=XW by reflecting the
word if necessary, a=BP, b=FQ, l(r)=sqrt(1−r²/4).
The full-pair formulas of 1454 give
```
 p=ab,   L=l(a−b),   B=0,  P=(a,0),
 F=((a+b)/2,−L),  Q=((a−b)/2,−L),  X=(a/2,−l(a)).
```
The primary lows BP,FQ,FX,XW,BW,FW,QW,XZ,PZ,FZ,QZ,WZ
and all their strict comparisons in 1457 are unchanged.
Use its rotations to add U,A, allowing any subset of
UB,UQ,AP,AF to be marks, and checking AU²=1+ab.
No other center pairs outside the prescribed unit and
diameter pairs can be marked. The witnesses for p>.33
enter as squared intervals [0,.05] and [.96,1] rounded
as in 1457, not as necessarily new ranks.

At the final primary depth make **two independent
alternative tests**, either of which could allow survival:

* For obstruction (1) append Y at FQ, namely
  (a/2,−L+l(b)); the opposite root violates B's disk.
  Measure all its noncontact distances as low, including
  those to X,W,Z. Now append one guaranteed single in I.
  For centers B,P,F,Q,U,A respectively use starting
  junctions X,W,Y,Y,W,Z and signs +,+,+,−,−,+. A sign +
  means counterclockwise: on a clockwise list of center
  arcs the junction with the following center turns
  counterclockwise toward that with the previous center.
  Sign − reverses that turn. More explicitly, at center
  O starting from J, with v=J−O, chord r and quarter-turn
  R counterclockwise, use
  ```
                J−(r²/2)v ± r l(r) Rv.
  ```
  All nine distances from the single to the other sites
  except O are low, since the four effective junctions
  are I-sites or inactive vertices. Test all centers and
  chords [1/128,1] by bisection to depth fourteen.
* For obstruction (2) append the UF and QA continuations
  using 1457's `extra` and `finalQ` rotations, in either
  order. No FQ site is needed. If there is a marked
  pair among these five junctions, choose **first** the
  continuation T in it. When T is at UF its opposite
  is Z; at QA its opposite is W. Hence only the measurement
  with site index 6−i in `extra` (i=0 for UF, i=1 for
  QA) may need relaxing. When its squared interval meets
  one, substitute a duplicate BP² rather than count it
  as low. All remaining noncontact measurements are low.
  In particular the two turn chords are between neighboring
  junctions, hence low.

The alternatives do not assert that a single belongs to
the second chart or that continuations are present in the
first. Both permit either handedness of the original word.

The interval arithmetic, strict rank graph and primary
factor-two tests are those of 1457: integer endpoints
in units of 2^−34, signed 128-bit products, outward shifts
and positive-divisor reciprocals, integer correction of
square roots. The bounds on checked narrowings leave
endpoint sums and differences within signed 64-bit range.
The rank list uses at most 43 entries in 44 slots, with
a 64-bit bitset. Primary boxes bisect a,b,h,w together
from [0,1] through depth fourteen. From depth r≥7 the
two center chords are tested to depths r+2 and fourteen;
continuation chords have depth fourteen. Rejection
requires exhaustion of the relevant alternatives.

## From the local obstruction to the bounds

Take B of index i and P of index i+1 in the cyclic word.
BQ,PF are e_(i+4),e_(i+1). If either is marked then
```
               i−1,i,i+1,i+3
```
cannot all be effective by (1). If both are marked then
i−1,i,i+1,i+2,i+4 cannot all be effective by (2).

Thus d=6 permits no center mark. For d=5 with missing
g, take i=g±2 in (1). These tests leave only e_(g+1)
and e_(g+4); taking i=g+3 in (2) prevents both being
marked. For d=4 with missing g,g+2, use i=g+4 in (1).
This proves the upper bound and the stated spacing rules.

## Replay

Run with assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -std=c++20 -O3 joint.cpp -o joint
./joint >> actual.txt
diff -u replay.txt actual.txt
```
The two-mark test closes all 3,797,311 terminal primary
boxes. The single-mark test is the unchanged earlier
`front.cpp` of 1454, not part of this new replay.
