# Eight centers and at least six marks: the high-spoke tail

**Theorem.** Consider the exactly-nine-distance counterexample setting
of Erdős–Pach #132 on nineteen points. Suppose the strict hull has nine
vertices, eight of them centers, with at least six marks and at least
fifteen spokes. Then there are exactly **fifteen spokes**, all ten
other sites are supported, five junctions are occupied and there are
five singles. Every pivot flank is vacant, and in second-length units
the diameter D and minimum m satisfy the weak gap
D²−1≤m²+sqrt(3)m.

This does not exclude the remaining fifteen-spoke row, or examine
fourteen or fewer spokes. The new computation checks complete mark
assignments, not subsets obtained by forgetting additional marks.

## Count and occupancy

Normalize the second-largest distance to one. In cyclic order let H
be the strict hull 0 through 8, C the centers 0 through 7 and T=8.
A mark is a unit pair within H, a spoke one from H to one of the
remaining ten sites I. T has no spoke. Use the setup of
[1437](../n19-h9-five-second-pairs-eight-center-fifteen-spokes-1437/theorem.md):
all distances within I and from T to I are low (below one), there
are seven low lengths and each occurs at least twenty times. The
eight unit disks around C intersect in K with positive short arcs
in center order. A supported site of I has one spoke on an open
arc or two at a junction between consecutive arcs. Thus with t
unsupported sites and j junctions occupied by sites of I,

    s = 10−t+j,    j≤min(8,10−t),    singles = 10−t−j.

The resulting cases at s≥15 are below. A pivot is a hull vertex
having two diameter partners in C. Its partners are consecutive in
C, their pair called its flank. Write X for pivots with occupied
flank. Entries indicate the proof used, not an assumption on X.

| t | j | s | Singles | X empty | X nonempty |
|---:|---:|---:|---:|---|---|
| 0 | 5 | 15 | 5 | weak gap required | strict-gap exclusion |
| 0 | 6 | 16 | 4 | six retained | strict-gap exclusion |
| 0 | 7 or 8 | 17 or 18 | 3 or 2 | seven retained | strict-gap exclusion |
| 1 | 6 | 15 | 3 | six retained | 1439 occupied flank |
| 1 | 7 | 16 | 2 | seven retained | 1414 minimum ledger |
| 1 | 8 | 17 | 1 | seven retained | 1408 one unsupported |
| 2 | 7 | 15 | 1 | seven retained | 1438 occupied flank |
| 2 | 8 | 16 | 0 | seven retained | 1408 plus two-P4 scan |

## Mark-independent steps

Let G be the diameter graph with neighbor sets N. The local
geometry of [1408](../n19-h9-four-second-pairs-eight-center-occupancy-1408/theorem.md)
and 1437 applies before fixing marks. All centers are active
(nonisolated), disjoint diameters cross, and an intermediate
diameter neighbor in radial order can only be T. Each vertex has
at most two center partners. There is no triangle, four-cycle,
diameter side of H or diameter side of C. Flanks are distinct and
of length h<1. When X is nonempty, bisector projection at any
one of its pivots gives

    m ≤ sqrt(D²−h²/4)−sqrt(1−h²/4) < sqrt(D²−1/4)−sqrt(3)/2.

Thus the strict gap D²−1>m²+sqrt(3)m holds. The bound D<1.18
when a pivot exists uses only the diameter graph.

Here are the exact parts transferred, **without** invoking any
prior four- or five-mark theorem at another mark count.

* At t=0 the strict gap is impossible. For s≥16 use the strict
  cone and at-most-four-singles argument of 1408; for s=15 use
  the full-support strict-gap section of 1437. These proofs
  count minimum pairs and use the diameter graph, the number
  and placement of singles, spokes and minimum paths. Neither
  needs to know which hull pairs are marked. In particular
  they do not assume X nonempty to derive the contradiction.
* At t=1, j=6, use
  [1439](../n19-h9-five-second-pairs-eight-center-full-support-necessary-1439/theorem.md).
  Its occupied-flank argument uses six junctions, three singles,
  one unsupported site and the strict gap. It enumerates minimum
  graphs and extends the path survivors at an inactive T, with
  no use of a mark list. In the X empty case, the paragraphs
  **No occupied flank** and **A replacement for the ten-site
  perimeter estimate** there precede any mark test. They give
  the weak gap and m≤.285: the packing check is on all 77
  graphs with at most two flanks, and four arcs with occupied
  ends give the perimeter bound on the nine supported sites.
  We replace its five-mark scan below.
* At t=1, j=7 with X nonempty use
  [1414](../n19-h9-four-second-pairs-eight-center-excluded-1414/theorem.md)
  starting with those seven junctions, two singles and strict
  gap, as in 1437. At t=1, j=8 with X nonempty use the
  one-unsupported ledger in 1408 on the 211 graphs with pivots.
  Neither minimum argument uses the mark count.
