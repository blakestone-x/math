# A six-center induced diameter matching cannot have exactly two center marks

**Theorem.** In a nineteen-point counterexample to Erdős–Pach #132
with exactly nine distances, nine strict hull vertices and exactly
six centers, suppose the diameter graph induced on the centers
consists of exactly three disjoint edges. Then the number of
center pairs at the second-largest distance cannot be two.
A center means a hull vertex at the second-largest distance from
at least one nonvertex.

This closes the two-center-mark branch only. The new step
excludes all seven labels of
[1696](../n19-h9-matching-1345-excluded-1696/theorem.md).

## The seven rows

Assume exactly two center marks. Use the reductions
[1675](../n19-h9-matching-opposite-two-marks-excluded-1675/theorem.md),
[1678](../n19-h9-matching-single-leg-rank-1678/theorem.md),
[1684](../n19-h9-matching-gaps-144-1684/theorem.md),
[1689](../n19-h9-matching-two-marks-eight-endpoints-1689/theorem.md)
and 1696. As in 1696, normalize the diameter to one, denote the
second-largest length by d, set p=1−d² and call distances strictly
below d low. A mark is a hull pair of length d. We have
0<p≤1/4; the seven low lengths are at least d/128 and greater
than p/2, with successive ratios through d at most two.

Take the seven lines after "remaining 025" in the
[1696 replay](../n19-h9-matching-1345-excluded-1696/replay.txt).
Digits label hull vertices in cyclic order; noncenters are 0,2,5.
There are four occupied slots, each a junction of two center
disks of radius d occupied by a nonvertex. Each occupant is at
distance d from its two specified centers and low to every
other hull vertex and the other occupants by the preceding
reductions. Here are the exact substitutions and the subset
of slots we use. The sign specifies whether increasing digits
run counterclockwise (+) or clockwise (−) after reflection if
necessary. A dash omits a site.
```
 line   chart   BFRPQUA  sign   slots       W  T
   1      0     6124073    +    BU PB       -  -
   2      1     6114072    +    BU PB       3  5
   3      0     6014872    +    BU PB       -  -
   4      4     1652784    −    BU QF UQ    -  0
   5      2     1652784    −    BU QF UQ    -  -
   6      2     6125873    +    BU QF UQ    -  -
   7      3     6115872    +    BU QF UQ    3  0
```
The core order is B,U,Q,F,R,A,P counterclockwise; F=R is a
**single vertex** in charts 1 and 3. In each row:

* BF, BR, PQ, UA are diameters; BQ, BA, RU are marks.
* In charts 0–3, FP is a mark. In chart 4 instead, FP is a
  diameter and PR is a mark.
* Other core pairs are low, with the same vertex counted only
  once. In particular in charts 1 and 3, PR is FP, FU is RU,
  and neither is low.

The two extra hull letters are used only where specified:

* W=3 is a center with UW=1 and U,A,W counterclockwise.
* T is an inactive hull noncenter. In charts 1,3,4 respectively
  its d contacts are QF, PB, RA (meaning the two letters in
  each pair); the indicated pair followed by T is counterclockwise.
* All other distances from these letters to previously used
  sites including each other are low. In particular W and T
  support none of the occupied slots used on their lines.

These are checked directly by `ledger.py`, including the
induced high pairs on **all used hull sites**, the cyclic
orders and the required consecutive-center slots.

## The two trapezoids

Let J denote positive quarter-turn and c(r)=√(1−r²/4).
Write u=FR, taking u=0 when F=R. Fix
```
 B=(0,0),   F=(1,0),    R=(1−u²/2,u c(u)).
```
The sign follows from B,F,R counterclockwise when distinct.
Put v=BP, w=BU, t=p/v and s=p/w. In charts 0–3 take
```
 j=(v+t)/2,          e=(j,√(1−j²)),
 P=v e,              Q=F−t e,
 g=(w+s)/2,          f=g R−√(1−g²) JR,
 U=w f,              A=R−s f.
```
Indeed from BF=PQ=1 and FP=BQ=d, the projections of F and Q
along BP are (v+t)/2 and (v−t)/2. Their perpendicular components
are equal: the difference of the squared projections
is j²−((v−t)/2)²=p, and both F and Q are on the
right of BP. Hence Q=F−t e and t=FQ. Likewise R,A are on the
left of BU, yielding the opposite sign and s=RA. These arguments
apply unchanged if F=R, with just two trapezoids sharing a
diagonal.

