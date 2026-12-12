# Exactly three marks on the six centers of a path plus an edge

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose there are nine strict hull vertices
and exactly six second-length spoke centers inducing P₄ plus P₂ at
the diameter. Then **exactly three** pairs of centers have the second
length. No spoke count is prescribed. This is not a closure of the
three-mark case.

## Reduction to measured junctions

Use [1510](../n19-h9-six-centers-p4-edge-at-least-three-marks-1510/theorem.md)
for the lower bound, notation, and incidence tests. Normalize the
second length to one, with diameter D<6/5 and minimum m in [1/128,1/2].
Write H for the nine hull vertices and I for the other ten. Unit H-pairs
are marks, unit H-to-I pairs spokes, I-pairs low (shorter than one).
The six centers C are labeled 0,...,5 counterclockwise with diameters
02,03,14,25. The three other hull vertices are V. Suppose at least
four of 04,13,15,24,35 are marked. Junction X_i between unit disks
at i,i+1 modulo six is occupied if in I. There are j≤2 occupied
junctions by [1507](../n19-h9-six-centers-p4-edge-at-most-two-junctions-1507/theorem.md),
so at least 10−j hull marks by richness.

The script places center 0 first and tries every choice of the three
V positions and all additional diameters with disjoint diameters
crossing and no center intermediate in a diameter fan. For disjoint
noncrossing mark versus diameter require both diagonals at diameter;
for two such marks require at least one diameter diagonal. Try all
e≥8 marks with at least four in C and all choices of j occupied
indices, max(0,10−e)≤j≤2. By the multiple-gap test of 1510, outside
the open gap chains a noncenter has only diameter partners with two
center diameter partners and marked neighbors with at least one.
A noncenter with no diameter partner in C but marked to two or more
centers is exactly a gap junction with only its two incident marks
to the centers.

Take as measurements **all** occupied junctions, plus a largest
subset of such extra junctions with pairwise low distances, checking
both diameter and mark sets. Every nonincident center distance to a
measurement is low. All mutual distances of the measurements are low
since the extra junctions have no spokes. No extra junction is
counted as an actual I-site.

The census gives 37,188 assignments, divided as follows:

* 28,008 with at least three measurements. The local three-junction
  test of [1501](../n19-h9-six-centers-p4-edge-three-junctions-exactly-three-marks-1501/theorem.md)
  applies to any three: only the four selected center marks, the
  center graph, these measured distances and the general rank bounds
  are required. These assignments are excluded.
* 9,042 with two measurements. Take all fifteen index pairs for each
  of the three charts of 1501 below.
* 138 with one measurement. Reflect center i to 2−i, if needed,
  taking gap index i to 1−i. In this order the center marks are
  exactly 04,13,15,35. Use every possible measurement index and
  a further hull vertex Y in one of two positions verified by the
  script:
  1. In 130 assignments Y is between 1 and 2 with center diameter
     partner 5 and center marks to 0,4.
  2. In eight assignments Y is between 0 and 1 with center diameter
     partners 3,4 and center mark to 2.

  These are complete lists of center diameters and marks at Y. In
  the checker the variable `extra` labels these two Y cases and is
  zero for two measurements. It is not the count of gap junctions.

## Center charts

Use the coordinates of 1501 with the same numbering of modes.
Select any four center marks. Up to the above reflection they are
```
   mode 0    04 13 15 24
   mode 1    04 13 15 35
   mode 2    04 13 24 35.
```
Write R for positive quarter-turn, dir(s)=(1−2s²,2s sqrt(1−s²)).
On a directed baseline A,B of length l with u=(B−A)/l put
```
 E_r^±(A,B)=(A+B)/2 ± sqrt(r²−l²/4) Ru,
 F^+(A,B)=A+h u+sqrt(D²−h²) Ru,   h=(D²+l²−1)/(2l).
```
These are the left/right (r,r) and left (D,1) intersections. Put
```
 d=1/2 in mode 1 and D/2 otherwise,
 X=dir(−a),  Z=(D,0),  W=dir(b),   b=d sqrt(1−a²)−a sqrt(1−d²).
```
The ordered rays X,Z,W from the origin span 2 asin(d) by length
XW=2d, so 0≤a,b≤d. Let B(Q)=(Z−Q)(D²−1)/|Z−Q|², the reflection
of the origin across the perpendicular bisector of QZ. Use
|Z−Q|²=(D−1)²+4Ds² for (Q,s)=(X,a) or (W,b).

