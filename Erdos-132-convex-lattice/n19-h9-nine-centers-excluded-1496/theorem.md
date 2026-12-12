# Two small forests and the twelve-spoke obstruction

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices, all nine of them
centers at the second-largest distance, at most twelve spokes are
impossible.

The argument uses no new enumeration. It treats the two remaining
twelve-spoke diameter forests, including every placement of the
supported sites. It does not treat fewer than nine centers.

## The two rows

Normalize the second-largest distance to one. Write H for the nine
strict hull vertices, D for the diameter, m for the minimum, and
p=D²−1. A unit pair in H is a mark, one from H to another site a
spoke; every center has a spoke. We need at least twenty minimum
pairs. By [1485](../n19-h9-nine-centers-twelve-spokes-noncyclic-1485/theorem.md)
there are exactly twelve spokes and eight marks, and the diameter
graph G is noncyclic. Removing the two longer-path cases by
[1488](../n19-h9-nine-centers-twelve-spokes-p9-excluded-1488/theorem.md)
and [1490](../n19-h9-nine-centers-twelve-spokes-p7-edge-excluded-1490/theorem.md)
leaves precisely the last two lines of the
[1485 ledger](../n19-h9-nine-centers-twelve-spokes-noncyclic-1485/receipt.txt).
Here labels are cyclic, and the row name gives the longest path's
number of vertices.

| Row | Diameters | Marks |
|---|---|---|
| F5 | 04 05 15 16 27 38 | 03 06 14 17 26 28 37 48 |
| F3 | 04 05 16 27 38 | 03 06 15 17 26 28 37 48 |

Deleting vertex 5 leaves the induced matching 04 16 27 38.
Thus the induced-four bound of
[1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md)
applies without its mark count or weak gap: two such diameter
directions modulo π have smaller angle γ satisfying
2D cos(γ/2)≤2 by summing the oriented vectors and regrouping
into two non-diameter vectors. Hence 4·2 acos(1/D)≤π. By
[1483](../n19-h9-nine-centers-strict-gap-required-1483/theorem.md),

    m²+sqrt(3)m < p ≤ 3−2sqrt(2) < .172,
    D < 1.083,       m < .100,       D > 1+.86m.

In particular D+m<sqrt(2). The last lower bound follows by
squaring, and the minimum bound uses sqrt(3)>1.73.

## Minimum counts for all occupancies

Use the center-disk description and local minimum rules of
[1458](../n19-h9-nine-centers-fourteen-spokes-no-one-unsupported-1458/theorem.md)
and [1489](../n19-h9-nine-centers-thirteen-spokes-exactly-three-unsupported-1489/theorem.md),
not their spoke counts. Of the ten sites outside H let Z consist
of the t unsupported ones (no spoke), and Y the y=10−t supported
ones. The latter are strictly convex in boundary order on the
intersection of the nine closed unit disks about H. The nine
positive short arcs occur in center order. An occupied junction
has precisely its two neighboring centers as supports; a single
lies on an open arc with just that support. Thus j=12−y=2+t
junctions are occupied and y−j=8−2t singles occur.

