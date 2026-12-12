# Two marked trapezoids with only three occupied junctions

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with seven strict hull vertices
H, all diameter-active and each supporting at least one spoke to
the other twelve sites I. A spoke has the second-largest length.
Suppose exactly five pairs in H have that length.

* Sixteen spokes are impossible.
* Fifteen spokes with exactly one nonvertex of I relative to its
  own hull are impossible.

We exclude the eight labels of the
[five-pair reduction](../n19-h7-five-pair-sixteen-and-fifteen-reduction-1298/theorem.md),
including both of the additional fifteen-spoke labels. The
fifteen-spoke case with I strictly convex is not settled here.

## Local obstruction

Normalize the second-largest length to 1; D>1 denotes the
diameter and R<1 the third-largest length, here the diameter
of I. There are at most seven lengths below 1. Consider six
distinct hull vertices P,B,Q,F,C,S and three distinct sites
X,Y,W of I with
```
 PQ=BF=CS=D,     PF=BQ=CF=BS=1,
 PX=BX=QY=FY=BW=CW=1,     XY=R.
```
Require P and C on opposite sides of BF and all remaining
pairs of these nine sites at most R. We prove that these data
cannot occur.

The two marked trapezoids share BF. In contrast to the
[earlier shared-diagonal obstruction](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md),
we require **no fourth junction at F,S** and no second R-edge.
The incidence checker tests the displayed hull edges, the
eight remaining hull-pair upper bounds, the side condition by
cyclic order and the stated junctions and R-edge. Each junction
already has two contacts, hence a third is impossible. Every
other hull-inner distance among these sites is therefore at
most R, as are all inner distances.

## Three-parameter coordinates

Let
```
 a=BP,  b=FQ,  g=BC,  c=FS,    p=D²−1,
 l(q)=sqrt(1−q²/4),    L=l(a−b),  J=l(g−c).
```
Apply the trapezoid calculation in the earlier obstruction to
each quadruple. Its hull part uses only the crossing diameters
and the marked legs: reflection across the perpendicular
bisector of BP sends Q to F, since their radii to B and P are
exchanged and they lie on the same side of BP. Likewise apply
reflection for BC. Thus
```
 p=ab=gc,    B=(0,0),    F=(D,0),
 H=(a+b)/(2D), k=L/D,   H'=(g+c)/(2D), k'=J/D,
 e=(H,k), f=(k,−H),     e'=(H',−k'), f'=(k',H'),
 P=a e,  Q=F−b e,       C=g e', S=F−c e'.
```
Here H in the formulas is a scalar. We reflected to put P
above BF, so C is below it. For clarity the two perpendicular
bisectors in the first reflection coincide, giving
`2F·e=a+b`, and PF=1 then gives p=ab. The same reasoning
holds on the other side. In each orthonormal basis the second
vector points toward F.

The intersections for the three junctions are
```
 X=(a/2)e + l(a) f,     Y=F−(b/2)e − l(b) f,
 W=(g/2)e' + l(g) f'.
```
The other choice at X puts it more than 1 from F since
L+l(a)>1. Similarly at Y use B, and at W use F and J+l(g)>1.
Thus R=l(a)+l(b)−L. As in the
[opposed-junction proof](../n19-h7-four-pair-opposed-junctions-1284/theorem.md)
we have p<3/4 and, by rationalization,
```
 K=(1−R²)/p
  =(1+R)(1/2−p/(8(1+l(a))(1+l(b))))/(L+l(a)+l(b)−1),
 9/20 < K < 3/5.
```
The lower bound uses K>=l(sqrt(p))/(1+l(sqrt(p))).

Put
```
 tx=(2a−b)/(4(L+l(a))),  ty=(2b−a)/(4(L+l(b))),
 tw=(2g−c)/(4(J+l(g))).
```
Subtracting the two square roots in each case gives
```
 F−X = b(e/2+tx f),   Y = a(e/2+ty f),   F−W = c(e'/2+tw f').
```
Use x=1/4+tx², y=1/4+ty², w=1/4+tw², and
```
 u=e·e'=HH'−kk',    v=e·f'=f·e'=Hk'+kH',    f·f'=−u,
 A(q)=(e/2+q f)·(e'/2+tw f')=u(1/4−tw q)+v(tw+q)/2.
```

