# The no-isolate graph on six centers must be the matching

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose there are nine strict hull vertices
and six second-length spoke centers. If every center has a diameter
partner among the centers, the induced diameter graph is a perfect
matching. In cyclic center order its edges are 03,14,25. In
particular two disjoint three-vertex stars are excluded at all
spoke and mark counts.

An **isolate** throughout means isolated in the graph induced by
the six centers. Such a vertex still has a diameter partner on
the full hull. The census below includes isolates to delimit the
theorem, not to assert that any remaining graph is realizable.

## The graph conditions

Normalize the second length to one and write D>1 for the diameter.
Among the nine strict hull vertices H the centers C are those
having a unit pair (spoke) to one of the ten other sites I.
All distances to I are at most one since a diameter endpoint
is exposed. Every center must be diameter-active: otherwise
its closed unit disk contains H, and every site of I, a nontrivial
convex combination of H, is strictly inside by strict convexity.

Disjoint diameters cross by strict diagonal sum. In a diameter fan
at a vertex P only its first and last neighbors in angular order
can belong to C, as in
[1198](../n19-h6-diameter-fan-1198/theorem.md).
Indeed an intermediate neighbor's vector from P is a positive
combination of the two end vectors, with coefficients summing to
more than one by strict convexity of the radius-D disk. The
angle is less than π and the angular order agrees with hull
order starting after P. For every Q in I, the dot products of
Q−P with the end vectors are each at least
```
                    (D²+|Q−P|²−1)/2 > 0.
```
The intermediate dot product is strictly larger than this bound,
so that neighbor cannot have a spoke.

## Census and exclusions

On six cyclic vertices enumerate all graphs of maximum degree two
(hence at most six edges) with disjoint edges crossing. Group by
the lexicographically least sorted edge list under rotations and
reversal. This gives 256 labeled graphs, 34 cyclic types.

Check extension to the full hull as in the graph stage of
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md),
without its prescribed spoke count or gap tests. Enumerate graphs
on nine cyclic vertices recursively in increasing edge order,
allowing a stop at every node and requiring each new edge to cross
all disjoint earlier edges. For the three noncenters take
0,u,v with u≤v−u≤9−v: rotations and reversal allow every permutation
of the three cyclic gaps. For each of these seven placements
require all six centers active and none intermediate in any fan;
then induce the graph on the centers and relabel in cyclic order.
This gives 4,845 graph-placement labels and 19 induced types.
The labels need not be inequivalent under stabilizers.

```
 Isolates                 0   1   2   3   4   5   6
 Induced types            4   3   6   2   3   0   1
```

The four types without isolates are:

* 02,03,13,14,25: a six-vertex path, excluded by
  [1477](../n19-h9-six-centers-diameter-path-excluded-1477/theorem.md).
* 02,03,14,25: a four-vertex path and a separate edge, excluded by
  [1514](../n19-h9-six-centers-p4-edge-excluded-1514/theorem.md).
* 02,03,14,15: two disjoint three-vertex stars. Count only marks
  (unit pairs) **between centers**.
  [1523](../n19-h9-six-centers-two-stars-at-most-one-mark-1523/theorem.md)
  gives at most one and
  [1529](../n19-h9-six-centers-two-stars-no-zero-center-marks-1529/theorem.md)
  excludes zero.
  [1530](../n19-h9-six-centers-two-stars-no-sole-cross-mark-1530/theorem.md),
  using [1524](../n19-h9-six-centers-two-stars-no-sole-hub-mark-1524/theorem.md),
  forces 25 as the sole mark.
  [1527](../n19-h9-six-centers-two-stars-no-sole-outer-mark-1527/theorem.md)
  excludes it.
* 03,14,25: the matching, the only type left without isolates.

For the exact table run with assertions enabled:
```sh
python3 -B verify.py | diff -u replay.txt -
```
Here Pk means a path on k vertices (P1 is an isolate), Ck a cycle.
A zero in the last column means no extension at the graph stage.
The three metric exclusions are separate from that stage. This
does not settle the matching, the isolate strata or the full
nineteen-point case.
