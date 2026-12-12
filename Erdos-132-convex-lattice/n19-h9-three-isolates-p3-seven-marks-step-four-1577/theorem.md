# Seven marks force a diameter spanning three hull steps

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 take nine strict
hull vertices, six second-length spoke centers with induced
diameter graph a three-vertex path plus three isolates, and
exactly seven second-length hull pairs. Then the minimum
cyclic step of a diameter among the nine vertices is three.
This removes 19 of the 61 seven-mark labels from
[1571](../n19-h9-three-isolates-p3-full-support-1571/theorem.md),
leaving 42 necessary seven-mark labels. Combined with
[1574](../n19-h9-three-isolates-p3-eight-hull-marks-excluded-1574/theorem.md)
this leaves 68 in the induced graph branch, counting also the 26
six-mark labels. Neither mark count is excluded here.

## Incidence

Normalize the second length to one. Write D for the diameter,
p=D²−1 and m for the minimum. By 1571 we have
```
   0<p≤1/3,    m≥1/128,   m≥p/(sqrt(D²−1/4)+sqrt(3)/2).
```
All ten nonvertices have a unit spoke, hence are strictly convex
as a set (a supporting spoke disk exposes each site). Their
diameter is below one, so m<π/10 by the perimeter bound as in
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md).

Repeat the 1571 census on seven marks and test just the labels
with every diameter of cyclic step four. Take the least triple
of sorted diameter, mark and occupied junction lists under
rotations and reversal. Reflect if necessary so the order is
counterclockwise. Read pairs two digits at a time. The first
columns are row and multiplicity.
```
id # diameters   marks          junctions
0  2 040515262738 03141625283748 081278
1  4 040515262738 03141625283748 085678
2  1 040515262738 03141625283748 122334
3  2 040515262738 03141625283748 233456
4  2 0405162738   03061517262837 011234
5  2 0405162738   03061517262837 012334
6  1 0405162738   03151726283748 010812
7  1 0405162738   03151726283748 010878
8  2 0405162738   03151726283748 085667
9  2 0405162738   03151726283748 085678
```
Every other hull pair is low (below one). Each occupied junction
has the indicated two unit contacts; other distances to hull
sites and to other junctions are low.

## Link convention

Write R for the positive quarter-turn and P_i for positions.
Consider directed diameters AB and A′B′ in cyclic order
A,A′,B,B′, with AB′ and A′B unit. For E the unit direction
from A to A′ and x=AA′, y=BB′ we have
```
    P_A′−P_A=xE,     P_B′−P_B=−yE,       xy=p.
```
The B sites are reflections in the perpendicular bisector of
AA′ by their swapped distances and common side; their
projections on E from A are (x±p/x)/2. Thus with
```
  z=(x−y)/2, f=sqrt(p+z²), c=sqrt(1−z²)/D, d=f/D,
  x=f+z, y=f−z,
```
the unit directions of AB and A′B′ are dE+cRE and −dE+cRE,
respectively. All x,y used below are low.

### Rows 0–3 (internal mode 12)

Use link 0 from 15 to 26 and link 1 from 27 to 38. Put
P₂=(0,0), P₆=(0,D) and E₀=(c₀,−d₀). Turn P₆ about 2
counterclockwise by α to get P₇, using hull order and the
minor angle for the low chord 67. Thus u=sin(α/2) lies in
[0,1/2]. Use the same turn on (c₁,d₁) to get E₁, with
cos α=1−2u², sin α=2u sqrt(1−u²).
Build 1,5 backward by the first link and 3,8 forward by the
second. Place 4 at unit distances to 1,8, then 0 at distance
D from both 4,5. Check the remaining mark 03. Use all three
junctions.

### Rows 4–5 and 6–9 (internal modes 13 and 14)

Use successive links 0,1,2 through these four diameters:
```
   rows 4–5   05 16 27 38
   rows 6–9   16 27 38 40
```
Place the second diameter from (0,0) to (0,D), with
E₀=(c₀,−d₀), E₁=(c₁,d₁). The third diameter then has
direction RK, K=(1−2d₁²,2c₁d₁), so E₂=c₂K+d₂RK.
Build by the link steps, backward then forward.

In 4–5 omit 4 and junction 34 from the ranks. Check 03 and
use the other two junctions. Take F=P₅−P₀, U=P₈−P₀.
The direction to 4 from 0 is clockwise by θ from F, with
sin θ≥3/512 since m≤45<1 and both radii are D. Here
F·U>0 since 58<1, and det(F,U)>0 by order. Hence
```
  1 > |P₄−P₈|² ≥ |F−U|²+(3/256)det(F,U)
```
by expanding as in
[1539](../n19-h9-four-isolates-no-step-two-diameter-1539/theorem.md).

In 6–9 place 5 at distances D,1 from 0,1. Only junction 80
is needed, so row 6 covers all four rows.

## Certificate

When placing a hull vertex at distances q,r to U,V, order
the baseline so the vertex is after V and before returning
to U in hull order. On length l and unit direction E take
the left intersection
```
     U+aE+sqrt(q²−a²)RE,     a=(l²+q²−r²)/(2l).
```
For equal radii use a=l/2. Use the left unit intersection for
any measured junction on a directed hull side, by the exposed
center arcs in 1571 and its dependencies. On linked bases use
the known directions E_i or −E_i.

As each site is added test the necessary distance intervals,
also requiring strict orientation of each hull triple. Clip
low squares to [m²,1] using the lower bound on m. In stages
start at the least of 1/10 and all listed upper endpoints.
Six times update to the least of one, four times the previous
bound and every upper endpoint whose lower endpoint exceeds
that bound. These bound successive squared ranks by the
factor-two length ratios through one, allowing repeats.
Require the final bound to reach 1/4 and all the listed lower
endpoints.

Use dyadic step 2^(−34), signed 128-bit products, positive
divisors and integer-corrected square roots on the nonnegative
part. Clip computed unit components to [−1,1] and low
baselines to [1/128,1] or their squared range. Either shorter
linked base may be evaluated as p divided by the longer. Take
sqrt(p) in [1/128,.578] by the links and p≤1/3, all z_i
in [−1/2,1/2], and u where applicable as above. The upper
bounds .578 and 1/10 round down but remain above 1/sqrt(3)
and (π/10)² respectively. Bisect all four parameters with
closed children to depth 14. With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
The output uses row numbers; all 6,630,997 leaves close.
