# Three unsupported sites require a singly marked noncenter

**Theorem.** Assume an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132, with nine strict hull
vertices, eight centers, thirteen spokes and three unsupported
nonvertices. The sole noncenter T must have exactly one mark,
that is, one unit contact to another hull vertex in units of
the second distance. This does not exclude that case.

Together with [1538](../n19-h9-eight-centers-weak-gap-at-most-three-junctions-1538/theorem.md),
[1544](../n19-h9-eight-centers-thirteen-spokes-no-one-unsupported-1544/theorem.md)
and [1551](../n19-h9-eight-centers-thirteen-spokes-no-two-unsupported-1551/theorem.md),
this leaves the fully supported weak gap and the present
singly marked strict-gap case at thirteen spokes. There
cannot be four or more unsupported nonvertices since the
other six would have at most twelve spokes.

## Input

Use the notation of 1551. By
[1547](../n19-h9-eight-centers-thirteen-spokes-unsupported-inactive-noncenter-1547/theorem.md)
T=8 in cyclic hull H=0,…,8 is inactive in the diameter graph
G. The other vertices C=0,…,7 are centers, all active. Write
N for diameter neighborhoods and U for the complete unit
hull pairs (marks), of size seven through ten. We have
D<1.155 and minimum m<w(1)<.176, for diameter D and

    w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).

There are seven supported nonvertices Y at six junctions
and one open-arc single in the center unit-disk intersection
K. All distances among Y union {T} are low, below one.
There are only seven low lengths, in [1/128,1).

At most ten minimum pairs touch the three unsupported sites
by [1502](../n19-h9-eight-centers-fourteen-spokes-no-three-unsupported-1502/theorem.md).
Its proof explicitly allows an inactive T and requires just
one support per neighboring Y-site; the angular hypotheses
are unchanged. At least ten minimum pairs must remain
within H union Y.

Write q for the number of marks at T. The possibilities are
0,1,2 since T belongs to K and the eight positive arcs
have only consecutive double contacts. Test only q=0,2.
When q=0 let I=Y. Otherwise add T to form I, treating it
as its actual junction at its two mark partners; these
centers still have contacts in Y. For minimum pairs write
M within C, L between C and I, R within I. Put E=M union
L union R. At q=0, T has at most three other minima within
H union Y by the open inward semicircle. Thus

| q | Sites in I | Junctions | Singles | Lower bound for edge count in E |
|---:|---:|---:|---:|---:|
| 0 | 7 | 6 | 1 | 7 |
| 2 | 8 | 7 | 1 | 10 |

The polygon I is strictly convex with minimum pairs only
on sides by the support-normal argument of 1551. Also M
uses at most two eligible hinges (hull sides at leaves
with identical singleton neighborhoods), and none at
q=0 by the graph and mark count there. L is a matching.
These local tests do not require a mixed edge.

## Excluding a complete cycle of minimum sides

Here we cannot initially assume L nonempty or D≤1+m.
Take the center O of a smallest enclosing disk of C,
of radius at most D/sqrt(3) by Jung's inequality. Indeed
O is in the convex hull of its extremal sites; either two
are opposite or among three surrounding O two make a
central angle of at least 120°. Thus K contains the disk
about O of radius r=1−D/sqrt(3)>.33.

Suppose all polygon sides have length m. At each polygon
vertex P choose a contact normal P−A from a supporting
center A. The chosen normals are in cyclic boundary order.
For consecutive sites P,Q the normals have length
of their vector difference at most D+m<sqrt(2), so
the smaller normal turn is below 90°. It must go along
the portion from P to Q with no intervening polygon site:
any intervening site would subtend PQ at more than 90°
by the short-turn argument of
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md),
impossible for a minimum pair.

