# Three marks on matched centers: consecutive starts excluded at eight or nine diameter endpoints

**Theorem.** Assume a nineteen-point counterexample to Erdős–Pach
#132 has exactly nine distances, nine strict hull vertices, at
least eight diameter endpoints and exactly six centers. The
diameter graph induced on the centers consists of exactly three
disjoint edges. A center means a hull vertex realizing the
second-largest distance with a nonvertex; a mark is a hull pair
at that distance.

If there are exactly three center marks, their step-two start
indices in cyclic center order have spacing multiset **{1,2,3}**.
In particular they are not three consecutive starts. This removes
126 of the 1,112 necessary raw labels of
[1705](../n19-h9-matching-three-marks-full-support-1705/theorem.md);
the other 986 are not claimed realizable.

## Common hypotheses

Take the predecessor's ledger after all its cuts. The alternating
spacing type is already excluded there. Normalize the diameter to
one, denote the second-largest distance by d and put p=1−d².
By 1705 we have 0<p≤1/4, and the seven distances below d (the
lows) have consecutive ratios through d at most two. Their least
μ satisfies μ≥d/128>1/256. Also p≤μ²+√3 d μ by rescaling the
weak gap of 1705; hence μ>p/2, since otherwise
p≤p(1/16+√3/2)<p.

Only **nonvertex** doubles are used here. The fourth field of
each label gives their two-center supports. Each double is low
to every other hull vertex and to every other double by 1705.
In counterclockwise center order a slot GH uses the intersection
left of GH: the two outward normals there make a positive turn
smaller than a half-turn, since the center disks have positive
arcs in that order. Thus with J a positive quarter-turn and
r=GH² the occupant is
```
 Z(G,H)=(G+H)/2+√(d²−r/4) J(H−G)/√r.
```

We use the coordinate arguments, **not** the two-mark conclusions,
of [1696](../n19-h9-matching-1345-excluded-1696/theorem.md)
and [1697](../n19-h9-matching-two-center-marks-excluded-1697/theorem.md).
The letters in the two charts below are independent.

## First chart: 106 labels

The ledger tries both directions, every center as Q and every
ordered choice of two noncenters L,R, omitting the third.
It checks that in counterclockwise order the eight sites are
```
 Q A L B P U F R
```
and the induced high pairs are exactly:

* diameters BF, FL, BR, PQ, AU;
* marks AF, BQ, LU and exactly one of PA, QU;
* the following additions:
```
 mode    LR      PR          labels
   0    mark    mark           84
   1    low     mark            4
   2    mark    diameter       10
   3    mark    low             8
```
At least two of BP, UF, PU, QA are occupied by nonvertex
doubles. This does not require any particular two, nor does it
require the omitted site to be inactive.

Use the two wing constructions of 1696 verbatim. In its notation
a=BL, b=FR, v=BP, w=FU, t=p/v, s=p/w. In modes 0 and 1 take
a≤b: reflection interchanges B,F; P,U; L,R; Q,A, so it exchanges
PA and QU and preserves the set of four candidate slots, reversing
orientation as required. The formula for p from LR applies except
in mode 1, where p is free. For PR low the chord z from 1696 is
free; for PR=1 the projection j is v/2. The bound t<d also holds
in these two modes: by Ptolemy
```
 1=BF·PQ≤BP·FQ+BQ·PF<vd+d²,
```
using FQ low and PF≤d. Neither PA nor QU is used here. The
second wing always has LU=d and LA=s. Thus every input to the
coordinate derivation remains valid, including the signs forced
by the displayed order.

In `first.cpp` the squared lows start with
```
 BL FR BP FU RQ LA BU BA FP FQ LP LQ RU RA PU PA QU QA
```
and append LR or PR when low. In modes 2,3 RQ² replaces the
temporary t² **before** the first rank test. At least one
of PA² and QU² (zero-based entries 15,16) must overlap d².
Each that does is dropped from the low test by replacing it
with a duplicate of BL²; this safely allows both to be dropped.
Compute the four Z's (the wing formulas for BP, UF and the
general formula above using entries 14,17 for PU, QA).
Try every unordered pair, appending six lows per occupant to
the nonsupport sites, then the mutual low. Failure is required
for every choice. No measurement at any unchosen occupant is used.

