# Seven marks and one isolate: every external partner misses a flank

Consider a nineteen-point counterexample to Erdős–Pach #132
with exactly nine distances, nine strict hull vertices and
exactly seven hull pairs at the second-largest length. Suppose
there are six centers (hull vertices having a contact with a
nonvertex at that length) and their induced diameter graph
is one of these in the indicated clockwise order:
```
 Type    Centers    Induced diameter edges
 I       BPEFQA          BE BF PQ
 II      BPEFAQ          BE BF PQ
```
Normalize the diameter to one. Call the second length d,
shorter lengths low, and hull pairs at d marks.

**Theorem.** Let A be the isolated center. For **every**
diameter partner W of A, at least one of the two distances
from W to the centers immediately preceding and following A
in the **center** order is low.

**Corollary with [1777](../n19-h9-e7-one-isolate-at-most-two-center-marks-1777/theorem.md).**
Exactly two center marks are necessary. This leaves 20 Type I
and 71 Type II selections from the respective 217 and 648 in
1777. These are necessary labels, not realizations.

## Hypotheses for the local test

The proof of the theorem does not require the center mark
bound of 1777. Use the ledgers of
[1743](../n19-h9-one-isolate-skew-marked-leg-excluded-1743/theorem.md)
and [1750](../n19-h9-one-isolate-reversed-skew-leg-excluded-1750/theorem.md),
excluding simultaneous bases by
[1760](../n19-h9-type-i-two-base-occupations-1760/theorem.md)
and [1768](../n19-h9-type-ii-two-base-occupations-1768/theorem.md).
In particular d>5/6 and the seven low lengths followed by d
have consecutive ratios at most two. At least three of
slots 0,3,4,5 in I or 1,3,4,5 in II must be occupied by
nonvertices, numbering by the first center starting at 0.
Not both 0 and 3 in I or 1 and 5 in II can be occupied.
Thus **both** junctions incident to A are occupied in either
type. These two are the only nonvertices used.

Use the original labels in I. For II rotate the labeling:
```
 Chart letters          B P E F Q A
 Original letters II    Q B P E F A
```
The selected hull word, omitting F for a moment, is B,P,W,E,Q,A
clockwise: W is a hull noncenter and its position follows from
crossing the two diameters BE,PQ. Suppose WB and WQ are both
at least d. They cannot both be diameters since A would be
intermediate in a diameter fan. If PA is low and EA marked,
reflect and simultaneously exchange B,Q and P,E. This preserves
the selected clockwise word and the stated hypothesis.

The ledger checks the following data for **every** such W,
not just the partner recorded in the label counts:
```
 WA PQ BE            diameter
 QA AB WP BP WE QE   low
 PA PE EA BQ         at most d
 mode                 0     1     2
 (WQ,WB)            (d,d) (1,d) (d,1)
```
Set marked=1 when PA=d and marked=0 otherwise.
For F use one of these variants, the last two after reflection:
```
 variant   type    clockwise word   O N L T    sign
    0       I          BPWEFQA       B E Q P     −
    1       II         BPWEFQA       P Q E B     +
    2       I          BFPWEQA       Q P B E     +
    3       II         BFPWEQA       E B P Q     −
```
Here OF=ON=1, NF,LF,AF are low and TF≤d. Other hull
vertices can intervene. We do not test WF. The junctions
U on QA and Z on AB are distinct and low to each other,
to W and to all their nonsupport centers, by the disk
facts of 1743 and 1750.

## A diameter and two flanks

Write p=1−d², W=(0,0), A=(1,0), R for a positive
quarter-turn, and set
```
 u=QA,       y=p/u,       b=AB,
 x=0 if WQ=1, else y;     z=0 if WB=1, else p/b,
 h=(u+x)/2,   k=(b+z)/2,    L₁=√(1−h²),    L₂=√(1−k²),
 D=(h,−L₁),   G=(k,L₂),     Q=A−uD,        B=A−bG.
```
These expressions follow by squaring WQ and WB, with Q
above WA and B below. In every case y<2: indeed
```
 2(A−Q)·(P−W)=AW²+QP²−AP²−QW² ≥ p
```
and WP<1. With i=√(d²−u²/4), j=√(d²−b²/4),
the two right-hand d-intersections are
```
 U=D x/2+R(D)(L₁−i),       Z=G z/2−R(G)(L₂−j).
```
For instance A=hD+L₁R(D); subtract uD/2 and iR(D).
Compute L₁−i by dividing p−ux/2−x²/4 by L₁+i;
the other difference is analogous.

