# Two opposite center marks are impossible

**Theorem.** In an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 with nine strict hull
vertices, suppose there are six spoke centers and their
induced diameter graph consists of exactly three disjoint
edges. Normalize the second-largest length to one.
If exactly two center pairs have length one, their starts
as directed step-two pairs in the cyclic center order are
not opposite modulo six.

This excludes the last nine opposite-start labels, not
the remaining 685 labels with nonopposite starts. A unit
hull pair is a mark, a unit pair touching a nonvertex is
a spoke, and a center is a hull vertex having a spoke.
Lengths below one are called low.

## Coverage

Use [1673](../n19-h9-matching-one-base-adjacent-1673/theorem.md)
and its inputs. In the 1,085-label all-low junction census
for two center marks, 400 labels had opposite starts. Of
these, [1667](../n19-h9-matching-two-marks-double-base-1667/theorem.md)
excluded 197 with both bases actual, and 1673 excluded 194
with a base and adjacent slot actual. Only nine labels
remain for this theorem. The seven low lengths lie in
[1/128,1), with consecutive ratios through one at most
two. For diameter D put p=D²−1; we use 0<p≤1/3.

Read the strict hull clockwise from 0 to 8. The checker
repeats the incidence scan of 1673, listing each of the
nine labels by normalized actual-slot word, noncenters,
diameters, marks and **nonvertex** doubles. Use the indicated
reflection (i↦1−i modulo nine and reflection of the picture)
when its flag is one. The final three columns are then
diameters, marks and nonvertex doubles after reflection.
The following table lists the resulting assignments, using
digit pairs. A double is given by its two supporting centers.
Chart names are code identifiers. Both seven and eight have
eight diameter endpoints; seven has seven marks, six has
six diameter endpoints, and eight is the case with noncenters
025.
```
 chart   noncenters   diameters   marks               doubles  labels
 seven0     015       0526374858  04061516252736      283478     2
 seven1     015       0526374858  04061516253847      232867     2
 six        015       263748      0405151625273658    3478       2
 six        015       263748      0405151625273658    3467       2
 eight      025       1516263748  04052527384758      183467     1
```
Use these letters:
```
 hull          8 0 1 2 3 4 5 6 7
 seven, six    A E F B M C X Q R
 eight         A E B F M C X Q R
```
The center order is A,B,M,C,Q,R with AC=BQ=MR=D.
For c(r)=sqrt(1−r²/4) and J the positive quarter-turn put
```
 turn(V,r)=(1−r²/2)V+r c(r)JV,
 chord(r,s)=r c(s)+s c(r),
 right(U,V)=(U+V)/2−c(g) J(V−U)/g,    g=|UV|.
```
The first rotates by 2 arcsin(r/2); the second composes
successive angular chords. The last gives the right-hand
intersection of the two unit circles. Every occupied
nonvertex junction for a clockwise center pair U,V has
this sign by the clockwise turn of the outward disk normals.
It is low to all other hull letters and all other nonvertices.

We use the primary coordinate identities of three earlier
calculations, **not** their one-center-mark conclusions or
their occupancy requirements. All high pairs within each
seven-letter core A,B,C,Q,X,E,F are exactly those used
in that core below.

## Seven: two sides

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
As in 1649 use (s,t,u,v)=(yz,z,x,xy) and also its
simultaneous s,t and u,v exchange, so p=xyz, with y,z
in [1/128,1] and x in [0,9/4] by the reverse triangle
inequality at E.

Use the required 28 junction W=right(A,B). On side 0 set
(H,K,ε)=(B,A,1), on side 1 set (H,K,ε)=(C,Q,−1).
We have RH=1 and w=RK low. Put
```
 q=HK, v₀=(K−H)/q, f₀=(1+q²−w²)/(2q),
 R=H+f₀ v₀+ε sqrt(1−f₀²) Jv₀,
 Z=(R+K)/2+ε c(w) J(R−K)/w.
```
Indeed B,A,R are counterclockwise and C,Q,R clockwise;
f₀ is positive since w<1. Z is the occupied RA junction
on side 0 and QR on side 1. Measure the five lows from W
to the core except A,B, then the seven from R to the core
and W except H, and the seven from Z to the core and W
except K. The remaining center M is not used.