In chart 4 retain the formulas for R,f,U,A, but use FP=1,
PR=d to obtain
```
 e=(v/2,c(v)),       P=v e,
 t=2u(c(v)c(u)−vu/4),       p=v t,
 b=(v−t)/2,          Q=b e−√(d²−b²) Je.
```
Indeed BF=FP=1 and P lies left of BF. Expanding 1−PR² gives
the formula for p. Finally BQ=d and PQ=1 give the projection
b on BP, with Q on the right. Here **t need not equal FQ**.

## Extensions

For any ordered pair GH used below set
```
 Z(G,H)=(G+H)/2+J(H−G) √(d²−r/4)/√r,      r=GH².
```
This is the intersection at distance d left of GH. For a
slot GH the left choice is forced by the counterclockwise
turn of its two outward normals, as in 1696. Use Z(B,U) on
every row, then Z(P,B) in charts 0,1 or Z(Q,F), Z(U,Q)
in charts 2–4. The same sign gives the extra hull vertex
T=Z(Q,F), Z(P,B) or Z(R,A) as indicated by the ledger, by
hull order rather than a slot argument. Explicitly, with
h(a)=√(d²−a²/4), the simplifications are
```
 Z(B,U)=(w/2)f+h(w)Jf,     Z(P,B)=(v/2)e−h(v)Je,
 Z(R,A)=R−(s/2)f−h(s)Jf,   Z(Q,F)=F−(t/2)e+h(t)Je  (charts 0–3).
```
Use the general formula for Z(U,Q) and for Z(Q,F) in chart 4.

Where W is used, add one free low length r=AW:
```
 W=U+(1−r²/2)(A−U)+r c(r) J(A−U).
```
This follows from UA=UW=1 and the positive orientation.

## Exact replay

For charts 0–3 use independent x,y,z in [1/256,1], set
(v,w,t,s)=(yz,z,x,xy), and also run the exchange v↔w and t↔s.
This covers both orders because vt=ws=p, all four are low,
and the ratio of the smaller of v,w to the larger is at least
1/256. The fourth variable in this same interval is u in
charts 0,2 or AW in charts 1,3. In chart 4 use only v,w,u
in this interval. Bisect all free variables simultaneously
in closed halves to depth 10.

Use these squared low distances on the core:
```
 BP BU FQ RA PU PA QU QA
```
For F≠R append FR FU FA RQ and, except in chart 4, RP.
On appending each slot occupant, then W and T as applicable,
include all squared distances back except to the two defining
sites for a slot or T, or to U alone for W. At most 11 sites
and 39 squared lows use arrays of sizes 11 and 48.

The outward interval arithmetic and seven-rank test are as
in 1696. Endpoints are in units of 2^−34; signed 128-bit
products, outward reciprocal bounds, C++20 signed shifts,
checked narrowing below 2^61 in magnitude and integer-corrected
square roots of the nonnegative part are used. Clip squared
lows from below by 1/65536, d²/16384 and p²/4, and from above
by d², using outward endpoints. Reject empty intersections.
Use the least listed upper endpoint as a first squared rank
bound. From bound H take the minimum of 4H, the upper endpoint
of d², and every upper endpoint whose lower endpoint exceeds H.
This bounds the next squared rank. The seventh bound must
reach all listed lower endpoints, and four times it must reach
the lower endpoint of d².

With assertions enabled:
```
python3 -B ledger.py ../n19-h9-matching-1345-excluded-1696/replay.txt > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
The optional ledger argument checks the seven input lines
directly against 1696. All 5,361,495 leaves close. Thus no
two-center-mark label remains under the theorem's hypotheses.
