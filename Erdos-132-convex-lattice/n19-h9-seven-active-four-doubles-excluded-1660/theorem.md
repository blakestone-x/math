# Seven active centers force exactly thirteen spokes and three double contacts

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull
vertices and exactly seven diameter endpoints, suppose
every diameter endpoint is a center (has a contact to a
nonvertex at the second-largest length, normalized to one).
Then there are exactly seven unit hull pairs and thirteen
spokes (unit pairs meeting nonvertices). All ten nonvertices
are supported: three are doubles and seven are singles.

This rules out the whole four-double sector, including
the case of one unsupported site, but not the three-double
sector. The finite calculation below is an incidence
transfer of earlier local certificates, not a new interval
search.

## Layouts

Write D for the diameter, p=D²−1 and m for the minimum.
By [1658](../n19-h9-seven-active-two-unsupported-excluded-1658/theorem.md)
and its dependencies, we have six or seven unit hull pairs
(marks), at most one unsupported nonvertex, and
```
              m ≥ sqrt(3/4+p)−sqrt(3/4).
```
The diameter paths have sizes 3+2+2, so p<1/4 by
[1653](../n19-h9-seven-active-four-directions-1653/theorem.md).
There are seven low lengths (below one); they are at
least 1/128 and consecutive ratios through one are at
most two by the rich-gap bound in
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
Indeed every length except D occurs at least twenty times.

As in 1658, label the nine hull vertices cyclically 0,…,8.
The inactive pair 04 has length one. Every diameter crosses
04, so has one endpoint among 1,2,3 and one among 5,6,7,8.
These are the seven centers. Crossing of disjoint diameters
forces the partners in the second list to be nondecreasing
along the first. Thus the sole pivot is in the first list
and the three diameter lists G below are exhaustive. Write
two-digit pairs without separators.

In the intersection of unit disks at the seven centers the
positive short arcs occur in center order. Nonvertex doubles
occupy junctions of consecutive arcs with exactly the two
indicated unit contacts. The slots 18 and 35 (containing
0 and 4 in hull order), and the pivot flank, must all be
vacant of nonvertices by 1658. Hence there are at most four
doubles. Assume there are four, determining their slots J.

| Pivot | G | J | Possible marks between centers |
|---|---|---|---|
| 1 | 15162738 | 12236778 | 17262837 |
| 2 | 15262738 | 12235678 | 16252837 |
| 3 | 15263738 | 12235667 | 16252736 |

Besides 04 and the last column only 03,05,14,48 can be
marked. These lists follow by testing each potential mark
against the four diameters and 04. For a disjoint noncrossing
pair the two crossing diagonals have strictly greater sum;
thus both are diameters against a diameter, and at least
one against 04. Keep **every** subset of five or six of the
eight candidates without further restrictions. This gives
168 six-mark and 84 seven-mark labels before reflection.

A useful extra junction is available at 35 if 03,05 are
marked: vertex 0 itself, in all seven disks by inactivity
and low to the other five centers. Similarly 14,48 supply
vertex 4 at 18. In any one test use **at most one** of
these extra junctions. Thus every pair among the tested
junctions is low, and each has low distance to every
selected center outside its supports. This does not treat
04 as low.

## Witness selection

Reflect labels by i↦4−i modulo nine and reverse the
picture to exchange the first and third rows. For pivot 1
use the first applicable line:
```
   17 and 26                   D       12567
   17                          single  87621   23
   26                          single  32176   78
   28 and 37, extra 18         full    78236
   28 and 37, extra 35         full    23785
   28                          single  12378   76
   37                          single  67823   21
```
At least one center mark is necessary. When only 28,37
are marked among centers, at least three of 03,05,14,48
occur, supplying an extra junction.

