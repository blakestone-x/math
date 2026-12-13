# At six centers the strict gap requires an unsupported site

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distinct distances and nine strict hull
vertices H, suppose exactly six vertices are centers: they have
contacts at the second-largest distance with nonvertices.
Normalize the second length to one, and let D denote the diameter
and m the minimum. Then
```
                D²−1 > m²+√3 m                                   (1)
```
implies that some nonvertex has no unit contact. In particular,
under (1), e+j≥11, where e counts unit pairs in H and j counts
nonvertices with two unit contacts. This addresses all nine
remaining induced diameter types of
[1720](../n19-h9-six-centers-one-or-two-isolates-1720/theorem.md),
not configurations outside these hypotheses.

## Diameter data

Write I for the ten nonvertices, C for the centers. By the
geometry of [1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md),
all distances touching I are at most one, I-pairs are below
one, and each site in I has at most two unit contacts. Thus
e+10−t+j≥20 if t sites have no contact: every length except D
must occur at least twenty times. We prove t>0 under (1).

Let S(i) be all diameter partners of i in H, and N(i)=S(i)∩C.
Write A for the active vertices (diameter endpoints), Z=H−A
and z=|Z|. By 1720, z≤1, all centers are active and one or
two centers are isolated in the induced graph. Set
```
     F={i in A : N(i) empty},      A'=A−F.
```
Importantly F includes **all** active vertices without a
center partner, not just the isolates among C. In particular
F is nonempty. Let M be the hull sides in A' with identical
singleton diameter neighborhoods at their ends, and
k=|M|+z.

Repeat the [1532 crossing census](../n19-h9-six-centers-diameter-graph-census-1532/theorem.md).
Enumerate diameter graphs on nine cyclic vertices recursively
in increasing edge order with all disjoint diameters crossing.
Take noncenters 0,u,v with u≤v−u≤9−v by rotation and reversal.
Require all centers active and none intermediate in any
diameter fan, at least eight active vertices, and one or two
isolates among centers. The resulting 2,151 raw labels
(allowing symmetries) satisfy:

* No diameter triangle or four-cycle. There exist three
  disjoint diameters such that at least two pairs of them
  have no further diameter on their four ends (the maximum
  number of such pairs is the score in the replay).
* For f in F with unique partner P and every R in N(P)−{f},
  both open hull chains between P and R contain a center
  outside N(P).
* k≤3. At equality (197 labels), F is a singleton and
  **both** open chains of **every** diameter contain a center.

The first test gives D<6/5. Indeed, on the direction circle
modulo π the three gaps sum to π. At least two gaps are at
least h=2 acos(1/D), the third at least g=2 acos((D+1)/(2D)).
Orient vectors to the smaller angle and bound the norm of
their sum by two cross lengths: at most two for a clean pair,
and at most D+1 otherwise by absence of a four-cycle. Both
bounds on angles increase with D. At D=6/5,
cos h=7/18<√23/12=sin(g/2), giving 2h+g>π. Consequently
(1) gives m<.225, D+m<√3 and D−1>√3 m/2.

## Moving all of F into the inner polygon

Assume (1) and t=0. No minimum joins F to I. This is local
application 1 of
[1536](../n19-h9-six-centers-four-isolates-strict-gap-1536/theorem.md)
with its exceptional set empty by the second graph test.
To verify the scope, suppose fW=m with WR=1 and R in C.
Then fR≤1 by definition of F, whether or not f is itself
a center. For each partner P of f the disk-margin test in
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
forces PR=D (here P is not a center, and R≠f).
Two partners would give a four-cycle. With a unique P the
unit point X on Pf from P is the projection of f on the
intersection of the unit disks at **all H**, strictly in
every disk except P's, and |XW|<m/2. Indeed at any other
hull vertex Q,
```
          |QX|² ≤ (D−1)²+1/D < 1,
```
by interpolation; use the projection inequality and
D−1>√3 m/2 for the last distance. The short turn between
normals X−P,W−R is below 120° since their difference has
norm at most D+m. By the boundary order in 1434, this
portion contains a contact U in I of an intervening center
outside N(P). It cannot be X by strictness or W by the
same disk-margin test. Then angle XUW exceeds 60° by the
short turn but is below 30° by |XW|<m/2 and UW≥m.
This uses no chain hypothesis beyond the second graph test.

Put J=I∪Z∪F. It is strictly convex: each I-site is exposed
by its supporting center disk containing J, while every
inserted vertex is globally exposed. Every minimum in J
is a side:

* At two I-sites use their unit contact normals, differing
  by at most D+m<√3; at an I-site W and an inactive vertex
  q use additionally a unit exposing normal n of q. Then
  n·(W−R)>−m for a center R supporting W. In either case
  the normals have separation below 120°. The shorter
  turn traces a chain whose edge directions span less than
  120°, so an intervening site would see the minimum chord
  under more than 60°, impossible.
