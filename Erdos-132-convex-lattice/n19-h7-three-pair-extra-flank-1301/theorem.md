# A full opposing trapezoid cannot carry a third marked flank

**Theorem.** In the seven-hull, three-second-pair sector of the
nineteen-point exactly-nine-distance counterexample problem, assume
all hull vertices are diameter-active. **No full marked trapezoid**
of the type defined below occurs. This excludes 16 of the 144
labeled rows of the [single-cone reduction](../n19-h7-three-pair-nearest-neighbor-cones-1293/theorem.md).
The remaining 128 all have a one-mark instance. This is not an
exclusion of the three-pair sector.

## The local obstruction

Normalize the second-largest length to one. Write D>1 for the
diameter and R<1 for the third length, the diameter of the twelve
inner sites. A full marked trapezoid has four distinct hull
vertices P,B,Q,F and distinct inner sites X,Y with
```
 PQ=BF=D,   PF=BQ=PX=BX=QY=FY=1,   XY=R,   BP,FQ<=R.
```
Call a pair at one of the seven lengths below one *low*.
On each of the sixteen rows admitting a full trapezoid we can
choose one with two additional hull sites U,V and two additional
inner sites Z,W such that
```
 UV=D,   UQ=PZ=UZ=QW=1,   ZW=R,
 PU,QV,PV,BU,FU low,    B and U on opposite sides of PQ.
```
All six hull sites and all four inner sites are distinct. The
following pairs are also low:
```
 QX PY QZ YU FZ XU BZ PW BW UW FW.
```
No assumption of a spoke VW is made. These data alone are
impossible, independently of the positions of the other sites.

## Coordinates

Set
```
 p=D²−1,    a=BP,    b=FQ,    c=PU,    d=p/c.
```
The [full trapezoid calculation](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md)
gives p=ab. Indeed reflecting across the perpendicular bisector
of BP exchanges Q and F: the radii to B,P are exchanged and the
two sites are on the same side of BP since the disjoint diameters
PQ and BF cross. Thus the vectors from B to P and from Q to F are
parallel and in the same direction (B and F straddle PQ).
Taking their common unit direction e gives
`2a(P−Q)·e=p+a²` and `2b(P−Q)·e=p+b²`; more directly,
BF²=PQ² gives `2(P−Q)·e=a+b`, proving p=ab even at a=b.
By Ptolemy, D²=PQ·UV<=PU·QV+PV·UQ<=c QV+1, so d<=QV<=R.
All four parameters are in (0,1).

Place Q=(0,0), P=(D,0) and B below their axis. Define a vector
triple for any pair s,t with st=p, and a sign σ:
```
 l(j)=sqrt(1−j²/4),  L=l(s−t),   H=(s+t)/(2D),   k=L/D,
 e=(H,σ k),         f=(k,−σ H),
 m(v)=e/2+vf,
 vectors(s,t,σ) = ( e,  m((2s−t)/(4(L+l(s)))),
                        m((2t−s)/(4(L+l(t)))) ).
```
Write `(e,X₀,Y₀)=vectors(a,b,+1)` and
`(e',Z₀,_)=vectors(c,d,−1)`. Then
```
 B=P−ae,      U=P−ce',      Y=P−aY₀,
 F=be,        X=bX₀,        Z=dZ₀.
```
In fact H²+k²=1, and P=((s+t)/2)e+L f in the corresponding
basis. The expression for U follows from UQ=1 and PU=c, with
the sign fixed by its side. The unit intersections for P and B
are P−ae/2±l(a)f. The plus sign puts X more than one from Q,
so X=(b/2)e+(L−l(a))f. Rationalizing gives the formula above.
Likewise the intersection at Q,F must put Y within one of P,
so Y=(b/2)e+l(b)f. The same argument as for X gives Z using
U instead of B, with no need for a second full trapezoid.

## An outward interval proof

The two blocks of squared lengths in `ranks.py` are
```
 N: BP PU FQ QX QZ PY BU YU FZ XZ
 T: FU XU YZ BZ XY.
```
The N block consists of squared norms of the six offsets and
their same-side differences. For a T pair with sites P−v and z,
we have |P−v|=|P−z|=1, so its squared length is
`1−p+2v·z`. Store just `2v·z` for comparisons within T.
Every listed pair must be at most R=XY.

