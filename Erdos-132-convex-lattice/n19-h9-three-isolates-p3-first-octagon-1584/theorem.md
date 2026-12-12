# A common octagon removes 24 seven-mark labels

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 take nine strict
hull vertices, six second-length spoke centers and induced
center diameter graph a three-vertex path with three isolates.
Among the 42 necessary labels in
[1579](../n19-h9-three-isolates-p3-six-hull-marks-excluded-1579/theorem.md)
only 18 remain, six each with the following canonical
full-hull diameters:
```
          03 04 15 16 27
          03 04 15 16 28
          03 04 16 17 28.
```
No realizability or exclusion of these 18 is asserted.

## Selection

Use the canonical order of [1577](../n19-h9-three-isolates-p3-seven-marks-step-four-1577/theorem.md):
the least triple of sorted diameter, mark and occupied junction
lists under rotations and reversal; reflect to ensure
counterclockwise order. Normalize marks (second length) to one.
For diameter D, p=D²−1 and minimum m, use the 1577 bounds
```
   0<p≤1/3,  1/128≤m<π/10,  m≥p/(sqrt(D²−1/4)+sqrt(3)/2).
```

Repeat the census for seven marks with minimum diameter step
three. In addition to the three lists in the statement there are
two more. Select and renumber from 0 as follows:
```
  diameters         labels   selected vertices
  03 04 15 26 27       6        01234567
  03 04 15 27 28      18        01234578
```
In **selected numbering** there are always diameters
03,04,15,26,27, and marks 02,05,14,16,25,37 less one omission.
All other hull pairs on the selection are low (below one).
The occupied junctions are 45,56 and either 70 or 23. The
last alternative 23 occurs only for selection 01234578.
These are original junctions: two indicated unit contacts
each, all other distances to measured sites low.
```
 mode   omitted mark    measured junctions     unused vertex
  0        37              45 56                      7
  1        25              45 56                      —
  2        16              45    + 70 or 23           6
  3        14                 56 + 70 or 23           4
  4        05              45 56 + 70 or 23           —
  5        02              45 56                      —
```
Each mode covers four labels.

## Link test

Write R for a positive quarter-turn. As in 1577, in cyclic
order A,A′,B,B′ let AB and A′B′ be diameters, AB′ and A′B
unit. Then for x=AA′, y=BB′ and E directed from A to A′,
```
    A′−A=xE,   B′−B=−yE,   xy=p,
    z=(x−y)/2, f=sqrt(p+z²), g=sqrt(1−z²),
    x=f+z, y=f−z,   B−A=fE+gRE.
```
Indeed the B sites are reflections in the perpendicular
bisector of AA′ by the swapped radii. Every linked base here
is low. A junction on a measured directed side is its left
unit intersection by the original center order as in 1577.
In particular the junction on BB′ is
```
       A+(x/2)E + (g−sqrt(1−y²/4)) RE.
```
When AA′ is an **original hull side**, this is in its closed
left half-plane, so |x−y|≤y and x≤2y. Symmetrically a junction
on AA′ gives y≤2x when BB′ is an original hull side.
No strict interior assumption is required.

Use this test on the links with first base 01 or 12 and
junction on 45 or 56 respectively: 01 and 12 are original
sides in both selections. For a link with bases 23 and 70,
junction 70 may use the original side 23, while junction 23
may use side 70 precisely because the selection for that
case ends in full vertex 8.

## Constructions

Write P_i for positions and L(t) for rotation with cosine
1−2t² and sine 2t sqrt(1−t²). For a circle step i:AB order
the baseline so i follows B before returning to A. Take the
left intersection for the prescribed radii q,q′, namely
```
  P_A+dE+sqrt(q²−d²) RE, d=(l²+q²−q′²)/(2l), l=AB, E=(P_B−P_A)/l.
```
Use d=l/2 for equal radii. For junctions keep the center
order as above (in particular 70 runs from 7 to 0).
Use known directions where available.

For modes 0–4 start with a link of base lengths r,s, so p=rs.
With the first base from (0,0) to (r,0) the second runs
from A to B, with
```
   a=(r+s)/2, b=(r−s)/2, h=sqrt(1−b²),
   A=(a,h), B=(b,h).
```

### Modes 0–2

Use first base 01 and second 45. In 0 and 2 obtain P₂ by
turning B clockwise through 60° around 0 by the marks
02,05,25. In 1 take P₂=L(u)(1,0) with u in [0,3/4]:
12≤1 gives cosine at least r/2. In 0 and 1 use 6:12.
Set P₃=L(−t)A for t in [0,1/2] by the two radii D and
the low chord 34. In 1 and 2 use 7:23.

### Modes 3 and 4

Use first base 12 and second 56. Write F=P₂−P₀, a unit vector.

* In 3, P₀ is obtained by turning P₅ about 2 counterclockwise
  through 60° by marks 02,05,25. With H=sqrt(3)/2,
  ```
   P₀=((3r+s)/4−Hh,h/2−Hb),   F=(b/2+Hh,Hb−h/2).
  ```
  Expanding gives the low squares of 01,06 respectively as
  1−rM,1−sM with M=2Hh−a.
* In 4 take F=L(−u)(1,0), P₀=P₂−F. Again u in [0,3/4]
  suffices since 01≤1 gives cosine at least r/2. The expanded
  squares for 01,05,06 are respectively
  ```
   (1−r)²+4ru²,   2−2(bF_x−hF_y),   2+p−2(aF_x−hF_y).
  ```
  Use 4:01.

Now use the link with bases 23 and 70, letting its z=t,
with lengths x,y. Since P₀−P₂=(f−y)E+gRE=tE+gRE, the direction from
2 to 3 is E=−tF+gRF. Thus P₃=P₂+xE and P₇=P₀+yE.

### Mode 5

Use two successive links 04 to 15 and 15 to 26. Take
P₁=(0,0), P₅=(0,D); directions of 01 and 12 are
(g,−f)/D and (g,f)/D with each link's own parameters.
Build 0,4 backward and 2,6 forward by the link formulas.
As in mode 1 use P₃=P₀+L(−t)(P₄−P₀) and 7:23.

## Certificate

Check hull triple orientations and pair distances as vertices
are added. In 0–2 bound hull coordinates in [−D,D] with
nonnegative ordinates by side 01. Apply the rank test in
stages with low squares clipped to [m²,1] using the available
minimum lower bound. Start at the least of 1/10 and the
listed upper endpoints. Six times take the least of one,
four times the previous bound and each upper endpoint whose
lower endpoint exceeds that bound. These bound consecutive
squared ranks by the factor-two length ratios through one,
allowing repetitions. Require the last to reach 1/4 and
all listed lower endpoints.

Use dyadic step 2^(−34), positive divisors, signed 128-bit
products and integer-corrected square roots on the nonnegative
part. Clip low baselines to [1/128,1] or the applicable squared
range and unit components to [−1,1]. The shorter linked base
may be evaluated as p divided by the longer. Use r,s in
[1/128,1], every link z in [−1/2,1/2], and rotations as
specified. In 5 use sqrt(p) in [1/128,.578] by the links and
p≤1/3. The upper endpoints .578 and 1/10 round down but
remain above 1/sqrt(3) and (π/10)² respectively.
Bisect the three parameters (four in 1,4,5) simultaneously
with closed children to depth 14. With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 4,209,187 leaves close.
