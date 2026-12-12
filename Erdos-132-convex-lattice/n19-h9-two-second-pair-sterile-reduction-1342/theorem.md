# A sterile hull vertex leaves just an eight-center diameter matching

**Theorem.** In the [nine-hull, two-pair reduction](../n19-h9-two-second-pair-endpoint-reduction-1329/theorem.md),
take the row c=8,t=0,j=8. Label the hull vertices in cyclic
order 0,...,8 so T=8 is the unique center with no spoke.
Then the only remaining labeled diameter graphs are
```
        04 15 26 37
        04 15 26 37 38
        04 15 26 37 48.
```
Here ij means the pair of hull vertices i,j. In particular
on deleting T the other eight vertices have exactly a matching
at the diameter, not merely a graph containing one. The second
and third labels are reflections. This is a necessary restriction,
not an assertion that any of the graphs is realizable.

The proof uses a mixed-minimum bound that allows a sterile
vertex in the middle of a diameter fan, and a separate shortest
neighbor argument when the sterile vertex has no diameter.

## Setup and occupied flanks

Write H for the strict hull vertices and I for the other ten
sites of the nineteen-point exactly-nine-distance counterexample.
Normalize the second length to 1, write D for the diameter and
m for the minimum. Each length below D must occur at least
twenty times. A spoke is a unit pair between H and I.
All sites of I lie in the closed unit disks at H, each pair
inside I has length less than one, and every center in
C=H minus T has a spoke and a diameter neighbor. The eight
positive contact arcs for C are in cyclic order. Their eight
junctions J are occupied, and the remaining two sites of I
each have just one spoke. In particular I is strictly convex
and m<π/10<63/200 by its perimeter. These are the contact
and distance facts from the linked reduction.

Call a hull vertex active if it has a diameter neighbor, and
A the set of active vertices. Thus A may or may not contain T.
Write N(i) for the diameter neighbors of i. Any vertex has
at most two neighbors in C: a middle diameter neighbor in
angular order cannot have a spoke, by the
[fan argument](../n19-h6-diameter-fan-1198/theorem.md).
Thus diameter degree three is allowed, but the middle vertex
must be T. Disjoint diameters cross. There is no diameter
triangle: its three vertices would each have at most one more
neighbor, and no disjoint edge could cross all three sides,
giving at most six active vertices. Nor is a four-cycle possible
since two different pairs of disjoint edges would have to cross
on the same four vertices.

Suppose some P has two distinct diameter neighbors in C.
They are consecutive among C. Indeed any center between them
on the hull chain avoiding P must also have a diameter to P,
since no other edge there can meet or cross both diameters.
A third such center is impossible. Consequently their common
junction is occupied. Their separation h is at most one by
the triangle exclusion. As in the
[small cone calculation](../n19-h9-at-least-two-second-pairs-1325/theorem.md),
the distance from P to that junction gives, for p=D²−1,
```
 m ≤ w(h) ≤ w(1) = sqrt(D²−1/4)−sqrt(3)/2,
 p ≥ m²+sqrt(3)m,       mD<p,
 (p+m²)/(2m) ≥ sqrt(D²−1/4).                               (1)
```
Here P can itself be T. Only a weak bound h≤1 is needed.

## Pairs involving active vertices

A minimum pair joining active hull vertices i,j must join
consecutive vertices of H. Indeed the radius-D disks about
chosen diameter partners contain all of H and their outward
unit normals at i,j differ by at most 1+m/D<sqrt(3), so
the normal test of 1325 applies. Moreover N(i)=N(j) is a
singleton, even when some other vertex has degree three.
For completeness put i=(0,0), j=(m,0). An exclusive partner Q
of i has Q_x≥sqrt(D²−1/4) by (1) and hence |Q_y|≤1/2.
An exclusive partner of j is then too far from Q, since
2 sqrt(D²−1/4)−m>D. If j has instead a common partner P,
```
 PQ² ≥ 2D²−mD−D > 1,
```
forcing a diameter triangle. This excludes exclusive partners;
two common ones give the forbidden four-cycle.

