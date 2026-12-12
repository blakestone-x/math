# A single marked leg rules out both actual bases with any third junction

## Local theorem

Let six strictly convex sites be A,B,P,U,F,Q in cyclic order.
Suppose the intersection of their closed unit disks has six
positive short boundary arcs in this order, with each junction
supported by the indicated two successive centers. Call a
junction actual if occupied by a site of the configuration.
Suppose
```
              BF=PQ=AU=D>1,        BQ=1,   PF<1.
```
Let the six sides be low (below one) and AP,AF,UB,UQ each
be at most one. Actual junctions used below are distinct
from the centers, pairwise low and low to all centers other
than their defining supports. All low lengths among the
sites used belong to a common list of seven positive lengths
below one with consecutive ratios through one at most two.

**Then if both BP and FQ have actual junctions, none
of the other four junctions can be actual.**

This local result does not assume a number of spokes, a minimum
compared with D, a specific second mark, or a numerical upper
bound on D. Its proof uses two finite interval exhaustions.

## Application: 685 labels reduce to 93

Use the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, with nine strict hull vertices,
six spoke centers and exactly three disjoint diameter edges
induced on the centers. Normalize the second-largest length
to one. Centers have unit contacts to nonvertices. A mark
is a unit hull pair. Consider exactly two marks between
centers, with **nonopposite** starts as directed step-two
pairs in the center order. No exclusion of opposite starts
is needed for this reduction.

Use [1663](../n19-h9-matching-two-marks-low-junctions-1663/theorem.md)
and its inputs as in
[1673](../n19-h9-matching-one-base-adjacent-1673/theorem.md).
The disk, low-length and support assumptions above hold
for actual junctions, including hull occupants. In particular
a hull occupant with two supports and no center diameter
partner is a genuine disk junction. Center marks are step-two
pairs and all sides are low.

For a marked start i label centers i through i+5 in order
Q,A,B,P,U,F. The three diameters run between opposite
centers. We have BQ=1 and PF low by nonopposition.
The mark **qualifies** if slots i+2 and i+5, indexing
successive-center pairs by their starts modulo six, are
both actual. These are precisely BP and FQ. The incidence
scan verifies that every label here has at least three
actual slots. Hence no mark can qualify by the local theorem.

Repeat the 1,085-label scan through the all-low junction
test and keep the 685 with nonopposite starts. Count
qualifying marks before this new exclusion:
```
  smaller separation of starts    zero    one    two
                1                   59    204     92
                2                   34    204     92
```
This removes 592 labels. The 93 remaining are necessary
only. The receipt groups them by separation and least
actual-slot word after a dihedral change sending the
starts to 0 and that separation. Under j↦wj+b, w=±1,
a step-k start maps by the same rule subtracting k for
w=−1. These are raw counts, not counts of symmetry classes.

## Proof of the local theorem

Assume a third junction is actual. By reflecting the
picture and reversing the labels via B↔Q, P↔F with A,U
fixed as needed, take the third junction at AB (mode 0)
or PU (mode 1). Indeed this exchanges AB with QA, PU
with UF, BP with FQ, and preserves the indicated high
pairs. Orient A,B,P,U,F,Q counterclockwise. Write X,Y
for the BP,FQ junctions and W for the third junction.

### The one-mark quadrilateral

Use the one-mark asymmetry of
[1358](../n19-h9-two-second-pair-complete-1358/theorem.md).
We recall the calculation as it uses only B,P,F,Q,X,Y.
Put Q=(0,0), B=(1,0), a=BP, b=FQ, p=D²−1 and
u=p/(ab). By Ptolemy D²≤ab+PF<ab+1 so 0<u<1. With
l(v)=sqrt(1−v²/4) and R the positive quarter-turn,
```
 i=(a−ub)/2,  j=(b−ua)/2,  g=sqrt(1−i²), k=sqrt(1−j²),
 P=(1−ai,ag),      F=(bj,bk),
 δ=asin(a/2)−asin(i),   γ=asin(b/2)−asin(j),
 X=(1−cos δ,sin δ),     Y=(cos γ,sin γ).
```
The first two points follow from distances to Q,B and
order. For X the angles at B from BQ to BP and from BX
to BP are acos(i) and acos(a/2). Their difference gives
the indicated X; the sum lies between 120° and 240°,
contradicting QX<1. Exchange Q with B and F with P for Y.

