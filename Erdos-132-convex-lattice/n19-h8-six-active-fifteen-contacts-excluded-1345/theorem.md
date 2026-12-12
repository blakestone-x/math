# Six active centers on eight hull vertices: fewer than fifteen contacts

**Theorem.** In the nineteen-point, exactly-nine-distance
counterexample setting of the
[fifteen-contact reduction](../n19-h8-six-active-fifteen-contact-reduction-1341/theorem.md),
with eight strict hull vertices and exactly six diameter-active
centers A, necessarily
```
               f <= 14,     e + u >= 5.
```
Here e counts pairs at the second distance inside A; u<=v are
the numbers of neighbors at that distance in A of the two
inactive strict vertices. The count f includes the contacts
from A to the twelve inactive sites left on deleting the
vertex with u neighbors. The second inequality follows from
f>=19−e−u. We do not settle the lower contact counts or the
all-active case.

## From the 62 labels to three local tests

Assume f>=15. Normalize the second distance to 1; write
D>1 for the diameter and R for the third distance. Call a
pair low if its distance is below 1. There are seven such
ranks, all at most R. By the reduction both inactive strict
vertices are supported, with equal numbers of neighbors in A.
The only unit pair among inactive sites is the pair of these
two vertices. Their names U,V below are local and may be
exchanged. Other capital letters in each **hull order** denote
active centers. Take the displayed orders clockwise after
reflection if needed.

```
chart   hull order     D pairs    unit pairs in this order    not tested
  1     B P U F Q C V   BF PQ      BQ PF BU FV UV CU              CP
  2     B P H F Q C     BF PQ CH   BQ PF BH                       -
  3     B P H U F Q C V BF PQ CH   PF HQ BU CU FV HV UV           -
```

Every other pair in the indicated order is low. Use also
distinct inactive sites outside the eight strict hull vertices:
* In all charts X contacts B,P at 1.
* In charts 1 and 2, Y contacts F,Q at 1, and XY=R.
  In chart 2 additionally T contacts B,C at 1.
* In chart 3, Y contacts C,Q at 1. Only XY<1 is needed.

All unspecified pairs involving these sites are low. Indeed
each chosen junction has both active contacts recorded and
cannot have a third; it differs from both inactive hull
vertices. No assumption is made on omitted smooth sites.

The script `links.py` reruns the SHA-256 pinned 1341
verifier with `--residual`. It tests both names of the
inactive vertices where present, ordered active subsets,
cyclic order up to reversal and the complete required pair
data. Each junction is taken from the two endpoint lists
excluding the B-index of the inactive hull vertex retained
in that deletion. A required R-edge is checked in the
recorded inner graph. Each distinct output row must have a
match: this is not an inference from the counts.
The complete `mapping.txt` lists, on each line, first
the chart, hull indices **in the indicated chart order**
and inner indices X,Y (then T when used); second, the
original smooth count and full row of 1341. There are
36,16,10 assigned rows respectively.

## Notation and interval principles

Use vectors in the plane, J the positive quarter-turn,
```
 p = D²−1,     L(a) = sqrt(1−a²/4),
 q(a,t) = (2a−t)/(4(L(a)+L(a−t))),
 M(a,t) = 1/4+q(a,t)²,      n[AB] = (1−AB²)/p.
```
As in the [three-mark exclusion](../n19-h8-six-active-three-marks-excluded-1336/theorem.md)
we use the following elementary construction. If two centers
at separation a<1 have distances 1,D to a point Z, and a
common unit contact K on Z's side of the center line, then
```
                 KZ²=t² M(a,t),    t=p/a.
```
Indeed in the frame from the first center toward the second
the coordinates of Z are ((a−t)/2,L(a−t)) and those of K
are (a/2,L(a)), allowing reflection. Their height difference
is −t q(a,t). Conversely when KZ<1, the same-side choice is
forced here: the opposite intersection would have squared
distance at least t²/4+L(a)², already at least 1 for t>=a;
for t<a the two heights sum to more than 1. Thus t<2,
and |q|<1/sqrt(3) gives KZ<t. Since every low length is at
least 1/128 by the
[global ratio bound](../n19-h7-four-pair-final-full-flanks-1318/theorem.md),
we may clip t to [1/128,2] when this low KZ occurs.

