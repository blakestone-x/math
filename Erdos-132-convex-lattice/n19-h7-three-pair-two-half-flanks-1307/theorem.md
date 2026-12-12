# One marked leg and an extra unit flank

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
sector with seven strict hull vertices, all diameter-active, and three
hull pairs at the second length, the [128 remaining one-mark labels](../n19-h7-three-pair-extra-flank-1301/theorem.md)
reduce to **32**. The new obstruction excludes 96 labels, not the entire
sector. Smooth placements and geometric realizability are not counted.

## Data and marked-gap bounds

Normalize the second length to one. D>1 is the diameter; R<1, the
third length, is the diameter of the twelve inner sites. A *low* pair
has one of the seven lengths at most R. The obstruction uses distinct
hull vertices P,B,Q,F,U,V and distinct inner sites X,Y,Z,W:
```
 PQ=BF=UV=D,   BQ=UQ=PX=BX=QY=FY=PZ=UZ=QW=1,
 XY=ZW=R,      B,U on opposite sides of PQ.
```
The following pairs must be low:
```
 BP FQ PF PU QV PV BU FU
 QX PY QZ YU FZ XU BZ PW BW UW FW.
```
In particular PF is **not** one. Also FX is low: X already contacts P
and B, and triple contacts are impossible. We neither assume a full trapezoid
nor require VW=1.

Put
```
 p=D²−1,   t=(1−R²)/p,   a=BP,   b=p/a,   c=PU,   d=p/c.
```
Ptolemy gives b<=QF<=R and d<=QV<=R, so D<sqrt(2).
Write u=b/QF. The [one-mark interval proof](../n19-h7-three-pair-junction-incompatibility-1279/theorem.md)
implies t<1/2 even in the absence of any full instance. Indeed if
t>=K=l/(1+l), l=sqrt(1−p/4), the actual low leg PF and actual XY
give inequalities (3) and (4) there with k=1. All 323 leaves of
the one-mark test exclude their conjunction. Thus t<K<1/2.

The [single-cone gap proof](../n19-h7-three-pair-nearest-neighbor-cones-1293/theorem.md)
also gives t>=5u/12, by dividing its bound for the deficit by p.
Equation (3) of the one-mark proof before replacing t by K, or its
identity for 1−PF², gives
```
 u(1+t/2)<=1,   hence   u+5u²/24<=1   and   u<6/7.
```
By the same sine difference estimates there,
```
 p/(2 QF) <= BY <= au/sqrt(3) < a/2,
 QX <= b/sqrt(3) < QF/2 .
```
Thus BY<PY and QX<FX by the triangle inequality. We also have
t>=5b/12 because QF<=1.

## Four-parameter coordinates

We may swap (B,X,Y) with (U,Z,W) in the core of the configuration
to arrange a<=c. This also swaps b,d; recompute the names of the
parameters accordingly. The **marked** side with the extra site F
may now be either one. Keep both possibilities for all tests involving
F or the last displayed bounds. In particular t>=5d/12 is valid
after sorting since d<=b.

Place Q at the origin, P=(D,0), B below PQ, U above. Define
```
 l(s)=sqrt(1−s²/4),   H=(a+b)/(2D),    k=l(a−b)/D,
 e=(H,k),            f=(k,−H),
 τ=(2a−b)/(4(l(a−b)+l(a))),           X₀=e/2+τf.
```
Then B=P−ae, X=bX₀. In fact Q B=1 and PB=a give the projection H,
and H²+k²=1 since ab=p. The intersections of the two unit circles
about P,B are P−ae/2±l(a)f. The plus sign gives QX>1 by the projection
along f. Rationalizing the other gives X₀ as stated. With c,d replacing
a,b and vertical components reflected, define e', Z₀ in the same way.
Then U=P−ce', Z=dZ₀. These calculations use no location of F.

### Recovering both unit contacts at Q

