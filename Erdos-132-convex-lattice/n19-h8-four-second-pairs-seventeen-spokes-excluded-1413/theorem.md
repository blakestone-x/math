# Four second-length hull pairs force exactly sixteen spokes

**Theorem.** Consider the nineteen-point exactly-nine-distance
counterexample setting for Erdős–Pach #132 with eight strict
hull vertices H, all diameter-active, and exactly four hull
pairs at the second length. Then **exactly sixteen** pairs at
that length join H to the eleven other sites I.

Normalize the second length to one, call its pairs in H marks,
and its H-to-I pairs spokes. Write D for the diameter, m the
minimum, c the number of centers in H having spokes, t the
number of unsupported I-sites, and j the number of double
contacts in I. The possible counts after this result are
```
    t      j      singles       c
    0      5         6        5,6,7,8
    1      6         4          6,7,8
    2      7         2            7,8
    3      8         0              8
```
These are necessary counts, not realizability claims. A diameter
matching further requires t≤2. Neither the sixteen-spoke case
nor larger numbers of marks are excluded here.

## Seventeen-spoke setup

Every length except D occurs at least twenty times. Distances
touching I are at most one; those within I are below one
(called low). Thus the spoke count s is at least sixteen
and by [1376](../n19-h8-eighteen-spokes-excluded-1376/theorem.md)
at most seventeen. As in the occupancy argument of
[1389](../n19-h8-three-second-pair-seventeen-spoke-nonmatching-eight-center-excluded-1389/theorem.md),
the local bound of two spokes per I-site and cyclic disk order
give j=s−11+t≤c≤8, with 11−t−j singles, giving the table
at s=16. Assume s=17 for the rest of the proof. Then
j=6+t, with 5−2t singles and 0≤t≤2.

We use parts of the earlier three-mark proofs, **not** their
final exclusions as black boxes for four marks. The minimum,
perimeter, fan, disk and diameter arguments below have unchanged
inputs once we check the mark conditions specified in each case.
The checker applies the following relaxation to the actual four
marks: enumerate subsets of four nondiameter pairs, requiring
two diameter diagonals for disjoint noncrossing mark/diameter
pairs and at least one for two disjoint noncrossing marks.
These conditions follow from strict diagonal sum. Where a prior
proof needs a particular pair to be low we do not simply remove
a mark from the list.

### Local interval certificates

We use three local tests of
[1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md)
with their transfer hypotheses as in
[1382](../n19-h8-three-second-pair-seventeen-spoke-matching-reduction-1382/theorem.md)
and 1389. Letters specify cyclic order up to reflection.

* **Single:** in ABPFQ exactly BF,PQ are diameters and the
  marks are BQ with possibly AF. Junctions AB,BP,FQ are
  occupied, and so is PT just after P or FT just before F,
  with T outside the word. No distances to T are tested.
* **Full:** in BPFQ exactly BF,PQ are diameters and BQ,PF
  are marks. The eight centers S,B,P,C,E,F,Q,T are distinct
  in cyclic order, SB,BP,PC occupied and at least two of
  EF,FQ,QT occupied. The indicated center S or C has all
  four distances to the corners low. Here C is a letter,
  not the entire center set.
* **Arm** (armQ): in BPAFQ exactly BF,PQ,BA are diameters
  and BQ,PF marks. BP,FQ,QR are occupied, R immediately
  after Q and outside the word. The checker prints BPFQA
  and QR. This uses the [1347 wing](../n19-h9-two-second-pair-full-marks-excluded-1347/theorem.md).

In all cases the checker tests the required hull distances
against the entire mark set. Each occupied junction has its
two specified supports and no more. The positive short arcs
in center order give the rotation signs. When Full is used
the strict polygon of supported sites has at least ten vertices
and diameter below one, as required in the perimeter test of
1382. The seven low levels have the same
[factor-two bound](../n19-h7-four-pair-final-full-flanks-1318/theorem.md).
The other marks cannot change a tested distance.

