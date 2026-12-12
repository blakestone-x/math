# Exclusion of the six-center diameter path

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose there are nine strict hull vertices H
and exactly six second-length spoke centers C. The diameter graph
**induced on C cannot be P₆**, the path on six vertices. There is no
prescribed spoke or mark count. This theorem does not exclude other
center diameter graphs or hull sizes.

Suppose otherwise. Use the reduction of
[1475](../n19-h9-six-centers-path-one-junction-nine-marks-1475/theorem.md).
Normalize the second length to one; write D for the diameter, m for
the minimum, I for the ten sites outside H and V=H−C. In cyclic center
order 0,...,5 the induced diameters are exactly 02,03,13,14,25.
There are nine unit hull pairs (marks) and eleven unit pairs from
H to I (spokes). There is exactly one occupied junction, say X_s at
centers s,s+1 modulo six. All ten sites in I are supported: besides
X_s the other nine have exactly one contact each. All distances
touching I are at most one; I-pairs are strictly below one.

Let P_i be the position of center i and K the intersection of their
closed unit disks. As in
[1473](../n19-h9-six-centers-path-at-most-one-junction-1473/theorem.md),
the junction X_i of two successive centers is the left-hand unit-circle
intersection in counterclockwise center order. This notation denotes
the point even when it is not occupied by a member of I. A member
of V with no center diameter partner is in K. If it has marks to
both i and i+1 it must be X_i, by uniqueness of this intersection
in K (positive ordered arcs, as in 1473). In particular this is
impossible at the occupied index. Such a noncenter is not being
counted as an additional occupied junction.

## Exhaustive mark tests

Use the same insertion and diagonal tests as 1475, now at **exactly
nine** marks. Put center 0 first, choose any three of the other eight
positions as V, and place the remaining centers in order. Enumerate
subsets of the additional diameter edges incident with V, requiring
all disjoint diameters to cross. For disjoint noncrossing edges, one
diameter and one mark require both diagonals to be diameters; two
marks require at least one diameter diagonal. These are necessary
by strict diagonal sum. The script `masks.py` checks 1,000 diameter
assignments giving 225 marked assignments.

In all of them, some member of V has no center diameter partner, and
there are at least three center marks, all from 04,12,15,24,35.
Reflect center indices i↦3−i if necessary so that **04 and at least
one of 12,24 are marked**. The script checks the existence of this
orientation on all assignments and the following properties on all
212 satisfying the normalization directly. This covers reflected
assignments because the insertion list includes either orientation
starting at its own center 0. Both the occupied index and all labels
are read in the chosen orientation.

Use the following local names:
* A denotes a vertex of V with distance D to 4 and one to 3.
* B denotes a vertex of V with distance D to 5 and one to 0.
* W_i denotes a vertex of V without a center diameter partner and
  marked to i and i+1. As above, it is at X_i.
* Call the center marks small in number here if neither 15 nor 24
  is marked, so they are precisely 04,12,35.

At **s=1**, discard assignments with W₁; 114 remain.
No member of V is a diameter partner of 1 or 2. With the small
mark set, one of the following is required:
1. A or B exists.
2. W₄ exists and another member T of V, without a center diameter
   partner, is marked to both 1 and W₄.

At **s=4**, discard assignments with W₄; 91 remain. The marks
include 04,12,35. If any member of V is a diameter partner of 4 or
5, then A or B exists. With the small mark set, either W₁ exists
or there is an A also marked to 5.

These assertions are tested directly, not inferred from the counts.
Each occupied index uses only its own exclusions; in particular the
two incidence lists are not intersected.

## Two charts

Use the variables D,q=01,z=05/(2D) with
```
 P₀=(0,0), P₁=(q,0), h=(D²−1+q²)/(2Dq), b=q/(2D),
 P₃=D(b,sqrt(1−b²)),    P₄=P₁+D(−h,sqrt(1−h²)).
```
These follow from the three diameters 03,13,14 and mark 04.
For J a positive quarter-turn, choose:
```
 mode 0 (12 marked):       P₂=D(h,sqrt(1−h²)),
 mode 1 (otherwise):       P₂=D((D/2)P₄−sqrt(1−D²/4) J(P₄)).
```
In mode 0 use the cosine rule at 0. In mode 1 we have 24=1
and |P₄|=1, so the unit direction of P₂ has projection D/2 on
P₄, and the ray 02 precedes 04. Additional marks are permitted
in the interval test, a relaxation. Mode 1 is not needed at s=4.
In either mode,
```
 P₅=2z²P₂+2z sqrt(1−z²) J(P₂),
```
by the diameter pair 25,02 and the order of rays at 2, as in
[1465](../n19-h9-six-centers-one-vacancy-p6-all-spokes-excluded-1465/theorem.md).

Check all nondiameter center distances in [m,1] and require that
some third mark among the remaining candidates is not excluded.
Also require 35 possible at s=4. Use the circle and rationalized
flank formulas of 1465 for X_s. For s=0,2,3,5 the respective pivot
is 3,0,1,2 and we retain m≤50(D−1)/43 from that flank. No such
bound is used at s=1,4. Check all four noncontact distances from
X_s to C as low, meaning strictly below one.