For a mixed minimum iY=m with i active, Y in I and v in N(i),
the projection of iv onto the ray iY is at least sqrt(D²−1/4)
by vY≤1 and (1). Thus each i has at most one such neighbor
since all directions lie strictly within 30 degrees of iv.

Every actual spoke center c of Y must satisfy
```
          c≠i,    ic≠m,    c in N(i) or c in N(v)
                            for every v in N(i).              (2)
```
The first two constraints follow from m<1 and 2m<1. For the
last, suppose both ci and cv are at most one and c is distinct
from i,v. This is exactly the disk estimate of the endpoint
test in 1329. In detail, let ρ=vY≤1. At Y,
```
 cos(angle iYv)=(m²+ρ²−D²)/(2mρ) ≤ −sqrt(3)/2.
```
The angle at v between vi and vY is acute or zero, with sine
at most m/(2D) by the sine rule. On v's unit circle the ray
vi is inside the angular interval of c's disk with margin at
least M(cv,D)≥M(1,D), where M is as in 1325. Since
```
 sin M(1,D) ≥ (D−1)/sqrt(3) > m/(2D),
```
the radial projection of Y is strictly inside c's disk.
So is Y itself by convexity, a contradiction. This argument
is applied for each v separately, even for a vertex i with
more than one diameter partner.

One further restriction is useful. If two different vertices
i,j with common partner v both have the same mixed minimum
neighbor Y, the cosine estimate at Y puts Yi,Yj each within
30 degrees of the direction opposite Yv. Hence ij≤m, forcing
ij=m and equality in both angle bounds. Equality would require
p=m²+sqrt(3)m, or m=w(1). We rule out this boundary below.

### Why the cone is strict here

We show that an occupied flank below one can be found, even if a particular pair across T were at distance one.
For consecutive hull vertices B,F, if BF=1 then any disjoint
diameter forces both quadrilateral diagonals to be diameters,
by the strict diagonal-sum inequality. Every active vertex
outside B,F would be a diameter neighbor of B or F. Each of
B,F has at most two neighbors in C, so these two vertices and
their neighbors in C account for at most six of eight centers.

If B,F are consecutive only after omitting T, the same argument
applies to any diameter disjoint from B,F and not incident
to T, as all its endpoints are on the opposite hull chain.
Any active center outside B,F and their diameter neighbors
must therefore have T as its only diameter partner. There are
at least two such centers and T has at most two neighbors.
In this equality case T must have two diameter neighbors in C.
Those neighbors are consecutive among C by the occupied-flank
argument, and cannot themselves straddle T: a diameter from T
to a hull neighbor would be a hull side. A diameter side is
impossible since all diameter edges would meet its ends, giving
at most six active vertices by the degree-three bound. Thus
T's two neighbors form a genuine hull side, which has length
strictly below 1 by the preceding paragraph. In either case
we can choose an occupied flank of length **strictly below**
one whenever an occupied flank exists. This gives strict
p>m²+sqrt(3)m in (1) and proves the no-sharing restriction.

## The sterile vertex and the inner count

Suppose T is inactive. Then T lies in every unit disk at a
spoke center. All ten sites of I therefore remain strict
vertices in the enlarged set I union {T}, since each has a
supporting unit disk. T is a strict hull vertex from the
start, so this is a strictly convex eleven-gon.

At most three minimum pairs can touch T: all rays lie in an
open semicircle and are separated by at least 60 degrees.
At most **two** of these can join T to I. Otherwise orient
the inward half-plane at T to have directions between −90
and 90 degrees. Three minimum neighbors in I have angles
a<b<c there with successive gaps at least 60 degrees. Take
the middle site Y and a unit supporting disk there. Since
the two other neighbors are strictly on the inner side of
the tangent line, the outward normal has direction between
(a+b)/2 and (b+c)/2: these are the bisector directions of
the three equal-length rays in pairs, and the normal's dot
product with the middle ray must be largest. Since |b|<30
degrees the normal's direction lies within 60 degrees of
the inward axis. Its disk center therefore projects from T
by less than m−1/2<0 on that axis, impossible. This argument
uses only neighbors in I, not containment of the other hull
vertices in the supporting unit disk.