## Matching

Label H cyclically 0 through 7. For a diameter matching
04,15,26,37 the proof of 1382 with all eight disks still
applies: projection toward each unique partner gives a
positive arc even without actual contacts. Marks must have
cyclic step three. Full occupancy of all eight junctions is
excluded by the matching argument in 1376, which uses only
a nonempty mark set, the matching, the eight arcs and actual
junctions, not the number of singles. In particular this also
excludes t=3 for a matching at sixteen spokes as stated above.

For t=1 there is one vacancy, normalized to 07. For t=0
there are two. If every center has a spoke, two nonopposite
vacancies are impossible by the minimum-pair argument of
1382 (its last two sections). Indeed its hypotheses are
eleven strictly convex supported sites, five singles, six
occupied junctions, contacts on every arc, unit bounds
outside the matching and m<π/11. It does not prescribe how
many of those unit bounds are equalities. If a center has
no spoke both incident junctions are vacant. Thus it suffices
to test the following rows on all 70 four-mark subsets:
```
    vacancies     Single    Full    other
       07            64       6       0
       01,07         56      13       1
       07,34         64       3       3
```
For the last column apply the two charts of
[1384](../n19-h8-three-second-pair-seventeen-spoke-matching-excluded-1384/theorem.md).

* Adjacent gaps: the marks are 03,05,14,47. In its notation
  B P C E F Q T S = 4 5 6 7 0 1 2 3. Both 05,14 are marked, the
  additional SF=03 is explicitly allowed to be unit, and
  the other mark 47 involves the unused E. All distances
  required low in the chart remain low.
* Opposite gaps: if needed apply i↦7−i to take 05 and 14
  marked and 25 and 16 low, as checked for all three rows.
  With B P C E F Q T S = 0 1 2 3 4 5 6 7 the corner and
  junction tests are unchanged, and 25,16 are precisely the
  step-three possibilities in the added-center tests. CT
  remains a diameter. The half-turn sorting of the two
  bases preserves these conditions.

These are local uses of the exact negative charts, not a
claim that their old triples already exhausted the new rows.

## Nonmatching, eight centers

With eight centers the fan bound gives degrees at most two.
No hull side can be a mark: the mark combined with any two
others would contradict the diagonal triple check on these
diameter graphs in
[1409](../n19-h8-three-second-pairs-eight-center-one-unsupported-excluded-1409/theorem.md).
No assertion that the discarded fourth mark is low is used
in this deduction.

For t=1 and t=2 apply respectively the proofs of 1409 and
[1411](../n19-h8-at-least-four-second-pairs-1411/theorem.md)
after their graph setup. They need the nonmatching graphs,
side bound, one or zero vacancies, respectively ten or nine
supported sites and three or one singles. Their assigned
minimum neighbors, strict gap from an occupied pivot flank,
normal tests and arc losses depend on no other mark data.
In particular the ledger of 1411 counts the extra unsupported
pair once. The same contradictions apply.

For t=0, the strict-gap perimeter argument of 1389 uses the
eleven supported sites, five singles, eight used arcs, two
vacancies and no side marks. It excludes D²−1>sqrt(3)m+m².
Thus as there all pivot flanks must be vacant; this gives
five diameter edges and determines both gaps. On the three
diameter representatives of 1389 the four-mark test gives
65 rows (15,15,35), covered by 53 Single, 7 Full and 5 Arm.

## Nonmatching, seven centers

Label the unused vertex 0. For t=1 every junction is occupied.
Repeat the graph step of
[1406](../n19-h8-three-second-pairs-seven-center-one-unsupported-excluded-1406/theorem.md):
containment in the omitted disk and its projection test
reduce 50 graphs to 16. For the 200 graph/mark rows in the
four-mark check there is always an unmarked pivot flank.
This recovers the strict gap of 1406. Its remaining argument
uses no further marking: the ten supported sites, three singles,
one unsupported site and the diameter graphs are identical.
In particular its ledger and the three path contradictions
still apply.

