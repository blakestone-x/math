# Three second-length hull pairs force exactly seventeen spokes

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices, suppose exactly
three hull pairs have the second-largest length. Then exactly seventeen
pairs at that length join a hull vertex to one of the ten other sites.

Normalize the second length to 1. Let c be the number of hull vertices
with such a unit contact (centers), t the number of non-hull sites
without a unit contact, and j the number of occupied junctions of
the centers' unit disk intersection. The remaining occupancy
possibilities under this theorem are
```
               t       j       c
               0       7       7,8,9
               1       8       8,9
               2       9       9.
```
In particular the second length occurs exactly twenty times. We do
not exclude these seventeen-spoke cases.

## Bounds that do not depend on the extra mark

Write H for the nine strict hull vertices, I for the other ten sites,
D>1 for the diameter, m for the minimum, and call distances below one
low. A unit pair within H is a mark and a unit pair to I is a spoke.
As in the [endpoint test](../n19-h9-two-second-pair-endpoint-reduction-1329/theorem.md),
D is rare, and every other length must occur on at least twenty pairs.
A site of I cannot be farthest from another site, so a unit pair to
I has its other end in H, with a diameter partner. There are at least
seventeen spokes. The local bound of two spokes per inner site gives
at least seven double contacts. In particular at least three centers
are needed, and the seven-low-length bound on I gives noncollinearity.
Thus the cyclic unit disk argument in the endpoint test applies:
the c positive arcs occur in center order, each double contact is
an occupied junction, and the spoke count is 10−t+j≤19.

At nineteen spokes every junction is occupied, c=9, t=0, with a
single extra site on a contact arc. The alternative nineteen-spoke
argument of the endpoint test rules this out: odd order forces a
degree-two diameter vertex, giving the strict small cone at its
occupied flank. There is only one single contact, so no productive
three-vertex path; the shortest-pair bound is at most nineteen.
This uses no limit on the number of marks: a nondiameter hull pair
has length at most one, hull sides cannot be marks by the disjoint
diameter argument, and the minimum needs at least twenty pairs.

At eighteen spokes, j=8+t gives three rows:
```
             (c,t,j) = (9,0,8), (8,0,8), (9,1,9).
```
We spell out which previous arguments still apply and replace the
parts where the third mark matters.

## Eighteen spokes with one unsupported site

Use the [unsupported-site argument](../n19-h9-two-second-pair-unsupported-excluded-1337/theorem.md)
through the minimum count and equal pivot angles, not its two-mark
conclusion. Here all centers are present; there are nine junctions
J and one unsupported site. The argument up to the unit chord count
only uses the diameter graph with all vertices active, the strict
small cone from an occupied flank, the absence of unit hull sides,
the upper bound one on nondiameters, and the minimum multiplicity.
In particular:

* The minimum pairs within H and within J together number at most
  nine by the arc loss for isolated three-vertex paths. At most
  five minimum pairs touch the unsupported site. Hence at least
  six minimum pairs join H to J.
* A diameter degree-one vertex has no minimum to J, and a degree-two
  vertex has at most one. The diameter graph is a path or cycle on
  nine vertices. At each internal index i in path or cycle order
  let βᵢ be the angle between successive diameters, and put
  hᵢ=2D sin(βᵢ/2). At least six pivots have the smallest angle
  β, called ordinary, since attaining m at a junction requires the
  smallest hᵢ by strict increase of the bisector distance.
* The three-step chord is strictly decreasing in either of its
  two internal pivot angles, by formula (3) there. A pair of
  successive ordinary pivots therefore gives a maximal three-step
  chord. The diagonal test there is for a single mark against the
  diameters; it permits only three-step chords on the cycle, and
  also the two chords 08 and 17 in **path order** on the path.

On the path at most one of the seven internal pivots is exceptional.
It spoils at most two of the six adjacencies, leaving at least four
maximal three-step chords. With only three marks these chords must
be below one, so all three-step chords are below one. The two
remaining choices cannot give three marks.

On the cycle at most three exceptional pivots spoil at most six
adjacencies. Since every mark must be a three-step chord, the maximal
three-step chord equals one. Thus there are exactly three ordinary
adjacencies, so all three exceptional pivots exist and no two of
them are adjacent. Only six pivots can give minima to J, forcing
equality in the count above. The cycle has no isolated three-vertex
path, so no minimum pairs within H. All nine consecutive sides of J
must therefore have length m.

This is impossible. At every cycle index formula (5) of the same
argument gives the arc angle
```
        βᵢ − δ(hᵢ₋₁) − δ(hᵢ₊₁),
        δ(h)=asin(h/2)−asin(h/(2D)).
```
Indeed the two adjacent centers are two steps back and two steps
forward in cycle order, the same four-neighbor arrangement as at an
interior path index. Reindexing around the cycle preserves the
orientation and the inward turns at both ends of the arc. Each arc
has just its two occupied endpoints as contacts. As δ increases
strictly and both neighbors of any exceptional pivot are ordinary,
its arc angle exceeds that at every ordinary pivot. Their chords
cannot all be equal on arcs shorter than a semicircle.

