# Exactly four active marks at seven diameter endpoints and eight hull marks

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose nine
strict hull vertices, exactly seven diameter endpoints
and eight second-length hull pairs. Then **exactly four**
of the eight pairs join diameter endpoints.

Call diameter endpoints active and second-length pairs marks.
[1618](../n19-h9-seven-active-eight-marks-at-most-four-active-marks-1618/theorem.md)
leaves three or four active marks. With three,
[1622](../n19-h9-seven-active-eight-marks-three-active-marks-four-diameters-1622/theorem.md)
requires exactly four diameters. The [last-leaf
reduction](../n19-h9-seven-active-eight-marks-last-diameter-leaf-1627/theorem.md) eliminates two of the
six such labels. This packet excludes the other four.
It does not exclude the 272 four-active-mark labels.

## Incidences

Repeat the 1622 hull scan. Enumerate the diameter lists
covering seven vertices and then the compatible mark lists,
minimizing the first dihedrally and the second under the
first's stabilizer. Disjoint diameters cross. Noncrossing
disjoint pairs consisting of a diameter and a mark require
two diameter diagonals, two marks require at least one,
by strict diagonal sums. Select the six labels with four
diameters and three active marks, then delete the two
exact last-leaf labels. In clockwise numbering:

| Mode | Diameter word | Mark word | XYBPFQ |
|---|---|---|---|
| 0 | 04051627 | 0306151728373848 | 832470 |
| 1 | 04051627 | 0315172628373848 | 832470 |
| 2 | 04051638 | 0315172627283748 | 276813 |
| 3 | 04051627 | 0306152628373848 | 832470 |

The scan checks that X,Y are the two inactive vertices.
B,P immediately precede and follow Y; F,Q immediately
precede and follow X. BF and PQ are diameters. XY, XB, XP,
YF and YQ are marked; all other pairs in the six are low,
i.e. below the second length.

## The three outer axes

Use the longest-arm chart of 1622, normalizing the second
length to one. Write D²=1+p for the squared diameter.
As explained there, successive ratios are at most two
and every low length lies in [1/128,1). The six vertices
occur in order B,Y,P,F,X,Q. Relabel by either or both
of the following operations:

* exchange B,P and F,Q, reflecting the plane;
* exchange X,Y and B,F and P,Q, preserving orientation.

All four choices are tried, so the longest of the four
arms x=|YB|, y=|YP|, z=|XF|, w=|XQ| can be called x,
including ties. The original numerical labels are kept
for all subsequent operations, reversing their order tests
after reflection.

With l(a)=sqrt(1−a²/4), X=(0,0), Y=(1,0), the points are

    B=(1−x²/2, x l(x)),     P=(1−y²/2, −y l(y)),
    F=(z²/2, −z l(z)),      Q=(w²/2, w l(w)).

Take x,y,w as the three axes and use

    p=2yw(l(y)l(w)+yw/4),
    t=p/(2x),   h=t x/2+l(x)²,
    z=t sqrt(2/(h+sqrt(h²−t²))).

These solve the two diameter equations as proved in 1622;
the larger quadratic root for z² exceeds one. Use
p≤min(1,2x), z≤min(y,w) and both bases at most one.
The chart supplies these direct low distances, in addition
to coordinate evaluations:

    |BP|=x l(y)+y l(x),     |FQ|=z l(w)+w l(z),
    |BQ|²=1−2xw(l(x)l(w)−xw/4),
    |PF|²=1−2yz(l(y)l(z)−yz/4).

The last two follow by direct expansion, with a minus
inside the parentheses because B,Q are on the same side
of XY, as are P,F.

## A fourth axis for the three missing vertices

Let A_i be the position of vertex i and J a
counterclockwise quarter-turn. Use the following steps.
Each sign is negative for a clockwise triple i,j,v
and positive otherwise in the current orientation.

* **Pivot(v;i,j).** Assume |ij|=|iv|=1 with |jv| low.
  The fourth parameter is a=|jv| in [1/128,1]. Set
  b=A_j−A_i. The chord formula gives

      A_v=A_i+(1−a²/2)b ± a l(a) Jb.

