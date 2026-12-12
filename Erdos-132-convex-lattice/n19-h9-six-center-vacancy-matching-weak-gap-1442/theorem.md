# A six-center matching requires the weak diameter gap

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, take nine strict
hull vertices and fifteen spokes at the second length from
exactly six centers. Suppose the diameter graph induced on
the six centers is a perfect matching. With second length
normalized to one, diameter D and minimum m, necessarily
```
                    D²−1 ≤ m²+sqrt(3)m.                        (1)
```
Moreover, take the centers in cyclic order 0,...,5 with the
vacant junction at 01. Their diameters are 03,14,25.
Every other diameter is from a noncenter strictly between
0 and 1 to either 3 or 4. Each such noncenter has only one
partner, with those partnered to 3 preceding those partnered
to 4 from 0 to 1. This does not exclude the remaining weak
case. There is no prescribed count of unit hull pairs.

## Three directions

Write H for the hull vertices, C for the centers and I for
the ten sites outside H. By
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
the six unit disks at C have five occupied arc junctions
and one vacant junction (the gap), with the other five
I-sites singles on open arcs. We use the setup of
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md).
All pairs in I are below one.

Disjoint diameters cross, so the three matched pairs have
the asserted form. Write p=D²−1. The smaller line angle α
of any two matched diameters satisfies 2D cos(α/2)≤2:
orient the diameter vectors to that angle and add, bounding
the sum by two cross lengths at most one. The three angular
gaps modulo π are each at least 2 acos(1/D), giving
```
                 D≤2/sqrt(3),             p≤1/3.
```
Also the difference body of the center polygon with itself
contains the three diameter vectors and their negatives.
On the D-circle the six successive gaps are at least the
same angular bound. Thus each of the six chords has length
at least 2 sqrt(p). By monotonicity of perimeter and the
doubled perimeter of the difference body (both by integrating
support functions),
```
                       per(C) ≥ 6 sqrt(p).                     (2)
```

## The strict ledger

Assume instead p>m²+sqrt(3)m. Write A for all diameter-active
hull vertices, Z=H−A, z=|Z|≤3, and J for the polygon on
I∪Z. The polygon is strictly convex: I-sites are exposed
by their disks and Z-sites globally. Its diameter is at
most one, so m≤π/(10+z).

Every diameter has a center in both open hull chains: a
matched edge disjoint from it must cross it. There is no
diameter triangle, as it would have to meet all three
matching edges (a disjoint segment cannot cross every
side of a triangle) and thus consist entirely of centers.
A diameter four-cycle is impossible by crossing. Use the
local tests of 1435 under the strict inequality and these
size bounds, and the matching conclusion of
[1434, part 2](../mixed-minimum-projection-vacant-junctions-1434/theorem.md):

* The set M of minima within A consists of hull sides
  joining leaves with identical sole diameter partner.
  Mixed minima from A to J form a matching.
* Write B for the pivots (two center partners). Every
  mixed minimum to I from outside B needs a single.
  Indeed a leaf needs a single by 1434. For a nonleaf
  each support must be a diameter partner: otherwise
  the support test of 1435 would make it adjacent by
  diameters to every partner, giving a four-cycle.
* Within J every minimum involving I is a side by the
  supporting normal test. A minimum diagonal between
  insertions must have both in the gap slot by
  [1424](../short-cap-minimum-insertion-diagonals-1424/theorem.md).
  It needs a third intervening insertion there.

Let L be the number of J-sides longer than m and d the
number of minimum diagonals. Then d≤L. Indeed otherwise
z=3, L=0 and the gap slot X,T,W,T',Y has TT'=m, with
X,Y in I and the other three in Z. Thus XY≤3m. The
unit normals at X,Y from their gap centers differ by
at most 1+3m≤1+3π/13<sqrt(3), since 01 is not at D.
Their shorter turn is below 120 degrees. By convexity
the corresponding chain of J has edge directions within
the same turn rotated by a right angle. If it passes W,
angle TWT' exceeds 60 degrees, impossible at TT'=m.
Otherwise its nine I-steps project more than 9m/2 in
total onto the bisector, again impossible at XY≤3m.

Put k=|M| and b=|B|. In each nontrivial M-component all
vertices have the same sole partner, so there is at most
one center by the induced matching condition. Such a
component is a path since not all hull vertices can be
leaves of the same partner. Thus each edge can be charged
to a distinct active noncenter outside B. Every pivot is
a noncenter, so
```
                          k ≤ 3−z−b.
```
If r vertices of A miss a mixed minimum, counting at least
twenty minima gives
```
    20 ≤ k+(9−z−r)+(10+z−L+d),       0≤r≤k−1≤2−z−b.
```
But the 9−z−r mixed pairs use at most five singles, at
most b pivot junctions and at most z inactive vertices.
Hence
```
                 7+b ≤ 9−z−r ≤ 5+b+z.
```
This forces z=2, b=r=0 and k=1, so d=L=0. Every center
is within m of J and per(J)=12m.

If the six exterior angles of the center polygon are
2a_i then the excess per(C)−per(J) is at most
2m times the sum of sin a_i: on each normal interval
subtract the dot product of a fixed point of J within
m of the vertex and integrate the unit normal. Since
the a_i sum to π, concavity gives per(C)≤18m.
This contradicts (2), as
```
             18m < 18p/sqrt(3) ≤ 6 sqrt(p).
```

## What remains under (1)

Every pivot flank is shorter than one by the strict
diagonal-sum check in 1435. An occupied one would force
the strict reverse of (1) by the two-disk projection.
Thus any pivot would have to be a noncenter with partners
0 and 1. It cannot lie strictly between 0 and 1 on the
gap chain since each diameter has a center on either
open chain. But by the gap localization argument of 1435,
every diameter partner of a noncenter **outside** the gap
chain must be a pivot. This is impossible as 0 and 1
are not pivots. Thus there are none and all active
noncenters lie in the gap chain.

No two sites there can be diameter partners by the same
open-chain test. For a site there, the only center partners
compatible with crossing the disjoint matching edges are
3 and 4: the open-chain test excludes 0 and 1, and 03
blocks 2 while 14 blocks 5. Finally the order of the
partners follows by crossing, as claimed.
