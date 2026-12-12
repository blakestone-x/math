# Mixed marked wings on a common diagonal

**Theorem.** In the seven-hull four-pair sixteen-spoke sector of the
[final full-flank reduction](../n19-h7-four-pair-final-full-flanks-1318/theorem.md),
the ten remaining one-mark incidence labels are impossible. This
reduces the thirteen labels there to three. The other three and the
whole nineteen-point case are not decided by this test.

## Local data

Use D for the diameter, one for the second largest distance and R
for the third, here the inner diameter. A low pair has one of the
seven lengths at most R. Suppose we have six hull sites in cyclic
order B,P,U,F,Q,d up to reversal, and three distinct inner sites
X,Y,W. Lowercase d denotes a site. Require
```
 BF=PQ=Ud=D,
 BQ=BU=Fd=BX=PX=FY=QY=BW=dW=1,
 XY=R.
```
All remaining pairs on the nine sites must be low. In particular
PF is **not** marked. One wing has a single marked leg BQ and both
junctions X,Y. The other has two marked legs BU,Fd, but only one
required junction W. We require **no** fourth junction or second
R-edge. We exclude this configuration using the consecutive-ratio
lemma of the linked proof.

## Parameters and the second wing

Put
```
 a=BP, b=FQ, r=Bd, w=FU, p=D²−1, u=p/(ab).
```
Ptolemy on B,P,F,Q gives D²<=ab+PF, so 0<u<=1. Moreover rw=p
by the [marked trapezoid identity](../n19-h7-four-pair-shared-apex-1315/theorem.md):
the perpendicular bisector of Bd exchanges U,F since their radii
to B,d are exchanged and they lie on the same side of Bd. Thus
writing B as origin, d=rE, U=F−wE for a unit vector E, we have
2F·E=r+w by Ud=BF and then rw=p by BU=1.

Take F=(D,0), with P,U above and Q,d below BF. For st=p define
```
 ℓ(j)=sqrt(1−j²/4),   H=(s+t)/(2D), k=ℓ(s−t)/D,
 v=(H,σk),           v'=(k,−σH),
 T(s,t)=(2s−t)/(4(ℓ(s)+ℓ(s−t))),
 piece(s,t,σ)=(v, v/2+T(s,t)v', 1/4+T(s,t)²).
```
The vectors v,v' are orthonormal and F=((s+t)/2)v+ℓ(s−t)v'.
The last entry of piece is the squared norm of its second entry.
Set
```
 (E,W₀,m_W)=piece(r,w,−1),   d=rE, U=F−wE, W=F−wW₀.
```
Indeed Fd=1 gives the horizontal component H of E. The two unit
intersections for the centers B,d are (r/2)E±ℓ(r)E' with E'
the corresponding v'. The minus sign makes FW>1 by projection
along E'. Rationalizing ℓ(r−w)−ℓ(r) gives the asserted W.

## The single-mark wing

The analogous computation now uses only BQ=1 and FQ=b:
```
 (f,Y₀,m_Y)=piece(b,ua,+1),   Q=F−bf,    Y=ua Y₀.
```
Here f points from Q toward F. Indeed BQ=1 fixes the horizontal
component of f. The two unit intersections about Q,F are
F−(b/2)f±ℓ(b)f'. The plus sign gives BY>1. Rationalizing the
minus sign gives the formula for Y.

For P and X we must use PQ=D, **not** PF=1. Write J for the
counterclockwise quarter turn. Since |Q|=1 we get
```
 h=(a−ub)/2,    e=hQ+ℓ(a−ub)JQ,   P=ae.
```
Indeed P·Q=(a²−p)/2, and the cyclic order puts P on the left of
oriented BQ. The two choices for X are
(a/2)e±ℓ(a)Je. With the plus sign the projection on Q is at most
1/4−3/4, contradicting QX<=R. The minus sign gives
```
 tₓ=T(a,ub),   m_X=1/4+tₓ²,
 X₀=−(ub m_X/2) Q + ((ℓ(a)+a tₓ)/2) JQ,
 Z=f−uX₀,      X=Q+ub X₀=F−bZ.
```
In fact Q=he−ℓ(a−ub)Je while X=(a/2)e−ℓ(a)Je.
Hence X−Q=ub(e/2+tₓ Je), so QX²=(ub)²m_X.
Its projection on Q is −QX²/2 since BX=BQ=1, and the JQ
component follows by ℓ(a−ub)−ℓ(a)=ub tₓ.

