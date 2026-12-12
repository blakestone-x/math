# A last diameter leaf in the three-active-mark branch

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, assume nine strict
hull vertices, exactly seven diameter endpoints, four diameter
pairs, eight second-length hull pairs and exactly three of
those eight joining diameter endpoints. Of the six necessary
nonagon labels under these hypotheses, the following two
are impossible:

| Mode | Diameter pairs | Second-length pairs |
|---|---|---|
| 0 | 04 05 16 38 | 03 06 15 17 26 27 28 37 |
| 1 | 04 05 16 27 | 03 06 17 26 28 37 38 48 |

The receipt gives the other four labels explicitly. This is
not a test of the four-active-mark sector.

## Ledger and construction

Use the incidence convention of
[1618](../n19-h9-seven-active-eight-marks-at-most-four-active-marks-1618/theorem.md).
Active vertices are diameter endpoints, and second-length
pairs are marks. Generate the diameter and mark lists in
cyclic order under strict quadrilateral diagonal-sum tests.
Disjoint diameters cross. A disjoint noncrossing diameter
and mark require both crossing diagonals to be diameters;
two disjoint noncrossing marks require at least one. Keep
the least diameter word dihedrally and the least mark word
under its stabilizer. The scan selects exactly the six
labels under the theorem's hypotheses.

Use the local longest-arm chart of [the reciprocal
reduction](../n19-h9-seven-active-eight-marks-three-active-marks-four-diameters-1622/theorem.md) for two successive
placements only. The scan rechecks every incidence. For
the two modes the exact ledger is

| Mode | XYBPFQ | First vij | Second vij | K,O,H |
|---|---|---|---|---|
| 0 | 276813 | 036 | 501 | 4,0,5 |
| 1 | 832470 | 602 | 167 | 5,0,4 |

Normalize the second length to one. Write D²=1+p for
the squared diameter. The two inactive vertices X,Y
satisfy |XY|=1. The six vertices in clockwise order
B,Y,P,F,X,Q have BF,PQ diameters and XB,XP,YF,YQ
marked. Both bases BP,FQ and the arms YB,YP,XF,XQ
are low (below one).

For clarity, use x,y,z,w for these four arm lengths
in order. Place the largest first by trying all four
combinations of interchanging B,P and F,Q together
(reflection) and interchanging X,Y and B,F and P,Q
together (half-turn). Use X=(0,0), Y=(1,0) in the
renamed orientation. With l(a)=sqrt(1−a²/4),

    B=(1−x²/2, x l(x)),     P=(1−y²/2, −y l(y)),
    F=(z²/2, −z l(z)),      Q=(w²/2, w l(w)).

Use x,y,w in [1/128,1] independently, the range from
the rich factor-two bound. Put

    p=2yw(l(y)l(w)+yw/4),
    t=p/(2x), h=t x/2+l(x)²,
    z=t sqrt(2/(h+sqrt(h²−t²))).

These are the two diameter equations. As in the cited
chart, the larger quadratic root for z² exceeds one,
z is the smallest arm, p≤min(1,2x), and the lengths
x l(y)+y l(x), z l(w)+w l(z) of BP,FQ are below one.

For each vij, place vertex v at the intersection of
circles centered at i,j with the prescribed high radii
1 or D. Use the chart's signed midpoint formula, reversing
the orientation test after a reflection. The scan verifies
the two placements are valid in order. Check all distances
among the eight sites and, for each original directed hull
side with both ends placed, the orientations of the other
placed vertices relative to that side.

## The last diameter leaf

K is the remaining vertex. Both KO and HO are diameters
and all pairs from K other than KO are low, as checked by
the scan. Let e=A_H−A_O, J the counterclockwise quarter
turn and u=|KH|/D. Then 0<u<1 and

    A_K=A_O+(1−u²/2)e ± u l(u) Je.

Indeed e and A_K−A_O have the same length D and their
difference has length uD. Choose minus for clockwise OHK,
plus otherwise, including the reflection correction. In
particular the reference ray OH is a **diameter**, not
just a second-length pair.

Apply the longest-arm chart's disjoint and rank tests
on squared low distances among the eight sites, including
direct intervals for the four arms and two bases. Starting
at outer depth eight, bisect the independent leaf variable
u in [0,1], checking each of the seven remaining low
distances and testing the entire low list together.
Child calls overwrite the seven leaf intervals and retain
only the original eight-site prefix. Any undecided leaf
interval at its depth limit leaves the outer box undecided;
the outer box then subdivides with the full leaf range
restored. Thus rejection by this test requires the whole
leaf range to fail. No orientation test involving K other
than the choice of sign is needed.

## Replay

Use Python 3.10+, GCC C++20 with assertions enabled:

    g++ -O3 -std=c++20 leaf.cpp -o leaf
    python3 -B scan.py --input > words.txt
    (python3 -B scan.py && ./leaf < words.txt) | diff -u receipt.txt -

The arithmetic and rank tests are as in the longest-arm
chart: outward intervals of step 2^−34, signed 128-bit
products and integer-corrected roots. Coordinates are
bounded by one in absolute value because X is inactive.
The low squared denominator clip [1/65536,1] is conservative.
Use closed halves through depth 20 on the three outer
axes and 21 on the leaf axis. The last two receipt rows
give open, initial bounds, intersection failure, orientation
or distance failure and rank or leaf rejection. Both
open counts vanish.
