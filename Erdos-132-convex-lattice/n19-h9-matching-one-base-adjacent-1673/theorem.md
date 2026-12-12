# An actual base forbids its two adjacent junctions

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting for Erdős–Pach #132 with nine strict
hull vertices, suppose the six spoke centers are A,B,P,U,F,Q
in clockwise order, their induced diameter graph is exactly
BF,PQ,AU and their only unit pairs are BQ,PF. Units are
measured in the second-largest distance. Then if the BP
junction is actual, neither AB nor PU is actual. The same
holds at the opposite base FQ with UF and QA.

Here a center is a hull vertex having a unit contact to a
nonvertex, and an actual junction is occupied by a site of
the configuration, including a hull site where applicable.
This removes 194 of the 888 remaining labels from
[1667](../n19-h9-matching-two-marks-double-base-1667/theorem.md).
It does not exclude the other 694.

## Census and bounds

Use the two-center-mark census from 1667 through removal of
the 197 labels having both bases actual. As there, marks
are unit hull pairs, low means below one, D is the diameter,
p=D²−1, and m is the minimum. By
[1663](../n19-h9-matching-two-marks-low-junctions-1663/theorem.md)
actual junctions are pairwise low and low to each center
except the two named supports. Their distances to all other
nonvertices are low as well: the ten nonvertices have low
mutual lengths and no hull noncenter has a spoke.

Retain opposite mark starts i,i+3 in the cyclic center
numbering (a mark starts at the first of a directed step
of two). The base slots are i+2 and i+5, each slot naming
the pair from that center to its successor. Count the labels
with one actual base and an adjacent actual slot. Record
the lexicographically least actual-slot word after dihedral
normalization of mark starts to 0,3 as in 1667.
```
  slot word          012   0123   0124   023   045
  labels               4     89     90     8     3
```
These are raw ledger counts, not counts modulo symmetry.
Only nine other opposite-start labels remain, two at 013,
four at 0134 (no actual base) and three at 024 (alternating).
The other 685 labels do not have opposite mark starts.

By shift by three and simultaneous exchange B↔P, F↔Q, A↔U
with reversal as needed, take BP and AB actual. For the 194
labels the checker verifies that some noncenter hull vertex
has **no** center diameter partner. Thus p≤.33: otherwise
the geometric inclusion in
[1457](../n19-h9-six-centers-five-junctions-pivot-required-1457/theorem.md)
places the intersection of the six closed unit disks strictly
inside the center hexagon. This uses only the three induced
diameters and p>.33, not any occupancy assumption. That
noncenter belongs to the intersection, a contradiction to
strict exposure.

As in [1657](../n19-h9-matching-two-marks-full-support-1657/theorem.md),
the seven low lengths are at least 1/128 with consecutive
ratios through one at most two, and
```
               m ≥ (sqrt(3+4p)−sqrt(3))/2.
```

## Local chart

Use the geometry of 1667 **without** the opposite junction.
Let X,Z be the BP,AB junctions, a=BP, b=FQ, h=XZ,
c(x)=sqrt(1−x²/4), L=c(a−b). Then
```
  p=ab,  B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
  X=(a/2,−c(a)),  Z=X+h v,
  v=(C,S)=(c(a)c(h)−ah/4, (c(a)h+a c(h))/2).
```
The two equal diameters and two unit legs determine the
corner chart, and the short B arc goes counterclockwise from
X back to Z. Use exactly seven primary lows
```
               BP FQ FX XZ PZ FZ QZ.
```
For t=(2a−b)/(4(L+c(a))) one has
```
 FX²=b²(1/4+t²),     PZ²=1−2ahC,
 FZ²=FX²+h²+bh(−C+2tS),   QZ²=FX²+h²+bh(C+2tS).
```
With R the positive quarter-turn put
```
   turn(V,w)=(1−w²/2)V+w c(w)RV.
```
Use r=AB and the chord y between the directions AB and AU:
```
   A=Z+turn(B−Z,r),
   G=D(B−A)/r,    U=A+turn(G,−y).
```
The first sign follows by reversing the clockwise support
turn at Z. The second uses clockwise A,B,U with the angle
at A acute since BU<1<D. Hence y²≤2. Add the five lows
from A to B,P,F,Q,X and the six from U to B,P,F,Q,X,Z,
using BU²=(D−r)²+Dr y².

For each O in U,F,Q there is a nonvertex contact T at O.
It differs from X,Z because neither has O as a support.
Let H be its center O's diameter partner, respectively A,B,P.
Then
```
  T=O+turn((H−O)/D,w),    HT²=(D−1)²+D w².
```
The signed chord w lies in [−1,1] by HT≤1. Measure the
seven distances to B,P,F,Q,X,Z,A,U except O. They are low
except possibly the distances to the two centers neighboring
O. Only neighboring centers can share the support of a
nonvertex, by the short-arc order. For either possible unit
whose squared interval contains one use a duplicate a² in
place of the distance. The three contact tests are independent:
no mutual distinctness or separation between **these** three
T choices is assumed.

## Completion and exact replay

In the U test only, use the finite-palette argument of
[1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md).
Select disjoint low squared intervals greedily by earliest
upper endpoint. Eight contradict the rank count. If seven
are selected they cover all seven squared lows. At least seven
nonvertices differ from X,Z,T. Each has low distances to
these three and low or unit distances to the six centers.

For squared radii i,j from X,Z in that palette, each remaining
nonvertex is enclosed by some choice
```
     g=(i−j+h²)/(2h),    W=X+g v±sqrt(i−g²) Rv.
```
Try all 49 pairs and both signs; require possible distances to
T and all six centers as stated. If every surviving coordinate
box has diagonal strictly below the lower bound for m from
the first palette interval, at least seven boxes are needed.
A wide box or fewer than seven selected intervals causes no
rejection by this test.

Use the outward arithmetic and rank test of 1667, here
without an additional upper bound on m. Clip each squared
low by one above and by 1/16384 and the squared weak bound
below. The minimum of listed upper endpoints bounds m²
above. An upper bound K on a squared rank gives an upper
bound on the next by taking the minimum of 4K, one and all
upper endpoints of intervals starting strictly above K.
The seventh bound must cover every listed lower endpoint
and four times it must reach one. There are at most 25 low
entries in 48 slots, with each contact overwriting its own
extension entries, never those of earlier stages.

Bisect a,b,h simultaneously from [1/128,1] to depth 15.
At primary depth d≥5 extend by r from [1/128,1] to binary
depth d+1. At surviving r leaves if d≥7, extend by y from
[0,2] to depth d+2, clipping G components to [−2,2].
At y leaves for d≥8 try the U contact with either sign of
w using magnitude in [0,1] through depth d+1, adding the
completion test at terminal w intervals for d≥12. Require
also the independent F and Q contacts with signed w in
[−1,1] through depth d+2. Each split retains both endpoints;
unresolved extensions permit deeper primary subdivision.
Use endpoints in units of 2^−34 with signed 128-bit products,
C++20 signed shifts, positive-divisor outward reciprocals
and integer-corrected square roots. Checked narrowing below
2^61 in magnitude leaves room for endpoint sums.

With assertions on, Python 3 and GCC C++20:
```sh
python3 -B masks.py > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
All 268,458 terminal primary boxes close. The nine other
opposite-start labels and other mark patterns are outside
this new certificate.
