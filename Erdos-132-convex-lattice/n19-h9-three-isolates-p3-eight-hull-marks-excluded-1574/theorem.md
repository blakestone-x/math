# Three isolates and a P₃: at most seven second-distance hull pairs

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 take nine strict hull
vertices and six second-length spoke centers, with induced center
diameter graph a path on three vertices plus three isolates.
Then the number of second-distance hull pairs is six or seven.
This removes the 18 eight-mark labels of
[1571](../n19-h9-three-isolates-p3-full-support-1571/theorem.md),
leaving 87 labels (26 six-mark and 61 seven-mark). These are
necessary conditions only.

## Profiles

Suppose there are eight marks (unit hull pairs with the second
length normalized to one). By the preceding result all ten
nonvertices have spokes and exactly two junctions are occupied.
Write D for the diameter, p=D²−1 and m for the minimum. Then
```
       p≤1/3,   m≥1/128,   m≥p/(sqrt(D²−1/4)+sqrt(3)/2).
```
Also m<π/10 by the perimeter bound as in
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md):
each nonvertex is exposed among the ten by a unit spoke disk,
and their diameter is below one.

Repeat the incidence tests and transfers of the preceding
result. Take the least triple of sorted diameter, mark and
junction lists under rotations and reversal of all nine hull
vertices. The first columns are row number and multiplicity.
Read pairs two digits at a time. Reflect if needed so the
displayed order is counterclockwise.
```
id #  diameters       marks              junctions
 0 1  030414152627     0205131625283738   0756
 1 2  030414152728     0205131617252638   0857
 2 1  030414152728     0205131617252638   2357
 3 1  030415162627     0205141725283738   0745
 4 1  0304151627       0205141726283738   0745
 5 1  0304151627       0205141726283738   0767
 6 2  0304151627       0205141726283738   1245
 7 1  0304151628       0205141718262738   0845
 8 1  0304151628       0205141718262738   0868
 9 1  0304161728       0205061415182738   0846
10 1  0304161728       0205061415182738   0878
11 2  04051516262738   0306141725283748   0878
12 2  0405162737       0306151726384748   0112
13 1  0405162738       0306151726283748   0108
```
All unlisted hull pairs are low (length below one).
The two junctions have the indicated two unit contacts each
and every other distance to the hull or one another low.

## Shared chart conventions

Write P_i for positions, R for the positive quarter-turn.
A step i:AB places i at the prescribed distances q,r' from
A,B. Orient the baseline with i after B and before returning
to A in cyclic order, hence use the left intersection. On the
directed baseline U,V of length l this is
```
  U+zE+sqrt(q²−z²) RE,    E=(V−U)/l,    z=(l²+q²−r'²)/(2l).
```
Use z=l/2 for equal radii. For a junction use the left unit
intersection in center order as in
[1568](../n19-h9-three-isolates-p3-no-occupied-low-flank-1568/theorem.md):
the open chain with no intervening center has at most three
noncenters, so use the direction with shorter cyclic step.

For a crossed link on AB, meaning sites with swapped distances
D,1 and 1,D from A,B on the left, let l be AB, E its unit
direction. By reflection in the perpendicular bisector, the new
sites are at mutual distance y=p/l, at
```
        T+(y/2)E,   T−(y/2)E,   respectively,
        T=(P_A+P_B)/2 + sqrt(1−(l−y)²/4) RE.
```
Indeed their projections on the baseline are (l±p/l)/2.

## Rows 0 to 11

Start with P₀=(0,0), P₁=(r,0). Use the opposed pair of 1568
in slots (3,5) in rows 0–2, (4,5) in rows 3–8, and (4,6) in
rows 9–11. With s the low distance between those sites, we have
```
   p=rs,   a=(r+s)/2,   b=(r−s)/2,   h=sqrt(1−b²);
   the sites are A=(a,h) and B=(b,h), respectively.
```
These follow from the crossed link formula. Take every hull
site above or on 01 with coordinates in [−D,D]. Complete the
initialization as follows:

* In rows 0–2 place 4 at distance D from both 0,1. In 9–11
  place 5 at equal distances from 0,1 (one in rows 9,10 and
  D in row 11).
* In 0–3, turn P₅ clockwise by 60° about 0 to obtain P₂
  using the marks 02,05,25.
