# A six-center vacancy forces a perfect matching

**Theorem.** Consider the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 with nine strict hull
vertices. Suppose there are fifteen second-length spokes, from
exactly six hull vertices. The diameter graph **induced on these
six centers is a perfect matching**.

We exclude the two-isolate alternative. There is no prescribed
count of second-length hull pairs. The matching alternative of
[1442](../n19-h9-six-center-vacancy-matching-weak-gap-1442/theorem.md)
is not excluded here; in particular the theorem does not assert
a matching on all nine hull vertices.

## Setup

Write H for the hull vertices, C for the centers, V=H−C and I
for the other ten sites. Normalize the second length to one.
A unit hull pair is a mark; a unit pair between H and I is a
spoke. The seven lengths below one are called low. They lie in
[1/128,1) by the rich factor-two bound: a larger successive
ratio would make distance at most the shorter length an
equivalence relation, so its pairs would be diameter pairs
within their classes, at most nineteen in total by the planar
diameter theorem. Every length other than the diameter D must
occur at least twenty times.

Use the setup and reductions of
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md),
[1440](../n19-h9-six-center-vacancy-strict-isolates-excluded-1440/theorem.md)
and [1446](../n19-h9-six-center-fifteen-spoke-strict-stars-excluded-1446/theorem.md).
All centers are diameter-active. All I-pairs are low. Five
junctions of the positive short arcs of the intersection of
the six closed unit disks at C are occupied by I-sites, each
with precisely the two indicated spokes. The sixth junction
(the gap) is vacant. The other five sites are singles. Center
order is arc order. Thus there are at least five marks.

If C is not matched, it has two disjoint diameter edges and
two isolates. By 1440 there is then **no pivot** (vertex of
H with two center partners at D). By gap localization in 1435,
all diameter-active members of V are on the open hull chain
between the two gap centers containing no other center: outside
that chain every diameter partner would be a pivot.

## Finite incidence check

`masks.py` regenerates the ten labeled graph-gap choices. As
in 1435, take cyclic labels 0 through 8 with V={0,u,v} and
u≤v−u≤9−v, up to rotation and reflection. Generate diameter
graphs in increasing edge order with disjoint diameters
crossing, every center active, no center intermediate in a
diameter fan and at most two center partners. Impose the above
two-isolate, no-pivot and gap conditions. In every retained
graph four disjoint diameters induce just those four edges on
their ends. Thus
```
               p=D²−1 ≤ 3−2 sqrt(2) < 43/250.
```
Indeed orient two of the four lines at smaller angle at most
π/4. The sum of their diameter vectors has length at least
2D cos(π/8) and is a sum of two cross vectors of lengths at
most one.

Use every mark count from five up, not just subsets of five.
For disjoint noncrossing edges the two diagonals have strictly
greater sum by the triangle inequality at their crossing.
Thus against a diameter a mark needs two diameter diagonals;
against another mark it needs at least one. Also, a
diameter-inactive hull vertex is in the disk intersection, so
if it has two or more marked center neighbors there must be
exactly two, the gap centers. Indeed two center contacts give
a junction and an occupied junction is already a different
site. These rules leave 3,324 mark assignments in the search.
They need not be realizable.

The script gives the first applicable test to each assignment.
Use either orientation by reflection. In all words B,P,F,Q
are cyclic with BF=PQ=D and BQ=1. The given diameter and mark
lists on the selected letters are exhaustive; all unspecified
pairs there are low. A full pair has PF=1; otherwise PF is
low. The adjacency requirements for occupied junctions refer
to the actual center cycle.

## Local transfers

* **838 front and 838 flip.** Use the three-junction
  single-mark tests of
  [1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md)
  (formulas in [1404](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-excluded-1404/theorem.md)).
  In front take ABPFQ with optional AF mark and occupied AB,BP,FQ.
  In flip take BPUFQ with optional UQ mark and occupied BP,PU,FQ.
  PF is low. These tests use p≤.21, available here.
* **1,230 opposed.** Take ABPFQ with the full pair and optional
  AF mark. AB,BP,FQ are occupied with a further occupied
  junction preceding A whose other support lies outside the
  word. Use the match-opposed chart of
  [1399](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md).
  This chart needs p≤43/250, not p≤1/6 or the extra angular
  inequality for match-gapQ.
* **16 inactive.** Use front with AB,BP occupied, but instead
  of requiring an occupied FQ use a distinct inactive hull
  vertex Y with FY=QY=1 and AY,BY,PY low. In particular F,Q
  need not both be centers. Y has low distances to the two
  actual I-junctions since Y is a noncenter. This supplies
  exactly the front test: in
  [1358](../n19-h9-two-second-pair-complete-1358/theorem.md),
  Y is determined from FY=QY=1 by BY<1. Indeed, in the frame
  Q=(0,0), B=(1,0), P,F above QB, the other ray QY would
  make angle between 120 and 240 degrees from QB, by adding
  acos((b−ua)/2) and acos(b/2) with a=BP, b=FQ,
  u=p/(ab) in (0,1) by Ptolemy. The formula for Y and the
  comparisons QX<FX, BY<PY for X at BP consequently hold
  unchanged. Front rotates only at B and the AB junction,
  never at Y,F or Q. It needs neither an arc at FQ nor a
  supposition that Y lies inside the hull.

