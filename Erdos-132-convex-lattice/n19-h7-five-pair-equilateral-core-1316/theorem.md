# The equilateral obstruction leaves two five-pair labels

**Theorem.** In the seven-hull five-pair fifteen-spoke all-strict
case of the [extra-side and apex reduction](../n19-h7-five-pair-extra-unit-apex-1313/theorem.md),
only **two** of the 58 incidence labels survive. All twelve inner
sites are supported. The two remaining possibilities, printed in
the receipt, both have four disjoint inner diameter pairs. No
realization is asserted.

As there normalize the second-largest length to 1; write D>1 for
the diameter and R<1 for the third-largest length, the inner
diameter. At most seven lengths are low, i.e. at most R.

## Local data

The 56 excluded labels admit hull vertices in cyclic order
P,B,U,A,Q,F,V up to reversal, and distinct inner sites X,Y,Z:
```
 PQ=BF=PA=UV=D,      PF=PU=FU=BQ=AV=1,
 PX=BX=QY=FY=BZ=UZ=1,      XY=R.
```
Every unlisted pair of these ten sites is low. The checker tests
the complete two top hull graphs, tries both orientations starting
with P=0, and finds the three indicated junctions with XY an
inner diameter. A junction cannot have a third contact. Thus all
the required low pairs are certified.

## The first trapezoid and extra junction

Put P=(0,0), F=(1,0), U=(1/2,u) with u=√3/2 by the equilateral
triangle. Define
```
 a=BP, b=FQ, p=D²−1=ab, l(j)=sqrt(1−j²/4),
 H=(a−b)/2, L=l(a−b), e=(H,L), f=(L,−H).
```
As in the [two-trapezoid proof](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md),
reflection in the perpendicular bisector of BP exchanges F,Q;
hence B=a e and Q=F+b e. Indeed B and Q are on U's side of PF,
the common bisector gives F·e=(a−b)/2 and BF²=1+ab. Then
```
 X=F−b X₀,    X₀=−e/2+(2a−b) f/(4(L+l(a))),
 Y=a Y₀,      Y₀= e/2+(2b−a) f/(4(L+l(b))).
```
For X take (a/2)e+l(a)f since the other sign puts it farther
than one from F. For Y take F+(b/2)e−l(b)f using P. Subtract
and rationalize. This gives, as in the
[three-junction proof](../n19-h7-five-pair-three-junction-closure-1305/theorem.md),
```
 R=l(a)+l(b)−L,
 K=(1−R²)/p=(1+R)(1/2−p/(8(1+l(a))(1+l(b))))/(L+l(a)+l(b)−1).
```

For the extra junction set
```
 g=BU, c=p/g, e'=(U−B)/g, f'=(e'_y,−e'_x),
 Z=F−c Z₀,     Z₀=e'/2+(2g−c) f'/(4(l(g−c)+l(g))).
```
In fact g>p/2 since the horizontal component of U−B is
(1−a²+p)/2; thus c<2. From FB=D and FU=1 we get
F−B=((g+c)/2)e'+l(g−c)f'. The sign is fixed because F lies
to the right of directed BU. The adjacent hull vertices B,U
force Z on this same side: it is inside the hull and not
on BU since g<1. Therefore Z−B=(g/2)e'+l(g)f', yielding
the displayed formula. No second inner diameter through Z
is needed.

## Rank comparisons

Here is the table evaluated by `ranks.py`. Put J=F−U and
write |·|² for squared norm. N contains squared lengths:
```
 BP  a²                            PY  a²|Y₀|²
 FQ  b²                            FX  b²|X₀|²
 FZ  c²|Z₀|²
 ZX  FZ²+FX²−2bc Z₀·X₀             ZQ  FZ²+FQ²+2bc Z₀·e.
```
T contains one minus squared length:
```
 BU  2a e·U−a²                     UY  2a Y₀·U−PY²
 UQ  −2b e·J−b²                    UX  2b X₀·J−FX²
 XY  pK
 PZ  2c (Z₀)_x−FZ²                 YZ  (1−PZ²)−2ac Z₀·Y₀.
```
All entries follow by subtraction; for YZ use FY=1. The
entries involving Z are omitted when the positive lower bound
on g has not been certified.

