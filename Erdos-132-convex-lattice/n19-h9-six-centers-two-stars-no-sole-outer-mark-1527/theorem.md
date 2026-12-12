# Two stars: the outer leaves cannot form the sole center mark

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 with nine strict hull vertices and six
second-length spoke centers inducing two disjoint three-vertex stars
at diameter, the only center mark, if there is one, cannot be 25
in the numbering below. This does not address 13, its mirror 04,
or zero center marks.

Use [1516](../n19-h9-six-centers-two-stars-at-most-three-marks-1516/theorem.md)
for the setup. Normalize the second length to one, with diameter
D≤sqrt(2), minimum 1/128≤m≤1/2 and seven low lengths (below one)
whose successive ratios through one are at most two. Number the
centers P₀,...,P₅ counterclockwise with induced diameters 02,03,14,15.
Suppose the only center mark is 25. Write V for the other three
strict hull vertices and I for the ten non-hull sites.

## Census

Repeat the [1524](../n19-h9-six-centers-two-stars-no-sole-hub-mark-1524/theorem.md)
hull search with this center mark set. For e unit hull pairs
(marks), j≤5 occupied consecutive-disk junctions X_i and s singles
in I on open arcs, there are s+2j unit hull-to-I pairs (spokes),
so e≥10−j and s≥20−e−2j. Place center 0 first, try all V
placements, all extra diameters with disjoint diameters crossing,
all e≥5 subject to the strict diagonal sum tests and every
max(0,10−e)≤j≤5 with all gap choices. A vertex of V with no
center diameter partner and at least two center marks must be an
extra junction at a gap with exactly its two contacts. Let b₀ be
the largest number of pairwise low extras, checking diameters and
marks. Extras are low to all occupied junctions and singles since
they have no spokes.

The script verifies j+b₀≥3 and e+2j≤17. Select k=min(4,j+b₀)
measurements from the occupied junctions and such extras, testing
all k-subsets of indices. There are 21,798 assignments with k=4,
requiring s≥3. All 332 with k=3 have e+2j≤14, hence s≥6, and
also have a Y in V with one of these contact lists to centers,
all others low. Slot i means the open hull chain i to i+1
modulo six.
```
 case    slot    diameter   marks     assignments (first match)
   0       0         3      2,4            160
   1       1         5      0,4            106
   2       0         4      3,5             40
   3       5         2      1,3             26
```
Reflect i↦1−i modulo six and reverse orientation for cases
2,3, obtaining cases 0,1 respectively. For k=4 no Y is used.

## Parameterization at the outer leaves

Let F(x,y)=(1−x,y), R positive quarter-turn and
```
 A(a)=D(1−2a², 2a sqrt(1−a²)),
 L(U,c)=2c² U−2c sqrt(1−c²) RU.
```
Take D in [1,1.415] and a,b,c,f in [0,1/2], with f called e in
the chart code. Use
```
 P₂=(0,0), P₅=(1,0), P₀=A(a), P₁=F(A(b)),
 P₃=L(A(a),c),          P₄=F(L(A(b),f)).
```
Indeed P₀,P₁ are above 25. The angles 025 and 152 are at most
60° by 05,12≤1<D, so a,b can be their half-angle sines. For P₃,
the ray 02 turns counterclockwise through angle 203 to reach 03;
its half-angle sine is c=23/(2D)≤1/2, giving the displayed formula.
Reflection gives the other formula with f=45/(2D). Here two-digit
labels in lengths and quotients denote distances. Also
```
             05²=(D−1)²+4Da²,     12²=(D−1)²+4Db².
```
The second component of A is bounded using endpoint evaluations
since 2a sqrt(1−a²) is increasing on [0,1/2]. For k=4 only, use
a≤b by reflection. Require
```
             (D−1) sqrt((1−a²)(1−b²)) ≤ (D+1)ab.
```
This follows from 01≤1 by the cosine expansion of 1524, exchanging
the unit baseline and the tested pair. Clip 3,4 to [0,1]×[−1,0]
by side of line 25 and distances to its endpoints. Abscissas are
in increasing order along 2,3,4,5: in their convex quadrilateral
2 and 5 are the unique horizontal extremes, so the other chain
between them is monotone in horizontal projection.

Use the left unit intersection J of 1524 on each directed
successive center pair selected for measurement, with the
equivalent common-pivot formula of 1516 for X₂,X₄. For k=3
the designated Y is J(P₂,P₄) in case 0 and J(P₄,P₀) in case 1,
left of these directed baselines by its slot. This is an extra
contact calculation, not a measured junction.

## Replay

Check mark squares contain one and the Y diameter square meets
the D² interval. List the ten low center squares, also the three
low Y-to-center squares when used. For each measurement mask add
four nonincident center squares per measurement and all mutual
measurement squares. No Y-to-measurement distances are used.
Apply the 1516 rank test before and after adding measurements:
clip low squares to [1/128²,1], initialize by the least of 1/4
and their upper endpoints. Six times take the least of one, four
times the current bound and each listed upper endpoint whose
interval starts above that bound. This bounds successive squared
ranks. The final bound must reach 1/4 and all listed lower
endpoints. Pass surviving masks to every child.

At final primary depth apply the single-site capacity test of
1516 on all six circles. For each i test both signs of
P_i+(±sqrt(1−y²),y) for y in [−1,1], requiring low squares to
the other five centers and all measurements, also to Y when
used since Y has no spokes. This uses at most 10+3+22+10=45
entries. Bisect y to depth 17. Discard only if the surviving
rectangles are covered by fewer than six boxes for k=3 or three
boxes for k=4, each of diameter strictly below 1/128.

Use dyadic step 2^(−34), signed 128-bit products, positive divisors
and integer-corrected square roots on the nonnegative part. Clip
nondiameter baselines to [1/128,1] or its squared range and unit
components to [−1,1]. Bisect all five primary parameters together
with closed children and outward initial endpoints from depth zero
to 14. Run with assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 72,708,054 primary leaves close, excluding the sole mark 25.