## Squared lengths and deficits

The code uses X,Y,W in vector expressions for X₀,Y₀,W₀,
respectively. Its first group is just squared lengths:
```
 BP FQ FX PY QX BY dB dY dP FU FW UQ UX WQ WX UW.
```
Subtract the offsets at B or F as appropriate. For example
FX²=b²|Z|², UX²=|wE−bZ|² and UW²=FW²=w²m_W.

For the other eight pairs use n=(1−length²)/(ab):
```
 n[XY]=u(1−2 Z·Y₀),              n[PF]=2 e·f−2u,
 n[dX]=u−(2r/a) E·Z,             n[dQ]=u−(2r/a) E·f,
 n[UY]=u−(2wu/b) E·Y₀,           n[UP]=u+n[PF]−(2w/b) E·e,
 n[PW]=u+n[PF]−(2w/b) W₀·e,      n[YW]=u−(2wu/b) W₀·Y₀.
```
For PF expand PQ²=D² using F·f=(b+ua)/2. For the rest, if a
point has the form F−V and |F−V|=1, then at any point T
```
 |F−V−T|²=|F−T|²−p+2V·T.
```
This supplies all the entries, including those with T=P where
the deficit at PF must be retained.

## Exact coverage

Take closed unit cubes in (a,b,u,z) with z=max(r,w). Chart 0
sets (r,w)=(p/z,z); chart 1 uses (z,p/z). Thus both base
orderings, including equality, are covered. All low lengths are
at least 1/128 by the ratio lemma, since the eighth length is
one. In particular clip a,b,z to [1/128,1], require z/128<=p<=z,
and clip r,w to [1/128,z] using the interval upper endpoint of z.

Check the low lengths against [1/128,R], using R²=1−ab n[XY].
Order them by strict separation of absolute squared intervals or
of the normalized deficits above, reversing deficit comparisons.
Every strict comparison requires a rank increase of at least one;
if the squared ratio exceeds 4^j it requires at least j+1. As in
the linked proof propagate lower bounds on ranks minus one for
up to eight passes; any bound reaching seven is impossible.

The integer grid has spacing 2^(-34), outward interval arithmetic
with signed 128-bit products, checked endpoint sizes and positive
denominators, and exact integer corrections to square-root seeds.
Unresolved boxes are bisected in all four coordinates, with shared
faces. Through depth nine the two charts have 52,741 and 108,976
leaves, none open.

## Incidences and replay

The script checks the thirteen original rows, the relative order
and complete diameter and unit graphs on the six hull vertices,
the indicated junctions, and the required R-edge. The three inner
sites each have two distinct contacts, so they are recorded
junctions and cannot be smooth even when W lacks an R-edge.
The witnesses occur on one label each with eight and nine
nonsmooth sites, and eight labels with ten nonsmooth sites.

Run with Python 3.10+, GCC C++20 and assertions enabled:
```sh
python3 ../n19-h7-five-pair-all-strict-fifteen-1310/verify.py --residual > rows.txt
python3 ../n19-h7-strict-shorter-spoke-residuals-1311/verify.py rows.txt --residual > all.txt
python3 ../n19-h7-four-pair-shared-apex-1315/verify.py all.txt --residual > single.txt
python3 ../n19-h7-four-pair-final-full-flanks-1318/verify.py single.txt --residual > thirteen.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
(./ranks && python3 verify.py thirteen.txt) | diff -u receipt.txt -
```
Use `--ledger` on the final Python call to print selected
(B,P,U,F,Q,d,X,Y,W) tuples or `--residual` for the three
remaining labels.
