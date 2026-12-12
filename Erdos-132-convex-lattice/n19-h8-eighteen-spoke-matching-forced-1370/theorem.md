# Unsupported nonmatching exclusion at eighteen spokes

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting for Erdős–Pach #132, suppose all eight
strict hull vertices are diameter-active and exactly eighteen
spokes join them to the other eleven sites at the second-largest
length. Then **the diameter graph is a matching**.

The [fully supported case](../n19-h8-eighteen-spoke-supported-matching-1362/theorem.md)
is already known. Here we rule out a nonmatching with one
unsupported site; no bound on the number of second-length
pairs among the hull vertices is needed. This does not exclude
the matching or fewer spokes.

## Counts and arcs

Assume a nonmatching with an unsupported site. Use the notation
and conclusions of the [four-neighbor bound](../n19-h8-eighteen-spoke-unsupported-minimum-degree-1368/theorem.md).
Thus H consists of eight strict vertices, J of ten supported
sites (eight junctions and two singles), and Z is the unique
unsupported site. At most four minimum pairs touch Z. With
second length 1, diameter D, minimum m, and p=D²−1 we have
```
       m<.315,    D≤1+m,    p>sqrt(3)m+m².
```
The diameter graph is a union of k paths without isolates,
1≤k≤3. Call the 8−2k internal vertices pivots. At a pivot P
write A,F for its two partners, consecutive in hull order,
and put h=AF<1 and β=angle APF=2 asin(h/(2D)).
The junction of A,F is the unique point of their two unit
disks nearest P: it uniquely maximizes projection toward P
on the perpendicular bisector axis, as in
[1337](../n19-h9-two-second-pair-unsupported-excluded-1337/theorem.md).
Its distance from P is
```
         w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4) ≥ m.
```
Call a pivot ordinary if w(h)=m, exceptional otherwise.
Since w strictly increases, ordinary pivots have a common
least h whenever they exist; each has one minimum to J and
an exceptional pivot has none.

All minima within J are consecutive sides by the
[normal test of 1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md):
the supporting unit normals differ by at most D+m<sqrt(3).
There are ten such slots on the eight circular arcs of the
unit disk intersection K. Let L count the slots not at m.
For b(x)=2 asin(x/2), total turning of K gives
```
        sum over eight H sides b(length)
      + sum over ten J sides b(length) = 2π.                 (1)
```
The first sum is the changes of normal at the eight occupied
junctions, the second the arcs split at the two singles. In
particular b(x)≥x. Each pivot flank h is a different hull
side since two pivots sharing a flank would give a diameter
four-cycle.

Use the local minimum conclusions of 1337 and
[1355](../n19-h8-eight-active-nineteen-spoke-matching-1355/theorem.md).
They use the strict gap above, m<.35, full junction occupancy
and the same degree and crossing facts, not the number of
singles. In detail:

* Each hull minimum joins ends of an isolated three-vertex
  path. The normal and common-junction calculation in 1325
  applies since 1+m/D<sqrt(3) and p>mD.
* Any hull vertex has at most one minimum to J, by the open
  30-degree half-angle cone about a diameter ray. Two vertices
  with the same diameter partner cannot use the same site,
  by the same strict cone at that site.
* A degree-one endpoint A with a minimum Y in J must use
  a single. If its partner is P, the only possible support
  of Y is P or the other diameter neighbor F of P, by the
  disk margin test of 1355. They cannot both support Y as
  they are not consecutive. In the second case the F arc
  starts or ends at the occupied AF junction X. Since
  AX=1, AY=m, the at most two consecutive slots from X
  to Y on that arc cannot all have length m: 3m<1.
  Thus this second choice costs a lost slot.

Let E count endpoint minima to J. Then E≤2+L: a single can
serve endpoints only in its own path component, hence at most
two. If shared, the two could not both use the first choice
of support, as they would have the same diameter partner.
Each shared single therefore costs a lost slot; different
shared singles concern distinct components and charge arcs
at different centers. For paths of order two or three sharing
is impossible, so if all paths have these orders E≤2.

Write q for the number of minimum pairs in H and a for the
number of exceptions. At least twenty minimum pairs are needed.
Splitting off all pairs touching Z gives
```
      20 ≤ 4 + (10−L) + q + (8−2k−a) + E.                    (2)
```

## Removing hull minima

If k=3 the path orders are 4,2,2 or 3,3,2. By (2) and the
endpoint bounds the only possibility is 3,3,2 with both triples
giving hull minima and L=0. This violates the arc loss of
1325, as follows. For m≥1/4 at least one triple has a pivot P with a
neighboring hull side at most .98: otherwise at least three
distinct sides exceed .98, and the right side of
(1) would exceed 3(.98)+15/4>2π. For m<1/4 no such bound is
needed. To spell out the choice with the singles, if either
pivot arc has no single then its endpoint chord already exceeds
m by the margin proof of 1337 (it uses D≤1+m and m<.35). Thus
both arcs must have one single each. For m≥1/4 choose the
pivot just found; for m<1/4 choose either. The analytic and
scalar test of 1325 then shows that arc has angle greater
than 4 asin(m/2), too large for its two slots to have length
m. Indeed its other neighboring hull side is below 1,
m<.315, and D²≥1+2m sqrt(1−m²/4)+m² by m≤w(m).
These are exactly the inputs to that scalar test; the only
change is the preceding derivation of the .98 bound when
needed. This excludes k=3.