In particular QX<FX and BY<PY. Indeed
```
 FX²−QX²=b[ua−2 sin(δ−asin(j))].
```
At fixed a,u the derivative of asin(i)+asin(j) in b
is (1/k−u/g)/2>0 since
```
 g²−u²k²=(1−u²)(1−((1+u²)a²−2uab)/4)>0.
```
Comparing with b=0 gives −π/2<δ−asin(j)<asin(ua/2).
The other inequality follows by exchange.

For stable interval evaluation let d=a/2,
t=(d+i)/(l(a)+g), M=(1+t²)/4. The two unit vectors
(d,l(a)) and (i,g) give
```
 QX²=(ub)² M,   X=(QX²/2, (ub/2)(l(a)+dt)).
```
Use the exchanged expressions for Y and BY. Also
PF²=1−2ab(gk−ij−u) and XY²=1−2X·(Y−B).

### Two turns and a matched center

Use the following names to treat both modes together:
```
                  O   L   H   ε   W at
       mode 0     B   A   U   +1   AB
       mode 1     P   U   A   −1   PU
```
With w=XW and r=OL, the two short turns give
```
 W=X−(w²/2)(X−O)−ε w l(w) R(X−O),
 V=W−O,
 L=O+(r²/2)V+ε r l(r) RV.
```
Indeed from X to W the arc at B runs backward in mode 0
and the arc at P runs forward in mode 1. At W the normal
order from the earlier to the later supporting center is
counterclockwise. Thus W-to-O turns to W-to-L clockwise
in mode 0 and counterclockwise in mode 1.

The other center H is a diameter partner of L. Use
```
 G=D(O−L)/r=D[−(r/2)V−ε l(r) RV],
 H=L+(1−y²/2)G+ε y l(y) RG.
```
Indeed A,B,U are counterclockwise and U,P,A clockwise.
The angle at L is acute since OH≤1<D=LH. Hence the
direction chord y is at most sqrt(2)<3/2. No other
junction is used.

Measure thirteen primary lows: BP,FQ,QX,FX,BY,PY,PF,XY
and the distances from W to B,P,F,Q,X,Y except O.
The code's PW slot means BW instead in mode 1.
Append six lows from L to those seven primary sites
except W, then seven from H to the primary sites. In
these two extensions only, AP,AF,UB,UQ may be unit:
whenever their squared interval meets one use a duplicate
BP² for that entry. Thus even simultaneous marks are
permitted. The signs above and the assigned optional pairs
use the site order B,W,P,F,X,Y,Q,A for mode 0 and
P,W,B,F,X,Y,Q,U for mode 1, before adding H.

## Exact exhaustion

Reject a listed squared-low interval wholly outside
[1/16384,1], since seven successive ratios reach one.
As in the single-leg test of
[1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md),
direct strict comparisons from smaller to larger by
disjoint intervals and add QX<FX, BY<PY. Seven edges
in a walk require eight distinct ranks and reject.
The graph is extended only by appending entries with
fixed meanings for that trial; a recursive child cannot
overwrite the saved parent graph. On the primary list
also propagate lower bounds on ranks numbered 0 to 6
from zero. Across i→j use at least one rank of gain;
while 4^gain times the squared upper endpoint of i is
strictly below the squared lower endpoint of j, increase
the gain (stopping at seven). Reject if any rank exceeds
six. This is necessary by the ratio bound.

Bisect a,b,u,w simultaneously from [0,1] through depth
13. At primary depth d≥7 try r from [1/128,1] through
binary depth d+2 and at its surviving leaves try y from
[0,3/2] through depth 12. Keep closed halves. A surviving
inner box permits further primary subdivision; only
exhaustion rejects. Use integer intervals in units of
2^−34 with signed 128-bit products, C++20 signed shifts,
positive-divisor outward reciprocals and integer-corrected
square roots enclosing the nonnegative part. Checked
narrowing below 2^61 in magnitude leaves room for sums.
At most 26 slots use a 32-bit unsigned mask.

Run with GCC C++20, assertions on, and Python 3:
```sh
python3 -B masks.py > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
All 5,803,802 primary leaves close. This proves the local
theorem and the stated reduction only.
