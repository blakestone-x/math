# A four-center path plus an edge cannot have one vacant junction

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose nine strict hull vertices H and
exactly six second-length spoke centers C. If their induced diameter
graph is P₄ plus a disjoint edge, at most **four** junctions of their
six disks are occupied. In particular there are at most fourteen
spokes; we do not exclude four occupied junctions or address other
diameter graphs here.

## Common geometry and the split by marks

Normalize the second length to one; D is the diameter, m the minimum.
Write I for the ten sites outside H, V=H−C, and K for the intersection
of the six closed unit disks at C. A unit hull pair is a mark and a
unit pair from H to I a spoke. As in
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
all distances touching I are at most one, and I-pairs are strictly
below one. The positive disk arcs occur in center order; each occupied
junction has just its two indicated unit contacts. The crossing census
on the six centers in 1430 applies because their induced degrees are
one or two: no center side can be a diameter by the endpoint count
there. Thus we are in graph 2 of that census. Write P₀,...,P₅ in
counterclockwise order, with exactly the following diameters on C:
```
                         02 03 14 25.
```
The disjoint diameters 14,25 have no further diameter on their ends,
so D≤sqrt(2) by adding their vectors at angle at most 90 degrees.

Full occupation is impossible by 1430. Suppose exactly five junctions
occupied. Write X_i for the junction of centers i,i+1 modulo six,
and g for the vacant index. There are at most fifteen spokes by the
contact count of 1430; fifteen is excluded for this induced graph by
[1441](../n19-h9-six-center-vacancy-path-perimeter-excluded-1441/theorem.md).
So there must be **at least six marks**, since the unit length occurs
on at least twenty pairs. We make no further assumption on support
outside the five junctions.

Against a noncrossing disjoint diameter a mark forces both diagonals
at D, by strict diagonal sum. Testing just the center pairs leaves
04,13,15,24,35 as the only possible center marks, as in 1430.
The reflection i↦2−i on center indices preserves the diameter graph,
interchanges 04 with 24 and 13 with 15, fixes 35 and maps g to 1−g.

* **Ordinary case:** one of 04,13,15,24 is marked. Choose orientation
  so 04 or 13 is marked; allow all other marks. For g=4,5 the four
  junctions X₀,X₁,X₂,X₃ are available. If 04 is marked use the local
  word 04321 (mode 0 gap 0 in 1430); if 13 is marked use 01234
  (mode 1 gap 4 there). These certificates require just those four
  junctions and the word diameters and given mark, not full occupation
  on the six centers. Thus only g=0,1,2,3 needs checking here.
* **Remaining case:** among the centers only 35 could be marked.
  We first show that it must be marked and obtain a further vertex.

## Incidence test in the remaining case

Use the fan and gap tests of
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md)
before its mixed-minimum argument. Place center 0 first, choose
the three noncenter positions among the eight remaining positions
and assign the centers in order. Enumerate all subsets of additional
diameters incident to V, requiring disjoint diameters to cross.
In `masks.py` this is a recursion keeping the compatible tail, with
a stop at every node. Reject a center intermediate in a diameter
fan. Try all mark sets of size at least six among nondiameters
incident to V or the center pair 35, requiring both diameter
diagonals against a disjoint noncrossing diameter, and at least one
diameter diagonal for two disjoint noncrossing marks.

For each possible gap let W be the noncenters on its open hull
chain. Impose the following tests.

* A noncenter without a center diameter partner lies in K. If
  marked to two or more centers, they must be precisely the two
  ends of the gap. Indeed the boundary consists of positive short
  arcs; any multiple contact in K must be at an endpoint shared
  by two consecutive arcs. Each supporting circle has a single
  arc, so a third positive arc cannot meet the same endpoint.
  An occupied junction is already a different site.
* The open unit disk at any T in V−W contains K by the gap
  localization test in 1435: every arc has an occupied end, all
  five occupied ends are strictly within one of T, and T is
  globally exposed outside the gap chain. In particular each
  diameter partner of T needs two center partners or more.
  A partner with none is already in K; for a partner with one,
  its unit projection from that center belongs to K by 1435
  since D(D−1)<1, yet is at least one from T.
* Two vertices with no diameter partners cannot be marked to
  each other if one is in V−W, by that containment.

These tests do not use any open-arc singles. Out of 1,856 diameter
assignments before the fan test, there are 24 surviving marked
graph-gap assignments, twelve each at g=0 and g=1. All have
35 marked. At g=0 the script verifies that some T in V has
```
              T3=D,      T2=T4=1,
```
and 3 is its only center diameter partner. At g=1 the reflected
conclusion is checked directly (T5=D and T0=T4=1). Thus we may
take g=0 and the displayed data.

## General junction and rank checks

