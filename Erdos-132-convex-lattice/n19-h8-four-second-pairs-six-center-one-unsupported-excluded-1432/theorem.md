# One unsupported site at four marks requires at least seven centers

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting for Erdős–Pach #132, suppose all eight
strict hull vertices H are diameter-active and four pairs in H
have the second length. If exactly one of the eleven remaining
sites has no contact to H at this length, at least seven hull
vertices have such contacts.

Normalize the second length to one and call the four unit hull
pairs marks. By [1413](../n19-h8-four-second-pairs-seventeen-spokes-excluded-1413/theorem.md)
there are sixteen unit pairs from H to the other sites. With
one unsupported site Z, the ten supported sites J consist of
six occupied junctions and four singles. We exclude just the
six-center case (all six junctions occupied); cases with more
centers or full support are not excluded here.

Write D for the diameter, m for the minimum. Each length other
than D occurs at least twenty times. There are seven low lengths,
those below one. By the [factor-two bound](../n19-h7-four-pair-final-full-flanks-1318/theorem.md)
they are at least 1/128 and consecutive ratios through one
are at most two.

## Graphs with all junctions occupied

Let C denote the six centers in H with unit contacts off H.
As in [1401](../n19-h8-three-second-pairs-fully-supported-12-labels-1401/theorem.md)
and 1413, J is strictly convex in boundary order on the intersection
K of the unit disks at C. All six positive short arcs appear in
center order. All six junctions are occupied, with exactly their
two supports; all other distances from them to the centers and
all mutual junction distances are low. The remaining four sites
of J are singles on open arcs. Every distance touching J or Z
is at most one.

The graph reduction of 1401 and the four-mark check of 1413
depend only on these center and junction properties, not on the
number of singles. Specifically label H cyclically with omitted
vertices 0,u where 1≤u≤4. Generate diameter graphs with disjoint
edges crossing, every vertex having a center partner by omitted
disk containment, at most two center partners at any vertex,
and no intermediate diameter neighbor in C by the fan bound.
The resulting 133 graphs have two disjoint diameters on C
inducing no other diameter on their ends. Thus D≤sqrt(2)
by the vector sum bound of 1401. The same missing-disk
projection applies: every diameter partner of an omitted
vertex must have two center partners, else a unit projection
lies in K but outside the omitted disk. This leaves 19 graphs.
The two omitted vertices are leaves intermediate among their
partners' diameter rays. Pivots have two center partners;
those two form a consecutive center pair, the flank.

For disjoint noncrossing marks require a diameter diagonal,
and for a mark and a diameter two diameter diagonals, by
strict diagonal sum. The resulting graph/mark counts on the
six-center path types are 60 on P6, 20 on P4+P2 and 3 on
P3+P3. There is always an unmarked flank. In particular
```
 w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4),    m<w(1)≤1.16(D−1).
```
Indeed every pivot is at distance w(h) from its occupied
flank junction, the unique nearest point of the two disks
by axial projection as in 1401. The last bound follows by
rationalization. Importantly, neither interval proof below
assumes D−1≤m.

## A six-vertex diameter path

We give a local rank obstruction independent of the mark
placement. Write v₀,...,v₅ in path order and βᵢ for the
angle at vᵢ between its diameter partners (1≤i≤4).
Reflect so that v₀,v₁,v₂ are counterclockwise. All directed
path turns are then π−βᵢ: in any three-step subpath the two
outer diameters cross, putting the two outer endpoints on
the same side of the middle line, so consecutive turns have
the same sign. In counterclockwise center order the vertices
are
```
                   0,5,3,1,4,2.
```
Indeed the required flank sides give the chains 0,2,4 and
1,3,5; the closing sides cannot be diameters, forcing 05
and 14, and orientation fixes the reversal.

Use five coordinates D in [1,1.42] and tᵢ=2 sin(βᵢ/2)
in [0,1], since hᵢ=Dtᵢ is a nondiameter distance.
Set lᵢ=sqrt(1−tᵢ²/4). With R the positive quarter-turn,
an incoming unit direction u advances to
```
             (tᵢ²/2−1)u + tᵢ lᵢ R(u).
```
Thus we can calculate in a fresh orthonormal frame at any
vertex, walking by D times the edge directions. The flank
junction at vᵢ has displacement
```
             w(hᵢ)(−lᵢ u + (tᵢ/2) R(u))
```
from vᵢ by the bisector formula. In the frame of its
*outgoing* edge that displacement has coordinates
w(hᵢ)(lᵢ,tᵢ/2). In the same frame vᵢ₋₁ has displacement
D(1−tᵢ²/2,tᵢ lᵢ).

