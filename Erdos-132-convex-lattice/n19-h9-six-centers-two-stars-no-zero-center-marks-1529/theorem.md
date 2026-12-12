# Two stars: at least one center mark is necessary

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 with nine strict hull vertices and six
second-length spoke centers inducing two disjoint three-vertex stars
at diameter, at least one center pair has the second length. This
excludes **zero** center marks, without prescribing a spoke count.

## Census

Use [1516](../n19-h9-six-centers-two-stars-at-most-three-marks-1516/theorem.md)
for the setup. Normalize the second length to one, with diameter
D≤sqrt(2), minimum 1/128≤m≤1/2 and seven low lengths (below one)
with successive ratios at most two through one. Write H for the
strict hull vertices, C for the six centers P₀,...,P₅ in
counterclockwise order with induced diameters 02,03,14,15,
V=H−C and I for the ten other sites. A mark is a unit H-pair,
a spoke a unit H-to-I pair. All I-pairs are low and no distance
touching I exceeds one. Suppose no center pair is marked.

In the intersection K of the closed center unit disks, the arcs
are positive and short in center order. Let X_i be the junction
between disks i,i+1 modulo six. With e marks, j≤5 junctions
occupied by I-sites and t unsupported I-sites, there are 10−t+j
spokes; hence e+j≥10+t. Every center has a contact in I.

Put center 0 first. Try every V placement and additional diameter
graph with disjoint diameters crossing. Exclude any intermediate
center in a diameter fan as in
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md).
Test all e≥5: disjoint noncrossing mark versus diameter requires
both diagonals at diameter, two disjoint noncrossing marks need
at least one such diagonal. Try max(0,10−e)≤j≤5 and all gap
sets (junctions not occupied by I).

Use the multiple-gap argument of
[1486](../n19-h9-six-centers-p4-edge-four-junctions-two-marks-1486/theorem.md).
Its localization and projection require neither the induced path
nor a particular number of gaps. For a noncenter T outside the
open hull chains of the gaps, K is in T's **open** unit disk.
Indeed every old arc has a contact in I strictly within that disk.
If a point of K were at distance at least one, move T slightly
away from it preserving these strict inequalities and the hull
order. Intersecting K with the new disk retains positive lengths
of all old arcs and creates a new arc of positive length. The arc
order still follows hull order, and every occupied junction
retains adjacency. The new arc must enter at a gap, impossible.

Thus T cannot mark any vertex with no center diameter partner,
as such a vertex lies in K. Every diameter partner U of T must
have at least two center diameter partners: if just P, the unit
projection from P toward U belongs to K by 1435, using
D(D−1)<1, yet has distance at least one from T.

Any vertex in V with no center diameter partner and at least two
center marks is precisely an extra junction at a gap with exactly
those contacts. Let b₀ count a largest subset of these extras
pairwise low by the diameters and marks. They are low to occupied
junctions since none has spokes.

## When e+j=10

These 160 assignments force t=0. The checker verifies:

* At least one of X₂,X₄ is occupied, and every diameter-inactive
  vertex is marked. There is no diameter four-cycle.
* The list M₀ of H-sides with identical singleton diameter
  neighborhoods is contained in {23,45}. When it is nonempty
  **both** X₂,X₄ are occupied. If its size is two then j+b₀≥5.
  The counts for sizes 0,1,2 are respectively 52,76,32.

For a hub whose two leaves are at distance x the least distance
from that hub into the two leaf unit disks is
```
           w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4),
```
attained uniquely at their nearer intersection (project on the
bisector). An occupied flank junction is that intersection; the
other is farther than one. Since w strictly increases and x<1,
```
       m ≤ w(x) < w(1),     p=D²−1>m²+sqrt(3)m.             (1)
```
Let A be the diameter-active vertices and J the remaining sites,
including I. Every J-site lies in a supporting unit disk centered
on H with the site on its boundary and all of J inside or on it:
use spokes and the verified marks at inactive vertices. Hence J
is strictly convex. In particular I is strictly convex with
diameter below one, so m<π/10<.315 by its perimeter and
D+m<sqrt(3).

Here is the minimum count explicitly. At two J-sites at distance
m, the chosen unit normals differ in norm by at most D+m, so
make an angle below 120°. They must be consecutive in J. Indeed
the chain corresponding to the shorter turn between the normals
has directed edges in a sector of that angle. Any intermediate
vertex would therefore see the endpoints at angle above 60°,
impossible for a minimum by the cosine rule. The same side
argument works on H for minima within A, with outward unit
normals supplied by diameter disks: their difference in norm
is at most (D+m)/D<sqrt(3).

At an active vertex U with diameter partner P, every m-neighbor
W with PW≤1 makes with UP an angle strictly below
30°−asin(m/(2D)). In fact its cosine is at least
(p+m²)/(2mD), larger than the cosine of that bound since
```
     (2p+m²)²−3m²(4D²−m²)=4[(p−m²)²−3m²]>0
```
by (1). This allows at most one m-neighbor in J.

