# Two stars: a sole center mark must be 25

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 with nine strict hull vertices and six
second-length spoke centers inducing two disjoint three-vertex stars
at diameter, **if exactly one center pair has the second length,
it must be 25** in the numbering below. This packet excludes 13
and 04 as sole marks; it does not decide 25 or zero marks.

Use [1516](../n19-h9-six-centers-two-stars-at-most-three-marks-1516/theorem.md)
for the setup. Normalize the second length to one with diameter
D≤sqrt(2), minimum 1/128≤m≤1/2 and seven low lengths (below one)
having successive ratios at most two through one. Number the
centers P₀,...,P₅ in counterclockwise order with induced diameters
02,03,14,15. Write V for the other three hull vertices and I for
the ten non-hull sites.

## Census

Use the hull enumeration of
[1524](../n19-h9-six-centers-two-stars-no-sole-hub-mark-1524/theorem.md).
For e unit hull pairs (marks), j≤5 occupied consecutive-disk
junctions X_i and s singles in I on open arcs, there are s+2j unit
hull-to-I pairs (spokes). Thus e≥10−j and s≥20−e−2j. Place center
0 first, try all V placements, all additional diameter graphs with
disjoint diameters crossing, and all e≥5 subject to the strict
diagonal sum tests. The checker verifies that any sole center mark
is among 01,04,13,25. The case 01 was excluded in 1524, and
reflection i↦1−i reversing orientation sends 04 to 13. Suppose
therefore that 13 is the sole mark.

Test all max(0,10−e)≤j≤5 and gap choices. A vertex of V with no
center diameter partner but at least two center marks must be an
extra junction at a gap with exactly the two indicated contacts.
Take b₀ as the largest number of pairwise low extras by checking
marks and diameters. Extras are low to occupied junctions and singles
since they have no spokes.

The script verifies j+b₀≥3 and e+2j≤17. Select k=min(4,j+b₀)
measurements from the occupied junctions and such extras. We
test all k-subsets of indices. There are 16,339 assignments with
k=4, requiring s≥3. All 172 with k=3 have e+2j≤14, hence s≥6,
and a Y in V strictly between centers 0 and 1 on the open hull
chain avoiding other centers, with one of these lists to centers,
all other center distances low:
```
                 diameter    marks    assignments
 alternative 0       3       2,4          106
 alternative 1      3,4      2,5           66
```

## A five-parameter chart at 13

Let F(x,y)=(1−x,y), R positive quarter-turn, and set
```
 A(a)=D(1−2a², 2a sqrt(1−a²)),
 L(U,f)=2f² U−2f sqrt(1−f²) RU.
```
Use D in [1,1.415], a,b,c,f in [0,1/2] (f called e in the
chart code). Set
```
 P₁=(0,0), P₃=(1,0), P₀=F(A(a)),
 P₄=A(b),  P₅=A(c),  P₂=F(L(A(a),f)).
```
Indeed 0,4,5 are above 13. Angles 130,314,315 are at most
60° by 01,34,35≤1<D, respectively, giving their half-angle
sines a,b,c; use b≤c by the order at 1. After applying F,
P₃ goes to the origin, P₀ to A(a), and the ray from the
image of 0 to the image of 3 turns counterclockwise to the ray
toward the image of 2. The half-angle sine is f=23/(2D), so
the endpoint is L(A(a),f). Two-digit labels here denote lengths.
Clip P₂ to [0,1]×[−1,0] by side of 13 and distances to both
endpoints. Clip ordinates of 0,4,5 to [0,1] by 01,34,35≤1.
The second component in A uses endpoint evaluations since
2a sqrt(1−a²) increases on [0,1/2].

Use 23=2Df and compute 01²,34²,35² as (D−1)²+4Dz² for
z=a,b,c respectively. From 04≤1 require
```
               (D−1) sqrt((1−a²)(1−b²)) ≤ (D+1)ab.
```
Indeed with α=arcsin(a), β=arcsin(b), the squared distance
04² is 1+4D cos(α+β)[D cos(α+β)−cos(α−β)] and cos(α+β)>0.

Use the left unit intersection J of 1516 on each directed
successive center pair selected for measurement, with the
equivalent common-pivot formula for X₂,X₄. For k=3 the slot
of Y puts it left of 24 or 25, respectively, so Y=J(P₂,P₄)
or J(P₂,P₅). Both baselines are low. This is a contact
calculation, not an extra measurement.

## Replay

Require mark squares to contain one, Y diameter squares to
intersect the D² interval, and list the ten low center squares
and the low squares from Y to centers when used. For each mask
add four nonincident center squares per measurement and all
mutual measurement squares. No Y-to-measurement constraint is
used. Before and after adding measurements apply the 1516 rank
test: clip low squares to [1/128²,1] and initialize by the least
of 1/4 and their upper endpoints. Six times take the least of
one, four times the current bound and every listed upper endpoint
whose interval starts above that bound. This bounds successive
squared ranks. Require the final bound to reach 1/4 and all
listed lower endpoints. Pass surviving masks to every child.

At final primary depth use the 1516 single-site capacity test.
Try all centers i and both signs of P_i+(±sqrt(1−y²),y) for
y in [−1,1] with low squares to the five other centers, all
measurements, and Y when used since Y has no spokes. The list
has at most 10+3+22+10=45 entries. Bisect y to depth 17.
Discard only when the surviving rectangles are covered by fewer
than six boxes for k=3 or three boxes for k=4, each of diameter
strictly below 1/128.

Use dyadic step 2^(−34), signed 128-bit products, positive divisors
and integer-corrected square roots on the nonnegative part. Clip
nondiameter baselines to [1/128,1] or the squared range and unit
components to [−1,1]. Bisect all five primary variables together
with closed children and outward initial endpoints from depth zero
to 14. Run with assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 76,280,959 primary leaves close, excluding 13 and its mirror.