Write M, L and R for the minimum edges within H, from H to Y,
and within Y respectively. Put E=M union L union R, k=|M|,
l=|L| and r=y−|R|. The strict gap above holds, all vertices of
G have degree one or two, there is no triangle or four-cycle,
and every diameter has centers on both open hull chains. In
particular [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
applies, including its D≤1.2 unsupported-degree bound. The
rules used are:

* M uses only leaf pairs of isolated three-vertex paths. R uses
  only sides of Y. The minimum pairs from H to all sites outside
  H form a matching, including those to Z.
* For iW in L with i in H every support of W is a diameter
  partner of i. Thus a junction in L requires the corresponding
  pivot (degree-two vertex), whose two partners form its flank.
  In F5 the pivots 0,1,5 have respective flanks 45,56,01. In
  F3 only 0 is a pivot, with flank 45. Consequently
  l≤min(9,8−2t+B), with B the pivot count. In F5 we have
  k=0, B=3; in F3 we have k≤1, B=1.
* A site in Z has at most three external minimum neighbors,
  meaning neighbors in H union Y. Call it saturated at three.

Two saturated sites cannot be joined by a minimum edge. Here
we use only the section **No adjacent pair of externally
saturated sites** of
[1491](../n19-h9-nine-centers-exactly-twelve-spokes-1491/theorem.md).
To check this transfer, use just the proposed pair and each
end's three external neighbors. Minimum rays at either end are
separated by at least 60°. The matching permits only one hull
neighbor plus two in Y (type A), or three in Y (type B). Every
hull neighbor has a diameter partner. Every Y-neighbor has at
least one support; the disk comparison uses only the three
non-hull rays in A or four in B, including the ray to the other
unsupported endpoint. All these ray ends have distance at most
one to every center. The bounds D<1.143, m<.163, D>1+.86m
required there all hold. Thus the angular-cell and common-sector
contradictions for A–A, B–A and B–B apply without assuming any
total number of unsupported sites, any distribution of singles,
or the minimum ledger in that paper.

If b of the t sites are saturated, at most
2t+b+binom(t,2)−binom(b,2) minimum edges touch Z, counting
external and internal edges separately. For t>0 use
b−binom(b,2)≤1; for t=0 the bound is zero. Subtracting
from twenty gives the last column.

| t | y | j | Singles | Marks | Required size of E |
|---:|---:|---:|---:|---:|---:|
| 0 | 10 | 2 | 8 | 8 | ≥20 |
| 1 | 9 | 3 | 6 | 8 | ≥17 |
| 2 | 8 | 4 | 4 | 8 | ≥14 |
| 3 | 7 | 5 | 2 | 8 | ≥10 |
| 4 | 6 | 6 | 0 | 8 | ≥5 |

For t≤2, the required size exceeds k+y, so some iW belongs
to L. Choose a spoke iV at i. If R were connected, a path
from W to V in R would take at most y−1 steps, giving
1≤ym≤10m<1. Thus at least two sides are missing from R.
For t=0,1,2 respectively the two rows give k+l at most
10,9,7, while |R|≤y−2 gives 8,7,6. The resulting upper
bounds 18,16,13 all fall short.

## Whole arcs with and without vacancies

Call an arc whole if it has no single on its interior. It
lies in the closed boundary portion between a consecutive pair
of Y-sites, with no intervening Y-site. It has at least one
occupied endpoint, since its center supports some site of Y.
Such an endpoint must be one of the pair. Thus a portion can
contain at most two whole arcs, one incident from inside at
each end, even when some junctions are vacant.

If the pair is in R, each whole arc on that portion has chord
at most m. Indeed choose unit outward supporting normals from
the disks at the pair's ends. They differ by at most D+m in
norm, so their shorter turn is below 90°. As in 1489 this
short turn must trace the portion without intervening Y-sites:
any intervening site would subtend the minimum chord at more
than 90°, impossible since its distances to both ends are at
least m. In detail, the forward chords on the short turn are
in the sector of the forward tangents, of width below 90°.
Hence two successive nonzero chords form an acute angle in
forward direction, and a sum of the piece chords is at least
as long as each piece.

Two losses will suffice.

1. A whole arc whose center P has a leaf as a diameter partner
   cannot lie on a portion in R. This is the endpoint loss of
   [1369](../n19-h9-three-second-pair-nine-center-one-unsupported-excluded-1369/theorem.md)
   in the vacancy form of
   [1466](../n19-h9-nine-centers-fourteen-spokes-no-three-unsupported-1466/theorem.md).
   The unit projection toward that leaf lies inside the geometric
   arc: the leaf has no other diameter and any second partner of
   P is at distance below one from the leaf. The bounding centers
   are the two cyclic neighbors of P, at distance at most one
   from both P and the leaf. Hence each end has angular margin
   at least π/3−acos(D/2), regardless of occupancy. The full
   chord is at least twice the sine of this margin, which exceeds
   sqrt(D²−1/4)−sqrt(3)/2>m by 1369 and the strict gap.
2. In F5, if the junctions 45 and 56 are both used by L and
   arc 5 is whole, its side is missing from R. This is the
   shared-center loss of
   [1462](../n19-h9-nine-centers-fourteen-spokes-no-two-unsupported-1462/theorem.md):
   the mixed pivots 0 and 1 use actual junctions sharing 5 on
   the diameter path 4,0,5,1,6, with 46 and 41 of length at
   most one. No occupancy of 01 is required.

The centers having a leaf partner are 0,1,2,3,7,8 in F5 and
0,1,2,3,6,7,8 in F3.

**Three unsupported sites.** Two singles leave at least five
whole arcs of the first kind in F3. Thus r≥3 and
|E|≤4+(7−3)=8. In F5 at least four such arcs remain, so
r≥2 and |E|≤5+(7−2)=10. To attain ten requires l=5 and
both singles on distinct arcs of the first kind, since five
whole arcs of that kind already force r≥3. Therefore arc 5
is whole. All three pivots must use their junctions in L
since there are just two singles. Loss 2 gives a fifth
whole arc on a missing side, again forcing r≥3.

**Four unsupported sites.** All arcs are whole. Every portion
between consecutive Y-sites consists of one or two arcs, and
no two of the three vacant junctions can be consecutive,
since every center has a spoke. In F3 only arcs 4 and 5
escape loss 1, so |R|≤2 and |E|≤2+2<5.

In F5 only arcs 4,5,6 escape loss 1, so |R|≤3 and l≥2
is necessary. If l=2 then all three arcs must individually
be sides in R. In particular both 4 and 6 individually give
sides, and 5 cannot incur loss 2, so pivot 5 must be used.
If l=3 then arc 5 incurs loss 2 and |R|≥2 again requires
both 4 and 6 individually to give sides, with pivot 5 used.
In either case 34,45,56,67 are occupied, as is 01 from the
mixed pair at pivot 5. The three vacancies would have to
lie among 12,23,78,80, containing at most two pairwise
nonconsecutive junctions. This final contradiction excludes
both forests.
