# Two center marks on the path-plus-edge graph at any spoke count

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 with nine strict hull vertices and six
second-length spoke centers inducing P₄ plus P₂ at the diameter,
at least two center pairs have the second length. This does not
exclude the graph or assert realizability of a remaining marking.

Use [1480](../n19-h9-six-centers-p4-edge-at-most-four-junctions-1480/theorem.md)
and [1486](../n19-h9-six-centers-p4-edge-four-junctions-two-marks-1486/theorem.md)
for at least five and exactly four occupied junctions respectively.
Here we prove the remaining **zero through three** junction cases.
This argument does not require an exclusion of four junctions.

## Incidence ledger

Use 1486 notation: second length one, diameter D, minimum m, strict
hull H, ten other sites I, six centers C numbered counterclockwise
with induced diameters 02,03,14,25 and noncenters V=H−C. A mark is
a unit H-pair. As in 1486 only 04,13,15,24,35 can be marked in C;
the first four are ordinary. X_i is the junction of the unit disk
arcs of i,i+1 modulo six. With j occupied junctions and t unsupported
I-sites, the spoke count is 10−t+j. Hence the number e of marks obeys
```
                         e ≥ 10−j+t .
```
There is no support assumption here apart from the definition of C.

Suppose at most one center mark. The checker uses the hull census
of 1486: fix center 0 first, choose three V positions among the
other eight and enumerate all extra diameters with disjoint
diameters crossing. Discard intermediate centers in a diameter
fan. Require both diagonals at diameter for disjoint noncrossing
mark versus diameter, at least one for disjoint noncrossing marks.
Try all mark counts from seven through the available set size,
and for each e all j from max(0,10−e) through three with all
choices of 6−j gaps. These are necessary ranges even if there
are unsupported sites. In particular j=0 is included when e≥10.

Apply the multiple-gap test proved in 1486 with W the union of
the open gap chains. Every center arc contains some I-contact,
also when no junction is occupied. Each diameter partner of a
noncenter outside W needs two center diameter partners, and such a
noncenter cannot be marked to any vertex lacking a center diameter
partner. A noncenter lacking a center diameter partner and marked
to two or more centers is exactly one of the vacant junctions, with
exactly the two corresponding marks.

The checker obtains the following counts of marked graph-gap
assignments, before geometric exclusions. Neither j=0 nor j=1
leaves any. Write A for the diameter-active vertices and M₀ for
hull sides with identical singleton diameter neighborhoods.
```
     j     e      |M₀|=0      |M₀|=1
     2     8         48           0
     3     7        742          40

     3     8         16 total (handled separately)
```
No other counts occur. Every row has an occupied pivot junction
(X₂ or X₅), no diameter triangles or four-cycles, a center on
each open chain of every diameter and every inactive vertex marked.

## Where e=10−j

The first two rows force t=0. The full-support proof of 1486
under its heading “Six marks: no minimum diagonal” now applies,
not by the mark count but by the following checked hypotheses.

* The same four diameter directions give D<1.2 and xy≥D(D−1)
  for the two flank lengths 23,50. Both are below one by the
  possible marks. An occupied pivot gives m≤w(x)<w(1) for
  its flank, where
  `w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4)`.
  Thus D²−1>m²+sqrt(3)m and m<.23.
* With full support, J=I∪(H−A) is strictly convex. All inactive
  vertices are marked, so every J vertex has a unit support and
  no minimum diagonal is possible by the normal test. The chain
  and cycle checks give the same matching of mixed minima and
  restriction of active minima to M₀ as in 1486.
* Thus twenty minima need |M₀|≥1. When |M₀|=1 all active
  vertices have mixed minima and every J-side has length m.
  In each of the forty rows the checker verifies the M₀ pair
  has common diameter partner in C and at least one end has no
  inactive hull neighbor, so the two mixed targets cannot both
  be inactive. For the occupied pivot w(x)=m, and w(y)≤m at
  the other, giving x≥sqrt(D(D−1))>2m as in 1486. The same
  linked-pair strip argument then gives a J-side longer than m.

Neither this proof nor the adjacency test uses a specific number
of vacant junctions.

## Where j=3, e=8

Here both X₂ and X₅ are occupied, and there is one center mark.
Call a gap measurable if a vertex in V without a center diameter
partner has both incident center marks. That vertex is the
junction itself. Every nonincident center distance from it is
low, and its distances to the three I-junctions are low because
it has no spoke. If using two such extra vertices, **also check
their mutual distance**. Nothing is assumed about full support.

The checker splits the sixteen rows as follows.

* Six with an ordinary mark have two measurable gaps whose
  vertices are neither marked to each other nor at diameter.
  Thus all five measured junctions have pairwise low distances
  and precisely the required center contacts. The ordinary
  local tests of 1480 apply as in the transfer in 1486, using
  the four-junction words when the remaining gap after orientation
  is 4 or 5. Neither extra vertex is counted as an actual spoke.
* Four with 13 or 15 marked have X₃ and X₄ occupied or measurable,
  at most one of them needing an extra vertex. Reflect i to 2−i
  if needed to take 13 marked; this exchanges X₂ and X₅ and
  X₃ and X₄. The four junctions X₂,X₃,X₄,X₅ suffice for
  `chart13.cpp` of 1486.
* Six with only 35 marked in C have X₀ or X₁ occupied or
  measurable. Reflect if needed to use X₁; 35 stays marked.
  The three junctions X₁,X₂,X₅ suffice for `chart35.cpp`
  of 1486. Again at most one extra vertex is used.

These are local chart applications with the original diameter
and low ranks, not a change of the hull or a localization test
using artificial support. They exhaust the remaining assignments.

Replay with Python 3 and assertions enabled:
```sh
python3 -B verify.py | diff -u replay.txt -
```
No new interval computation is needed.
