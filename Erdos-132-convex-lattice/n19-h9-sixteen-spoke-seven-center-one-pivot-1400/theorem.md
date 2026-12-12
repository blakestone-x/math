# Sixteen spokes and seven centers: all diameter forks need the one missing junction

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132, suppose there are nine strict hull vertices,
sixteen spokes at the second length and seven centers. Normalize the
second length to one; write D for the diameter and m for the minimum.
Then all ten sites outside the strict hull vertices are supported,
there is exactly one missing junction, and
```
                     D²−1 ≤ m²+sqrt(3)m.
```
At most **one** hull vertex has two diameter partners among the seven
centers. If such a pivot exists, its two center partners must be the
gap pair, i.e. the two centers at that missing junction.

Consequently the diameter graph induced on the centers either has
an isolated vertex or consists of a three-vertex path and two
independent edges. In the latter case the two ends of the path
are the gap pair. In particular this latter case is forced with
two diameter-inactive hull vertices.

This is a necessary restriction, not an exclusion. No exact number
of second-length hull pairs is assumed.

## The strict-cone inputs

Write H for the nine strict hull vertices and C for the seven
centers (vertices with spokes). By
[1385](../n19-h9-sixteen-spoke-seven-center-one-unsupported-excluded-1385/theorem.md)
all ten other sites are supported. Six are double contacts and
four singles, so six of the seven successive junctions of the
unit disks centered at C are occupied and one is missing.

Every center has a diameter partner: otherwise its spoke would
make a site outside H a farthest point, impossible by strict
convexity of squared distance. Hence at most two hull vertices
are inactive. Use
[1388](../n19-h9-sixteen-spoke-seven-center-full-support-strict-cone-excluded-1388/theorem.md)
for zero inactive vertices,
[1397](../n19-h9-sixteen-spoke-seven-center-one-inactive-strict-cone-1397/theorem.md)
for one and the companion *One missing junction and two inactive
hull vertices: the strict cone is impossible* for two. These give
the displayed inequality in every case. Their common diameter
graph setup also gives that the two center partners of any pivot
are consecutive in center order. Indeed the intermediate positions
in a radial diameter list cannot be centers by the
[fan bound](../n19-h6-diameter-fan-1198/theorem.md), so no hull vertex
has three center partners. For a pivot P with partners X,Y in C,
a center on the open chain XY avoiding P could only have a diameter
to P by crossing both PX and PY, a forbidden third partner.

By the same strict-cone inputs, if the junction of X,Y is occupied
then XY=1. Equivalently their intersection contact would otherwise
have distance
```
             sqrt(D²−XY²/4)−sqrt(1−XY²/4)
               < sqrt(D²−1/4)−sqrt(3)/2 ≤ m
```
from P.

## A marked flank cannot be occupied

Suppose now XY=1 for a pivot as above. Let N_C(W) denote the
diameter neighbors of W in C, and set
```
               S = {X,Y} ∪ N_C(X) ∪ N_C(Y).
```
We claim that every center endpoint of **every** diameter belongs
to S. A diameter incident to X or Y satisfies this immediately.
Take a disjoint diameter UV.

* If UV does not cross XY, the two segments are opposite sides
  of the strictly convex quadrilateral of their ends. Its
  diagonals sum to more than D+1 by strict triangle inequalities
  at their crossing. Since the only length above one is D, both
  diagonals are diameters. Each of U,V is thus a diameter partner
  of X or Y.
* Otherwise name the endpoint on the open chain XY avoiding P
  as U. It is not in C. The other endpoint must be P: if V were
  strictly between Y and P on the complementary chain it could
  not meet PX, and if strictly between P and X it could not meet
  PY. Disjoint diameters always cross by the same strict diagonal
  sum. If P belongs to C it is already in S as a partner of X;
  if P does not, this diameter contributes no center endpoint.

Diameters between two noncenters cause no issue: neither endpoint
is being counted. All centers are active, so C⊆S. Yet |S|≤6 by
the fan bound, a contradiction. Thus no pivot flank has length
one; in particular none can be occupied.

Only the gap pair remains available, and two distinct pivots cannot
share it. Otherwise the two pivots and their two partners form a
diameter four-cycle, impossible since its two opposite pairs of
edges would both have to cross. Hence there is at most one pivot
even counting pivots outside C.

Within C all degrees are at most two and at most one degree is
two. If there is no isolated vertex, odd order forces one degree
two and six degree one. This gives exactly the claimed components.
When both noncenters are inactive every diameter partner of a
center is in C, proving the last assertion.
