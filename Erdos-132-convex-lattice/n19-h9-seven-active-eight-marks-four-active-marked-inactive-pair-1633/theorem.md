# A marked inactive pair and four active marks: the six larger diameter lists

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose the strict
hull has nine vertices, exactly seven diameter endpoints
(active vertices), and eight pairs at the second length
(marks). Suppose four of the marks are active-active and
the two inactive hull vertices are marked to one another.
Then there are exactly four diameter pairs.

Of the 272 four-active-mark labels in
[1618](../n19-h9-seven-active-eight-marks-at-most-four-active-marks-1618/theorem.md),
the scan verifies twelve have the inactive pair marked.
Here six are excluded; the other six are retained explicitly
in the receipt. The 260 labels with a low inactive pair are
not tested.

## Incidences

Use clockwise labels 0,…,8. Generate all diameter lists
covering seven vertices and all compatible eight-mark
lists, minimizing each diameter word dihedrally and the
mark word under its stabilizer. Disjoint diameters cross;
a disjoint noncrossing diameter and mark require both
diagonals to be diameters, while two disjoint noncrossing
marks require at least one, by strict diagonal sums in a
convex quadrilateral.

Select four active marks. For the twelve labels with XY
marked (X,Y inactive), the scan checks X has two active
marks to B,P and Y one to Z, after naming them in that
order. The first twelve receipt rows give the classification,
mode, diameter and mark words, and XYBPZ. At least four
diameter pairs are needed for seven endpoints. The six
labels with more than four have these data:

| Modes | Diameters | Active marks | XYBPZ in mode order |
|---|---|---|---|
| 0,1 | 04 05 15 16 26 27 | 06 14 17 25 | 38702, 38704 |
| 2–5 | 04 05 15 16 27 | 06 14 17 26 | 38702, 83240, 38704, 83247 |

All pairs neither marked nor diameter are low. In particular
the two groups have different statuses for 26 and 25.

Normalize the diameter to one, let r denote the squared
second length. By the rich ratio bound in
[1611](../seven-endpoints-double-contact-exterior-1611/theorem.md)
we have r≥1/4 and all distances at least 1/256. Also at
least two distinct nonvertices are marked to exactly two
active vertices each: at least twelve of the twenty or
more marks touch nonvertices and every such mark goes to
an active vertex, with at most two per nonvertex by the
[local degree lemma](../second-distance-local-degree2-1030/README.md)
and the fact that a nonvertex cannot be farthest from any site.

## Two active charts

Write A_i for position vectors, |ij| for lengths, J for
counterclockwise quarter-turn and l(a)=sqrt(1−a²/4).

**Modes 0,1.** The diameter path 4,0,5,1,6,2,7 has all
four third-step chords marked. The argument in 1611 uses
only these marks to obtain the alternating two-step lengths
x,y,x,y,x. Indeed each triple along the path is counterclockwise
and each angle between rays at a pivot is in (0,π/3)
because its two-step chord is low. The squared third-step
length at successive angles a,b is

    3−2 cos a−2 cos b+2 cos(a+b),

by summing three unit vectors with turns of magnitudes
π−a and π−b in the same sense. It is symmetric and strictly
decreasing in both variables because 2a+b,a+2b<π. Thus
successive equalities force alternating angles.

Put x=|56|, y=|01| and define C(a)V=(1−a²/2)V+a l(a) JV.
Then

    A₁=(0,0),  A₅=(x/2,−l(x)),
    A₀=A₅+C(y)(A₁−A₅),   A₄=A₀+C(x)(A₅−A₀).

Here 156 is clockwise, 510 and 054 are counterclockwise.
Reflect A₀,A₄,A₅ across the vertical axis to get A₂,A₇,A₆:
path reversal preserves the alternating angles and reverses
the turn signs just as reflection does. Put r=|14|².
The other active incidences are checked here, not inherited
from a different mark list.

**Modes 2–5.** The cyclic quadrilaterals 0146 and 1267
have diameter diagonals and marked legs. In each the
vertices opposite one base are mirror images across its
perpendicular bisector by swapped distances and common
half-plane. The bases are parallel in opposite boundary
directions, with lengths multiplying to 1−r. Put

    x=|01|, y=|46|, z=|12|,   r=1−xy,   w=|67|=xy/z.

Use A₁=(0,0), A₆=(1,0). The unit directions from 1
to 0 and 2 respectively are

    U=((x+y)/2,−l(x+y)),   V=((z+w)/2,l(z+w)).

The projections follow from |06|²=|26|²=r, with
clockwise 160 and counterclockwise 162. Put

    A₀=xU,   A₄=A₆−yU,   A₂=zV,   A₇=A₆−wV,
    A₅=xU/2+l(x) JU.

The last step uses |05|=|15|=1 and counterclockwise 105.

## Inactive pair and actual nonvertices

Check all active distances. For two marked neighbors
i,j place a hull vertex v by

    b=A_j−A_i,   q=|b|²,
    A_v=(A_i+A_j)/2 ± sqrt(r/q−1/4) Jb,

with minus for clockwise ijv, plus otherwise. Use this
first for X with B,P and then Y with X,Z. Check all hull
distances and all points against each directed hull side.

From depth eleven try two **occupied** nonvertex doubles
as in 1611. For each of 42 ordered distinct active pairs
use the minus sign in the same formula, covering both
signs without assuming the supports consecutive. Require
the other seven hull distances low, including both inactive
vertices. Try every pair of distinct retained entries
jointly, requiring also their mutual distance low. One
fixed entry cannot represent two distinct sites at fixed
parameters.

Apply the seven-low-value test of 1611 on the active lows,
then the hull lows, then with either nonvertex, and jointly
including the mutual distance. Eight disjoint squared low
intervals reject. In increasing right-endpoint order,
propagate zero-based rank lower bounds, charging strict
separation at least one rank and k ranks if the larger
lower endpoint exceeds 4^(k−1) times the smaller upper
endpoint. Rank seven is impossible. Rank at least j
requires the upper endpoint times 4^(7−j) to reach 1/4.
A box is rejected by the double test only if no pair
survives.

## Reproduction

Python 3.10+, GCC C++20, assertions enabled:

    g++ -O3 -std=c++20 mixed.cpp -o mixed
    python3 -B scan.py --input > words.txt
    (python3 -B scan.py && ./mixed < words.txt) | diff -u receipt.txt -

Use closed halves on x,y (also z in modes 2–5) in
[1/256,1] through depth 17. Outward intervals in units
2^−34, signed 128-bit products and integer-corrected
roots. Coordinates are clipped to [−1,1] since the origin
is a site, squared denominators to [1/65536,1], including
possible diameters for nonvertex supports. The final six
rows count open, initial bounds, construction failure,
active distance, active rank, inactive distance or hull
orientation, hull rank, and double rejection. All six
open counts are zero.