In coordinates about O, P projects to at least r on its
own unit normal, likewise Q. Hence their midpoint projects
to at least r−m/2 on **both** directions, and therefore
on every direction between them: the intermediate unit
vector is a nonnegative combination with coefficient sum
at least one. These turns cover the normal circle. So
the polygon contains the disk of radius r−m/2 about O,
by support half-planes. Its perimeter would be at least
2π(r−m/2) by the width formula, exceeding 8m since
r>.33 and m<.176. This contradiction proves the loss
of at least one side.

The table now forces a mixed edge at both q values,
so D≤1+m by comparison with a diameter partner.

## Local screening

Use the following tests from 1551 with their stated
geometric hypotheses, not its two-unsupported counts.

* The same 65 inactive-T graphs give D<1.144 by direction
  packing with m≥D−1. Minimum paths must use at least
  d=8 steps to span a diameter and d−1 to span a unit.
  Raise d to nine on profile (2,3,3) when a pivot flank
  in M is occupied. If only one side is absent and all
  centers are mixed, a middle site of the resulting
  path on I lies within four steps of its support's
  target, impossible.
* Every mixed target has its supports among its source's
  partners. A pivot (two partners) using a mixed edge has
  w(h)≤m for its flank length h, the distance between
  the partners. An occupied pivot (flank junction in I)
  has w(h)≥m, and can use only its own junction. If
  any occupied flank is in M then all mixed pivot flanks
  belong to M, by the same strict-increase argument.
* Forbid the same three kinds of sides as in 1551.
  For two mixed targets sharing support P, forbid their
  side when both are doubles or when one is a double and
  P is an occupied pivot. Also forbid a side between
  targets of two ends of a hinge in M when some mixed
  pivot's flank is outside M. These are the Share, short
  chord and rhombus tests, depending only on those local
  contacts, the forest, the bounds on D,m and w above.
* Use the local span losses as in 1551. An arc without
  a single requires a missing side touching it if its
  center has a nonpivot partner, or is an occupied pivot
  with a mixed pivot partner. At an arc with one single
  require this if its center is an occupied pivot with
  two nonpivot partners or with a nonpivot and a mixed
  pivot partner. Now D≤1+m, D<1.19656 and the strict
  gap are available. No side touches more than two arcs
  as each center has a contact.
* At q=0 and exactly seven edges in E, T needs three
  additional minima. Use the 1551 middle-ray insertion
  test: one unused center u outside the occupied pivots
  and both ends of a missing I side. At least one end
  must have every support in N(u); repeat the path test
  after inserting all three edges. This uses only the
  three rays, the exposing normal at T, the strict cone
  and the polygon side rule with T adjoined. Seven
  rather than eight sites before insertion do not change
  these tests.

## An eight-vertex path near a regular nonagon

Suppose a simple diameter path V₀,…,V₇ through C has
all five third-step chords and both sixth-step chords
marked. The six internal angles between incident diameter
rays alternate a,b,a,b,a,b. Indeed all are in (0,π/3),
consecutive turns on the path have common sign by crossing,
and the normalized squared third-step chords are
3−2 cos a−2 cos b+2 cos(a+b), strictly decreasing in
each variable, as in
[1540](../n19-h9-eight-centers-thirteen-spokes-one-unsupported-inactive-noncenter-1540/theorem.md).
Summing triples of two-step vectors gives sixth-step
lengths 2DK sin(a/2) and 2DK sin(b/2), where
K=1+2 cos(a+b)>0. Hence a=b.

The path therefore lies on a circle of radius
ρ=D/(2 cos(a/2)), with constant signed central step
of magnitude π−a. Comparing the third and sixth chords
gives cos(3a/2)=sin(3a), since 0<3a<π. Division by
cos(3a/2)>0 yields sin(3a/2)=1/2 and a=π/9.
Thus C comprises eight of the nine vertices of a
regular nonagon of radius ρ=1/sqrt(3). No claim is
made about T's position.