For pivot 2 first take either applicable D line, in order:
```
   16 and 25                   D       21765
   28 and 37                   D       23678
```
Otherwise there are at most two center marks. Arrange an
extra junction at 18 by the same reflection if needed.
If 37 alone occurs among centers, all four marks to the
inactive pair occur, so reflect to take 16 instead. Use
the first applicable line:
```
   25                          single  32165   18
   28                          front   18732   26
   16                          single  81256   23
```
The checker may perform the pivot-2 reflection before
testing the D lines, since these lines are exhaustive
for a complete pair in either orientation. All witness
letters below refer to the resulting labels. The checker
tests the **entire** diameter and mark list on each
specified word, and an actual extra junction is used only
when its two marks are present.

## Local certificate hypotheses

Cyclic orientation of a word is taken as required in the
cited chart by reflecting the picture. Predecessors and
successors are in the seven-center cycle, not the whole
hull. Unlisted contacts are not used.

* **D** (130 labels). Read BPEFQ in order. The diameters
  are BF,PQ,BE, and the marks BQ,PF. Both bases BP,FQ
  have nonvertex doubles. No nonvertex double joins E to
  a corner, so take any real nonvertex contact at E. It
  is distinct from the two doubles and low to all four
  corners. This is mode 0 of
  [1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md),
  with p<1/4<.335 and the required weak gap. Its finite
  palette completion uses at least seven further nonvertices
  low to these three and at distance at most one to the
  five hull letters. Exactly seven further nonvertices
  remain here; no support is required of them.
* **Single** (106). Read ABPFQ. The diameters are BF,PQ;
  BQ is marked, AF optionally marked. AB,BP,FQ have
  junctions, and the two-digit suffix gives a continuation
  from P to its successor or from F to its predecessor,
  outside the word. These are precisely the single-leg
  hypotheses of
  [1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md).
  The short-arc turns at contacts and all low measurements
  persist at an extra junction, since it is a point of
  the same disk boundary. No perimeter test is used here.
* **Front** (6). Use the same ABPFQ and three junctions,
  with exactly the same diameter and optional-mark rules,
  but the suffix gives Q and an extra diameter partner
  outside the five. That partner 6 is low to P and low
  to all three junctions. This is the wide-front test of
  [1444](../n19-h9-five-second-pairs-eight-center-208-labels-1444/theorem.md).
  Its diameter clip p<.3341 holds, and the three disjoint
  diameters obtained by dropping one pivot arm induce only
  those three on their six endpoints. Its two circle
  placements use no assumption of full support.
* **Full** (10). Read BPFQ and a selected fifth center K.
  The four corners have diameters BF,PQ and marks BQ,PF.
  Use the consecutive blocks SBPU and EFQR, with K in
  {S,U} outside {E,R} and low to the corners. SB,BP,PU
  and at least two of EF,FQ,QR have junctions. The blocks
  use distinct junction slots. This is the full-pair
  calculation of 1367 as transferred to seven centers in
  [1402](../n19-h9-four-second-pairs-sixteen-spoke-seven-center-993-labels-1402/theorem.md).
  The unchosen member of {S,U} can coincide with E or R;
  it has no assigned coordinates in the calculation.

  For the perimeter test in Full, take **only** the nine
  or ten supported nonvertices and the one actual added
  junction (18 or 35). These are at least ten distinct
  points exposed in boundary order, with all mutual
  distances low and perimeter below π by the width integral.
  The two consecutive short arcs at B,P from the SB to BP
  to PU junctions give disjoint side chains as required.
  Under the contrary minimum estimate of 1367 the number
  of sides in each chain is bounded by the same chord
  calculation there. Thus the number of remaining sides
  is at least the required count. The unsupported site, if
  any, never enters the perimeter, and the other inactive
  vertex is never counted.

## Conclusion and replay

All 252 labels are excluded. Thus at most three doubles
occur. For e marks, j doubles and t unsupported nonvertices,
```
               20 ≤ e+10−t+j ≤ 7+10+3=20.
```
Hence e=7, j=3, t=0 as claimed. No exclusion of those
remaining layouts is inferred.

Use Python 3.10+ with assertions:
```sh
python3 -B ledger.py | diff -u replay.txt -
python3 -B ledger.py --ledger
```
The additional rows give G, marks, J, reflection flag,
test, word, suffix and added slot. G, marks and J are
before the indicated label reflection. The interval
certificates are cited dependencies, not new searches.