Write r=a+g, s=b+c, d=r+s, z=r/d and t=g/r=b/s
(the latter equality is ab=gc). Write h=1−t. Thus
```
 r=z d,   s=(1−z)d,   a=h r,   b=t s,   g=t r,   c=h s.
```
We use d here only as a scale. All admissible points have
0<t,z<1 and 0<d<4.

## Exact rank test

We give the full coefficient table used in `ranks.py`.
Each triple (i,j,k) stands for i h²+j ht+k t².
The N block is squared distance divided by r²; M is squared
distance divided by s²; T is **one minus** squared distance
divided by rs, i.e. (1−distance²)/(rs).
```
 N: BP (1, 0, 0)       BY (y, 0, 0)       BC (0, 0, 1)
    PC (1, −2u, 1)     CY (y, −u−2ty v, 1)

 M: FQ (0, 0, 1)       FX (0, 0, x)       FW (w, 0, 0)
    XW (w, −2A(tx), x)                    QW (w, −u−2tw v, 1)
    FS (1, 0, 0)       SQ (1, −2u, 1)     SX (1, −u−2tx v, x)

 T: CX (0, 1, −u−2tx v)                   CQ (0, 1, −2u)
    PW (−u−2tw v, 1, 0)                   WY (−2A(ty), 1, 0)
    XY (0, K, 0)       SP (−2u, 1, 0)     SY (−u−2ty v, 1, 0)
```
The first two blocks follow by subtracting the coordinates
near B and the offsets from F, respectively. For T, each
near-B point V among C,P,Y satisfies VF=1 and each near-F
point Z among X,Q,W,S satisfies BZ=1. Thus
```
       1−VZ² = p−2 V·(F−Z).
```
This gives the third block, using the exact R expression at XY.

Start from the closed box [0,1]² times [0,4] in t,z,d. All
calculations enclose true quantities by intervals with integer
endpoints in units of 2^(-40), outward product and reciprocal
rounding, reciprocals only at certified positive denominators
and square roots by integer square roots. True radicands are
nonnegative. Endpoints 0 are included only for enclosure;
cancellations use strict positivity at actual configurations.

Reject violations of a,b,g,c<=R, p<3/4, the bounds on K, or
any table length exceeding R. Otherwise form directed edges
from shorter to longer among the twenty listed distances.

* Compare squared distances directly, N and M also on the
  common scale divided by d², and each block on its own
  scale, reversing order for deficits.
* Within a block, also take coefficient differences before
  evaluating. References to the identical coefficient object
  denote the same expression and cancel exactly (for example
  x in FX and XW); an overlapping interval is not treated
  as an equality. For a difference U h²+V ht+W t², if U=0
  cancel t, if W=0 cancel h, and for a single remaining
  monomial keep just its coefficient. A sign is used only
  when the resulting enclosure lies strictly to one side of
  zero.

Starting with all vertices, replace the set by all its
out-neighbors seven times. If nonempty, a walk of seven
strict increases would require eight ranks below 1, impossible.
Otherwise bisect along all three coordinates and repeat.
At depth at most nine all 3,361 leaves are certified: 1,983
by the bounds and 1,378 by strict chains. This proves the
local obstruction.

## Replay

With assertions enabled, Python 3.10+:
```sh
python3 ../n19-h7-five-pair-sixteen-and-fifteen-reduction-1298/verify.py --residual > rows.txt
python3 verify.py rows.txt
python3 ranks.py
```
The incidence checker pins the eight lines by digest and prints
(P,B,Q,F,C,S,X,Y,W) using the separate hull and inner label
sets. All eight rows are covered. The six vacant rows apply to
both cases of the theorem; the two occupied rows are needed
only in the fifteen-spoke case.