* In 4–8 take P₂ on the unit circle about 0 at polar angle
  α. Use t=sin(α/2) in [0,3/4] since 12≤1 gives cos α≥r/2.
* In 9–10 turn P₄ clockwise about 0 through α to obtain P₃,
  using t=sin(α/2) in [0,1/2] since 03=04=D and 34≤1.

Use cos α=1−2t² and sin α=2t sqrt(1−t²). For rows 0–3 and
9–10 the remaining steps are
```
 0     6:12   7:23   8:23
 1,2   6:12   7:12   8:23
 3     6:12   7:12   3:07   8:23
 9,10  8:13   2:08   7:12
```

**Rows 4–8.** On 12 with length l, l²=(1−r)²+4rt².
Use the crossed link on 12 for 6,7 in rows 4–6 or 6,8 in
rows 7,8. In the latter two rows also take the left unit
intersection on 12 for 7. Finish by 3:07 and 8:23 in rows
4–6 or 3:08 in rows 7,8.

**Row 11.** The repeated turns give a useful simplification.
Sites 0,2 have swapped distances D,1 and 1,D to 5,6. They
are on the same side by order; 1 is on the perpendicular
bisector of 56. Thus 12=01=r. Likewise 5,7 have swapped
distances D,1 and 1,D to 1,2, and 6 is equidistant to 1,2,
so 67=56=l. Put H₅=sqrt(D²−r²/4), the ordinate of 5.
Then
```
   L=P₆−P₁,    l²=s²/4+(H₅−h)²,
   P₂=P₁+(r²/(2D²))L−(r H₅/D²) RL.
```
Indeed 2 is on the right of 16, at distances r,D from 1,6.
Turn P₆−P₂ counterclockwise about its origin through the
minor angle for chord l at radius D to obtain P₇−P₂. Its
cosine and sine are 1−l²/(2D²), l sqrt(D²−l²/4)/D².
Finish by 3:07 and 8:24.

## Rows 12 and 13

Now take P₁=(0,0), P₆=(0,D). Use the two links of
[1539](../n19-h9-four-isolates-no-step-two-diameter-1539/theorem.md).
Let x₀=01, y₀=56, x₁=12, y₁=67. By the crossed lengths
x_i y_i=p. Set
```
 z_i=(x_i−y_i)/2,     f_i=sqrt(p+z_i²),
 x_i=f_i+z_i,         y_i=f_i−z_i,
 E₀=(sqrt(1−z₀²),−f₀)/D,    E₁=(sqrt(1−z₁²),f₁)/D.
```
These are the unit directions along 01 and 12 by the
projections of 16 onto them, −f₀ and f₁ respectively, and
the positive abscissas by order. Thus
```
 P₀=P₁−x₀E₀,     P₅=P₆+y₀E₀,     P₂=P₁+x₁E₁,     P₇=P₆−y₁E₁.
```
In row 12 finish by 3:07,4:07,8:34. In row 13 use
3:07,8:23,4:08. Use the known link directions whenever
constructing junctions on 01 or 12 in these rows.

## Replay

Check all listed and unlisted distances as sites are added,
including the two junctions. Require the strict orientation
of each hull triple. Clip low squares to [m²,1] using the
lower bound on m, allowing repeat entries. In stages start
at the least of 1/10 and the listed upper endpoints. Six
times take the least of one, four times the current bound
and each upper endpoint whose interval starts above that
bound. These bound successive squared ranks by the factor-two
length ratios through one. Require the last bound to reach
1/4 and all listed lower endpoints.

Use dyadic step 2^(−34), signed 128-bit products, positive
divisors, integer-corrected square roots on the nonnegative
part. The upper bound 1/10 rounds down but remains above
(π/10)². Clip unit components to [−1,1] and low baselines
to [1/128,1] or the applicable squared interval. In rows
0–11 use r,s in [1/128,1], and t where specified. In 12,13
take sqrt(p) in [1/128,.578] by the links and p≤1/3,
and both z_i in [−1/2,1/2]; the shorter linked base may
also be computed as p divided by the longer. The endpoint
.578 rounds down but stays above 1/sqrt(3). Bisect all
used parameters simultaneously to depth 13 with closed
children. With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 2,577,402 leaves close. The C++ output uses row numbers;
the internal array `which` maps repeated constructions to their
common geometry branches.