If D≤1+m, minimum pairs within I have normal difference
at most D+m<sqrt(3). They are sides in I when T is active,
and sides in the eleven-gon just described when T is inactive,
by the normal test; there are at most ten or nine respectively.
If D>1+m there is no minimum from A to I or from A to an
inactive T, by comparison with a diameter partner. In this
case we can simply bound the minimum pairs in I by fourteen.
Indeed two sites of J have supports with a choice of centers
at distance at most one (take a common center if available;
otherwise a complete two-by-two diameter graph is impossible).
Thus minimum pairs inside J are sides by normal difference
at most 1+m, at most eight; each single site meets at most
three minimum pairs in I by strict convexity. The checker
below bounds the number of candidate minimum pairs within
A by three, and an inactive T contributes at most two more.
This gives at most 14+3+2=19, impossible. Hence take D≤1+m.

## A sharing exclusion for inactive T

When T is inactive the active vertices are exactly C.
Suppose distinct active degree-one vertices i,j belong to a
diameter path i,a,c,b,j with five distinct vertices. They
cannot share a mixed minimum neighbor Y supported by c.
In fact i,c are consecutive among C because they are diameter
neighbors of a; likewise c,j are consecutive. Thus the ray
ca lies inside angle icj, by strict convexity of the active
octagon. The isosceles triangle ica has ia=ca=D and ic≤1,
so angle ica>60 degrees. On the other hand i and j would
both lie in the radius-m disk about Y with cY=1, giving
angle icj≤2 asin(m)<60 degrees. This is a contradiction.

## Finite ledger

Use the fixed cyclic labels in the theorem; do not identify
reflections. Generate all sets of pairwise meeting-or-crossing
diameter edges in increasing order. Stop a branch once a vertex
would have over two diameter neighbors in C. At a candidate
require every vertex in C active, and every middle diameter
neighbor in radial order to be T. This order is read cyclically
after the chosen vertex because the hull is strictly convex.
No unit hull marks are tested. The three graphs without two
members of C in a common diameter neighborhood are exactly
the displayed list.

For every other graph, write M for a nonempty proposed set
of minimum pairs within A. Try every subset of the consecutive
hull pairs with identical singleton diameter neighborhoods.
For each M assign the two single contacts to centers in C
with repetition, 36 choices. For each i in A, form the list of
allowed supports (2), testing ic≠m by absence from M.

* Credit i with one possible mixed minimum if the list contains
  two cyclically consecutive centers of C (a possible junction).
* Of the remaining vertices, credit each of diameter degree at
  least two if its list allows at least one single contact.
* For the remaining degree-one vertices maximize the number
  assigned to a permissible single contact. They may be skipped.
  Distinguish the two sites even when their centers agree.
  Forbid sharing the same site by two vertices with a common
  partner and, for inactive T, the five-vertex-path sharing
  just excluded.

These relaxations only overcount. In particular the first two
credits are not subjected to any sharing conflict. The checker
adds the credits to |M|. On 119 active-T graphs of maximum
degree two, 28 active-T graphs of maximum degree three, and
64 inactive-T graphs of maximum degree two, the test counts
are respectively 5,220, 2,088 and 1,944. For every nonempty
M the bound is at most nine when T is active, at most seven
when inactive.

With active T even an empty M gives at most nine mixed pairs;
adding ten within I always gives at most nineteen. With inactive
T and nonempty M we have at most 7+9+3=19 including the pairs
at T. With inactive T and empty M the bound on active mixed
pairs is eight. If a minimum joins an active vertex to T,
that vertex cannot have a mixed minimum as well, by the same
small cone since T is at most one from its diameter partner.
This gives at most 7+9+3 again. Otherwise T contributes at
most two and we have 8+9+2=19. In every case the required
twenty occurrences are impossible.

Run Python 3 with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
The printed labels are necessary diameter graphs only. The
checker neither places the sites nor scans lower distance ranks.
