# Reversed marked wings exclude the seven-active, three-pair sector

**Theorem.** There is no nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with seven strict hull vertices,
all diameter-active, and exactly three hull pairs at the second
length. We exclude all [32 residual labels from batch 1307](../n19-h7-three-pair-two-half-flanks-1307/theorem.md).
No conclusion about the entire nineteen-point case is asserted.

## The last incidence pattern

Normalize the second length to one. Let D>1 be the diameter and
R<1 the third length, which is the diameter of the twelve inner
sites. A low pair has one of the seven lengths at most R.

Every residual label contains six hull vertices in cyclic order
P,U,F,Q,V,B up to reversal, and four distinct inner sites X,Y,Z,W,
with
```
 PQ=BF=UV=D,
 BQ=PV=PX=BX=QY=FY=PZ=UZ=QW=VW=1,
 XY=ZW=R,   YZ<R,   XW<R.
```
All other pairs on these ten sites are low. To verify this,
`verify.py` checks cyclic order and the induced diameter and second
length lists among the six hull vertices. It checks the stated
spokes and their completeness there, and the induced R graph on
the four inner sites. All four are R-active, so none is smooth:
all their spokes are recorded in the endpoint lists. Only one
witness per original label is used, without rotating the input.

In particular we have two one-mark wings, **not** a fully marked
trapezoid. They are related by the substitution
```
 (P,B,Q,F,X,Y)  ↔  (Q,V,P,U,W,Z).
```
Unlike batch 1307 the marked ends are reversed.

## Single-wing geometry and additional orders

Put
```
 p=D²−1,  t=(1−R²)/p,   a=BP, b=p/a,   c=QV, d=p/c.
```
Exchange the wings if necessary so that a<=c and d<=b. Each wing
separately has the hypotheses of the marked-gap bounds and the
single-side coordinates of batch 1307. Indeed the two diameters
in each wing cross and the opposite leg PF (respectively QU) is
low. Those bounds use only that wing, not the second marked flank
of the 1307 obstruction. They give
```
 0<t<1/2,   5b<=12t,    b(1+t/2)<=FQ<=R,   b/2<=BY/a<1/2,
                         d(1+t/2)<=UP<=R,   d/2<=VZ/c<1/2,
 BY<PY<BP,   VZ<QZ<QV,   QX<FX,   PW<UW.
```

Take Q as origin, P=(D,0), B and V below the axis and U and F
above. Each of the last four has first coordinate strictly between
0 and D by its distances to P,Q. Hence the lower and upper convex
chains give, in actual positions,
```
 B_x>V_x,    U_x>F_x.
```
At Q, the ray QV is strictly below QB by convexity and cyclic order.
X has both coordinates positive by the one-wing formulas. Also
B·X=|X|²/2>0. The angle from QV to QX is strictly larger than the
one from QB to QX and still less than π, and |V|<1=|B|.
Consequently V·X<B·X, or QV<XV. Interchanging wings gives BP<BW.

The ray QY is strictly between QB and QP by the single-side argument
in batch 1307. The ray QW is above QP by the reversed wing formula
for W (and W has positive first coordinate since PW<=R). Since
QB=QY=QW=1, comparing chords gives YW<BW. Likewise XZ<XV.

## Coordinates on two compact charts

Put x=a/c=d/b, s=b/(2t), h=max(c,5s/6), y=min(c,5s/6)/h.
Then x,y,h are in (0,1]. Use
```
 chart 0:    C=1, L=6y/5;        chart 1:  C=y, L=6/5;
 A=xC,       B₀=2tL,   T=xB₀,    u=AB₀.
```
Thus (a,b,c,d)=h(A,B₀,C,T), p=h²u. In the code B is the scalar B₀,
and R the squared length R².

For vectors use subscripts to distinguish offsets from sites. The
function vec(a,b,t,D,+1) returns (e,X₀,Y₀,J) exactly as in batch
1307. In brief, with l(r)=sqrt(1−r²/4) and J₉₀ the positive quarter turn,
```
 H=(a+b)/(2D), k=l(a−b)/D, e=(H,k),
 X₀=e/2+(k,−H)(2a−b)/(4(l(a−b)+l(a))),
 M=|X₀|, z=bM/2, λ=at/(2M),
 g=(2z+λ)/(sqrt(1−z²)+sqrt(1−(z+λ)²)),
 J=(X₀+g J₉₀X₀)/(2M²),    Y₀=e−tJ.
```
The other intersection for X violates QX<=R, and the other sign
for Y violates BY<=R as proved there. Apply the same formulas to
the reversed wing after reflecting in the vertical line through
the midpoint of PQ. This gives vec(c,d,t,D,−1)=(f,W₀,Z₀,K),
i.e. reflect the vertical components of the **offsets**, including
reversal of the quarter turn. In actual positions the two groups are
```
 B=P−hAe,    Y=P−hAY₀,   W=P−hTW₀,   U=P−hU₀,
 V=hCf,      Z=hCZ₀,     X=hB₀X₀,    F=hF₀.
```

### Recovering the two remaining diameter endpoints

For F set M₁=|J|, j=BY=atM₁ and ρ=p/(2j)=hL/M₁. Write
```
 m=sqrt(1−j²/4),  k₁=sqrt(1−(ρ−j/2)²),  v=(ρ−j)/(m+k₁).
```
The orthonormal basis J/M₁, (Y+B)/(2m) gives F components
ρ, m±k₁ by BF=D, FY=1. Thus 0<ρ<=1. Since 0<j<1,
|ρ−j/2|<=1−j/2, so k₁>=sqrt(j−j²/4)>j/2 and m+k₁>1.
This excludes the plus sign by FQ<=R. Rationalizing the other gives
```
 G=(J/M₁ + (2P−a(e+Y₀)) v/(2m))/M₁,
 F₀=L G,       FQ²/h²=(L/M₁)²(1+v²).
```
For the reversed wing replace J,e,Y₀,a,L by K,f,Z₀,c,xL. Denote
the corresponding G by H₁; then U₀=xL H₁. This excludes the
second sign for U as well.

