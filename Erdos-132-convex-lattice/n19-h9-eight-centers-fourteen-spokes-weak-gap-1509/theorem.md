# Six singles: forced separation along a path of minimum sides

**Theorem.** In an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 with nine strict hull
vertices, eight centers and fourteen spokes, the minimum m
and diameter D in second-length units must satisfy

    m ≥ w(1),       w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).

In particular all pivot flanks are vacant. This excludes
the **strict gap** only; the weak-gap row remains open here.

By [1508](../n19-h9-eight-centers-fourteen-spokes-all-supported-1508/theorem.md)
the ten sites Y outside the strict hull are supported by the
eight centers, four at junctions and six singles on open arcs.
All their mutual distances are below one. Use cyclic hull
labels H=0,…,8; T=8 has no unit contacts to Y, whereas each
center C=0,…,7 has at least one. Write G for the diameter
graph, N for its neighborhoods, A for the active vertices
(including C), B for the pivots with two partners in C.
The two center partners form a flank of length h<1.
Its junction, if occupied, lies at w(h) from the pivot;
w is strictly increasing. All 214 diameter graphs from
1504 give D<1.155.

## Accounting and the graph census

Suppose m<w(1), so D²−1>m²+sqrt(3)m and m<.176.
Let J=Y for active T, and J=Y union {T} otherwise.
Use the **full-support minimum accounting** of
[1437](../n19-h9-five-second-pairs-eight-center-fifteen-spokes-1437/theorem.md),
before its five-single count. In particular:

* Within A the minimum pairs M are hinges: hull sides
  joining vertices with identical singleton diameter neighborhoods.
  Within J they are polygon sides. The minimum pairs between
  A and J are a matching. For pairs to Y this uses 1434
  with no diameter triangles or four-cycles and a center on
  each open chain between diameter ends. For inactive T it
  uses the same strict cone at the active vertex and the
  inward semicircle test at T as in 1437. Every support of
  a mixed Y-target is a diameter partner of its source.
  A pivot targeting a double uses its own flank junction;
  a leaf targeting Y needs a single at its partner.
* Write k=|M|, r for the number of active vertices not
  matched into J, and L for the number of missing minimum
  sides in J. Twenty minima require r+L≤k−1 since
  |A|+|J|=19. Also L≥1 by the full-support argument
  from 1396 used in 1437, which requires the ten- or
  eleven-point polygon, strict gap, diameter graph and
  a hinge (already forced by the count), not the number
  of singles. Thus 2≤k≤3.

The checker uses exactly the graph generator of 1437.
It takes increasing diameter lists with crossing disjoint
edges, all centers active, at most two center partners at
each vertex, and only T allowed intermediate in a radial
diameter fan. Take every subset of at least two eligible
hinges, verifying k≤3. With active T require 6+|B|≥11−k,
since only six mixed targets can be singles. At most k−2
vertices can have T as sole partner since these cannot
use a mixed target.

| T | k | Before filters | After | Shape used below |
|---|---:|---:|---:|---|
| inactive | 2 | 12 | 12 | two three-vertex paths and an edge |
| active | 3 | 16 | 12 | four with a three-leaf star, eight with three three-vertex paths |
| active | 2 | 54 | 6 | four pivots with two adjacent in G on C |

These are graph-hinge assignments, not realizations.
No unit hull pair data are used.

## The paths and the star

For inactive T we have r=0,L=1. At most one of the
eight distinct mixed targets is T, so at least one of
the two pivots uses a double. Both flanks are in M.
For active T with k=3 at least eight active vertices
are matched; since there are only two pivots, exactly
eight are matched and both pivots use doubles. Thus
r=1,L=1. In the four star cases, one flank belongs to M
and the other is 07 with 08,78 in M and all three
vertices at diameter distance from the same hub. But 8
is intermediate between 7 and 0 in the hub's radial fan
of angular width below π. Hence 07 is longer than m,
contradicting equal w at the two flanks.

