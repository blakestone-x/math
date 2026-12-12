# Nine hull marks force at most six diameter endpoints

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose the
strict hull has nine vertices and at least nine hull pairs
at the second distance. Then at most six hull vertices
belong to diameter pairs.

There is no assumption on the number of spoke centers.
This does not exclude all nine-vertex hulls, or settle
the nineteen-point question.

## Reduction and placement ledger

[1592](../n19-h9-nine-marks-at-most-seven-diameter-endpoints-1592/theorem.md)
gives at most seven diameter endpoints. Suppose exactly
seven. Call them active, the two other hull vertices
inactive, and hull pairs at the second length marks.
[1595](../n19-h9-seven-active-nine-marks-two-supports-1595/theorem.md)
gives exactly nine marks, two from each inactive vertex
to active vertices. [1597](../n19-h9-seven-active-exposed-trapezoids-1597/theorem.md)
leaves fifty labels. The [four tests of 1607](../../notes/Fathom-proof-batch-2026-12-12-1607utc.md)
remove the twelve reciprocal cases and the twelve
four-diameter cases with a six-vertex rotation witness.
We test the remaining 26 here.

The scan repeats the 1597 enumeration, classification and
the rotation-witness selection from 1607. For each remaining
label renumber just the seven active vertices cyclically as
0,…,6, reflecting the plane if necessary for clockwise
order. Use local indices modulo seven. The diameter list
in every row is **03 04 15 26**. The five active-active
marks and placements reduce as follows.

| Mode | Active-active marks | Support pairs |
|---|---|---|
| 0 | 02 05 14 16 36 | 12 02 10 06 16 14 24 |
| 1 | 02 05 14 25 36 | 12 02 10 06 16 14 24 |
| 2 | 02 14 16 25 36 | 12 45 02 46 01 56 06 16 05 25 41 42 |

A support pair ij encodes **two** inactive vertices X_i
and X_j. Vertex X_i is marked to i and i+1. It lies on
the open clockwise hull chain from k to k+1, where
k=i+4 for i=0,1,2 and k=i−4 for i=4,5,6. Every unlisted
pair, including X_i X_j, is low (shorter than the second
length). For example, 02 means one vertex marked to 0,1
inserted between 4,5, and one marked to 2,3 inserted
between 6,0.

The first two columns of the receipt are the original
diameter and mark lists. The next two give the chart
and placement. The last three columns are direction
(+1 original order, −1 reversed), original labels of
active vertices in local order, and original labels of
the two inactive vertices in placement order. The scan
tries all starts and directions on the active list that
give the stated diameter word. For each inactive vertex
it checks the two consecutive supports and the directed
insertion gap in original nine-vertex order. It chooses
the least active mark word and breaks ties by sorted
records (number of marked legs, support start, original
inactive label), then active order and direction. It
asserts the chart and pair lists exactly.

## Common coordinates

Normalize the second length to one. Write D for the
diameter, p=D²−1 and A_i for the active position vectors.
A full trapezoid here has diameter diagonals and unit legs:
0145 with bases 01,45; 2360 with bases 23,60; or 1256 with
bases 12,56, as specified below. Each pair of bases has
product p and opposite boundary directions. Indeed the
two vertices opposite the first base have reversed
distances 1,D to its endpoints, so are reflections in
its perpendicular bisector on the same side of the base.
Subtracting the squared leg from the squared diagonal
gives the product.

In each mode the four low base lengths of two full
trapezoids are x,z and y,w, respectively. Take axes
x,y,z in [1/128,1] by the rich factor-two bound of
1595. Thus p=xz, w=p/y; clip w to the same range.
Set J to counterclockwise quarter turn and use

    R(v,c,s)=c v+s sqrt(1−c²) Jv,       s=±1.

### Modes 0 and 1

Take x=01, z=45, y=06, w=23. Write A₀=(0,0),
U=A₁/x and V=A₆/y. Then A₂ and A₅ are unit vectors.
From the diameters 15 and 26,

    U·A₅=(x−z)/2,           V·A₂=(y−w)/2.

In mode 0, 16 is a mark. Put

    c=(x²+y²−1)/(2xy),      U=(1,0),  V=(c,−sqrt(1−c²)),
    A₅=R(U,(x−z)/2,−1),     A₂=R(V,(y−w)/2,+1).

