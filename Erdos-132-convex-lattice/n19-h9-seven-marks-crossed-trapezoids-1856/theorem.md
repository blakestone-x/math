# Two full trapezoids on one diameter remove 34 of 41 nonmatching words

**Theorem.** Retain the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices and exactly seven unit hull pairs, where the
second-largest length is one. Write D for the diameter and
m for the minimum and assume the weak gap p=D²−1≤m²+√3 m.
If the **entire** diameter graph is not a four-edge matching,
the 41 nonmatching projected words of
[1848](../n19-h9-seven-marks-weak-gap-contact-reduction-1848/theorem.md)
reduce to **seven**: 3,9,10,11,12,17,22, numbered starting
at one after the fifteen matching words in its replay.

These seven necessary words are not asserted realizable.
The pure matching words and the strict gap are separate.

## Inputs and angle budgets

On the cyclic list of diameter endpoints use the exact
diameters G, marks M (unit pairs on this list) and pairs V
from 1848. Each pair in V has its own actual unit junction
low (below one) to the other endpoints. Ten mutually low
sites within one of every endpoint can be taken to include
all measured junctions: the ten nonvertices or, if needed,
the doubly marked inactive hull vertex in place of an
unmeasured nonvertex. No center status forgotten by the
projection is inferred. Use
```
   m=λ₁<⋯<λ₇<λ₈=1,   λᵢ₊₁≤2λᵢ,   m≥1/128,
   m≥w=√(3/4+p)−√(3/4)
```
as in 1848. All arithmetic below uses these hypotheses only
in their indicated direction.

The checker verifies **p<.28** applies to every word by this
dichotomy:

* Four disjoint diameters on eight letters inducing at most
  one extra diameter give p<.21, as in
  [1841](../n19-h9-six-centers-six-marks-excluded-1841/theorem.md).
  Indeed orient each neighboring pair of diameter lines
  through its smaller angle and bound the norm of the sum
  by the two cross distances. This gives projective gaps
  at least δ=2 acos(1/D), except at most one gap which
  may need 2 acos((1+1/D)/2). For D≥1.1 the bounds exceed
  .858 and .60 respectively; 3·.858+.60>π.
* Otherwise the checker exhibits three disjoint diameters
  and verifies five edges total, every disjoint pair inducing
  just two diameters on its four ends. In particular 3δ≤π,
  D≤2/√3. The components on the active vertices are stars:
  a path of three edges would have disjoint first and last
  edges inducing more than two, and a triangle cannot coexist
  with a disjoint edge by crossing. The maximum matching
  therefore has one edge per component, hence there are
  exactly three components. Among the five cyclic projective
  gaps at least three are between components, so at least δ.
  All other gaps are at least m/D: two edges in the same
  star have actual angle at most π/3, equal to their smaller
  line angle, and their leaf chord is at least m.
  If p≥.28, then δ>.97 and m≥w>.148, so every remaining
  gap exceeds .127, contradicting 3·.97+2·.127>π.

For the two modes using a tighter **p<1/6** the checker
requires nine active vertices, five diameter edges and the
four-edge matching of the first case. The unmatched vertex
is incident to the extra edge. This gives three single edges
and a two-edge path, so at least four of the five gaps are
at least δ. If p≥1/6, then δ>.77 and m≥w>.09; as D<1.1,
the remaining gap exceeds .08, contradicting 4·.77+.08>π.
All cosine comparisons in these bounds follow from the
alternating series through degree six at the indicated
half-angles.

## The five readings

In each mode find B,P,K,F,Q,R clockwise after reflection
if needed. Require **exactly**
```
           diameters  BF PQ KR     marks  BK BQ PF FR
```
among the six, and BP in V with junction X. The rest of
the input is as follows:
```
   mode  p bound   additional input                      words
     0     .28     KF in V                                 24
     1     1/6     R joined in V to an outside letter        4
     2     1/6     Q joined in V to an outside letter        2
     3     .21     A between Q,R; AP=D; AR in V              2
     4     .21     A between P,K; AQ=D; AK in V              2
```
Modes 3,4 require the four-edge matching angle test with
at most one extra. Their seventh letter A has no other
diameters to the six. Its only allowed mark to the six is
AK in mode 3 or AR in mode 4. In modes 1,2 the outside
letter is used only to supply the actual site with the
stated **single** support within the six. No unmeasured
center or guessed contact is used.

## Coordinates