Use two unit squares in h,x with (a,b)=(h,hx) or (hx,h).
The checker compares squared lengths directly and also by
differences within blocks. It expands a,b,p as monomials in
h,x, using c=p/g with 1/g in the coefficient. Coefficients
can depend on the parameters and are enclosed on each box.
Subtracting expansions combines like exponents, canceling
identical coefficient references exactly and dropping exact
zero intervals, not mere overlaps. Before testing the sign
cancel the minimum powers of h and x present in the difference,
both variables being strictly positive at an actual configuration.
Reverse the direction for deficits. The directed strict-order
graph must have no walk of seven steps, since one would give
eight low lengths. The checker starts with all vertices and
takes out-neighbors seven times.

## A signed estimate at the small corner

We separately cover boxes with 1−h²+p<=1/8. Use the orientation
a=h, swapping P,F and B,Q and X,Y if needed. This argument uses
neither Z nor A. In either orientation UV=D, FU=1, BV and FV
are low. Subtracting squares gives
```
 2p+pK <= BF²+UV²−BV²−UF² <= 2 BU·FV <= 2g.
```
Here BU and FV on the right are scalar distances; the middle
inequality is Cauchy–Schwarz. Set
```
 w=1−a²+p,   t=p/w,   a=sqrt(1−w(1−t)),   b=wt/a,
 v=((1−t)(3−a²)−t(2a²−p))/(4(u+aL)),   m=sqrt(1/4+v²).
```
Thus U−B=w(1/2,v), rationalizing u−aL, so g=wm and
m>=(1+K/2)t. When the last inequality is not contradicted,
we try the strict chain
```
 FX < FQ < BU < PY < BP < UQ < UX < XY.
```
The first two comparisons use |X₀|²<1 and t/a<m. Use actual
squared intervals for BU<PY<BP. The final three comparisons
are certified by
```
 1−t > (t/a)(−2e·J−b),
 (1/2,v)·(e+X₀)>0,
 Ka < 2X₀·J−b|X₀|².
```
Indeed 1−BP²=w(1−t), and UX²−UQ²=2(U−B)·(Q−X) since
BX=BQ=1. On 0<=w<=1/8 subdivide 0<=t<=1 into sixteen
equal closed bins. Nine contradict the signed estimate and
the other seven certify the chain.

## The second trapezoid

For boxes certifying p>1/4 there is another independent test.
The marked trapezoid U,A,V,P has bases j=UA, k=PV and
diagonals PA=UV=D, hence jk=p. Its coordinates are
```
 q=(k−j)/2,   T=q U+l(k−j)(u,−1/2),
 A=U+j T,     V=k T.
```
The same reflection argument gives the parallel directions
and U·T=q. Both A and V lie on the same side of PU as F by
cyclic order, selecting the indicated sign.

Cover j by the 96 closed intervals of length 1/128 from
1/4 to 1, since j>=p. Set k=p/j and skip impossible ranges
j<p or k>1. Add the two base lengths and the ten distances
from A,V to B,F,Q,X,Y. For each interval require either an
excess above R or eight pairwise disjoint squared intervals
in the combined table. The checker greedily takes intervals
by increasing upper endpoint, requiring each selected lower
endpoint strictly above the last selected upper endpoint.

## Coverage and replay

All interval arithmetic uses integer endpoints in units of
2^(-40) with outward products and reciprocals, only certified
positive denominators and integer square-root bounds for true
nonnegative radicands. Alongside the tests above reject any
violation of the stated ranges or low-distance ceilings.
Subdivide each unresolved box in both variables, through
depth ten. There are no unresolved leaves.
```
 orientation    bounds    chain   small corner   second trapezoid   total
 a=h                49      345         10               59          463
 b=h                21      205          8               37          271
```

Run with Python 3.10+ and assertions enabled:
```sh
python3 ../n19-h7-five-pair-all-strict-fifteen-1310/verify.py --residual > fifteen.txt
python3 ../n19-h7-strict-shorter-spoke-residuals-1311/verify.py fifteen.txt --residual > both.txt
python3 ../n19-h7-five-pair-extra-unit-apex-1313/verify.py both.txt --residual > rows.txt
python3 verify.py rows.txt
python3 ranks.py
```
The last two outputs form the receipt. The incidence checker
pins its input by digest, prints both remaining labels and
accepts `--ledger` for the selected tuple on each excluded row.
The 56 exclusions have respectively 12,28,16 labels with
9,10,11 nonsmooth sites.