* At t=2, j=7 and X nonempty use
  [1438](../n19-h9-five-second-pairs-eight-center-two-unsupported-excluded-1438/theorem.md)
  with seven junctions and one single. Its span, end and path
  arguments need only this occupancy and X nonempty, not the
  five-mark argument used there to reach that starting point.
  At t=2, j=8 and X nonempty use the two-unsupported minimum
  ledger of 1408 up to its eight graphs consisting of two
  four-vertex paths on C with inactive T. Replace its final
  marking step by the two-P4 scan below.

## Complete mark lists

Use precisely the graph, radial and disk rules of
[1399](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md)
and 1437. Generate diameter edges in increasing order subject to
the crossing, activity and fan conditions above. A disjoint
noncrossing diameter and mark need both diagonals in G, two such
marks at least one. An intermediate **marked** neighbor in the
radial list of diameter and mark neighbors must be T. Consequently
among centers alone each vertex has at most two marked neighbors,
giving at most eight such marks. At T there are at most two
since none of its neighbors can be T. This proves the exhaustive
range **6 through 10**.

For X empty put every flank among omitted junctions. If j≥7,
retain seven, ignoring any eighth occupied junction; if j=6 retain
all six. The two-P4 test instead retains all eight. At inactive T,
two or more marks to T must be exactly two to an omitted junction,
since T itself belongs to K and cannot coincide with a retained
site. For i with N(i)={T}, any nonempty set of mark neighbors
must lie in one omitted pair, by the second vacancy rule of 1399:
i belongs to K but outside T's disk, and a whole arc between two
retained junctions is inside that disk. Ignoring a junction only
relaxes these two necessary tests.

The checker counts assignments without identifying reflections.
Six retained counts the second vacancy test as a removal; the
other two scans impose it before counting.

| Scan | e=6 | e=7 | e=8 | e=9 | e=10 | Total |
|---|---:|---:|---:|---:|---:|---:|
| Six retained | 8386 | 3272 | 802 | 112 | 7 | 12579 |
| Seven retained | 1685 | 706 | 181 | 24 | 1 | 2597 |
| Two-P4 | 80 | 12 | 0 | 0 | 0 | 92 |

## Certificate scope and replay

Run Python 3.10+ with assertions enabled:

    (python3 -B six.py && python3 -B seven.py) | diff -u receipt.txt -

Both scripts accept --ledger. Read the diameter, omitted-junction
and mark strings in pairs of digits; a dash denotes no omission.
Six prints the profile of 1399, seven the scan name, followed in
each case by those strings, test and any witness letters. These
are new incidence replays; no earlier interval search is rerun.

To audit, compare the same two filenames in 1437. The diameter,
order, vacancy and local incidence tests are unchanged; the mark
generator ranges over all five sizes. For each word the full
induced diameter and mark pattern is checked, with the same
required occupied junctions and outside supports. No unmeasured
mark alters a distance declared low. T need not have a spoke and
is never used as a supporting center.

* Seven retained and two-P4 use exactly the local certificates
  listed in 1408: single, joint, armQ, armP, wing, and opposed.
  No flip is selected. There is no ten-site perimeter test.
  For opposed the checker verifies an induced four-edge diameter
  matching. Its direction packing gives D²−1≤3−2sqrt(2)<43/250
  for the match-opposed chart in 1399.
* Six retained removes 1,478 by the second vacancy test. All
  others use the charts of 1399. Single, full, side, joint,
  armP, armQ and wing use the same measured words. For full,
  t=0 has the original ten supported sites; at t=1 the bound
  m≤.285 above validates all the original minimum appends as
  in 1439. At inactive T with two marks, add-single or add-full
  may use T at its true junction. It is not a selected center,
  has low distances to the supported sites and all other
  centers apart from its two supports, and is exposed on K.
  The perimeter argument at t=0 then has eleven exposed sites
  as in 1399; at t=1 the bound of 1439 still suffices. If no
  such added witness is found we revert to the original six
  junctions.
* Flip uses the unrestricted search of 1399. For a matching
  induced on C we select only match-opposed or match-gapQ
  among full-pair regular charts, skipping gapP even if it
  occurs earlier in the generator. The induced matching gives
  the 43/250 clip and includes both corner diameters needed by
  the extra angular cut of match-gapQ. The unprefixed opposed,
  gapP and gapQ calls are all checked to have eight degrees one
  and one degree two. Thus the weak gap already established for
  these six-retained cases gives D²−1<1/6 by the five-direction
  argument of 1399. No auxiliary intersection in a gap chart
  is assumed to be an actual site.

All selected tests therefore apply with their stated hypotheses.
No label survives any scan. This proves the table of occupancies
and the theorem.
