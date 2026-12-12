# Three junctions on the path-plus-edge graph force exactly three center marks

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, take nine strict hull vertices and six
second-length spoke centers inducing P₄ plus P₂ at the diameter.
If exactly three junctions of the six disks are occupied, then
**exactly three** pairs among the centers have the second length.
This is a necessary condition, not an exclusion of three junctions.

Use [1500](../n19-h9-six-centers-p4-edge-three-junctions-three-marks-1500/theorem.md)
for the lower bound and the circle notation. For the upper bound only
the six centers and three measured junctions are needed. Normalize
the second length to one, and use diameter D<6/5, minimum m in
[1/128,1/2] and the seven low ranks from
[1494](../n19-h9-six-centers-p4-edge-at-most-three-junctions-1494/theorem.md).
Number the centers P₀ through P₅ counterclockwise with diameters
02,03,14,25. A unit center pair is a center mark.

## Three two-parameter charts

If at least four of the possible marks 04,13,15,24,35 occur,
select four. Reflection i↦2−i exchanges 04 with 24 and 13 with
15, so it suffices to check these selections, always allowing
the unselected pair also to be marked:
```
      mode 0    04 13 15 24
      mode 1    04 13 15 35
      mode 2    04 13 24 35.
```

Write dir(s)=(1−2s²,2s sqrt(1−s²)). Set Z=(D,0), X=dir(−a),
Y=dir(b), using
```
      d=1/2 in mode 1,   d=D/2 otherwise,
      0≤a≤d,      b=d sqrt(1−a²)−a sqrt(1−d²).
```
Indeed the rays from the origin through X,Z,Y occur in that
order within a strict hull angle. The two outer radii are one
and XY=2d, so the total angle is 2 asin(d). The half-angle
sines on either side of Z are a,b, proving the formula.

For Q=X or Y let B(Q) be the reflection of the origin in
the perpendicular bisector of QZ:
```
       f=|Z−Q|²=(D−1)²+4Ds²,    s=a or b,
       B(Q)=(Z−Q)(D²−1)/f.
```
This point has distance D to Q and one to Z. In each application
both the sought point and the origin are on the same side of
the line QZ by cyclic order, which fixes the reflection rather
than the other circle intersection.

* **Modes 0 and 2:** take P₄ at the origin, P₁=Z, P₀=X,
  P₂=Y, so 02=D. Both give P₃=B(X) from 03=D,13=1.
  In mode 0 take P₅=B(Y) from 25=D,15=1. In mode 2 take
  P₅=F^+(P₂,P₃), at distances D,1 to P₂,P₃ respectively
  and left of the directed line 23.
* **Mode 1:** take P₁ at the origin, P₄=Z, P₃=X, P₅=Y,
  so 35=1. Then P₀=B(X) from 03=D,04=1. Finally
  P₂=E_D^−(P₀,P₅), at distance D from both P₀ and P₅ and
  right of the directed line 05.

For a directed baseline A,B of length l and unit direction u,
write R for a positive quarter-turn. The actual formulas are
```
      E_D^−(A,B)=(A+B)/2−sqrt(D²−l²/4)R(u),
      F^+(A,B)=A+h u+sqrt(D²−h²)R(u),   h=(D²+l²−1)/(2l).
```
In each mode the last point constructed has nonpositive ordinate
by order about the origin, nonnegative abscissa by the diameter
from the origin to Z and norm at most one.

## Joint check of all twenty triples

Every junction X_i is the left unit-circle intersection for
centers i,i+1 modulo six by disk order (the letter X without
subscript above denotes a center). At X₂,X₅ use the equivalent
pivot bisector formulas of 1494. The initial masks are all twenty
three-element subsets of the six indices. For each parameter
box, form the six candidate junctions, invalidating an index if
its construction or one of its nonincident center tests fails.
A triple is considered only when all its indices remain valid.

Clip each tested squared distance to [1/128²,1]. List as low
all six center sides, and the other nondiameter center pairs
only when the interval ends below one. For each valid triple
add its twelve nonincident center squares and three mutual
squares, all necessarily low. A failed mutual test discards
only that mask. Test the seven-rank condition first on centers
alone and then on each extended list: from the least of 1/4
and the listed upper endpoints, update six times by taking the
least of one, four times the current bound and all listed upper
endpoints of intervals beginning strictly above the bound.
These bound successive squared ranks by the factor-two rule.
The last bound must be at least 1/4 and at least every listed
lower endpoint. Pass only surviving masks to the children:
any realization's own mask survives every box containing it.

Use dyadic intervals of step 2^(−34), signed 128-bit products,
positive divisors and integer-corrected square roots on the
nonnegative part. Clip b to [0,d], squared baselines to
[1/128²,1], normalized components to [−1,1], reflected lengths
(D²−1)/sqrt(f) to [1/128,1] and h to [0,D]. Take D in [1,6/5],
a in [0,1/2] for mode 1 and [0,3/5] otherwise, rounding right
endpoints up. Bisect both parameters together through depth 22
from depth zero with closed children. A box with any surviving
mask at that depth would be open.

Run with GCC C++20 and assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify | diff -u replay.txt -
```
All 780,477 leaves close. Thus four or more center marks are
impossible in this three-junction case.
