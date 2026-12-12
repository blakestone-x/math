# Five marks and eight centers force fifteen spokes at nine hull vertices

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132, suppose nine vertices are on
the strict hull, exactly five pairs of them have second-largest
length, and eight hull vertices have contacts at that length to
the ten remaining sites. There must be exactly **fifteen** such
contacts. Normalize the second length to one. With D the diameter
and m the minimum, only the following possibilities remain.

| Unsupported sites t | Occupied junctions j | Singles | Further necessity |
|---:|---:|---:|---|
| 0 | 5 | 5 | D²−1≤m²+sqrt(3)m; every pivot flank vacant |
| 1 | 6 | 3 | No additional restriction here |
| 2 | 7 | 1 | Some pivot flank occupied |

This is a reduction, not an exclusion of these possibilities.

## Setup and local restrictions

Label the strict hull H cyclically 0 through 8. A mark is a unit
pair within H, a spoke a unit pair from H to one of the ten sites
I outside H. The eight centers C={0,...,7} have spokes and T=8
does not. As in the setup of
[1408](../n19-h9-four-second-pairs-eight-center-occupancy-1408/theorem.md),
all I-pairs are low (below one), all distances from H to I at
most one, with seven low lengths. Every length below D is
required on at least twenty pairs. The unit disks at C intersect
in a region bounded by eight positive short arcs in cyclic center
order. Each supported site has one spoke on an open arc (a
single), or two at a junction between successive arcs. Thus
with s spokes,
```
        15 ≤ s = 10−t+j,        j≤min(8,10−t),         t≤2.
```

Write G for the diameter graph, N(i) its neighbor sets, A its
nonisolated vertices and B the pivots, vertices with exactly
two center partners in G. The local setup of
[1396](../n19-h9-sixteen-spoke-eight-center-two-vacancy-1396/theorem.md)
uses neither an exact mark count nor a number of singles.
Every center is active (in A); disjoint diameters cross; no
vertex has more than two center partners and the only possible
intermediate diameter neighbor in a fan is T. There is no
diameter triangle or four-cycle, nor a diameter side of H or C.
The two center partners of a pivot are its flank; they are
consecutive in C at distance h<1. Different pivots have
different flanks.

By projection in the two partner disks, the distance of the
pivot to their junction is
```
        w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
```
This is the unique minimum distance to those disks, as in 1408.
Write X for the pivots with **occupied** flank junction. Thus
X nonempty implies m<w(1), the **strict gap**
```
                   p=D²−1 > m²+sqrt(3)m.                     (1)
```
The reverse implication is not used. For G having any pivot the
packing bound D<1.18 of 1408 applies by its enumeration of 211
graphs; this bound uses no mark or junction data.

## Full support and the strict gap

We exclude (1) for t=0. For s≥16 this is precisely the
strict-cone argument of 1396 and the fewer-singles observation
of 1408: the number of singles is at most four. We need a
new argument for s=15.

Suppose t=0, s=15 and (1). Take J=I when T is active and
J=I union {T} otherwise. Use the minimum accounting of 1396.
In particular J is strictly convex, its minimum pairs are
polygon sides, and the set M of minimum pairs within A consists
of hinges: hull sides with identical singleton diameter
neighborhoods. Each active vertex has at most one minimum
neighbor in J. Put k=|M|, r the number without such a neighbor
and L the number of sides of J longer than m. Then
```
              r+L ≤ k−1,            L≥1,             k≤3.
```
Indeed |A|+|J|=19 and twenty minima are needed. The forest
and direction-packing proof of L≥1 in 1396 uses only (1),
the diameter graph, the ten or eleven points of J and the
existence of a hinge; the latter already follows from the
count. The proof does not refer to the number of singles.
Consequently k≥2, so G has a pivot: any hinge partner of
degree two with two center neighbors qualifies, as does a
degree-three partner, and T can be a hinge endpoint in at
most one isolated three-vertex path. Thus D<1.18, m<.21.

