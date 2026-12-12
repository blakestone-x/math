# Six centers cannot have all six junctions occupied

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, let the strict hull H
have nine vertices, and suppose exactly six of them have spokes
at the second length. Then at least one junction of the six
center disks is vacant. This applies for **every** number of
spokes or hull pairs at that length. In particular at fifteen
spokes no site outside H is unsupported. The result does not
exclude the five-occupied-junction row.

## The center graph

Normalize the second length to one, write D for the diameter,
and call a unit hull pair a mark. Write I for the ten sites
outside H, C for the six centers in H having a unit pair
(spoke) to I, and K for the intersection of their unit disks.
As in [1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md)
the farthest-site test puts every diameter endpoint in H,
every center on a diameter, and all pairs inside I below one.
The cyclic disk argument uses that I is noncollinear (ten
collinear sites would give at least nine lengths below one)
and the local two-spoke bound. The positive short arcs occur
in center order, and each occupied junction has exactly the
two indicated contacts. The spoke count is 10−t+j for t
unsupported sites and j occupied junctions.

Suppose all six junctions occupied. Sixteen spokes are
excluded by [1422](../n19-h9-six-centers-sixteen-spokes-excluded-1422/theorem.md).
Thus there are at most fifteen spokes and **at least five
marks**, since the unit length must occur at least twenty
times. No restriction on the placement of the unsupported
sites will be used.

For every noncenter T in H, K lies in its open unit disk.
Indeed all arc ends are strictly inside that disk since T
has no spokes, and on each center circle the points inside
T's disk form a single open short arc. Interpolate between
the ends and use convexity. Thus a hull vertex with no
center partner at D is in K and is diameter-inactive.
Every center has one or two center partners by the
[fan bound](../n19-h6-diameter-fan-1198/theorem.md).
A center side cannot be a diameter: every remaining center
would need a diameter partner among its ends by crossing,
but only two center slots in total would remain.

Number just the centers cyclically 0,...,5. The checker
`graphs.py` enumerates all subsets of the nine diagonals
requiring center degrees one or two and crossing of disjoint
diameters. Up to rotation and reversal the lists are
```
     graph 0       03 14 25
     graph 1       02 03 14 15
     graph 2       02 03 14 25
     graph 3       02 03 13 14 25.
```
Every graph has two disjoint diameters with no further
diameter on their ends, so D≤sqrt(2): orient the vectors
to angle at most 90° and bound their sum by two cross
segments of length at most one.

## Noncenters and the marks they can use

A noncenter T with diameter partner U forces U to have
two center partners. Otherwise U has a unique center
partner W. On WU take Z with WZ=1. For every center Q
other than W, UQ≤1. If WQ≤1 use convexity; if WQ=D then
ZQ²=(D−1)²+UQ²/D<1 since D(D−1)<1. Thus Z belongs to K
although TZ≥TU−UZ=1. This is the projection argument of
[1420](../n19-h9-four-second-pairs-six-center-matching-excluded-1420/theorem.md).

In graph 0 this immediately rules out active noncenters,
since each would need a center partner. The matching proof
in 1422 now applies: its packing bound D²<133/100 uses the
matching and a noncenter in K outside the center hexagon;
at most three noncenter marks leave a center mark. The
proper-subset step-two witnesses and the exceptional
equilateral-cycle proof use only the centers and occupied
junctions, the seven low ranks and the rich factor-two
rule, not full support of I. Thus graph 0 is excluded
even here.

For graphs 1 and 2 we claim at least **two** center marks.
An inactive noncenter is in K, so has no mark with another
noncenter, and at most one with C since a double contact
would require an already occupied junction.

Every active noncenter is attached to a center pivot (a
vertex with two center partners). It lies strictly between
that pivot's two center partners by the fan bound: no
center may be intermediate. Those open flanks are disjoint
in graphs 1 and 2, so it has just one center partner. It
cannot have a noncenter diameter partner either, by the
projection argument. For any target vertex other than the
pivot, its distance from an intermediate leaf is strictly
less than the larger distance from the two flank ends:
all rays at the pivot lie in an angle below 180° and the
angular separation is strictly below the larger endpoint
separation. Use the cosine rule at common radius D.

* In graph 1 the pivots are 0 and 1 with flanks 23 and 45.
  Neither flank end has any diameter partner besides its
  pivot. Thus the intermediate leaves have no marks.
* In graph 2 the pivots are 0 and 2 with flanks 23 and 50.
  For a leaf T strictly between 2 and 3 attached to 0, the
  only possible marked targets besides the already excluded
  pivot are 5 and the intermediate leaves attached to 2:
  only these can be at D from a flank end, apart from 0.
  Viewed from 2 the ray to T precedes the ray to 5 and
  then the rays to those intermediate leaves, in convex
  order starting after 2. All the target rays have radius D
  at 2 and strictly increasing angle from the ray to T,
  below 180°. Thus at most one has distance one from T.
  The reflected argument applies to leaves attached to 2.

