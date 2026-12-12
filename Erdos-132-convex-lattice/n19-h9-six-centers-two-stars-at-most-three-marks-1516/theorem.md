# A capacity bound for single contacts excludes four marks on two stars

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose nine strict hull vertices and six
second-length spoke centers inducing two disjoint three-vertex stars
at the diameter. At most **three** pairs of centers have the second
length, with no prescribed spoke count. This does not exclude the
two-star graph.

## Measurement and single-site budgets

Write H for the nine strict hull vertices, I for the other ten sites.
Normalize the second length to one, with diameter D and minimum m.
A unit H-pair is a mark, a unit H-to-I pair a spoke, the six centers
C are the hull vertices with spokes and V=H−C. The opening geometry
of [1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
gives all I-pairs low (below one), every distance touching I at most
one and the positive short arcs of the six unit disks in center order.
Sites of I with spokes are either singles on open arcs or occupied
junctions with exactly the two indicated contacts. The remaining
junctions are gaps. By 1430 the occupied count j is at most five.
The seven low lengths have successive ratios at most two through one
by richness, giving m≥1/128. Also m≤1/2 by placing I in a unit square
and dividing into nine subsquares.

In counterclockwise order the centers can be numbered 0,...,5 with
diameters 02,03,14,15. Indeed every hub-to-leaf diameter of one star
crosses every such diameter of the other. For hubs A,B and respective
leaves a,b, crossing of Aa and Bb gives only cyclic A,B,a,b or
A,b,a,B. In particular a,b lie on the same open chain between
the hubs. Fixing b and then fixing a shows that all four leaves
share one chain. Start with the hub immediately followed by the
other; the same crossing rule puts the first hub's two leaves
before the second hub's two leaves. The two stars need only be the
**induced** graph. The diameter vectors of 02 and 14, oriented at
angle at most 90°, have sum of norm at least sqrt(2)D and at most
two by the cross lengths, so D≤sqrt(2). Write X_i for the junction
between centers i,i+1 modulo six.

Suppose at least four center marks. The script puts center 0 first,
chooses all V positions and recursively enumerates all additional
diameters incident to V, with disjoint diameters crossing. Try all
mark counts e≥5 and all max(0,10−e)≤j≤5 with all gap choices. Indeed
with s singles there are s+2j spokes and s+j≤10, so
```
                 e+s+2j≥20,     e≥10−j.
```
Disjoint noncrossing mark versus diameter requires both diagonals at
diameter by strict diagonal sum; two disjoint noncrossing marks need
at least one such diagonal. A noncenter with no diameter partner in
C lies inside the closed disk intersection; if marked to two or more
centers it must be precisely an extra junction at a gap, with exactly
those two contacts by the positive arc order. The census does not
need a fan test or any gap-chain localization.

The checker verifies on every retained assignment:
* the center marks are exactly 01,04,13,25, and e≤10;
* if j<2 there are at least 2−j extra junctions measurable together,
  requiring their mutual distances low by checking both the diameter
  and mark lists. Extra junctions are low to occupied ones and to
  every single because they have no spokes.

If j≥4 measure any four occupied junctions. Otherwise measure all
occupied junctions, adding extras when j<2 to reach two measurements.
In the latter regime, with k=max(2,j) measurements, the single count
satisfies
```
                        s ≥ 20−e−2j ≥ 10−2k.
```
Extra junctions are not treated as spokes.

## Two parameters

Let R be positive quarter-turn, p=D²−1, dir(a)=(1−2a²,2a sqrt(1−a²)).
Set
```
 P₀=(0,0),  P₁=(1,0),   P₂=D dir(a),
 P₃=(D²/2,t),   P₄=(1−D²/2,t),    t=D sqrt(1−D²/4).
```
The marks 13,04 give P₃,P₄. Since 12≤1, the angle 102 is at most
60° by its adjacent lengths 1,D, so a in [0,1/2] suffices. P₀ and
P₅ have swapped distances 1,D to P₁,P₂ on the same side of 12.
Reflecting in its perpendicular bisector gives
```
            f=12²=(D−1)²+4Da²,      P₅=(P₂−P₁)p/f.
```
Here 12 denotes a length. Clip 34=p and 05=p/sqrt(f) to [1/128,1].
The abscissas of P₂,P₃ decrease in that order by their equal radii
at 0 and the angular order above 01, as do those of P₄,P₅ at 1.
The latter two points have ordinates in [0,1] and coordinates of
magnitude at most one by distance to 0.

For a directed baseline A,B of length d the measured junction is
the left intersection by disk order:
```
             X=(A+B)/2 + sqrt(1−d²/4) R(B−A)/d.
```
Use X₀=(1/2,sqrt(3)/2), X₃=(1/2,t−sqrt(1−p²/4)).
For X₂,X₄ the common diameter pivot P is P₀,P₁ respectively.
Use the equivalent formula
```
 f=d²/4,  l=sqrt(D²−f),   w=p/(l+sqrt(1−f)),
 X=P+(A+B−2P)w/(2l).
```
The other intersection is farther than one from P. Clip f here
to [0,1/4] and w to [1/128,1] since a measurement is a site.

## Single-site capacity certificate

Test all index sets of sizes two, three, four. Require mark squares
to include one; list as low the other seven nondiameter center
squares, four nonincident center squares per measurement and all
mutual measurement squares. Use the rank rule of
[1511](../n19-h9-six-centers-p4-edge-exactly-three-center-marks-1511/theorem.md):
clip low squares to [1/128²,1], initialize by the least of 1/4
and listed upper endpoints. Six times take the least of one,
four times the current bound and every listed upper endpoint
whose interval starts above the bound. This bounds successive
squared ranks by the factor-two rule; the final bound must reach
1/4 and every listed lower endpoint. Test the centers first, then
each mask independently, carrying survivors to every child box.

At final primary depth with k=2,3 strengthen the single test as
follows. Cover the possible single sites on **all** six circles.
For each center i and sign, test
```
                S=P_i+(±sqrt(1−y²),y),     −1≤y≤1.
```
Append the five other center squares from S and all k measurement
squares from S, necessarily low. Discard a y interval only for a
failed distance or rank test. On surviving closed subintervals
bisect y to depth 22. For each surviving leaf retain the enclosing
coordinate rectangle of S.

It suffices to cover these rectangles by fewer than 10−2k boxes
each of diameter strictly below 1/128. Indeed each box can contain
at most one of the required distinct sites. Use a greedy cover:
replace the first existing box whose rectangular hull with the
new rectangle passes this diameter test by that hull; if none,
add the new rectangle itself. A too-large rectangle or reaching
10−2k boxes means **no rejection** from capacity. In the code
`norm(a-a)` subtracts two independent copies of the same intervals:
its upper endpoint bounds squared diameter, not the zero norm of
one point minus itself. The cover need not be disjoint or optimal.
For k=4 there is no capacity test.

Arithmetic uses dyadic step 2^(−34), signed 128-bit products,
positive divisors and integer-corrected square roots of the
nonnegative part. Clip nondiameter baselines to [1/128,1] or
the squared range and unit components to [−1,1]. Start D in
[1,1.415] rounded out, and bisect D,a together with closed
children from depth zero to 22. Run with assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 32,862 primary leaves close, excluding four or more marks on C.
