# Three marks of gap type 123 forbid both full-pair junctions

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 suppose there are nine
strict hull vertices and six centers, the hull vertices
with second-distance contacts to nonvertices. Suppose their
induced diameter graph is exactly three disjoint edges.
Scale the second-largest distance to one, write D for the
diameter, call shorter lengths low, and call a unit hull
pair a mark.

Label the centers clockwise B,P,E,F,Q,A. Suppose the
diameters and marks among them are exactly
```
                  BF PQ EA      and      BQ PF BE
```
respectively. Then **at least one junction at BP and FQ
is unoccupied**. Here occupied means by any of the nineteen
sites, even a diameter-active hull noncenter.

This is the three-mark pattern 123: a step-two mark is
indexed by its starting center modulo six. The starts here
are 0,1,4 with consecutive gaps 1,3,2. Rotation and reversal
give every ordering of the three gaps. BQ and PF are the
unique pair of opposite starts, and BP,FQ are the bases of
their isosceles trapezoid. The result has no minimum-gap,
support-count or diameter-endpoint-count hypothesis. It
does not address all three-mark configurations.

## Why the two occupants are low to one another

As in [1623](../n19-h9-matching-effective-junction-bounds-1623/theorem.md),
the intersection K of the six center unit disks contains
the ten nonvertices. Its positive short arcs occur in
center order with exactly two contacts per junction.
All nonvertex pairs are low. A noncenter hull vertex has
low distances to all nonvertices: it has no spoke and a
diameter endpoint must be a hull vertex. No center lies in
K because of its matched diameter. The seven low lengths
are at least 1/128 with consecutive ratios through one
at most two by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

Assume X,Y occupy the BP,FQ junctions, respectively.
They are distinct, in K and low to the other centers.
Use the coordinates of the third stage of
[1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md).
With a=BP, b=FQ, l(x)=√(1−x²/4), L=l(a−b),
```
 B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
 X=(a/2,−l(a)),    Y=(a/2,−L+l(b)),     p=D²−1=ab.
```
Indeed BF=PQ=D and PF=BQ=1 give equal signed heights
of F,Q over BP by reflection in its perpendicular bisector,
with F farther right by clockwise order. Projection gives
the formulas; the other junction choices violate the
opposite center disks. Thus
```
 0 < XY = l(a)+l(b)−L < 1,
```
since L exceeds the smaller of l(a),l(b), both below one.
In particular no assumption about mutual distances between
arbitrary occupied hull junctions is needed.

Also p≤1/3: two of the three matching lines have angle
θ≤π/3. Orient their diameter vectors at this angle.
Their sum has norm 2D cos(θ/2)≤2 by writing it as the sum
of the cross vectors, each of length at most one by the
induced graph. Thus D≤2/√3.

## The E-contact and a sixth-center extension

Let J be positive quarter-turn and
T(v,h)=(1−h²/2)v+h l(h) Jv. Since BE=1 and BE precedes
BF in the clockwise fan,
```
 E=T(F,h)/D,      0≤h≤1,
```
where EF²=(D−1)²+D h²<1 gives the range.
Take a nonvertex U at unit distance from E. It is
distinct from X,Y, both low to E. Since it lies on the
E arc, within the center set its only possible additional
contact is P or F, not both. Because U is a nonvertex it
is low to X,Y regardless of their hull status. This gives
three exhaustive tests, retaining the mode names 1,2
of 1512 and adding mode 4:
```
     mode   supports of U
      1         E
      2         E,F
      4         E,P
```
Use U=E+T(B−E,z), −1≤z≤1 since UB=|z|<1.
Mode 4 needs a further test: insert the sixth center
```
            A=E+D T(B−E,t),      −1≤t≤1.
```
Indeed AE=D and AB²=(D−1)²+D t²<1. A is low to B,P,F,Q
by the indicated high pairs. Its distances to X,Y,U are
low since each has precisely its specified center contacts.
Unlike a test that assumes EP vacant, this includes the
case where the only available E-spoke is shared with P.

## Exact obstruction

Adapt the third stage of 1512 with **no** weak-gap
minimum bound. Use squared intervals for the following
ten low lengths:
```
           BP FQ FX PY XY EP EF EQ EX EY.
```
Use the cancellations
```
 FX²=b²(1/4+((2a−b)/(4(L+l(a))))²),
 PY²=a²(1/4+((2b−a)/(4(L+l(b))))²),
```
obtained by rationalizing the height differences.
They imply FX<FQ and PY<BP. Extend with distances from U
to B,P,F,Q,X,Y. For mode 2 require UF² to contain one
and substitute a duplicate BP² for that entry; do the
same for UP² in mode 4. These are never tested as lows.
Mode 4 finally adds the seven stated lows from A.

Use the following necessary tests, as in 1512. Each
squared low interval must meet [1/16384,1]. Add strict
comparison edges from disjoint intervals or the two
inequalities above. A walk of seven edges is impossible.
In the primary test propagate zero-based lower ranks on
each strict edge i→j by at least one, or at least g
if 4^(g−1) times the upper endpoint at i is below the
lower endpoint at j, using g up to seven. Reject ranks
at least seven, or rank r whose upper endpoint times
4^(7−r) is below one. These tests use the factor-two
bound. Strict edges persist on all descendants of a box.

Use finite-palette completion at the end of the U search
and again after adding A in mode 4. At either stage pick
disjoint squared low intervals by increasing upper endpoint,
taking a next interval if its lower endpoint is strictly
above the last selected upper endpoint. Eight intervals
contradict the rank count. Fewer than seven give no new
test. With seven, every low lies in one of these intervals
and the smallest squared distance is in the first.

At least seven nonvertices W remain after omitting X,Y,U
(if on the hull, X or Y consumes none). Each is low to X,Y,U
and at most unit from B,P,F,Q,E. Try all 49 ordered choices
of intervals r,s for WX²,WY². Set c=XY, giving
```
       h₀=(r−s+c²)/(2c),      W=X+(±√(r−h₀²), h₀).
```
Discard negative squared radicands only if strictly
negative throughout. Keep boxes meeting the stated tests
to U and the five centers, using the seven intervals and,
only for the centers, the additional possibility one.
No test to A is needed here; its presence in mode 4 can
sharpen the seven intervals. If every surviving box has
squared diagonal strictly smaller than the lower endpoint
of the first selected interval, each contains at most one
site. Fewer than seven boxes then reject. Overlap cannot
invalidate the upper count. If the first lower endpoint
or the divisor bound is nonpositive, skip this completion.

## Replay

`ranks.cpp` uses the integer interval arithmetic of 1512:
units of 2^−34, signed 128-bit products and C++20 shifts,
outward positive reciprocals, checked narrowing below
2^61 in magnitude and integer-corrected square roots for
the nonnegative part. Bisect a,b in [1/128,1], h in [0,1]
simultaneously to depth 21 with the safe clip p≤.335.
At each primary depth i≥7 try the signed z interval to
depth i+3. At its terminal boxes in mode 4, if still
needed, try the signed t interval to depth 15. Use both
closed halves; only exhaustion rejects. Counts for passed
contacts are intermediate, not terminal primary survivors.

With assertions enabled:
```
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks > actual.txt
diff -u replay.txt actual.txt
```
All 583,796 primary leaves close. This proves the local
obstruction without a new global incidence census.
