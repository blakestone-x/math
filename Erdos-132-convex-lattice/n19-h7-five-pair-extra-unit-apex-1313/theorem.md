# Two marked wings with one occupied pair of bases

**Theorem.** In the [strict shorter-spoke reduction](../n19-h7-strict-shorter-spoke-residuals-1311/theorem.md),
take the seven-hull five-pair case with fifteen spokes and twelve
strict inner sites. Of its 178 labeled incidences, **at most 58**
remain. This does not settle realizability or the whole five-pair
case.

Normalize the second-largest length to 1. As there, D>1 is the
diameter and R<1 the third-largest length and inner diameter.
There are only seven low lengths, meaning lengths at most R.

## Two obstructions

Use six distinct hull sites P,B,Q,F,C,S and two distinct inner
sites X,Y with
```
 PQ=BF=CS=D,    PF=BQ=CF=BS=1,    PX=BX=QY=FY=1,    XY=R.
```
Assume P and C lie on opposite sides of BF. All other pairs of
the eight sites are low **except possibly PC**. We prove each
of the following two extensions impossible.

1. **Unit side.** PC=1.
2. **Apex.** PC is low, and a seventh hull site A has AP=D,
   AS=1, all other distances to these sites low. The cyclic
   hull order is B,P,S,F,Q,A,C up to reversal.

Think of two trapezoids with common diagonal BF. Unlike the
[three-junction obstruction](../n19-h7-five-pair-three-junction-closure-1305/theorem.md),
neither BC nor FS is required to carry a junction. In the first
case PC cannot even be counted as a low pair.

## Coordinates and the low table

Use the following coordinates from the three-junction proof,
omitting W. The two reflections there use only crossing
diameters and the indicated unit legs. The choices for X,Y
use that they are within one of F,B respectively. None of
these steps requires PC low. Write
```
 a=BP,   b=FQ,   g=BC,   c=FS,   p=D²−1=ab=gc,
 l(q)=sqrt(1−q²/4),     L=l(a−b),    J=l(g−c),
 H=(a+b)/(2D),   k=L/D,     H'=(g+c)/(2D),   k'=J/D,
 e=(H,k),   f=(k,−H),    e'=(H',−k'),   f'=(k',H'),
 B=(0,0),   F=(D,0),    P=a e,   Q=F−b e,   C=g e',   S=F−c e',
 tx=(2a−b)/(4(L+l(a))),      ty=(2b−a)/(4(L+l(b))),
 X=F−b(e/2+tx f),            Y=a(e/2+ty f).
```
The first trapezoid alone gives R=l(a)+l(b)−L, p<3/4 and
```
 9/20 < K=(1−R²)/p < 3/5,
 K=(1+R)(1/2−p/(8(1+l(a))(1+l(b))))/(L+l(a)+l(b)−1).
```
Use u=e·e'=HH'−kk', v=e·f'=f·e'=Hk'+kH',
x=1/4+tx² and y=1/4+ty². To avoid a singular division at
small scales put
```
 r=a+g,    s=b+c,    d=r+s,    z=r/d,    t=g/r=b/s,   h=1−t,
 a=h r,    b=t s,    g=t r,    c=h s.
```
Here d is only a scale. As in the linked proof, a triple
(i,j,k) denotes i h²+j ht+k t². The table is obtained by
subtracting the coordinates, using VF=1 and BZ=1 for
V in {P,C,Y} and Z in {Q,S,X} to give
`1−VZ²=p−2 V·(F−Z)` where needed.

```
 N: squared length / r²
 BP (1,0,0)      BY (y,0,0)      BC (0,0,1)
 PC (1,−2u,1)    CY (y,−u−2ty v,1)

 M: squared length / s²
 FQ (0,0,1)      FX (0,0,x)      FS (1,0,0)
 SQ (1,−2u,1)    SX (1,−u−2tx v,x)

 T: (1−squared length) / (rs)
 CX (0,1,−u−2tx v)   CQ (0,1,−2u)    XY (0,K,0)
 SP (−2u,1,0)        SY (−u−2ty v,1,0)
```

In the unit-side case PC=1>SQ and the common positive
coefficient in PC² and SQ² implies r>s. Thus z>1/2,
FQ<BC and FS<BP. We use this strict inequality even on
boxes touching z=1/2, which is not an admissible point.

## Extra apex

