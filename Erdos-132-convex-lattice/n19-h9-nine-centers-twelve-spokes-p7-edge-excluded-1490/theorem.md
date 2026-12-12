# The seven-vertex diameter path plus one edge is impossible

**Theorem.** Under the hypotheses of
[1485](../n19-h9-nine-centers-twelve-spokes-noncyclic-1485/theorem.md)
the diameter graph cannot consist of a path on seven vertices
and an isolated edge. Together with
[1488](../n19-h9-nine-centers-twelve-spokes-p9-excluded-1488/theorem.md)
this leaves just a path on five vertices and two isolated
edges, or a path on three vertices and three isolated edges.

The setting is an exactly-nine-distance counterexample to
Erdős–Pach #132 on nineteen points with nine strict hull vertices,
all nine centers, and at most twelve spokes. We use no gap
inequality.

## Two variables from four equal chords

Normalize the diameter to one. Write r for the second length.
By 1485 we have twelve spokes and eight marks; the only
seven-path row, read in clockwise hull labels, is
```
   diameter pairs   04 05 15 16 26 27 38
   marks            03 06 14 17 25 28 37 48.
```
Here and throughout, the digits in pairs are **hull** indices.
The path order is
```
               4,0,5,1,6,2,7.
```
Each interior turn angle between the two rays to diameter
partners is in (0,π/3), with the directed turn along the path
equal to π minus that angle. Indeed the path advances four
hull steps counterclockwise. Its four three-step chords are
14,06,25,17, all marked. As in 1488 their squared lengths
3−2 cos a−2 cos b+2 cos(a+b) are symmetric and strictly
decreasing in either successive angle, so the five angles
alternate a,b,a,b,a.

Set h=2 sin(a/2), g=2 sin(b/2). Put H_1 at the origin with
the bisector of its two diameter rays upward. Denote reflection
in the vertical axis by R, counterclockwise quarter-turn by J,
and put
```
      l(t)=sqrt(1−t²/4),       C(v,t)=(1−t²/2)v−t l(t) Jv.
```
C rotates clockwise by 2 asin(t/2). Then
```
 A=(h/2,l(h)),   B=A−C(A,g),   U=B+C(A−B,h),
 H_6=A,          H_2=B,        H_7=U,
 H_5=R(A),       H_0=R(B),     H_4=R(U).
```
Indeed H_5, H_1, H_6 are counterclockwise, so H_6 is on the
right. The next edges are the negatives of the previous edges
rotated clockwise by b and a respectively. Reversal gives
the reflected half, since the angle list is palindromic.
The mark 17 gives r²=|U|².

## The other two vertices and the occupied junctions

For d=U−H_0 the marks 03 and 37 give
```
 Z=(H_0+U)/2 + Jd sqrt(r²/|d|²−1/4),   H_3=Z.
```
This is the **left** circle intersection for H_0 directed to
H_7, by the clockwise order H_0,H_3,H_7. The reflected
intersection is H_8: its marks to H_2,H_4 give the same two
radii, and it lies on the right of H_2 directed to H_4.
Consequently the diameter 38 requires Z_x²=1/4.

Every nonvertex has at most two contacts, and a double contact
is an occupied junction on a pair of consecutive centers, as
in [1452](../n19-h9-six-or-more-marks-nine-centers-at-most-fourteen-spokes-1452/theorem.md).
Twelve contacts to ten nonvertices therefore require at least
two **different** occupied junctions. For the clockwise side
from H_i to H_j with j=i+1 modulo nine put d=H_j−H_i. Its only
possible double contact is
```
            X_i=(H_i+H_j)/2 − Jd sqrt(r²/|d|²−1/4).
```
It must be on the inward side, and the two circle intersections
are distinct since |d|≤r. Its other seven hull distances are
low (below r). Distances between two occupied junctions are
also low. We test all unordered pairs of distinct sides; no
hypothesis about the placement of other nonvertices is needed.

## Exact replay

Four disjoint diameters 04,16,27,38 induce only five diameter
edges (the extra is 26). Thus the sparse-four estimate of
[1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md)
gives 1/r²−1<.21, so r²>3/4. The seven low lengths are at
least r/128>1/256 by the factor-two bound. In particular the
side lengths and |H_0−H_7| used in denominators are between
1/256 and one. Coordinates of sites lie in [−1,1] because
H_1 is the origin.

Use GCC C++20 with assertions enabled:
```sh
g++ -O3 -std=c++20 verify.cpp -o verify
./verify | diff -u receipt.txt -
```

The checker starts with h,g in [1/256,1] and bisects both
coordinates on closed intervals to depth eighteen. Arithmetic
is outward in units of 2^(−34), with signed 128-bit products
and square-root seeds corrected by integer comparisons.
Intersect squared denominators with [1/65536,1] before use.
The 21 hull pairs not listed as diameters or marks must fall
in seven low levels. Starting at depth eight, append seven
distances per candidate junction and the distance between
them, for 36 low distances per side pair. Reject a low squared
interval lying strictly above r² or below 1/65536. To detect
eight distinct levels, sort by interval upper endpoint, keeping
an interval whenever its lower endpoint exceeds the most
recently kept upper endpoint. This exhibits strictly separated
intervals. Failure to find eight is not an exclusion. Reject
a box on the junction test only if every pair fails, including
pairs containing a side already excluded individually.

Columns are open, r bounds, first denominator, completion of
the hull at Z, hull low bounds, hull distinct levels, and no
compatible junction pair. The counts are 0, 239, 0, 12,218,
746, 7,771 and 873. All 21,847 terminal boxes close.
