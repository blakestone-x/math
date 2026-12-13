# A strict nonagon needs at least seven contact centers

**Theorem.** In a nineteen-point counterexample to
Erdős–Pach #132 with exactly nine distances and nine strict
hull vertices, at least **seven hull vertices** have a
second-length contact with a nonvertex.

More precisely, normalize the second-largest length to one.
With D the diameter and m the minimum, **seven unit hull
pairs and the weak gap**
```
                      p=D²−1 ≤ m²+√3 m
```
are incompatible, irrespective of the center count. The
strict gap at seven unit hull pairs is not excluded by this
argument. This is not the full nonagon or nineteen-point case.

## Reduction and composition

Call a unit hull pair a mark and any distance below one low.
Under the seven-mark and weak-gap hypotheses,
[1848](../n19-h9-seven-marks-weak-gap-contact-reduction-1848/theorem.md)
leaves 56 necessary projected words. Its 15 pure matching
words are impossible by the application of
[1852](../pure-four-diameter-double-contact-closure-1852/theorem.md):
the eight diameter endpoints carry five internal marks and
the inactive hull vertex supplies a fourth double contact
besides the three nonvertex doubles. Of the 41 nonmatching
words, [1856](../n19-h9-seven-marks-crossed-trapezoids-1856/theorem.md)
excludes 34. We exclude the other seven below.

This proves the center bound: by
[1845](../n19-h9-five-centers-excluded-1845/theorem.md)
at least six centers are needed, while exactly six would force
**both** seven marks and the weak gap by
[1847](../n19-h9-six-centers-seven-marks-strict-and-unsupported-excluded-1847/theorem.md).
No implication from the six-center hypotheses to the mark
count for larger center sets is required.

## The last seven words

Use the numbering of 1856, from one within the nonmatching
words. Select six diameter endpoints B,P,K,F,Q,R in clockwise
order after reflection if necessary. They induce **exactly**
the diameters BF,PQ,KR. Use the following exact list of marks
among the six; other pairs of endpoints within the six are low.
A junction listed at a pair means membership in the actual
support list V of 1848.
```
  mode      marks           junctions     p cap     words
   0        BK BQ PF          BP KF         .21      17 22
   1        BK BQ PF KQ       BP KF         .28       3 12
   2        BK BQ FR          BP FQ         .21       9 10 11
```

The script checks the angle hypotheses of 1856 directly on
the projected diameter graphs. For .21, four disjoint
diameters on eight vertices induce at most one extra diameter.
For .28 either this holds or there are five diameter edges
including three disjoint ones, and each disjoint pair induces
no extra edge on its ends. The angle proof there uses no
occupancy information.

The two named junctions are distinct sites low to each
other and unit to exactly their named supports among the
six. At least eight more sites are low to both and at
distance at most one from all six, by the ten-site
condition of 1848. In particular one measured junction may
be the inactive hull vertex; no unrecorded center or spoke
is inferred. Clockwise transitions use the right unit
intersection by the turn of the outward disk normals:
```
  l(x)=√(1−x²/4),      T(v,x)=(1−x²/2)v+x l(x)Jv,
  j(U,V)=(U+V)/2−J(V−U)l(UV)/UV ,
```
where J is positive quarter-turn. T is rotation with signed
unit chord x. All ray comparisons below take place within
strict inward angles, of width less than π.

## Modes 0,1: a wing and an equilateral constraint

The interchanged distances of F,Q to B,P and their common
side of BP make them reflections across its perpendicular
bisector. For a=BP, b=FQ put
```
  p=ab,       L=l(a−b),      h=D−1=p/(D+1),
  B=0,    P=(a,0),    F=((a+b)/2,−L),    Q=((a−b)/2,−L),
  X=j(B,P)=(a/2,−l(a)).
```
Here p=ab follows by subtracting PF² from BF². Use
FX²=QX²=b²(1/4+s²), s=(2a−b)/(4(L+l(a))), by rationalizing
L−l(a).

In mode 0 the ray BK precedes BF clockwise, so
```
   K=T(F,u)/D,       c²=KF²=h²+D u²,    0≤u≤1,
```
using BK=1 and KF low. In mode 1 the triangle BQK is
equilateral and K lies left of BQ, so instead use
```
   K=Q/2+l(1)JQ,     c=KF .
```
Set W=j(K,F). Use the squared low slots
```
   a b c FX PK XK WB WP WQ WX
```
and also KQ in mode 0. In mode 1 check KQ for compatibility
with one.

