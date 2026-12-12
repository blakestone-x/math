# Putting isolated centers inside the minimum ledger

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, take nine strict
hull vertices and fifteen spokes at the second length from
exactly six centers. Normalize the second length to one, let
D be the diameter and m the minimum. If
```
                  D²−1 > m²+sqrt(3)m,                           (1)
```
every diameter-active hull vertex has a diameter partner
among the centers. In particular the induced diameter graph
of the centers has no isolated vertex.

Without (1), the only possible exception up to relabeling
in [1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md)
has center diameters 02,13, gap 12 and no pivot, and it
must satisfy the reverse weak inequality. Thus from 1435's
twelve types we can remove the P₅ plus isolate and both
P₃ plus P₂ plus isolate types unconditionally. There is no
prescribed count of unit pairs on the hull.

## Moving active vertices inside

Use the setup, geometric tests and labeled enumeration of
1435. H consists of the nine hull vertices, A the active
ones, C the six centers (all active), and I the ten other
sites. Put Z=H−A and z=|Z|. The six closed unit disks at C
intersect in K. Five junctions are occupied; the sixth
(the gap) is vacant. There are five singles on open arcs.
Every pair in I has distance below one; m<.315. There are
no diameter triangles or four-cycles and D≤sqrt(2). Write
N(i) for the diameter partners of i and S(i)=N(i)∩C. A
pivot has two center partners; an occupied pivot means
their junction is occupied. Every occupied pivot forces
(1), by the flank test in 1435.

Consider only the 207 labels in which
```
             F={i in A : S(i) is empty}
```
is nonempty. The checker verifies z≤2, every pivot occupied,
and at least one center on each of the two open hull chains
between endpoints of each diameter. Assume (1).

First D≤1+m<4/3. Indeed, among I∪Z every minimum pair is
a side by 1435 since z≤2. Within A minimum pairs must be
hull sides with identical singleton diameter neighborhoods,
so at most |A| pairs. Twenty minimum pairs therefore require
one from A to I∪Z, giving the bound by the triangle inequality
with a diameter partner.

Now apply [1434, part 2](../mixed-minimum-projection-vacant-junctions-1434/theorem.md):
minima from A to I form a matching and leaves can use only
a single supported by their unique partner. For a nonleaf
i, every support c of an I-neighbor at m must be in S(i):
the support test of 1435 would otherwise give c distinct
from i and adjacent at D to every member of N(i), making
a four-cycle. In particular **there are no minima from F
to I**. No minimum joins F to A−F either by the identical
singleton condition.

Each vertex of F lies in K. Enlarge the insertion polygon to
```
                J=I∪Z∪F,            A'=A−F.
```
It is strictly convex: the I-sites are exposed by their
disks and the others globally exposed. Every member f of
F must insert into the gap side of I. Otherwise it lies
beyond a chord XY of a common supporting arc in its closed
minor segment, as in
[1424](../short-cap-minimum-insertion-diagonals-1424/theorem.md).
A diameter partner v of f is a noncenter. Its unit disk
contains X and Y and hence the minor segment: on the
supporting unit circle the part within v's disk is an arc
shorter than a semicircle. This contradicts fv=D.

Let d count minimum diagonals of J. Each must join two
members of Z in the gap slot, so d≤1 and d=0 if z<2.
Indeed I-to-I and I-to-Z minima remain sides by the same
normal test as 1435, since J lies in K. By 1424 a diagonal
between insertions requires both in the gap slot. If one
is in F, the pair must be adjacent in H: use the active
side test or the inactive-neighbor test of 1435. A hull
side remains a side in any subset containing its endpoints.

Let M denote the minima within A', L the number of J-sides
longer than m, and r the number of A' vertices with no
minimum to J. At most one minimum per A' vertex can go to
J by the strict cone in 1435, since no such pair hits F.
The count of twenty gives
```
       20 ≤ |M|+|A'|−r+|J|−L+d,       L+r ≤ |M|−1+d.           (2)
```
Also L≥2−z: the chain through the gap insertions has two
ends, and each end meeting F directly from I loses a side.

Write M₀ for all candidate pairs within A': hull neighbors
with identical singleton diameter neighborhoods. Let B be
the pivots. If every A' vertex has a minimum to I then
```
                        |A'| ≤ 5+|B|,                          (3)
```
since only pivots can use junctions and the pairs are
injective. Any pivot attaining m in J does so at its own
junction, giving for its flank length x
```
     w(x) = sqrt(D²−x²/4)−sqrt(1−x²/4) = m.
```
Every pivot has w(x)≥m. These are the occupied two-disk
projection facts from 1435. In particular if any pivot
flank is at m and all pivots attain m in J, all their
flanks must be at m by strict increase.