## Eighteen spokes with all sites supported

At (9,0,8), the missing-junction proof of the endpoint test applies
unchanged **after** fixing the occupancy. An occupied flank at any
degree-two vertex would give the strict small cone; with two single
contacts the productive-path count still bounds the minima by
nineteen. The no-hull-side-mark proof uses the number of active
vertices, not that there are two marks. Hence the only diameter
graph is one three-vertex path plus three disjoint edges, with
the unoccupied junction at the two ends of the path.

At (8,0,8), use the [sterile reduction](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md)
only with this exact occupancy: one sterile hull vertex, all eight
junctions occupied, and two single contacts. Its proof and graph
ledger test no mark list. In particular the strict occupied-flank
selection uses only eight active centers and the diameter fan, even
for a flank across the sterile vertex. The mixed-neighbor test uses
nondiameter distances at most one, and the two single-contact
assignments depend only on the diameter graph. The inactive sterile
case uses containment in the closed unit disks, allowing equality.
Thus its three diameter lists remain necessary.

These restrictions concern the diameter graphs only. We now impose
**three** marks afresh. The labels are in cyclic order 0 through 8.
For nine centers only junction 45 is missing; for eight centers
vertex 8 is sterile and all cyclic junctions from 0 through 7,
including 70, are occupied.

| Centers | Diameters | Eligible triples | Wing | Joint |
|---|---|---:|---:|---:|
| 9 | 04 05 16 27 38 | 56 | 54 | 2 |
| 8 | 04 15 26 37 | 112 | 104 | 8 |
| 8 | 04 15 26 37 38 | 56 | 53 | 3 |
| 8 | 04 15 26 37 48 | 56 | 53 | 3 |

For each graph try every triple of nondiameter hull pairs. Use the
[full-mark reduction's incidence tests](../n19-h9-two-second-pair-full-marks-excluded-1347/theorem.md)
pairwise: disjoint noncrossing diameter and mark require two diameter
diagonals, and two disjoint noncrossing marks require at least one.
For the fan test use the full diameter-plus-mark list at each vertex:
a marked neighbor strictly between two neighbors in angular order
cannot be a center. If vertex 8 has no diameter, at most one mark may
meet it since it lies in every center's unit disk and all junctions
are already occupied. The counts are labeled necessary lists, not
geometric configurations.

### Wing

For 264 triples the script supplies the exact local witness of the
[nine-hull wing test](../n19-h9-two-second-pair-complete-1358/theorem.md).
The receipt gives ABPFQ and PT in its notation. On the five-letter
set the only diameters are BF,PQ and the **only** mark is BQ,
checked against all three marks. The six centers are distinct, with
A,B,P,T and F,Q consecutive as required, and AB,BP,PT,FQ occupied
junctions. The other marks cannot change a low length in that proof:
distances from T are not tested, and each junction already has its
two possible contacts. The seven low lengths and factor-two bound
are unchanged. Thus the same local certificate applies.

### Joint, allowing one extra mark

The other sixteen triples have four corners B,P,F,Q in cyclic order,
with exactly BF,PQ diameters and exactly BQ,PF marks on those corners.
Let S precede B, C follow P, E precede F, and T follow Q among centers.
All eight centers are distinct and the six junctions SB,BP,PC,EF,FQ,QT
are occupied. At least one of the two pairs (C,E) or (S,T) has all its
distances to the four corners low. The script prints BPFQ followed by
such a pair. We do **not** assume this for the other two centers.
In particular an extra mark to a corner can invalidate the original
unqualified choice of added centers.

Use the joint test of the full-mark reduction through its two-block
join. The first 31 low lengths use just the four corners and the six
junctions, so are unaffected by the third mark. Width sorting and
reflection may exchange the two pairs of additional centers. We
therefore try **both** choices in the final stage. The original test
uses the center following P and the center preceding F. For the other
choice reflect the horizontal frame by (x,y)↦(a−x,y), a=BP, and
exchange B,P and F,Q, along with their flanking junctions. The same
center formulas now select S,T. The multiset of the 31 low lengths
is unchanged; their original intervals can still be used since the
last stage only sorts intervals, without label-dependent comparisons
to them. Each chosen center needs nine low lengths to these ten
sites: its four corner distances and its five noncontact junction
distances. Only the minimum separation 1/128 between the two added
centers is used. This also allows a mark between those two centers.

The accompanying joint checker is the exact full-mark checker with
this additional reflected trial. As before it uses closed bisections,
integer intervals in units of 2^(-34), outward products and
square-root seeds corrected by exact comparisons. Of the 649,484
joined visits, 3,808 reach the extended test, and none passes either
choice of centers. The receipt gives the updated interval counts.

Run Python 3 and GCC C++20 with assertions enabled:
```sh
g++ -std=c++20 -O3 joint.cpp -o joint
(python3 masks.py && ./joint) | diff -u receipt.txt -
```
This excludes eighteen spokes. At seventeen, j=7+t≤c≤9,
giving exactly the occupancy list in the theorem as a necessary
restriction only.