* **Meet(v;i,j).** The two radii are marked or diameter
  lengths. With b=A_j−A_i, q=|b|², squared radii u,w'
  to i,j and c=(u−w')/q use the 1622 formula

      A_v=(A_i+A_j)/2+c b/2 ± sqrt(u/q−((1+c)/2)²) Jb.

  Use the prescribed high q when known. As there, |c|≤512
  by the reverse triangle inequality and minimum length.

* **Parallel(v;i,j,k).** The trapezoid j,k,v,i in
  cyclic order in either direction has diameter diagonals
  and unit legs, with low bases jk and vi. Mirror symmetry
  about the perpendicular bisector of jk follows from
  swapped distances to j,k on one side. Subtracting squared
  leg length from squared diagonal gives the product p of
  the two base lengths. Thus, with b=A_k−A_j, q=|b|²,

      A_v=A_i+b p/q,        q≥p²

  since |iv|≤1 and the boundary base directions oppose.

The exact steps in modes 0–2 are:

| Mode | Pivot | Second | Third |
|---|---|---|---|
| 0 | (6;0,3) | Meet(1;6,7) | Parallel(5;6,0,1) |
| 1 | (1;7,3) | Meet(6;1,2) | Meet(5;0,1) |
| 2 | (0;3,7) | Parallel(4;3,0,8) | Meet(5;0,1) |

The scan verifies the incidences for every step. The
trapezoids are 0156 and 0843 respectively.

### Mode 3

Here first use Meet(6;0,2) on the outer chart itself.
The unit side 06 of trapezoid 0156 is now known. Use
a=|01| in [1/128,1] as the fourth axis and put b=p/a
for |56|. Require b in [1/128,1], so also a≥p. With
e=A₆−A₀, U the unit direction from 0 to 1, the diameter
16 gives e·U=(a−b)/2=c. Hence

    U=c e ± sqrt(1−c²) Je,    A₁=A₀+aU,    A₅=A₆+bU.

Here the sign is positive in the original order since
061 is counterclockwise, negative after reflection. The
scan verifies all distances from 1 and 5 to 2,3,4,7,8
are low. The trapezoid fixes all other distances involving
1 or 5; only these ten low checks together with the two
base lengths are needed.

## Tests and coverage

On the outer points (six, or seven in mode 3) check the
distances and the sidedness of placed points relative to
placed original hull sides. From outer depth four, test
the fourth axis as above. In modes 0–2 check all remaining
distances and all side orientations. In mode 3 only use
the stated low checks on the extension.

Apply the 1622 disjoint and rank tests to squared lows
before and after extension. Eight strictly disjoint
intervals are impossible. In increasing right-endpoint
order propagate zero-based rank lower bounds, with strict
separation costing at least one, raised to k if the larger
lower endpoint exceeds 4^(k−1) times the smaller upper
endpoint. Rank seven is impossible, and at rank at least j
the upper endpoint times 4^(7−j) must reach one. Multiple
intervals for the same true value pose no problem: they
all contain it.

Bisect the fourth axis through depth 15. Every child
recomputes its extension and uses only the unchanged
outer low prefix; entries from previous extension trials
are overwritten. Only failure over the entire fourth
range rejects the outer box. Any undecided interval
returns to outer subdivision, with the full allowed fourth
range tested again in the next box. The outer search uses
closed halves in all three axes through depth 15.

## Replay

Python 3.10+, GCC C++20 with assertions enabled:

    g++ -O3 -std=c++20 turn.cpp -o turn
    python3 -B scan.py --input > words.txt
    (python3 -B scan.py && ./turn < words.txt) | diff -u receipt.txt -

The input appends the count and triples of outer Meet
steps to each incidence row. Arithmetic as in 1622:
outward intervals of step 2^−34, signed 128-bit products
and integer-corrected square roots. The coordinate clip
[−1,1] is valid because X is inactive. The squared low
denominator clip [1/65536,1] is conservative. The mode
lines give open, initial bounds, outer intersection
failure, outer orientation or distance failure, and
rank or fourth-axis failure. The last two counts record
outer boxes calling the extension and fourth-axis nodes.
All four open counts are zero.
