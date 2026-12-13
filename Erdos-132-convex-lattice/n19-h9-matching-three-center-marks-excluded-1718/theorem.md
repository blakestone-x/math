# Three center marks excluded on matched centers with eight or nine diameter endpoints

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances, suppose there are nine strict
hull vertices, at least eight diameter endpoints, and exactly six
centers. A center is a hull vertex realizing the second-largest
distance with a nonvertex. Suppose the diameter graph induced
on the centers consists of exactly three disjoint edges. Then
the number of center pairs at the second-largest distance
cannot be three.

The new step excludes all 976 remaining raw labels by one
four-parameter calculation and a one-dimensional extension.
It does not classify configurations at other mark counts.

## The witnesses

Assume three center marks, where a mark is a hull pair at the
second-largest distance. Apply
[1705](../n19-h9-matching-three-marks-full-support-1705/theorem.md),
[1709](../n19-h9-matching-three-marks-gap-114-excluded-1709/theorem.md)
and [1715](../n19-h9-matching-three-marks-at-least-three-junctions-1715/theorem.md).
Scale the diameter to one. Write d for the second distance and
p=1−d². We have 0<p≤1/4, and the seven low lengths (below d)
are all ≥d/128>1/256 and >p/2. The consecutive ratios through
d are at most two. After reflection if necessary, use the
clockwise center order B,P,E,F,Q,A with
```
 diameters  BF PQ EA,        marks  BQ PF BE.
```
All other center pairs are low. Index slots 0,…,5 by BP, PE,
EF, FQ, QA, AB, in that order. An actual occupant is a site
at the corresponding junction of the center disks of radius d.
By the cited results, each such site is low to the four other
centers. A nonvertex at a junction is called a double.

There are at least three actual junctions (1715), including
at least two and at most four doubles (1705). Select **two
doubles and any third actual occupant**. They are pairwise low:
nonvertex pairs are low and a hull occupant is a noncenter, hence
low to every nonvertex by 1705. We never need a low distance
between two hull occupants. The selected slots cannot include
both 0 and 3 by
[1701](../n19-h9-matching-three-marks-gap-123-bases-1701/theorem.md).
Nor can they include both 2 and 5: the mark BE has unmarked
opposite FA, so the single-leg cut in 1705 applies with this
third mutually low occupant.

All ten nonvertices are supported by 1705. Thus at least six
of them are **singles**, at distance d from exactly one
center. Take any one of these. It is distinct from our three
occupants, low to all three by the same argument, and low to
the five centers other than its support. No particular support
is asserted.

The ledger reads the 1,112 labels of 1705, normalizes the
986 of spacing type 123 as in 1715, and omits the ten with only
two actual occupants excluded there. As in 1715, a noncenter
with no center diameter partner and exactly two consecutive
center marks occupies the corresponding junction. In each of
the remaining 976 rows take the first three occupied slots
when listing doubles first, each list in increasing slot order.
The replay gives the full histogram of double slots, hull slots,
selected triple, number of available singles and label count.
The number of singles is 6 in 36 rows, 7 in 567 and 8 in 373.
The sweep tests every permitted triple and all six possible
supports of the single, independent of the histogram.

## Coordinates and the strict alternatives

Use the four-parameter core from 1715. For v=BP, t=FQ,
let J be positive quarter-turn, c(r)=√(1−r²/4), and write
```
 T(w,r)=(1−r²/2)w+r c(r) Jw.
```
For unit w this is a unit vector at chord |r| from w with
signed turn given by r. Then
```
 B=(0,0), F=(1,0), p=vt, j=(v+t)/2, e=(j,√(1−j²)),
 P=v e,   Q=F−t e, f=T(F,h), E=d f, A=E−T(f,z).
```
Indeed F,Q have equal signed heights over BP and projected
difference p/v by BF=PQ=1 and PF=BQ=d. The other two chords
h,z lie in [0,1] since B,E,F are clockwise, E,B,A are
counterclockwise, and
```
 EF²=(1−d)²+d h²,         AB²=(1−d)²+d z²
```
are below d². Also f lies between e and F in the first
quadrant about B, and A lies below BF.

