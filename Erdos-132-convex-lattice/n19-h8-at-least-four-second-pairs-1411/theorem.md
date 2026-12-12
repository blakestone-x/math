# Eight diameter-active hull vertices force at least four second-length hull pairs

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with eight strict hull vertices
H all incident to diameter pairs, at least four pairs within H
have the second-largest distance.

By [1375](../n19-h8-at-least-three-second-pairs-1375/theorem.md)
there are at least three such marks. Suppose there are exactly
three. By [1406](../n19-h8-three-second-pairs-seven-center-one-unsupported-excluded-1406/theorem.md)
and [1409](../n19-h8-three-second-pairs-eight-center-one-unsupported-excluded-1409/theorem.md),
all eight centers have contacts at this length to the eleven
other sites and exactly two of those sites are unsupported.
We exclude this last row here. We do not exclude four or more
marks or resolve the nineteen-point case.

## Geometry with two unsupported sites

Normalize the second length to one. Write D for the diameter,
m for the minimum, Z and W for the two unsupported sites, and
J for the other nine non-hull sites. As in
[1389](../n19-h8-three-second-pair-seventeen-spoke-nonmatching-eight-center-excluded-1389/theorem.md),
J is strictly convex on the boundary of the unit disk intersection
K at H. All eight junctions are occupied, and one open arc
contains a single. All distances touching J, Z or W are at most
one; within their union they are below one. The diameter graph
is not a matching by [1384](../n19-h8-three-second-pair-seventeen-spoke-matching-excluded-1384/theorem.md).

Use the graph and metric setup of 1409, now with no vacancy.
For clarity, the preliminary bounds do not use a tenth
supported site. With H labeled cyclically 0 through 7, generate
all graphs with degrees one or two and disjoint edges crossing,
as all eight vertices have contacts. Up to rotation and
reflection, excluding the matching gives the same seven types
as in 1409. The checker repeats its tests of the three marks
and the disjoint diameter triples. There are no triangles,
four-cycles, side diameters or side marks. Every pivot
(degree-two vertex) has a consecutive pair of diameter
partners, its flank. At a pivot of flank length h<1,
```
        m ≤ w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4) < w(1)
```
by the occupied junction argument. This point uniquely
minimizes the distance to the pivot within the two partner
disks. In particular a pivot with a mixed minimum (from H
to the eleven other sites) must use its flank junction,
and is called ordinary. As in 1409, three disjoint diameters
with at most four diameters induced on their ends give
```
          D²>1+sqrt(3)m+m²,     D<1.19656,     m<.22107,      (1)
```
where the strict gap comes from m<w(1). More explicitly,
the three-direction estimate of
[1395](../n19-h8-three-second-pair-seven-center-excluded-1395/strict.md)
bounds D first and the strict gap then bounds m.

## The minimum budget

Use the same local cone and normal tests as in 1406 and 1409,
under (1). Each hull vertex has at most one mixed minimum.
The set M of hull minimum pairs consists of hinges (consecutive
vertices with identical singleton diameter neighborhoods);
there are at most two possible hinges. Minima within J are
consecutive sides because the corresponding unit normals
differ by at most D+m<sqrt(3). At least one of its nine sides
is longer than m: otherwise per(K)=18 asin(m/2)<2.44,
whereas the difference-polygon bound of
[1401](../n19-h8-three-second-pairs-fully-supported-12-labels-1401/theorem.md)
applied to H gives per(K)>2.46.

For either unsupported site the bound of 1406 applies
separately: at most three minimum neighbors in J, and at
most two if there is a minimum neighbor in H. The first
part uses four putative supported neighbors on the m-circle
and the normal bound D+2m<sqrt(3); the second uses a hull
minimum neighbor and three supported neighbors with the
angular cell test. Neither argument uses the total size of
J or absence of a second unsupported site.

