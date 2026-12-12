# Three isolated centers and a three-vertex path are impossible

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose there are
nine strict hull vertices and six second-length spoke centers.
The diameter graph induced by those six centers cannot consist
of a three-vertex path and three isolates. This does not settle
other induced graphs, the nine-hull case or the nineteen-point
problem.

## The last 18 labels

The first octagon exclusion
[1584](../n19-h9-three-isolates-p3-first-octagon-1584/theorem.md)
leaves 18 labels. Repeat the preceding census with its canonical
order, the least triple of sorted diameter, mark and occupied
junction lists under rotations and reversal. Reflect so that
the numbering is counterclockwise. The full diameter list
determines the selection, renumbered from 0:
```
   full diameters    selected vertices    rows, once each
   03 04 15 16 27       01234567           0 1 2 3 4 5
   03 04 15 16 28       01234568           0 1 2 3 4 5
   03 04 16 17 28       01234678           0 6 2 7 3 8
```
Thus the labels correspond one-to-one to (selection,row) in
this table, not to rows alone. The checker prints each full
triple, the selected list and its row.

All selections have **selected** diameters 03,04,15,16,27
and marks 02,05,14,17,26,37 less one. All other selected hull
pairs are low (length below one, normalizing marks to one).
Original junctions are retained: each has the indicated two
unit contacts and all other distances to measured sites low.
The profiles, with the smaller sets actually used, are
```
 row  #   mode   omitted    occupied      measured     unused vertex
  0   3     0       37      70 45 67      70 45 67           3
  1   2     1       26      70 45 67      70 45              6
  2   3     2       17      70 45 67      70 45 67           —
  3   3     3       14      70 45 67      70 67              4
  4   2     4       05      70 45 67      70 67              5
  5   2     5       02      70 45 67      70 45 67           —
  6   1     0       37      12 23 45      12 45              3
  7   1     2       17      12 23 45      12 23 45           —
  8   1     3       14      12 23 45      12 23              4
```

## Link and orientation conventions

Use the bounds of [1577](../n19-h9-three-isolates-p3-seven-marks-step-four-1577/theorem.md).
For diameter D, p=D²−1 and minimum m,
```
      0<p≤1/3,  1/128≤m<π/10,  m≥p/(sqrt(D²−1/4)+sqrt(3)/2).
```
Write P_i for positions, R for the positive quarter-turn and
L(t) for rotation with cosine 1−2t² and sine 2t sqrt(1−t²).
For a circle step i:AB direct the baseline UV so i follows
V before returning to U in cyclic order. With unit direction
E, length l and prescribed radii q,q′ take the left intersection
```
   U+dE+sqrt(q²−d²) RE,      d=(l²+q²−q′²)/(2l).
```
For equal radii use d=l/2. Junctions use this same left
intersection on their directed center pairs in counterclockwise
order (including 70), by the original arcs as in 1584.

For a link with diameters AB,A′B′ in order A,A′,B,B′ and
unit pairs AB′,A′B, put x=AA′, y=BB′, E the direction along
AA′. By the swapped radii and reflection in the perpendicular
bisector of AA′, as in 1584,
```
   A′−A=xE, B′−B=−yE, xy=p, z=(x−y)/2,
   f=sqrt(p+z²), g=sqrt(1−z²), x=f+z, y=f−z, B−A=fE+gRE.
```
All linked bases are low. The junction on BB′ has signed
height g−sqrt(1−y²/4) above AA′. Thus if AA′ is an original
hull side, x≤2y. Symmetrically a junction on AA′ gives y≤2x
if BB′ is an original hull side. The link base pairs used are
01/45, 12/67 and 23/70. Junctions on the second base can
always use the first, since original 0,1,2,3 are retained.
Junctions on the first arise only in rows 6–8, whose selection
ends in full 7,8; thus selected 67 and 70 are original sides
when required. Only closed half-planes are used.

## Modes 0 to 2

