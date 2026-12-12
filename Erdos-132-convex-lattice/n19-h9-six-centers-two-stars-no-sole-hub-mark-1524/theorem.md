# Two stars: the two hubs cannot form the sole center mark

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 with nine strict hull vertices and six
second-length spoke centers inducing two disjoint three-vertex stars
at the diameter, the two hubs cannot form the only pair of centers
at the second length. This does not exclude other single marks or
zero center marks.

Use [1516](../n19-h9-six-centers-two-stars-at-most-three-marks-1516/theorem.md)
for the geometry, notation and rank tests. Normalize the second length
to one, with diameter D≤sqrt(2), minimum 1/128≤m≤1/2 and seven low
lengths (below one) with successive ratios at most two through one.
The centers P₀,...,P₅ in counterclockwise order induce diameters
02,03,14,15. Suppose the only center mark is 01. Write V for
the other three strict hull vertices, I for the ten non-hull sites.

## Three or four measurements

There are e unit hull pairs (marks), j≤5 occupied unit junctions
X_i between centers i,i+1 modulo six, and s singles on open arcs.
These give s+2j unit pairs from the hull to I (spokes), so e≥10−j
and s≥20−e−2j. Repeat the hull census of
[1520](../n19-h9-six-centers-two-stars-single-two-mark-pattern-1520/theorem.md),
selecting only the specified center mark set. Place center 0 first,
try every V placement and every additional diameter graph with
disjoint diameters crossing. Try all e≥5 subject to strict diagonal
sum constraints: disjoint noncrossing mark and diameter require both
diagonals at diameter; two such marks require at least one. Try
max(0,10−e)≤j≤5 with all gap sets. A vertex of V with no center
diameter partner and at least two center marks must be an extra
junction at a gap with exactly the two indicated contacts.
Let b₀ count a largest pairwise low set of extras by checking
diameters and marks; each is low to all occupied junctions and
singles since it has no spokes.

The census verifies j+b₀≥3 and e+2j≤17, hence s≥3. Select
k=min(4,j+b₀) measurements from these extras and occupied
junctions. For k=4 there are 10,562 assignments. All 20 with
k=3 have **both** of these additional vertices on the open
hull chain from 0 to 1, with all unlisted center distances low:
```
               diameter    marks
 Y₀                3        2,4
 Y₁                4        3,5
```
These are extra contacts for the calculation, not measurements.

## Five-parameter chart

Write dir(a)=(1−2a²,2a sqrt(1−a²)). Take D in [1,1.415] and
a,b,c,f in [0,1/2], with f called e in the chart code. Set
```
 P₀=(0,0), P₁=(1,0), P₂=D dir(a), P₃=D dir(f),
 P₄=P₁+D(−dir(b)_x,dir(b)_y), P₅=P₁+D(−dir(c)_x,dir(c)_y).
```
Each leaf at diameter from one hub is within one of the other,
so its angle with the ray toward the other hub is at most 60°.
The angular order above 01 gives a≤f, c≤b and decreasing
abscissas within each pair 2,3 and 4,5. By reflecting i↦1−i
modulo six and reversing orientation we may take f≤b, as this
interchanges f,b and a,c and swaps Y₀,Y₁ in the contact list.
All measurement masks are tested. Clip P₄,P₅ to [−1,1]×[0,1].

For α=arcsin(a), γ=arcsin(c) we have
```
 |P₂−P₅|² = 1+4D cos(α+γ)[D cos(α+γ)−cos(α−γ)].
```
Since this is at most one and cos(α+γ)>0, require
```
           (D−1) sqrt((1−a²)(1−c²)) ≤ (D+1)ac.
```

Use left unit intersections J(A,B) on directed successive center
pairs, as in 1516, simplifying X₀=(1/2,sqrt(3)/2) and using the
equivalent common-pivot formula for X₂,X₄. For k=3 use
Y₀=J(P₂,P₄) and Y₁=J(P₃,P₅) by hull order. These baselines
are low.

## Replay

Require mark squares to include one and diameter squares for the
two additional contacts to intersect the D² interval. List the ten
low center squares and, when k=3, six low squares from Y₀,Y₁ to
centers. For each k-mask add four nonincident center squares per
measurement and all mutual measurement squares. No other distances
involving the two auxiliary contacts are required.

Apply the 1516 rank test before and after adding measurements.
Clip low squares to [1/128²,1], initialize by the least of 1/4
and the listed upper endpoints. Six times use the least of one,
four times the current bound and all listed upper endpoints whose
intervals begin above the current bound. This bounds each next
squared rank. Require the final bound to reach 1/4 and all listed
lower endpoints. Pass surviving masks to every child.

At final primary depth use the single-site capacity test of 1516.
Test all centers i and both signs of P_i+(±sqrt(1−y²),y),
−1≤y≤1, with low squares to the other centers and all measurements.
The list has at most 10+6+22+9=47 entries. Bisect y to depth
17; reject only when the surviving rectangles are covered by
fewer than three boxes of diameter strictly below 1/128.

Use dyadic step 2^(−34), signed 128-bit products, positive divisors
and integer-corrected square roots on the nonnegative part. Clip
nondiameter baselines to [1/128,1] or the squared range and unit
components to [−1,1]. Bisect all five chart parameters together
with closed children and outward initial endpoints from depth zero
to 14. Run with assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 24,755,920 primary leaves close, excluding the sole hub mark.
