# Six centers need at least six unit hull pairs

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
suppose exactly six hull vertices have second-length contacts
to nonvertices. Normalize that length to one. Write e for
the number of unit hull pairs, t for the number of unsupported
nonvertices (no unit contact), and j for the number of
nonvertices with two contacts. Then
```
      e = 6 or 7,       t=0 implies j≤4.
```
Of the three possible cyclic **induced center** diameter graphs
in [1821](../n19-h9-six-centers-two-disjoint-diameters-1821/theorem.md),
the types 02,14 and 03,14 moreover satisfy
```
      j≤4,     D²−1 ≤ m²+√3 m ,
```
where D is the diameter and m the minimum. The latter assertions
are not claimed for 02,13. These are necessary conditions,
not a closure.

## Vacancies and the strict gap

Use the setup of [1805](../n19-h9-six-centers-p4-one-unsupported-excluded-1805/theorem.md)
before its path-specific arguments. In particular the six
centers C are active (diameter endpoints), at most one hull
vertex is inactive, D<6/5, the seven lengths λ₁<⋯<λ₇ below
one are called low, and
```
                   10−e+t ≤ j,        e≤7.
```
All pairs from nonvertices to other nonvertices and to
noncenter hull vertices are low. Each double uses a different
slot, a junction of successive centers' unit disks. Each
isolated center has a diameter partner outside C, so the slot
containing that partner in its open hull chain is vacant by
[1644](../n19-h9-matching-outside-fan-1644/theorem.md).
Indeed the partner sector is empty, D<√2, every center
arc including its endpoints has a nonvertex witness, and
every noncenter hull vertex is strictly within one of
each nonvertex. In particular j≤5.

In type 02,14, the partners of 3 are in the open center
gap from 0 to 1, those of 5 between 1 and 2, by crossing
both diameters. In 03,14 the partners of 2 are in the
open chain from 4 through 5 to 0, those of 5 in the open
chain from 1 through 2 to 3. Thus in both types there
are two distinct vacancies, giving j≤4 and t≤1.

If D²−1>m²+√3 m then
[1725](../n19-h9-six-centers-strict-gap-needs-unsupported-1725/theorem.md)
requires t≥1. In these last two types we would have t=1,
so apply the minimum budget of
[1795](../n19-h9-six-centers-separated-isolates-path-excluded-1795/theorem.md).
Here F consists of all f active vertices without a diameter
partner in C. The budget gives f≤h+k, where h counts
hull sides in F whose ends have identical singleton diameter
neighborhoods, and k counts the analogous sides in the active
complement of F plus the number of inactive hull vertices.
The two isolates lie in distinct path components of the h
sides (including isolated vertices), so h≤f−2. The other
four centers and one partner for each isolate are six
distinct vertices outside F, no two having identical
singleton partner sets: for the four centers such partners
must be their four different mates, and for the two extra
vertices they must be the two different isolates. Only
the third noncenter could add a side counted in k, at most
one, or be inactive. Thus k≤1, a contradiction.

## Five doubles under full support

Suppose t=0 and j=5. Then 1725 gives the weak inequality
D²−1≤m²+√3 m. Only 02,13 remains. The two isolates 4,5
have their partners in the open center gap from 1 to 2,
by crossing both indicated diameters. This is the sole
vacant slot.

Use **new counterclockwise numbering** starting with old
center 2: the centers now read 0 through 5, with diameters
04,15 and isolates 2,3. All five transitions 01 through
45 are occupied. Each of 12,23,34 is low: a unit pair of
the first two kinds against 04, or of the last against 15,
would require both diagonals to be diameters by strict
diagonal sum, contrary to the induced graph. No such
transition can have a common diameter partner: at separation
x<1 the closer unit intersection is at distance
```
         √(D²−x²/4)−√(1−x²/4) < √(D²−1/4)−√3/2 ≤ m
```
from that partner, while the farther is over one away.

Choose a diameter partner 6 of 2 and 7 of 3. They are
distinct by the preceding test and occur in order 6,7 by
crossing. These eight vertices **induce a matching**.
Indeed besides 04,15,26,37, crossing with all disjoint
edges permits only 16,27,36,47 among pairs not internal
to C: on a cyclic octagon a new edge must have step at
least three, since a shorter open chain cannot hold one
end of each disjoint matching edge. Each extra would give
a common diameter partner at 12,23 or 34, impossible.
There is no restriction here on extra diameters to the
omitted ninth hull vertex.

## The middle transition cannot occur

