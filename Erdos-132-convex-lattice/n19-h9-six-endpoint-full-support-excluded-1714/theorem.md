# Six diameter endpoints at nine strict vertices require an unsupported site

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose there
are nine strict hull vertices and exactly six sites on
diameter pairs. Then at least one of the ten nonvertices
has no contact at the second-largest length.

This proof does not require a spoke at every diameter
endpoint. It does not exclude configurations with an
unsupported site.

## The minimum count

Suppose all ten nonvertices supported (each has a unit
contact, normalizing the second length to one). Use the
notation and conclusions of
[1710](../n19-h9-six-diameter-endpoints-strict-gap-1710/theorem.md).
The active set A is the six diameter endpoints. The
inactive set B of thirteen sites, including three strict
hull vertices X,Y,Z, has diameter XY=XZ=1 and YZ<1.
All diameters cross both these chords. Write D for the
diameter, m for the minimum and p=D²−1. Then
```
        p > m²+sqrt(3)m,    D>1+sqrt(3)m/2.
```
The second inequality follows by squaring. All seven low
lengths (below one) have successive ratios through one at
most two and the minimum and unit each occur on at least
twenty pairs.

Every B-site is exposed on the intersection of all closed
unit disks centered at hull vertices, including X,Y,Z
by their inactive unit pairs. Hence B is strictly convex
and m≤π/13 by the perimeter bound. The diameter graph is
a forest: as in 1710 it uses only crossing or incident
edges between two ordered blocks. In lexicographic order
neither coordinate decreases; each new edge introduces a
new vertex. There are four or five edges. There must be
two disjoint diameters, since a star would have one
block of size one, no active unit pair and at most six
hull marks. At least four nonvertex doubles would then be
needed, although only the pivot and two outer leaves can
have a contact by the fan argument of 1710. Even four
distinct pairs of supports on three letters are impossible:
two unit circles used by a double can have only one
common point in B, since their mutual
separation is below one (same block) and the two intersections
would be more than one apart in B.

For disjoint diameters the two lines and XY give D<4/3
as in [1685](../n19-h9-seven-active-five-centers-1685/minimum.md):
with
```
    g=2 acos((D+1)/(2D)),  h=2 acos(1/D),
    γ=acos((3−D²)/(2D))
```
one has 2γ+g≤π by adding oriented vectors, since at most
one cross length can be D. At D=4/3, cos γ=11/24 is
below sin(g/2)=sqrt(15)/8. These functions g,h,γ
increase with D.

Count minimum pairs within A, between A and B and within B
by M,L,R respectively. The minimum estimates of 1685 apply
here with the following details.

* R≤13, all on sides. Indeed D+m<sqrt(3), so the chosen
  outward normals from the supporting disks at a minimum
  differ by less than sqrt(3). An intervening B-site on
  the shorter turn would see the chord under more than
  60°, as in [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md).
* L≤6. The strict cone estimate at an active vertex i
  with diameter partner P puts all its mixed minima
  within 30° strictly of iP. No mixed minimum ends at
  X,Y,Z: at such an end the angle between the ray to i
  and the ray to an inactive unit neighbor exceeds 90°,
  impossible by inactivity. These are the dot-product
  bounds of 1685 with the same D and m restrictions.
  The mixed pairs form a matching, and at an active
  leaf the other end has only its unique diameter
  partner as support. Use the inactive-contact argument
  of [1674](../n19-h9-seven-active-six-centers-force-matching-1674/theorem.md):
  there is no diameter triangle or four-cycle, and
  each open chain of any diameter contains X or Y.
  Its opposite unit contact Y or X is in all hull disks
  and low to each nonvertex. Thus it supplies the
  intervening normal in each use of 1434; the additional
  inactive Z does not affect the argument.
* Each minimum inside A joins leaves with identical
  singleton partner sets. Indeed the exclusive-partner
  estimate of 1685 uses only D<4/3, m<11/42, the strict
  gap, and absence of triangles and four-cycles. At each
  pivot with r leaf neighbors their rays lie in an arc
  of at most 60°; only consecutive leaves can realize m.
  Thus M is at most the sum of max(0,r−1) over pivots.

## A shared-chord equality

For a minimum pair i,j of leaves with the same partner P,
suppose both have mixed minima to S,T. Put
```
         θ=2 asin(m/(2D)),     β=2 asin(m/2).
```
The two P-rays to the leaves are θ apart, and the rays to
S,T differ from their respective leaf rays by the same
unsigned angle α. As PS=PT=1,
```
             4D sin²(α/2)=m²−(D−1)²<m²/4,
```
so α<β/2. Both leaf rays must turn **outward** to their
corresponding mixed neighbors: equal turns give θ<β,
and inward turns give |θ−2α|<β. Either would violate ST≥m.

Also S,T are consecutive on B. Their angular separation
is below 2β on the unit P-circle. The short connecting
arc is in all the other unit disks by their short circle
cuts, and thus on the common boundary. No B-site can
intervene there since it would need at least β of angle
on either side. If ST=m then θ+2α=β, and as in 1685
the equal parallel chords ij,ST have the same bisector
ray. Consequently
```
       m=iS=w(m),   w(f)=sqrt(D²−f²/4)−sqrt(1−f²/4).
```
For two diameter partners separated by f≤1, their common
unit disks are at distance at least w(f) from the pivot
by projection on the bisector; equality is attained only
at the nearer common circle intersection. Moreover w
strictly increases. Thus, if m=w(m), every pivot having
a mixed minimum must have all its partner pairs at m.