## The three counts

**z=0.** We need |M₀|≥3. In those labels the checker finds
|M₀|=3, so r=0, but (3) fails. This is impossible since
Z is empty and no minimum joins A' to F.

**z=1.** We need |M₀|≥2. Then the checker gives |M₀|=2
and |F|=1. Thus M=M₀, L=1, r=0. The one member of F must
be at m from the one inactive site: each of its other
possible neighbors in J is in I. An inactive site has at
most one active minimum neighbor by 1435. This again
requires every A' vertex to attain m in I.

Where (3) holds, the checker finds either some but not all
pivot flanks in M (already impossible), or two pairs of M
with a shared endpoint. In the latter case the three leaves
have a common partner P. Their three distinct mixed partners
are singles on P's arc. This is impossible by the linked
minima argument of
[1388](../n19-h9-sixteen-spoke-seven-center-full-support-strict-cone-excluded-1388/theorem.md).
Explicitly, the leaf rays at P appear in order with successive
angle b=2 asin(m/(2D)); the middle leaf is shared since
two distinct points at chord m from it on the D-circle are
on either side. Each ray shifts by the same absolute angle
τ to the assigned single, with 2τ<b by the strict 30-degree
cone at that single and the sine rule. Thus the order is
preserved and the new separations must be at least
2 asin(m/2)>b. Each pair requires opposite outward shifts,
contradictory at the middle leaf.

**z=2.** The checker now certifies all of the following:

* f=|F| is one or two, |M₀|=2−f, and there is exactly one
  active noncenter v. It has N(v)=F, disjoint from the two
  gap centers.
* If f=1 the unique pivot's flank is the pair of M₀.
  If f=2 the unique pivot is v.
* Three disjoint diameters have no other diameter among
  their six ends. Thus D≤2/sqrt(3) by taking the two
  diameter lines at angle at most 60 degrees modulo π and
  adding oriented vectors, so m<.20 by (1).

For f=1, L≥1 since the member of F cannot have two inactive
minimum neighbors, by the strict cone for active-to-inactive
pairs. For f=2 use L≥0. In both cases (2) forces
```
           M=M₀,     L=2−f,     r=0,     d=1.
```
Thus both inactive sites T,T' are in the gap slot and
TT'=m is a diagonal. When f=1 the member of F must lie
between them and have distance m to one of them, say T.
When f=2 both ends of this slot must be inactive since
L=0, giving order T,F₁,F₂,T' up to reversal, with all
three steps at m. In each case we therefore have a chain
```
       X,T,F₁,...,F_f,T',Y,     TX=TF₁=TT'=m
```
where X,Y are the I endpoints of the gap side. Indeed in
the first case the single loss is spent at F₁. In both
cases the unique pivot is in A' and its flank has length
m. Consequently w(m)=m, i.e.
```
         D²−1=m²+2m cos η,           η=asin(m/2).
```

Apply the three-ray argument of
[1397](../n19-h9-sixteen-spoke-seven-center-one-inactive-strict-cone-1397/theorem.md),
here with v **not** a center. In the inward semicircle at
T orient the angles so that TF₁,TT',TX appear in this
order by convexity. We can start at TF₁ since it is an H
side by the inactive-neighbor test. Write θ_R for the angle
to TR. Then θ_X≥120 degrees by minimum separation. Let Q
be the gap center supporting X. As TQ≤1,
```
     cos(QTX)=(TQ²+m²−1)/(2m·TQ) ≤ m/2,
```
so Q must precede X and θ_Q≤90 degrees+η. But Tv≤1 and
F₁v=D give cos θ_v≤−cos η. Thus θ_v−θ_Q≥90 degrees−2η.
Using Tv≥D−m>1−.14m by (1), TQ≥1−m and sin(2η)≤m,
```
              vQ² ≥ 2(1−.14m)(1−m)² > 1.
```
This contradicts N(v)=F and Q outside F.

## Replay and scope

Run `python3 verify.py` with assertions enabled. The checker
repeats 1435's graph and gap generation through its P₆ cut,
then verifies the finite assertions above. Among its 1,865
labels, 55+114+38 have nonempty F. Only ten of these have
no occupied pivot and all ten are of the exceptional type.
This leaves at most 1,658 labels under (1), or 1,668 without
it. These are necessary conditions, not realizability counts.