If PA=d the position of P is forced. The component of P−A
along −D is (u−y)/2 by PQ=1, and P lies to the left of AQ.
When WQ=d this gives P=yD. When WQ=1 it gives
```
 j₀=(u−y)/2,    P=D y/2+R(D)(p/2+y²/4)/(L₁+√(d²−j₀²)).
```
The fraction is L₁−√(d²−j₀²).

When PA is low instead, let t be the unit-circle chord of the
counterclockwise turn from QW to QP. Writing c(t)=√(1−t²/4)
and d₁=WQ, take
```
 P=Q(d₁−1+t²/2)/d₁−R(Q)t c(t)/d₁,
 WP²=(1−d₁)²+d₁t².
```
For either choice of P, take r the chord of the clockwise turn
from BW to BE, and d₂=WB:
```
 E=B(d₂−1+r²/2)/d₂+R(B)r c(r)/d₂,
 WE²=(1−d₂)²+d₂r².
```
These chords are below one since WP and WE are low, and
d₁,d₂≥d. Check P below WA and E above. At the final
extension, using s=NF as the low unit-circle chord at O,
```
 F=N+(O−N)s²/2 ± R(N−O)s c(s).
```
In the table the sign is positive for the counterclockwise
turn from ON to OF, negative for the clockwise turn, by
strict convexity and the indicated cyclic word. All four
variants are tried.

## Exact certificate

Use the seven-rank test of 1743 throughout. Squared lows are
clipped outward to [d²/16384,d²], also using the weaker floor
1/65536. The smallest upper end bounds the first rank from
above. Six times take the minimum of the upper end of d²,
four times the preceding bound, and the upper ends of all
intervals starting strictly above that bound. Such intervals
require later ranks. Reject empty clips, a final bound not
reaching every lower end, or four times that bound not
reaching the lower end of d².

Use the indicated lows among A,B,Q,U,Z,W, then with P and
E, then with F. For optional BQ,EA,PE,TF reject when the
squared lower end exceeds the upper end of d², and include
as low only when the squared upper end is strictly below
the lower end of d². All optional entries are appended
anew to the applicable fixed prefix. In particular a BQ
entry in the initial test is not presumed present in a
later test.

Use closed intervals in units of 2^(−34), widened products,
outward positive reciprocals and integer-corrected roots.
The downward-rounded bound p≤.31 holds with slack by d>5/6.
Start u,b in [1/256,1], y in [0,2]; bisect together through
depth 16 retaining endpoints. At primary depth i≥4 add P,
bisecting t if needed from [0,1] through depth i+1. For
each terminal P choice use the same interval and depth
for r. At r terminals for i≥8 try the four F extensions,
bisecting s in [1/256,1] through depth i+1. Any surviving
extension permits further primary splitting. None of the
495,578 primary leaves remains open.

Run with assertions enabled, Python 3 and GCC C++20:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
(python3 -B masks.py && ./ranks) | diff -u replay.txt -
```

## Accounting

The local test removes 601 of 870 and 1,923 of 2,542 labeled
selections before the center-mark bound. With the separate
1777 bound first applied, it removes respectively 197 of 217
and 577 of 648. The census counts each excluded label once
by its first qualifying W and reports (marked,mode,variant).
In original center indices the remaining mark sets are
```
 I     13 15:6   13 25:6   15 25:8
 II    01 14:14  01 25:14  04 14:11  04 25:8  14 25:24.
```
This proves the corollary. No remaining selection is asserted
realizable, and the eight-hull-mark case is separate.
