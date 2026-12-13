# The reversed skew pair: type 02 03 15

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
suppose six hull vertices are centers (having a pair at the
second length with a nonvertex). Number them clockwise
B,P,E,F,A,Q from 0 to 5. Suppose the diameter graph induced
on these centers consists of **BE,BF,PQ**, i.e. type
02 03 15. If the junctions QB and EP are both occupied by
nonvertices, neither BP nor EQ has the second length.

At six hull pairs of the second length, both junctions must
be occupied and only 80 necessary labels remain. This does
not exclude those labels or close the type.

## Support and leg status

Normalize the diameter to one and denote the second length
by d. A hull pair at d is a mark. Shorter distances are low.
The shared hypotheses in
[1743](../n19-h9-one-isolate-skew-marked-leg-excluded-1743/theorem.md)
hold independently of its choice of induced graph:
[1720](../n19-h9-six-centers-one-or-two-isolates-1720/theorem.md)
gives at least eight diameter endpoints with all centers
active, hence at most eight marks by
[1610](../n19-h9-nine-marks-at-most-six-diameter-endpoints-1610/theorem.md).
Also d>5/6 by the preliminary direction bound of
[1725](../n19-h9-six-centers-strict-gap-needs-unsupported-1725/theorem.md),
and the seven low lengths followed by d have successive
ratios at most two. As in
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
the ten nonvertices I lie in the intersection K of the six
center disks of radius d. The short positive arcs occur
in cyclic center order, with exactly two contacts at each
junction. All pairs in I and from I to noncenter hull
vertices are low.

A has a noncenter diameter partner T. AT must cross BE and
PQ. As A lies between F and Q, T lies on the open BP chain,
forcing the BP junction vacant by the
[outside-fan lemma](../n19-h9-matching-outside-fan-1644/theorem.md):
A has no center diameter partner, each arc including endpoints
has a nonvertex witness, and 1/d<√2.

The pairs BQ, PE, EF and PF are low. Each is disjoint and
noncrossing with AT; if marked, both diagonals would be
diameters by strict diagonal sum, impossible since A lacks
a center diameter partner. **FQ is low by comparison to BE**:
they are disjoint and noncrossing, and although BF is a
diameter, EQ is not. Neither BP nor EQ is a diameter.

## Transfer of the chart, not the induced-graph assumption

Reflect the picture and omit A from the selected word only.
The following substitution uses the labels of 1743 in its
first row and the present labels in the second:
```
             B′   P′   E′   F′   Q′
             B    Q    F    E    P
```
Thus the clockwise word in the reflected picture is
B,Q,(A),F,E,P. The selected diameters B′F′, P′Q′, B′E′
are BE, QP, BF. The five required lows
B′P′, F′Q′, E′F′, E′P′, E′Q′ are BQ, EP, FE, FQ, FP.
The two legs P′F′ and B′Q′ are QE and BP. The turn of
B′E′ to B′F′ is clockwise. The actual nonvertex junctions
of QB and EP are the two required base occupants X,Y.
Neither occupied slot skips a center, so the clockwise
normal signs in the reflected picture are unchanged.

For the E′-contact U take the EF junction if occupied,
which is exactly mode 0 of 1743. Otherwise take any
nonvertex supported by F. It cannot have another support
among B,Q,E,P: in the full center order only E and A
are adjacent to F and the EF junction is vacant in this
mode. It may have a contact at A, but every distance used
by mode 1 of 1743 is unchanged, including the low distances
from U to X,Y. In particular the three selected nonvertices
are distinct. Both modes retain seven further nonvertices,
each low to X,Y,U and at most d from all five measured
centers, which are the only requirements for the palette
completion in mode 1.

Consequently if either leg is marked the exact certificate
of 1743 applies: its two-mark branch when both are marked
and its skew branch with the other leg low otherwise.
No new junction is inferred at QF and the skipped center
is not a measured site in this argument. This proves the
theorem. The interval replay is exactly that of 1743
(`ranks.cpp` SHA-256
`040788ee59b4af5cfd94d19bb78cd9e2b75bd506bb63017436f4be36142cdc31`).

## Selected-junction ledger

Index a junction by the first of its two consecutive centers
in the original clockwise order. With e marks, t unsupported
nonvertices and j occupied junctions, e+10−t+j≥20. If the
EF junction 2 is occupied, its distance to B is
```
     √(1−EF²/4)−√(d²−EF²/4) < √(1−d²/4)−√3 d/2
```
by EF<d. As in 1743 this implies the strict gap of 1725,
so t≥1. Hence at least 10−e junctions among 1,3,4,5 are
occupied, since 0 is vacant. In particular e≥6.

Use the graph enumeration of 1743 with the changed center
order. Place B at hull slot 0, choose five further center
slots and extend the three given diameter edges by every
compatible subset touching noncenters. Require disjoint
diameters to cross, at least eight active vertices, all
centers active, and none intermediate in a diameter fan.
A noncenter with a center diameter partner forces its slot
vacant by the outside-fan lemma, except possibly if attached
to B within the open EF chain.

Choose e nondiameter hull pairs as marks. Require both
diameter diagonals for disjoint noncrossing mark and
diameter, and at least one diameter diagonal for disjoint
noncrossing marks. Use the same radial condition proved in
1743: a marked neighbor that is a center is never intermediate
in the combined fan of marks and diameters. A hull vertex
with no center diameter partner belongs to K, so if it has
at least two center marks they must be exactly the two
supports of a junction. Such hull-occupied junctions must
be distinct and unavailable to I.

Select just 10−e available junctions among 1,3,4,5 as occupied.
Exclude a selection containing both 1 and 5 if BP or EQ is
marked. This counts labeled selections, not equivalence
classes or distinct geometric realizations. Unselected
slots are not required vacant simply because unselected.

```
 e     before    after theorem    after with both 1,5 selected
 6      2,632          80                      80
 7      4,095       2,551                       9
 8      1,352       1,227                       0
```

At e=6 the remaining center mark sets are empty (2), BA
only (8), PA only (31) or both (39). Of the nine selections
at e=7 in the last column, six have PA only and three both.
Run with Python 3 and assertions enabled:
```sh
python3 -B masks.py | diff -u replay.txt -
```
