# Four marks and seven centers: at least eight hull vertices are diameter-active

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices,
exactly four hull pairs at the second-largest distance, exactly
sixteen spokes at that distance and exactly seven centers with
spokes. Then **at least eight hull vertices are diameter-active**.
The tests below retain 993 labeled necessary assignments. Only eight
of them give every center a diameter partner among the centers;
in those eight every second-length hull pair touches a noncenter.

This is a reduction, not realizability or exclusion of the other
assignments. Neither more spokes nor another number of centers is
tested.

## Input and gap restrictions

Normalize the second length to one. Write D for the diameter,
m for the minimum, G for the diameter graph, N for its neighbor
sets and M for the four marks (unit pairs of strict hull vertices).
Call the seven lengths below one low. The nine strict hull vertices
form H, the seven centers C and the two noncenters V partition H,
and the ten other sites form I.

Use [1400](../n19-h9-sixteen-spoke-seven-center-one-pivot-1400/theorem.md).
All ten sites of I are supported and their mutual distances are low.
They occur in strict convex order on the intersection K of the seven
closed unit disks at C. The seven positive short arcs are in center
order. Six junctions are occupied by sites of I with exactly the
indicated contacts. The remaining four sites of I are singles.
Call the pair of consecutive centers at the missing junction the
gap. At most one vertex of H has two diameter partners in C;
if present this pivot has the gap pair as its flank, of length
below one. Moreover
```
                      D²−1 ≤ m²+sqrt(3)m.
```

Two restrictions concern only marks **to centers**.

1. An inactive hull vertex T has at most one such mark.
   Indeed it belongs to K. Two tight disks there would identify
   a junction, necessarily the gap since T is not in I.
   All arc endpoints would now be actual sites within one of
   both noncenters: for T this follows by inactivity, and for
   the other endpoints by membership in I. Thus K lies in
   both noncenter disks by the arc absorption proof of
   [1379](../n19-h9-at-least-four-second-pairs-1379/theorem.md).
   Hence every center has a diameter partner in C: otherwise
   it belongs to K and cannot be active. By 1400 there is now a
   pivot in C whose flank is the gap. With x<1 its flank length,
   the distance from that pivot to T must be
   ```
        sqrt(D²−x²/4)−sqrt(1−x²/4)
              < sqrt(D²−1/4)−sqrt(3)/2 ≤ m.
   ```
   Here the other circle intersection is farther than one from
   the pivot, impossible by inactivity. This is a contradiction.
2. An isolated vertex i of the graph induced on C has every
   mark to a center incident to the gap in the following sense:
   that other center must be one of the two gap centers.
   Indeed i lies in K but is at D from some noncenter W.
   A mark to a center puts i on the corresponding arc; if
   both ends were occupied they would be within one of W,
   forcing the entire short arc inside W's unit disk by the
   same absorption argument. A junction at i must itself be the
   gap. This extends the isolated-center observation of
   [1399](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md)
   by selecting any one W; the other noncenter is not needed.

## Diameter, gap and mark enumeration

Take V={0,v}, 1≤v≤4, by rotation and reversal of the nine cyclic
labels. As in 1400 every center is active, disjoint diameters
cross, and no intermediate diameter neighbor in radial order
is a center. Generate all such graphs by increasing edges,
requiring at most two center partners and at most one pivot,
and every choice of gap containing any required flank.

Choose all four-element mark sets outside G satisfying the tests
of [1378](../n19-h9-three-second-pair-seven-center-matching-reduction-1378/theorem.md)
adapted only in cardinality. Disjoint noncrossing mark and
diameter require two diameter diagonals by strict diagonal sum;
two such marks require at least one. In the combined radial list
of diameters and marks, a marked neighbor strictly between two
others cannot be a center by the fan bound. This leaves 38,225
labeled graph-gap-mark choices before the two gap restrictions.

## Local tests

The remaining tests invoke earlier local interval exclusions.
Each word uses the full diameter and mark lists restricted to the
specified hull vertices; other distances among them are low.
Each listed junction must be occupied and has low distances
to every selected hull vertex except its two supports. For
a continuation its other center must be outside the word.
Consecutiveness of centers refers to the seven-cycle, not the
nine-cycle; hull orders on selected vertices may be reversed.
The tests impose no constraints on any other marks or the four
single-site positions.

* `single` and `full` use the seven-center formulation of 1378.
  For `single` the word ABPFQ has BF=PQ=D and BQ=1, with AF
  optionally marked. Use junctions AB,BP,FQ plus a continuation
  from P or into F. For `full` the four corners BPFQ have
  BF=PQ=D and BQ=PF=1. Use consecutive blocks SBPU and EFQR:
  SB,BP,PU and **at least two** of EF,FQ,QR are occupied.
  The added center S or U is low to all four corners and is
  not E or R. As in 1378 the unchosen member may equal E or R:
  it is not assigned coordinates. The two chains of junctions
  are disjoint. The underlying
  [1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md)
  calculation needs only two of the three opposite trials, not
  full occupancy. The perimeter estimate uses the ten supported
  sites in their cyclic order, with disjoint chains on B and P;
  it is unchanged by the missing junction elsewhere.
* `joint` and `wing` are the six-label tests of
  [1374](../n19-h9-three-second-pair-eight-center-complete-1374/theorem.md).
  Use the full corners above. In BPFQAU use AB,BP,PU, with
  continuation into A or from U, and at most one additional mark
  AF or UQ. In BPFQXR require BX=D with X between P and F in
  hull order, optional RP mark, and FQ,QR with continuation from
  R. In the latter no BP junction is required.
* `armQ` and `armP` use BPFQX with the same full corners,
  BX=D, X between P and F, and just the two corner marks. BP
  and FQ are occupied and so is the next junction from Q or P,
  respectively, as in
  [1386](../n19-h9-four-second-pair-nine-center-reduction-1386/theorem.md).
  In all three arm or wing tests X may be a noncenter, since
  no junction involving X is used.
* `flip` is the unrestricted version of 1399, **not** a chart
  assuming D²−1≤1/6. BPUFQ has BF=PQ=D, BQ=1, PF low and
  optionally UQ=1. BP,PU,FQ,EF are occupied, with E preceding
  F and outside the word. No angular bound from a particular
  diameter graph is used.

## Results

Each column counts labels by the number of diameter-inactive
hull vertices. The rows are disjoint by first exclusion.

| Test | zero | one | two |
|---|---:|---:|---:|
| inactive | 0 | 2286 | 1239 |
| isolate | 6590 | 6630 | 0 |
| single | 4549 | 8064 | 3406 |
| full | 1327 | 1880 | 563 |
| joint | 110 | 128 | 0 |
| armQ | 46 | 33 | 28 |
| armP | 19 | 7 | 0 |
| wing | 5 | 0 | 0 |
| flip | 158 | 164 | 0 |
| **remaining** | **431** | **562** | **0** |

There are six zero-inactive and two one-inactive survivors with
no isolate on C, all without marks inside C. The other 985 have
an isolated center, hence a center with at least one diameter
partner but only outside C.

Run `python3 verify.py` with assertions enabled, adding
`--ledger` for all labels or `--residual` for only the remaining
ones. Each line gives V, diameters, gap, marks and first test;
a two-digit pair denotes two hull labels. This checker computes
the incidence transfer, not new interval enclosures.
