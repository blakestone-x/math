# Seven diameter endpoints, all seven serving as centers, are impossible

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull
vertices, the set of diameter endpoints and the set of
spoke centers cannot be the same set of size seven.

Normalize the second-largest length to one. A center has a
unit contact (spoke) to a nonvertex, a mark is a unit hull
pair, and a low length is below one. This excludes one
sector, not the entire nine-hull or nineteen-point problem.

## Complete three-junction census

Use [1660](../n19-h9-seven-active-four-doubles-excluded-1660/theorem.md).
There are exactly seven marks, thirteen spokes, and ten
supported nonvertices, three at junctions and seven on
open arcs of the intersection of the seven center unit
disks. All nonvertex pairs are low. All junctions contact
exactly their two incident centers, and the positive
short arcs are in cyclic center order. For diameter D,
minimum m and p=D²−1 we have
```
  0<p<1/4,   m≥sqrt(3/4+p)−sqrt(3/4).
```
The seven low lengths belong to [1/128,1), with ratios
of consecutive lengths through one at most two.

Label the strict hull cyclically 0,…,8 as in 1660. The two
inactive vertices 0,4 have mutual distance one. As in
[1665](../n19-h9-seven-active-reciprocal-arms-1665/theorem.md)
take the following complete lists of diameters G, and
take **three** slots from the displayed four for the
nonvertex junctions J. Read entries in digit pairs.
```
   pivot     G          slots     candidate center marks
     1    15162738    12236778        17262837
     2    15262738    12235678        16252837
     3    15263738    12235667        16252736
```
The only additional mark candidates besides the compulsory
04 are 03,05,14,48. The checker regenerates the eight
candidates per row by the diagonal-sum tests against each
diameter and against 04 from 1660. It keeps all six-element
subsets of those eight. There are 3·4·28=336 labeled
assignments. No realizability is assumed.

If 03,05,14,48 all occur then both inactive vertices
supply extra junctions, excluded by 1665 (72 labels).
Otherwise at most one extra junction is used: 0 at 35
if 03,05 occur, or 4 at 18 if 14,48 occur. This is an
actual site of the disk intersection by inactivity, with
low lengths to all nonvertices and all centers outside
its support pair. In particular 04 is never treated as
low. No junction at 18 or 35 is a nonvertex junction.

## Local transfers (244 labels)

The checker supplies one witness per assignment. Each
word is cyclic, taking either orientation by reflection.
It checks the **entire** diameter and mark sets within
the word. No mark outside a word is presumed low.
Predecessors and successors are among the seven centers.

* **D, unit, EF** (112, 28, 28). Read BPEFQ with BF=PQ=D,
  BQ=PF=1. In D, BE=D; otherwise BE=1. Both BP and FQ
  have nonvertex junctions. In D and unit no nonvertex
  junction links E to a corner. Use any E-spoke: it gives a
  distinct site low to all corners. In EF use the actual
  EF nonvertex junction. Its only contacts are E and F.
  These are exactly modes 0, 1, 2 of
  [1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md),
  respectively. Their p≤.335 clip holds; no mode 3 is
  used. The seven further nonvertices required for the
  palette completion are low to the three chosen sites
  and at distance at most one to the five hull letters.
* **af, aq** (32, 4). Read ABPFQ with BF=PQ=D,
  BQ=PF=1 and exactly AF (af) or AP (aq) as additional
  mark. AB,BP have junctions, allowing the inactive
  augmentation. No nonvertex junction connects F to a
  letter in the word, so any F-spoke supplies a site U
  low to all four others. In aq take V at the actual AQ
  nonvertex junction. All used sites are distinct and
  pairwise low. These are modes 1 and 3 of
  [1518](../n19-h9-eight-centers-fourteen-spokes-marked-adjacent-subcases-1518/theorem.md)
  with p≤.335. In particular the V contact in mode 3
  is not presumed low to A.
* **single, side, front** (16, 8, 16). Read ABPFQ with
  BF=PQ=D, BQ=1, and AF optionally marked. AB,BP,FQ
  have junctions. For single append a junction going
  forward from P or backward from F, for side backward
  from A or forward from Q, in each case to a center
  outside the word. These are the single-leg test of
  [1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md)
  and the side extension of
  [1386](../n19-h9-four-second-pair-nine-center-reduction-1386/theorem.md).
  The extra contact is low to each other letter outside
  its supports and to all three earlier junctions. The
  short-arc turn signs apply even at an inactive extra
  junction because it lies on the same boundary.
  For front take instead an additional diameter partner
  of Q outside the word, low to P and to all three
  junctions. Use wide front of
  [1444](../n19-h9-five-second-pairs-eight-center-208-labels-1444/theorem.md):
  the bound p<.3341 holds, and deleting one pivot arm
  leaves three disjoint diameters inducing only these
  three on their six endpoints. Other lengths from the
  additional partner to letters in the word need not
  be low.