Use the link 04 to 15, with r=01, s=45:
```
  p=rs, P₀=(0,0), P₁=(r,0), h=sqrt(1−(r−s)²/4),
  P₄=((r+s)/2,h), P₅=((r−s)/2,h).
```
Take F=P₂=L(a)(1,0), a in [0,3/4], since 12≤1 implies cosine
at least r/2. Then l=12 satisfies l²=(1−r)²+4ra².
Put U=(P₂−P₁)/l. The code takes a=t in mode 0, a=u in 1,2.

**Mode 0.** Use the link 16 to 27, so k=67=p/l and
```
   T=(P₁+P₂)/2 + sqrt(1−(l−k)²/4) RU,
   P₆=T+(k/2)U,    P₇=T−(k/2)U.
```
Omit 3.

**Modes 1,2.** Use the link 27 to 30, with x=23, y=70 and
z=t. Then P₀−P₂=(f−y)E+gRE=tE+gRE. Hence
```
    E=−tF+gRF,    P₃=P₂+xE,    P₇=P₀+yE.
```
Independent sign check: the diameter 03 forces
1+x²+2x(F·E)=1+xy, so F·E=(y−x)/2=−t. The determinant is
positive by the order 023. Likewise the square of 27 is
1+y²−2y(F·E)=1+xy. Both scripts check the two signs using
(x,y)=(45,23)/61 and its reversal, with g=60/61. These are
local identity tests, not claimed realizations of the profile.
Omit 6 in mode 1. In mode 2 use 6:12.

## Modes 3 to 5

Use w=sqrt(p) and two link parameters z₀,z₁; subscripts denote
the respective link values. Start with
```
           E₀=(g₀,−f₀)/D,      E₁=(g₁,f₁)/D.
```
These are the first-base directions for a backward link ending
at a vertical upward diameter and a forward link starting at
one, respectively, by resolving the link formula.

**Modes 3,4.** Take P₂=(0,0), P₇=(0,D). Build 1,6 backward
by the link 16 to 27, and 3,0 forward by the link 27 to 30.
In mode 3 use 5:01, omitting 4. In mode 4 use 4:01, omitting 5.

**Mode 5.** Take P₁=(0,0), P₅=(0,D). Build 0,4 backward by
the link 04 to 15. At 1 turn from 15 to 16 by L(u) with u
in [0,1/2], counterclockwise by order and with low chord 56
of square 4D²u². Thus P₆=L(u)P₅. Build 2,7 forward by the
link 16 to 27 using the updated direction L(u)E₁. Use 3:07.

## Certificate

Add the measured junctions with the known link directions
where available. Check all pair intervals and necessary strict
hull triple signs as sites are added. In modes 0–2 bound hull
coordinates by [−D,D] with nonnegative ordinates by side 01.
Apply the rank test in stages, allowing repeats. Clip lows to
[m²,1] in squared units using an available minimum lower bound.
Start at the least of 1/10 and the listed upper endpoints. Six
times take the least of one, four times the previous bound
and every upper endpoint whose lower endpoint exceeds that
bound. These bound the successive squared ranks by the length
ratio bound two through one. Require the last to reach 1/4 and
all listed lower endpoints.

Use dyadic step 2^(−34), signed 128-bit products, positive
divisors and integer-corrected square roots on the nonnegative
part. Clip low baselines to [1/128,1] or the applicable squared
range and unit components to [−1,1]. A shorter linked base
may be evaluated as p divided by the longer. Take r,s in
[1/128,1], every link z in [−1/2,1/2], w in [1/128,.578]
by the links and p≤1/3, and rotations as specified. The upper
bounds .578 and 1/10 round down but remain above 1/sqrt(3)
and (π/10)² respectively. Bisect the three parameters (four
in modes 1,2,5) simultaneously with closed children to depth
15. With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 2,273,658 leaves close. With 1584 this exhausts the stated
induced graph.
