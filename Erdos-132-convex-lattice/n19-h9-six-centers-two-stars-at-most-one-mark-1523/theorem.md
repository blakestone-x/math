# Two stars leave at most one center mark

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 with nine strict hull vertices and six
second-length spoke centers inducing two disjoint three-vertex stars
at diameter, at most **one** center pair has the second length.
This does not exclude zero or one center mark.

By [1520](../n19-h9-six-centers-two-stars-single-two-mark-pattern-1520/theorem.md)
it suffices to rule out its mode 3: centers 0,...,5 numbered
counterclockwise, diameters 02,03,14,15 and center marks 13,25.
The second length is one, the diameter D≤sqrt(2), the minimum m
in [1/128,1/2]. The seven low lengths (below one) have successive
ratios at most two through one. Use the geometry and capacity tests
of [1516](../n19-h9-six-centers-two-stars-at-most-three-marks-1516/theorem.md).

## Census and additional contact

Write V for the other three strict hull vertices, I for the ten
non-hull sites. There are e unit hull pairs (marks), j≤5 occupied
junctions X_i between disks i,i+1 modulo six, and s singles in I
on open arcs. There are s+2j unit pairs from the hull to I (spokes),
so e≥10−j and s≥20−e−2j.

Repeat the 1520 hull enumeration on all V placements with center
0 first, all extra diameters with disjoint diameters crossing, all
marks with the strict diagonal sum constraints, all admissible
j and gap sets. A vertex in V having no center diameter partner
but at least two center marks must be an extra junction at a gap
with exactly those contacts. Take b₀ as the maximum number of
pairwise low extras, checking diameters and marks. Each extra is
low to every occupied junction and single, as it has no spokes.
Reflect i↦1−i if necessary to put marks 04,25 into form 13,25;
this preserves the open hull slot between centers 0 and 1.

As in 1520 we can select k=min(3,j+b₀)≥2 measurements, junctions
from the occupied set and such extras, and s≥2. There are 99,264
assignments with k=3. For the 240 with k=2, the script checks
e+2j≤14 (hence s≥6) and finds a vertex Y of V in the open slot
between 0 and 1 with one of these contact lists to centers,
all others low:
```
                diameter   marks    assignments (first match)
 alternative 0     3        2,4            150
 alternative 1    3,4       2,5             90
```
For k=3 we need no additional contact.

## Splitting the triangle across the unit side 13

Write R for positive quarter-turn and dir(b)=(1−2b²,2b sqrt(1−b²)).
Set P₁=(0,0), P₃=(1,0) and P₄=D dir(c) with c in [0,1/2]:
P₄ is above 13 and 34≤1 gives cos(angle 314)≥D/2.
Point P₂ lies below 13, with abscissa strictly between zero and
one since both 12 and 23 are low. Let r=12, d=23 and write
```
                    P₂=r w=P₃−d n,
```
with unit directions w in the fourth quadrant, n in the first.
Use two overlapping charts to avoid normalizing a short vector,
with D in [1,1.415] and b in [0,.708] for acute angles.

* Chart 3, d≥1/2: take a=r in [1/128,1], w=dir(−b). Compute
  d²=(1−r)²+4r b² clipped to [1/4,1], n=(P₃−P₂)/d.
* Chart 4, d≤1/2: take a=d in [1/128,1/2], n=dir(b). Compute
  r²=(1−d)²+4d b² clipped to [1/4,1] by r+d≥1, w=P₂/r.

Both charts then give
```
 P₀=(P₂+P₃)/2 + sqrt(D²−d²/4) Rn,
 h=r/2+(D²−1)/(2r),     P₅=h w+sqrt(D²−h²) Rw.
```
Indeed P₀ is left of 23 with both distances D; P₅ is left of
12 with distances D,1 to its endpoints. Clip h to [0,D] and P₀
to [−1,1]×[0,1] by 01≤1 and side of 13. Point P₅ lies above
13 and its abscissa is smaller than that of P₄ by equal radii
at 1 and the angular order there.

For a directed baseline A,B put
```
 J(A,B)=(A+B)/2+sqrt(1−u²/4) R(B−A)/u,   u=|B−A|.
```
Use these left unit intersections for measurements with the
equivalent common-pivot formula of 1516 on X₂,X₄. For X₁ in
chart 3 use P₂/2+sqrt(1−r²/4) Rw. For k=2 the order puts Y
left of the baseline between its two marked centers, hence
Y=J(P₂,P₄) or J(P₂,P₅) respectively. Both baselines are at
most one. This is a contact construction, not an extra junction.

## Replay

The 50-bit state in each chart tracks all twenty triple masks,
then all fifteen pair masks for alternative 0 and all fifteen for
alternative 1. A surviving bit passes to every child. Require
mark squares to include one, Y diameter squares to meet the D²
interval, and list as low the nine other nondiameter center
squares, all low Y-to-center squares when k=2, four nonincident
center squares per measurement, and all mutual measurement squares.
No Y-to-measurement constraint is used. Apply the 1516 rank test
to centers, with Y when used, and with each measurement mask:
clip low squares to [1/128²,1]. Initialize by the least of 1/4
and their upper endpoints. Six times take the least of one,
four times the current bound and every listed upper endpoint whose
interval starts above that bound. This bounds each successive
squared rank. The final bound must reach 1/4 and every listed
lower endpoint.

At final primary depth test single-site capacity as in 1520.
Test P_i+(±sqrt(1−y²),y) for all centers i, y in [−1,1], with
low squares to the other five centers, all measured junctions,
and Y when used since Y has no spokes. This uses at most
9+3+15+9=36 low entries. Bisect y to depth 17; discard only if
the surviving rectangles are covered by fewer than six (k=2)
or two (k=3) boxes of diameter strictly below 1/128.

Use dyadic step 2^(−34), signed 128-bit products, positive divisors,
integer-corrected square roots on the nonnegative part, and clip
nondiameter baselines to [1/128,1] or its squared range, normalized
components to [−1,1] or the stated quadrant. Bisect D,a,b,c
together with closed children and outward initial endpoints from
depth zero to 16. Run on LP64 with assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 35,947,202 primary leaves close, excluding the last two-mark pattern.
