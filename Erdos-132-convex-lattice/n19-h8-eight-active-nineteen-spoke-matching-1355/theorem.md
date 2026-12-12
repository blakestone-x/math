# All eight hull sites active: nineteen spokes preclude a branching diameter

**Theorem.** Suppose a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 has eight strict hull vertices, each incident to
a diameter pair. A spoke joins a hull vertex to any of the other
eleven sites at the second-largest length. There are at most nineteen
spokes. **At nineteen spokes the diameters must form a matching.**
This statement does not exclude that matching or treat fewer spokes.

Normalize the second length to 1, the diameter D>1 and minimum m.
Let H be the hull vertices and I the eleven other sites. All lengths
except D occur at least twenty times. The distances to I are at most
1 and those inside I are below 1 by the farthest-point criterion.
Each I-site has at most two spokes by the
[local degree theorem](../second-distance-local-degree2-1030/README.md).

## Full occupancy

Assume at least nineteen spokes. At least eight members of I
have two, hence at least three centers are needed since two
circles meet in at most two points. The
[cyclic contact argument](../n19-h9-at-least-two-second-pairs-1325/theorem.md)
applies to the c hull centers with spokes. The disk intersection
contains the noncollinear I (eleven collinear points have at least
ten lengths). Each center contributes a positive short arc in cyclic
center order and every double is a junction. For example, a singleton
arc would be a contact at which at least two further circles are
tight, contradicting the local bound. Thus at most 11+c<=19 spokes
occur. Equality forces all eight centers in use, all eight junctions
occupied and three further single contacts on open arcs. Every
site of I is strict in its own convex hull, since a supporting
disk touches it. The eleven sites occur in boundary order and
```
          0 < m < π/11 < 2/7
```
by the perimeter bound of π times the inner diameter.

By the [fan bound](../n19-h6-diameter-fan-1198/theorem.md)
the diameter graph has degrees one or two, since a middle
diameter neighbor cannot have a spoke. Its disjoint edges
cross. It has no cycle: any cycle would have odd size and
no disjoint edge could cross every edge of that cycle, while
all eight sites are active and degrees are at most two.
Thus all components are paths on at least two vertices.

There is no diameter hull side, since every diameter would
then touch an endpoint of that side, incompatible with the
degree bound and eight active vertices. Nor is a hull side
AB unit: by the strict diagonal-sum test each diameter
disjoint from AB would force both corresponding diagonals
to be diameters. This accounts for at most six active
vertices including A,B. Finally the two diameter neighbors
of any degree-two vertex are consecutive on the hull.
Indeed any vertex strictly between the neighbors on the
boundary chain avoiding their common partner would have
to join that partner at D to meet or cross both edges,
impossible by degree two.

## Consequences of one degree-two vertex

Suppose there is a degree-two vertex. We use only the local
estimates of the
[nine-hull endpoint test](../n19-h9-two-second-pair-endpoint-reduction-1329/theorem.md),
not its occupancy or path counts. Its hypotheses hold:
the diameter neighbors are consecutive with separation h<1,
their common junction is occupied, and m<2/7 is below the
bound used there. In particular, comparing the distances to
the midpoint of that flank gives
```
 m <= sqrt(D²−h²/4)−sqrt(1−h²/4) < sqrt(D²−1/4)−sqrt(3)/2,
 p=D²−1 > m²+sqrt(3)m,       mD<p.
```
The consequences we need are:

* Each hull site has at most one mixed minimum neighbor
  (in I), by the open 30-degree half-angle cone around
  any diameter ray. Every minimum within H must join the
  two ends of an isolated three-vertex diameter path. This
  is the exclusive-partner argument of 1329: two exclusive
  partners would be separated by at least
  2 sqrt(D²−1/4)−m>D, while an exclusive and a common
  partner force a diameter triangle, impossible here.
* If a diameter endpoint A (degree one) has a mixed minimum
  Y and its partner is B, then Y is a **single** supported
  either at B or at B's other diameter neighbor, if present.
  Indeed the disk margin proof of 1329 rules out each other
  center C using CA,CB<=1 and BY<=1. Its strict comparison
  sin M(1,D)>m/(2D) uses precisely the displayed bound
  on p. A cannot support Y since m<1. The two possible
  centers remaining cannot both support Y because they
  are at D, not a hull side.
* If there is a mixed minimum then D<=1+m. At a minimum
  within I choose supporting unit disks from its spokes.
  Their outward normals differ by at most D+m<=1+2m<sqrt(3),
  so the [normal test of 1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md)
  restricts inner minima to the eleven sides.

Write k for the number of minimum pairs within H; k<=2.
Without mixed minima, strict convexity gives at most three
minimum neighbors per site within I (60-degree separation
in an open semicircle), hence at most sixteen such pairs
and at most eighteen in total. With mixed minima, the
bound is k+8+11. So k>=1.

For any minimum hull pair A,F, the ends of a path A,B,F,
each mixed minimum there consumes a single on B's arc.
Indeed the other end cannot support it by 2m<1.
If both ends have mixed minima they use **different** singles.
Otherwise both A,F are at m from the same Y, forming an
equilateral triangle. B is on the perpendicular bisector of
AF, at offset sqrt(D²−m²/4) from the midpoint, and Y has
offset sqrt(3)m/2. Since BY=1, necessarily
D²−1<=m²+sqrt(3)m, a contradiction.

## Spending the three singles

If k=2, the remaining two hull sites form a single diameter
edge. Each of its endpoints with a mixed minimum must use a
single supported by the other endpoint. Thus the four path
ends and these two endpoints require **distinct** singles
whenever they have a mixed minimum. At most three can do so.
Even allowing a mixed minimum at both middle sites gives
2+5+11=18 pairs at most.

If k=1, equality at twenty requires mixed minima at every
hull site and all eleven inner sides to be minimum. The
ends of the distinguished path already use two singles.
The remaining five vertices must form a single path,
since the endpoints of each component need a single
supported in that component and only one remains.

Name the five successive vertices of this diameter path
A,B,C,E,F. The only remaining single Y must simultaneously
serve A and F. Its possible supporting centers from A are
B,C and from F are E,C, hence it is supported by C.
But A,C are consecutive on the hull, as the two neighbors
of B in the diameter graph. The corresponding junction X
between their arcs is occupied. There is no other single
on C's arc: the first two singles belong to the separate
three-vertex path. Hence X and Y are consecutive in I.
Since AX=1 and AY=m we get XY>=1−m>m, contradicting
the required minimum at that side.

This proves the matching necessity. No count of unit
pairs within H beyond the initial multiplicity bounds
was assumed.