These are applications of local interval certificates, not
their original global counts of marks or centers.

## 402 jointD: a diametric continuation

Take A,B,P,U,F,Q cyclic with A,B,P,U consecutive centers.
Use the full pair and allow **any subset** of AF,UQ,AU as
additional marks. There are occupied junctions Z,X,W at
AB,BP,PU and a fourth T at UE, where E is the following
center outside the six letters, AE=D and UE low. Other
pairs between E and the measured hull letters need no
special status. FQ need not be occupied.

We modify the joint chart of
[1374](../n19-h9-three-second-pair-eight-center-complete-1374/theorem.md),
including its outward integer verifier. Reflect and exchange
A with U, B with P, F with Q if necessary, so h=XZ≤w=XW.
This allows either continuation: after U with AE=D, or
before A with UE=D and AE low. In clockwise order put
```
 a=BP, b=FQ, l(x)=sqrt(1−x²/4), L=l(a−b), p=ab,
 B=0, P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
 X=(a/2,−l(a)).
```
These are the isosceles trapezoid formulas of 1374. The other
unit intersection at BP is outside F's disk. Write J for
counterclockwise quarter-turn. For a site V at unit distance
from O, the next site on O's clockwise arc is
```
 V − (r²/2)(V−O) − r l(r) J(V−O)
```
with chord r. At a junction V the next center from O is
```
 O + (r²/2)(V−O) + r l(r) J(V−O)
```
with center chord r, by the clockwise turn of the outward
normal. Reverse the J signs when moving backward.

As in 1374 take W forward on P, Z backward on B, and use
the twelve primary low entries
```
 BP FQ FX XW BW FW QW XZ PZ FZ QZ WZ.
```
In detail put t=(2a−b)/(4(L+l(a))), c(r)=l(a)l(r)−ar/4,
s(r)=(l(a)r+a l(r))/2. Then
```
 W=X+w(−c(w),s(w)),  Z=X+h(c(h),s(h)),
 FX²=QX²=b²(1/4+t²),  BW²=1−2aw c(w),
 FW²=FX²+w²+bw(c(w)+2t s(w)),
 QW²=FX²+w²+bw(−c(w)+2t s(w)),
 WZ²=w²+h²+2wh(c(w)c(h)−s(w)s(h)).
```
Reflect BW,FW,QW to get PZ,QZ,FZ at chord h. Use FX<FQ,
QW<FW, FZ<QZ and the certified signs comparing FW to XW,
QZ to XZ, from these formulas.

Recover U forward from P at W, A backward from B at Z.
Append their distances to all preceding sites except their
defining junctions in site order B,P,F,Q,X,W,Z,U,A. Use
low distances, omitting an optional mark when its squared
interval contains one. At the continuation add T by rotating
W forward on U or Z backward on A, testing its eight low
distances excluding that center. Finally recover E from
the same center at T in the same traversal direction.
Its squared distance to the **opposite** outer center must
meet 1+sqrt(BP²·FQ²). All distances from E to X,W,Z are low.
For remaining distances from E to measured hull letters we
allow high status whenever the squared interval intersects
[1,6/5], since D²<6/5. Otherwise test as low. Omissions in
the low list use a duplicate BP entry.

## Exact replay

Use Python 3 and GCC C++20 with assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -std=c++20 -O3 joint.cpp -o joint
./joint >> actual.txt
diff -u replay.txt actual.txt
```
The C++ test uses closed integer intervals in units of 2^−34,
signed 128-bit products and square-root seeds corrected by
integer comparison. Reject certified h>w, ab>43/250,
disjointness from the relevant closed bounds (for low
lengths [1/128,1]), and chains of eight ordered low lengths
from strict edges or disjoint squared intervals. For primary
entries additionally propagate ranks from zero: on a strict
edge x<y, if 4^k x²<y² a gain of at least k+1 is required by
the factor-two bound. Rank seven is impossible.

Start a,b,h,w in [0,1] and bisect all four together through
depth fourteen. At depth d≥7 try the two new center chords
through depths d+2 and fourteen respectively. At d≥12 also
try both continuation sides, with the T and E chords each
through depth fourteen. Every secondary chord starts on
[1/128,1]. A surviving extension only permits more primary
subdivision. All 2,043,511 primary leaves close, with zero
unresolved. In particular the additional diameter is checked
at the last center, not inferred from a pattern of unit
contacts.