Use the [projection lemma](../mixed-minimum-projection-vacant-junctions-1434/theorem.md).
Every open hull chain between the ends of a diameter contains
a center since neither a hull side nor a center side is a
diameter and T is the only noncenter. Hence active minima
to I use distinct sites. A leaf's minimum in I must be a
single on its partner's arc. Moreover **only a pivot can use
a junction**, and it must be its own flank junction. Indeed
for an active vertex i with at least two partners, any support
of its minimum in I that is not itself a partner must be joined
by diameters to every partner, by the support test of 1396.
This would give a diameter four-cycle. For inactive T the
at-most-one active minimum neighbor property from 1396 still
applies.

The checker generates the diameter graphs by adding edges in
increasing order subject to the crossing, center and fan rules,
then takes every hinge subset of size at least two.

**Active T.** At least 11−k active vertices need minima to I.
Five singles and at most |B| pivot junctions must suffice;
also at most k−2 leaves may have T as sole partner, since
those have no possible minimum to I. Of the 70 graph-hinge
choices, 60 fail the first test and four more the second.
The last six all have k=2 and four pivots, including two
center pivots adjacent in G. All nine active vertices must
have minima to I, so all four pivots use junctions. They
therefore have a common flank length h, since w is strictly
increasing. The checker verifies either a flank in M or
both 08 and 78 in M with 07 a flank. Hence h≤2m.

At the adjacent center pivots the two turns between their
center diameters both equal β=2 asin(h/(2D)). The two
outer edges of this three-edge path are disjoint, by absence
of a triangle. Their line angle is at most 2β but at least
2 acos((D+1)/(2D)) by the vector-sum bound of 1396. Thus
```
         h² ≥ D(D−1) > sqrt(3)m/2 > 4m²,
```
using (1) and m<.21. This contradicts h≤2m.

**Inactive T.** The twelve remaining graph-hinge choices
have k=2 and G consists of two three-vertex paths and one
isolated edge on C. All eight active vertices require minima
to J and L=1. The six leaves need five distinct singles
and T. Therefore both pivots use their hinge junctions,
and w(m)=m. In particular X is nonempty.

Use the two-hinge path bound of
[1414](../n19-h9-four-second-pairs-eight-center-excluded-1414/theorem.md):
D/m>8 and 1/m>7. Indeed the three components give three
direction gaps of at least 2 acos(1/D) each, and the two
hinge turns contribute at least 2m/D. A minimum to I gives
m≥D−1, hence D<1.14 as there. Now m=w(m)<1.01(D−1),
giving the two stated bounds. Thus every path of minimum
edges between the ends of a diameter needs at least nine
edges; between the ends of a spoke it needs at least eight.

For each model choose any of the six leaves to use T and
all three vacancies avoiding the two pivot flanks. Place
the five singles at the corresponding leaf partners, trying
both orders independently whenever two singles have the same
center. Insert each occupied junction after that arc's singles
in center order. Require that every center actually has a
spoke. There are 3,456 layouts. Into the cyclic list of ten
I-sites insert T in each of the ten positions and omit each
of the eleven sides in turn as the sole loss. The minimum
graph tested consists of M, the eight active-to-J assignments
and the ten other sides. Breadth-first traversal rejects all
**380,160** trials by the path bounds. This completes the
strict-gap exclusion at full support without assuming X
nonempty at the start.

## Five-mark tests when X is empty

If j≥7 retain seven occupied junctions. If j=6 and t=0
retain all six. In both cases all flanks are among the omitted
pairs; a junction ignored in the first case need not be absent.
The common marking rules are those of
[1399](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md):
choose **five** nondiameter edges, requiring two diameter
diagonals for a disjoint noncrossing mark and diameter, at
least one for two such marks. A marked neighbor intermediate
in the radial list of marks and diameters must be T. If T is
inactive, two or more marks at T must be exactly two to the
ends of an omitted junction. If N(i)={T}, all marks incident
with i must have their other ends in one omitted junction,
unless there are none. The latter two disk tests remain
necessary when ignoring one occupied junction.

