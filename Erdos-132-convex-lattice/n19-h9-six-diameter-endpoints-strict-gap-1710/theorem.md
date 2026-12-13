# Six diameter endpoints at nine strict vertices require the strict gap

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting for Erdős–Pach #132, suppose there
are nine strict hull vertices and exactly six sites on
diameter pairs. Normalize the second length to one. With
diameter D, minimum m and p=D²−1, necessarily
```
                   p > m²+sqrt(3)m.
```
This does not exclude the strict gap. We do not assume that
all six active sites (diameter endpoints) have contacts to
nonvertices.

## Two blocks and possible contacts

By the planar diameter bound, each other length has at least
twenty pairs. The seven low lengths (below one) have ratios
through one at most two, and m≥1/128, by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

By [1690](../n19-six-diameter-endpoints-two-inactive-pairs-1690/theorem.md),
the three inactive hull vertices 0,v,v+1 have exactly the
two unit pairs from 0 to the other two. Each of these
crosses every diameter and every active unit pair. This
justifies the numbering cyclically modulo nine: there is
no active site strictly between the two leaves away from
0, since it could not have a diameter crossing both chords.
Choose 2≤v≤4 by reflection, since each open block of
active sites is nonempty.

Write A for the active set, I for the ten nonvertices,
G for the diameter pairs, x=|G| and M for the unit hull
pairs. Diameters run from one block to the other. Any two
disjoint ones cross by strict diagonal sum. Thus sorting
edges lexicographically, neither block index decreases,
so x≤5. At x=3 we would have the matching excluded in
[1706](../n19-h9-three-disjoint-diameters-excluded-1706/theorem.md),
and fewer edges would not cover A. Only x=4,5 remain.

A unit pair touching I joins it to A: otherwise a nonvertex
is farthest from an inactive site, impossible by strict
convexity of squared distance. Each inactive site has at
most two unit neighbors in A by the
[local degree bound](../second-distance-local-degree2-1030/README.md).
Each leaf v,v+1 has at most **one**. Indeed three unit
neighbors including 0 would require 0 in the middle on
the open semicircle by the strengthened degree proof in
[1228](../n19-h7-active-centers-1228/theorem.md), section
“Fans and the local contact bound”. The other leaf's
closed unit disk contains all three, hence contains
the middle strictly: on this circle the disk cuts out
a short arc, of angular width below π since the leaves
are distinct. But the other leaf is at distance one from 0.

Let j count sites of I with two unit contacts and t those
with none. Then
```
                 j ≥ 10−|M|+t.
```
Both supports of a double are in the same block. Indeed
a unit contact crosses each of the two inactive chords:
in that four-set only one site is active, hence both
pairs are diameters of the four-set and all four sites are
extreme there.

## A transition-slot bound

Suppose the gap is weak: p≤m²+sqrt(3)m. The thirteen
inactive sites lie in a unit square by coordinate ranges.
A 3-by-3 subdivision gives m≤sqrt(2)/3<1/2. Consequently
D<3/2 and D(D−1)<1.

Delete from A the set T of all intermediate partners in
diameter fans, leaving A'. Specifically, at any pivot P
keep the first and last diameter neighbors in hull order
starting after P and delete the intervening ones. Every
deleted site is a leaf: its other diameter would have to
cross both outer rays, impossible since the two opposite
open chains for its other end are disjoint. Neither flank
can itself be deleted: if deleted it would be a leaf at
the same pivot, where it is an outer neighbor.

All thirteen inactive sites are in the intersection K of
the unit disks at A'. In fact this is also the intersection
at A. At a deleted neighbor its disk contains K strictly:
its vector from the pivot is a positive combination of
the equal-length flank vectors with coefficient sum above
one. Against the vector from the pivot to any point of K
both flank dot products are at least
```
             (D² + squared distance to pivot − 1)/2 > 0,
```
so the intermediate dot product is strictly larger, as
in [1198](../n19-h6-diameter-fan-1198/theorem.md).