As in 1473, reject if K is certified strictly inside the center
hexagon. Some member of V lies in K but is a strict hull vertex.
For each center-hexagon side, the test `boundary` seeks either a
center disk strictly to its interior side or a disk of midpoint
(U+W)/2 and squared radius 1−|U−W|²/4 for two centers U,W
strictly on that side. Each disk contains K by averaging squared
distances. Having such a disk for every side suffices.

## Extra support and contact checks

Only at s=1 or 4 use `need`. Take the opposite center side CD,
respectively 45 or 12 (here C,D in CD are point names), and
N=J(C−D), its outward normal. Write X=X_s. If
```
 N·(X−C)>0,   det(X−P_s,N)>0,   det(N,X−P_(s+1))>0,
```
a member of V must be at diameter distance from one of the two
support centers s,s+1. Indeed all six centers are strictly behind
X in direction N. The two determinant signs put N strictly in the
positive cone of the outward disk normals at X, since these normals
have positive determinant by the left-hand intersection. Thus X
uniquely maximizes N on the intersection of those two disks. But a
strict hull vertex distinct from X must reach at least its projection
because X belongs to the convex hull. Such a vertex is in V and lies
outside one of the disks. At s=1 the census makes this impossible.
At s=4 require a possible A or B.

To test A or B in `leaf`, take ordered centers U,W respectively
4,3 or 5,0, with distances D and one to the vertex. For d=|W−U|,
u=(W−U)/d,
```
     l=(d²+D²−1)/(2d),    L=U+l u ± sqrt(D²−l²) J(u).
```
Use minus for A, plus for B. In both cases the diameter from the
vertex to U must cross 03, so the vertex lies on the open hull
chain from 0 to 3. This is right of the line 4→3 and left of
5→0. Test only that L's distance to the other center (5 for A,
4 for B) can be at most one or equal to D, unless a mark there
is specifically required.

For the small mark set `special` implements the additional
alternatives above:
* At s=4 try A with that extra distance exactly one, or compute
  W₁=X₁ and require W₁X₄≤1.
* At s=1 try A or B. Otherwise compute W₄=X₄, require W₄X₁≤1,
  and try **both** unit-circle intersections for T at P₁,W₄.
  Require TP₂≤1 because T has no center diameter partner.

All uses of W_i here have distances at most one to each center,
and the occupied site is in I, so the circle checks and upper
bounds used are necessary. The small-set test is applied only in
mode 0 when both 15 and 24 are certified below one.

## A mandatory contact on each uncovered center

For each of the four centers i not contacted by X_s there must
be at least one single site Y in I: by definition every center has
a spoke, and no other occupied junction exists. Y has distances
strictly below one to the other five centers and to X_s. Choose a
center diameter partner R of P_i, with the list 2,3,0,1,1,2 for
i=0,...,5. With u=(R−P_i)/D write
```
          Y=P_i+(1−2w²)u+2w sqrt(1−w²) J(u).
```
The cosine of this angle is at least D/2 by YR≤1, so the signed
half-angle sine w lies in [−1/2,1/2]. For each of the four centers
check this full range separately, adding the six low distances
to the rank list. Failure of every w trial for **any one** of the
four centers rejects the primary box. The checker does not assume
that separately surviving contacts can coexist.

## Arithmetic and replay

Use the rich factor-two rule and squared rank test of 1465. Start
an upper bound on m² at the minimum of its enclosing upper endpoint
and the listed low squared upper endpoints. Six times replace this
bound U by the least of 1, 4U and all upper endpoints of listed
intervals strictly above U. The result bounds the seventh low
squared rank; reject if any listed lower endpoint exceeds it or
four times the bound is below one. Nondiameter center pairs enter
the low list only if certified below one. There are at most twenty
entries including a trial single.

As in 1465, D≤sqrt(2) and m≥1/128. All ten sites of I are exposed
in their own convex hull by the supporting disks. Its diameter is
below one, so the perimeter bound gives 10m<π: integrating the
width over a half-turn gives perimeter, since the sum of absolute
edge projections is twice the width and each unit direction gives
absolute cosine integral two. Use m≤.316. Start with D in [1,1.415],
q in [1/128,1], z in [1/512,1/2]. Decimal upper bounds round down
with slack. Clip h,b to [0,1]. Use the outward dyadic arithmetic
of 1465 with integer endpoints in units 2^(−34), signed 128-bit
products and corrected square-root seeds. The center slots are
0,...,4,9; junction slots for X₀,...,X₅ are 5,6,7,8,11,10, of
which only X_s is active. Bisect the three primary variables
together to depth fifteen starting at zero. At each primary
depth j≥9 check singles by bisection to depth j+1. All children
are closed.

Run with Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All eleven mode-index charts close in 14,256,624 primary leaves,
none unresolved. This excludes the last one-junction, nine-mark
case and hence the induced path P₆.
