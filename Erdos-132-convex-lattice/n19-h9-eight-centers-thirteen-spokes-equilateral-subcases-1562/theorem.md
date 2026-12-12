# Two equilateral apex tests and an extra occupied junction

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices, eight centers and thirteen spokes, the 164
necessary seven-mark labels of
[1560](../n19-h9-eight-centers-thirteen-spokes-seven-hull-marks-1560/theorem.md)
reduce to **47**. No claim of realizability or exclusion of
the thirteen-spoke row is made.

## Setup

Use the second length as unit. The strict hull vertices
are 0,…,8 cyclically. A mark is a unit pair on the hull.
The centers 0,…,7 have spokes (unit contacts to the ten
nonvertices); T=8 does not. Three nonvertices are junctions
of two successive center arcs of the unit disk intersection,
the other seven each have one support. Write J for the
three occupied center pairs. Nonvertices are low (at
distance below one) to one another and to any hull vertex
not supporting them. There are seven low lengths, belonging
to [1/128,1), each with a successor at most twice as large.
With D the diameter, p=D²−1, m the minimum, we have

    p<.335,    m ≥ p/(sqrt(3/4+p)+sqrt(3/4)).

## The extra site

When T has no diameter and has two marks, the two marked
centers are a successive pair outside J. T belongs to all
eight center disks, with equality at precisely those two.
Thus T is itself at their genuine junction. This is the
same disk argument as in 1560. Its distances to all ten
nonvertices and all other centers are low.

For these labels do a separate pass with this fourth
junction. Use T **only as an extra site**, never among the
measured hull letters (including auxiliary partners). It
does not count as a new spoke for purposes of the theorem.
A requirement of one or two specified supports is valid
also at this site. Necessary additional center contacts
still come from actual spokes: absence of a shared junction
in this enlarged set implies absence among the original
three. The remaining ten nonvertices still give at least
eight or seven other nonvertices after measuring two or
three sites respectively. In particular all two-anchor
completion arguments retain the same counts. The packing
and strict side conditions remain on the original hull
with all nine vertices.

Use the following **local** certificates and incidence
functions as in 1560, now tested on this enlarged set. The
scan checks the same cyclic orders, spacing hypotheses,
measured high pairs, and contact restrictions; no count of
other singles is used.

| Source | Modes | Assignments |
|---|---|---:|
| 1513 | halfU, unshared E contact | 2 |
| 1518 | 0,1,2 with the prescribed F and where required Q contacts | 26 |
| 1522 | low, fullP, fullQ with the indicated hull extensions | 32 |
| 1528 | outer0, three junctions | 6 |
| 1531 | mode 2, two junctions | 2 |
| 1534 | mode 2, two junctions, FY=1 and KY low | 2 |
| 1512 | opposite | 6 |

For opposite use precisely the local transfer in
[1535](../n19-h9-eight-centers-fourteen-spokes-excluded-1535/theorem.md).
In clockwise B,P,E,F,Q,R, the high list is BF=PQ=D,
BQ=PF=1 with optional marks BE and PR. ER is low,
BP,EF,QR occupied with the extra junction allowed.
The packing condition is four disjoint diameters inducing
at most five edges. E and R each have a diameter partner
outside these six letters since each is active and no
diameter at either occurs inside. The partners cannot be
T, and are low to the three measured junctions including
T if used; neither could be one of its marked centers in
that case. This does not depend on which vacant pair T
occupies.

## Two wing transfers

On the **original** J, use 1535's wing tests, four labels
each. Read clockwise B,P,F,Q after reflection if needed;
the letter list is BPFQEWU. Require real junctions BP and
EF, diameters BF,PQ,EU, marks BQ,PF, and just the following
additional high pairs. The induced packing test is for
four disjoint diameters.

* Wing0: E then F in center order, clockwise E,F,U,
  FU=1 and PW or QW is a diameter. Induce at most
  five diameters, giving p<.21.
* Wing1: F then E in center order, clockwise Q,E,U,
  QU=1 and FW is a diameter. Induce only the four
  diameters, giving p<.172.