Each remaining vertex has a remaining partner. The
reduced graph has degrees one or two. Each remaining
disk has a positive arc even without any prescribed
contact. Here is the insertion argument of
[1679](../n19-h9-seven-active-five-centers-weak-gap-excluded-1679/theorem.md)
on this reduced list. For a disk at Z take its diameter
partner P. If P has only Z as a remaining partner, then
P is outside this disk but in all others. If P also has
partner R take q=(1−a)P+aR with a=1−1/D.
Then qR=1, qP=D−1<1 and qZ>1 by the distinct rays.
For every other remaining site L of A',
```
 qL² ≤ 1−a+aD²−a(1−a)D² = 1−a+a²D² < 1.
```
Join P or q to an interior point of K (it contains the
noncollinear I); the circle at Z is crossed strictly
inside all other disks.

Thus as in [1702](../n19-h9-three-disjoint-diameters-four-marks-1702/theorem.md)
the short arcs occur in cyclic center order with only
two supports at a junction. Each double occupies its own
slot between successive members of A' in the same block.
Among the |A'|−2 such slots, every reduced pivot of
degree two forbids its flank slot: its two partners are
consecutive in their block since an intervening site would
need the same partner by crossing. For their separation
f<1 (same block), a common contact is at distance
```
  sqrt(D²−f²/4)−sqrt(1−f²/4) < sqrt(3/4+p)−sqrt(3/4) ≤ m
```
from the pivot by bisector heights; the sum would be
above one. The forbidden slots are distinct, since two
common partners would give a four-cycle, impossible by
crossing. There are 2(x−|T|)−|A'| reduced pivots, giving
```
                j ≤ |A'|−2−(2(x−|T|)−|A'|) = 10−2x.
```

## Ledger

Enumerate all four- or five-edge crossing diameter sets
covering A across the two blocks. Keep every mark set M
including the two inactive chords, respecting the inactive
degree bounds above and strict diagonal sum: a disjoint
noncrossing diameter and mark need two diameter diagonals,
two such marks at least one. Of 1,488 labeled hull
possibilities, 37 satisfy 10−|M|≤10−2x. All have x=4.
Their two remaining possible double slots J form the bases
BP,FQ of a cyclic word B,P,F,Q with
```
              BF=PQ=D,   BQ=1,   BP,FQ low.
```
The receipt prints G,M,J in digit pairs, the **lower
bound** 10−|M|, the test and the chosen word. Reflections
are allowed. The tests use actual junctions, not all
disk intersections as sites.

* Twenty-five full and eight half rows have |M|=8,
  so j=2, t=0. Both bases are occupied by nonvertices.
  All thirteen inactive sites are then exposed in their
  set by unit disks containing it, using the two inactive
  chords for the three hull sites. Their diameter is one.
  Hence 13m≤π by the perimeter bound, so m<1/4 and
  p<1/2 by the weak gap.
* Four one rows have |M|=9. At least one base is occupied.
  Both possibilities are tested separately. Neither
  full support nor p<1/2 is used.

## Full and half: two local certificates enlarged

The scripts rerun the local interval arguments, not the
hull counts in the cited papers. The two base junctions
are low to all selected letters outside their support
pairs, and low to each other.

**Full.** PF=1. The word BPEFQU uses B,P,E,F,Q in
clockwise order. U is an inactive hull site. Its position
in the word is not an order constraint. In addition to
the four high corner pairs, the exact high pairs on the
word are:
```
   mode 0  BE=D, EU=1             (4)
   mode 1  BE=1, EU=1             (8)
   mode 2  BE=1, EU=UF=1         (13).
```
These are precisely the first three modes of
[1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md)
with p≤1/2 replacing p≤.335. No spoke is required at E.
Its position uses only strict hull order and the distance
BE; both signs are tried for the chord determining U
from E. In mode 2 the UF slot duplicates BP² when the
UF interval meets one. The palette completion is valid:
at least eight nonvertices outside the base junctions
are low to both junctions and U, and within one of all
five hull letters; the test asks only for seven.
All other filters, including the weak minimum bound,
depths and rank comparisons, are unchanged from 1512.
Any intermediate extension success only permits further
subdivision of the primary box.