At least five of the six Y junctions are from *actual*
regular-neighbor pairs: only one consecutive pair of
C crosses the deleted regular vertex. Each such unit
intersection must be the inward choice. The outward
one projects beyond one on the ray through the midpoint
of the supporting centers, since its radial coordinate
is ρ cos(π/9)+sqrt(1−ρ² sin²(π/9))>1. Some remaining
center has negative projection there. The inward choices
are the regular double sites of
[1485](../n19-h9-nine-centers-twelve-spokes-noncyclic-1485/theorem.md),
on distinct vertex rays at radius
sqrt(1−ρ² sin²(π/9))−ρ cos(π/9).

Both low center-center steps 1 and 2 of the regular
nonagon still occur. Among our at least five doubles
choose one whose same-ray center was not deleted.
Its center distances at circular steps 0 through 3
all occur since each positive step has two potential
centers. Finally distances from that double to the
others realize at least two distinct circular steps,
with at most two sites per step. These give at least
eight different low lengths: the squared values lie
within .001 of the disjoint entries of the table in 1485,

    center pairs        .156 .551
    double to center    .019 .138 .437 .778
    double pairs        .090 .317 .575 .743   (at least two).

This is impossible.

## Remaining certificates and replay

Use Python 3.10+ with assertions enabled:

    python3 -B scan.py | diff -u receipt.txt -

The scan is the 1551 enumeration at the two table rows:
all inactive-T graphs, complete 7–10 mark sets subject
to diagonal, radial and consecutive-support tests, all
vacancies and single positions, hinge subsets, permitted
mixed matchings and side subsets meeting the bounds.
At q=2 require T's junction in I and other contacts at
both its supports. Sites of I are indexed from 9 with
the single before its arc's outgoing junction; a marked
T has only its polygon index in the minimum graph.

| q | Trials after side bans | Span | Initial paths | Final with marks and insertion |
|---:|---:|---:|---:|---:|
| 0 | 2128392 | 48704 | 33072 | 7168 |
| 2 | 147842 | 412 | 230 | 1718 |

The initial paths check diameters and I contacts, then
also check all marks within C and insertion when required.
The final assignments have the following witnesses.

| q | Hinge | Opposite | Turn | Rank | Path above | armQ | armP | single | flip |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 1360 | 2448 | 3296 | 64 | 0 | 0 | 0 |
| 2 | 946 | 398 | 168 | 172 | 0 | 0 | 22 | 6 | 6 |

Hinge, Opposite and Turn use the exact incidence checks
of 1551. Rank uses the five-vertex diameter path of 1547:
its three internal pivots use doubles, at least one
third-step chord is marked, and a mixed double has a
minimum neighbor in I sharing a support. The same
eight-length chain applies because all five path
letters are centers and every I site is low to all
other I sites and its nonsupporting centers.

The final four tests use the local charts of
[1504](../n19-h9-eight-centers-fourteen-spokes-no-two-unsupported-1504/theorem.md).
For clarity these are the exact calls up to reflection,
writing J for available junctions. Within each word no
other diameter or mark is allowed.

* armP, armQ: word BPFQX in cyclic order BPXFQ.
  Diameters BF,PQ,BX, marks BQ,PF. Require BP,FQ in
  J and the next outside junction at P or Q respectively.
* single: cyclic ABPFQ, diameters BF,PQ, mark BQ,
  optionally AF. Require AB,BP,FQ in J and a junction
  to an outside center following P or preceding F.
* flip: cyclic BPUFQ, diameters BF,PQ, mark BQ,
  optionally UQ. Require BP,PU,FQ in J and the outside
  junction preceding F.

Only center letters and actual occupied junctions are
used, never T as a measured hull letter. If T supplies
a junction it satisfies those same low-distance tests.
No chart here uses a ten-site perimeter bound. With
--ledger the script prints q, G, marks, vacancies,
single, M, L, R, d, witness and its letters or indices
as in 1551 and 1547. Edge strings use digit pairs.
