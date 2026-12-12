# Two stars with two center marks: only one normalized pair

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose nine strict hull vertices and six
second-length spoke centers inducing two disjoint three-vertex stars
at the diameter. By [1517](../n19-h9-six-centers-two-stars-at-most-two-marks-1517/theorem.md)
at most two center pairs have the second length. If exactly two do,
they must be **13,25**, up to reflection in the numbering below.
This is necessary only. Zero or one center mark is not addressed.

Use the geometry and tests of
[1516](../n19-h9-six-centers-two-stars-at-most-three-marks-1516/theorem.md).
The second length is one, the diameter D≤sqrt(2), the minimum
1/128≤m≤1/2, and there are seven low lengths (below one) with
successive ratios at most two through one. Number the centers
counterclockwise 0,...,5 with induced diameters 02,03,14,15.
Write V for the three other hull vertices; I for the ten non-hull
sites. The e unit hull pairs are marks, the unit hull-to-I pairs
spokes. There are j≤5 occupied junctions X_i of unit disks i,i+1
modulo six, and s singles on open arcs. Then
```
                    e≥10−j,   s≥20−e−2j.
```

## Measurement census

Repeat the 1516 search with exactly two center marks. Put center 0
first, choose all V positions and enumerate additional diameters
incident to V with disjoint diameters crossing. Disjoint noncrossing
mark versus diameter requires both diagonals at diameter; two
noncrossing disjoint marks need at least one. Try every e≥5 and
every max(0,10−e)≤j≤5 with all gap choices. A noncenter with no
diameter partner among centers and marked to two or more of them
must be precisely an extra junction at a gap, with exactly the two
indicated contacts. Take b to be the largest number of extras
pairwise low by the diameter and mark lists. They are low to all
occupied junctions and singles since they have no spokes.

Reflect i↦1−i modulo six, reversing orientation, when 04 but not
13 is marked. The census verifies j+b≥2, e+2j≤18 and just these
modes:
```
             0       01 13
             1       01 25
             2       04 13
             3       13 25   (left open)
```
Measure k=min(3,j+b) junctions from the occupied set and such a
choice of extras; we test all k-subsets of indices. We always
require s≥2. Among modes 0–2, all k=2 cases have e+2j≤14, so s≥6.
These cases also have a noncenter Y in the open hull chain from 0
to 1 with the following contacts to centers, all others low:
```
                 diameter    marks   assignments
 mode 1              3        2,4          15
 mode 2             3,4       2,5          49
```
Neither mode requires reflection for the Y test.

## Four-parameter charts

Write P_i for a center and dir(a)=(1−2a²,2a sqrt(1−a²)).
Use the left unit intersection
```
 J(A,B)=(A+B)/2 + sqrt(1−d²/4) R(B−A)/d,    d=|B−A|,
```
with R positive quarter-turn, for measurements on directed
consecutive center pairs. Use the equivalent pivot formula of
1516 for X₂,X₄. Below are the other simplifications.

**Mode 0.** Take D in [1,1.415] and a,b,c in [0,1/2]. Set
```
 P₀=(0,0),  P₁=(1,0),  P₂=D dir(a),
 P₃=(D²/2,D sqrt(1−D²/4)),
 P₄=P₁+D(−dir(b)_x,dir(b)_y),  P₅=P₁+D(−dir(c)_x,dir(c)_y).
```
Here 13 is marked. Each leaf at diameter from one hub is within
one of the other, so all half-angle sines use angles at most
60°. Clip P₄,P₅ to [−1,1]×[0,1]. Use X₀=(1/2,sqrt(3)/2).

**Mode 1.** Set x=12, y=05 (lengths). Points P₀,P₅ are on the
same side of 12 with swapped distances 1,D to its endpoints.
Reflection in its perpendicular bisector and cyclic order give
```
 P₁=(−x/2,0), P₂=(x/2,0), P₅=(y/2,t), P₀=(−y/2,t),
 t=sqrt(1−(x−y)²/4),    D=sqrt(1+xy).
 P₃=P₀+D dir(−b),       P₄=P₁+D dir(c).
```
Take x,y in [1/128,1], b,c in [0,.708]. Indeed P₃,P₄ are
between the horizontal lines by center order, and their displayed
directions have positive horizontal component by 35,24≤1<D.
Use X₁=(0,sqrt(1−x²/4)) and X₅=(0,t−sqrt(1−y²/4)).
For k=2 use Y=J(P₂,P₄), left of 24 by the hull order. This is
just a unit intersection, not a measured junction. Check that
its squared distance to 3 intersects the D² interval.

**Mode 2.** Take q=01,r=34 in [1/128,1] and b,c in [0,.708].
The swapped distances of P₀,P₁ to 3,4 give, as in 1517,
```
 P₀=(−q/2,0), P₁=(q/2,0), P₃=(r/2,t), P₄=(−r/2,t),
 t=sqrt(1−(q−r)²/4),   D=sqrt(1+qr),
 P₂=P₀+D dir(b),       P₅=P₁+D(−dir(c)_x,dir(c)_y).
```
Angles 102 and 015 are acute and the ordinates of P₂,P₅ are
in [0,1] by 12,05≤1. Use X₀=(0,sqrt(1−q²/4)) and
X₃=(0,t−sqrt(1−r²/4)). For k=2 the two diameter contacts force
Y=(0,t−sqrt(D²−r²/4)) below 01; clip its ordinate to [−1,0].

In modes 0 and 2 the equal-radius rays above 01 at the hubs
give strictly decreasing abscissas within 2,3 and within 4,5;
in particular c≤b in mode 0.

## Replay

Require mark squares to contain one. List as low the nine remaining
nondiameter center squares; for k=2 also list the low Y-to-center
squares. Add four nonincident center squares per measurement and
all mutual measurement squares. There is no Y-to-measurement
test. Before and after adding measurements apply the 1516 rank
test: clip low squares to [1/128²,1], initialize the minimum-square
bound by the least of 1/4 and the listed upper endpoints. Six times
take the least of one, four times the current bound and each listed
upper endpoint whose interval starts above the bound. This bounds
each next squared rank. The final bound must reach 1/4 and every
listed lower endpoint. Pass surviving masks to all children.

At final primary depth use the single-site capacity test of 1516
with limits six for k=2 and two for k=3. Test both signs of
P_i+(±sqrt(1−y²),y) on all centers i, y in [−1,1], appending
low squares to the other five centers, to all measurements and,
when k=2, to Y (no spokes). This uses at most 9+3+15+9=36 low
entries. Bisect y to depth 17; discard only if the surviving
rectangles are covered by fewer than the limit of boxes each of
diameter strictly below 1/128.

Use dyadic step 2^(−34), signed 128-bit products, positive divisors
and integer-corrected square roots on the nonnegative part. Clip
nondiameter baselines to [1/128,1] or the squared range and unit
components to [−1,1]. Bisect all four primary parameters together
with closed children and outward initial endpoints from depth zero
to 12, except to 17 in mode 2 with k=2. Run with assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 9,949,370 primary leaves close, excluding modes 0–2.
