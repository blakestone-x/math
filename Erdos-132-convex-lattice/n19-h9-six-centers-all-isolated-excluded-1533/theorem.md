# The six centers cannot all be isolated

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 with nine strict hull vertices and six
second-length spoke centers, **some two centers are at diameter**.
Thus the graph induced by the six centers cannot be empty. Cases
with one to four isolates are not addressed.

## Isolated centers and the gap chains

Write H for the nine strict hull vertices, C for the six centers,
V=H−C and I for the remaining ten sites. Normalize the second
length to one; D is the diameter and m the minimum. Use
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md):
all pairs within I are low (below one); every distance touching I
is at most one. The intersection K of the six closed center unit
disks has positive short arcs in center order. For e unit hull
pairs (marks), j occupied junctions of successive disks and h
unsupported sites of I, the number of unit pairs (spokes) from
H to I is 10−h+j. Each occupied junction has exactly the two
indicated contacts. By 1430, j≤5. Hence e+j≥10+h.

Suppose there are no center diameters. Each center is nevertheless
diameter-active by 1430. By the
[fan bound](../n19-h6-diameter-fan-1198/theorem.md)
only the first and last diameter neighbors of a vertex in angular
order can be centers. Thus each of the three noncenters has
exactly two center diameter partners. Since **all centers belong
to K**, each noncenter's unit disk misses points of K.

In particular every noncenter lies in an open gap chain on H,
between successive centers whose junction is not occupied.
This is the multiple-gap argument of
[1486](../n19-h9-six-centers-p4-edge-four-junctions-two-marks-1486/theorem.md).
Directly, intersect K with the new disk. Every center arc retains
positive length since it contains a spoke contact in I strictly
inside the new disk, even if both ends are gaps. The new disk
cuts off part of K and contributes a positive arc: there are
interior points of K strictly inside it and others outside.
The positive arcs still follow the center order including the
new disk; every occupied junction preserves its adjacency. Thus
the new arc must enter at a gap.

## The hull assignment

Use **full hull labels** 0,...,8 in counterclockwise order.
Up to rotation and reflection the three noncenters have labels
0,i,k with i≤k−i≤9−k, since all permutations of their cyclic
spacings are available. Enumerate the diameter graphs recursively,
requiring disjoint edges to cross, centers active, no intermediate
center in a diameter fan, and no center-center edge. There are
two graph-placement labels. Try all e≥5 with disjoint noncrossing
mark versus diameter forcing both diagonals at diameter, and two
disjoint noncrossing marks requiring one or both diagonals there,
by strict diagonal sum. For each max(0,10−e)≤j≤5 and each gap
set require all three noncenters to lie on gap chains.

All retained rows have V={0,1,2} and
```
               diameters    03 04 15 16 27 28
               marks among  02 05 14 17 26 38.
```
The junction for centers 8 and 3 is vacant. Six rows have
(e,j)=(5,5); this forces h=0 and fifteen spokes, but none of
the induced graphs allowed in
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md)
is empty. The other six rows have e=6, so all six displayed marks
occur. Among them five have j=4, one has j=5. Use any four
occupied junctions, trying all ways to omit one of 34,45,56,67,78.
We require no full support in this test.

## Three linked trapezoids

Here two-digit labels in length formulas denote distances.
Write P_i for hull sites and set
```
      P₀=(0,0),   P₂=(1,0),   P₁=(t,−u),   s=23,   z=08.
```
The distances 01 and 12 are low and 1 is below 02; take t,u in
[0,1]. Points 0 and 8 have swapped distances 1,D to 2,3
and are on the same side of 23. They are reflections in its
perpendicular bisector. Thus with p=D²−1 the vector P₈−P₀
equals (P₃−P₂)p/s² by the reflection formula, giving p=sz.
The baseline direction F=(P₃−P₂)/s has positive ordinate and
abscissa (p−s²)/(2s) by 03=D. Hence
```
    D=sqrt(1+sz),      F=((z−s)/2,sqrt(1−(z−s)²/4)),
    P₃=P₂+sF,          P₈=zF.
```

For (A,B,U,T)=(0,1,4,5) and (1,2,6,7) use the same construction
on each directed baseline AB. The points U,T are on the left of
AB with AU=BT=D and BU=AT=1. Thus, writing R for positive
quarter-turn,
```
 x=AB,  y=UT=p/x,  E=(P_B−P_A)/x,
 M=(P_A+P_B)/2 + sqrt(1−(x−y)²/4) RE,
 P_U=M+(y/2)E,           P_T=M−(y/2)E.
```
Here E has positive abscissa by the projection of 1 onto 02.
The ordinates at 3 through 8 lie in [0,1]: all are above 02,
and each is within one of 0 or 2.

For i=0,...,4 the chart stores the junction between hull vertices
3+i and 4+i in slot 9+i. On baselines 45,67 use the left unit
intersection by center order. On 34,56,78 use the equivalent
common-pivot formula of
[1516](../n19-h9-six-centers-two-stars-at-most-three-marks-1516/theorem.md),
with pivots 0,1,2 respectively. In detail, for endpoints A,B at
distance d with common diameter pivot P, let
```
       l=sqrt(D²−d²/4),   w=p/(l+sqrt(1−d²/4)).
```
The occupied junction must be P+(A+B−2P)w/(2l), since the other
intersection is farther than one from P. Clip w to [1/128,1].

## Replay

As in 1516 the seven low lengths have successive ratios at most
two through one, so m≥1/128, and m≤1/2 by partitioning a unit
square containing I into nine subsquares. Require mark squares
to include one. List the 24 low hull squares and, for the four
selected junctions, all squares to nonincident hull vertices
and the mutual junction squares, necessarily low. The full list
before omitting a junction has at most 24+35+10=69 entries.
Each retained bit i omits junction 9+i, so a failed junction
or failed distance can keep only bits omitting an incident
junction. Comparisons unused by every live bit can be skipped.
Pass the surviving bits to all children.

Use the 1516 rank test on the hull and then for each omission.
Clip low squares to [1/128²,1] and start at the least of 1/4
and their upper endpoints. Six times take the least of one, four
times the current bound and every listed upper endpoint whose
interval begins above the bound. This bounds successive squared
ranks. Require the final bound to reach 1/4 and all listed lower
endpoints.

Use dyadic step 2^(−34), signed 128-bit products, positive
divisors, integer-corrected square roots on the nonnegative part.
Clip low baselines to [1/128,1] or its squared range and normalized
components to [−1,1]. Bisect s,z in [1/128,1] and t,u in [0,1]
together with closed children from depth zero to eight. Run with
assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 234,316 primary leaves close, excluding six isolated centers.
