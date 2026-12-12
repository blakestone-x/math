# Seven diameter endpoints and eight hull marks: at most four active marks

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose there are
nine strict hull vertices with exactly seven diameter endpoints
and eight hull pairs at the second length. Then at most **four**
of these eight pairs join two diameter endpoints.

Call the endpoints active and second-length pairs marks.
[1611](../seven-endpoints-double-contact-exterior-1611/theorem.md)
leaves at most five active-active marks.
[1616](../n19-h9-seven-active-eight-marks-five-active-marks-four-diameters-1616/theorem.md)
forces exactly four diameter pairs in the five-mark case.
Here we exclude its remaining 234 labels. The other necessary
labels from the same scan have four active marks (272) or three
(18). This does not establish realizability of any label.

## Incidences

Generate the 1,012 nonagon labels as in 1616: generate all
diameter graphs covering seven vertices, then their possible
eight-mark sets, minimizing the diameter word dihedrally and
the mark word under its stabilizer. Disjoint diameters must
cross. For a disjoint noncrossing diameter and mark both
crossing diagonals must be diameters, and for two disjoint
noncrossing marks at least one must be, by strict diagonal
sums in a convex quadrilateral.

Select four diameters and five active marks. Reindex just
the active vertices to minimize the diameter and active-mark
words lexicographically, trying shifts in increasing order
and direction + before − to break ties. Reflect if necessary
for clockwise local order 0,…,6. Every selected diameter list
becomes 03 04 15 26. The active marks and label counts are

| Mode | Active marks | Labels |
|---|---|---:|
| 0 | 02 05 14 16 36 | 39 |
| 1 | 02 05 14 25 36 | 39 |
| 2 | 02 14 16 25 36 | 78 |
| 3 | 02 05 14 16 25 | 78 |

The two inactive hull vertices X,Y are low to each other,
meaning below the second length. The scan verifies X is marked
to i and i+1, with i in {0,1,2,4,5,6}, and lies on the open
clockwise hull chain from k to k+1, where k=i+4 if i<3 and
i−4 otherwise (indices modulo seven). Y has only one mark
and need not be placed. The --ledger option gives original
diameter and mark lists, original X,Y, the local images of
the sorted active labels, mode, i and k.

As in 1616 at least two actual nonvertices W,V each have
exactly two active marks. Indeed at least twelve marks must
touch the ten nonvertices; these marks go only to active
vertices and the degree bound is two. Thus WX,VX,WV are
low. We never treat an unoccupied intersection as a site.

## Placement

Normalize the second length to one. As in 1616 consecutive
ratios are at most two, so D, the diameter, is at most two
and every length is at least 1/128. Put p=D²−1. A full
trapezoid BPFQ in clockwise order has diameter diagonals
and unit legs BQ,PF. The endpoints opposite BP are mirror
images in its perpendicular bisector by their swapped
distances and common half-plane. Hence the bases BP,FQ
have opposite boundary directions and lengths multiplying
to p by subtraction of squared lengths.

Let J denote counterclockwise quarter-turn and put
l(t)=sqrt(1−t²/4). For a unit vector U set

    R(U,c,s)=c U + s sqrt(1−c²) JU,    s=±1.

Modes 0–2 use only the **active** constructions of
[1610](../n19-h9-nine-marks-at-most-six-diameter-endpoints-1610/theorem.md).
No second double-marked inactive vertex is assumed. Denote
positions by A_i and distances by |ij|. All three independent
parameters range over [1/128,1].

### Modes 0 and 1

Use the full trapezoids 0145 and 2360. Set
x=|01|, z=|45|, y=|06|, so p=xz and w=|23|=p/y.
Clip w to [1/128,1]. Put A₀=(0,0) and write U,V₀
for unit directions toward 1,6. The vectors A₂,A₅ are
unit, and the diameters 15,26 give dot products

    U·A₅=(x−z)/2,     V₀·A₂=(y−w)/2.

In mode 0, |16|=1, so require x+y≥1 and |c|≤1 for

    c=(x²+y²−1)/(2xy),     U=(1,0), V₀=(c,−sqrt(1−c²)),
    A₅=R(U,(x−z)/2,−1),   A₂=R(V₀,(y−w)/2,+1).

The signs follow from clockwise 016,015 and counterclockwise
062. In mode 1 triangle 025 is equilateral and the signs
follow from counterclockwise 051 and clockwise 026:

    A₂=(1,0),    A₅=(1/2,−sqrt(3/4)),
    U=R(A₅,(x−z)/2,+1),   V₀=R(A₂,(y−w)/2,−1).

In both modes put

    A₁=xU,  A₆=yV₀,  A₄=A₅+zU,  A₃=A₂+wV₀.

