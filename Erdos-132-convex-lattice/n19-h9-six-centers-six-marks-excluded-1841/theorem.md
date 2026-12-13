# Six contact centers on the nonagon force seven hull marks

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
suppose exactly six hull vertices have contacts to nonvertices
at the second-largest length. Then exactly **seven hull pairs**
have that length.

This closes the six-mark case, not the six-center case. In
particular no claim is made that the seven-mark labels are
realizable or that the whole nineteen-point problem is settled.

## The active octagon

Normalize the second length to one. Call a pair of that length
a mark, a shorter distance low. By
[1825](../n19-h9-six-centers-at-least-six-hull-marks-1825/theorem.md)
it remains to exclude exactly six hull marks. Assume that count
and use [1836](../n19-h9-six-centers-six-marks-reduction-1836/theorem.md).
For diameter D, p=D²−1, minimum m and low palette we have
```
   0<m=λ₁<⋯<λ₇<λ₈=1,   λᵢ₊₁≤2λᵢ,
   m≥1/128,        m≥p/(√(3/4+p)+√(3/4)).
```
Eight vertices are diameter endpoints, with four disjoint
diameters and at most one extra diameter. Therefore p<.21;
with no extra diameter p<.172. Indeed in the projective
circle of diameter directions (circumference π), orient
each neighboring pair through the smaller angle and bound
their vector sum by the two opposite cross lengths. Thus
each gap is at least 2 acos(1/D), except at most one that
may need 2 acos((1+1/D)/2). Without an exception this
gives p≤3−2√2. At D≥1.1 the bounds exceed .858 and .60
respectively, by cos(.429)>10/11 and cos(.30)>21/22
(alternating Taylor through degree six). But three times
.858 plus .60 exceeds π, as in
[1528](../n19-h9-eight-centers-fourteen-spokes-lift-and-outer-subcases-1528/theorem.md).

Write the eight in clockwise order as
```
           B   P   K   Y   F   Q   R   A
           0   1   2   3   4   5   6   7 .
```
We may rotate and reflect. Use the 40 projected types of
1836: each retains diameter edges, actual occupied transitions
and unit marks on the eight. A transition UV supplies a site
at unit distance to U,V and low to the other six; it may be
the inactive hull vertex. All these actual sites belong to
the eleven sites outside the octagon, mutually low and at most
one from every endpoint. The cited projection forgets which
site is inactive; none of our tests needs this distinction.

Here is the entire lookup in masks.py. It requires exactly
the listed diameters and marks **on the selected six**; all
other distances among those six are low. Each indicated
transition is occupied and its endpoint pair is low. For
modes 3,4 also require no extra diameter in the octagon.
```
 mode  selected  diameters    marks       transitions  types  raw
  0     BPKFQR   BF PQ KR    BQ PF        BP PK QR      30   339
  1     BPKFQR   BF PQ KR    BQ PF KQ     BP PK          4    51
  2     BPKFQR   BF PQ KR    BQ PF PR     BP PK          3    33
  3     BPYFQA   BF PQ YA    BQ PF BY     BP KY YF       2     3
  4     BPYFQA   BF PQ YA    BQ PF AF     BP KY YF       1     1
```
The script takes the least (mode, reading) satisfying these
conditions over the sixteen readings and prints every
assignment. In particular the KY site in modes 3,4 has
**only Y** as a support among the six selected letters.

## Common frame

Write J for positive quarter-turn,
```
  l(s)=√(1−s²/4),    T(v,s)=(1−s²/2)v+s l(s)Jv .
```
This rotates through signed unit chord s. For a clockwise
transition U,V the actual junction is
```
     j(U,V)=(U+V)/2−J(V−U)l(UV)/UV .
```
Indeed the active-disk boundary in 1836 has short arcs in
endpoint order after intermediate partners are deleted.
Successive outward normals at a transition turn clockwise
through less than π; thus take the right intersection.
Junctions sharing an active arc follow that arc clockwise.
This argument also applies to an inactive-vertex junction.

The common marks BQ,PF and diameters BF,PQ give the
isosceles trapezoid of [1821](../n19-h9-six-centers-two-disjoint-diameters-1821/theorem.md).
Indeed reflection in the perpendicular bisector of BP
exchanges F,Q by their interchanged distances on the
same side. Put a=BP, b=FQ, L=l(a−b); then
```
 B=0, P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
 p=ab, D=√(1+p), X=j(B,P)=(a/2,−l(a)),
 s=(2a−b)/(4(L+l(a))),   X−F=b(−1/2,s).
```
The last identity rationalizes L−l(a). Thus FX=QX<b
since |s|≤1/(2√3). All distance slots below are squared.

## Adjacent chart: modes 0,1,2