## Second chart: 20 labels

The remaining labels have noncenters 025 on cyclic hull indices
0 to 8. Use the seven BFRPQUA assignments of 1697 with **changed**
slots and extra hull sites. The sign gives the digit direction
for counterclockwise traversal.
```
 diameters      chart  BFRPQUA  sign  slots   W   T   labels
 0416263748       0    6124073    +   BU PB   -   5      4
 0416273748       1    6114072    +   BU PB   3   5      2
 0616273748       0    6014872    +   BU PB   -   5      4
 151626273748     4    1652784    −   BU QF   -   0      2
 1516273748       2    1652784    −   BU QF   -   -      2
 1626374858       2    6125873    +   BU QF   -   -      2
 1627374858       3    6115872    +   BU QF   3   0      4
```
The ledger verifies all of the following directly:

* B,U,Q,F,R,A,P are counterclockwise, with F=R a single
  vertex in charts 1 and 3. BF, BR, PQ, UA are diameters;
  BQ, BA, RU are marks. FP is marked except in chart 4, where
  FP is a diameter and PR marked.
* Where present W has UW=1, U,A,W counterclockwise. The extra
  hull vertex T has marks to the endpoints of QF in charts
  0,1, PB in chart 3, RA in chart 4; the ordered pair followed
  by T is counterclockwise. Thus T has the same Z formula, by
  hull order, not by an assumption of disk membership.
* All other pairs on these used hull sites are low except
  that PU in chart 0 or WQ in chart 3 may be marked.
  The specified slots are consecutive in the indicated
  center order and occupied by nonvertex doubles.

Accordingly the two trapezoid and special chart formulas of
1697 apply without changing a sign. In `second.cpp` use the
same core low list BP BU FQ RA PU PA QU QA, adding FR FU FA
RQ when F≠R and also RP when F≠R outside chart 4. Append the
two indicated slot occupants, then W and T where used. Take all
distances back except to the two defining sites of a slot or T,
or to U alone for W. If PU in chart 0 or WQ in chart 3 overlaps
d² in squared length, drop that entry by duplicating BP² instead.
No UQ occupant is needed. Chart 0 now uses T=Z(Q,F), consistent
with the same simplification as in chart 1 of 1697.

## Finite check

The closed parameter boxes are those of the cited charts.
For the first take a,b,v,w in [1/256,1], adding p in [0,1/4]
for mode 1 or z in [0,3/2] for mode 3. For the second use
v=BP, w=BU, t=p/v, s=p/w: charts 0–3 take
(v,w,t,s)=(yz,z,x,xy) and its exchange (z,yz,xy,x), where
x,y,z range in [1/256,1]. This covers both orders since vt=ws,
all four are low, and the smaller-to-larger ratio of v,w is
at least 1/256. Add FR in charts 0,2 or AW in charts 1,3 in
the same interval. Chart 4 uses only v,w,FR in this interval;
here t is not identified with FQ. Simultaneously halve all
free intervals to depth 12 in the first chart and 11 in the
second. An unresolved leaf triggers an assertion.

Both use units 2^−34, C++20 signed shifts, 128-bit products,
outward reciprocals, magnitude checks before narrowing and
integer-corrected square roots enclosing the nonnegative part.
The low arrays of size 48 use at most 32 entries in the first
and 39 in the second. Clip squared low intervals using lower
bounds 1/65536, d²/16384, p²/4 and upper bound d². Reject empty
intersections. The least listed upper endpoint bounds the first
squared rank. From a bound H take the minimum of 4H, the upper
endpoint of d², and every listed upper endpoint whose lower
endpoint exceeds H. This bounds the next rank since those
intervals must represent at least that rank. The seventh bound
must reach every listed lower endpoint and four times it must
reach the lower endpoint of d².

With assertions enabled, reproduce the ledger and both sweeps:
```
python3 -B ../n19-h9-matching-three-marks-full-support-1705/masks.py --left > labels.txt
python3 -B ledger.py labels.txt > actual.txt
for k in first second; do
  g++ -std=c++20 -O3 "$k.cpp" -o "$k"
  ./"$k" >> actual.txt
done
diff -u replay.txt actual.txt
```
The printed digest is over sorted raw labels, LF-separated
without a trailing LF. Every leaf closes in both charts.
