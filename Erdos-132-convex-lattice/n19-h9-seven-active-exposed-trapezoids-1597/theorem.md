# Exposed trapezoids and four successive circle intersections

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, assume nine
strict hull vertices, exactly seven diameter endpoints
and at least nine hull pairs at the second length. Of
the ninety necessary hull labels of
[1595](../n19-h9-seven-active-nine-marks-two-supports-1595/theorem.md),
only fifty remain. They have the following alternatives:

* The two inactive hull vertices have reciprocal support
  and insertion edges as defined below, with one marked
  leg (eight labels) or neither leg marked (four labels).
* At least one of the two vertices has both legs marked,
  and the diameter graph has exactly four edges (38 labels).

No assertion of realizability or of a given number
of spoke centers is made.

## Incidences

Use clockwise hull order 0,…,8. Call a hull vertex active
if it belongs to a diameter pair. Let G be the diameter
pairs and M the marks (second-length hull pairs). Generate
the same 496 diameter lists and 178 combined lists as
1595 using only diagonal sums and dihedral reduction.
Discard its 88 excluded labels having at least six
active-active marks. Each remaining label has exactly
nine marks. Each of the two inactive vertices X,Z is
marked to two active vertices.

For each inactive vertex X, its two active supports
are consecutive in the active cyclic order, say B,P.
Write F,Q for the consecutive active vertices around X
in the sense that X occurs on the open clockwise chain
from F to Q with no intervening active vertex. These
are the **support** and **insertion** edges BP and FQ.
The scan checks this setup, X outside the clockwise
chain B to P, and diameters BF,PQ. Thus B,P,F,Q
are distinct and in that cyclic order: indeed the
two diameters have distinct ends (the scan's pairs
BP and FQ are disjoint) and must cross. The legs
are BQ and PF. Call this arrangement full when both
legs are marked. The two arrangements are reciprocal
when the insertion edge of either is the support
edge of the other.

Use diameter one and let r be the squared second
length. A full arrangement is a trapezoid with bases
of lengths x=BP, y=FQ satisfying xy=1−r. With
l(z)=sqrt(1−z²/4), the positions are

    B=(0,0),       P=(x,0),
    F=((x+y)/2,−l(x+y)),    Q=((x−y)/2,−l(x+y)),
    X=(x/2,−sqrt(r−x²/4)).

These follow by subtracting the squared distances
to B and P, choosing the right side of the directed
line BP in each case by order. Since X lies strictly
to the left of FQ,

    y>2x,       XF>y/2>x,

by the depth comparison of 1595. Two reciprocal full
arrangements are therefore impossible, since we would
also require x>2y. This excludes eighteen labels.

Of the others twelve have neither arrangement full.
The scan verifies they are reciprocal and records
their number of marked legs. For the sixty with
some full arrangement, try each full choice in turn.
Start with B,P,F,Q,X. Whenever an unplaced hull
vertex v has two placed neighbors i,j in G union M,
append v by intersecting its two prescribed circles.
Choose the least eligible v, using the first two such
neighbors in placement order. Among successful choices
of the starting arrangement take the lexicographically
least starting word. This covers twenty-two labels.
For the other 38 the scan checks |G|=4.

## Exact replay of the twenty-two

For a step (v,i,j) with squared radii u,w about i,j,
write J for counterclockwise quarter-turn and use

    d=j−i,    q=|d|²,    t=(u−w+q)/2,
    v=i+(t d ± sqrt(u q−t²) Jd)/q.

Here letters denote position vectors. Radii squared
are one on G and r on M. Use the minus sign when
i,j,v are in clockwise cyclic order and plus otherwise;
strict hull order distinguishes the branches even when
the two base points are not consecutive.

Use x in [1/256,1/2] and y in [1/256,1] by y>2x and
the low lower bound of 1595. Both base pairs are outside G union M on the
chosen words as checked by the scan.
Require r≥1/4 as before. Check all 36 squared hull
distances, including every prescribed high pair,
and check that all other hull letters are right of
each directed hull side.

Use the disjoint-interval and factor-two rank tests
of 1595 on the low lengths. From depth twelve use
its two-anchor completion with **both** inactive
vertices X,Z as anchors. If seven strictly disjoint
low intervals are not found, the block containing
the two squared lengths BP² and XF² still represents
two distinct values by the strict comparison above.
Select intervals strictly disjoint from that block
greedily by right endpoint. Six mutually disjoint ones
reject; five together with the individual BP² and XF²
intervals give seven covering intervals. With neither
certificate decline completion.

All **ten** nonvertices have low distances to X,Z,
so try all 49 ordered squared distance interval pairs
and both intersection signs. Require the squared
distances to all nine hull vertices to be compatible
with a low interval or r. This last test is relaxed
at X,Z. Reject if there are fewer than ten surviving
position boxes, provided each has squared diagonal
strictly below the least lower endpoint among the
seven intervals. This ensures one box covers at most
one nonvertex. No equality is inferred by overlap.

## Reproduction

Use Python 3.10+, GCC C++20 and assertions enabled:

    g++ -O3 -std=c++20 lift.cpp -o lift
    python3 -B scan.py --input > words.txt
    (python3 -B scan.py && ./lift < words.txt) | diff -u receipt.txt -

The --input lines give G,M in digit pairs, BPFQX,
then four triples vij. The --ledger option includes
the other labels with records (marked-leg count,
B,P,F,Q,X). The chart uses closed bisections of both
axes through depth 18, outward intervals in units
2^−34, signed 128-bit products, integer-checked roots
and the same denominator and coordinate clips as in
1595. The origin is a site and the diameter is one;
every distinct squared point distance is at least
1/65536. In row order starting at zero, the columns
give open, initial bounds, intersection failure,
high mismatch, low miss or orientation, rank/palette
and completion rejection. The extra counts give
completion calls with a certified palette and those
failing the position count. All open counts are zero.