We detail the rank argument for this induced octagon.
Use the rank budgets of [1783](../n19-h9-five-centers-pure-matching-three-doubles-1783/theorem.md)
and the virtual-transition rules and cap argument of
[1787](../n19-h9-five-consecutive-matching-centers-excluded-1787/theorem.md),
not their five-center conclusions. The unit disk intersection
at these eight vertices has positive arcs in their order:
every matching partner lies in the other seven disks and
outside its own mate's disk, and the intersection has
interior as it contains the ten nonvertices. Interpolating
to an interior point gives a positive arc. As in
[1794](../matched-octagon-three-junction-mark-cap-1794/theorem.md),
each transition has exactly two supports. All nonvertices
lie on this boundary in strict convex position, since their
unit supports are among 0,…,5. The omitted vertex has
no role. Specifically the local comparisons of 1787 use
only the induced matching and these nonvertex contacts:
the endpoint b+4 (modulo eight) sees distances strictly
increasing along arcs b+1,b+2,b+3 including endpoints,
and a contact on arc b sees them increasing from itself
on the rest of that arc and those same three arcs. Both
rules also hold with traversal reversed.

List the ten nonvertices Y₁,…,Y₁₀ in boundary order
starting on arc 0. Write Jᵢ for the occupied transition
from i to i+1, nᵢ for the number of singles on arc i,
and L=n₀+n₁+n₂. The list from J₂ through Y₁₀ has
8−L members and is seen at strictly increasing low
distances both from 6 and from the last contact on arc
2 before J₂ (at least J₁ is there). Seven such targets
would force identical ranks on seven points, violating
the bisector test. Thus L≥2. By reflection the other
three arcs also have at least two singles. There are
five singles in total; reflect to take L=2.

There are now six targets from J₂. A single on arc 2
would supply, with J₁ and 6, three increasing observers
of these six targets, impossible by 1783. Indeed each
row omits one of seven ranks, and any two omissions
must differ by at least four since two observers can
agree in at most two positions. Therefore
```
                 Y₄=J₁,           Y₅=J₂.
```
If n₃=0 then Y₆=J₃. The five targets Y₆,…,Y₁₀ are
increasing from each of Y₄,6,Y₅,7, contradicting the
four-observer budget of 1783. To check its convexity
hypothesis: these targets trace disks 4,5 containing
all observers, so each successive target chord is a
side by the cap argument of 1787. Endpoints 6,7 are
globally extreme. Y₄ remains exposed by disk 1, and
Y₅ by at least one of 2,3 in every pair of observers
involving Y₅. Thus n₃≥1.

Use the rank rows
```
                observer    targets
         U         Y₄       Y₅,…,Y₁₀
         V         6        Y₅,…,Y₁₀
         W         Y₅       Y₆,…,Y₁₀.
```
All are strictly increasing. The polygon with
Y₄,6,Y₅,Y₆,…,Y₁₀ is strictly convex in this cyclic
order. Indeed the targets of U trace disks 3,4,5
containing 6; the target chords are sides by the same
cap argument. Disk 1 exposes Y₄, and 6 is globally
extreme. The point at unit distance from 2 on the ray
to 6 is strictly inside all other seven disks, by
interpolation between 2 and 6 for the six other disks,
and D−1<1 for the disk at 6. Hence it lies strictly
between Y₄,Y₅ on their short arc at 2, with 6 beyond
their chord on the arc side. This gives the stated order.

It follows that U,V agree at most once by strict diagonal
sum; their omissions differ by at least five. Thus one
starts 1,2,3,4,5. Also V without its first column and
W agree at most once. By monotonicity in reverse along
arc 2, Wᵢ<Uᵢ₊₁, hence Wᵢ≤i+1. In fact W starts 1,2,3:
otherwise W₃=4, W₄=5, so U₄≥5, U₅≥6 and V starts
1,2,3,4,5, forcing W₃=V₄ and W₄=V₅.

If U₂=2, U starts 1,2,3,4,5 while V₂,V₃,V₄ are 3,4,5.
Differences of distances from Y₄ minus those from 6
strictly decrease along the targets by strict diagonal
sum. Comparing columns 2 and 4 gives
```
                 λ₃−λ₂ < λ₅−λ₄ .
```
But those from 6 minus those from Y₅ also strictly
decrease. Comparing columns 3 and 4 of V against the
corresponding W entries gives
```
                 λ₄−λ₂ > λ₅−λ₃ ,
```
a contradiction, as in 1787.

Thus U₂=3, so V starts 1,2,3,4,5. Also U₁=2: otherwise
the first distance difference U minus V is zero and
the second positive, impossible. Now Y₅,Y₆,Y₇ are on
the same short arc at 3 because n₃≥1. Since Y₅Y₇=λ₂,
their consecutive lengths are both λ₁. The rotation
about 3 taking Y₇ to Y₆ also takes Y₆ to Y₅.
The oriented triangles
```
         (Y₅,Y₆,Y₇),    (6,Y₅,Y₆)
```
are congruent with consecutive sides λ₁ and base λ₂;
therefore this same rotation takes Y₅ to vertex 6.
Now compare the oriented triangles
```
         (6,Y₆,Y₇),     (Y₄,Y₅,Y₆).
```
Each has successive lengths λ₂,λ₁ and base λ₃.
The rotation must take 6 to Y₄, forcing Y₄ to be on
the unit circle of 3. This is a third contact, impossible.

This proves j≤4 when t=0. Since j≤5 always,
10−e+t≤j gives e≥6 in every case.