**Half.** PF is low. Read ABPUFQ **counterclockwise**;
these are all six active letters, with no deletion T,
low sides, AU=D. Site 0 is the actual junction AB in
mode 0 or PU in mode 1 (four labels each), since it
has those two active contacts and lies in K. It is low
to both nonvertex junctions. Use the formulas, turns,
initial strict rank edges QX<FX and BY<PY and subdivision
of [1678](../n19-h9-matching-single-leg-rank-1678/theorem.md).
The only change is that AP,AF,UB,UQ may now each be
**D** as well as unit or low. For each of these four
pairs a squared interval meeting either one or the
current D² interval is replaced by a duplicate BP².
The initial comparisons concern only the four corners
and two base junctions, so are unchanged. The last turn
at L (A or U) between the rays to O (B or P) and H
(U or A) remains acute even if OH=D, since LH=D,
OL>0 and OH≤D. This justifies the unchanged direction
chord range. As in 1678, the placeholder choice in one
extension does not pass its new comparisons to a sibling
or to its own finer subdivisions: each turn recursion
keeps its incoming graph. An inherited fixed choice
from the first turn is independent of the second turn.

## One: two extra hull intersections

Here PF=1. Read the entire hull word clockwise
```
              B P K L E F Q X R.
```
The inactive sites are X=0,K,L. In addition to the
four high corner pairs, the high pairs are exactly
```
 RE=D,   XP=XE=XK=XL=KQ=LR=1;
 mode 0: BE=1, FR=D;     mode 1: BE=D, FR=1.
```
There are two labels per mode. With c(a)=sqrt(1−a²/4)
and positive quarter-turn J₀, use the full trapezoid
formulas from 1512:
```
 a=BP, b=FQ, H=c(a−b), p=ab,
 B=(0,0), P=(a,0), F=((a+b)/2,−H), Q=((a−b)/2,−H).
```
Use just one actual nonvertex Z at BP (side 0) or FQ
(side 1), respectively
```
       (a/2,−c(a))   or   (a/2,−H+c(b)).
```
Write ρ=BE. At B the ray BE precedes BF clockwise.
Hence with h the angle chord in [0,1], since EF<1,
```
 E=(ρ/D)((1−h²/2)F+h c(h) J₀F),  f²=EF²=(D−ρ)²+Dρh².
```
Use the unit vectors u=(F−E)/f, v=(E−P)/|EP|. Since
R is on the right of EF and X on the right of PE,
```
 s=f/2 (mode 0) or (f²+p)/(2f) (mode 1),
 R=E+s u−sqrt(D²−s²) J₀u,
 X=(P+E)/2−c(|EP|) J₀v.
```
For K use A=Q, sign +; for L use A=R, sign −:
```
           (X+A)/2 ± c(|XA|) J₀(A−X)/|XA|.
```
Indeed X,K,Q are clockwise while X,R,L are clockwise.
Check the low distances among B,P,F,Q,E,R,X,Z, then
from K,L to these eight outside their stated supports.
The unused KL comparison is not required. This is at
most 29 squared lows in 52 slots. For unit directions
clip components to [−1,1]. The squared low intervals
are clipped to [1/16384,1] and the lower bound from
the weak gap. Use 1512's strict-chain and factor-four
rank propagation on these intervals. Bisect a,b in
[1/128,1] and h in [0,1] together to depth fifteen.

## Replay

The C++ tests use the cited integer interval arithmetic:
2⁻³⁴ units, signed 128-bit products with outward rounding,
C++20 signed shifts, positive-divisor outward reciprocals
and integer correction of square-root seeds. Checked
narrowing below 2⁶¹ leaves room for sums. Both closed
halves are kept in all subdivisions. Run with assertions:

```sh
python3 -B masks.py > actual.txt
for task in full half one; do
    g++ -std=c++20 -O3 "$task.cpp" -o "$task"
    "./$task" >> actual.txt
done
diff -u replay.txt actual.txt
```

All primary terminal boxes close: 695,964 full,
6,573,002 half and 3,587,350 one. This proves the
weak-gap exclusion only.