* A minimum within H is already a side there, by the
  same argument using diameter-disk normals at active
  vertices. Two such normals differ by at most (D+m)/D;
  for an inactive endpoint use its exposing normal as
  above, with lower dot bound −m/D. There is at most one
  inactive vertex. A side remains a side in a subset
  containing both endpoints.

As in 1536, an active-active minimum joins vertices with
identical singleton diameter neighborhoods. Indeed at one
end i an exclusive partner P makes angle strictly below
30°−asin(m/(2D)) with the ray to the other end, by (1)
and the cosine rule. With p=D²−1, the strict comparison
uses
```
       (2p+m²)²−3m²(4D²−m²) = 4[(p−m²)²−3m²]>0.
```
Exclusive partners at both ends would be separated by more
than √3 D−m>D along the joining line. A common partner has
angle 90°−asin(m/(2D)), excluding an exclusive one since
diameter rays differ by at most 60°. Rule out two common
partners by absence of a four-cycle. Thus no minimum joins
A' to F, and each vertex of A' has at most one minimum to
I∪Z by the same strict 30° cone with any partner.

Let L count sides of J above m. There are at least two
transitions between F and J−F around J. If z=0 both are
lost, and if z=1 at least one transition touches I (otherwise
the single vertex in Z would separate F from I in a cycle).
Thus L≥2−z. Counting minima gives
```
     20 ≤ |M|+|A'|+|J|−L ≤ 17+k ≤ 20.
```
Consequently k=3, all M sides have length m, and every
vertex in A' has a minimum to I∪Z.

## Equality and a shared chord

Now F={f}. If Z={q}, then fq=m, since the unique lost side
is from f to I. No other active minimum can end at q.
Indeed for any active i with iq=m and any partner P of i,
angle iqP exceeds 150° by (1) and qP≤1. All hull rays
from q lie in an open semicircle. Two minimum rays cannot
lie in the same outer 30° zone by 60° separation. In opposite
zones their partner rays would be over 120° apart at radii
at least D−m, giving distance greater than √3(D−m)>D.

Hence every vertex of A' has a minimum in I. In addition
all but at most one side of the polygon I have length m:
deleting f, or the consecutive block f,q, leaves an unbroken
chain of minimum sides. The final chain test at k=3 permits
[1434, part 2](../mixed-minimum-projection-vacant-junctions-1434/theorem.md):
the mixed minima are injective, and a leaf's mixed neighbor
has just one unit contact, to that leaf's unique partner.

Take an edge ij in M. Its two leaves with common partner P
have mixed neighbors U,V on the unit P-circle. As in
[1714](../n19-h9-six-endpoint-full-support-excluded-1714/theorem.md)
use the local chord argument, not its endpoint hypothesis.
Put θ=2 asin(m/(2D)), β=2 asin(m/2), so θ<β. Both leaf rays
at P turn by the same unsigned angle α to the respective
mixed neighbors, with
```
     4D sin²(α/2)=m²−(D−1)² < m²/4,      α<β/2.
```
Equal turns give separation θ<β and inward turns give
|θ−2α|<β. Thus the turns are outward, giving separation
θ+2α<2β. Two edges in M cannot share an end: their other
ends lie on opposite sides on the common diameter circle,
requiring incompatible outward turns at that end.

U,V are consecutive on I. The short joining P-arc is
in every center disk (each cuts the circle in a short
arc or is the same disk), and no intervening site of I
fits since it would need angles at least β on both sides.
All I-sites lie on this intersection boundary. At least
two disjoint edges belong to M, and their image edges are
distinct by injectivity. Thus for at least one, UV=m.
The equal chords ij and UV have the same bisector ray and
parallel directions. Hence
```
   m=iU=w(m),     w(x)=√(D²−x²/4)−√(1−x²/4).
```

For any two diameter partners at separation x≤1 the distance
from their pivot to their two closed unit disks' intersection
is at least w(x), uniquely attained at the nearer common
circle intersection by axial projection. Since w increases
strictly, a pivot in A' having a minimum in I must have all
partner pairs at m and that I-site at unit distance to each
partner. So it has exactly two partners, both centers, and
their pair is in M (an active-active minimum cannot cross
from F to A', and F is a singleton).

Of the 197 equality labels, 83 have shared edges in M.
Among the others 96 violate this pivot restriction. For
the last 18 the checker finds z=1 and f has at least two
diameter partners. But fq=m implies equality in the same
two-disk test. Thus q lies on the open segment from f to
the midpoint of two partners, contradicting its being a
strict hull vertex. This proves the theorem.

## Replay

Run Python 3 with assertions enabled:

```sh
python3 -B verify.py | diff -u replay.txt -
```

The checker verifies the finite graph assertions, not the
geometric lemmas. This is neither an exclusion of the weak
gap nor a resolution of the nineteen-point case.
