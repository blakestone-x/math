# Excluding noncenter gaps 1,4,4 in the nonopposite two-mark case

**Theorem.** Suppose there is a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 having nine strict hull vertices,
six spoke centers, and exactly three disjoint diameter edges as the
entire graph induced by those centers at the diameter. Normalize
the second-largest length to one. Suppose exactly two center pairs
are unit and their step-two starts in cyclic center order are
nonopposite. Then the three hull noncenters do not have cyclic
steps 1,4,4 in hull order.

This removes 48 of the 93 remaining raw labels of
[1678](../n19-h9-matching-single-leg-rank-1678/theorem.md),
not the other 45.

## Incidence and coordinates

Use [1663](../n19-h9-matching-two-marks-low-junctions-1663/theorem.md)
and its inputs as in 1678. A mark is a unit hull pair and a
center is a hull vertex at unit distance from a nonvertex.
Write D for the diameter and p=D²−1, with 0<p≤1/3. The seven
low lengths (below one) belong to [1/128,1) and successive
ratios through one are at most two. Every nonvertex double is
a junction of two successive center disks. It is low to the other
seven hull vertices: contacts have just these two supports,
noncenters have no spokes and a nonvertex cannot be a diameter
endpoint.

Repeat the raw label census of 1678. Noncenters with steps 1,4,4
are numbered 015, in the following clockwise hull order:
```
       8 0 1 2 3 4 5 6 7
       A E F B M C X Q R
```
In particular AC=BQ=MR=D. Each of the following rows occurs
once with **every** choice of a center-mark word and double word
from the specified lists. Digit pairs in a double word indicate
support pairs of occupied **nonvertex** junctions.
```
 chart   diameters    marks touching 015   doubles
 seven   0526374858   0406151625           286778 283467 232878 232834
 seven'  1525263748   0405141658           286778 283467 232878 232834
 six     263748       040515162558         6778   3467   2378   2334

 center-mark words: 2738 2747 3638 3647
```
Reversing indices by i↦1−i modulo nine and reflecting the picture
takes seven' to seven. It preserves the six row. Here seven names
the seven marks, six the six diameter endpoints.

For c(r)=sqrt(1−r²/4) and J the positive quarter-turn put
```
 turn(V,r)=(1−r²/2)V+r c(r)JV,
 chord(r,s)=r c(s)+s c(r),
 right(U,V)=(U+V)/2−c(g) J(V−U)/g,    g=|UV|.
```
The first rotates by 2 arcsin(r/2); the second composes successive
angular chords. A nonvertex double at clockwise successive centers
U,V equals right(U,V), since the two outward normals from U,V
turn clockwise at the junction of the disk boundary.

## Seven: using a guaranteed double

Use mode 0 of [1649](../n19-h9-matching-one-mark-four-actual-reduction-1649/theorem.md)
through its initial twelve lows. Set X=(0,0), E=(D,0),
s=XC, t=XQ, u=p/s, v=p/t. Then
```
 i=(s+u)/(2D), j=(t+v)/(2D), U=(i,−sqrt(1−i²)), V=(j,sqrt(1−j²)),
 C=sU, Q=tV,  a=s/2, b=(t−v)/2, f=t/2,
 A=aU+sqrt(1+p−a²) JU,
 B=bV−sqrt(1−b²) JV,    F=fV−sqrt(1−f²) JV.
```
These follow from EC=EQ=XB=XF=FQ=1 and XA=AC=BQ=D
by projection and the hull order. Use the lows
```
            AE BE AF BF AB CQ EF XC XQ AQ BC FC.
```
As in 1649 take (s,t,u,v)=(yz,z,x,xy) and also its simultaneous
s,t and u,v exchange, so p=xyz, with y,z in [1/128,1] and x
in [0,9/4] since p/min(s,t)≤D+1 by EC=EQ=1.

In every case W=right(A,B) is the 28 double. Add the five lows
from W to the core except A,B. Now extend as follows:
```
 side   center marks       H   K   ε
  0     2738 or 2747       B   A   +
  1     3647               C   Q   −
  2     3638               C   Q   −    after reflection below
```
On side 2 only, after computing the core and W, reflect all
points across XE and relabel A↔B, C↔Q, M↔R. E,F,X keep their
names. This keeps the clockwise **center** order and lengths
AB,CQ; the new R is the old M and its marks are now to B,C.
This step need not preserve the original noncenter labels in
cyclic order. Only low distances to E,F,X,W are used for R,
which hold for the old M as well as the old R.

