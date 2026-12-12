# A six-vertex rotation obstruction and completion with one unknown distance

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose nine
strict hull vertices, seven diameter endpoints, and at least
nine hull pairs at the second distance. Of the fifty
necessary hull labels in [1597](../n19-h9-seven-active-exposed-trapezoids-1597/theorem.md),
at most 38 remain: the twelve reciprocal labels without a
full arrangement and 26 of the 38 labels with four diameters
and a full arrangement. No center count is assumed.

## A local rotation lemma

Write six strictly convex points in clockwise order 0,…,5.
Assume opposite pairs 03,14,25 all have length one, and
each step-two chord except 13 has common length d<1,
while 13 is shorter. Then

    01,23,45 are pairwise distinct,
    12,34,50 are pairwise distinct.

Let O be the center of the equilateral triangle 024, and
T the rotation about O taking 0 to 2 to 4 to 0. Equality
of two lengths in either list forces T(j)=j+2 for one
odd index j modulo six. Indeed choose the order of the
equal sides so that their indices differ by +2. The odd
endpoint has known distances to its even neighbor on
the chosen side and to the opposite even point, the
latter distance one. Both even points turn into their
counterparts and cyclic order determines the intersection
side, so the odd endpoint rotates too.

If T(3)=5, then T(5)=1: rotate the triple (3,2,5)
to (5,4,1), using 35=51=d, 25=41=1 and the same
orientation. Conversely T(5)=1 implies T(3)=5 by the
inverse rotation on the same triples. Either implies
T(1)=3 and 13=d, impossible.

If T(1)=3, the perpendicular bisector of 13 contains O,
5 (since 15=35) and T(3), the third vertex of the
equilateral orbit of 1. The ray O5 is the ray toward
T(3), not its opposite: the latter lies strictly in
the clockwise 120-degree sector from O1 to O3. Radial
order about O agrees with the polygon order since O is
interior. Now 5 and T(3) both have distance one from 2,
and O lies strictly inside this disk (radius of 024
is d/sqrt(3)). The ray has only one boundary point.
This forces T(3)=5, again impossible.

## Placement and scope

Use diameter one, squared second length r=d². Call pairs
at d marked, pairs shorter than d low, and a hull vertex
inactive if on no diameter. Search the fifty labels for
six cyclic vertices as in the lemma with all six sides
low, and an inactive vertex X as follows. For some
i in {1,2,4,5}, indices modulo six, put

    B=i, P=i+1, F=i+3, Q=i+4.

Require X on the open clockwise hull chain from F to Q,
marked to B,P and low to the other four. No empty-gap
assumption in the whole hull is made. The reproduced
1597 scan and this additional check find eight labels
with one witness, four with two, all of four-diameter
type. A witness record is (i, six original vertices in
local order, original X). Reflection with relabeling
j ↦ 4−j exchanges i=1,2 and i=4,5, so only i=2,5
are needed.

In both modes BF,PQ are diameters and BQ,PF marked.
From the exposed trapezoid of 1597 put x=BP,y=FQ;
then r=1−xy, y>2x, XF=XQ>y/2>x. Set

    B=(0,0),     P=(x,0),      X=(x/2,−sqrt(r−x²/4)),
    F=((x+y)/2,−sqrt(1−(x+y)²/4)),
    Q=((x−y)/2,−sqrt(1−(x+y)²/4)).

This gives vertices 0,2,3,5. With J the counterclockwise
quarter-turn and A_j the position of vertex j, set

    A₄=(A₀+A₂)/2−sqrt(3/4) J(A₂−A₀),
    v=A₄−A₅,  q=|v|²,
    A₁=A₂−v xy/q.

The first formula uses the orientation of 024. The second
uses the full trapezoid 1245: 12 and 45 are parallel
bases with lengths multiplying to 1−r and opposite
boundary directions. Thus q≥(xy)² by 12≤1.

Test side orientations of the six vertices with X on
the exterior side only for FQ. Test all six-vertex
prescribed high pairs and eleven lows (six sides,
four further distances from X, and 13). Use the
factor-two rank test of [1595](../n19-h9-seven-active-nine-marks-two-supports-1595/theorem.md).
In particular r≥1/4, all distances at least 1/256.
The chart starts at x in [1/256,1/2], y in [1/256,1].

## Interval incompatibility and completion

On the eleven low squared distances, put an incompatibility
edge for strictly disjoint intervals, and also for any two
sides from the same list of the rotation lemma. In mode 2
also put an edge for 23 versus X0 (x versus XQ).
Thus a clique certifies distinct values even if some of
their intervals overlap. Eight contradict the palette.

At depth at least ten, given a seven-clique, its intervals
cover the seven lows. Use X and vertex 2 as anchors: a
nonvertex W is low to X by the farthest-point argument
in [1030](../second-distance-local-degree2-1030/README.md)
and low or at d to 2. Try all 7×8 pairs and both circle
intersection signs by 1597. Check compatibility with all
seven known hull points allowing the seven intervals and
r. Each surviving position box contains at most one W if
its squared diagonal is less than the least lower endpoint
of the seven intervals. Under this guard fewer than ten
boxes are impossible.

**One missing value.** With six certified distinct lows,
allow one further unknown low length λ. For any fixed
five hull anchors all but at most one nonvertex have at
least two anchor distances among the six known lengths
and d. Indeed two exceptions would each have at least
four λ-distances to the five anchors. At least three
anchors in common would lie on both circles of radius
λ centered at these distinct exceptions, impossible.

At depth at least fourteen without a seven-clique, take
a six-clique if available. Use anchors 0,…,4. For each
of their ten pairs try all 7×7 ordered radii from the six
intervals and r, both signs. Of the seven squared distances
from this position box to the known hull points, those
not compatible with any known value must have a common
intersection with each other and [1/65536,r] (using
the upper endpoint of r); this allows λ² to vary even
between boxes. Cover the surviving boxes by enclosing
axis-parallel rectangles. Start a new rectangle or merge
into an existing one only when the entire updated rectangle
has squared diagonal below 1/65536. Decline rejection if
a box itself is too large, or if nine rectangles are
reached. Otherwise the necessary nine distinct nonvertices
cannot fit. Overlap between different rectangles causes
no issue for this upper bound.

## Reproduction

Python 3.10+, GCC C++20 with assertions enabled:

    g++ -O3 -std=c++20 orbit.cpp -o orbit
    (python3 -B scan.py && ./orbit) | diff -u receipt.txt -

Use --ledger for the complete fifty-label scan.
Closed halves in both dimensions through depth 22;
outward intervals in units 2^−34 with signed 128-bit
products and integer-corrected roots, as in 1597. All
coordinates lie in [−1,1] since B is a site. The
columns after each mode are open, initial bounds,
construction, orientation or distance mismatch,
disjoint/rank, eight-clique, seven-value completion
and six-value completion. Both open counts are zero.
