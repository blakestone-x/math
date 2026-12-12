# Eight hull vertices, six active: the two three-mark patterns are impossible

**Theorem.** Let a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 have eight strict hull vertices,
six of them diameter-active. For the second-largest length let e
count its pairs among the six active vertices and u,v the numbers
of active neighbors at that length of the two inactive vertices,
with u<=v. Then **e+u>=4**.

The [three-mark cut](../n19-h8-six-active-three-mark-cut-1331/theorem.md)
gave e+u>=3 and left two patterns for equality up to reflection.
We exclude both. Neither e+u>=4 nor the all-active eight-hull
case is settled here.

## Local data

Normalize the second length to 1. Write D>1 for the diameter
and R<1 for the third length, the diameter of W in the
three-mark cut. A low length is one of the seven lengths at
most R. Use the previous labeling:
```
 B=3, P=2, U=0, F=7, Q=6, V=4,
 X=B_3, Y=B_7, T=B_4.
```
Thus V=B_0. The six displayed hull vertices are in cyclic order
B,P,U,F,Q,V up to reversal. The common data on them and X,Y are
```
 BF=PQ=D,   BQ=BU=FV=UV=BX=PX=FY=QY=1,   XY=R.
```
Chart 0 has PF low, chart 1 has PF=1. All remaining pairs of
these eight sites are low. Indeed the previous full list of
hull marks gives precisely these high pairs on the six chosen
hull sites. X,Y are inner-diameter endpoints so their active
contacts occur in the given endpoint lists; U contacts only
V among W. In chart 1 use also BT=1 and VT=R with all the other
six distances to T low, again from the endpoint lists and the
opposite matching. In particular V and T both belong to W.

## Parameters and the first wing

Follow the [single-mark coordinates](../n19-h7-four-pair-mixed-wing-1320/theorem.md),
but the second diagonal UV is now **unit**, not D. Put
```
 p=D²−1,  a=BP,  b=FQ,  w=FU,  λ=p/(ab),  r=p/w.
```
Ptolemy gives D²<=ab+PF<=ab+1, so 0<λ<=1. In chart 1,
λ=1 by the marked trapezoid identity: the perpendicular
bisector of BP exchanges Q and F because the distances to
B,P are exchanged and Q,F are on the same side of BP.
With B at zero, P=ae and Q=F−be for a unit vector e, using
the opposite directions of the two oriented bases in cyclic
order. Then PQ=BF gives 2F·e=a+b and PF=1 gives p=ab.

Set B=0, F=(D,0), and take P,U above BF, Q,V below.
Let J denote the counterclockwise quarter-turn, and define
for st=p and sign σ
```
 L(s)=sqrt(1−s²/4),    q(s,t)=(2s−t)/(4(L(s)+L(s−t))),
 H=(s+t)/(2D),        k=L(s−t)/D,
 v=(H,σk),            f'=(k,−σH),
 piece(s,t,σ)=(v, v/2+q(s,t) f', 1/4+q(s,t)²).
```
The two vectors v,f' are orthonormal. In fact if A=F−sv
has |A|=1, then |F|²=1+st forces the indicated horizontal
component of v, and the sign picks its vertical component.
The strict triangle gives |s−t|<2. We need only s<1.
In this notation
```
 F=((s+t)/2)v+L(s−t)f'.
```
The unit intersections about A,F are F−(s/2)v±L(s)f'.
When s,t<=1 only the minus sign can be within 1 of B:
the plus sign gives projection L(s−t)+L(s)>1 on f'. For the later case t possibly larger, the correct
sign instead follows because the chosen point is on B's side
of AF. The minus choice equals t times the second vector in
piece, by rationalizing L(s−t)−L(s).

Apply this to the first wing:
```
 (f,Y₀,m_Y)=piece(b,λa,+1),   Q=F−bf,    Y=λa Y₀.
 h=(a−λb)/2,    e=hQ+L(a−λb)JQ,          P=ae.
```
Indeed BQ=1, FQ=b, Q lies below BF, and Y is within 1
of B. For P the equation PQ=D gives e·Q=h, and P is on
the left of directed BQ. For X use
```
 tₓ=q(a,λb),     m_X=1/4+tₓ²,
 X₀=−(λb m_X/2) Q + ((L(a)+a tₓ)/2) JQ,
 Z=f−λX₀,       X=Q+λb X₀=F−bZ.
```
To see this, X=(a/2)e−L(a)Je: the other sign gives projection
on Q at most 1/4−3/4, impossible since QX<=1. Subtraction
from Q=he−L(a−λb)Je gives X−Q=λb(e/2+tₓ Je).
Hence QX²=(λb)²m_X. The projection of X−Q on Q equals
−QX²/2, while the component along JQ follows from
L(a−λb)−L(a)=λb tₓ. These calculations include chart 1.