The function `piece(a,t,D,sign)` of 1336 is used with
the same definitions. With base from the origin to (D,0),
the direction vector of a length-a step from the origin
ending at distance 1 from (D,0) is
```
 E=((a+t)/(2D), sign L(a−t)/D).
```
The common unit contact on the (D,0) side of that step is
(D,0)−t K₀, where K₀=E/2−sign q(a,t) JE. The function returns
E,K₀,M(a,t). A half-turn gives the corresponding convention
for steps starting at (D,0), with endpoint (D,0)−aE and
contact t K₀. The formulas follow from the same coordinates.

## Charts 1 and 2: full trapezoid

These use the common **marked-trapezoid portion only** of
chart 1 in 1336. In particular no extra hypothesis of a
unit contact at distance R from V is used. Put B=0,
F=(D,0), P above BF and Q below. With a=BP, b=FQ,
the reflected unit legs and equal diagonals give p=ab.
For clarity use the vectors from 1336, with its λ=1:
```
 (f,Y₀,m_Y)=piece(b,a,D,+1),   Q=F−bf,   Y=aY₀,
 e=((a−b)/2)Q+L(a−b)JQ,       P=ae,
 x=q(a,b),    m_X=M(a,b),
 X₀=−(b m_X/2)Q+((L(a)+a x)/2)JQ,
 Z=f−X₀,      X=Q+b X₀=F−b Z.
```
Hence R²=XY²=1−p(1−2Z·Y₀). We use the same direct
lengths BP,FQ,QX,BY,FX,PY as there.

### Chart 1

Use the inactive wing of 1336 unchanged, with w=FU, r=p/w
and (E,W₀,m_W)=piece(w,r,D,−1). Then U=F−wE, V=rW₀.
The first low squared distances and deficits are exactly
those of its marked chart (through UP, not including
the previous extra-site test). **Instead** take v=VC,
a low length. Since CU=VU=1 and C is to the left of UV,
on F's side, the additional site is
```
      C=U+(1−v²/2)(V−U)+v L(v) J(V−U).
```
Test VC,BC,QC,FC,XC,YC as low. CP is not used. This gives
the four parameters a,b,w,v in [1/128,1].

### Chart 2

Take w=FH, z=BC, t=p/w, r=p/z. Ptolemy on B,H,F,C
gives D²<=zw+BH·FC<zw+1, hence t<z and r<w. Here
H=F−wE with (E,_,_)=piece(w,t,D,−1). Since BH=1, CH=D
and C is on the right of BH we have
```
 c=((z−r)/2)H−L(z−r) JH,        C=zc.
```
Now H=((z−r)/2)c+L(z−r)Jc and the contact T is on
H's side of BC by TH<1. Thus
```
 T₀=c/2−q(z,r) Jc,    T=H+r T₀=F−w L₀,
 L₀=E−(r/w)T₀,        TH²=r² M(z,r).
```
The free parameters a,b,w,z are low and r>=1/128.
Besides the common lengths above test
FH,BC,TH,PC,FT,QH,QT,XH,XT,YC directly. The normalized
deficits tested in addition to n[XY] are
```
 n[PH]=1−2(w/b) E·e,          n[PT]=1−2(w/b) L₀·e,
 n[FC]=2(w/r) c·E−2,
 n[QC]=1+n[FC]−2(z/a) f·c,   n[XC]=1+n[FC]−2(z/a) Z·c,
 n[YH]=1−2(w/b) E·Y₀,         n[YT]=1−2(w/b) L₀·Y₀.
```
These follow by expanding squared norms. For instance
FC²−HC²=p−2zw c·E. In general for S=F−gG and a vector A
one has |S−A|²=|S|²+|F−A|²−D²+2g G·A, giving the
other six identities.

## Chart 3: two different unit legs

