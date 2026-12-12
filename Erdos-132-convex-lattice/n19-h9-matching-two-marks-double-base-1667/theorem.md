# Two center marks cannot have both bases actual

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 let there be nine
strict hull vertices and exactly six spoke centers. Suppose
the center-induced diameter graph consists of exactly three
disjoint edges. Normalize the second-largest length to one.
Suppose exactly two center pairs have unit length.

If the six centers in clockwise order are A,B,P,U,F,Q with
BF=PQ=AU=D the diameter and BQ=PF=1, the junctions at BP
and FQ cannot **both** be actual sites. This excludes 197
of the 1,085 labels of
[1663](../n19-h9-matching-two-marks-low-junctions-1663/theorem.md).
It does not rule out the remaining 888.

## Labels and a third junction

A unit hull pair is a mark. A unit pair meeting a nonvertex
is a spoke, with hull endpoint a center. The unit disks at
the centers intersect in a body K with six positive short
arcs in center order and two supports at each junction.
Actual junctions are those occupied by any of the nineteen
sites, not necessarily nonvertices. By 1663, distances
between actual junctions are low (below one), as are their
distances to all centers except their two supports.

Use the census of 1663 through the all-low condition.
Number centers cyclically modulo six. Index a junction
by the start of its consecutive pair and a center mark
by the start of its step-two pair. The two marks in the
theorem are opposite in these indices; conversely for
starts i,i+3 take B at i+2 and F at i+5. Thus BP and FQ,
called the bases, have junction indices i+2,i+5.

`masks.py` finds the following numbers of labels with
both bases actual, using the least word of actual slots
after normalizing the mark starts to 0,3 by dihedral
symmetry. Under a center map j↦wj+b with w=±1 the start
transforms by the same map, subtracting the step size
if w=−1.
```
  actual slots    0125    0235    025
  labels            88      97     12
```
Thus 185 have four actual junctions and 12 have three.
These are raw counts grouped by three center patterns,
not counts of dihedral classes of whole configurations.
There is always a third actual junction. The symmetries
of the two bases (shift by three, or simultaneous
exchange of B,P and F,Q with reversal) are transitive
on AB,PU,UF,QA. Take AB actual as well.

## Bounds

Write p=D²−1 and m for the minimum. From
[1657](../n19-h9-matching-two-marks-full-support-1657/theorem.md)
and its inputs we have 0<p≤1/3 and
```
              m≥(sqrt(3+4p)−sqrt(3))/2.
```
The seven lows are at least 1/128, and successive ratios
through one are at most two.

If p>.33 we also have m<.20. Here is why the packing
argument in [1457](../n19-h9-six-centers-five-junctions-pivot-required-1457/theorem.md)
applies even in the three-slot case. Its geometric
inclusion K strictly inside the center hexagon uses only
the three induced matching edges and p>.33. Thus every
noncenter hull vertex has a center diameter partner,
or it would be in K. **For the 197 labels** the checker
verifies that at least one noncenter hull vertex has
at most one center diameter partner. Its unique arm
and the three matching lines have four successive
direction gaps modulo π. Every pair of disjoint arms
makes smaller line angle at least δ=2 acos(1/D) by
adding the two oriented vectors and bounding the sum
by two cross lengths, each at most one. Here
δ=2 atan(sqrt(p))>1 by atan(x)≥x−x³/3 at x=sqrt(.33).
The pair with common endpoint has angle at most π/3
and at least m/D by the opposite chord. Consequently
π≥3δ+m/D, which implies m<.20 since D<6/5.

## Three primary parameters

Use the full-pair chart of
[1623](../n19-h9-matching-effective-junction-bounds-1623/theorem.md)
with **only** the three forced junctions X,Y,Z at BP,FQ,AB.
Let a=BP, b=FQ, h=XZ, c(t)=sqrt(1−t²/4), L=c(a−b).
By the two unit and two diameter constraints on the corners,
and the right-hand junctions for clockwise center order,
```
  p=ab,    B=(0,0),  P=(a,0),
  F=((a+b)/2,−L),  Q=((a−b)/2,−L),
  X=(a/2,−c(a)),    Y=(a/2,−L+c(b)).
```
The short B arc from X back to Z turns counterclockwise.
Thus with C=c(a)c(h)−ah/4 and S=(c(a)h+a c(h))/2,
```
    Z=X+h(C,S).
```
Record the ten lows BP,FQ,FX,PY,XY,XZ,PZ,FZ,QZ,ZY.
The squared formulas used include
```
 t=(2a−b)/(4(L+c(a))),   v=(2b−a)/(4(L+c(b))),
 FX²=b²(1/4+t²),    PY²=a²(1/4+v²),
 PZ²=1−2ahC,
 FZ²=FX²+h²+bh(−C+2tS),
 QZ²=FX²+h²+bh( C+2tS).
```

## Two more centers and a guaranteed spoke

Write J for a positive quarter-turn and
```
    turn(V,r)=(1−r²/2)V+r c(r)JV.
```
1. Use r=AB. The support directions at Z turn
   counterclockwise from B to A, reversing center order.
   Thus A=Z+turn(B−Z,r). Its distances to B,P,F,Q,X,Y
   are low.
2. Put G=D(B−A)/r. Use U=A+turn(G,−y) by clockwise
   A,B,U. The turn is acute since BU<1<D, so the chord
   of directions y satisfies y²≤2. Distances to B,P,F,Q,
   X,Y,Z are low; BU²=(D−r)²+Dr y².
3. Choose any nonvertex T at unit distance from U, which
   exists since U is a center. It differs from X,Y,Z:
   none has U as a support. Use both signs in
   ```
       T=U+turn((A−U)/D,±w),  AT²=(D−1)²+D w².
   ```
   Since T is a nonvertex, AT≤1, so 0≤w≤1.
   In fact AT is low: the only possible second support
   of T is a neighboring center P or F. Append its
   distances to B,P,F,Q,X,Y,Z,A as low except that
   TP and TF are each independently allowed to be one.
   Whenever such an interval meets one the checker uses
   a duplicate a² instead. This does not require the
   chosen site to be a single or an extra junction.

No other spoke is needed; in particular we do not assume
that P or F has any nonvertex contact besides X or Y.

## Verification

The upper-rank test and outward arithmetic are as in
1663. Clip squared lows to [1/16384,1] and the squared
weak-gap lower bound on m above. The smallest listed
upper endpoint bounds m² above. When p>.33 is certified,
use also the outward cap 1/20 (greater than .20²).
Given an upper bound H for one squared rank, the next
is at most 4H, one, and every listed upper endpoint whose
lower endpoint exceeds H. The seventh bound must cover
all listed lower endpoints and four times that bound
must reach one. At most 10+6+7+8=31 entries use 48 slots.

Bisect a,b,h simultaneously from [1/128,1] through depth
15, requiring 3p≤1. At primary depth d≥5 try r from
[1/128,1] through binary depth d+1. At r leaves for d≥7
try y from [0,2] through depth d+2, clipping components
of G to [−2,2]. At y leaves for d≥8 try w from [0,1]
for each sign through depth d+1. Retain endpoints; only
exhaustion of all choices rejects. Endpoints are integers
in units of 2^−34 with signed 128-bit products, C++20
signed shifts, positive-divisor outward reciprocals and
square-root seeds corrected by integer comparisons.
Narrowings below 2^61 in magnitude leave room for
signed 64-bit sums and differences.

With assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
python3 -B masks.py > actual.txt
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
All 35,302 terminal primary boxes close. The remaining
888 labels are necessary candidates only.