Set M=|X₀|. Since |τ|<=1/(2sqrt(3)), we have
`1/2<=M<=1/sqrt(3)`. Write n=X₀/M and let J₉₀ rotate counterclockwise
by 90 degrees. The projections of B and Y onto n are
```
 z=bM/2,       z+λ,   λ=at/(2M).
```
These follow from BX=1 and XY=R with QB=QY=1.
The oriented angle from B to n is positive and acute: B has positive
first and negative second coordinate while X has two positive
coordinates, by 2D X_x=p+QX² and k/2>Hτ (k>sqrt(3/8)).
Hence B has negative J₉₀n component. The opposite circle choice
for Y is impossible: if Y had positive J₉₀n component then
B·Y<=z(z+λ)<1/2, contradicting BY<=R. Rationalizing the difference
of the negative components gives
```
 G=(2z+λ)/(sqrt(1−z²)+sqrt(1−(z+λ)²)),
 J=(X₀+G J₉₀X₀)/(2M²),    Y−B=at J,   Y₀=e−tJ,   Y=P−aY₀ .
```
Reflect the argument for U,W, obtaining W−U=ct K and W=P−cW₀.
In the reflected formula K uses a clockwise quarter turn on Z₀.
This accounts for both circle signs on each side.

### Strict comparisons

Here z<0.29 and λ<=a/2<0.5. The two radicals in G are greater
than 0.95 and 0.61 respectively, so
```
 BY=λ sqrt(1+G²)< (a/2)sqrt(1+(1.08/1.56)²)<0.61a.
```
This is smaller than the sine ak of the angle BQP, and therefore
smaller than the chord on the unit circle from B to the positive
horizontal ray. Since the projection towards n strictly increased
on the same branch, Y lies strictly between the rays QB and QP.
Likewise W lies strictly between QP and QU. The angle BQU is less
than 60 degrees: both B,U are on the right half of the unit circle,
on opposite sides of the axis, and BU<1.

Thus the unit points B,Y,W,U have this order on a short arc. We get
```
 BY,YW < BW < BU,       UW,YW < YU < BU,
 PY < BP,               PW < PU.
```
The last two compare horizontal projections. Also the angle BQX is
arccos(z)>60 degrees, so X is angularly beyond U. Similarly Z lies
beyond B on the other side. Comparing projections gives
```
 BZ < YZ < XY,        XU < XW < XY
```
using ZW=XY in the first chain.

## Certification of the seven-length obstruction

The variables x,y,h are in (0,1] and t is enclosed in [0,1/2].
Set x=a/c=d/b and h=max(b,c), y=min(b,c)/h. Chart 0 takes
(c,b)=(h,hy), chart 1 takes (c,b)=(hy,h). The following formulas
use the actual positive scales even at interval boundaries.

### Core lengths

The checker `ranks.cpp` uses squared lengths in three blocks:
```
 BP PU BY UW PY PW BU YU BW YW     divide by c²
 QX QZ XZ                          divide by b²
 XU XW BZ YZ XY                    subtract 1−p, divide by cb.
```
The first two blocks are squared norms and differences of offsets
from P and Q respectively. For the third, if |P−v|=|P−w|=1 then
`|P−v−w|²=1−p+2v·w`. Thus its five entries after normalization are
```
 2e'·X₀, 2W₀·X₀, 2x²e·Z₀, 2x²Y₀·Z₀, x(1−t).
```
Use disjoint intervals on the absolute scale and within each block
on its own scale. For a few very close comparisons use also
```
 (YU²−PU²)/(xc²) = x|Y₀|²−2Y₀·e',
 (BW²−PW²)/(xc²) = x−2e·W₀,
 (XZ²−QX²)/(xb²) = x|Z₀|²−2X₀·Z₀,
 (BY²−PY²)/a²    = t²|J|²−|Y₀|².
```
Reject a violation of the R ceiling or the t bound. Otherwise
each certified strict comparison, including the analytic ones,
is an edge of an order graph. Seven steps give eight strictly
ordered lengths, impossible. The bitset check starts with all
predecessors and takes six more predecessor steps.

