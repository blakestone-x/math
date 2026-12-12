# Four hull marks and seven centers are incompatible

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices and exactly four
pairs among them at the second-largest distance, the number of hull
vertices supporting a spoke is **not seven**. If it is below seven
it must be six, with exactly sixteen spokes, full support of the ten
other sites and every junction occupied.

Normalize the second distance to one. Use H for the nine strict hull
vertices, I for the other ten sites, D for the diameter and m for
the minimum. A unit pair in H is a mark; a unit pair from H to I
is a spoke; C consists of the vertices of H with a spoke.

## Occupancy

Use only the local contact facts of
[1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md),
not its three-mark bound on the number of spokes. Each distance
other than D must occur at least twenty times. There are no unit
pairs within I and at most two spokes at each site of I. Thus with
four marks at least sixteen spokes are required, hence at least
six double contacts. This requires more than two centers by circle
intersection. I has at most seven lengths and is not collinear.
As in 1360 the unit disks at C have an intersection K with interior
and c=|C| positive short arcs in cyclic center order; a double contact
is a junction and a single contact lies on an open arc.

With s spokes, t unsupported sites of I, and j occupied junctions,
```
                   16 ≤ s=10−t+j ≤ 10−t+c.
```
Thus c≥6 and equality forces t=0,j=6,s=16. For c=7, the
[sixteen-spoke exclusion](../n19-h9-four-second-pairs-sixteen-spoke-seven-center-excluded-1410/theorem.md)
leaves only s=17, t=0, j=7. This is full occupation with exactly
three singles. We rule it out without deleting a mark.

## Exact-count independence of the strict-cone argument

In this occupation the proof in
[1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md)
gives
```
                         D²−1 ≤ m²+sqrt(3)m.
```
Here is the dependency check for using that argument despite its
three-mark statement.

* I consists of the seven distinct junctions and three singles on
  the same seven short arcs. Its distances are below one, giving
  strict convexity by the supporting disks and m<π/10. Every
  distance from I to H is at most one. The diameter graph uses
  the nine cyclic labels with two noncenters. Every center is
  active by the farthest-point argument. Disjoint diameters cross;
  intermediate diameter neighbors cannot be centers by the fan
  bound. The graph census of 1377 uses exactly these inputs and
  no marks. In particular it gives the same three-edge bound
  D<1.37 and the same pivot and candidate minimum conditions.
* Under the contrary strict inequality the local cone, normal and
  disk-margin bounds there require only the diameter neighborhoods,
  the upper bound one on nondiameter distances and m<.315.
  Equality at one is allowed; no geometry involving an unlisted
  mark is reclassified as a distance below one. The count in (2)
  of 1377 uses the lower bound twenty on the multiplicity of m,
  not an upper bound or equality on the multiplicity of one.
* The inactive-vertex insertions and both regular side-loss tests
  use the fully occupied arcs and the same three singles. The
  nearest-junction argument uses flank lengths at most one, and
  the short-flank contradiction uses only actual minimum pairs
  and specified diameter paths. Finally the assignment checker
  ranges over diameter graphs, possible active minima, three
  single placements, side-loss budgets and minimum neighbors;
  there is no mark enumeration, mark count or cap on the number
  of unit pairs in it.

Thus its same contradiction proves the inequality. For any pivot
with two center partners a distance x apart, their occupied
junction is at distance
`sqrt(D²−x²/4)−sqrt(1−x²/4)` from the pivot. Since x≤1
by the absence of diameter triangles, the inequality forces x=1.

## Full occupation forces a pivot, but forbids its unit flank

Apply the disk absorption argument of
[1379](../n19-h9-at-least-four-second-pairs-1379/theorem.md).
The entire K is in the closed unit disk at each noncenter:
all arc endpoints belong to I, so are within one of the noncenter,
and that disk contains the minor circular arc between any two
such endpoints on a center circle. Convexity gives the inclusion.
Consequently each center has a diameter partner in C: otherwise
the center itself belongs to K and cannot have a diameter partner
anywhere in H.

The induced diameter graph on seven centers now has minimum
degree one and maximum degree two, so by parity has a pivot.
Its two partners X,Y are consecutive in center order by the
crossing and fan argument of 1379: an intervening center on the
chain avoiding the pivot would need a diameter to that pivot,
a forbidden third center partner. We just proved XY=1.
For every diameter within C disjoint from that center side,
strict diagonal sum forces both diagonals to be diameters.
Thus all active endpoints in C belong to X,Y and their center
diameter neighborhoods, at most six vertices. This contradicts
minimum degree one on seven vertices.

Only the disk and graph steps of 1379 are used here, not its
three-mark occupancy ledger or any three-mark local distance list.
This proves the claim and leaves the six-center possibility
unresolved.
