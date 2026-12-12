# Five marks and seven centers force exactly fifteen spokes

**Theorem.** In a nineteen-point exactly-nine-distance counterexample to
Erdős–Pach #132, suppose nine points are strict hull vertices, exactly five
pairs among them have the second-largest distance, and exactly seven hull
vertices have contacts at that distance to the other ten points. Then there
are exactly **fifteen** such contacts. The only possible occupancies are

| Unsupported off-hull points t | Occupied junctions j | Singles |
|---:|---:|---:|
| 0 | 5 | 5 |
| 1 | 6 | 3 |
| 2 | 7 | 1 |

None of these three occupancies is excluded here. The new finite part
excludes sixteen spokes with five hull marks. The seventeen-spoke
exclusion is a mark-count-independent consequence of the argument already
explained in [1415](../n19-h9-four-second-pairs-seven-center-excluded-1415/theorem.md).
No claim of a new geometric method is made.

## Setup and the upper occupancy

Normalize the second-largest distance to one. Write H for the nine strict
hull vertices, I for the other ten points, C for the seven centers with unit
contacts to I, and V=H minus C for the two noncenters. Write D for the
diameter, m for the minimum, G for the diameter graph and M for the set
of five unit hull pairs, called marks. All pairs in I have distance below
one, and every H-to-I distance is at most one. Each distance other than D
must occur on at least twenty pairs. These are the usual local setup
facts of [1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md),
not its three-mark occupancy bound.

The intersection K of the seven closed unit disks at C has interior and
seven positive short boundary arcs in cyclic center order. Each supported
point of I is on one open arc (a single) or at a junction of two consecutive
arcs (a double contact). Consequently

    15 <= s = 10-t+j <= 10-t+7,       j <= min(7,10-t).

### Why seventeen spokes are excluded independently of the mark count

If s=17, all seven junctions and three singles are occupied and t=0.
The strict-cone proof of
[1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md)
applies exactly as explained in 1415. Its graph generator uses the nine
cyclic hull vertices, two noncenters, active centers, crossing disjoint
diameters and the radial fan bound. The subsequent ledger uses the ten
supported points, three singles, at least twenty minimum pairs and upper
bounds one for nondiameter distances. It does not generate marks or use
an exact count of them. In particular equality at one is permitted in the
support and disk tests. Its 1,538 graphs and 209,496 relaxed ledgers give

    D^2-1 <= m^2+sqrt(3)m.

Every pivot's two center partners have a flank of length x<=1; their
occupied junction is at distance

    w(x) = sqrt(D^2-x^2/4)-sqrt(1-x^2/4)

from the pivot. Since w is strictly increasing, the displayed inequality
and minimum separation imply x=1.

Full occupation also puts K in both noncenter disks: each endpoint of
every short center arc is an actual I-point within one of either
noncenter; the minor arc between such endpoints is in that disk, and
convexity then gives the inclusion. A center without any center diameter
partner would itself belong to K and thus have no diameter partner at all,
impossible for a center. The graph induced on seven centers therefore has
minimum degree one and maximum degree two. Odd order forces a pivot.
Its two partners are consecutive centers by the fan/crossing argument.
But a unit flank is impossible: for its ends X,Y, strict diagonal sum
puts all center endpoints of disjoint noncrossing diameters in
{X,Y} union N_C(X) union N_C(Y). A crossing diameter has its endpoint
on the center-empty flank chain outside C and its other endpoint at the
pivot; it adds no center outside that same set. This set has size at most
six, contrary to all seven centers being active. This is the marked-flank
argument in [1400](../n19-h9-sixteen-spoke-seven-center-one-pivot-1400/theorem.md),
which does not use a count of marks. Thus s=17 is impossible.

## Sixteen spokes: mark-independent inputs

Suppose s=16. The theorem of 1400 explicitly has no hypothesis on the
number of hull marks. It supplies all of the following:

* all ten points of I are supported, six at junctions and four singles;
* there is one missing junction, called the gap;
* D^2-1 <= m^2+sqrt(3)m;
* at most one hull vertex has two center diameter partners; if it exists,
  its two partners are the gap pair, of length below one.

The full-support input includes the mark-independent one-unsupported
exclusion [1385](../n19-h9-sixteen-spoke-seven-center-one-unsupported-excluded-1385/theorem.md).
No four-mark theorem is invoked to exclude sixteen spokes.

## Fresh five-mark enumeration

Take V={0,v}, 1<=v<=4, up to rotation and reflection of the nine cyclic
hull labels. Generate all diameter graphs once in increasing edge order:
every center is active; disjoint diameter edges cross; no vertex has more
than two center neighbors; and every intermediate diameter neighbor in
radial order is a noncenter. Keep at most one pivot and require its flank
to be the gap. Try every gap and every **five-element** mark set outside G.

