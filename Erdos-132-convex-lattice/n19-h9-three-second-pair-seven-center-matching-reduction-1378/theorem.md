# Seven centers force an unmarked matching on six of them

Consider the nineteen-point exactly-nine-distance counterexample
setting of [1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md)
with nine strict hull vertices, exactly three second-length hull
pairs (marks), seven centers with spokes, all ten remaining sites
supported and every junction occupied. Use diameter D, second length
one, and call the seven lengths below one low.

**Theorem.** In cyclic order on the **seven centers alone**, up to
reversal and rotation, the entire diameter list among them is
```
                         03 14 25.
```
Their marks are either absent, 26 alone, or 26 and 36. Thus among
the six matched centers the twelve other distances are all low.
At the level of full nine-hull labels, at most 252 rows of the
enumeration below remain. None is claimed realizable; the
seven-center row is not excluded.

## Diameter and mark masks

Use the companion theorem *The seven-center, fully supported branch
cannot have a strict diameter cone*. Label all nine hull vertices in
cyclic order, taking the two noncenters to be 0 and v, 1≤v≤4 by
rotation and reversal. Repeat the companion diameter enumeration:
all seven centers active, disjoint diameters crossing, and only
noncenters allowed at intermediate positions in each diameter fan.
The set F of center pairs with a common diameter partner must be
contained in the three marks by the companion theorem.

No hull side can be marked. If it were, each disjoint diameter
would force two diameter diagonals by strict diagonal sum, hence
all active centers would be among the two ends and their diameter
neighbors in the center set. These account for at most six centers.
Discard F containing a hull side, and enumerate all three-element
subsets of the nondiameter edges containing F, with the tests of
[1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md):

* A disjoint noncrossing diameter and mark require two diameter
  diagonals, and two such marks require at least one.
* In the full radial list of diameter and mark neighbors a marked
  neighbor strictly between two others cannot be a center.
* An inactive vertex lies in every center's unit disk. It cannot
  have marks to two centers, since the corresponding junction
  would already be occupied by a different site. Apply this only
  to its marks to centers, not to the other noncenter.

The output has 1,864 necessary triples on 25 diameter graphs. The
checker verifies F empty in every one. These are label counts,
not counts of equivalence classes.

## Local witnesses

Use the local single-leg and full-pair certificates of
[1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md).
All predecessor and successor operations here use the seven-center
cycle, not the full nine-vertex order. In particular the occupied
junctions at neighboring centers have precisely the two contacts
specified. The ten-site inner perimeter argument remains valid.

For the single-leg test the word ABPFQ has five distinct centers
in that cyclic order up to reversal. A,B,P are consecutive and F,Q
are consecutive. Its exact diameters are BF,PQ and its only marks
are BQ and possibly AF. Use the additional junction at P with its
successor, or F with its predecessor, requiring the other center
to be outside the word. These are exactly the hypotheses of the
single-leg calculation.

For the full test use four corners B,P,F,Q in order with exactly
diameters BF,PQ, marks BQ,PF. Use S,B,P,U and E,F,Q,R consecutive
within their respective blocks. The six junctions SB,BP,PU and
EF,FQ,QR are all distinct and occupied. The checker requires S,U
distinct and outside the four corners, and likewise E,R. The
chosen added center, S or U, is outside E,R and low to the four
corners. Unlike the original eight-distinct-center formulation,
the **unchosen** member of S,U may coincide with E or R. This
does not affect any input of the full test: the two chains of
junctions are disjoint, the unchosen center is never assigned
coordinates or used in a distance comparison, and the chosen
center is not a contact at any tested opposite junction. The
initial block uses only B,P,F,Q and the three junctions SB,BP,PU.
The extension uses the chosen center and then tests each of
EF,FQ,QR individually. The two-of-three condition is necessary
since all three are occupied. Reflection in the initial sorting
step merely exchanges the roles within each block. No center
distinctness not checked above enters the perimeter test, which
uses disjoint sides on the arcs of B and P.

The exact split is:
```
   Active hull vertices     Single    Full   Remaining
             8               680       96       136
             9               724      112       116
```
For each remaining row restrict both edge sets to the centers and
take the lexicographically least pair of sorted lists (diameters
first) over all fourteen choices of start and direction on that
cycle. Only the three patterns of the theorem occur, respectively
32, 154 and 66 times.

Run `python3 verify.py` with assertions enabled. Use `--ledger`
for every witness and `--residual` for just the unexcluded labels.
This is a new incidence calculation using the earlier interval
certificates, not a new interval replay.
