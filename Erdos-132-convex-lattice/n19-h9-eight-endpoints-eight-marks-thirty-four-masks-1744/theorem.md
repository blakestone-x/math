# Eight diameter endpoints and eight marks: one full and one partial link

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting for Erdős–Pach #132 with nine
strict hull vertices, eight diameter endpoints and eight
marks, only the 34 masks tagged −1 in the replay below
remain candidates from the 61 in
[1739](../n19-h9-eight-endpoints-eight-marks-sixty-one-masks-1739/theorem.md).
None is asserted realizable.

## Octagon census

Normalize the second length to one, calling a unit hull
pair a mark. D is the diameter; p=D²−1. The scan
regenerates the `other` masks of 1739, preserving the
same order. For each such mask try every clockwise
labeling of its eight active vertices, allowing reflection,
writing
```
  index     0  1  2  3  4  5  6  7
  letter    B  P  K  Y  F  Q  R  A .
```
Use exactly the following high active pairs: diameters
BF,PQ,KR,YA, marks BQ,PF, and the following keys on
six more pairs, where d is a diameter, 1 is a mark and
a dash is low (strictly below one):
```
              KQ PR KA FA BY YR
 mode 0        1  1  1  1  d  d
 mode 1        1  d  1  1  d  1
 mode 2        1  1  1  d  -  1
 mode 3        1  1  1  1  -  d
 mode 4        1  1  1  d  1  -
 mode 5        1  d  1  1  -  1
```
The remaining hull vertex T has exactly two marks,
to i,i+1 modulo eight, and lies in the opposite
gap i+4,i+5, as checked on each match. Take the
lexicographically least (mode,i,word), with word
the original indices in chart order followed by T.
The ledger prints mode, original diameter and mark
lists in digit pairs, word and i. Mode counts are
2,3,4,6,6,6 and the possible i in each mode are
encoded by sums of 2^i equal to 3,21,51,187,119,221.

## Real contacts from the full disk intersection

All six modes have the four matched diameters with
at most two connectors, hence D<2/sqrt(3) and p<1/3
by the four-direction argument of 1739. As in
[1737](../n19-h9-eight-endpoints-eight-marks-at-most-six-diameter-pairs-1737/theorem.md)
there are at least two nonvertices with two active
unit contacts, and the seven low lengths start at
or above 1/128, with ratios at most two through one.
Use the insertion argument of 1737 with D(D−1)<1.
In mode 0, Y has partners R,A,B with A intermediate;
the disk at A is redundant and no contact uses A.
Delete A from the transition list only.
All other modes have degrees at most two, so the
entire octagon is used. Every remaining disk has
a positive arc even if no nonvertex actually touches
it.

Thus T and the two nonvertex doubles must be three
distinct right-hand unit intersections of successive
pairs on the transition list. All three contacts are
mutually low, each low to all six nonsupport letters
including any deleted one. T is strictly left of
the directed opposite side i+4,i+5 of the original
octagon, by strict convex order. In mode 0, i is
0 or 1; deleting A does not affect these two
possible supporting sides.

## Three parameters

Set a=BP,b=FQ,g=PK, all in [1/128,1]. By the full
trapezoid calculation of 1739, p=ab. Put h=p/g,
l(t)=sqrt(1−t²/4), and let J be positive quarter-turn.
The chart uses
```
 B=(0,0), P=(a,0), F=((a+b)/2,−l(a−b)), Q=((a−b)/2,−l(a−b)),
 v=((Q−P)(g+h)/2 + J(Q−P) l(g−h))/(1+p),
 K=P+g v.
```
Indeed KQ=1 fixes the dot product of unit v with Q−P
at (g+h)/2, and K lies left of PQ. The perpendicular
component uses D²−(g+h)²/4=l(g−h)². If PR=1, the
second trapezoid gives R=Q−h v and h=QR≤1.
If PR=D the second link is only partial: R is the
right intersection at radius D on PK, so instead
```
 R=P+(g/2)v−sqrt(1+p−g²/4) Jv.
```
Now h is not a prescribed site distance, but h≤2D<3
from the dot product.

Take squared lows on BP,FQ,PK,QR,BK,FR,BR,KF.
In both versions use
```
 BK²=a²+g²+2ag v_x,         KF²=1−p−2bg v_x .
```
The second identity uses KQ=1, irrespective of PR.
When PR=1 use also QR²=h², FR²=b²+h²+2bh v_x,
BR²=1−p−2ah v_x. Otherwise evaluate these three
directly.

For a directed baseline U,W of length f with unit
direction e and desired squared distances m,n to
the new letter, the two placements are
```
  U+t e ± sqrt(m−t²) Je,      t=f/2+(m−n)/(2f).
```
A is right of KF with KA=1 and FA as in the key.
The distances from A to B,P,Q,R are low.
If YR is high, place Y right of RA with YA=D
and the prescribed YR. Test BY as a diameter in
modes 0,1 and low in modes 2,3,5. If YR is low
(mode 4), Y is **left** of BA, BY=1 and YA=D;
test YR as low. In every mode YP,YK,YF,YQ are
low. All signs follow from the clockwise octagon.

At depth four and deeper, test the transitions,
using the minus intersection sign with m=n=1.
For at least one permitted i require the sign of T
against the opposite side, and at least two other
transitions each separately consistent with T.
The check can ignore the pair between the last two.

## Replay

Use
```
g++ -O3 -std=c++20 wing.cpp -o wing
(python3 -B scan.py && ./wing) | diff -u replay.txt -
```
with assertions enabled. Bisect the three parameters
jointly through depth 24 by closed halves. Dyadic
endpoints have scale 2^34, products are widened
and shifts and reciprocals rounded outward; integer
square comparisons correct the root guesses.
Normalized directions have components in [−1,1],
and A,Y have components in [−2,2] by diameter.
Negative upper bounds on squared heights of the
new letters exclude a box. Squared lows are clipped
to [1/16384,1]. Use the seven-rank upper-bound test
of 1739: begin at the smallest available upper endpoint
and iterate six times taking the minimum of one,
four times the previous bound and all upper endpoints
of intervals starting above that bound. All lower
endpoints must be reached and four times the final
bound must reach one. No terminal boxes remain open.