### Mode 2 and the angular separation bound

Use full trapezoids 1256 and 2360. Take x=|12|, z=|56|
and w=|60| independently, giving p=xz and y=|23|=p/w,
clipped to [1/128,1]. The checker interchanges its second
input and derived width for these names. Set A₂=(0,0),
A₆=(D,0). From the marks 16,36 and clockwise 261 and
counterclockwise 263 obtain

    u=(x+z)/(2D),      v=(y+w)/(2D),
    U=(u,−sqrt(1−u²)), V₀=(v,sqrt(1−v²)),
    A₁=xU,   A₅=A₆−zU,   A₃=yV₀,   A₀=A₆−wV₀.

Use the following strict bound before placing 4:

    32 D (1−|13|²) > x det(A₃−A₀,A₁−A₀).

Indeed the clockwise rays 01,03,04 lie in the interior
angle of a strict hull vertex, in the stated order. Put
α=∠103, β=∠304. Both are positive and α+β<π/2 since
|04|=D>1=|14| gives a positive cosine at 0 in triangle
014. Using |03|=|04|=D and |34|=2D sin(β/2) gives

    1−|13|² = 2D |01| (cos α−cos(α+β))
             = 2 |01| |34| sin(α+β/2)
             > 2 |34| det(A₃−A₀,A₁−A₀)/D.

Both |34| and x are among the seven low lengths; at most
six doublings separate any two. Thus |34|≥x/64, proving
the bound. It does not require a lower bound on D−1.

With b=A₁−A₀, q=|b|² and h=p/q, the distances D,1
from 4 to 0,1 and clockwise 014 determine

    A₄=(A₀+A₁)/2 + h b/2 − sqrt((1+p)/q−((1+h)/2)²) Jb.

Here h≤(D+1)/sqrt(q)≤384 by |01|≥D−1; we relax to 512.

### Mode 3

Use full trapezoids 0145 and 1256. Put x=|01|, z=|45|,
y=|34| and p=xz. Start as in mode 1 with A₀,A₂,A₅,U,
A₁=xU and A₄=A₅+zU. Put b=A₂−A₁ and q=|b|². Then

    A₆=A₅−b p/q,     q≥p²

by parallel bases and |56|≤1. Since |03|=|04|=D, rotate
A₄ counterclockwise to A₃ (triple 043), with h=y/D:

    A₃=(1−h²/2) A₄ + h l(h) JA₄.

## Double placements and palette

Require all active side orientations and check all prescribed
active distances. For each allowed i put j=i+1, a=|ij|,
E=(A_j−A_i)/a and

    X=(A_i+A_j)/2 − l(a) JE.

Indeed X is on the right of ij. Require X to the left of
the insertion side k,k+1 and low to the other five active
vertices. For each following entry use the indicated length
and direction directly and require |k,k+1|>2a by the
exposed full trapezoid calculation of 1616.

| Modes | i:(length,direction) |
|---|---|
| 0,1 | 0:(x,U), 4:(z,−U), 6:(y,−V₀), 2:(w,V₀) |
| 2 | 1:(x,−U), 5:(z,U), 2:(y,V₀), 6:(w,−V₀) |
| 3 | 0:(x,U), 4:(z,−U) |

Other edges use the general midpoint formula without a
width comparison. From depth eight try both nonvertex
doubles using all 42 ordered active pairs each, as in
1616: this includes both signs, with no adjacency
restriction. Each must be low to its five nonsupports
and X, and the two must be low to one another. Distinct
points require distinct list entries.

Use the disjoint-interval and factor-two rank tests of
1616 on active lows, with X, with either nonvertex, and
jointly including the mutual distance. Eight disjoint low
squared intervals are impossible. Strict separation costs
at least one rank, raised to k if the larger lower endpoint
exceeds 4^(k−1) times the smaller upper endpoint. Rank
seven is impossible counting from zero; rank at least j
requires the upper endpoint times 4^(7−j) to reach at
least 1/4, relaxing the squared second length one. Reject
a parameter box only if every allowed placement fails.

## Replay

Python 3.10+, GCC C++20 with assertions enabled:

    g++ -O3 -std=c++20 angular.cpp -o angular
    (python3 -B scan.py && ./angular) | diff -u receipt.txt -

Closed bisections in three coordinates through depth 16,
outward intervals in units 2^−34, signed 128-bit products
and integer-corrected square roots. The origin is a site;
any coordinate clipped to [−2,2] respects D≤2. Squared
low denominators are clipped to [1/16384,1]. For arbitrary
nonvertex support pairs allow [1/16384,4], including
diameters. The four
mode lines at the end count open, initial bounds,
construction or angular rejection, active distance or
orientation rejection, active rank rejection and failure
of all double placements. All open counts are zero.
