# A forced bisector excludes both remaining matching labels

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132, suppose all seven strict
hull vertices H are diameter-active and each has a spoke at
the second-largest length to the twelve sites I off H.
There cannot be five pairs at that length in H and fifteen
spokes with all twelve sites strict in I.

By the [equilateral reduction](../n19-h7-five-pair-equilateral-core-1316/theorem.md)
only two labels remain. We exclude them both. This statement
is scoped to the indicated sector, not all seven-hull cases.

Normalize the second-largest length to 1. The diameter is D>1,
and the inner diameter R<1 is the third-largest length. All
sites of I are supported, so each is in at least one contact
list of the hull centers. The minimum length μ must occur
at least twenty times.

## A transversal for each forced center

In the two labels let b be the number of nonsmooth inner
sites. Label them 0 through b−1 in inner cyclic order. A
smooth site is a single contact strictly between two others
on one center's arc. Each C_i records the first and last
contacts of H_i, repeating a singleton. The R-graph E
of I is a matching. The data are
```
 b   C_0 C_1 C_2 C_3 C_4 C_5 C_6    E
 8    01  22  34  44  56  67  77    04 15 26 37
 9    01  23  45  55  67  78  88    05 16 27 48.
```

Use the [swap lemma](../n19-h7-three-pair-smooth-placements-1260/theorem.md)
as in the [sterile-center argument](../n19-h7-sterile-sixteen-spokes-closed-1261/theorem.md).
Specifically if K consists of eight sites of I with no R-edge
and at least three of the other four each have just one
R-neighbor there, then every hull vertex has a neighbor in K
at 1 or R. The lemma uses the strict twelve-site I, its palette
with at most six lengths below R, the global ten-circle cap
and strictness of the hull vertex, not the number of marked
hull pairs or spokes.

Here is a direct application to the displayed labels. For
center H_i with first contact L, take any edge ab of E
disjoint from C_i. Both H_i and L are in the radius-R lens
about a,b since neither endpoint can be an unlisted smooth
contact. Each half of the lens cut by ab has diameter R and
two sites different from a,b in that half are strictly closer
than R. Indeed take ab horizontal; bound the horizontal
separation using the farther endpoint from the higher site
in the half, and the vertical separation by that site's
height. For non-endpoints the horizontal bound is strict,
as both horizontal coordinates are interior. Since H_i L=1,
these sites are on opposite sides. A nonsmooth inner site
different from a,b on the side opposite L therefore has
distance strictly below R to H_i.

The following table gives each center's pool of labels not
excluded by this test over all such edges. The side of the
line is read from cyclic order in I. Each displayed T avoids
the pool and selects one endpoint per R-edge, including also
the isolated label when b=9.
```
 b   i    pool    T       possible smooth arcs
 8   1    123     0567    none
 9   0    0128    34567   0
 9   3    456     01238   2
 9   4    5678    01234   4 or 5
 9   6    078     12345   5
```
Take K to be T together with all 12−b smooth sites.
It has eight sites and each of the four omitted sites
has exactly one R-neighbor in K. Hence H_i must have a
smooth neighbor at 1 or R.

Such a neighbor lies either on its own arc or on an arc
sharing an endpoint with C_i. Indeed if neither endpoint
of a different arc were at unit distance from H_i, both
would be within R, so on that arc's unit circle every
intermediate contact would be strictly closer than R by
the short-arc inequality. A singleton cannot contain a smooth
contact. This proves the last column.

Thus b=8 is impossible. For b=9 the three smooth sites must
be one each on arcs 0,2,5. In particular the smooth contact
X on arc 5 must be at distance R from **both** H_4 and H_6:
it is the only possible smooth neighbor for each, and its
only unit contact is H_5.

## A bisector and a narrow cone

For b=9 the diameter and unit graphs in H are
```
 G=03 04 15 26,       M=02 14 16 25 36.
```
Write S=H_1, A=H_4, C=H_5 and B=H_6. We have
```
 SA=SB=CX=1,   XA=XB=R,   SC=D,   AB<=R.
```
Consequently X is on the perpendicular bisector of AB,
which also contains S. The angle ASB has half-angle
0<γ<π/6. Put v=SX. The point X is on the internal
bisector ray since XA<SA, and
```
 R²=1+v²−2v cos γ,    μ<=v<=R,
 v<=1/(2 cos γ)<1/√3.
```
Here SX<=R because X only contacts C. The ray SC lies
strictly inside the angle ASB by cyclic order and convexity.
Thus α=angle CSX satisfies 0<=α<γ. Put
```
 p=D²−1=2Dv cos α−v²,    Δ=1−R²=2v cos γ−v².
```
Then p>Δ>v² and
```
 (D+R)(D−R)=p+Δ > v(√3(D+1)−2/√3) > v(D+R).
```
The last inequality uses D>1, R<1 and
2(√3−1)>2/√3. In particular D−R>μ.

