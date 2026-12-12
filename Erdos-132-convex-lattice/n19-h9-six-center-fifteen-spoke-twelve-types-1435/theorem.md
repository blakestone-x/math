# A six-center vacancy leaves twelve induced graph and gap types

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, take nine strict
hull vertices and fifteen spokes at the second length from
exactly six centers. Number just the six centers in cyclic
order. Up to cyclic shift and reflection, the induced diameter
edges and the missing junction must be in this table:
```
        diameter edges        possible gaps
        02 03 13 14           12
        02 03 14              12
        02 03 14 15           01 05 23 34
        02 03 14 25           01 05 34
        02 03 15              01
        02 13                 12
        03 14 25              01
```
In particular at most two centers are isolated in the induced
graph, and no two successive centers are at diameter distance.
This is a necessary reduction, not a realizability statement.
No count of second-length hull pairs is prescribed.

## Graphs, the gap and the projection

Normalize the second length to one. Write H for the strict
hull vertices, C for the centers, V=H−C, I for the remaining
ten sites, D for the diameter and m for the minimum. By
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
all of I is supported, five junctions of the intersection K
of the six unit disks are occupied, and there is one vacant
junction, called the gap. Every center is diameter-active.
The polygon I is strictly convex by the disks and has diameter
below one, so m<π/10<.315 by the perimeter bound.

Use labels 0,...,8 for H during the graph search. Put
V={0,u,v} with u≤v−u≤9−v; rotation and reflection allow
all permutations of three cyclic spacings. Enumerate simple
diameter graphs in increasing edge order, allowing only
crossing disjoint edges and requiring all centers active.
By the [fan bound](../n19-h6-diameter-fan-1198/theorem.md)
no vertex has more than two center partners or any center
intermediate in its diameter list. A pivot has two center
partners, its flank. These are consecutive in C: a center
on the intervening chain avoiding the pivot could have
no diameter except to the pivot by crossing, a forbidden
third center partner.

For each of the 4,845 graphs before gap localization the
checker verifies either two disjoint diameters with no
further diameter on their ends or three disjoint diameters.
The first gives D≤sqrt(2) by adding diameter vectors at
angle at most 90° and bounding the sum by two cross lengths
at most one. In the second case two lines make angle at most
60° modulo 180°. Of the opposite sides realizing the vector
sum at most one is a diameter by crossing; hence
sqrt(3)D≤D+1, also giving D≤sqrt(2).

Write N(i) for all diameter partners, S(i)=N(i)∩C. For a
gap between consecutive centers a,b, put W equal to the
noncenters strictly between them on the arc avoiding the
other centers. If T belongs to V−W, then its open unit
disk contains K by the
[gap localization lemma](../n19-h9-four-second-pairs-seven-center-gap-localization-1405/theorem.md).
Indeed T is globally exposed, every occupied junction has
distance strictly below one to T, and every positive center
arc still has an occupied end. The lemma itself requires no
particular number of centers.

Consequently **every diameter partner i of T must be a
pivot**. Otherwise if S(i) is empty then i belongs to K.
If S(i)={P}, take Z on Pi with PZ=1. For any other center
Q, iQ≤1. If PQ≤1 use convexity, and if PQ=D then
```
              ZQ²=(D−1)²+iQ²/D<1
```
since D(D−1)<1. Thus Z belongs to K but TZ≥Ti−iZ=1,
again impossible. This test does not apply to T in W.

## What an occupied flank forces

After localization there are 4,819 graph-gap pairs. The
checker verifies no diameter triangle or four-cycle in
them. It also checks that no pivot flank could be unit:
each has a disjoint noncrossing diameter against which
both diagonals would have to be diameters by strict diagonal
sum, and at least one is not. This includes pivots outside C.

Let U be the pivots whose flank is not the gap. When U
is empty the checker simply retains this pair. Otherwise
at a pivot in U with flank x<1 the occupied junction has
distance
```
      w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4) ≥ m.
```
By the two-disk projection of
[1418](../n19-h9-six-center-matching-or-two-stars-1418/theorem.md)
it is uniquely nearest in the two disks. Thus w(1)>m,
or D²−1>m²+sqrt(3)m. Use the following strict ledger only
in this case.

