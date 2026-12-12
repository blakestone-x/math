# Three isolates and a P₃: an occupied low flank forces the maximum slack

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, take nine strict
hull vertices and six second-length spoke centers, with
induced center diameter graph a three-vertex path plus three
isolates. Normalize the second length to one. If some hull
vertex has two center diameter partners at mutual distance
below one whose junction is occupied, then necessarily
```
             e=8,        j=5,        b=e+j−10=3.
```
Here e counts unit hull pairs (marks) and j occupied junctions.
In particular only 20 witnessed labels remain. This eliminates
44 of the 433 labels of
[1565](../n19-h9-three-isolates-p3-strict-flank-scale-1565/theorem.md);
the 369 unwitnessed labels are unchanged.

## Saturating the loss test

Retain the notation and count in
[1563](../n19-h9-three-isolates-p3-narrow-chain-1563/theorem.md).
Write H for the strict hull, A the diameter-active vertices,
Z=H−A, C the centers, F their three isolates, I the ten
nonvertices, Y the sites in I with spokes, J=Y∪Z. A spoke
is a unit H-to-I pair. Call a minimum from A−F to I∪Z a
mixed pair. Write M₀ for the hull sides with identical singleton
diameter neighborhoods, W for those in M₀ that are occupied
center pairs, k=|M₀|+|Z|.

Let D be the diameter, m the minimum. A witness implies
D²−1>m²+sqrt(3)m and m<.18, with D²≤4/3. By
[1561](../n19-h9-three-isolates-p3-no-witnessed-one-slack-1561/theorem.md),
b≥2. The checker repeats the graph, mark and junction tests
from 1559 as in 1563; among the witnessed labels with b>2 it
finds only the 20 labels at the parameters stated above.
Suppose b=2. By 1565 and 1563,
```
      w(m)<m,       w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4).
```
Use the first loss test of 1563. The checker verifies on all
44 remaining labels that
```
                     |W|+1+u=k,
```
where u is the forced loss for a missing minimum between F and
Z in that test. The W sides cannot be minima, since then their
junctions would be too close to their common partners. There
must be at least one loss within J or on mixed pairs, and if
J is a minimum cycle there must be at least **three** missing
mixed pairs by the center argument of 1563. Since the combined
losses cannot exceed k, exactly one J-side is lost, every
vertex of A−F has a mixed pair, and every M₀ side outside W
has length m.

In particular suppose a vertex of A−F has two center diameter
partners forming an occupied flank of length x. The two unit
disks of the partners contain I∪Z; the distance from the vertex
to that intersection is w(x), attained at the occupied junction.
Since the vertex has a mixed pair, w(x)=m. Thus by strict
increase all such flanks have the **same** length x>m. Write
```
       d=sqrt(1−x²/4),     p=D²−1=m²+2md.
```

## Six-site selections

Try six hull vertices in counterclockwise order after possible
reflection, with the first two in A−F. The exact diameter list
on them must match 02,03,14,15 for the selection to count.
In all four modes junction 23 is occupied. The other required
data are:
```
  mode      exact marks      further occupied    45 in M₀ unoccupied   hits
   0          04 13             34,45                     –           18
   1          01 25             45,05                     –            7
   2          04 13               –                      yes          11
   3          01 25               –                      yes           8
```
Count a label at its least matching mode. Hence 23 has length
x, while 45 has length x for modes 0,1 and m for modes 2,3.
No assumption that a selected vertex has no additional diameter
partners off the six sites is needed.

## Coordinates

Write P_i for the points, R for positive quarter-turn. By cyclic
order turn P₂−P₀ through the positive minor angle for chord x
at radius D to get P₃−P₀. Similarly turn P₄−P₁ through the
angle for chord 45 to get P₅−P₁. Use the cosine and sine
```
        c=1−x²/(2D²),      s=x(d+m)/D²
```
since sqrt(D²−x²/4)=d+m. For chord m use
1−m²/(2D²) and m sqrt(D²−m²/4)/D². A positive turn acts
as V↦cV+sRV.

In modes 0,2 take
```
    P₀=(0,0),    P₁=(r,0),    a=(r²−p)/(2r),    h=sqrt(1−a²),
    P₃=(r−a,h),  P₄=(a,h).
```
These follow from the swapped lengths; the turns recover 2
and 5. In mode 0 use slot 8 for the unit junction on directed
34, of length p/r:
```
                 P₈=(r/2,h−sqrt(1−(p/r)²/4)).
```

In modes 1,3 let y=05, l=12, z=(y−l)/2. Use
```
    f=sqrt(p+z²),   g=sqrt(1−z²),    y=f+z,    l=f−z,
    P₀=(0,0),       P₁=(g,z),        P₂=(g,f),   P₅=(0,y).
```
Indeed 1,2 are reflections across the perpendicular bisector of
05 by swapped lengths and hull order, with common positive
abscissa. Subtracting squared distances gives yl=p and thus
the displayed formulas. The turns recover 3 and 4. In mode 1
use slot 8 for the unit junction on directed 50:
```
                    P₈=(sqrt(1−y²/4),y/2).
```
Both slot-8 choices take the left intersection by the positive
short center arcs in cyclic order as in
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md).
The directions 34 and 50 follow because the other selected
center contacts are on the complementary chains.

Use slot 6 for junction 23, and in modes 0,1 also slot 7 for
junction 45. For pivot P with partner midpoint B take
```
                       P+(B−P)m/(d+m),
```
the nearer intersection since |B−P|=d+m.

## Replay

Test all low squares (length below one) on the measured sites,
including each junction to every nonincident hull vertex and
all pairs of junctions. Use m²,x² once for the known pairs of
those lengths. As in 1565, clip low squares to the lower
endpoint of m² and to one. Start at the least upper endpoint.
Six times take the least of one, four times the current bound
and every upper endpoint whose interval starts above that
bound. This bounds successive squared ranks by the factor-two
length ratios through one. The final bound must reach 1/4
and every listed lower endpoint.

Use dyadic step 2^(−34), signed 128-bit products and integer-
corrected square roots on the nonnegative part. Require
3p≤1. By the ratios m≥1/128. Use m in [1/128,1/5], x in
[1/128,1], and r in [1/128,1] or z in [−1/2,1/2] according
to mode. The upper endpoint 1/5 rounds down but stays above
.18. Require x≥m, r≥m when used, and y,l in [m,1] when
used; either shorter base can be evaluated by dividing p by
the longer. Bisect the three parameters simultaneously through
depth 14 with closed children. With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 218,201 leaves close. This leaves b=3 only under the
occupied low flank hypothesis.
