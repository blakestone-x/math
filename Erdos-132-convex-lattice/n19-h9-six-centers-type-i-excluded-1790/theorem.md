# The first one-isolate type is impossible

Consider a nineteen-point counterexample to Erdős–Pach #132
with exactly nine distances and nine strict hull vertices.
Suppose exactly six vertices are centers, i.e. have a contact
at the second-largest length with a nonvertex. Number the
centers 0,…,5 cyclically. Write e for the number of hull
pairs at that length.

**Theorem.** The diameter graph induced on these six centers
cannot consist of exactly 02,03,14 (Type I). For the distinct
induced graph 02,03,15 (Type II), the 71 selections of
[1782](../n19-h9-e7-one-isolate-high-neighbor-excluded-1782/theorem.md)
reduce to 42.

Only the first of these two types is excluded here. The 42
remaining labels are necessary conditions, not realizations.

## Scope and contact ledger

By [1720](../n19-h9-six-centers-one-or-two-isolates-1720/theorem.md)
there are at least eight diameter endpoints. Thus e≤7 by
[1733](../n19-h9-nine-endpoints-at-most-seven-marks-1733/theorem.md)
and [1756](../n19-h9-eight-endpoints-at-most-seven-marks-1756/theorem.md).
By [1760](../n19-h9-type-i-two-base-occupations-1760/theorem.md)
and [1768](../n19-h9-type-ii-two-base-occupations-1768/theorem.md)
we have e≥7 in these types. Normalize the diameter to one,
write d for the second length, p=1−d² and call lengths below
d low. By [1743](../n19-h9-one-isolate-skew-marked-leg-excluded-1743/theorem.md)
and [1750](../n19-h9-one-isolate-reversed-skew-leg-excluded-1750/theorem.md),
d>5/6 and consecutive ratios among the seven low lengths
followed by d are at most two. A mark means a hull pair at d.

Repeat the seven-mark ledger of 1782 through its high-neighbor
test, including the separate bound of
[1777](../n19-h9-e7-one-isolate-at-most-two-center-marks-1777/theorem.md).
As there, count the three required occupied slots and ignore
possible additional occupation of original slot 2. Apply the
high-neighbor test at **every** diameter partner of the isolate
before selecting any further witness.

Use these new chart labels, reflecting the configuration in II:
```
                       original indices 0 through 5
 I                               BPEFQA
 II                              BQFEAP
```
Call a hull noncenter X an α witness if XF=1 and XE=XQ=d.
The checker chooses the first such X if one exists. On every
selection with an α witness it verifies the following:
```
        clockwise word    required occupied junctions
 I          BXPEFQA             FQ  QA  AB
 II         BXPAEFQ             FQ  PA  AE

        diameters   BE BF PQ FX
        marks       EX QX and the following two:
                  marked   mode   additional marks    count
 I                   0       0          PA EA            8
                     1       0          PF PA            6
                     1       1          PF EA            6
 II                  0       2          QA BA           11
                     1       2          PF QA           10
                     1       3          PF BA            8
```
Other hull vertices may intervene. All unlisted pairs in the
word are low. The three required junctions are distinct actual
nonvertices; each is at distance d to its two supports and low
to all other listed hull sites, including X, and to the other
two junctions, by the disk facts in 1743 and 1750.

## The two-sided chart

Take X=(0,0), F=(1,0), and R the positive quarter-turn.
Put
```
 u=EF,    y=p/u,    b=FQ,    z=p/b,
 h=(u+y)/2,  k=(b+z)/2,
 L₁=√(1−h²),  L₂=√(1−k²),
 D=(h,−L₁),  G=(k,L₂),
 E=F−uD,   Q=F−bG.
```
These coordinates follow by XE=XQ=d with E above XF and Q
below. In particular y<2. With i=√(1−u²/4), j=√(d²−b²/4),
```
 B = D y/2 + R(D) g,     g = L₁−i = (−p/2−y²/4)/(L₁+i),
 H = G z/2 − R(G) w,     w = L₂−j = ( p/2−z²/4)/(L₂+j).
```
Indeed BE=BF=1, with B on the left of directed FE; thus
B=F−uD/2−iR(D), and F=hD+L₁R(D). The actual junction
H on FQ is to the right of FQ, hence H=F−bG/2+jR(G),
and F=kG−L₂R(G).

If PF=d then **P=zG**: this has PQ=1, PF=d and lies on the
right of FQ as required by the clockwise order. Otherwise,
let t be the unit-circle chord of the clockwise turn from
QX to QP. For c(t)=√(1−t²/4),
```
 P=Q(d−1+t²/2)/d+R(Q)t c(t)/d,     XP²=(1−d)²+dt².
```
Here P is above XF, and t<1 by XP<d.

To add A, take the mode in the table, with the following
turn sign from MN to MA:
```
 mode        0      1      2      3
 M,N        P,Q    E,B    Q,P    B,E
 sign        −      +      −      +
```
The signs are read from the two clockwise words; plus denotes
counterclockwise. We have MN=1 and MA=d. For the unit-circle
chord r of this turn,
```
 A=M+d[(N−M)(1−r²/2) ± R(N−M)r c(r)],
 NA²=(1−d)²+dr².
```
Again r<1 by NA<d. A is below XF in I and above in II.
In the unmarked-PF rows the second prescribed A distance
must also equal d.

Finally, with L,K=Q,B in I and L,K=P,E in II, use
```
 U=J(L,A),    Z=J(A,K),
 J(C,T)=(C+T)/2−R(T−C)√(d²−f²/4)/f,   f=|T−C|.
```
This is the right-hand intersection for the clockwise order,
as in 1782.

## Exact certificate

Run with Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
(python3 -B masks.py && ./ranks) | diff -u replay.txt -
```

Use all squared lows among X,F,E,Q,B,H, then after adding P,
then A, then U and Z. For EQ² use u²+b²−2ub(hk−L₁L₂).
For the rank test clip squared lows outward to [d²/16384,d²],
also using the weaker floor 1/65536. The first squared rank is
at most the smallest upper endpoint. Six times take the least
of four times the preceding bound, the upper end of d² and
the upper ends of intervals starting above the preceding
bound, since those require later ranks. Reject on empty
clips, a final bound below some lower endpoint, or four times
that bound below the lower endpoint of d².

Use closed dyadic intervals in units of 2^(−34), widened
products, outward division by positive intervals, and integer
comparisons correcting the root estimates. Clipping p to the
downward rounding of .31 has slack since d>5/6. In the J
formula f≥d/128>1/256 and each component of the normalized
perpendicular belongs to [−1,1].

Bisect the three primary parameters u,b in [1/256,1] and
y in [0,2] together through depth 18 with shared endpoints.
At primary depth i≥3 bisect t when needed and then r, each
from [0,1] through depth i+1. Only a surviving extension
allows further primary splitting. There are 587,862 primary
leaves in total and none open. This excludes all 49 selections
with an α witness, proving the stated reduction and the
Type I exclusion.