Let A be the active hull vertices, z=9−|A|≤3, and
J=I∪(H−A) in strictly convex order. Indeed each inactive
vertex belongs to K and is globally exposed, while I-sites
remain exposed by their disks. The local minimum arguments
of [1397](../n19-h9-sixteen-spoke-seven-center-one-inactive-strict-cone-1397/theorem.md)
and 1418 apply with the strict gap, m<.315, D+m<sqrt(3)
and the triangle and four-cycle exclusions:

* Minimum pairs M within A are hull sides with identical
  singleton diameter neighborhoods. Each active vertex
  has at most one mixed minimum (to J) by the strict
  30-degree cone.
* Minimum pairs within J involving I are sides by the
  normal test: two supporting unit normals differ by at
  most D+m at an I minimum, and an inactive vertex's
  globally exposing normal has dot product greater than
  −m with the site normal at a minimum to I.
* Within J an insertion into any nongap side of I cannot
  have a minimum diagonal to another insertion by
  [1424](../short-cap-minimum-insertion-diagonals-1424/theorem.md).
  Indeed all but one I-side correspond to one common
  short supporting arc, with chord below one. The exceptional
  side spans the vacant junction. A minimum diagonal therefore
  requires both insertions in that same gap side, with an
  insertion between them. Thus it requires z=3, and at most
  one such diagonal is possible.

If r active vertices lack a mixed minimum, the minimum needs
at least twenty pairs, giving
```
 20 ≤ |M|+|A|−r+|J|+1_{z=3},    r ≤ |M|−1+1_{z=3}.
```

## A relaxed assignment test

Try every subset M of the candidate sides, including the
empty set when the budget permits. For i in U any mixed
minimum must be its occupied flank junction by uniqueness.
If any U flank is in M, strict increase of w forces all i in U
whose flanks are not in M to miss. Count those misses;
allow every other i in U to succeed.

For i in A−U to have a minimum to I some supporting center c
must meet the following tests of
[1388](../n19-h9-sixteen-spoke-seven-center-full-support-strict-cone-excluded-1388/theorem.md):
```
       c≠i,    ic not in M,    c in N(i)∪N(v) for every v in N(i).
```
They require only the unit bound on distances from I to H,
the strict gap, and 2m<1. If ic is not a diameter then
ic>2−D by the same local angle test: cv=D for a partner v
of i, so angle civ is acute, and the mixed ray at i is within
30° of iv. The cosine rule gives 1<ic²+m·ic+m², impossible
if ic≤2−D<1−.86m since m<.315. Against any noncrossing
disjoint diameter, ic therefore requires a diameter diagonal
by strict diagonal sum (the `near` test).

Allow success when any such c exists. Otherwise i must either
miss or be paired to an inactive hull neighbor, with no reuse
of inactive vertices. These are the local tests in 1397.
Indeed for iT=m at an inactive T and a partner P of i,
angle iTP exceeds 150° by the strict gap and TP≤1. A hull
ray farther out than Ti away from TP would make a larger
obtuse angle with TP and have length at least m, giving
distance above D to P. Thus i must be adjacent to T. Two
minimum rays at T cannot share an outer 30° zone. If they
occupy opposite zones their partner rays differ by more
than 120°, at radii at least D−m, giving distance greater
than sqrt(3)(D−m)>D. None of this requires there to be only
one inactive vertex.

The recursion `can` checks just this partial matching against
the remaining miss budget. It deliberately ignores all other
sharing and single-contact restrictions.

## Replay

Run `python3 verify.py` with assertions enabled. The checker
retains 2,729 labeled graph-gap pairs before the
[P₆ exclusion](../n19-h9-six-center-fifteen-spoke-vacancy-p6-excluded-1433/theorem.md),
and 1,865 after it. Relabel only C now as 0,...,5, taking
the lexicographically least induced edge list and gap over
rotations and reversals. The replay gives the stated twelve
types after removing the five-edge P₆ rows. Counts refer to
labels in this enumeration, not distinct geometric realizations.