We divide into four closed parameter cubes. Let
`A=max(a,c)`, `B'=max(b,d)`, `h=max(A,B')`,
`y=min(A,B')/h`, `x=min(a,c)/A`. Since ab=cd:
```
 j=0: (A,B')=(h,hy)       j=1: (A,B')=(hy,h)
 i=0: (a,c)=(xA,A),   (b,d)=(B',xB')
 i=1: (a,c)=(A,xA),   (b,d)=(xB',B').
```
Thus x,y,h are in (0,1], with zero allowed only in enclosing
intervals. Each stored expression in either block is h² times
a sum of terms of the form `coefficient · x^u y^v`, with
exponents between zero and two. The coefficients are enclosed
by interval operations on the vectors, not assumed constant.
In a difference within a block we may cancel h² and the
minimum powers of x and y present. Coefficients of identical
monomials are combined. When subtracting the very same stored
coefficient object (such as the QX² term of XZ² minus QX²),
it cancels exactly; mere overlap of intervals never licenses
cancellation. An identically zero interval may also be dropped.

The checker rejects a box if any length is certified above R.
Otherwise it constructs a directed graph of certified strict
comparisons, using either disjoint squared intervals or the
within-block differences just described. A chain of eight
vertices proves that seven low lengths cannot suffice.

Two additional sufficient tests handle small or nearly symmetric
parameters:

1. For i=0 and x<1/4, try the chain
   `PY<BP<QX<XZ<PU<BZ<YZ<XY`. For the step PU<BZ it suffices
   to have `BU²−PU²>XY²−BZ²` since BU<=XY. This difference
   permits cancellation of the constant T term and a common
   monomial. The first step uses |Y₀|²<1.
2. For i=j=1 and x,y,h>1/4 try both possible positions of W.
   In the frame based at Q with first axis along Z,
   `cos θ=(1+QZ²−R²)/(2 QZ)` by QW=1 and ZW=R. Rotate
   Z₀/|Z₀| by θ or −θ. For each sign, include the six
   additional squared distances from W to P,B,U,Y,X,F.
   Require either a violation of the R ceiling or eight
   disjoint intervals in the combined list. The latter
   test selects successive intervals by increasing upper
   endpoint, each strictly above the preceding interval.

All arithmetic uses integer endpoints in units of 2^(-40) with
outward rounding, reciprocal only at certified positive
denominators and integer square roots using nonnegativity of
true radicands. A strict interval comparison requires the
first upper endpoint below the other lower endpoint. Bisect
all three coordinates of an unresolved box. Through depth ten
the four cubes have 1,149, 3,193, 1,296 and 9,178 leaves,
respectively. Of these 14,816 leaves, 198 use the W test.
There are no unresolved leaves.

## Incidences and replay

The checker searches ordered quadruples and all shared contacts
to identify every row admitting a full instance. For such a row
it needs only one choice with the extra data. The hull graphs at
the two largest lengths are complete as lists; X,Y,Z,W all meet
inner diameter edges, so they are never smooth and their absence
from a center's endpoint list certifies a low distance to that
center. The side test uses cyclic hull order. It does not identify
unmatched inner sites with smooth contacts.

Run in the repository with Python 3.10+ and assertions enabled:
```sh
python3 ../n19-h7-three-pair-full-support-1249/verify.py --residual > base.txt
python3 ../n19-h7-three-pair-junction-incompatibility-1279/verify.py base.txt --residual > middle.txt
python3 ../n19-h7-three-pair-two-sided-fork-1286/verify.py middle.txt --residual > rows.txt
python3 ../n19-h7-three-pair-seven-rank-chains-1290/verify.py rows.txt --residual > matched.txt
python3 ../n19-h7-three-pair-nearest-neighbor-cones-1293/verify.py matched.txt --residual > cases.txt
python3 ranks.py
python3 verify.py cases.txt
```
The last two outputs are in `receipt.txt`. Use `--ledger` for the
selected tuple (P,B,Q,F,U,V,X,Y,Z,W) or `--residual` for the surviving
rows. The 16 rejections are 14 three-smooth and two four-smooth
labels. The survivors are necessary incidences only.