For t=0 the [strict argument of 1395](../n19-h8-three-second-pair-seven-center-excluded-1395/strict.md)
only uses the nonmatching graphs, six occupied junctions
and five singles on seven used arcs; it does not test a
specific mark pattern. Thus we have the weak inequality
D²−1≤sqrt(3)m+m². By the [missing-disk calculation](../n19-h8-three-second-pair-seven-center-excluded-1395/theorem.md)
if a diameter partner of 0 has at most one center partner
the vacancy must be 17, and every occupied pivot flank must
be marked. Among the 80 graphs with this vacancy rule and
the flank test there are 15 remaining graph/gap/mark rows,
all with diameters 04,14,25,36,47 and vacancy 17.
Twelve use Single and three Arm (BPFQA=45127 or its
reflection under i↦−i). Consecutive junctions here refer
to the seven-center order.

## Nonmatching, six centers

Here t=0, all junctions occupied. Repeat
[1401](../n19-h8-three-second-pairs-fully-supported-12-labels-1401/theorem.md)
with omitted vertices 0,u where 1≤u≤4. The two-disk
projection test again gives 19 graphs from 133. The four-mark
relaxation gives 60 rows on P6, 20 on P4+P2 and three on
P3+P3, with a strict gap in each by an unmarked pivot flank.
These are path orders on the six centers. The hinge, reversal
and perimeter arguments in 1401 for the first two types
require this gap but no further mark information. For the
remaining type the dictionary of
[1403](../n19-h8-three-second-pairs-fully-supported-excluded-1403/theorem.md)
now gives
```
          cyclic A B P F G U,   AP=PU=BF=BG=D,
                            AF=BP=BU=PG=1.
```
All seven other center pairs are low. In particular **no**
missing-mark chart of 1403 can be cited as is.

The included `cover.cpp` instead specializes its AF=1
coordinates to x=u=g=1. Take B=(0,0), P=(1,0), a=BA,
p=D²−1 and V(t)=((t²−p)/2,sqrt(t²−((t²−p)/2)²)).
Then A=V(a), U=V(1), G its reflection in the line x=1/2.
With R counterclockwise quarter-turn, h=(p+a²)/(2a),
```
                F = h A/a − sqrt(D²−h²) R(A/a).
```
Counterclockwise order gives the signs as in 1403. In
particular UG=p. All six successive center junctions are
occupied; the inward choice is forced by the same disk-cap
argument. The strict gap and mixed minimum give
D−1≤m≤1.16(D−1), m<2/7 as in 1403: at most four hull
minima and eleven inner sides at m force a mixed minimum.

Start with D in [1,1+2/7] and a in [1/128,1]. Test the 47
squared low entries: m², the seven low center pairs, the 24
junction-to-other-center pairs, and the 15 junction pairs.
Use the two-direction separated-interval rank tests of
1403. For q increasing disjoint intervals the last level is
at least rank q, hence squared length at least 4^{−(8−q)};
for z decreasing disjoint intervals the last has rank at most
8−z and squared length at most 4^{7−z} times the upper bound
on m². More than seven disjoint intervals are impossible.
The fixed-point arithmetic has scale 2^34 with outward
rounding, signed 128-bit products and corrected square-root
seeds. Alternate closed bisections of D and a, at most twelve
each per branch. Of 2,019 leaves, 175 fail ranges or orders
and 1,844 fail rank, with none unresolved.

This eliminates all seventeen-spoke rows at four marks.

## Replay

Run with assertions enabled:
```sh
g++ -std=c++20 -O3 cover.cpp -o cover
(python3 verify.py && ./cover) | diff -u receipt.txt -
```
For the inherited interval and minimum tests use the indicated
prior replays. The present Python checker records the changed
incidence coverage, not a fresh numerical proof of those tests.

