# Five active marks and eight total marks: exactly four diameters

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, let the strict
hull have nine vertices with seven diameter endpoints.
Call those endpoints active, and pairs at the second
length marked. Suppose eight hull pairs are marked and
five of them are active-active. Then there are exactly
four diameter pairs.

This removes 310 of the 834 necessary nonagon labels left by
[1611](../seven-endpoints-double-contact-exterior-1611/theorem.md).
The others have five active marks with four diameters
(234 labels), four active marks (272) or three (18).
No claim of realizability is made.

## Hull and nonvertex data

By the planar diameter bound every nondiameter length is
rich (at least twenty occurrences). As in 1611 this gives
consecutive distance ratios at most two: otherwise the
relation of being no farther than the lower length of a gap
would partition the set into classes in which pairs at
that lower length are diameters, totaling at most nineteen.
Normalize the diameter to one, put r equal to the squared
second length and call shorter pairs low. Then r≥1/4 and
the minimum distance is at least μ=1/256.

The ten nonvertices have at least twelve incident marks.
All such marks go to active vertices and each nonvertex
has at most two, by the
[local degree lemma](../second-distance-local-degree2-1030/README.md)
and strict convexity of squared distance (a nonvertex
cannot be farthest from any other site). Thus there are
at least two distinct **actual nonvertex doubles** W,V,
each marked to exactly two active vertices. Their mutual
distance is low.

The hull incidence scan independently regenerates the
1,012 labels of 1611. Two disjoint diameters must cross.
For disjoint noncrossing pairs, a diameter and a mark
require both crossing diagonals to be diameters, two
marks require at least one; these are strict diagonal-sum
inequalities in a convex quadrilateral. Generate all
diameter lists with seven endpoints, then the compatible
eight-mark lists, reducing the diameter list dihedrally
and the mark list under its stabilizer. Select the rows
with five active marks and at least five diameters.
Four is the absolute minimum to cover seven endpoints.

In **every** selected row, the two inactive hull vertices
X,Y are low to one another and X has two active marks,
Y one. Hence requiring a double-marked inactive vertex
X is automatic, not an additional hypothesis. W and V
must both be low to X. The test below does not need Y.

## Ledger

Number the active vertices in cyclic order 0,…,6, using
the least pair of diameter and active-mark words under
dihedral relabeling, breaking ties by the first shift
0,…,6 and direction + before −. Reflect the plane as
necessary so the chosen order is clockwise. The scan
verifies X is marked to i,j=i+1 and inserted on the open
clockwise chain from k to l=k+1, with i≠k (indices
modulo seven). Thus X is right of ij and left of kl.

The first fifteen receipt rows give the mode, label count,
active diameter and mark words, a starting quadruple BPFQ,
three placement triples and the allowed list of **ik**
digit pairs. The last four modes use the same active
graph but distinguish the placement of X. The scan checks
all starting and placement incidences and that each
selected label has exactly one matching row. The option
--ledger gives original diameter and mark lists, original
X,Y, images of the sorted active labels, mode and ik.

## Two-dimensional active charts

Write J for counterclockwise quarter-turn, A_i for the
position vector of i. The starting quadruple B,P,F,Q
is in clockwise order with BF,PQ diameters, BQ,PF
marks and BP,FQ low. Write x=BP, y=FQ in [μ,1].
Since F,Q have their distances to B,P reversed and
are on the same side of BP, they are reflections across
the perpendicular bisector of BP. Subtraction gives
r=1−xy, and with H=sqrt(1−(x+y)²/4) we have

    B=(0,0), P=(x,0), F=((x+y)/2,−H), Q=((x−y)/2,−H).

For a placement triple vij the two already placed
vertices i,j have prescribed squared distances u,w
to v, each 1 or r. Let b=A_j−A_i, q=|b|² and
p=(u−w)/q, using 0 or ±xy for the numerator. Then

    A_v=(A_i+A_j)/2 + p b/2 ± sqrt(u/q−((1+p)/2)²) Jb,

with minus for clockwise ijv and plus otherwise, by
strict convexity even for nonconsecutive centers.
The coefficient satisfies |p|≤513 since
|(1+p)/2|≤1/sqrt(q)≤256. For q use its prescribed
value when known, including x² and y² for the two
bases. Test all active side orientations, prescribed
diameter and mark constraints and all low distances.

## Three occupied doubles

From depth six try every listed ik. The position of X
from its two active contacts is

    X=(A_i+A_j)/2 − sqrt(r/|b|²−1/4) Jb,  b=A_j−A_i.

Require X left of kl and low to the other five actives.
In modes 11–14 only, the scan verifies ij=BP and kl=FQ.
Use X=(x/2,−sqrt(r−x²/4)) directly. Since X is below
FQ, its squared depth exceeds H² by y(y−2x)/4>0.
Use y>2x and x<1/2 from the start in those modes.

From depth nine for each passing X use the same formula
for a nonvertex double over all 42 ordered distinct
active pairs ij, covering both signs. Do not assume
that the supports are consecutive, or that either
nonvertex is exposed. Require each candidate low to
the other five actives and X. Try all unordered pairs
of distinct retained entries as W,V and require WV
low; one fixed entry cannot represent two different
points for a given geometry. These checks depend on
actual occupied doubles, not on vacant intersections.

Apply the seven-low-value tests of 1611 to the active
lows, after adding X, with each trial nonvertex, and
jointly including WV. Eight pairwise disjoint squared
intervals, found greedily by increasing right endpoint,
are impossible. Propagate lower bounds on zero-based
ranks in that same order. Strictly separated intervals
cost at least one rank, raised to k when the larger
lower endpoint exceeds 4^(k−1) times the smaller upper
endpoint. Rank seven is impossible, and rank at least j
requires the upper endpoint times 4^(7−j) to reach at
least 1/4 by r≥1/4. Reject a parameter box only when
all allowed placements fail the necessary tests.

## Reproduction

Python 3.10+, GCC C++20 with assertions enabled:

    g++ -O3 -std=c++20 flanks.cpp -o flanks
    python3 -B scan.py --input > words.txt
    (python3 -B scan.py && ./flanks < words.txt) | diff -u receipt.txt -

Use closed bisections of both axes through depth 23,
outward intervals in units 2^−34, signed 128-bit
products and integer-corrected square roots. The origin
is a site, so coordinates are clipped to [−1,1] and
squared site distances used as denominators to
[1/65536,1]. In the last fifteen rows the counts give
open, starting bounds, construction failure, active high
mismatch, active low or orientation failure, active
rank, and all-double-placement rejection. Every open
count is zero.