All seven letters are distinct; Q may be T. These tests
require only the two indicated real junctions, not
occupation of FQ. No additional site is inferred.

## New tests

Use **only** the original J. Read the six distinct hull
letters in the clockwise order indicated, up to reflection.
The word output is BPFQAW. Require

    BF=PQ=D,     BQ=PF=1,    X at BP,    Y at AW.

X,Y are actual nonvertex junctions. In addition:

| Mode | Clockwise order | Diameter | Marks | Labels |
|---|---|---|---|---:|
| 0 | B,P,A,W,F,Q | BW | BA,QA | 30 |
| 1 | B,P,F,Q,A,W | FW | PA,FA | 3 |

All unlisted hull pairs among these letters are low.
For mode 1 require additionally the packing test of
[1522](../n19-h9-eight-centers-fourteen-spokes-turn-subcases-1522/theorem.md):
four disjoint diameters inducing at most six, or at least
five diameters with maximum degree two and each meeting a
leaf. Hence p<.28 in that mode.

Put a=BP, b=FQ, l(z)=sqrt(1−z²/4), L=l(a−b). Write
J₀ for counterclockwise quarter-turn and

    R(v,z)=(1−z²/2)v+z l(z) J₀v.

By the full-pair frame of 1512, p=ab and

    B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
    X=(a/2,−l(a)).

The equilateral apex is fixed: B,A,Q clockwise in mode 0
and P,F,A clockwise in mode 1. Thus

    mode 0: A=R(Q,1),        W=R(F,z),
    mode 1: A=P+R(F−P,−1),   W=F+R(B−F,z).

The signed chord z lies in [−1,1] since WF (mode 0) or
WB (mode 1) is D|z|<1. For r=AW,

    Y=(A+W)/2−l(r) J₀(W−A)/r.

The right-hand junction is selected by the clockwise
turn, less than π, of the two outward disk normals.

Use these low lengths, squared:

    BP FQ FX D|z| WP WQ WA XA XW
    AP AF (mode 0) or AB AQ (mode 1)
    BY PY FY QY XY.

As in 1518, FX²=b²(1/4+u²), where
u=(2a−b)/(4(L+l(a))). Hence FX<b. No clip relating
a and b via a strict hull side is used.

## Replay

Use Python 3.10+ and GCC C++20 with assertions enabled
in a checkout containing the cited siblings:

    python3 -B ../n19-h9-eight-centers-thirteen-spokes-seven-hull-marks-1560/scan.py --open > input.txt
    python3 -B scan.py < input.txt > actual.txt
    g++ -O3 -std=c++20 equilateral.cpp -o equilateral
    ./equilateral >> actual.txt
    diff -u receipt.txt actual.txt

The scan accepts --ledger for assignments, --open for just
the residual labels and totals. As in 1560 the three pair
lists are diameters, **occupied pairs**, marks. Earlier
numerical certificates are not rerun.

The new search uses the outward 2⁻³⁴ integer arithmetic,
corrected roots, strict-order and factor-two rank tests
of 1534. Bisect a,b in [1/128,1] and z in [−1,1]
simultaneously through depth 22, retaining both endpoints.
Require each low length in [1/128,1] with the weak lower
bound, clipping r to [1/128,1] before division. Coordinates
can be clipped to [−2,2] as B is the origin and D<2.

From depth 11 use 1534's two-anchor completion rule.
Seven greedily selected disjoint squared-length intervals
in upper endpoint order cover all low squared lengths,
the first enclosing m². With fewer, decline the test.
About X and Y try all 49 squared-radius pairs from these
intervals with both signs, checking for a possible low or
unit distance to each hull letter. Decline without a
positive first lower bound, with XY lower bound below
1/256, or if any viable box lacks a certified diameter
below m. Otherwise at least eight boxes are necessary for
the other eight nonvertices. Overlap does not imply
coincidence. Each line gives mode then open, bounds,
strict-order, rank-gap and completion leaves. Both open
counts are zero.
