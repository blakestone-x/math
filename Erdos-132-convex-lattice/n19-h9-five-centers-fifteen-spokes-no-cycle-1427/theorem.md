# Five fully occupied centers: the diameter pentagon is impossible

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose there are
nine strict hull vertices H, five spoke centers C and fifteen
spokes at the second length, normalized to one. Write D for
the diameter and m for the minimum. Then
```
                 D²−1 > m²+sqrt(3)m,
```
and the induced diameter graph on C is **P₅ or P₃+P₂**
(paths indexed by their orders). In particular the five-cycle
is impossible. Each diameter-active vertex outside C is a
leaf attached to a center with two center partners, between
the two partners in that fan. No count of unit hull pairs
is assumed. This does not assert either path type realizable.

## Full occupation and the initial graphs

The ten sites I outside H have all mutual distances below
one and all distances to H at most one. Use the usual
contact argument of
[1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md)
and [1418](../n19-h9-six-center-matching-or-two-stars-1418/theorem.md):
the number of spokes equals the number of supported sites
plus the number of occupied junctions, here at most 10+5.
Consequently all five junctions of the intersection K of
the unit disks centered at C are occupied. There are five
singles on open arcs. The arcs are positive, shorter than
semicircles and in center order. The polygon I is strictly
convex by the disks, so m<π/10<.315.

Every center is diameter-active by the farthest-point
argument. Each noncenter T in H has K **strictly** inside
its unit disk by the short-arc argument of
[1420](../n19-h9-four-second-pairs-six-center-matching-excluded-1420/theorem.md):
the junctions are strictly inside since T has no spokes,
and the directions on each unit circle inside T's open
disk form an open short arc. Thus a vertex with no center
partner at D belongs to K and is inactive.

Every center has one or two center partners by the
[fan bound](../n19-h6-diameter-fan-1198/theorem.md).
A side of the center pentagon cannot be a diameter: every
disjoint diameter must cross it, so the other three centers
would all need partners among the two ends, which have at
most two center slots left in total. The center graph is
therefore a subgraph of the five diagonals with no isolated
vertices. Its possibilities are C₅, P₅ and P₃+P₂. A center
with two center partners is called a pivot. Its partners
are consecutive in C and form its flank.

We have **D≤sqrt(2)**. In both path cases there are two
disjoint diameters with no other diameter on their ends.
Orient them to make angle at most 90°; their vector sum
has length at least sqrt(2)D but is also the sum of two
cross-segments of lengths at most one. In the C₅ case,
if a noncenter is inactive, then **D²<5/4**: otherwise
each center side is at distance at least sqrt(D²−1/4)≥1
from its opposite pivot. Its inner closed half-plane then
contains K by that pivot's disk. Thus K is inside the
center pentagon, impossible for an inactive hull vertex.

Otherwise in C₅ an active noncenter has a center partner;
the remaining four centers have two disjoint diameters.
Of these three disjoint diameter segments some two have
smaller line angle at most 60°. On their convex quadrilateral
at most one of either pair of opposite sides is a diameter,
by crossing. The same vector sum now gives sqrt(3)D≤D+1,
so D<1.37.

If a noncenter T has a diameter partner U, then U has two
center partners. Indeed otherwise U has just one, W. On WU
take Z with WZ=1. For every other center Q, UQ≤1. If WQ≤1
then ZQ≤1 by convexity, and if WQ=D then interpolation gives
`ZQ²=(D−1)²+UQ²/D<1` since D(D−1)<1. This puts Z in K
although TZ≥TU−UZ=1, a contradiction.

In particular any active noncenter T is attached to a center
pivot P. It is strictly intermediate between P's two center
partners by the fan bound forbidding an intermediate center.
No two center pivots have the same flank, and the open gaps
of consecutive centers are disjoint. Thus T has just one
center partner, so it cannot itself be a partner to another
noncenter. This proves the leaf description. In particular
there are no diameter triangles or four-cycles.

## Strictness and the minimum ledger

At every pivot the occupied junction of its flank of
length x is its uniquely nearest point in the two flank
disks at distance
```
        w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4) ≥ m
```
by 1418. This function is strictly increasing. In the
nonstrict regime m≥w(1), so every flank would be unit.
Label the centers cyclically 0,...,4 with 0 a pivot. Then
23 is unit. If 14 is a diameter, strict diagonal sum on
these two disjoint noncrossing segments requires both 13
and 24 to be diameters. If 14 is not a diameter, 13 and 24
are still necessary to cover 1 and 4. But now 2 is a pivot
with unit flank 04, which against diameter 13 forces 14
to be a diameter. Thus all five diagonals are D and all
five sides are unit. This gives a regular pentagon (all
interior angles agree by the cosine rule), with D=(1+sqrt(5))/2,
contradicting the bound. Hence the strict inequality holds.