If k=2 and q>0 the path orders must be 3,5. At the triple
pivot h=m. Every other pivot has h>m, since the ends of
its flank do not constitute another isolated triple. Thus only
one pivot at most is ordinary. With q=1 and E≤2+L, (2)
fails. A single eight-vertex path cannot give a hull minimum.
Therefore q=0 throughout what follows.

## A locally maximal pivot needs extra room

For k=2, (2) forces all four pivots ordinary. For k=1 there
are six pivots, at least four ordinary. In either case two
adjacent pivots in a path are ordinary: for k=2 some path
has at least four vertices, and on a six-vertex run at most
three indices are pairwise nonconsecutive. Denote the
ordinary flank by h₀ and its angle by β₀. The three-step
chord across the adjacent turns has square
D²−2h₀² cos β₀ by (3) of 1337 (the disjoint diameters cross).
It is a nondiameter since the component is a path. Hence
```
   sqrt(3)m + m² < p ≤ 2h₀²(1−h₀²/(2D²)).                    (3)
```

For any pivot whose h is at least those of its adjacent
pivots along the path, the angle of its unit arc is at least
```
       f(h) = 4 asin(h/(2D)) − 2 asin(h/2).                  (4)
```
Indeed start with the two rays PA,PF at angle β. On the
A side, if A has a second diameter partner B, the junction
of P,B is on P's arc and the ray to it differs from PA by
δ(PB)=asin(PB/2)−asin(PB/(2D)), by the two right triangles
at the midpoint of PB. These use the near intersection on
A's side, since the other would exceed unit distance from A.
Here PB is the flank at A. If A is an endpoint, the point
at unit distance from P on PA lies on P's arc: it lies inside
the unit disk of every other center outside A,F,P by convexity
on PA, is at distance D−1 from A, and its squared distance
from F is (D−1)²+h²/D<1 since D≤1.315. The same choices
work for F. The angular separation of the two chosen points
is at least β−2δ(h) by monotonicity of δ and the local
maximality assumption, proving (4). This argument permits
one or both adjacent path vertices to be endpoints.

In fact f(h)>b(m). Here are rational estimates to check
the strictness. For 0<h<1, f increases: its derivative is
2/sqrt(D²−h²/4)−1/sqrt(1−h²/4)>0. First h₀>.93 sqrt(m)
by (3). If m≥.24, then h₀>1.03 sqrt(m), since substitution
back into (3) gives
```
 h₀²/m > (1.732+m)/(2(1−m(1.732+m)/(4(1+m)²))) > 1.03²
```
(the middle expression increases, so check at .24).
Now at least four distinct hull sides have that lower
bound, so 4(1.03)sqrt(m)+14m<2π by (1), giving m<.292.
Use (c,u)=(.93,.24) for m<.24 and (1.03,.292) otherwise.
Set x=c sqrt(m)<.56. On [0,.28] the derivative of asin
is at most 1.05, and on [0,.146] at most 1.013. Thus f(h)≥f(x), and
```
 f(x) = 2 asin(x/(2D)) − 2[asin(x/2)−asin(x/(2D))]
      ≥ x/D − 1.05 x(1−1/D)
      ≥ x(1−1.05u)/(1+u) > 1.013 m ≥ b(m).
```
The strict inequality is c(1−1.05u)/(1+u)>1.013 sqrt(u)
for each displayed rational pair, checked by squaring.

A weak local maximum (including ties) therefore needs at
least one single on its arc or at least one lost slot there.

## Finishing the path count

For k=2 all four pivots are local maxima. At least two have
no singles on their arcs and cost a lost slot each. These
are **additional** to the losses used in E≤2+L, since those
are on arcs containing shared singles. Thus E≤2+L−2, contrary
to (2).

For k=1 the endpoints of the eight-vertex path have disjoint
possible supports, so E≤2. By (2), a+L≤2. The six pivots
in order have at least 6−2a local maxima: every nonmaximum
is adjacent to a strictly larger, hence exceptional, pivot.
For a=0 or 1 this is more than 2+L, impossible since only
two singles are available. Thus a=2, L=0 and E=2. The two
singles must support the two endpoint minima, and neither
can use a secondary support because L=0. They are therefore
on the arcs of pivots 1 and 6 in path order. Each index
2 through 5 must be adjacent to a strictly larger exceptional
pivot. Only exceptions at 3 and 4 could cover all four
indices: each must cover two of them, by its immediate
neighbors. But then the larger of those two exceptions
(or either on equality) is itself a local maximum. This
final contradiction proves the theorem.