In either graph the three noncenters account for at most
three marks. Graph 3 will not need this conclusion.

## Deleting a center in the test, not adding a junction

Against any disjoint noncrossing diameter a center mark
forces both diagonals of the quadrilateral to be diameters
by strict diagonal sum. Testing this condition gives the
following supersets of the possible center marks:
```
    graph 1      01 04 13 25
    graph 2      04 13 15 24 35.
```
At least two actual marks guarantee one of the following
rows. For graph 3 none is needed.
```
  graph   mark   word    mode  gap
    1      01    01234    0     4
    1      13    01234    1     4
    1      04    10543    1     4
    2      04    04321    0     0
    2      13    01234    1     4
    2      15    21054    1     4
    2      24    24501    0     0
    3       -    01234    2     4
```
Each word selects five original centers in cyclic order
up to reflection. Relabel the word positions 0,...,4 in
counterclockwise order. The checker verifies the indicated
gap g between positions g and g+1 modulo five is the one
place an original center was skipped. No junction there
is used. Every other successive pair still has its original
occupied junction with its original contacts.

The three modes use the coordinates of
[1428](../n19-h9-five-centers-fifteen-spokes-excluded-1428/theorem.md).
Here they are local charts only. No strict diameter gap,
bound D≤1+m, or mixed-minimum count is inherited. The
word has 02=03=14=D, and additionally
```
          mode 0: 01=1,    mode 1: 13=1,    mode 2: 13=D.
```
These are all word diameters. Other nondiameter pairs
are allowed to be unit.

## Four-junction local certificate

Put P₀=(0,0), P₁=(q,0). The rays 02,03 make acute angles
α<β above the positive horizontal since 12,13≤D, so the
horizontal coordinates of P₂,P₃ are at least q/2. The ray
14 makes an acute angle γ above the negative horizontal
since 04≤1. With dir(s)=(1−2s²,2s sqrt(1−s²)), use variables
D,a,b,c and write
```
 a=sin(α/2),    c=sin(γ/2),    A=dir(a),    T=dir(c).
```
In mode 0 take q=1, b=sin(β/2), B=dir(b). Otherwise b=q
and B=(h,sqrt(1−h²)) with h=(D²−1+q²)/(2Dq) in mode 1
and h=q/(2D) in mode 2, by the cosine rule. Require h
in [0,1], B_y≥A_y, A_x≥B_x. Then
```
       P₂=D A,   P₃=D B,   P₄=P₁+D (−T_x,T_y).
```
For i other than the gap use the actual junction X_i of
U=P_i,V=P_(i+1), indices modulo five. With d=|V−U| and
J counterclockwise quarter-turn,
```
        X_i=(U+V)/2 + sqrt(1−d²/4) J(V−U)/d.
```
The sign follows from the positive counterclockwise turn
of the outward disk normals in the original center order.
Thus if used X₀=(q/2,sqrt(1−q²/4)). At 23 we equivalently
use the bisector toward P₀, rationalizing the difference
of heights:
```
 f=|P₂−P₃|²/4,    l=sqrt(D²−f),    t=(D²−1)/(l+sqrt(1−f)),
 X₂=(P₂+P₃)t/(2l).
```
Here t locally denotes the distance P₀X₂.

The seven lengths below one are d₀<...<d₆; put d₇=1.
Use d_(i+1)≤2d_i from 1428: otherwise distances at most d_i
define equivalence classes and the d_i pairs are diameters
within their classes, at most nineteen by the planar diameter
theorem instead of the required twenty. Thus all nondiameter
lengths are in [1/128,1]. Use this range for q,t,d as well
as the other tested distances. Take D in [1,1.415] and
half-angle sines in [0,.708], with downward decimal rounding
safe since D≤sqrt(2) and sin(45°)<.7072. Clip f to [0,1/4]
and normalized perpendicular components to [−1,1].

The code places X_i at index i+5 and omits the gap index.
List squared intervals for the six junction pairs and
twelve nonincident junction-center pairs, all low. Test
every nondiameter word pair too but list it only if the
interval is strictly below one. Empty clips reject.
Starting with U₀ the smallest listed upper endpoint, use
```
      U_j=min({1,4U_(j−1)} ∪ {b : [a,b] listed, a>U_(j−1)})
```
for j=1,...,6. Inductively d_j²≤U_j: every listed interval
above U_(j−1) represents rank at least j, and the factor
four is the squared ratio bound. Reject if 4U₆<1 or any
listed lower endpoint exceeds U₆.

## Replay

Use Python 3 and GCC C++20 with assertions on:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 graphs.py && ./verify) | diff -u replay.txt -
```
The C++ arithmetic uses integer interval endpoints in
units of 2^(−34), signed 128-bit products, integer-corrected
square-root seeds on the nonnegative part and asserted
positive divisors. Bisect all four parameters together
with closed children through depth seventeen from depth zero.
The four mode-gap charts have 5,176,024 leaves and none
unresolved. This proves the full-junction exclusion.