Require x+y≥1 and c in [−1,1]. The signs follow from
clockwise 016 and 015 and counterclockwise 062.

In mode 1, triangle 025 is equilateral instead. Put

    A₂=(1,0),    A₅=(1/2,−sqrt(3/4)),
    U=R(A₅,(x−z)/2,+1),     V=R(A₂,(y−w)/2,−1).

Here 051 is counterclockwise, 026 clockwise. In both
modes complete the active set by

    A₁=xU,   A₆=yV,   A₄=A₅+zU,   A₃=A₂+wV

using the two parallel-base relations.

### Mode 2

Now take x=12, z=56, y=23, w=60. The two trapezoids
share diameter 26. Put A₂=(0,0), A₆=(D,0). Let U,V
denote the unit directions from 2 to 1,3 respectively.
By the marks 16,36 the horizontal components are

    u=(x+z)/(2D),       v=(y+w)/(2D).

Use U=(u,−sqrt(1−u²)), V=(v,sqrt(1−v²)), since
261 is clockwise and 263 counterclockwise. Then

    A₁=xU,   A₅=A₆−zU,   A₃=yV,   A₀=A₆−wV.

The remaining vertex 4 has distances D,1 to 0,1. Set
b=A₁−A₀, q=|b|² and h=p/q. The clockwise triple
014 gives

    A₄=(A₀+A₁)/2 + h b/2 − sqrt((1+p)/q−((1+h)/2)²) Jb.

Since sqrt(q)≥D−1, D≤2 and sqrt(q)≥1/128, we have
h≤(D+1)/sqrt(q)≤384; the code uses 512.

## Inactive vertices

Check all active side orientations and all 21 active
squared distances. For a full base use its parameter
directly for the distance. To add X_i set j=i+1,
a=|A_j−A_i| and E=(A_j−A_i)/a. Use

    X_i=(A_i+A_j)/2 − sqrt(1−a²/4) JE.

The sign follows because X_i is on the right of the
directed support side. Require it on the left of the
opposite insertion side k,k+1. When both legs are
marked, require also |A_(k+1)−A_k|>2a by the depth
comparison of 1597. In this case a and E are directly
available from the chart:

| Modes | Side starts i with (length,direction) |
|---|---|
| 0,1 | 0:(x,U), 4:(z,−U), 6:(y,−V), 2:(w,V) |
| 2 | 1:(x,−U), 5:(z,U), 2:(y,V), 6:(w,−V) |

For the other support edges compute the correction
from the midpoint as −sqrt(1/a²−1/4) J(A_j−A_i).
Test every other active distance to X_i as low and
test the mutual inactive distance as low for every
listed pair passing the individual tests. A box is
rejected only when all placements for its mode fail.

## Palette and completion

Use the disjoint-interval and factor-two rank tests of
1595 for the active lows, then with each single insertion,
then with each pair. The code retains the relaxed lower
bound 1/4 for the squared second length, now one.

From depth eleven, if seven strictly disjoint low squared
intervals are selected greedily by increasing right
endpoint, use the two-inactive-anchor completion of
1597. All ten nonvertices are low to both anchors.
Try all 49 ordered interval pairs and both intersection
signs. Require each distance to the nine hull vertices
to meet a low interval or the unit value. Only if each
surviving box has squared diagonal below the least lower
endpoint among the seven intervals do we reject for
fewer than ten such boxes. No equality is inferred
from interval overlap.

## Replay

Use Python 3.10+ and GCC C++20, assertions enabled:

    g++ -O3 -std=c++20 last.cpp -o last
    (python3 -B scan.py && ./last) | diff -u receipt.txt -

Use closed halves on all three axes through depth 16,
outward fixed-point intervals in units 2^−34, signed
128-bit products and integer-corrected square roots.
The origin is a site and D≤2, so coordinates are bounded
by two in absolute value. Denominator clips for squared
low distances use [1/16384,1], and circle completion
allows [1/16384,4]. Empty radicand portions may be
relaxed to zero. The final three receipt lines count
open, initial bounds, construction, active distance
or orientation, active rank and all-placement rejection.
The last two counts record seven-interval completion
calls and their rejections. All open counts are zero.