Write J for positive quarter-turn and
```
    l(x)=√(1−x²/4),      T(v,x)=(1−x²/2)v+x l(x)Jv.
```
The latter rotates by signed unit chord x. Let
a=BP, b=FQ, c=KF, d=RB. Both BPFQ and KFRB have
diameter diagonals and unit equal legs. In each, reflection
in the perpendicular bisector of the first base exchanges
the opposite vertices by interchanged distances on the same
side. Thus
```
    p=ab=cd,    B=0,  P=(a,0),
    F=((a+b)/2,−l(a−b)),   Q=((a−b)/2,−l(a−b)).
```
With v the unit direction from K to F, F·v=(c+d)/2 by BK=1.
Since K lies to the left of BF, v points to its right:
```
    v=((c+d)F/2−l(c−d)JF)/(1+p),    K=F−c v,   R=d v .
```
Put u=(2a−b)/(4(l(a−b)+l(a))) and define u′ similarly
with c,d instead. A clockwise junction is the right unit
intersection by the oriented normal turn in 1848. Hence
```
   X=(a/2,−l(a)),     X−F=b(−1/2,u),
   FX²=QX²=b²(1/4+u²),
   PK²=1−p+2ac vₓ,    KQ²=b²+c²−2bc vₓ,
   QR²=1−p+2bd vₓ,    PR²=a²+d²−2ad vₓ,
   XK²=FX²+c²+bc(−vₓ+2u vᵧ),   XR²=1+d²−d(a vₓ−2l(a)vᵧ).
```
These follow by rationalizing l(a−b)−l(a) and expanding
dot products. Use a,b,c,d and these lows (once for FX,QX),
all squared.

**Mode 0.** With W the KF junction, add
```
   W=F−(c/2)v−l(c)Jv,     WB²=WR²=d²(1/4+u′²)
```
by the second reflection, and the lows WP,WQ,WX.

**Modes 1,2.** Let E be R or Q respectively, and O its
diameter mate. For the extra actual junction Y use
```
      Y=E+T((O−E)/D,z),        OY²=(D−1)²+D z² .
```
Since OY is low, −1≤z≤1 suffices. Append the lows from Y
to X and to all six letters other than E.

**Modes 3,4.** Use (E,G₀,C,O)=(P,Q,R,K) or (Q,P,K,R),
respectively, so EA=EG₀=D and AC has junction Y. At E
the ray to A follows that to G₀ clockwise inside the strict
inward angle. With G₀A=Dz low, 0≤z≤1, put
```
    A=E+T(G₀−E,−z),   y=AC,
    Y=(A+C)/2−l(y)J(C−A)/y .
```
Add G₀A,y,AB,AF,AX and YB,YP,YF,YQ,YX,YO as lows.
AO must be at most one and is appended as low only when
its squared interval lies strictly below one. Each z trial
starts from the primary slots, so no optional slot is
inherited by a child.

## Exact verification

Use the outward arithmetic, comparison and completion tests of
[1845](../n19-h9-five-centers-excluded-1845/theorem.md).
In particular, intervals are closed in units 2⁻³⁴, with
widened integer products and integer-corrected square roots.
Intersect d and y with [1/128,1]; Y in modes 3,4 may be
clipped to [−2,2] in each coordinate since BY<1. Require
low squares between max(1/16384,w²) and 1. Disjoint
intervals give strict comparisons; a squared gain above
4^r forces at least r+1 steps. Seven strict steps are
impossible.

For completion the anchors are X and W or Y, plus P in
the six-known-rank test. The remaining eight sites must
be low to the first two and within one of all six or seven
letters. These are precisely the hypotheses used in 1845:
greedily select separated low intervals by least upper end,
try both circle intersections for all known-rank choices
with seven, and with six allow a missing rank using also
perpendicular bisectors and one possible circumcenter.
The extra letter A when used is included in the endpoint
checks. All merges use the squared separation 1/16384.
No count of the remaining contacts is needed.

Bisect a,b,c in [1/128,1] simultaneously through depth 17.
In mode 0 try completion from depth 8. Otherwise, from
depth i≥7 bisect z through i+1 levels, testing completion
on terminal z boxes (six-known only from i=10 onward).
One unresolved extension prevents rejection by this step.
All five primary open counts vanish.

Use Python 3 and GCC C++20, assertions enabled, with the
sibling 1848 receipt (or pass its path to masks.py):
```sh
g++ -O3 -std=c++20 turns.cpp -o turns
(python3 -B masks.py && ./turns) | diff -u replay.txt -
```
The input SHA-256 is checked. Each line gives word index,
first eligible mode and least witness reading BPKFQR with
the additional letter appended when used, or open for the
seven untouched words. The counts follow in mode order,
then the untouched count and five interval receipts.