Now M≥1 by the count. If M=1 then equality is forced
throughout: L=6 and R=13, giving m=w(m). Therefore the
unique active minimum is the only possible pair of
partners at any pivot. It cannot be shared by two pivots,
so the diameter graph would consist of one three-vertex
path and isolated edges, impossible on six active sites.

## The two possible shapes

Run the hull enumeration of 1710 **without** deleting pivot
flank slots. For a diameter fan of size d remove its d−2
intermediate leaves if d>2, as in 1710. Let r₀ be the total
removed. The surviving 6−r₀ active disks have positive
arcs by the argument there, since D(D−1)<1. Thus at most
4−r₀ same-block slots can be occupied by nonvertices.
For e marks (unit hull pairs) we have
```
          10−e ≤ j ≤ 4−r₀
```
where j is the nonvertex double count. Enumerate exactly
as in 1710 with e≥6+r₀, retaining only graphs with the
active minimum cap at least two. This is caps.py; it
applies the same tests to all unit pairs simultaneously.

Only four-edge graphs remain, all of cap two, so M=2.
There are 12 and 2 labeled possibilities with seven and eight
marks and degree list 111113, respectively. For 111122
there are 45, 18 and 3 with six, seven and eight marks. The first
shape is a three-leaf star and an edge, the second is
two three-vertex paths since a four-vertex path and
edge would have cap zero. In particular both active
minima join consecutive leaves: the two successive gaps
of the star or one at each of two pivots.

We cannot have L=6. For the star, the middle leaf cannot
turn outward simultaneously from both neighbors. For the
two paths R≥12; the two disjoint leaf pairs have disjoint
pairs of consecutive mixed neighbors by injectivity, so
at least one corresponding side has length m. Thus
m=w(m). Each pivot's mixed minimum must then be the
unique nearer junction of its two partners, since both
partner pairs already have length m. This gives a spoke
to every leaf, and the leaves' mixed minima give spokes
to both pivots. This contradicts
[1699](../n19-h9-six-diameter-endpoints-at-most-five-centers-1699/theorem.md).
It follows that L=5 and R=13. In particular D≤1+m
by any mixed minimum and a diameter partner.

## A thirteen-side obstruction

Every side of B has length m. At each vertex the interior
angle is at most 2 acos(m/2), since the rays to the two
neighbors are within acos(m/2) of the inward radius of
a supporting unit disk. Thus each exterior turn is at
least β. Take a chain of k≤6 sides between X and Y.
Two of its forward unit edge directions with indices
d apart have angle at least dβ: both intervening turns
around the polygon include at least d vertices. Thus
each pairwise dot product is at most cos(dβ), and summing
as for k successive equal rotations gives
```
      1=XY ≤ m sin(kβ/2)/sin(β/2) ≤ 2 sin(3β).
```
Here 6β<π since m<1/4. Hence m≥2 sin(π/36)>.1742
(use π>3.141 and sin x≥x−x³/6 at 3.141/36).

The four diameter lines and XY,XZ give
```
                  2γ + h + 2θ + m ≤ π.
```
Indeed each pair of rays to consecutive leaves determines
a gap of θ modulo π. Each other diameter not incident at
the pivot and each of XY,XZ crosses both rays, and the
vector between its intersections is a combination of
the ray directions with strictly opposite coefficient
signs, so cannot be inside the gap. The third ray at a
star pivot is outside by order. Similarly XY,XZ bound
an empty gap of at least YZ≥m. Its two adjacent gaps cost
at least γ each by inactivity. The remaining gap between
the two diameter components costs at least h: both cross
lengths in the oriented-vector sum are at most one.

If D≥1.2 then γ>.86, h>1.17, θ≥m/D>.1742/1.25
by D≤1+m, contradicting this bound. Thus D<1.2.
In particular p<1/2.

Suppose any reduced pivot flank is occupied by a nonvertex.
Its length f is m or at most 2m for the outer leaves of
the star. By bisector heights as in 1710,
```
 m ≤ w(f) ≤ (D−1)/sqrt(1−f²/4) ≤ (D−1)/sqrt(1−m²).
```
The middle inequality follows by rationalizing and using
sqrt(D²−f²/4)≥D sqrt(1−f²/4). Thus
```
       D ≥ 1+m sqrt(1−m²) > 1+.1742(.97) > 1.1689
```
by m≤π/13. At 1.1689 we have γ>.7965, h>1.088.
All four decimal angular comparisons here follow by
substituting the rational lower bound
1−x²/2+x⁴/24−x⁶/720 for cos x at the stated bound on
γ or h/2. Now
```
  2γ+h+2θ+m > 2(.7965)+1.088+2(.1742)/1.2+.1742 > 22/7,
```
a contradiction.

## Nonflank slots

We have proved the same forbidden flank condition used
in 1710, but not the weak gap. Hence both available
nonflank slots must be occupied and e=8. The five
degree-list rows above at e=8 are among the full tests
of 1710; for clarity here are the exact ledger entries
(diameter pairs, marks, slots, test and word).
```
15161728 0203040514182738 1278 full2 210873
15162728 0203040514172638 1267 full1 210763
15262728 0203040514162538 1256 full0 218653
16172838 0304050615182748 1278 full1 125780
16263738 0304050615273648 2367 full0 328764
```
Those word tests need the two actual double sites,
the specified six hull letters and the palette extension
to seven further nonvertices, all available here.
Rerun full.cpp with the same p≤1/2, replacing the weak
minimum lower bound w(1) by D−1 as proved above.
All three modes close in 728,066 terminal primary boxes,
none open. This rules out full support.

Run with assertions enabled:
```sh
python3 -B caps.py > actual.txt
g++ -std=c++20 -O3 full.cpp -o full
./full >> actual.txt
diff -u replay.txt actual.txt
```
