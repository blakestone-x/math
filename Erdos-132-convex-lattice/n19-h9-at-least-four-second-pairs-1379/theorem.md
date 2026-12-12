# Nine hull vertices require at least four second-distance hull pairs

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices, at least four
pairs of those vertices have the second-largest distance.

Normalize that distance to one and write D>1 for the diameter.
Write H for the strict hull vertices and I for the other sites.
A unit pair from H to I is a spoke, and C consists of the members
of H with spokes.

## Full occupancy and diameter partners

Here is the disk argument of
[1375](../n19-h8-at-least-three-second-pairs-1375/theorem.md)
in a form not requiring an ambient matching or eight vertices.
Suppose the intersection K of the closed unit disks at C has
interior and its boundary consists of circular arcs shorter than
semicircles, with all their endpoints in I. Then
```
               K ⊆ closed unit disk at T     for every T in H−C.
```
Every endpoint is at distance at most one from T, since a
diameter endpoint must be a strict hull vertex. On the unit circle
at S in C the allowed directions u for T's disk satisfy
`u·(T−S) ≥ |T−S|²/2`. Since T differs from S this condition,
when it contains two distinct endpoints, describes a single arc
shorter than a semicircle. Hence it contains the shorter arc
between those endpoints, so every boundary arc lies in T's disk.
Convexity gives the inclusion.

Consequently **every diameter-active hull vertex has a diameter
partner in C**. Otherwise it belongs to K, so is also within one
of every member of H−C, a contradiction. In particular the
diameter graph induced by C has minimum degree at least one:
each S in C is active, since without a diameter partner the
inner end of a spoke from S would be a farthest site from S.
A farthest site must be a strict hull vertex by strict convexity
of squared distance.

## Excluding seven centers

Consider the fully supported seven-center row with three unit hull
pairs and seventeen spokes. All seven junctions are occupied and
the preceding hypotheses hold by the cyclic disk argument of
[1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md).
The induced diameter graph on C has maximum degree at most two
by the [fan bound](../n19-h6-diameter-fan-1198/theorem.md).
Indeed any intermediate diameter partner in radial order has no
spoke, so three **center** partners are impossible even though a
vertex could have other diameter partners in H−C.
Since seven is odd it must have a vertex P of degree two.

Its neighbors X,Y are consecutive on the center polygon. Indeed
a center Z strictly between X,Y on the chain avoiding P would
need a diameter partner in C. A chord from Z meeting both PX and
PY can only go to P: by convexity the terminal vertex must lie
on the closed chain from P to X avoiding Y and on the closed
chain from Y to P avoiding X. Disjoint diameters necessarily cross
by strict diagonal sum. A third diameter from P to a center
violates the fan bound.

By the [strict-cone exclusion](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md)
the flank XY has length one. But no side of this **center polygon**
can have length one. For any diameter in C disjoint from that
side, the four endpoints form a strictly convex quadrilateral
with opposite sides of lengths D and one. Its diagonals sum to
more than D+1 by strict triangle inequalities at their crossing.
Both must therefore be diameters. Writing N for diameter neighbors
within C, the endpoints of **every** center diameter now lie in
`{X,Y} ∪ N(X) ∪ N(Y)`, a set of at most six vertices. This
contradicts minimum degree one on seven vertices.

Thus this step uses the strict-cone theorem of 1377, including
its ledger, but none of the additional masks or interval tests
of [1378](../n19-h9-three-second-pair-seven-center-matching-reduction-1378/theorem.md).
As an alternative check, the empty flank set on all 1,864
pre-interval labels in 1378 would already make the induced
maximum degree one, impossible here. Its final three-edge
matching likewise leaves a center with no center partner.

## Accounting for every occupancy

[1358](../n19-h9-two-second-pair-complete-1358/theorem.md) gives
at least three unit hull pairs. Exactly three would force seventeen
spokes by 1360. With t unsupported sites of I, j occupied junctions
and c centers, the two-spoke bound gives
```
              17 = 10−t+j ≤ 2(10−t),        j ≤ c ≤ 9.
```
Hence t≤1. For t=1, j=8 and the two choices c=9,8 are excluded by
[1369](../n19-h9-three-second-pair-nine-center-one-unsupported-excluded-1369/theorem.md)
and [1372](../n19-h9-three-second-pair-eight-center-one-unsupported-excluded-1372/theorem.md)
respectively. For t=0, j=7 and c=9,8 are excluded by
[1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md)
and [1374](../n19-h9-three-second-pair-eight-center-complete-1374/theorem.md).
The seven-center argument removes the last choice, proving the
theorem. Neither the four-pair branch nor the full nine-hull
case is excluded here.
