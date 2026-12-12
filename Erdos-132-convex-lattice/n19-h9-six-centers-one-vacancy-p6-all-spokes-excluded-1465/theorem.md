# One vacancy excludes the six-center diameter path at all spoke counts

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose nine strict hull vertices H and exactly
six centers C with spokes to the other ten sites I at the second length.
If five of the six center-disk junctions are occupied, the diameter graph
**induced on C cannot be a path P₆**. This makes no assumption on
the number of unsupported sites or the number of second-length hull
pairs. It does not exclude the other induced graphs.

## What survives from the fifteen-spoke calculation

Normalize the second length to one. All distances touching I are at
most one, and I-pairs are strictly below one. The ordered disk arcs
give exactly the two indicated unit contacts at each occupied junction.
These facts and the factor-two bound below are from
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
and do not require full support.

Suppose P₆ occurs. Use the path labeling and gap reduction of
[1433](../n19-h9-six-center-fifteen-spoke-vacancy-p6-excluded-1433/theorem.md).
The cyclic order is 0,...,5 with exactly the diameters 02,03,13,14,25
on these centers, by the crossing enumeration in 1430 using all center
degrees one or two. Write X_i for the junction of i,i+1 modulo six
and g for the vacancy. For g=4 or 5 use the mode 2 gap 4 local test
of 1430 on 01234, which needs only X₀,...,X₃. Reflection i↦3−i
exchanges g=3 with 5 and g=2 with 0. It remains to test g=0,1.

The diameter D is at most sqrt(2) by diameters 14 and 25, whose four
cross lengths are at most one: orient the vectors to angle at most
90° and bound their sum by two cross lengths. The junction X₂ has
distance at least the minimum m from center 0, so
```
 m ≤ sqrt(D²−23²/4)−sqrt(1−23²/4)
   ≤ sqrt(D²−1/4)−sqrt(3)/2 < 1/2
```
since 23≤1 and the difference increases with chord length. Squaring
gives D²≥1+sqrt(3)m+m², so D>1+.86m. This uses neither a bound
D≤1+m nor any property of open-arc singles. In particular we **drop**
the lower bound D−1 on m and the single-site capacity test of 1433.

## Local positions and ranks

For clarity, the unchanged primary and sixth-center formulas of 1433
are as follows. Orient the centers counterclockwise, J a positive
quarter-turn. The angles of 02 above the positive horizontal and 14
above the negative horizontal are acute with 01 horizontal to the
right, since 12,04≤D. Put a,c equal to their half-angle sines, q=01.
Then
```
 P₀=(0,0), P₁=(q,0), dir(u)=(1−2u²,2u sqrt(1−u²)),
 A=dir(a), T=dir(c), h=q/(2D), B=(h,sqrt(1−h²)),
 P₂=D A, P₃=D B, P₄=P₁+D(−T_x,T_y).
```
Use h in [0,1], B_y≥A_y and A_x≥B_x by convex order and 03=13=D.
At P₂ the ray to 5 precedes the ray to 0. With z the half-angle
sine of their separation, 05=2Dz and
```
 P₅=2z²P₂+2z sqrt(1−z²) J(P₂).
```
For successive centers U,V use the actual junction on the left of UV
by the ordered normals of 1430:
```
 X=(U+V)/2+sqrt(1−|V−U|²/4) J(V−U)/|V−U|.
```
For X₂,X₃,X₀,X₅ with respective pivots P=0,1,3,2 (when occupied)
use the equivalent bisector with f=|V−U|²/4, l=sqrt(D²−f):
```
 t=(D²−1)/(l+sqrt(1−f)),   X=P+(U+V−2P)t/(2l).
```
The other point is farther than one from P, so t=PX.

Store P₀,...,P₄ in slots 0 to 4 and X₀,...,X₃ in 5 to 8 excluding
5+g. The extension adds P₅,X₅,X₄ in 9,10,11. Check every nondiameter
pair except specified unit contacts, clipping squared distances to
[m²,1] with the enclosing lower endpoint for m². All are low
(strictly below one) except possibly center pairs, whose intervals
are listed as low only when their upper endpoint is below one.
There are at most 40 listed pairs: 55 less five diameters and ten
contacts.

The seven low lengths m=d₀<...<d₆ and d₇=1 satisfy d_(j+1)≤2d_j,
since each low length occurs at least twenty times, by the planar
diameter argument of 1430. Thus m≥1/128. Start an upper bound U on
d₀² with the least of the upper endpoint for m² and the upper
endpoints of all listed low intervals. Six times, replace U by
the minimum of 1, 4U and all b from listed [a,b] with a>U. This
bounds the next squared rank, since those intervals need a strictly
larger rank. Reject if 4U<1 at the end or any listed interval has
lower endpoint above the final U.

## New extension: counting trilateration cells

When all six centers and five junctions have been inserted, greedily
select seven **strictly disjoint, ordered** listed intervals. Start
with the smallest upper endpoint; at each step restrict to intervals
whose lower endpoint is strictly above the last chosen upper endpoint
and again minimize the upper endpoint. Failure to reach seven merely
skips this test. On success, the seven intervals R₀,...,R₆ necessarily
enclose d₀²,...,d₆² in that order: each contains a low squared distance
in a realization and there are only seven such ranks. Add R₇=[1,1].

Five sites Y of I remain unmeasured. Each has squared distances a',b'
to P₀,P₁ among these eight ranks. Enumerate each ordered pair of
indices i,j and both signs ε. Using a' in R_i and b' in R_j, compute
```
 x=(q²+a'−b')/(2q),     y²=a'−x²,    Y=(x,ε sqrt(y²)).
```
Reject if the upper bound on y² is negative. For each other measured
point the squared distance from Y must overlap some R_k with k≤7
for a center and k≤6 for a junction. Reject a cell failing any
of these tests.

In a **fixed realization** the distances for given indices i,j are
fixed, not free choices inside the enclosures. Thus a cell (i,j,ε)
can account for at most one site. Counting both signs when y=0
can only overcount. Fewer than five surviving cells is impossible.
This test needs no information about what, if anything, supports Y.

## Arithmetic and replay

Use D in [1,1.415], a,c in [0,.708], q in [1/128,1], z in
[1/512,1/2] by 1/128≤05≤1 and D<2. Decimal upper endpoints can
round down to the mesh since sqrt(2)<1.4143 and sin(45°)<.7072.
Use m in [1/128,1/2] with the added upper bound 50(D−1)/43.
Clip f to [0,1/4], t to [m,1] and normalized perpendicular
components to [−1,1]. The arithmetic uses integer endpoints
in units 2^(−34), signed 128-bit products, positive divisors and
integer-corrected square-root seeds on the nonnegative part.

Bisect D,a,q,c together to depth seventeen starting at depth zero.
At primary depth j≥7 try z by bisection to depth j+1, using the new
cell count only at terminal z depth. Failure of every z trial rejects
the primary box; success permits further primary subdivision. Both
children in every split are closed.

Run with GCC C++20 and assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify | diff -u replay.txt -
```
The two remaining gaps close in 3,799,322 primary leaves, with zero
unresolved. Trials count extension nodes, including internal nodes.