Write ε for the number of Z,W with any hull minimum neighbor,
r for the number of hull vertices without a mixed minimum,
L for the number of sides of J longer than m and k=|M|.
Allow the additional pair ZW even without requiring its
length. Counting all minimum pairs gives
```
      20 ≤ k+(8−r)+(9−L)+(6−ε)+1,     r+L+ε ≤ k+4.           (2)
```
In particular r≤k+3≤5 so a mixed minimum exists, giving
D≤1+m by the triangle inequality against a diameter partner.

## Assignment test

Take all hinge subsets M and sets U of r≤k+3 vertices
without a mixed minimum. All pivots outside U are ordinary.
If M is nonempty then m≤w(m) since every hinge is a flank
with occupied junction, so all ordinary flanks lie in M by
strict monotonicity.

Place the single at a center s and assign every leaf outside
U the single, Z or W. The first unsupported site used may
always be called Z. Apply the following local tests of 1409.

1. A mixed leaf i with partner P using a supported site must
   use the single: its possible supporting centers are P or
   the other neighbor of P, not jointly since their pair is
   a diameter. The center s cannot be i or at m from i.
2. Vertices at D or sharing a diameter partner cannot share
   a slot. If M is nonempty, two leaves sharing an unsupported
   site must have their partners joined by a diameter: this
   is the shared-site argument in 1409 using m≤w(m) and (1),
   separately valid at either Z or W.
3. Count an arc without a single as losing a side if its
   center has a leaf partner, or if the center is a pivot
   and both partners are ordinary. These are the two losses
   of [1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md)
   used in 1409. Also charge any ordinary pivot with one
   leaf and one ordinary partner, even if it has the single:
   the last arc estimate of 1409 gives angular length
   greater than 4 asin(m/2). Its hypotheses involve only
   the occupied arc endpoints, ordinary turns, leaf
   projection, (1) and D≤1+m. Finally if i using the
   single is adjacent to s then the arc of s loses a side:
   the adjacent junction is at least 1−m from the single.

There is no vacancy and the count is of J-sides alone:
no arc is split by an unsupported site. Each charged arc
accounts for a distinct lost side. Take the larger of one
and the number of charged arcs as a lower bound on L.

Testing (2) leaves six assignments, all on P3+P5 with
diameters 03,04,14,15,26,27. In all six, **three hull
vertices have the same unsupported minimum neighbor**.

## Three hull neighbors are impossible

Suppose Z has three hull neighbors Yᵢ at m. Choose a diameter
partner Vᵢ of each and set qᵢ=Z−Vᵢ, tᵢ=|qᵢ|. By (1),
```
           1 ≥ tᵢ ≥ D−m > 1−.14m > .96.
```
The rays of qᵢ are pairwise acute since VᵢVⱼ≤D and
2·.96²>D². They therefore lie in a common sector of
width less than 90 degrees (unwrap about any one of them).
The angle between qᵢ and ZYᵢ is less than 30 degrees:
its cosine is
`(D²−tᵢ²−m²)/(2tᵢm)>sqrt(3)/2`.
Thus the three rays ZYᵢ fit into an interval shorter than
150 degrees. In their linear order they are separated by
at least 60 degrees. The corresponding q-vectors occur
in that same order, with the middle Y-ray strictly between
the two extreme q-rays.

But the middle hull neighbor Y is not at D from either
extreme Vᵢ: that would put both associated hull rays within
30 degrees of qᵢ, impossible. Thus VᵢY≤1. The cosine
between qᵢ and ZY for either extreme satisfies
```
       cos(angle) ≤ (1−tᵢ²−m²)/(2tᵢm) < .14/.96 < 1/2.
```
Both extreme q-rays are therefore more than 60 degrees
from the intervening ray, contradicting their span below
90 degrees. This excludes all six assignments.

## Replay

Run Python 3 with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
Each line reports the path orders, diameter edges and
assignment count before and after the three-neighbor test.
The program uses 10,11 for Z,W respectively.