### Two equal-rank triples near a boundary

An additional rejection is used if
```
 QX<XZ<PY<BP,   BP<min(YW,BZ),   J·(W+Z)>0
```
where W,Z in the dot product are the actual position vectors at Q.
The two triples YW<BW<BU and BZ<YZ<XY would have to occupy the
same upper three ranks. But
```
 (BW²−YW²)−(YZ²−BZ²) = 2(Y−B)·(W+Z) > 0
```
since Y−B=at J. This contradiction requires no limiting argument.

### Marked-side reconstruction

When necessary try each possible marked side. In the next formulas,
restore the names B,X,Y,a,b for that side, exchanging with U,Z,W,c,d
if needed. Use the established bounds t>=5b/12 and
`b/2<=BY/a<1/2` and the edge BY<PY.

To locate F, put j=BY, r=p/(2j), m=sqrt(1−j²/4) and set
```
 n=(Y−B)/j,    v=(Y+B)/(2m).
```
These are orthonormal. Since BF=D and FY=1, F·n=r. Therefore r<=1
and
```
 F·v=m±k,    k=sqrt(1−(r−j/2)²).
```
Only when m+k>1 is certified do we exclude that sign by QF<=R;
otherwise a subdivision is required. Rationalizing the minus sign
gives
```
 u₀=(r−j)/(m+k),    F=r(n+u₀v),    QF²=r²(1+u₀²).
```
In code r=b/(2(j/a)), and n is the normalized J (or K).
Test QF>=b(1+t/2), the edge QX<FX and the six further low
lengths FQ, FX, FZ, PF, FU, FW against the ceiling and order graph.
A box is rejected here only if *both* assignments have been excluded.

### Arithmetic and replay

The interval endpoints are integers scaled by 2^34. Arithmetic is
outward with signed 128-bit products and checked endpoint ranges.
The real square root is used only to seed a floor subsequently
corrected by exact integer comparisons. Round the upper bound
0.578 on M **up** to the next gridpoint; the lower 1/2 is exact.
Reciprocals require strictly positive lower endpoints. Square roots
use nonnegativity of the actual radicands. A strict comparison needs
strict disjointness. Bisect all four parameters of an unresolved box,
including their shared boundaries. Depth ten suffices. The charts
give 30,421 and 138,721 leaves respectively and no open box.

The incidence script uses the original labels without rotation.
It tries both directions of each one-mark instance with BQ marked.
The low hull pairs follow from the complete diameter and second
length lists. X,Y,Z,W each meet an R pair, so they are not smooth;
absence from a center's endpoint list certifies a low distance.
Only one witness per rejected row is needed.

Run with assertions enabled, Python 3.10+ and GCC C++20:
```sh
python3 ../n19-h7-three-pair-full-support-1249/verify.py --residual > base.txt
python3 ../n19-h7-three-pair-junction-incompatibility-1279/verify.py base.txt --residual > middle.txt
python3 ../n19-h7-three-pair-two-sided-fork-1286/verify.py middle.txt --residual > rows.txt
python3 ../n19-h7-three-pair-seven-rank-chains-1290/verify.py rows.txt --residual > matched.txt
python3 ../n19-h7-three-pair-nearest-neighbor-cones-1293/verify.py matched.txt --residual > cases.txt
python3 ../n19-h7-three-pair-extra-flank-1301/verify.py cases.txt --residual > half.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
(./ranks && python3 verify.py half.txt) | diff -u receipt.txt -
```
Use `--ledger` to see the chosen tuple (P,B,Q,F,U,V,X,Y,Z,W)
and `--residual` to emit the 32 remaining labels. Of the excluded
96, 84 have three smooth sites and twelve have four.