At K the ray KR precedes KB clockwise. Since KB=1, KR=D
and RB is low, use
```
      R=K+D T(−K,z),    RB²=h²+D z²,     0≤z≤1.
```
Append the squared lows RB,RP,RX,RW,RF,RQ. No optional
high distance is listed as low.

## Mode 2: a different full pair and two turns

Use the same reflection argument now on KFRB. With a=KF,
b=RB write
```
   p=ab,      L=l(a−b),       h=D−1=p/(D+1),
   K=0,   F=(a,0),    R=((a+b)/2,−L),    B=((a−b)/2,−L).
```
At B the ray BQ follows BF clockwise. At Q the ray QP
follows QB clockwise. Using BQ=1 and BF=QP=D, let
```
   e=(B−F)/D,   f=B−Q=T(e,−u),   P=Q+D T(f,−z).
```
Thus the displacements are
```
   Δ=Q−F=(h+u²/2)e+u l(u)Je,
   ε=P−B=(h−D z²/2)f−D z l(z)Jf,
   c²=FQ²=h²+D u²,     r²=BP²=h²+D z² .
```
Both c,r are low, hence 0≤u,z≤1 suffice. P lies left
of BK and Q left of FR, so J(K−B)·ε and J(R−F)·Δ are
positive. Use X=j(B,P), Y=j(F,Q).

The low squares consist of a²,b²,c²,r², the following five,
and the squares of XK,XF,XQ,XR,YB,YK,YP,YR,XY:
```
       PK²=1+2B·ε+r²,      PF²=1+p+2(B−F)·ε+r²,
       PR²=b²−2b εₓ+r²,     QK²=a²+2a Δₓ+c²,
       QR²=1−2(R−F)·Δ+c² .
```
In particular PF is **not** a unit pair in this mode.

## Exact search and reproduction

Apply the same outward interval and low-palette checks as
1856. Arithmetic uses units 2⁻³⁴ with widened products and
integer-corrected root estimates. Intersect c and, where
used, r with [1/128,1]. Measured junction coordinates may
be clipped to [−2,2] since the origin is one of the six
endpoints. Low squares are in
```
       [ max(1/16384,(√(3/4+p)−√(3/4))²), 1 ] .
```
The seven low ranks have successive ratios through one at
most two by 1848. Disjoint intervals give strict comparisons,
with a squared ratio above 4^k requiring at least k+1 rank
steps. Seven strict steps are impossible.

The completion test of 1845 uses anchors X and W or Y,
with P as third anchor when six low ranks are known.
Each of eight unmeasured sites needs low distances to
both junctions and low or unit distances to all six
endpoints. Thus with seven separated measured ranks both
circle signs are tried for all pairs of known radii. With
six separated ranks allow a missing rank and use also the
perpendicular-bisector cases of 1845. Three distinct anchors
admit at most one all-missing equidistant point even here:
the circumcenter if noncollinear, none otherwise. In
particular no unit distance from P to W or Y is required.
Each merge in this test requires combined squared diagonal
below 1/16384.

Start a,b in [1/128,1] and angular variables in [0,1].
Bisect all primary parameters simultaneously. Modes 0,1
use a,b,u through depth 14 or a,b through depth 15
respectively. From primary depth i≥7 try z through i+2
halvings, starting each trial with the primary comparisons;
use completion at terminal z intervals, six-known from
i=10. One open extension allows primary subdivision. In
mode 2 use a,b,u,z through depth 14, with completion from
depth 8 and six-known from depth 9. All three primary
open counts are zero.

Use Python 3 and GCC C++20 with assertions and the sibling
1848 and 1856 receipts (or supply their paths, in that order,
as arguments to masks.py):
```sh
g++ -O3 -std=c++20 turns.cpp -o turns
(python3 -B masks.py && ./turns) | diff -u replay.txt -
```
The script checks both input SHA-256 values, takes exactly
the seven open indices from 1856 and prints each with its
first eligible mode and least BPKFQR reading from 1848.