In the remaining path cases all pivot flanks are in M.
In particular m=w(m). There are three components in G:
either two three-vertex paths and an edge, or three
three-vertex paths. The numerical path bound of 1414
applies to both. To see this, order the unoriented
diameter directions modulo π. Edges from distinct
components make line angle at least δ=2 acos(1/D),
since the sum of their length-D vectors oriented at
the acute or right angle is a sum of two vectors of
length at most one. Edges in one component make line
angle 2 asin(m/(2D))≥m/D because the path ends form a
hinge. There are at least three cyclic gaps between
components. If D≥1.14 then δ>1 (cos(1/2)>1/1.14 by
the alternating series), so all the remaining gaps,
at least two, are at least m/D. Using m≥D−1 from a
mixed minimum to Y gives

    π ≥ 3δ+2m/D > 3+2·.14/1.14 > 22/7,

a contradiction. Rationalizing w(m) now gives

    m ≤ (D−1)/sqrt(1−m²/4) < 1.01(D−1),
    D/m>8,     1/m>7.

Here we used m<.176 and decrease of D/(D−1).
Consequently minimum paths to span a diameter need
at least nine edges; those spanning a unit need eight.

Exactly one polygon side is missing. Index the resulting
minimum path in J from zero. Any matched diameter partners
must have target indices differing by at least seven, by
joining their targets along this path and adding the two
mixed edges.

* For inactive T, the path has indices 0 to 10.
  All eight active vertices are matched, so each target
  has some other at least seven indices away. They
  occupy precisely 0 through 3 and 7 through 10. At
  least two sites among positions 4,5,6 belong to Y.
  Each needs a support whose own target is at least
  seven indices from it, since a unit path needs eight
  edges including the support's mixed edge. There is
  no such index.
* For active T the path has indices 0 to 9. The
  four middle sites at indices 3 through 6 cannot
  have a matched support by the same unit path bound.
  Thus all four are singles at the sole unmatched
  vertex. But all six singles are used, and only
  diameter partners of that vertex can target them.
  It has degree at most two, impossible.

## Two hinges with active T

Now k=2 gives r=0,L=1. All nine active vertices
are matched to Y. The checker verifies four pivots
with four distinct flanks. Two center pivots are
adjacent in G. Moreover either some flank belongs
to M, or 08,78 belong to M and 07 is a flank.

First suppose all four pivot targets are doubles.
Their common flank length h satisfies h≤2m by
the preceding alternatives. As in 1437, at the
adjacent center pivots take the center-diameter
path across their common edge. Its outer diameters
are disjoint by absence of triangles. Each pivot
turn between its two center rays is
β=2 asin(h/(2D)); thus the outer line angle is
at most 2β. It is at least 2 acos((D+1)/(2D)):
the sum of the oriented diameters is a sum of
two connecting vectors, at most one a diameter
by crossing. Hence

    h² ≥ D(D−1) > sqrt(3)m/2 > 4m²,

where D>1+sqrt(3)m/2 follows from the strict gap.
This is impossible.

Thus exactly three targets are doubles and all
six singles are used. Take either hinge uv with
common diameter partner O. The two leaf targets
must be singles on O's arc, so O is a center.
These targets are **consecutive** on the arc.
Indeed for every single W on this arc its matched
source i has Oi=D, iW=m, OW=1. The point Q one
unit along Oi satisfies

    D·QW² = m²−(D−1)² < m²/4.

Thus the ray Oi differs from OW by less than
2 asin(m/4), below half of 2 asin(m/2), the
minimum angular separation of two such singles.
The rays to the singles lie on a short arc and
span less than π/3 since their pair distances
are below one. Enlarging the interval by the
stated errors still leaves width below π.
In particular an intervening single would give
a hull vertex with ray strictly between Ou and
Ov, impossible for the hull side uv. No junction
is interior to the arc.

The two distinct hinges therefore give two
distinct polygon sides between their mixed
targets. At least one has length m since L=1.
That hinge and its target side form the chord
rhombus of 1508: all four sides have length m,
and the opposite m-chords are on concentric
circles of radii D and one about O. Their parallel
midpoints differ in radial height by m, so w(m)=m.
This argument uses no inactivity of T: both
targets here are actual Y-sites. Now every pivot,
being matched to a point in the partner disks,
has w(h)≤m and therefore flank length h=m.
This puts four distinct flanks in M, contrary
to k=2. The strict gap is excluded.

## Replay

With assertions enabled under Python 3.10+:

    python3 -B verify.py --ledger | diff -u receipt.txt -

The thirty lines give T status, diameter and
hinge lists in digit pairs, and the list of
pivots. The summary uses True for active T.
