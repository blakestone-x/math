# Two stars on six centers leave at most two center marks

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 with nine strict hull vertices and six
second-length spoke centers inducing two disjoint three-vertex stars
at the diameter, at most **two** pairs of centers have the second
length. This does not exclude the induced graph.

Use [1516](../n19-h9-six-centers-two-stars-at-most-three-marks-1516/theorem.md)
for the upper bound of three and its notation. We rule out exactly
three. Normalize the second length to one, with diameter D≤sqrt(2),
p=D²−1, minimum m≥1/128 and seven low lengths (below one) with
successive ratios at most two through one. Number the six centers
C in counterclockwise order with diameters 02,03,14,15. The other
three hull vertices are V. Write I for the ten non-hull sites. A
spoke is a unit pair from a center to I; the unit hull pairs are
marks. Let e count marks, j the occupied junctions X_i of disks
i,i+1 modulo six, and s the singles, I-sites on an open arc.

## Census

Use the same hull search as 1516. Place center 0 first, choose all
V positions and enumerate additional diameters incident to V with
disjoint diameters crossing. For disjoint noncrossing mark versus
diameter require both diagonals at diameter; for two noncrossing
disjoint marks require at least one. Try all e≥5 with exactly three
center marks, all max(0,10−e)≤j≤5, and every gap set. A noncenter
without diameter partner in C marked to two or more centers must
be an extra junction at a gap with exactly those two contacts.

There are 265,982 assignments. In all, the center marks are among
01,04,13,25 and e≤10. For j≥4 measure any four occupied junctions.
For j=2,3 measure every occupied junction. When j<2, augment with
extra junctions to reach two measurements whenever possible, using
only mutually low extras by checking marks and diameters. Extras
are low to occupied junctions and singles since they have no spokes.
As in 1516, for k<4 measurements the single budget is
```
                 s ≥ 20−e−2j ≥ 10−2k.
```
The only exceptions to reaching two measurements are 18 assignments
with j=1, e=9, center marks 04,13,25 and a noncenter Y on the open
hull chain from 0 to 1, at diameter to 3,4 and marked to 2,5, low
to 0,1. In these cases k=1, using the occupied junction itself.

## Three-parameter charts

Reflection i↦1−i modulo six swaps 04,13 and preserves the rest of
the diameter and possible mark sets. For k≥2 use all measurement
masks of that size in each mode:
```
            0      01 04 13
            1      01 13 25
            2      04 13 25
```
For k=1 use mode 2 in the original order with every single index.
Let R be a positive quarter-turn, dir(a)=(1−2a²,2a sqrt(1−a²)).
Throughout, P₂ has larger abscissa than P₃, and P₄ larger than P₅,
by the order above the horizontal of the equal-radius rays from
the respective hubs P₀ and P₁.

**Modes 0 and 1.** Take D in [1,1.415], a,b in [0,1/2], and set
```
 P₀=(0,0),   P₁=(1,0),   P₂=D dir(a),
 P₃=(D²/2,t),   t=D sqrt(1−D²/4),   W=dir(b).
```
Here 13=1 fixes P₃. For any leaf in the center graph at diameter from
one hub its distance to the other is at most one; hence the angle
from the ray to the other hub is at most 60° by 01=1. Thus the
indicated ranges suffice for the half-angle sines.

* Mode 0: P₄=(1−D²/2,t) from 04=1 and P₅=(1−D W_x,D W_y).
  Clip 34=p to [1/128,1].
* Mode 1: P₄=(1−D W_x,D W_y). As in 1516 reflect P₀ in the
  perpendicular bisector of 12, since 25=1 and 15=D. Write
  f=|P₂−P₁|²=(D−1)²+4Da². Then P₅=(P₂−P₁)p/f; clip 05=p/sqrt(f)
  to [1/128,1].

Clip P₄,P₅ to [−1,1]×[0,1] by distance to P₀ and cyclic order.

**Mode 2.** Let q=01, r=34 in [1/128,1] and b in [0,.708].
Since P₀,P₁ have swapped distances D,1 to 3,4 on the same side
of line 34, reflection in its perpendicular bisector gives
```
 P₀=(−q/2,0),    P₁=(q/2,0),    P₃=(r/2,t),    P₄=(−r/2,t),
 t=sqrt(1−(q−r)²/4),    D=sqrt(1+qr).
```
Set P₂=P₀+D dir(b), with angle 102 acute by 12≤1<D. Point P₅
is at distances D,1 from 1,2, left of the directed line 12:
```
 f=|P₂−P₁|²=(D−q)²+4Dqb²,    u=(P₂−P₁)/sqrt(f),
 h=(p−f)/(2 sqrt(f)),        P₅=P₂+h u+sqrt(1−h²) Ru.
```
Clip h to [−1,1], and the ordinates of P₂,P₅ to [0,1] by
12,05≤1. For k=1 the noncenter Y must be below 01 by convexity
and equidistant at D from 3,4. Hence
```
                  Y=(0,t−sqrt(D²−r²/4)).
```
Require unit squares to 2,5 and list the squares to 0,1 and
to the occupied junction as low.

## Replay

Use the left unit junction formula and equivalent pivot bisectors
for X₂,X₄ from 1516. For modes 0 and 1, X₀=(1/2,sqrt(3)/2); in
mode 0 use X₃=(1/2,t−sqrt(1−p²/4)). For mode 2 use
X₀=(0,sqrt(1−q²/4)) and X₃=(0,t−sqrt(1−r²/4)).
Require the mark squares to contain one. List the eight remaining
nondiameter center squares, four nonincident center squares per
measurement and all mutual measurement squares as low. Include the
Y entries when specified. Apply the seven-rank rule of 1516 before
and after adding the measurements, passing each surviving mask to
all children. At final primary depth and k<4 use its single-site
capacity test: append low squares from a candidate single to the
other five centers and all measurements, testing both signs of
(±sqrt(1−y²),y) added to each center, with y in [−1,1]. No extra
constraint between Y and a candidate single is used. The list
has at most 8+22+3+8=41 entries including these overestimates.
Discard only if a cover by fewer than 10−2k rectangles of diameter
below 1/128 is certified. For k=4 no capacity test is used.

Use dyadic step 2^(−34), signed 128-bit products, positive divisors
and integer-corrected square roots on the nonnegative part, clipping
nondiameter baselines to [1/128,1] or the squared range and normalized
components to [−1,1]. Bisect the three parameters together, rounding
initial endpoints out, with closed children. From depth zero go to
depth 16 for mode 1 or k=1 and depth 13 otherwise. Bisect the single
parameter y separately to depth 17.

With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
The 7,690,462 primary leaves close, excluding three center marks.