## Six: a marked center and one junction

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
As in 1647 temporarily take a≤b, hence t≤s by strict
increase in each variable. With free parameters x=a/b,b,s,z
recover the other lengths by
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

Now QM=BR=1. By clockwise Q,B,M and BM<1,
```
 M=Q+turn((B−Q)/D,−h),     BM²=(D−1)²+D h²
```
with 0≤h≤1. Use the 34 junction W=right(M,C). Since
RM=D set
```
 g=BM,    v=(M−B)/g,    f₀=(g−p/g)/2,
 R=B+f₀ v−sqrt(1−f₀²) Jv.
```
Here B,M,R are clockwise. Append the six lows from M to
the core except Q, the six from W to the core except C
and the seven from R to the core and W except B. The
other nonvertex double is unnecessary.

## Eight: two circle intersections

Use the eight-active core of
[1654](../n19-h9-matching-one-center-mark-excluded-1654/theorem.md)
with BC now definitely low. Set X=(0,0), E=(1,0),
a=AE, t=XQ, s=XC, z=EF. Here
```
 A=turn(E,a), F=turn(E,−z), C=(s²/2,−s c(s)),
 AF=chord(a,z),    p=2as(c(a)c(s)+as/4),
 f=(t−p/t)/2,      V=fF+sqrt(1−f²) JF,
 Q=tV,             B=(t/2)V−sqrt(1+p−t²/4) JV.
```
Indeed XA=XF=EC=1, AC=FQ=XB=BQ=D, and X,F,Q are
counterclockwise while X,Q,B are clockwise. Use the lows
```
          AE AF EF XC XQ CQ BC FC EQ BE BA AQ BF
```
with FC and BF squared as in 1654. Now RF=RC=1 and
F,C,R are clockwise, so R=right(F,C) by **hull order**,
not by assuming F is a center. Use W=right(A,B) at 18.
Add the five lows from R to the core except F,C and
the six from W to the core and R except A,B.

## Exact replay

Use integer interval endpoints in units of 2^−34, with
signed 128-bit products, C++20 signed shifts, outward
reciprocals on positive divisors and integer-corrected
square roots enclosing the nonnegative part. Checked
narrowing below 2^61 in magnitude leaves room for sums.
Clip unit directions and their signed projections to
[−1,1], nonnegative ones to [0,1]. Use 3p≤1. Clip squared
lows to [1/16384,1]. As in 1673, start with the least
upper endpoint as an upper bound on the first squared
rank. From bound H take the minimum of 4H, one and
all upper endpoints with lower endpoint above H for the
next bound. The seventh bound must cover all listed lower
endpoints and four times it must reach one.

Bisect primary coordinates simultaneously, keeping both
closed halves. Unless otherwise specified free parameters
use [1/128,1]. Extension rejections require exhaustion;
a surviving extension permits deeper primary subdivision.

* Seven: depth 15 in x,y,z with x as above. At depth
  d≥6 add W; from d≥7 also try w by binary subdivision
  through d+1, testing R,Z. Use at most 31 of 48 slots.
* Six: depth 12 in x,b,s,z. Require c(t)≥sqrt(3)/2 and
  t≤s before exchange. From d≥5 try h in [0,1] through
  d+1, adding W,R at terminal h intervals. Use at most
  32 of 56 slots.
* Eight: depth 12 in a,t,s,z. From d≥5 test R,W.
  Use at most 24 of 56 slots.

With assertions enabled:
```sh
python3 -B masks.py > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
All 6,998,371 primary leaves close. This finishes opposite
starts only.
