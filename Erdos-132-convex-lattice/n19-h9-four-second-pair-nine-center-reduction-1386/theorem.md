# Four marks and six occupied junctions: one diameter graph remains

Consider the [four-or-more-mark sector](../n19-h9-at-least-four-second-pairs-1379/theorem.md)
for a nineteen-point exactly-nine-distance counterexample to Erdős–Pach
#132. Normalize the second-largest length to one, call the diameter D,
the minimum m and the seven lengths below one low. A mark is a unit
pair among the nine strict hull vertices H. A spoke is a unit pair
from H to one of the ten other sites I. Every length but D occurs at
least twenty times.

**Theorem.** Assume exactly four marks, exactly sixteen spokes, all
nine hull vertices are spoke centers, and all ten sites in I have
spokes. Then up to relabeling the cyclic hull order as 0 through 8,
the diameter edges are
```
                       04 05 16 27 38.
```
The junction between centers 4 and 5 is unoccupied. Only 88 labeled
assignments of the other two vacancies and four marks remain from
the tests below. This is a necessary reduction only. In particular
the cases with unsupported sites or fewer centers are not tested here.

## Eliminating every occupied diameter flank

By the [contact geometry](../n19-h9-two-second-pair-endpoint-reduction-1329/theorem.md),
the unit disk intersection has nine short positive arcs in center
order, with each double contact at the junction of its two successive
centers. There are 16−10=6 occupied junctions and four single contacts
in open arcs; I is strictly convex in this boundary order. All its
pairs are low. Its perimeter is below π by the width formula, so
m<π/10<1/3.

Each hull vertex has one or two diameter partners; disjoint diameters
cross. No hull side is a mark or diameter. The two partners of a
degree-two vertex (a pivot) are consecutive hull vertices; call
their pair a flank. These local facts use all nine centers but no
occupancy or mark count. Two pivots cannot have the same flank by
the diameter four-cycle obstruction.

Suppose some flank of length x has an occupied junction. As in the
endpoint test linked above, write
```
 w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4).
```
The distance from the pivot to the occupied junction is w(x).
Every inner site lies in both partner disks so its distance to
the pivot is at least w(x) even without occupancy, by projection
on the perpendicular bisector. Thus an occupied flank gives
```
 m≤w(x)<w(1),             D²−1>m²+sqrt(3)m.
```
We recall the local consequences proved in that endpoint test and
the [minimum bookkeeping of 1369](../n19-h9-three-second-pair-nine-center-one-unsupported-excluded-1369/theorem.md).
The latter's variable Y now denotes **all ten** supported sites.
None of the following statements uses a count of singles.

* A minimum inside H is the end pair of an isolated three-vertex
  diameter path. Let k≤3 count these paths with minimum end pair.
* A hull vertex has at most one mixed minimum, meaning a minimum
  to I. Any two hull vertices sharing a diameter partner cannot
  use the same mixed minimum neighbor: at that neighbor, their
  rays are both within an open 30-degree half-angle about the
  direction opposite the common partner.
* A degree-one vertex can attain a mixed minimum only at a single,
  supported by its partner or the partner's other neighbor. Thus
  the supporting center lies in its own component. On a path
  counted by k the other end cannot support the single, since
  2m<1. The pivot of such a path can attain a mixed minimum only
  at a site supported by one or both of the ends, by the pivot
  support rule in 1369.
* Within I every minimum is a side. Indeed the three-component or
  four-disjoint-diameter bound of 1369 gives D<59/50, using only
  the nine-vertex diameter graph. Thus the normals from supporting
  disks at a minimum differ by at most D+m<sqrt(3); apply the
  [normal test](../n19-h9-at-least-two-second-pairs-1325/theorem.md).

In particular at most ten inner minima and nine mixed minima exist.
So k≥1 and at most k−1 hull vertices can lack mixed minima. Every
remaining diameter component is a path: a cycle would be odd by
crossing, and no edge of a disjoint component can cross every
edge of an odd cycle. Write P_r for a path on r vertices.

**k=1.** Every hull vertex has a mixed minimum. The distinguished
P_3 uses two distinct singles on its pivot's arc for its ends.
Only two singles remain for the other six vertices. If they form
three P_2, or two P_3, the two ends of each component need different
singles (on a P_2 their supporting centers differ; on a P_3 the
ends have a common partner). If they form P_2 and P_4, the P_2 alone
needs two and P_4 needs at least one. Thus they form a P_6. Its
two ends cannot use one single, since a common supporting center
would be within two graph steps of both ends, whose graph distance
is five.

All four singles are used, none supported by either end of the
distinguished P_3. Its pivot must therefore use its occupied flank
junction, so m=w(m). But each internal vertex of the P_6 has
flank length x>m and cannot have a mixed minimum, since w(x)>w(m).

**k=2 or 3.** The graph consists of three P_3. Each single can
serve at most one of their six ends by the component and
common-partner rules, so at most seven mixed minima occur. For
k=2 this is too few. For k=3 equality is necessary: all three
pivots and four ends have mixed minima, and all ten inner sides
are minima. Each pivot has flank length m, so a mixed minimum
gives **w(m)≤m**, not the reverse. We still need the reverse
inequality: the initially assumed occupied flank is now one of
these three, so **m≤w(m)** as well.