For consecutive centers U,V with d=|V−U|, the occupied junction is
the left-hand intersection by the ordered outward normals. Write
J for a positive quarter-turn. Use
```
           X=(U+V)/2+sqrt(1−d²/4) J(V−U)/d.
```
For X₂ and X₅, when occupied, use the respective diameter pivots
P₀ and P₂. With P the pivot, f=d²/4 and l=sqrt(D²−f), use
```
     t=(D²−1)/(l+sqrt(1−f)),       X=P+(U+V−2P)t/(2l).
```
This is the bisector intersection at distance t from P; the other
is farther than one. At least one such junction is occupied, so
m≤sqrt(D²−1/4)−sqrt(3)/2<1/2, by monotonicity of t in d. Hence
m≤50(D−1)/43 as in
[1465](../n19-h9-six-centers-one-vacancy-p6-all-spokes-excluded-1465/theorem.md).

Use the seven low lengths m=d₀<...<d₆ below d₇=1. The factor-two
bound of 1430 gives m≥1/128. In either chart, clip every tested
nondiameter, noncontact square to [m²,1] using the enclosing lower
endpoint for m². List the intervals known to be low. Start an upper
bound U on d₀² at the least of the upper endpoints for m² and all
listed squares. Six times replace U by the minimum of 1, 4U and
all b from listed [a,b] with a>U. This bounds the next squared
rank because any such interval must represent a larger rank.
Reject if 4U<1 at the end or some listed lower endpoint exceeds U.

## Ordinary chart

In `ordinary.cpp` mode 0 means 13 marked; mode 1 means 04 marked.
Use D,a,q,c with P₀=(0,0), P₁=(q,0), and
```
 dir(u)=(1−2u²,2u sqrt(1−u²)),    A=dir(a),
 h=(q²+D²−1)/(2Dq),              F=(h,sqrt(1−h²)).
 mode 0: B=F,       R=dir(c).
 mode 1: B=dir(c),  R=F.
 P₂=D A,    P₃=D B,    P₄=P₁+D(−R_x,R_y).
```
The rays 02,03 make acute angles above the positive horizontal
since 12,13≤1<D. Likewise 14 makes an acute angle above the
negative horizontal since 04≤1. Thus a,c are the corresponding
half-angle sines; h is the marked cosine by the cosine rule.
Require h in [0,1], B_y≥A_y and A_x≥B_x by convex order.
Take the three retained X_i for 0≤i≤3, using X₀=(q/2,sqrt(1−q²/4))
if retained. Extend by z=05/(2D):
```
              P₅=2z²P₂+2z sqrt(1−z²) J(P₂).
```
Indeed at P₂ the ray to 5 precedes that to 0 and both have
length D. Add X₅,X₄. The slots are P₀,...,P₄ in 0,...,4,
X₀,...,X₃ in 5,...,8 excluding 5+g, and P₅,X₅,X₄ in 9,10,11.
Check all pairs except the four diameters and ten junction
contacts, listing every tested square as low except that center
pairs are listed only when their upper endpoints are below one.
There are at most 41 entries. Use the rank check both before and
after extension.

## Sole-mark mirror chart

In `sole.cpp` use g=0 and omit P₁ entirely. Set x=23 and
```
 P₂=(−x/2,0),    P₃=(x/2,0),    P₀=(0,sqrt(D²−x²/4)).
```
P₅ and T have interchanged distances D,1 to P₂,P₃, and both
are above 23. Indeed T3 crosses 02, so T lies on the open hull
chain from 0 to 2, hence not between 2 and 3. They are reflections
across the perpendicular bisector of 23:
```
 a=(D²−1)/(2x),    y=sqrt(D²−(a+x/2)²),
 T=(−a,y),         P₅=(a,y).
```
Since T5≤1, use m/2≤a≤1/2. At T the ray to 4 follows that to
3 with angle below π by strict convexity. Since T4=1, T3=D,
34≤1, the cosine is at least D/2. Thus with u=(P₃−T)/D and
half-angle sine w in [0,1/2],
```
              P₄=T+(1−2w²)u+2w sqrt(1−w²) J(u).
```
The slots are P₀,T,P₂,P₃,P₄,P₅ then X₂,X₃,X₄,X₅. Omit 02,03,
25,T3 at D and T2,T4,35 and the eight junction contacts at one.
All other pairs are low, except T0,T5 which are listed as low
only if certified below one. In particular T is a noncenter,
so no junction in I is at unit distance from it.

## Replay

Use D in [1,1.415], q,x in [1/128,1], ordinary half-angle sines
in [0,.708], z in [1/512,1/2], and w as above. Decimal upper
endpoints round down safely since D≤sqrt(2) and sin(45°)<.7072.
Clip f to [0,1/4], t to [m,1] and normalized perpendicular
components to [−1,1]. Both programs use dyadic endpoints in
units 2^(−34), signed 128-bit products, positive denominators
and corrected integer square-root seeds on the nonnegative part.

Bisect all four ordinary primary variables simultaneously to
depth ten from zero. At depth j≥7 try z by bisection to depth
j+1; only failure of every z trial rejects on extension. Bisect
the three sole-mark variables D,x,w simultaneously to depth
sixteen. All children are closed.

Run with Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 ordinary.cpp -o ordinary
g++ -std=c++20 -O3 sole.cpp -o sole
(python3 -B masks.py && ./ordinary && ./sole) | diff -u replay.txt -
```
The eight ordinary charts close in 26,208,923 primary leaves and
the sole-mark chart in 420,617 leaves, none unresolved. No extra
site-count test is used. This excludes five occupied junctions.