## The inactive pair and full parameter range

The **different** second wing uses
```
 (E,W₀,m_W)=piece(w,r,−1),    U=F−wE,   V=rW₀.
```
This follows from BU=1 and U above BF. Since V is on B's
side of FU by the hull order, the minus choice above is
forced by FV=UV=1. In particular BV=r sqrt(m_W) with
m_W>=1/4, so r<2. Also |2w−r|<=2 and L(w)>sqrt(3)/2 give
|q(w,r)|<1/sqrt(3), hence m_W<1 and BV<r.
By the [global ratio lemma](../n19-h7-four-pair-final-full-flanks-1318/theorem.md)
every low length is at least 1/128. Thus closed boxes suffice:
```
 1/128<=a,b,w<=1,   0<=λ<=1 (λ=1 in chart 1),
 1/128<=r<=2,       w/128<=p<=2w.
```
No lower bound on λ other than those implied by these
constraints is needed. In the code λ is u, w is z, V uses
the prefix d in pair names, and X,Y,W in vector expressions
are X₀,Y₀,W₀.

## Length comparisons

The checker first uses twelve squared lengths
```
 BP FQ QX BY FX PY BV VY VP FU UQ UX
```
by direct subtraction at B or F. For the following pairs it
uses n=(1−length²)/(ab):
```
 n[XY]=λ(1−2 Z·Y₀),          n[PF]=2 e·f−2λ,
 n[VX]=λ−2(r/a) W₀·Z,        n[VQ]=λ−2(r/a) W₀·f,
 n[UY]=λ−2(wλ/b) E·Y₀,       n[UP]=λ+n[PF]−2(w/b) E·e.
```
For PF expand PQ²=D²; in chart 1 put n[PF]=0 without
counting PF among low pairs. For the other identities,
whenever |F−S|=1 one has
`|F−S−T'|²=|F−T'|²−p+2S·T'`.
For instance use S=bZ and T'=Y for XY, and S=wE and
T'=P for UP.

In chart 1 recover T from BT=1 and VT=R, using λ=1:
```
 y=sqrt(m_W),     g=(w n[XY]+r m_W)/(2y),
 T=(g W₀+sqrt(1−g²) JW₀)/y.
```
Indeed 2V·T=1+r²m_W−R² and 1−R²=rw n[XY].
The sign follows from the **global** hull side BV, as F
lies to its left since V lies below BF. T cannot be collinear with B,V: the two
possible unit points on that line are beyond V (contradicting
strictness of V since BV<1) or on the opposite ray
(contradicting strictness of B). Test TP,TQ,TF,TU,TX,TY.

## Exact coverage and replay

Clip the parameter intervals to the necessary bounds above.
Use R²=1−ab n[XY], and require the low squared values between
1/16384 and R², with the corresponding common-scale deficit
comparisons. Compare actual squared intervals and also all
normalized deficits in reverse order. Each certified strict
comparison forces a rank increase of at least one; when the
larger squared value exceeds 4^j times the smaller the increase
is at least j+1 by the ratio lemma. Propagate lower bounds on
zero-based ranks starting at zero; a bound of seven excludes
the box. Ending propagation early never rejects an actual
configuration.

Unresolved boxes are bisected in all free coordinates with
common faces included. The code uses integer interval endpoints
in units 2^(-34), positive-denominator division and outward
products with signed 128-bit intermediates and endpoint checks.
Integer square-root seeds are corrected by exact comparisons;
radicands may use nonnegativity at a realization.

Run `g++ -std=c++20 -O3 ranks.cpp -o ranks && ./ranks` with
assertions enabled. Through depth thirteen chart 0 closes
647,926 leaves and chart 1 closes 30,451, none unresolved.
The ranks column includes the additional T test. This proves
the stated bound, not a full eight-hull exclusion.

