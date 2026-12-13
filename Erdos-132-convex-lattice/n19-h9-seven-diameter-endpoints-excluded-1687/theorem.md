# Nine strict hull vertices exclude seven diameter endpoints

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull
vertices, the diameter graph cannot have exactly seven
nonisolated vertices.

This completes one diameter-endpoint count at nine strict
hull vertices, not the whole nine-hull or nineteen-point
case. The proof combines earlier certified results with a
two-block argument for the induced matching. It uses the
**local** charts of 1678 and 1512, not an extrapolation of
their global incidence counts.

## The only possible centers

Normalize the second-largest length to one. Write D for
diameter, m for minimum, p=D²−1. A mark is a unit hull
pair; a spoke is a unit pair touching a nonvertex. The
hull vertices having spokes are called centers. A low
length is below one. The seven low lengths are at least
1/128 and successive ratios through one are at most two
by [1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

Assume the active set A of diameter endpoints has size
seven. Every center belongs to A, since otherwise a
nonvertex is farthest from it, impossible by strict
convexity of squared distance. By
[1686](../n19-h9-seven-active-few-centers-excluded-1686/theorem.md),
[1685](../n19-h9-seven-active-five-centers-1685/theorem.md)
and [1666](../n19-h9-seven-active-centers-excluded-1666/theorem.md),
the center count is neither at most four, nor five, nor
seven. Thus it is six. By
[1674](../n19-h9-seven-active-six-centers-force-matching-1674/theorem.md)
the induced graph on the six centers consists of exactly
three disjoint diameter edges. Let T be the seventh
active site. It is not presumed to have a spoke.

By [1637](../n19-h9-seven-active-eight-marks-closed-1637/theorem.md)
there are at most seven marks, and the two inactive hull
vertices X,Y have XY=1. Every diameter crosses XY. In
fact **every** active pair of length at least one crosses
XY: otherwise the disjoint chords are opposite sides of
a convex quadrilateral whose two diagonals have sum
greater than two, impossible by inactivity of X and Y.

## Two blocks and four possible marks

Each open chain of XY therefore contains exactly three
centers, one end of each matched diameter. Label centers
cyclically 1,2,3 on one chain and 4,5,6 on the other,
ignoring noncenters. Disjoint diameters cross by the
strict diagonal sum, so the matching is 14,25,36. No
center side is marked: for example 12 against 36 would
require both diagonals to be diameters by the strict
sum, contrary to the induced matching. Rotate this
argument for any other side.

Of the six step-two center pairs, 13 and 46 do not
cross XY. Thus the only possible center marks are the
following, grouped by their opposite starts modulo six:
```
       group       possible marks          bases
         I            15,24                12,45
        II            26,35                23,56.
```
For example 15 starts at 5, and 24 starts at 2.
Write k for the number of marks between centers. Hence
k≤4, with k=4 excluded by
[1605](../n19-h9-matching-four-opposite-missing-excluded-1605/theorem.md):
the two missing step-two starts 1 and 4 are opposite.
The cases k=0 and 1 are excluded by
[1628](../n19-h9-matching-zero-marks-excluded-1628/theorem.md)
and [1654](../n19-h9-matching-one-center-mark-excluded-1654/theorem.md).
At k=2, two marks in a single group are impossible by
[1675](../n19-h9-matching-opposite-two-marks-excluded-1675/theorem.md).
All four cited conclusions assume precisely the
induced matching and their indicated center-mark counts
or patterns; no support count has been added.

Use the intersection of the six closed center unit disks.
It contains all ten nonvertices. As in
[1641](../n19-h9-seven-active-two-vacant-junctions-1641/theorem.md),
the six positive short arcs occur in center order and
every nonvertex with two contacts occupies a junction
between successive centers. Occupied below means occupied
by a **nonvertex**, not merely a hull site. By the insertion
argument in
[1646](../n19-h9-seven-active-at-least-six-marks-1646/theorem.md),
the two slots 34 and 61 containing X and Y in their hull
chains are vacant: each inactive site can be inserted as
a slightly displaced disk center, cutting at the other
while preserving all nonvertex contacts. This applies
even if T lies in one of those chains.

For j occupied slots and t unsupported nonvertices there
are 10−t+j spokes. Unit distance occurs at least twenty
times since the diameter is rare. Hence
```
                   3+t ≤ j ≤ 4,
```
and all occupied slots are among the four listed bases.

## A group with one mark cannot have both bases

In either group suppose exactly one of its two possible
marks occurs. If both corresponding bases are occupied
then any third occupied slot gives a contradiction by
the **local theorem** of
[1678](../n19-h9-matching-single-leg-rank-1678/theorem.md).
Explicitly, for the marked step-two pair starting at i,
label the centers in order from i by Q,A₀,B,P,U,F.
Then BQ=1, PF is low, and BF=PQ=A₀U=D. The start indices
of BP and FQ are i+2 and i+5 modulo six, exactly the
two bases in that group. All sides are low, and the
four remaining step-two pairs are at most unit regardless
of marks in the other group. The three junctions used
are distinct nonvertices, hence pairwise low and low to
all centers outside their defining pairs. In particular
this use of 1678 does not require every junction that
might be occupied by a **hull** site to be low to every
other such occupant. Its third-junction test covers
all four positions and has no gap hypothesis.

At k=2 with one mark in each group, three occupied slots
already force both bases in some group. At k=3, one group
is full and the other has one mark. Thus j=4 is impossible
here too. This includes every remaining possible t>0 case.
It remains only to examine
```
        k=3,     j=3,     t=0,
```
with both bases occupied in the full group.

## Why the full group has the weak gap

The graph on A consists of the three matched diameters
and either one or two further diameters from T to centers:
T is active and has at most two center partners by the
[fan bound](../n19-h6-diameter-fan-1198/theorem.md).
In the latter case these partners belong to different
matched edges because all diameters cross XY. The
diameter paths thus have sizes 3+2+2 or 5+2. In particular
the three matched diameters induce no further diameters
on their six ends. The direction argument of
[1653](../n19-h9-seven-active-four-directions-1653/theorem.md)
part 1 gives p<1/4: the directions used are the three
matched lines and XY, with the two mixed gaps paying
at least acos((3−D²)/(2D)) each and the two internal
diameter gaps at least 2 acos(1/D) each. No spoke at T is
required for this angle bound.

Suppose p>m²+sqrt(3)m. Then m<1/6. Apply the following
parts of the minimum budget in
[1646](../n19-h9-seven-active-at-least-six-marks-1646/theorem.md)
to A and the other twelve sites, not its global
incidence conclusion.

* The ten supported nonvertices and X,Y are exposed in
  the intersection of all hull unit disks by their
  contacts (for X,Y use each other). At a minimum the
  chosen contact normals differ by at most D+m below
  sqrt(3), forcing a side by the shorter-normal-turn
  argument. Not all twelve sides can be minimal since
  XY=1 and a shorter chain has at most six sides.
  There are at most eleven minima here.
* At most seven minima go between the two sets. The
  cone estimate uses a diameter partner P of i in A
  and a minimum neighbor Z outside A. Since PZ≤1 and
  p>m²+sqrt(3)m, angle PiZ is below 30°, allowing at
  most one such neighbor per i. This includes i=T.
* Within A the exclusive-partner test forces identical
  singleton partner sets, using D<5/4, m<3/10, the
  strict gap and absence of diameter triangles and
  four-cycles, not support of the endpoints. Only the
  leaves of a three-vertex path can qualify, giving at
  most one pair.

This gives at most nineteen minima, impossible. Therefore
```
                m ≥ sqrt(3/4+p)−sqrt(3/4).
```

## The last word

Reflect labels by i↦4−i modulo six if necessary.
This preserves the two blocks individually, exchanges
groups I and II, and exchanges their base sets.
We can therefore take group I full. A shift by three
preserves group I and exchanges 26 with 35. Choose the
third center mark to be 35. The occupied bases of
group I are 12 and 45; the remaining occupied slot
is exactly one of 23,56. Orient the picture to read
clockwise
```
                  B,P,E,F,Q = 5,4,3,2,1.
```
Within this word only BF and PQ are diameters, and the
marks are precisely BQ, PF and BE. At BP and FQ take
the actual nonvertex junctions. EP=43 is vacant.
There are two cases for the E-contact:

* If 23 is occupied use the EF junction.
* If 56 is occupied then neither 23 nor 34 is occupied.
  Any spoke of E therefore gives a nonvertex with
  no other support in the word.

These are modes 2 and 1, respectively, of the **third
stage** of
[1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md).
Both use the required low EP, EF and EQ and unit BE;
in mode 2 the extra contact to F is unit, not low.
The two base junctions and the E-contact are distinct
nonvertices with pairwise low distances. The seven
other nonvertices are low to these three and within
one of each hull letter, as required for the finite
palette completion. The weak gap just proved and
p<1/4<0.335 meet the numerical bounds. No extra
diameter, eighth center, or four-vacancy premise
enters these two local calculations. Both charts close.

This exhausts the center-mark possibilities and proves
the exclusion. All interval computations invoked here
are earlier dependencies; there is no new interval search.