At any hull site i and any fixed diameter neighbor j,
every minimum neighbor Z of i with jZ<=1 satisfies
```
 cos(angle jiZ)>=(p+μ²)/(2Dμ)>=(p+v²)/(2Dv)=cos α.
```
The middle inequality is monotonicity up to sqrt(p).
The cone half-angle is strictly below 30 degrees, so
there is at most one such Z, including in case of ties.

## The minimum-edge count

First count pairs meeting H. Vertex 0 has no mixed minimum
edge: such an inner neighbor would be within one and at
distance at least D−μ>R from both its diameter neighbors
3,4, hence a common unit contact. Their lists are disjoint.
Each of the other six centers has just one diameter partner.
Every mixed minimum is chargeable to its hull endpoint's cone.
The only pair sharing a diameter partner is 34. Any other
hull minimum can be charged to a nonzero endpoint: the other
endpoint is not a diameter neighbor of its partner, so belongs
to the same cone. Thus at most **6+1=7** minimum pairs meet H.

Finally at most twelve minimum pairs lie in I, by the
[supporting-normal argument](../n19-h7-four-pair-seventeen-closed-1292/theorem.md).
Here are details in this application. The crossing diagonals
03 and 15 in H have all four cross-distances at most one,
so D<=√2 by Ptolemy. The perimeter of I lies between 12μ
and πR by the width integral for convex polygons. At a
minimum pair in I take unit outward radii of supporting
disks centered at their respective hull contacts. The
difference of these vectors has norm at most
D+μ<=√2+π/12<√3, so their angle is less than 120 degrees.
Their projections on the chord are strictly opposite since
each disk contains both sites. On the side of the chord
facing the shorter interval of normal angles, a third site
would have base angles at the two endpoints summing to less
than 120 degrees: the supporting half-planes bound the angles
by the deviations of the normals from the perpendicular on
that side. The angle opposite the minimum chord would then
exceed 60 degrees, impossible even with ties. Thus every
inner minimum pair is a polygon side.

The resulting total at most 7+12=19 contradicts the
required twenty pairs. This excludes the second label.

## Replay

The short checker pins the two input rows, tests the
transversals, lists the possible arcs, checks the unique
smooth allocation among 35 in the second case and verifies
the graph and charging data. The inequalities above are
analytic. Run with assertions enabled:
```sh
python3 verify.py ../n19-h7-five-pair-equilateral-core-1316/receipt.txt
```


## Seven-hull roll-up

In the nineteen-point exactly-nine-distance search with seven strict
hull vertices, the five-pair sector is now excluded. All hull
vertices are diameter-active by [1228](../n19-h7-active-centers-1228/theorem.md)
and nonsterile by [1275](../n19-h7-sterile-all-strict-1275/theorem.md).
The [spoke bound](../n19-h7-spoke-bound-1234/theorem.md) and the
[eighteen-spoke exclusion](../n19-h7-two-pair-closed-1247/theorem.md)
leave fifteen through seventeen spokes at five hull pairs. The
[seventeen-spoke proof](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md)
excludes seventeen, and the [three-junction proof](../n19-h7-five-pair-three-junction-closure-1305/theorem.md)
excludes sixteen and forces strict inner convexity at fifteen.
The [equilateral-core reduction](../n19-h7-five-pair-equilateral-core-1316/theorem.md)
leaves exactly the two labels excluded here.

The other results leave only the **four-pair, sixteen-spoke,
all-strict** seven-hull branch: the spoke bound excludes zero
or one hull pair, [1247](../n19-h7-two-pair-closed-1247/theorem.md)
and [1312](../n19-h7-three-pair-reversed-closed-1312/theorem.md)
exclude two and three, and [1233](../n19-h7-high-second-distance-complete-1233/theorem.md)
excludes six or more. For four hull pairs, the spoke bound,
the exclusion of eighteen spokes, and [1292](../n19-h7-four-pair-seventeen-closed-1292/theorem.md)
force sixteen spokes; [1296](../n19-h7-four-pair-sixteen-strict-1296/theorem.md)
forces all twelve inner sites to be strict. This remaining branch,
and the full nineteen-point case, are not closed here.