Let W=j(P,K), w=XW, r=PK. The clockwise turn at P from X
to W and that of the supports P,K at W give
```
 W=P+T(X−P,−w)=X+w(−c,f),
 c=l(a)l(w)−aw/4,   f=(l(a)w+a l(w))/2,
 H=P−W=(a/2+wc,l(a)−wf),
 K=W+T(H,−r)=P+r d,    d=−rH/2−l(r)JH.
```
Use the twelve primary slots
```
           a b w r FX FW QW BW KX BK KF KQ.
```
In mode 1 check KQ for compatibility with one and duplicate
a in that slot. The expansions used are
```
  FW²,QW² = FX²+w²+bw(±c+2sf)   in that order,
  BW²=1−2aw c,         KX²=1−2rw(l(r)l(w)−rw/4),
  BK²=a²+r²+2ar dₓ,
  KF²=1+r²+r((a−b)dₓ+2L dᵧ),
  KQ²=1+p+r²+r((a+b)dₓ+2L dᵧ).
```
For instance K−W=T(H,−r), while X−W=H−T(H,w)
from the first turn, giving the KX formula by scalar product.

Extend by
```
       R=K+D T(W−K,z),        −1≤z≤1,
```
since RW²=(D−1)²+D z²<1. Add its low distances to
B,F,Q,X,W and also P except in mode 2, where PR is
tested for one instead. At terminal extension boxes in
mode 0, use Z=j(Q,R) and add its six lows to B,P,K,F,X,W.
There is no Z requirement in modes 1 and 2.

## Offset chart: modes 3,4

Exchange roles according to the following table (the C++
local mode index is 0,1 in this namespace).
```
       mode   U  H  T₀  V₀
         3    B  F   Y   A
         4    F  B   A   Y
```
Here UH=T₀V₀=D, UT₀=1. For 0≤u,w≤1 use
```
      T₀=U+T(H−U,u)/D,      V₀=T₀+D T(U−T₀,w).
```
Both turns are positive. At B the ray to Y precedes F in
clockwise order, and at Y the ray to A precedes B. For
mode 4, at F the ray to A precedes B, and at A the ray to Y
precedes F. These compare rays in the interior angles of
the strict octagon. The ranges follow from
```
  T₀H²=(D−1)²+D u²<1,    V₀U²=(D−1)²+D w²<1.
```
Take the primary lows a,b,FX,T₀H,V₀U,V₀H and the distances
from T₀,V₀ to each of P,Q,X. Set z=YF (T₀H in mode 3,
V₀U in mode 4), h=D−1=p/(D+1). Expand d=Y−F as
```
  3:   (B−F)(h+u²/2)/D + J(F−B)u l(u)/D,
  4:   (T₀−F)(D w²/2−h) − J(T₀−F)D w l(w).
```
Then Z=j(Y,F)=F+d/2+Jd l(z)/z. Complete the primary
list with its five lows to B,P,Q,X,A.

Extend by the KY contact W, which precedes Z on the
clockwise Y arc. With v=ZW we have
```
    W=Y+T(Z−Y,v),       FW²=1−2zv(l(z)l(v)−zv/4)
```
by the same chord expansion as BW above. Add v,FW
and the lows from W to B,P,Q,X,A.

## Verification

Use closed outward intervals in units 2⁻³⁴, widened signed
integer products and integer-corrected root seeds. Unit
turn radicands in the displays are nonnegative. Intersect
denominator chord ranges with [1/128,1] and clip the offset
Z and completion coordinates to [−2,2] (they are at most
one from B). Require all low squares in [1/16384,1] and
use also the weak lower bound from p for primary slots.
Add the strict comparison FX<b and all disjoint interval
comparisons. A walk of seven strict edges contradicts the
seven low ranks; on a strict comparison a squared ratio
above 4^k requires a rank gain at least k+1. Repeatedly
propagating these lower bounds on ranks is safe. Each
extension starts from the primary comparisons.

Bisect all four primary variables at every step. In modes
0–2 start a,b,w,r in [1/128,1], depth cap 14. From depth
i≥7 try z in [−1,1] through i+1 halvings. In modes 3,4
start a,b in [1/128,1], u,w in [0,1], depth cap 13.
From i≥8 try v in [1/128,1] through i halvings.
Only if every extension closes may this test reject a
primary box.

At terminal extension boxes use completion with two
anchors: X,W for adjacent, X,Z for offset. There are at
least eight further sites when just two junctions are
measured and at least seven when three are measured,
by taking any ten among the eleven including all measured
junctions. Use the seven-known-rank test of
[1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md):
select disjoint squared low intervals greedily by least
upper endpoint, requiring strict separation. Eight are
impossible. At seven we know intervals for the whole
low palette in order. For anchors S,T at distance d and
each ordered choice of squared low intervals r,t, try
```
   h=(r−t+d²)/(2d),   e=(T−S)/d,
   S+h e ± √(r−h²) Je.
```
Discard negative radicand upper bounds only. Require
compatibility with a low to the third junction if used
and with a low or unit distance to each of the selected
six endpoints. A surviving box holds at most one site
when its squared diagonal is below the first low interval.
Fewer than the required number of such boxes is impossible.
Skip this rejection with fewer than seven selected intervals,
nonpositive first lower bound, d lower bound below 1/256,
or an insufficiently narrow surviving box.

Run with Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 turns.cpp -o turns
(python3 -B masks.py && ./turns) | diff -u replay.txt -
```
The script reads the sibling 1836 replay, checking its
SHA-256; alternatively pass that file as its first argument.
After each input row it prints the selected mode and the
eight labels in BPKYFQRA order. All five modes have zero
unresolved primary leaves.