For tighter intervals the squared three-step chord with
turns i,j=i+1 is evaluated as
```
        D²(1+tᵢ²tⱼ²/2−2tᵢtⱼlᵢlⱼ).
```
This is the squared norm of the three successive edge
vectors summed. A four-step chord with turns i,i+1,i+2
is the sum of two flank vectors of lengths hᵢ,hᵢ₊₂ with
cosine of included direction difference
cos((βᵢ+2βᵢ₊₁+βᵢ₊₂)/2), evaluated by angle addition.
All ten nonedge center lengths are at most one. Include such
a squared interval in the low list whenever its upper end
is strictly below one.

For 05 and 14 use the additional junction formula, writing
r=vⱼ−vᵢ for the displayed directed side and s=|r|:
```
              vᵢ + r/2 + sqrt(1−s²/4) R(r/s).
```
It is the inward intersection: an outward junction would
confine the centers to the small unit circular cap of diameter
s≤1, impossible, as in [1403](../n19-h8-three-second-pairs-fully-supported-excluded-1403/theorem.md).

Include all 24 squared junction-to-nonsupporting-center
distances and all mutual junction distances except that
between the two additional junctions. To see the indexing
in `path.cpp`, for the four flank junctions start at vᵢ
for i=0,...,3 and walk forward. Distances to the two
supporting vertices are omitted, and the four distances
w(hᵢ) to their own pivots are evaluated directly. In each
additional-junction calculation walk from its first center
to v₅; for side 14 include the preceding center v₀ and
flank junction at v₁ by the outgoing-frame formulas above.
The interval for m² uses also the upper bounds w(hᵢ)².
The rank test below rejects all 764,970 leaves of this
five-variable calculation.

## Two three-vertex paths

The three rows have exactly the same dictionary and
four-mark pattern as the last section of 1413:
```
   omitted        A B P F G U
     0,1          2 3 4 5 6 7
     0,1          7 6 5 4 3 2
     0,3          4 5 6 7 1 2
```
in receipt order, with cyclic orientation chosen as needed.
Here AP=PU=BF=BG=D, AF=BP=BU=PG=1. The other seven
center distances are low. Use the unchanged coordinates
and six inward junctions of that proof: B=(0,0), P=(1,0),
a=BA, p=D²−1, V(t)=((t²−p)/2,sqrt(t²−((t²−p)/2)²)),
A=V(a), U=V(1), G reflected from U across x=1/2, and
```
      F=h A/a − sqrt(D²−h²) R(A/a),      h=(p+a²)/(2a).
```
The signs are forced by center order and the two distances
from F to B,A, as in 1413. In particular UG=p.

The earlier mixed-minimum and eleven-site estimates are
**not** assumed. Instead `pair.cpp` starts on the larger
[1,1.42] × [1/128,1] for D,a, drops the lower bound
(D−1)² for low squared lengths, and tests the same seven
low center lengths, 24 junction-to-nonsupport lengths, 15
junction pairs and m². All 2,750 leaves close.

### Arithmetic of the two rank checks

Use closed intervals with endpoints on the 2⁻³⁴ grid,
integer outward operations, signed 128-bit products, positive
reciprocal division and integer correction of root seeds.
Intersect squared low lengths with [1/128²,1], and where
used intersect unit-vector components with [−1,1].
The P3+P3 calculation uses the same coordinate, sign and
orientation cuts as 1413. The m² upper bound in both
calculations is [1.16(D−1)]², further reduced in the
path test as noted above.

The two-direction disjoint-interval scan of 1403 takes
successively separated intervals first by increasing right
endpoint, then separately by decreasing left endpoint.
The q-th increasing selection contains rank at least q and
has right endpoint at least 4^(−(8−q)) by the factor-two
bound up to one. The z-th decreasing selection contains
rank at most 8−z and has left endpoint at most 4^(7−z)
times the upper bound for m². More than seven selections
are impossible. Each undecided box bisects cyclically,
keeping both midpoint copies, to at most nine cuts per
coordinate on P6 or twelve on P3+P3. The columns are
range/order, orientation, rank and unresolved counts.

## A four-vertex path and an isolated edge

Here three disjoint diameters induce at most four on
their ends. The three-direction estimate used in 1401
gives D<1.19656 and m<w(1)<.22107. Write
b(x)=2 asin(x/2). Apply the cone, projection and
unsupported-site rules of
[1423](../n19-h8-four-second-pairs-seven-center-two-unsupported-excluded-1423/theorem.md).
We specify their inputs to avoid relying on the count
of centers there:

* There is no diameter on a center side, triangle or
  four-cycle. The strict gap m<w(1) gives at most one
  mixed minimum per hull vertex. Hull minima are hinges
  (sides with the same singleton diameter neighborhood),
  at most two by the graph check. All flanks are occupied.
  A pivot has a mixed minimum only to its own junction.
* For a leaf, a mixed minimum uses a single on its
  partner's arc or Z. Distinct leaves cannot share.
  Indeed their unit projections from their partners
  are within m/(2 sqrt(D)) of their mixed neighbors,
  as in (3) of 1423. The short normal turn argument
  there excludes alternative support, and the sharing
  test requires distinct partners of sharing leaves to
  form a diameter. Such centers are nonconsecutive here
  too, hence at least two occupied junctions intervene.
  The proof uses only the unique partner of each leaf,
  even if a pivot has several omitted leaf partners.
* Minima within J are sides by the normal bound
  D+m<sqrt(3). At least one of the ten sides is longer
  than m: per(K)>2.46 by the difference-polygon bound
  of 1401, while 10b(m)<2.44. By the
  [1406](../n19-h8-three-second-pairs-seven-center-one-unsupported-excluded-1406/theorem.md)
  angular cell bound, Z has at most three minimum neighbors
  in J, at most two if it has a hull minimum neighbor,
  since D+2m<sqrt(3) and the same strict gap holds.

Let k be the hull minimum count, r the number of hull
vertices without mixed minima, L the number of J-sides
longer than m, ε the indicator of Z having a mixed
minimum. We have
```
     20 ≤ k+(8−r)+(10−L)+(3−ε),      r+L+ε ≤ k+1 ≤ 3.
```
Six leaves have only four singles and possibly Z to use,
so r+ε≥2. Since L≥1, equality holds throughout:
**k=2, L=1, both pivots mixed and every single used.**
Indeed unmixed leaves alone contribute at least 2−ε to r.

For a pivot with at most one single, the arc has a lost
side by rule 3 in 1423. Its center partners are one leaf
and the other mixed pivot with equal flank; any additional
omitted leaves do not affect that span estimate. The two
pivot arcs cannot both lose. Choose a pivot P whose
arc does not lose; it has at least two singles, all assigned
to leaves of P. No two of these leaves can form a hinge
at m: by 1401 a minimum between the corresponding singles
would force w(m)=m by the rhombus argument, whereas here
both mixed pivot flanks are longer than m (they are not
hinges), giving w(m)<m. The singles corresponding to a
minimum hinge are necessarily consecutive: their rays
differ by less than 4 asin(m/2) by that same argument.

The two omitted leaves are intermediate in their fans.
At either pivot the fan consists of one center leaf and
the omitted leaves there, together in radial order on
one side of its other center partner. Consecutive leaves
within these lists are potential hinges, verified also
by the checker. There are two such pairs in total, so
both are actual minima. Therefore P has three leaves
A,T,F in order, AT=TF=m, with only the two outer ones
assigned singles. Those two singles X,Y and the two
junction endpoints U,V of this arc are consecutive in
the order U,X,Y,V and spaced by the angle b=b(m).

### Eight low lengths in the last fan

Set θ=2 asin(m/(2D)). Use polar angles around P with
the three leaves at radius D and angles −θ,0,θ.
Then b/2<θ<b: the lower inequality follows from
D<2 cos(b/4). The two singles at radius one have the
same unsigned displacement ρ from their corresponding
leaf rays by equal lengths AX=FY=m. In fact ρ<θ/2:
the angle at X in APX is greater than 150 degrees
by D²>1+sqrt(3)m+m², and the sine law gives
sin ρ<m/(2D) with ρ acute, similarly at Y.
Thus the ray order agrees, and since their mutual
angular distance is b<2θ they must both move inward.
Their angles are −b/2,b/2, with U,V at −3b/2,3b/2.

The five pairs AX, TX, AU, AY, TU have the same two
radii and strictly increasing angular separations
```
      θ−b/2,   b/2,   3b/2−θ,   θ+b/2,   3b/2.
```
Three more lengths, UY, AF, UV, are respectively
```
     2m sqrt(1−m²/4),   2m sqrt(1−m²/(4D²)),   m(3−m²).
```
They strictly increase and are below one. Moreover
TU²=(D−1)²+4D sin²(3b/4)≤(1+9D/4)m²<UY²,
using D−1≤m from a mixed minimum and sin(3b/4)≤
(3/2)sin(b/2). Thus all eight are distinct and low,
impossible. This completes the proof.

## Replay

Run with Python and C++ assertions enabled:
```sh
g++ -std=c++20 -O3 path.cpp -o path
g++ -std=c++20 -O3 pair.cpp -o pair
(python3 verify.py && ./path && ./pair) | diff -u receipt.txt -
```