For a disjoint noncrossing mark and diameter both diagonals must be
in G; for two such marks at least one diagonal must be in G. These follow
from strict diagonal sum in a convex quadrilateral. In the combined
radial list of marks and diameters, an intermediate marked neighbor
cannot be a center. No fifth mark is deleted or silently treated as low.
There are **36,948** resulting graph-gap-mark choices.

Apply the following mark-count-independent local tests of
[1402](../n19-h9-four-second-pairs-sixteen-spoke-seven-center-993-labels-1402/theorem.md).
An inactive hull vertex has at most one mark to C: two would put it at
the gap, fill that gap for disk absorption, and force the pivot-to-gap
distance below m. A center with no center diameter partner lies in K but
outside a noncenter disk; every marked center neighbor must therefore be
an end of the gap. These are the `inactive` and `isolate` tests.

The remaining first-stage local charts are the exact `single`, `full`,
`joint`, `armP`, `armQ`, `wing` and four-junction `flip` tests of 1402.
Their analytic dependencies are specified there, including the seven-center
formulation of 1378 and the local charts of 1374/1399. Every call checks the
complete high-pair list on its selected hull letters and all required
occupied junctions. Any continuation has its other center outside the
word. The `full` perimeter argument still has ten supported sites and the
same two disjoint boundary chains. These charts impose no requirement
on the total number of marks or on the positions of the four singles.

| First-stage outcome | Count |
|---|---:|
| inactive | 6,279 |
| isolate | 14,332 |
| single | 11,815 |
| full | 2,950 |
| joint | 256 |
| armQ | 431 |
| armP | 60 |
| wing | 9 |
| flip | 304 |
| unresolved by these tests | 512 |

## Localization and the final 120 certificates

Use the general gap-localization lemma of
[1405](../n19-h9-four-second-pairs-seven-center-gap-localization-1405/theorem.md),
not its four-mark census. A noncenter W whose disk fails to contain some
point of K must lie in the unique center-empty hull slot of the gap.
This includes equality at one, by perturbing the auxiliary disk while
preserving strict inequalities at the occupied junctions. Every arc retains
an actual contact because only one junction is missing.

If a hull vertex i has no diameter partner in C, then i belongs to K.
For every noncenter W outside the gap slot, neither iW=D nor iW=1
is therefore possible. The checker applies this to every i, not merely
to isolated centers. It removes **392** of the 512 rows by a diameter
pair; the subsequent mark test removes none.

In each of the remaining **120** rows the checker finds four disjoint
diameters inducing no further diameter on their eight endpoints. Their
four directions modulo pi have pairwise separation at least
2 acos(1/D), by the vector-sum bound using cross distances at most one.
Thus D<=sec(pi/8), and

    p=D^2-1 <= 3-2sqrt(2) < 43/250.

The final words are exactly the following local applications from
[1407](../n19-h9-four-second-pairs-seven-center-one-label-1407/theorem.md):

* **Joint, 58.** BPFQAU has BF=PQ=D, BQ=PF=1, at most one additional
  mark AF or UQ, and center chain A,B,P,U in hull order A,B,P,U,F,Q.
  Junctions AB,BP,PU and one outer continuation into A or from U are
  occupied. The entire diameter and mark lists on these six letters
  are checked. This is the 1374 joint chart, permitting either orientation.
  F,Q need not have a spoke used by this chart.
* **Opposed, 62.** ABPFQ has BF=PQ=D, BQ=PF=1, with AF optionally
  marked. A,B,P and F,Q are consecutive-center chains. AB,BP,FQ and
  a continuation into A, from P, into F or from Q are occupied.
  Use the enlarged `opposed` chart of 1399 with p<=43/250, not the
  smaller 1/6 clip or the extra condition of the separate gapQ chart.
  Its induced matching need not consist entirely of centers: only
  the diameter bound just proved is used.

Every required continuation's second center is outside the measured
word. Both local charts were already audited for precisely these inputs
in 1407. They do not use its four-mark residual list, and no added-site
chart is needed here. Every one of the 120 rows has a witness, so s=16
is impossible.

The remaining s=15 possibilities follow from s=10-t+j and j<=7.
They are exactly the three rows in the theorem. No strict-gap conclusion,
minimum ledger or exclusion of those rows is claimed.

## Replay and provenance

Run Python 3 with assertions enabled:

    python3 verify.py | diff -u receipt.txt -
    python3 verify.py --ledger

The checker generates the five-mark input from scratch. It does not read
an earlier residual receipt. Its first-stage functions are the 1402
incidence checker with mark cardinality changed from four to five; the
last functions restate only the joint/opposed tests of 1407. The optional
ledger prints all 120 final words and their explicit induced matchings.
All prior local interval certificates are dependencies rather than new
searches. The mark-free 1377 checker was separately cold-replayed against
its published receipt during this work; the new receipt concerns s=16.