An active-active minimum UW must have a common diameter partner:
otherwise partners of U and W project onto line UW from opposite
ends toward one another by more than D cos(30°) each, so would
be separated by more than sqrt(3)D−m>D. A common partner makes
angle 90°−asin(m/(2D)) with UW at U. Thus any exclusive diameter
partner at U would be separated from the common partner by more
than 60° at U, impossible for two radius-D rays. Likewise at W.
Two common partners would give a four-cycle. Consequently the
actual active-active minimum set M lies in M₀.

If r active vertices lack a minimum to J, the minimum multiplicity
requires
```
            20 ≤ |M|+|A|−r+|J| = |M|+19−r.
```
Thus M is nonempty and both flank junctions are occupied. Whenever
a hub has a minimum to J, its flank x satisfies w(x)=m by (1)'s
occupied-junction bound and containment of J in both leaf disks.
If |M|=1, both hubs have such minima; strict increase of w forces
equal flank lengths, hence both minimal, a contradiction. So
|M|=2, and at most one hub can lack a minimum to J. This gives
```
                    23=45=m,      w(m)=m.
```

**Transfer to the K1 chart of
[1446](../n19-h9-six-center-fifteen-spoke-strict-stars-excluded-1446/theorem.md).**
Take five measured junctions, keeping the occupied ones and adding
pairwise low extras as needed (j+b₀≥5). Each has exactly its two
indicated unit contacts and all remaining measured distances,
including those to nonincident centers, are low. Only these metric
conditions are transferred, not a five-occupied or fifteen-spoke
hypothesis. In particular both occupied flank junctions are kept.

The K1 chart takes the half-angle at hub 0 to be λ=asin(m/(2D))
with w(23)=m; indeed the chord is m. It allows the half-angle at
hub 1 independently. The unit triangle condition is
1=D²+m²−2Dm cos λ, as required. The other hypotheses hold:
(1), D≤1+m by a mixed minimum and its diameter partner, m<.315,
m≥1/128, 01 in [m,1], each flank in [m,1]. Rays to either hub's
leaves are acute relative to the other hub since they have
length D and end within one of that other hub. Thus the stated
angle and parameter ranges apply. The K1 replay in 1446
(`K 1 0 mask 63`, 5,976,088 closed leaves) checks **every**
choice of one omitted junction, using no further site or graph
condition. It excludes all 32 remaining assignments.

## The exceptional trapezoid

The only assignment with e+j>10 has e=6, j=5. The checker gives
the following counterclockwise hull order (center numbers, with
Y,Z,T the other hull vertices):
```
        0,Y,Z,1,2,3,T,4,5.
```
In addition to the center diameters there are Y3,Z4 at diameter.
The marks are Y2,Y4,YT,Z3,Z5,ZT. All other hull pairs are low.
Junctions X₁ through X₅ are occupied. No full support assumption
is made in this case.

Write x=34, u=YZ. The swapped distances of 3 and 4 to Y,Z on the
same side of YZ imply reflection across its perpendicular bisector.
The distances and orientation yield
```
 Y=(−u/2,0),   Z=(u/2,0),      D=sqrt(1+xu),
 P₃=(x/2,h),   P₄=(−x/2,h),    h=sqrt(1−(x−u)²/4),
 T=(0,sqrt(1−u²/4)),   X₃=(0,h−sqrt(1−x²/4)).
```
The slot of T puts it above 34, so x>2u. Use 1/128≤x≤1,
1/128≤u≤1/2. With dir(a)=(1−2a²,2a sqrt(1−a²)), take
```
              P₂=Y+dir(a),     P₅=Z+(−dir(b)_x,dir(b)_y).
```
The angles relative to YZ and ZY are acute by Z2,Y5<1 and both
sites lie above YZ. Use a,b in [0,.708], with a≤b by reflection
exchanging Y,Z and relabeling i↦1−i, which preserves the mask.

On directed baselines 23 and 45 take the left intersections of
equal radius-D circles to obtain P₀ and P₁ by hull order. Their
ordinates are in [0,1] by the side of YZ and distances to Y.
Use the left unit intersections on 12,50 and the equivalent
flank formula of 1516 on 23,45 for X₁,X₅ and X₂,X₄ respectively.
The script numbers Y,Z,T by 6,7,8, and X_i by 8+i. Its variable
`t` in the exceptional chart means x, not the unsupported count.

List all low hull squares, all squares from occupied junctions to
nonincident hull sites, and all mutual occupied-junction squares
(at most 24+35+10=69). Apply the 1516 rank test in stages, first
without hubs using X₃, then adding the hubs and then the remaining
junctions. Clip low squares to [1/128²,1], initialize by the least
of 1/4 and listed upper endpoints. Six times take the least of one,
four times the current bound and every listed upper endpoint whose
interval starts above that bound. This bounds successive squared
ranks. Require the final bound to reach 1/4 and all listed lower
endpoints.

Use dyadic step 2^(−34), signed 128-bit products, positive divisors
and integer-corrected square roots on the nonnegative part. Clip
nondiameter baselines to [1/128,1] or its squared range and unit
components to [−1,1]. Bisect x,u,a,b together from depth zero to
14 with closed children and outward initial endpoints. With
assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 143,191 exception-chart leaves close. Together with the
full-support transfer this excludes zero center marks.