In our coordinates B,P,F form a clockwise triangle, so the
specified order puts A strictly to the right of the directed
line PS. Write V=S−P, m=|V|². From the two apex radii
```
 λ=(m+p)/(2m),   ν=sqrt((1+p)/m−λ²),
 A−P = λ V + ν (V_y,−V_x).
```
If the lower interval bound for m is nonpositive, omit the
apex comparisons on that box. Otherwise add six low pairs.
For Z in {B,C,Y}, take T=(Z−P)/d and use
```
  (1−AZ²)/d = 2(A−P)·T − d |T|² − ht z(1−z)d.
```
For Z in {F,Q,X}, take T=(Z−S)/d and use the same formula
with S in place of P and **without** the last term. All
the scaled vectors use the above coordinates with the common
factor d canceled, not a division by an interval containing
zero. For comparison on this scale multiply the last block
of the table by z(1−z)d.

## Endpoint chains

Here are additional sufficient tests in boxes near the ends
of the parameter range. No step is assumed unless certified
by a strict interval comparison or by the unit-side order
r>s. The two unit-side chains are
```
 FX < FQ < BC < BY < CY < CQ < CX < XY,
 BY < FS < BP < FX < SX < SP < SY < XY.
```
The apex chains, using only the first eight sites, are
```
 FX < FQ < BY < CY < BP < CQ < CX < XY,
 BY < BP < FX < SX < FQ < SP < SY < XY.
```
Most comparisons use the table directly. The following
factor cancellations specify the remaining tests.

* FX<FQ when x<1, and BY<BP when y<1. In the second
  unit-side chain BY<FS follows from z²y<(1−z)²; the checker
  also asks for y<1.
* CY>BY when g−a(u+2ty v)>0. Similarly SX>FX when
  c−b(u+2tx v)>0.
* CQ<CX<XY follows from u−2tx v<0 and
  h(1−K)−t(u+2tx v)>0 by the T block. For SP<SY<XY
  interchange t,h and tx,ty.
* In the first apex chain BP<CQ follows from
  PC²−BP²>XY²−CQ² since PC<=XY. After canceling
  positive factors this is
  `z(t−2hu)>(1−z)(h(1−K)−2tu)`.
  In the second chain FQ<SP follows in the same way from
  SQ²−FQ²>XY²−SP², interchanging z and 1−z, t and h.

## Exact interval coverage

The checker uses integer bounds in units of 2^(-40), with
outward products, reciprocals at certified positive denominators
and integer square-root bounds using nonnegativity of true
radicands. The K interval is intersected with outward bounds
for [9/20,3/5]. Start with [0,1] in t, [0,4] in d and
[1/2,1] or [0,1] in z respectively. The true parameters
t,z are strictly between zero and one and d>0. A box may
be rejected by the stated bounds, a low distance exceeding
R, a missing required unit value, or either applicable
endpoint chain.

Otherwise the checker seeks a chain of eight low lengths
in strict order. Compare squared lengths directly, the N and
M blocks also after division by d², each block at its native
scale and the apex deficits as above. Within each block
subtract coefficient triples before evaluating, canceling
a common h or t or retaining only the coefficient of a
single monomial, as in the three-junction proof. Only
identical coefficient references are canceled as equal,
not overlapping intervals. Reverse deficit comparisons.
In the unit-side case PC is masked out before **and after**
every step. Starting from all low vertices, seven steps along
strict increases with a nonempty end set prove the desired
contradiction. Unresolved boxes are bisected in all three
coordinates. The depth-ten cover has no unresolved box:
```
 case     leaves    bounds   missing unit   endpoint   chain
 unit      4,712     1,198       1,938           158    1,418
 apex      8,387     3,710           0           300    4,377
```

## Incidences and replay

The incidence checker takes the 178 five-pair labels from the
linked reduction. It tries all assignments to P,B,Q,F,C,S,A.
It tests the full hull-pair data above including all required
low pairs, the opposite-side test, and in the apex case the
cyclic order. In the unit-side case the seventh vertex is
irrelevant. Both X and Y already contact two centers, hence
their other hull distances are low. Their mutual R-edge is
tested.

```
 nonsmooth count     unit    apex    left
  8                     5       7      1
  9                    23      20     13
 10                    31      17     28
 11                    13       4     16
```
The 58 retained labels have respectively 2,32,24 rows with
0,1,2 unsupported sites. Only the two fully supported labels
lack a full marked trapezoid. The four-pair sector is not
tested.

Run Python 3.10+ with assertions enabled:
```sh
python3 ../n19-h7-five-pair-all-strict-fifteen-1310/verify.py --residual > fifteen.txt
python3 ../n19-h7-strict-shorter-spoke-residuals-1311/verify.py fifteen.txt --residual > rows.txt
python3 verify.py rows.txt
python3 ranks.py
```
The last two outputs form the receipt. Use `--ledger` on the
incidence checker for witness tuples or `--residual` for the
58 remaining labels before the summaries.