Now RH=1 and w=RK is low. With q=HK put
```
 v₀=(K−H)/q, f₀=(1+q²−w²)/(2q),
 R=H+f₀ v₀+ε sqrt(1−f₀²) Jv₀.
```
Indeed B,A,R are counterclockwise and C,Q,R clockwise; f₀>0
since w<1. Measure the seven distances from R to the core
and W except H. Only the other of B,C may also be marked:
if that squared interval contains one, omit it by duplicating
w²; otherwise require it low. We need no further double or
center.

## Six: two more centers and two doubles

Use the four-ray core of
[1647](../n19-h9-matching-one-mark-fourteen-spokes-1647/theorem.md).
Set X=(0,0), E=(1,0), s=XC, t=XQ, z=EF, a=AE, b=FB.
The unit directions XA,XE,XF,XB turn clockwise within 60°
since AB is low. Then by EC=FQ=1 and hull order,
```
 AF=chord(a,z), BE=chord(b,z), AB=chord(AF,b),
 A=turn(E,a), F=turn(E,−z), B=turn(E,−BE),
 C=(s²/2,−s c(s)), Q=turn((t²/2,t c(t)),−z),
 p=2as(c(a)c(s)+as/4)=2bt(c(b)c(t)+bt/4).
```
As in 1647 temporarily take a≤b, hence t≤s by strict increase
in each variable. With free parameters x=a/b,b,s,z recover
the other lengths by
```
 a=xb, f=p/(2b)=xs(c(a)c(s)+as/4),
 m=b/2−f, k=sqrt(1−m²),
 c(t)=sqrt((1+c(b)k+bm/2)/2), t=(bk/2−c(b)m)/c(t).
```
Use these assignments directly in mode 0; exchange a,b and
s,t together before placing sites in mode 1. Use the lows
```
          AE FB AF BE AB CQ EF XC XQ AQ BC FC EQ.
```

Style 0 has AM=BR=1 and style 1 has QM=CR=1. Each of these
conditions is preserved by the original reflection i↦1−i,
which exchanges a,b and s,t, and permutes the double words.
Use only mode 0. In style 2 assume AM=QM=1 after that same
reflection if necessary, covering BR=CR=1 too; now both modes
are needed.

In each style take a nonnegative direction chord h≤1:
```
 0  M=A+turn((C−A)/D,h)
 1  M=Q+turn((B−Q)/D,−h)
 2  M=(A+Q)/2+c(AQ) J(Q−A)/AQ,    R=M+turn(D(A−M),h).
```
Here A,C,M are counterclockwise, Q,B,M clockwise, A,Q,M
and M,A,R counterclockwise. The squared distance CM in
style 0, BM in style 1, RA in style 2 is (D−1)²+D h²,
which is low and justifies the chord bound. In styles 0,1,
take H=B,C respectively; g=HM is low. Since RH=1, RM=D,
```
 v=(M−H)/g, f₀=(g−p/g)/2,
 R=H+f₀ v+ε sqrt(1−f₀²) Jv,
```
with ε negative for clockwise B,M,R and positive for
counterclockwise C,M,R.

Append the twelve lows from M,R to the core (omit the two
marks). Try W=right(U,V) for each of RA,BM,MC,QR. Each
successful trial must allow adding the seven lows from W
to all hull letters except U,V. Require at least two such
trials separately. This relaxes the double words in the
table and does not require a simultaneous realization.

## Exact replay

Use integer interval endpoints in units of 2^−34, with signed
128-bit products, C++20 signed shifts, outward reciprocals
on positive divisors and integer-corrected square roots
enclosing the nonnegative part. Checked narrowing below
2^61 in magnitude leaves room for sums. Clip unit directions
and signed projections to [−1,1], nonnegative ones to [0,1].
Use 3p≤1. Clip squared lows to [1/16384,1]. Start with the
least upper endpoint as an upper bound on the first squared
rank. From bound H take the minimum of 4H, one and all upper
endpoints with lower endpoint above H for the next bound:
such an entry necessarily has strictly higher rank. The
seventh bound must cover all listed lower endpoints and
four times it must reach one.

Bisect primary coordinates simultaneously, keeping both closed
halves. Unless otherwise specified free parameters use
[1/128,1]. Extension rejections require exhaustion; a surviving
extension permits deeper primary subdivision.

* Seven: depth 15 in x,y,z with x as above. At depth d≥6
  add W; from d≥7 also try w by binary subdivision through
  d+1, testing R. Use at most 24 of 48 slots.
* Six: depth 12 in x,b,s,z. Require c(t)≥sqrt(3)/2 and t≤s
  before exchange. From d≥5 try h in [0,1] through d+1;
  add R at terminal h intervals in styles 0,1 and test
  doubles at terminal h intervals in every style. Use
  at most 32 of 56 slots.

With assertions enabled:
```sh
python3 -B masks.py > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
All 8,665,953 primary leaves close, excluding the 48 labels
with noncenter steps 1,4,4 only.