Take U=(0,0), V=(1,0). The given hull order puts F,C
above UV and B,H below. Use the four parameters
```
          p,  b=BP,  w=FU,  z=HU.
```
Here 0<p<1 by Ptolemy on B,P,F,Q since D²<=BP·FQ+PF·BQ<2.
We may impose w<=z: simultaneously exchange B,C; F,H;
P,Q; and X,Y, and reflect the orientation. This preserves
the entire local test including the lack of a specified
R-edge. Write r=p/b, t=p/w, v=p/z. Apply the common-unit
construction above to the following pairs of centers:
```
 centers (in order)   Z   K    KZ
       P B           F   X    FX=r sqrt(M(b,r))
       U F           B   V    y=BV=t sqrt(M(w,t))
       U H           C   V    c=CV=v sqrt(M(z,v)).
```
All three resulting lengths are low. The point positions are
```
 W₀=(y/2,L(y)), C₀=(−c/2,L(c)), F₀=(w/2,L(w)), H₀=(z/2,−L(z)),
 B=V−y W₀,     C=V+c C₀,       F=w F₀,          H=z H₀.
```
For instance B is on the unit circle of U with BV=y. Also
FH=z L(w)+w L(z) and BC=y L(c)+c L(y) by chord addition.

Rotate the first two outputs of piece(b,r,D,+1) from the
horizontal frame to the frame starting in direction (F−B)/D.
Call the rotated vectors e,X₀. Then P=B+b e, X=F−r X₀;
the positive sign follows from P above the directed BF.
The first squared lengths are those of
```
 BP FU HU FH BC BV FX CV PV XU XH PC.
```
Next use
```
 n[BH]=2(y/v)(L(y)L(z)−yz/4),
 n[CF]=2(c/t)(L(c)L(w)−cw/4),
 n[UP]=1−2(w/r) F₀·e,          n[XV]=1−2(y/b) X₀·W₀,
 n[XC]=1+n[CF]−(2/b) X₀·(C−B),
 n[HP]=1+n[BH]+(2/r) e·(H−F).
```
The first two follow by substitution, the other four by
taking differences of squares using BX=PF=1 and BF=D.

With a=HP, g=p/a and h=(P−H)/a, the distances HQ=1,
PQ=D and hull order (Q left of HP) give
```
             Q=H+((a−g)/2)h+L(a−g) Jh.
```
Here |a−g|<=2, so g<=3. Test QC,QB,QV,QF,QU,QX.
Finally put k=QC. The common unit contact Y lies on H's
side of QC since HY<1. H is to the right of QC, giving
```
       Y=(C+Q)/2−(L(k)/k) J(C−Q),
       HY²=(p/k)² M(k,p/k).
```
Test HY,YB,YP,YX,YU,YF,YV. In particular all coordinates
of Y are in [−1,1] by YU<1. No prescribed third rank is
needed in this chart.

## Exact replay

Run with assertions enabled:
```
python3 -B links.py --ledger
g++ -std=c++20 -O3 ranks.cpp -o ranks && ./ranks
```
The first command defaults to the sibling 1341 verifier;
its path can also be given as first argument. The second
uses the integer interval and rank method of 1336, endpoints
in units of 2^(−34), signed 128-bit products, checked
intermediate bounds and square roots corrected by exact
comparisons. The starting boxes are [0,1] in each free
coordinate. Clipping uses only the bounds above, the low
length interval [1/128,1], and component bounds for unit
vectors. Actual squared low lengths must be between
1/16384 and R² (upper bound 1 suffices in chart 3).
Normalized deficits reverse strict length comparisons.
Every strict comparison forces a rank increase and a
squared ratio strictly above 4^j forces at least j+1 steps
by the global ratio bound. A zero-based rank at least
seven is impossible.

Bisect every free coordinate of each unresolved box with
common faces included, except that chart 1 delays splitting
v until after eight levels. The exact terminal counts are
```
 chart    depth     leaves     unresolved
   1       16        41076         0
   2        7       225931         0
   3       15      1272841         0
```
Thus no label in the fifteen-contact reduction can occur.