## Seven-rank certificate

All 31 entries below are low lengths; ZW repeats XY. For entries
in the near block n is the squared length divided by h². For the
far block first subtract 1−p from the squared length, then divide
by h². The first line of each block is the core, not using F,U.
```
 near: BP QV BY VZ PY QZ PW QX BW YW XV XZ
       FQ UP FX UW BU YU FV FZ
 far:  BV BZ YV YZ XW XY
       PF QU XU FW FU
```
Near entries follow by differences within each group. For the first
five far entries use |P−r−s|²=1−p+2r·s when |P−r|=|P−s|=1,
taking r,s to be the corresponding scaled offsets. Also
```
 n[XY]=u(1−t),
 n[PF]=3u−2A e·F₀,              n[QU]=3u−2C f·U₀,
 n[XU]=n[QU]−u+2B₀ X₀·U₀,      n[FW]=n[PF]−u+2T W₀·F₀,
 n[FU]=n[PF]+n[QU]−2u+2F₀·U₀.
```
For instance expand BF²=D² using 2a e·P=p+a² for the first PF
formula. The remaining identities follow by reflection and expansion.

The checker tests the stated necessary bounds, including the R
ceiling, and orders lengths by strict separation of absolute squared
intervals, by n within a block, or by the strict geometric orders
above. For clarity these are the additional factored comparisons:
each expression passed to `compare(i,j,...)` below is the expansion
of (n[i]−n[j]) divided by the listed strictly positive factor.
```
 BV:BZ  BV:YV  BZ:YZ  YV:YZ      2ACt
 YW:PW                            x²C
 XZ:QX                            C
 YW:PY                            x²B₀
 XZ:QZ                            B₀
 QX:BY  PW:VZ                     t²
 BP:YW                            x²t
 QV:XZ                            t
 FX:FQ                            4tL²
 UW:UP                            4tx²L²
 FW:PF                            2xtL
 FW:FU  XW:PF                     2xL
```
For example n[FW]−n[FU] is
`2xL(C f·H₁−2Ct+2tL W₀·G−L G·H₁)`.
In all cancellations the actual parameters are positive even if
an interval touches zero. A seven-edge walk in the comparison graph
requires eight strictly ordered lengths, impossible. The check starts
with all immediate predecessors and takes six more predecessor steps.

### Fitting three ranks inside four

The first special test is used only when
```
 QX < PY < YW < BP < BW < XW < XY,
 QX < BV < BZ < YZ < XW.
```
Let lo1,lo2,lo3 be the three consecutive **squared** gaps of
(PY,YW,BP,BW) divided by h²t, and gg1,gg2 those of (BV,BZ,YZ)
on the same scale. The code expands these directly, e.g.
gg1=−2AC e·K and gg2=−2AC J·Z₀. It requires
```
 0<lo1,lo2,lo3,   lo2<min(gg1,gg2),
 gg1<lo1+lo2,     gg2<lo2+lo3.
```
Only four ranks are available strictly between QX and XW. The
triple would have to come from deleting one entry of the quadruple.
Deleting either endpoint leaves lo2, while deleting either middle
entry produces one of the two forbidden sums.

### Midline test

Because F_x<U_x, either FQ<PF or UP<QU. If
```
 QX<BY<min(FX,UW),   FX<FQ,   UW<UP,   max(PF,QU)<PY,
```
one of the following chains of eight is strict:
```
 QX<BY<FX<FQ<PF<PY<BP<BW,
 QX<BY<UW<UP<QU<PY<BP<BW.
```
This handles the boundary where independent comparisons to the
midline may both be undecided.

## Exact replay

Start with the closed box [0,1]³ × [0,1/2] in (x,y,h,t) on each
chart. Subdivide every unresolved box in all four variables, sharing
faces. Intervals use signed 64-bit endpoints scaled by 2^34 with
checked ranges and signed 128-bit products. Square roots use a
floating seed corrected by exact integer comparisons, with outward
rounding and nonnegative true radicands. The clip for |X₀| or |W₀|
uses the single-side bound [1/2,1/sqrt(3)], relaxing the upper
endpoint to 0.578 rounded **up** and keeping 1/2 exact. Reciprocals
require positive lower endpoints. Depth ten leaves 485,011 and
175,621 boxes respectively, none unresolved. The incidence counts
are 28 labels with three smooth sites and four with four, all excluded.

Run with Python 3.10+, GCC C++20 and assertions enabled. Add
`--ledger` to the final Python call separately to print the chosen
(P,B,Q,F,U,V,X,Y,Z,W) witness per label.
```sh
python3 ../n19-h7-three-pair-full-support-1249/verify.py --residual > base.txt
python3 ../n19-h7-three-pair-junction-incompatibility-1279/verify.py base.txt --residual > middle.txt
python3 ../n19-h7-three-pair-two-sided-fork-1286/verify.py middle.txt --residual > rows.txt
python3 ../n19-h7-three-pair-seven-rank-chains-1290/verify.py rows.txt --residual > matched.txt
python3 ../n19-h7-three-pair-nearest-neighbor-cones-1293/verify.py matched.txt --residual > cases.txt
python3 ../n19-h7-three-pair-extra-flank-1301/verify.py cases.txt --residual > half.txt
python3 ../n19-h7-three-pair-two-half-flanks-1307/verify.py half.txt --residual > reversed.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
(./ranks && python3 verify.py reversed.txt) | diff -u receipt.txt -
```