By Ptolemy's inequality for B,E,F,A,
```
 1=BF·EA ≤ BE·FA + EF·AB < d² + EF·AB.
```
Hence EF·AB > p = BP·FQ. In particular both disjunctions
```
 BP < EF   or   FQ < AB,
 BP < AB   or   FQ < EF
```
must hold. Try all four ways to choose a strict comparison
from each. This step distinguishes coincident rank candidates
without assigning an arbitrary separation to distinct lengths.

For a slot GH the selected occupant has position
```
 (G+H)/2 − √(d²−GH²/4) J(H−G)/GH,
```
using the clockwise turn of the two outward normals in the
ordered positive arcs. For BP,FQ the unit directions are e,−e.
For the extra single choose a center C and its matched diameter
partner C'. Its position is
```
 W=C+d T(C'−C,r),          −1≤r≤1.
```
Indeed WC'²=(1−d)²+d r² < d², so this covers both sides.

## The directed rank sieve

Use squared lows in this order:
```
 BP PE EF FQ QA AB EQ FA PA;
 four distances from the first occupant to its nonsupport centers;
 four from the second, then the first mutual distance;
 four from the third, then its two distances to the others;
 five from W to its nonsupport centers and three to the occupants.
```
This is 32 entries; the first 24 do not involve W. For all
prefix tests clip to the lower bounds 1/65536, d²/16384, p²/4
and upper bound d², using outward endpoints. An empty
intersection rejects. The ordinary rank test is the one in 1715.
Here is the additional directed test, run on 24 and 32 entries.

Start with every entry pending. At the first step use the minimum
of the upper endpoint of d² and every pending upper endpoint.
At each subsequent step also include four times the previous
bound in this minimum. Clear simultaneously every pending
entry whose lower endpoint is at most the new bound **unless**
it has a strict predecessor still pending at the start of this
step. The predecessors are the two chosen comparisons above,
indexed from zero in the first line of the list.

After step k the bound dominates the k-th smallest squared low
length and all entries at ranks ≤k have been cleared. Indeed,
inductively every pending entry has rank at least k at the start
of that step, so its upper endpoint cannot lower the bound too far.
The factor four is safe by the consecutive ratio estimate. A
rank-k entry's strict predecessors have smaller rank and have
therefore all been cleared. This proves the induction, even when
entries have been cleared early or some low lengths are not
represented. After seven steps no entry can remain pending;
four times the seventh bound must reach the lower endpoint of
d². The ordinary test is the same necessity without directed edges.

## Exact sweep

Bisect v,t in [1/256,1] and h,z in [0,1] simultaneously in
closed halves to depth 13. Clip p to at most 1/4. Use the
ordinary test on the core and when adjoining occupants and
their mutual distances. Test all ordered-by-index triples of
distinct slots except those containing the forbidden pairs
03 or 25. At core depth i≥9, after a triple passes the directed
test, try each of the six supports of W and bisect the full
signed interval [−1,1] to depth i+2. Any still-possible
extension retains the primary box for further subdivision;
only exhaustion rejects it. A primary leaf remaining unresolved
at depth 13 would fail the assertion.

Intervals are in units 2^−34 with C++20 signed shifts,
128-bit products, checked narrowing, outward positive
reciprocals and integer-corrected square roots of the
nonnegative part. The 48-entry array uses at most 32 entries;
the directed test has a 64-bit pending mask.

With assertions enabled:
```
python3 -B ../n19-h9-matching-three-marks-full-support-1705/masks.py --left > labels.txt
python3 -B ledger.py labels.txt > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
The digest covers the sorted raw labels, LF-separated without
trailing LF. All 10,354,981 primary leaves close. Together
with the earlier reductions this excludes exactly the stated
three-center-mark branch.