**Seven retained.** The new run of the 1408 incidence checks
gives 32 graph-omission pairs and 2,648 eligible masks.
```
 single 2386    joint 182    armQ 20    armP 6    wing 2    opposed 52
```
Use precisely the seven-retained local charts listed in
1408. No perimeter argument, full-support assumption or
restriction on p is used except for opposed, where the
checker requires four disjoint diameters inducing no other
diameter on their eight ends. This gives p<43/250 by
packing, for the match-opposed test of 1399. This excludes
X empty with j≥7, **including** s=15, t=2.

**Six retained at full support.** We have (1) false by
the preceding proof. Rerun the 1399 marking census with
five marks and the same profiles. There are 14,168 labels
from 77 graphs and 206 graph-gap choices before the
N(i)={T} test. That test removes 1,990; 12,172 more are
excluded by the same local chart rules. Here is the exact
transfer:

* `single`, `full`, `add-single`, `add-full`, `side`,
  `armP`, `armQ`, `joint`, `wing` use the selected
  high-pair sets, orders and required junctions of 1399.
  In particular `full` has ten supported sites for its
  perimeter test. The two `add-` tests insert an inactive
  T only at the actual junction certified by both of its
  marks. This gives eleven exposed sites with all mutual
  lengths low and the same two disjoint chains, as in 1399.
* `flip` uses the unrestricted search. The two `match-`
  tests require an induced matching on C, giving p<43/250
  and the additional angular cut for match-gapQ above 1/6
  since both of its corner diameters lie in this matching.
* For unprefixed `opposed`, `gapP`, `gapQ` and the six
  residual assignments the script checks the diameter
  list has eight degrees one and one degree two. Thus
  p<1/6 by the five-direction argument of 1399, since
  m≥w(1). This clip is **not** applied to the induced
  matching on C without that further hypothesis.

The six open lines of the first scan are checked by the
[1404 tests](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-excluded-1404/theorem.md):
two wing, two gapP and two leg. In wing a sterile corner
uses no spoke. In gapP the auxiliary intersection is not
a site, and the other supporting center for the printed
F contact is outside the measured word. In leg the other
center immediately precedes F, and its distance to A is
allowed to be D or low. All use the same signs and complete
incidence checks as in 1404.

## Occupied flanks above fifteen spokes

Only t≥1 and X nonempty remain to test above fifteen spokes.

* For t=1, j=7, apply 1414's minimum ledger unchanged.
  It uses the actual seven junctions, two singles and one
  unsupported site. Its graph generation, support constraints,
  path estimates and final two-path contradiction use no
  mark information once X is nonempty.
* For t=1, j=8, use the occupied-flank part of 1408:
  the single-site ledger for all 211 graphs with pivots
  needs only that occupancy and the strict gap.
* For t=2, j=8, the two-unsupported ledger in 1408 likewise
  uses no marks until its eight possible graphs of two
  four-vertex paths. The **new** five-mark scan at all eight
  junctions on those graphs gives 228 masks: 144 single,
  84 armQ, with the same local charts as above.

This exhausts s≥16. At s=15 only the restrictions stated in
the table have been established here. In particular the
six-junction full-support argument cannot be applied to
t=1 at fifteen spokes.

## Verification

Use Python 3.10+ with assertions enabled:
```sh
python3 six.py > six.txt
cat six.txt > actual.txt
python3 last.py six.txt >> actual.txt
python3 seven.py >> actual.txt
python3 strict.py >> actual.txt
diff -u receipt.txt actual.txt
```
The first and third scripts accept `--ledger` to print all
selected words (edge lists in pairs of digits). The second
reads only the six residual lines. These three scripts adapt
the 1399, 1404 and 1408 incidence checks respectively; none
drops a fifth mark or reruns a cited interval certificate.
The fourth performs the new hinge and minimum-path test.