Let A denote all active vertices and J the polygon on
I together with the inactive hull vertices. Write M for
the set of minimum pairs inside A, r for the number of
active vertices without a mixed minimum to J, and L for
the number of J sides longer than m. Here is the precise
transfer of the strict ledger in 1418:

* The normal, exclusive-partner and cone tests apply with
  the strict gap, m<.315 and no diameter triangles or
  four-cycles. Pairs in M are hull sides with identical
  singleton diameter neighborhoods. Each active vertex
  has at most one mixed minimum, and two with a common
  partner cannot have the same mixed neighbor.
* Every mixed minimum is to I. Pivots must use their
  occupied flank junction by uniqueness. For a vertex
  with one center partner, the unit-projection argument
  in 1418 applies unchanged: the two adjacent centers
  are within one of that partner, both arc ends are
  occupied and the vertex is within one of all other
  centers. For a nonpivot i with mixed minimum to Y,
  each supporting center c of Y lies in N(i)∪N(v) for
  every diameter partner v of i, where N denotes the
  diameter neighborhood. When ic is not a diameter,
  ic>2−D by the same local angle estimate.
* J is strictly convex by global exposure of insertions
  and support disks for I. Minimum pairs in J involving
  I are sides by the normal test in 1418 (D+m<sqrt(3)).
  For pairs of insertions use
  [1424](../short-cap-minimum-insertion-diagonals-1424/theorem.md):
  each intervening I-slot is on one short unit arc since
  every junction is occupied, and its chord is below one.
  Thus there are no minimum diagonals even with four
  insertions.

Counting at least twenty minima gives
```
         20 ≤ |M| + |A|−r + |J|−L,       L+r ≤ |M|−1.       (1)
```
In particular |M|≥1. The candidate pairs in M link leaves
of the same diameter star and hence form a forest (in each
fan they join successive leaves), so |M|<|A|. Some mixed
minimum exists, implying D≤1+m.

## Rigidity of the five-cycle

Suppose the center graph is C₅. Let t≤4 be the number of
additional active leaves and g the number of pivots hosting
such leaves. Then |M|≤t−g since all centers are pivots.
Thus t≥2, g≥1 and r≤2 by (1). At least three of the five
pivots have mixed minima. Their flanks have equal smallest
length by w-monotonicity; equivalently their tip angles
between diameter rays are equal smallest angles.

We give the elementary rigidity argument. Traverse the
five diameters as a pentagram, stepping two centers ahead
in counterclockwise order. At a vertex with tip angle β
the positive turn of the directed edges is 180°−β by
strict convexity of the center pentagon in its original
order. Each β is below 60° since its opposite side is at
most one. The five turns sum to a multiple of 360° strictly
between 600° and 900°, so the tip angles sum to 180°.

Write b≤36° for the common smallest angle and choose three
vertices with this angle. If they are consecutive along the
pentagram, four successive unit edge directions have common
turn 180°−b. Their sum has length sin(2b)/cos(b/2) by the
geometric series and must have length one by closure. This
is strictly increasing on (0,36°] and equals one at 36°.
Otherwise the selected vertices split into a consecutive
pair and an isolated one. They partition the five directed
edges into a block of three and one of two, each with that
common internal turn. Closure requires
```
                       2 cos b−1 = 2 sin(b/2).
```
The left side decreases and the right increases, with
equality at 36°. Thus all five tips have angle 36°, giving
a regular pentagram and regular center pentagon. All five
pivots now have mixed minima: each w equals m at an actual
occupied junction.

## The singles cannot cover the arcs

For a mixed minimum from an additional leaf T with hub P,
the only possible supporting center is P itself. Indeed
the only other possibilities by the support test are the
two center leaves of P. T is intermediate and at least m
from each of them, so its distance to either is at most
```
 2D sin(18°−asin(m/(2D))) ≤ 2D sin(18°)−m cos(18°)
                         < .619D−.951m < 2−D,
```
using D≤1+m and m<.315. This contradicts the nonpartner
support bound. Thus T uses a single on P's arc. These
singles are distinct, by common-partner exclusion within
each group and distinct support across groups. The t−r
mixed leaves consume t−r of the five singles on the g
hosting arcs.

Of the 5−g other arcs, at least t−r−g therefore have no
single. Each costs a distinct side longer than m in J.
Indeed the five junctions are the inward radial translates
of their opposite pivots by m, by regularity and the
bisector formula. The center circumradius is D/(2 sin 72°)>m,
so each consecutive junction chord has length
```
        l=2D sin 18°−2m sin 36° > .618D−1.176m > m,
```
using D>1+.86m from the strict gap. If inactive vertices
interrupt this slot, D²<5/4 as above, and the strict gap
then gives m<.14. Thus l>.618−1.176·.14>.42>3m.
There are at most 4−t≤2 insertions, so not all intervening
steps can have length m. Slots on different arcs have
disjoint steps.

Accordingly L≥t−r−g, contrary to (1) and |M|≤t−g.
This excludes C₅ and completes the proof.
