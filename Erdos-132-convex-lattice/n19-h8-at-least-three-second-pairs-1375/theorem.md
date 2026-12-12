# At least three second-length hull pairs at eight active vertices

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with eight strict hull vertices
all incident with diameter pairs, at least three hull pairs
have the second-largest length.

More precisely, if exactly eighteen pairs at that length join
a hull vertex to another site outside the strict vertex set,
there is exactly one unsupported site outside that set and the
diameters form a matching. The eighteen-spoke row itself is not
excluded when at least three hull pairs have the second length.

## Full occupancy absorbs a missing center

Normalize the second length to 1. Let H denote the strict hull
vertices and I the other eleven sites. A spoke is a unit pair
from H to I. Write C for the hull vertices with spokes, and
K for the intersection of their closed unit disks. In the
eighteen-spoke setting there are at least seven double contacts,
since each I-site has at most two spokes by the
[local bound](../second-distance-local-degree2-1030/README.md).
At least three centers are needed since two circles meet in
at most two points. No I-site can be farthest from another
site, so all distances to I are at most one. In particular
K contains I, which is noncollinear since eleven collinear
points would give at least ten lengths.

For clarity, the boundary description of
[1355](../n19-h8-eight-active-nineteen-spoke-matching-1355/theorem.md)
applies without full support. Each unit circle about a center S
contributes the intersection of its restrictions by the other
disks. These restrictions are closed arcs shorter than a
semicircle, by the dot-product formula below; their intersection
is connected by short-arc convexity and contains at least
one I-site by definition of C. No two centers are at distance
two since K has interior. Thus intersections of distinct
boundary circles are transverse, and a singleton contribution
would require at least two other circles tight at that I-site,
contrary to the local bound. Every arc is therefore positive.
Every boundary point lies on at least one such circle; the
arcs cover the simple closed boundary with disjoint relative
interiors, and meet only at shared endpoints. This gives
exactly |C| junctions, with no additional isolated boundary
points. Every double contact is one of these junctions.

Suppose now that all junctions are occupied, so each is in I.

For any hull vertex T outside C we claim
```
                       K ⊆ closed unit disk at T.
```
Indeed each junction is at most one from T since no diameter pair
touches I. A boundary arc with center S has both endpoints
in T's disk. The part of the unit circle about S within that
disk is a single arc shorter than a semicircle: for |v|=1
the condition is v·(T−S)≥|T−S|²/2, with S≠T. This arc
therefore contains the shorter circular arc between the
two endpoints, which is the entire boundary arc in question.
All of the boundary of K is in T's disk, hence so is K by
convexity.

In particular if the diameters are a perfect matching, such
a T is impossible: its unique diameter partner U is at distance
at most one from every center, since U's only diameter partner
is T (and the distance to U itself is zero).
Thus U lies in K but its distance to T exceeds one.

## Combining the reductions

At eighteen spokes the [matching theorem](../n19-h8-eighteen-spoke-matching-forced-1370/theorem.md)
forces a perfect matching. If t sites in I have no spoke,
the [contact count](../n19-h8-eight-active-nineteen-spoke-matching-1355/theorem.md)
gives 7+t double contacts and hence 7+t occupied junctions
among at most eight. In particular t≤1. At t=0 there are
seven occupied junctions. Eight centers would give a
[single missing junction](../n19-h8-eighteen-spoke-eight-center-full-support-excluded-1373/theorem.md), already excluded.
Seven centers would have all their junctions occupied and
one missing center, impossible by the argument above.
Thus t=1, with all eight centers and junctions used.

Finally the [spoke bound](../n19-h8-eight-active-nineteen-spokes-excluded-1357/theorem.md)
gives at most eighteen spokes, whereas the second length must
occur on at least twenty pairs and there is no unit pair
within I. Fewer than three unit pairs within H would require
exactly two such pairs and eighteen spokes. But the matching
with t=1 and exactly two hull unit pairs is excluded by the
[first row of the two-mark test](../n19-h8-two-second-pair-eighteen-spoke-matching-1365/theorem.md).
This proves the theorem, without excluding larger hull-pair counts.

