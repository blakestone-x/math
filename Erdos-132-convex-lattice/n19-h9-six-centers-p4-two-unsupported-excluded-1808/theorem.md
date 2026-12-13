# Both four-vertex paths require full support

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
suppose exactly six hull vertices have a second-length contact
to a nonvertex. Number these centers cyclically 0,…,5.
For either of the following **induced** center diameter graphs,
all ten nonvertices have such contacts:
```
              I   01,02,15          II   02,03,13 .
```
More precisely the seven second-length hull pairs and three
doubly supported nonvertices are forced, the latter on
successive-center slots 2,3,4 in I and 3,4,5 in II. Here slot
i uses centers i,i+1 modulo six. Neither graph is excluded
by this theorem.

Use [1805](../n19-h9-six-centers-p4-one-unsupported-excluded-1805/theorem.md),
including its setup and gaps, and now **normalize the diameter
to one**, writing d for the second length and low for below d.
We have d>5/6. There are seven low lengths, each followed by
a length (up to d) at most twice as large by the rich-length
bound [1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
In particular the minimum m is at least d/128. By 1805 there
are seven second-length hull pairs; either there are three
doubles and no unsupported nonvertices, or five doubles and
two unsupported. The former gives precisely the listed
occupancies: the gap 0 in I or 1 in II is vacant, and both
pivot flanks must also be vacant by the strict-gap argument
there. Suppose henceforth that there are five doubles, one
in every slot except that first vacancy.

## The four-diameter-endpoint frame

Use clockwise order in the following table (kind=0,1).
```
       centers 0 to 5        diameter edges      vacant
 I     B A P H J Q            BA BP AQ              BA
 II    B Q P A H J            BA BP AQ              QP
```
Thus each of H,J is an isolate with a noncenter diameter
partner in the indicated open gap, by 1805. Among center
pairs the only possible second-length marks are
```
         I      PQ  BH  AJ
         II     PQ  QH  PJ .
```
Indeed the flanks AP,BQ are low by 1805. For the other
exclusions use the strict diagonal sum: a marked pair
disjoint and noncrossing with a diameter requires both
diagonals of the quadrilateral to be diameters. In I, compare
PH,QH,HJ with BA; in II compare AH with BP, BH with AQ,
and HJ with BA. In each comparison a diagonal incident to an isolate
is not a diameter. To exclude AH in I, PH in II, use a diameter from J to
its partner in the indicated gap: these pairs are nested with
that diameter, yet AJ or PJ respectively is not a diameter.
Reflect, exchanging B with A, P with Q and H with J, for
the other side.

Let p=1−d², f=AP, g=BQ. By the same reflection take f≤g.
Put l(a)=√(1−a²/4). Let X,Z be the occupied flank junctions
at AP,BQ respectively and write w=BX, v=AZ. They are the
nearer intersections from their pivots, since the further
ones are more than d away. Then
```
     w = l(f)−√(d²−f²/4) = p/(l(f)+√(d²−f²/4)),
     v = l(g)−√(d²−g²/4) = p/(l(g)+√(d²−g²/4)).
```
With σ=−1 in I and +1 in II, use
```
 B=(0,0),  A=(1,0),   P=(1−f²/2, σ f l(f)), Q=(g²/2, σ g l(g)),
 X=w(l(f),σ f/2),     Z=A+v(−l(g),σ g/2).
```
These follow by subtracting squares, with P,Q both below BA
in I and both above in II. The two junctions are on the
perpendicular bisectors through the corresponding pivots.
Put c=l(f)l(g)−fg/4, s=(f l(g)+g l(f))/2. The primary lows
are f,g,w,v and the three lengths with squares
```
 XZ²=1−2p+2wv c,  PZ²=f²+v²−2fv s,  QX²=g²+w²−2gw s.
```
Check PQ²=1−2fg c against d²; when strictly below, add it
to the low list. Here and below all unshared nonvertex
distances are low: each junction has exactly its two supports
and no pair of nonvertices is at the second length.

## The two turns and the common box

For each side take the following junction U, center O,
isolate L and its possible marked neighbor K.
```
                side 0           side 1
              U O L K           U O L K
      I       X P H B           Z Q J A
      II      X A H Q           Z B J P
```
Let R be the actual junction of O,L. Put r=UR/d, t=OL/d,
both in [1/128,1]. If T(V,b)=(1−b²/2)V+b l(b) rot(V),
where rot is counterclockwise quarter-turn, then
```
      R=O+T(U−O,ε r),     L=R+T(O−R,ε t)
```
with ε=−1 on side 0, +1 on side 1. Indeed in clockwise
center order on side 0, U starts the short O arc and R
ends it. At R the outward normals R−O,R−L also turn
clockwise by less than π. This is the disk order used
in 1805, with no need to assume that the arc has no other
sites. On side 1 the order is reversed. The C++ uses H
for the current isolate L on either side.

Add as low the distances from R to X,Z and to the three
of B,A,P,Q other than O, using UR²=d²r². Add from L the
distances to X,Z and the three of B,A,P,Q other than K,
using OL²=d²t². Check LK²≤d², including LK as low if
strictly below. These are all the additional constraints.

The key is that at least **one** side must give an isolate
outside the fixed box
```
               [511,513]/1024 × [−643,−641]/1024.
```
Its diagonal 2√2/1024 is smaller than d/128 ≤ m, whereas
H and J are distinct. The code therefore tries both sides
and requires **only one** outside extension. It excludes
a primary box only when neither side can extend outside,
or the primary bounds themselves fail. The occupied HJ
junction never needs to be measured.

## Exact certificate

Run with assertions on:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks | diff -u replay.txt -
```
Use closed dyadic intervals in units of 2⁻³⁴, outward widened
products and reciprocals and integer-corrected roots. Primary
ranges are f,g in [1/256,1], p from 1/256 to the dyadic
floor of .31. Indeed p<11/36 and p=w(l(f)+√(d²−f²/4))>m
since f≤d and d>5/6; m≥d/128>1/256. The floor still exceeds
11/36. Bisect the three parameters simultaneously through
depth 13. At depth i≥5 try the two side searches on r and
then t through i+1 halvings each, using closed children and
including both endpoints. Discard a wholly in-box isolate
interval only at the terminal t step and only for i≥10.
An unresolved extension permits primary subdivision, never
rejection.

The low-square test intersects each interval with the
outward range [max(1/65536,d²/16384),d²]. The smallest upper
endpoint bounds the least low square. Given an upper bound
u on the current rank, four times u bounds the next by
the factor-two property. Each measured interval with lower
endpoint strictly above u also bounds the next rank from
above by its upper endpoint. Take the least of these bounds
and the upper endpoint of d². After seven ranks all measured
lows must fit below or at this value, and four times it
must reach d². This rule needs no completeness of the
measured low list. The receipt gives open, direct bound
and failed-extension leaves; both open counts are zero.