Choose an end with a mixed minimum. Its pivot also has one. Between
their two inner neighbors a shorter path on the inner decagon uses
at most five sides, each of length m. Hence D≤7m. But the three
components give D≤2/sqrt(3): select one diameter in each, and two
of these line directions differ by at most π/3. Orienting to that
angle, the sum of the two vectors has length at least sqrt(3)D;
it is also a sum of two vectors between components, each of length
at most one. Rationalizing and using m<1/3 gives
```
 m/D = w(m)/D ≤ (1−1/D)/sqrt(1−m²/4)
     ≤ (1−sqrt(3)/2)/sqrt(1−m²/4) < (3/22)/(21/22) = 1/7.
```
Here sqrt(3)>19/11 and sqrt(1−m²/4)>21/22. This contradicts the
decagon bound and finishes the occupied-flank exclusion.

## Diameter and mark coverage

There are at most three pivots since all their distinct flanks
are vacant. The number is odd by the degree sum. The checker
generates all graphs of degree one or two by adding diameter
edges in increasing order, requiring disjoint edges to cross.
It keeps the lexicographically first diameter list under cyclic
shifts and reversal, without further symmetry reduction of the
marks or vacancies.

For each graph choose every three-gap set containing all flanks.
Choose four nondiameter edges as marks. Apply the strict diagonal
sum tests of [1347](../n19-h9-two-second-pair-full-marks-excluded-1347/theorem.md):
disjoint noncrossing mark and diameter require both diagonals to
be diameters; two such marks require at least one. A marked neighbor
cannot occupy an intermediate position of the radial list of
marks and diameters at a vertex, by the fan bound since every
neighbor is a center. Equivalently the first and last positions
are the only possible mark positions.

| Diameter graph | Mark sets | Gap choices | Remaining labels |
|---|---:|---:|---:|
| 03 04 15 16 27 28 | 15 | 1 | 0 |
| 03 04 15 16 27 38 | 35 | 1 | 0 |
| 04 05 15 16 27 38 | 70 | 1 | 0 |
| 04 05 15 26 27 38 | 35 | 1 | 0 |
| 04 05 16 26 37 38 | 15 | 1 | 0 |
| 04 05 16 27 38 | 70 | 28 | 88 |

## Local geometric exclusions

Each receipt line after a diameter heading gives three missing
junctions, four marks and either `open` or a witness. A word denotes
hull labels in the notation below; a final two-digit pair is an
occupied junction unless otherwise specified. Reversal of cyclic
orientation is allowed. Only the listed occupancy is used.

The following local calculations are inherited from the
[nine-center certificate 1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md)
and the [two extra-center tests 1374](../n19-h9-three-second-pair-eight-center-complete-1374/theorem.md).
They require the indicated strict hull orders, exact diameter and
mark incidences within their selected sets, and actual occupied
junctions with exactly two contacts. The only test using a perimeter
count is `full`, for which all ten sites are still supported on
the same short arcs as required. Extra marks outside the
selected set need not be deleted or treated as low.

* `single` (1,417): the ABPFQ word of 1367, with BF=PQ=D,
  BQ=1 and all other hull pairs in the word low except that AF
  may be marked. W,X,Y at AB,BP,FQ are occupied; the extra pair
  is the next junction from P or the preceding one into F.
* `full` (233): BPFQ with BF=PQ=D and BQ=PF=1. Use S,B,P,C
  and E,F,Q,T consecutive, eight distinct centers; SB,BP,PC are
  occupied and at least two of EF,FQ,QT. The last single digit
  is the selected S or C with all four corner distances low.
* `armQ` (134) and `armP` (41): BPFQA with B,P,A,F,Q in order,
  BF=PQ=BA=D and BQ=PF=1, all other pairs in the word low.
  BP,FQ are occupied and so is the next junction from Q or P,
  respectively, with its other center outside the word. These
  are the wing of 1347 and the armP variant of 1367. The
  coordinate formulas use only that A is between P and F, not
  a specific gap or any specific numerical labels.
* `joint` (108) and `wing` (17): the exact BPFQSC and BPFQAS
  words of 1374. In the joint test SB,BP,PC and one outer
  continuation are occupied; in the wing test FQ,QS,SR are
  occupied. In the latter the additional arm is BA=D. The code
  checks the optional mark locations of 1374, and requires the
  other center at the final junction to be outside the word.
  That packet used only distances among the selected sites.
  Its previously sterile vertex was never required to have
  no spokes elsewhere.

### New side extension

The other 92 witnesses `side` have exactly the ABPFQ and W,X,Y
hypotheses of `single` above but use the **preceding** junction
into A or the **next** one beyond Q. Its other center is outside
the word. In the counterclockwise ABPFQ orientation of 1367 let
R be counterclockwise quarter-turn, r the new chord length and
l(r)=sqrt(1−r²/4). The extra site is respectively
```
 Z=W−(r²/2)(W−A)−r l(r) R(W−A),
 Z=Y−(r²/2)(Y−Q)+r l(r) R(Y−Q).
```
These are backward and forward rotations on short arcs. In each
case Z has low distances to the seven sites among A,B,P,F,Q,W,X,Y
other than its indicated center. The new checker is 1367's
`single.cpp` changing only those center, starting point and rotation
choices in the final extension. Thus it uses the same thirteen
primary lengths and six center entries, absolute low interval
[1/128,1], rank propagation and strict chains. The primary depth
is at most thirteen; for primary depth d≥7 the extra center is
bisected through d+2 and the final chord through twelve. Integer
intervals in units of 2^(−34) with exact root correction and
closed bisections enclose all trials. Three last-stage boxes
reach the inner depth during the search; they permit further
primary subdivision and are **not** unresolved primary boxes.
There are zero unresolved primary boxes.

Run with Python 3, GCC C++20 and assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -std=c++20 -O3 side.cpp -o side
./side >> actual.txt
diff -u receipt.txt actual.txt
```
The inherited local interval calculations are not rerun here.
The receipt's 88 open labels are necessary only, not realizations.