* Modes 0 and 2: P₄ is the origin, P₀=X, P₁=Z, P₂=W,
  P₃=B(X). Use P₅=B(W) in mode 0 and P₅=F^+(P₂,P₃) in mode 2.
* Mode 1: P₁ is the origin, P₃=X, P₄=Z, P₅=W, P₀=B(X),
  P₂=E_D^−(P₀,P₅).

The reflections exchange unit and diameter distances on the same
side of the baseline, and all intersection signs follow from cyclic
order. Clip the last point P₅ or P₂ to [0,1]×[−1,0] as in 1501.
With one measurement use mode 1 and additionally
```
    case 1:  Y=(P₀+P₄)/2−sqrt(3)R(P₄−P₀)/2,
    case 2:  Y=E_D^+(P₃,P₄).
```
The first triangle is equilateral since 04 is marked and Y is on
the forward chain from 0 to 4. In the second case Y is left of 34.
Require Y's prescribed distances to C and list its other three
center distances as low. No constraint between Y and the junction
is needed.

## Additional contact test

Form junctions by the left unit intersection in center order,
using the equivalent pivot bisector at indices 2,5 as in 1501.
List low squares as in 1501: all center sides, also the other
nondiameter center pairs when their interval ends below one,
plus the four nonincident center pairs per measured junction and
the mutual pair when two are measured. Clip all tested nondiameter
squares to [1/128²,1]. Apply the seven-rank test first without and
then with the junctions. From the least of 1/4 and listed upper
endpoints, six times update by the least of one, four times the
bound and every listed upper endpoint whose interval starts above
the bound. This bounds successive squared ranks by the factor-two
rule through length one. Reject if the final bound falls below
1/4 or below a listed lower endpoint. Carry surviving index masks
to each child box.

Here is the added test. For any center i **not incident to a
measured junction**, there must be some single I-site S on its unit
circle. Indeed, it has a spoke by definition, and since every
occupied junction is measured, the spoke does not end at a junction.
Consequently S is low to all five other centers and to all measured
junctions. For the latter use either the I-pair bound or the absence
of spokes at an extra junction. Test each such center separately
by writing
```
             S=P_i+(±sqrt(1−y²),y),     −1≤y≤1.
```
Append only these five plus one or two low squares for S to the
existing list and rerun the rank test. For each sign, bisect y with
closed children down to depth seventeen. Reject a mask if for any
required center both signs are exhausted. No common placement of
different singles is imposed. At most 3+11+9+7=30 low squares
are needed, including the possible Y entries.

## Replay

Use dyadic step 2^(−34), signed 128-bit products, positive divisors
and integer-corrected square roots on the nonnegative part. Clip b
to [0,d], nondiameter baselines and reflected lengths to [1/128,1]
or their squared range, unit components to [−1,1] and h to [0,D].
Use D in [1,6/5], a in [0,1/2] in mode 1 and [0,3/5] otherwise,
rounding endpoints out. Bisect D,a together from depth zero with
closed children. With two measurements the primary depth cap is 23
and single tests start at 21. With one measurement the corresponding
depths are 18 and 15. A primary leaf surviving at the cap would be open.

With Python 3 and GCC C++20 and assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 4,013,783 primary leaves close, excluding four and five center
marks. The lower bound now gives the theorem.
