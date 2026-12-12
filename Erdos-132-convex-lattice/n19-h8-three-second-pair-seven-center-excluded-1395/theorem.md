# Seven centers and full support are impossible at three marks

**Theorem.** Consider the nineteen-point exactly-nine-distance
counterexample setting for Erdős–Pach #132 with all eight strict
hull vertices H diameter-active, and precisely three pairs among
H at the second length (marks). If each of the eleven other
sites I has a spoke, i.e. a pair at that length to H, then
**exactly six** hull vertices have spokes.

The [occupancy reduction](../n19-h8-three-second-pair-seventeen-spoke-nonmatching-eight-center-excluded-1389/theorem.md)
left six or seven such centers under full support. We exclude
seven here. Cases with unsupported sites, the six-center row
and larger numbers of marks are not excluded.

## The diameter gap and a missing disk

Normalize the second length to 1 and label the seven-center
case cyclically 0 through 7, with 0 the sole hull vertex
without a spoke. Write C={1,...,7}. The [matching exclusion](../n19-h8-three-second-pair-seventeen-spoke-matching-excluded-1384/theorem.md)
applies at these three marks. There are seventeen spokes. On
the boundary of the intersection K of the unit disks about C,
the seven positive short arcs occur in cyclic order. Six junctions
are occupied, each by an I-site with exactly two spokes. One is
vacant. Distances from I are at most one, and those within I
are low (below one). With D the diameter and m the minimum,
the [strict-gap exclusion](strict.md) gives
```
                      D²−1 ≤ sqrt(3)m+m².                    (1)
```

Generate the same 80 labeled nonmatching graphs as in that
exclusion: all eight vertices active, disjoint diameter edges
crossing, at most two center neighbors per vertex and all
intermediate diameter neighbors in radial order outside C.
The checker verifies there is no diameter along a side of C,
two center neighbors of one vertex are consecutive in C,
and every graph has three disjoint diameter edges. For two
of the three, orient their vectors to an angle at most π/3.
As in 1377 the norm of their sum is at least sqrt(3)D and
at most D+1: of the two cross-endpoint side vectors at most
one is a diameter. Thus D≤1/(sqrt(3)−1) and D(D−1)<1.

If two center partners of a vertex have an occupied junction,
their separation h must equal 1. Indeed h≤1, and h<1 gives
```
 m ≤ sqrt(D²−h²/4)−sqrt(1−h²/4) < sqrt(D²−1/4)−sqrt(3)/2
```
by the occupied midpoint calculation of 1389, contradicting (1).

Here is an additional restriction on the vacancy. Suppose some
diameter partner U of 0 has at most one diameter partner in C.
Then the vacancy is necessarily **17**. If U has no partner
in C, it belongs to K but not to the closed unit disk about 0.
If U has exactly one such partner V, take Z on VU at distance
one from V. Then 0Z>1: equality in the lower triangle bound
0Z≥0U−UZ=1 would place 0 and V at the same site. Moreover Z
belongs to K. Indeed it is within one of U,V. Any other
center Q has UQ≤1. If VQ≤1 use convexity on VU, and otherwise
VQ=D=VU gives
```
              ZQ²=(D−1)²+UQ²/D < 1
```
since D(D−1)<1.

In either case the disk of 0 cuts K. Its boundary contributes
a positive arc after adding the disk: the interior of K contains
points strictly outside that disk by approximation to the
point just found, and points strictly inside it since the
noncollinear I is contained strictly in that disk. A segment
joining such interior points gives a circle point in the
interior of K. Each old arc also remains positive since each
has an actual contact, strictly inside the new disk. All six
occupied junctions persist. By the normal-order argument of
[1355](../n19-h8-eight-active-nineteen-spoke-matching-1355/theorem.md)
the eight positive arcs now have cyclic order 0 through 7.
The old adjacent pair 17 cannot still share an endpoint, so
it was vacant. This argument makes no assertion of a spoke
at the newly added arc.

## The incidence test

For every graph and possible gap obeying the missing-disk test,
enumerate all triples of nondiameter pairs as marks. When a
mark and diameter are disjoint noncrossing pairs, both diagonals
must be diameters by strict diagonal sum. For two disjoint
noncrossing marks at least one diagonal must be a diameter.
Require every occupied center flank of a common diameter
partner to be a mark as proved above. The script leaves exactly
twenty labeled triples, all with
```
          diameters 04 14 25 36 47,    vacancy 17.
```
No condition fixing a spoke on the vacant junction is used.

Eighteen triples give the single-leg certificate of
[1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md).
The word ABPFQ is cyclic up to reflection. On those five
vertices the exact diameters are BF,PQ; the marks are
BQ and possibly AF. The junctions AB,BP,FQ are occupied
with an occupied PT immediately after P or FT immediately
before F, T outside the word. Here consecutive indices are
taken in C. These are exactly the contact, rotation and
low-distance requirements of that test; its primary and
extension calculations use no global nine-center property.

For marks 15,24,37 use BPFQA=45127 and QR=23. The cyclic
order B,P,A,F,Q is clockwise after reflection. There are
exactly the three diameters BF,PQ,BA and the two marks BQ,PF
within the five letters. BP,FQ and the next QR are occupied
and R is outside the word. These are the armQ hypotheses
of 1367, i.e. the [1347 wing](../n19-h9-two-second-pair-full-marks-excluded-1347/theorem.md).
Marks 15,37,46 are the reflection i↦−i modulo eight.

In both tests the six occupied junctions give their indicated
two contacts and no others; distances between I-sites are low,
and every length below D occurs at least twenty times, so the
same seven low levels and factor-two ratio bound apply.
The exact negative interval certificates are unchanged.

## Replay

Run Python 3 with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
For the numerical parts use the exact interval replays linked
at 1367 (single) and 1347 (wing); the present checker tests
label coverage and incidences only.