These are uses of local interval calculations, not of
the previous global conclusions for other center counts.
None of these particular charts needs a perimeter bound
or a specified number of vacancies outside the word.

## The remaining twenty labels

All have pivot 2. Reflect labels by i↦4−i modulo nine
if indicated by the checker. The center order, made
clockwise by orienting the picture, is
```
           B,P,R,E,F,Q,A = 2,1,8,7,6,5,3.
```
The diameters are BF,PQ,BE,AR. The marks among centers
are BQ,PF and exactly one of AE (kind 0) and RB (kind 1).
AB and RE have actual nonvertex junctions, as does exactly
one of BP (mode 0) and FQ (mode 1). No inactive occupant
is needed. There are eight assignments each in (kind,mode)
=(0,0),(0,1), four in (1,1). The checker runs (1,0) too.

Use the full-pair coordinates of 1512. Write J₀ for
positive quarter-turn, l(a)=sqrt(1−a²/4), and
```
           turn(v,h)=(1−h²/2)v+h l(h)J₀v.
```
With a=BP, b=FQ (called c in the code), L=l(a−b),
```
  B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
  p=ab,     X=(a/2,−l(a)),    Y=(a/2,−L+l(b)).
```
Only O=X in mode 0 or O=Y in mode 1 is used. The other
intersection formula is auxiliary, not an occupied site.
These signs place O to the right of the clockwise directed
base, by the clockwise turn of the outward normals at
the junction. Since BE=BF=D and BE precedes BF clockwise
from B, E=turn(F,h), 0≤h≤1 by EF²=D²h²<1. The primary
lows are
```
        BP FQ EF EP EQ EO and either OF (mode 0)
                                or OB (mode 1).
```

For kind 0 write (Z,T,C)=(B,E,A); for kind 1 write
(Z,T,C)=(E,B,R). In both cases ZT=D, CT=1, C immediately
precedes Z and their junction H is occupied. Put
```
   t=ZC,  v=(T−Z)/D,    f=(t+p/t)/(2D),
   u=fv−sqrt(1−f²)J₀v,  C=Z+t u,
   H=Z+(t/2)u+l(t)J₀u.
```
Indeed t is low and the cosine f is forced by CT=1.
In clockwise order Z,T,C, the ray ZC follows ZT by
an angle in (0,π), giving the minus sign. The right-hand
intersection for the directed base CZ has the indicated
plus sign since its direction is −u. Append the five
lengths from C to B,P,F,Q,E,O except T and the five
from H to that list except Z. These are low: C's
diameter partner is the unused one of A,R, and its
only center mark is CT.

Use the other junction U among AB,RE. It contacts T
and the unused one of A,R. Since UT=1 write
```
       U=T+turn(−v,z),    −1≤z≤1,
       UZ²=(D−1)²+D z²<1.
```
The latter identity proves the range for the signed chord
of the turn from TZ. Append the five lows to the primary
list of six sites except T, plus UC and UH. In particular
UC is low because C does not support this junction.

## Exact replay

All at most 7+10+7 low slots are squares. Clip them above
by one and below by 1/16384 and the weak lower bound on m².
As in 1665, the least upper endpoint bounds the first
rank above. Given an upper bound H on rank i, the next
rank is at most 4H and at most the upper endpoint of
each interval starting strictly above H. The seventh
upper bound must cover all listed lower endpoints, and
four times it must reach one. **No** twelve-site perimeter
cap is used in this calculation.

Bisect the primary variables a,b in [1/128,1] and h in
[0,1] simultaneously to depth 14. At primary depth d≥6
extend by t in [1/128,1] to binary depth d+2, requiring
f≤1. At surviving t leaves with d≥9 bisect z to depth
d+2. All splits retain both closed halves. Only exhaustion
rejects a primary box; every unresolved extension permits
deeper primary subdivision. Low slots retain fixed meanings
and extension entries are overwritten at each evaluation.
Endpoints use integer units of 2⁻³⁴ with outward products
and positive reciprocals using signed 128-bit intermediates,
C++20 signed shifts and square-root seeds corrected by
integer comparisons. Checked narrowing leaves room for
signed 64-bit endpoint sums.

With Python 3 and GCC C++20 and assertions enabled:
```sh
python3 -B ledger.py > actual.txt
g++ -std=c++20 -O3 turn.cpp -o turn
./turn >> actual.txt
diff -u replay.txt actual.txt
python3 -B ledger.py --ledger
```
The optional ledger gives G, marks and J, then the test,
word, suffix and extra slot, with dashes for unused fields.
For turn the last three fields instead give label reflection,
kind and mode. Earlier interval certificates are dependencies
and not rerun here. The four new charts close all 1,252,290
terminal primary boxes. This exhausts the three-junction
census and proves the stated exclusion.
