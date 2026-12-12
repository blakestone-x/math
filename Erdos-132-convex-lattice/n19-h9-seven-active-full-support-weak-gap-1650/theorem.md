# Full support excludes the strict gap at seven active centers

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 suppose there are nine strict hull vertices,
exactly seven diameter endpoints, and all seven have a unit contact
to a nonvertex, normalizing the second-largest length to one.
Suppose also all ten nonvertices have unit contacts. Then the
diameter D and minimum m satisfy
```
                  D²−1 ≤ m²+sqrt(3)m.
```
The diameter graph consists of a three-vertex path and two isolated
edges. No pivot flank has its disk junction occupied by a nonvertex.
There are at most four nonvertex doubles, hence at most fourteen
spokes. With six unit hull pairs this forces exactly four doubles
and fourteen spokes.

## The minimum budget

Write C for the seven diameter endpoints, I for the ten nonvertices,
X,Y for the other two strict hull vertices, B=I union {X,Y}.
By [1641](../n19-h9-seven-active-two-vacant-junctions-1641/theorem.md),
XY=1. Thus every diameter crosses XY. Assume for contradiction
```
                   D²−1 > m²+sqrt(3)m.                    (1)
```
We detail which parts of
[1646](../n19-h9-seven-active-at-least-six-marks-1646/theorem.md)
apply. Do not assume any number of unit hull pairs or that
there are five doubles.

* All centers are active and conversely. Diameter edges are
  bipartite across XY, disjoint edges cross and the fan bound
  gives maximum degree two. Thus the same path partitions
  7, 5+2, 4+3, 3+2+2 are exhaustive. The three-diameter
  packing of 1646 gives D<5/4 independently of any contact
  count. Under (1), m<3/10.
* Each point of B is supported by a unit disk containing B,
  at a center for a point of I and at the opposite inactive
  point for X,Y. Thus B is strictly convex. At a minimum
  pair the two supporting normals differ by at most D+m,
  below sqrt(3), so the shorter normal turn is under 120°.
  As in 1646, any intervening point would see the minimum
  chord under more than 60°, impossible. There are at most
  twelve minimum pairs in B, all sides.
* The exclusive-partner argument of 1646, using (1), m<3/10
  and the absence of triangles and four-cycles, gives at most
  one minimum in C, only between leaves of a three-vertex
  component. There are at most seven minima between C and B
  by the 30° cone at each center. In particular all three
  bounds must be attained, since the minimum occurs at least
  twenty times. All B-sides have length m. The diameter graph
  is a three-vertex path U,P,V and two isolated edges, with
  UV=m.
* In this equality case the cone argument of 1646 places
  the respective minimum neighbors S,T of leaves U,V on
  the unit circle at P, with S,T distinct. To recall the
  reason, if US=m then any point at distance one from S
  and at most one from P must be a diameter partner of U.
  This rules out S=X or Y, using the other inactive point.
  Each support is P, since the only other possible center
  at diameter distance from P besides U is V, which has
  VS≤2m<1. This applies also at V, and sharing a site
  would violate 60° minimum separation at it. No count
  of singles is used in these facts.

## Equal parallel chords even without an occupied flank

The three disjoint diameters, choosing just one edge of the
three-vertex component, have no further diameter among their
six endpoints. Two of their lines make a smaller angle γ≤π/3.
Adding suitably oriented vectors gives 2D cos(γ/2)≤2 by
the sum of the two cross-pair lengths. Thus D²≤4/3.

Since XY=1, the shorter chain in the twelve-sided polygon B
contains at most six sides of length m, so m≥1/6. Write
```
   θ=asin(m/(2D)),   η=asin(m/2),   β=angle UPS=angle VPT.
```
The last equality holds by the three side lengths. The angle
between PU and PV is 2θ. We have β<θ: angle USP is greater
than 150° by (1) as in 1646, so β is acute or zero with sine less
than m/(2D) (the collinear case gives zero directly). Relative to the bisector of PU and PV, the rays
to S and T therefore lie at signed angles θ±β and −θ±β
respectively. Since ST≥m their angular separation is at
least 2η>2θ, requiring both choices outward. Thus their
separation is 2(θ+β)<4η<π.

The chord ST must be a side of B. Otherwise another B-site
belongs to the open half-plane cut off by ST away from P, as
B is strictly convex. It lies in the short unit disk cap at P.
On either half of that cap, distance to the nearer end of ST
is less than m: on the corresponding boundary half-arc this
follows by angular width θ+β<2η, and the whole half-cap lies
in the convex hull of that arc and the midpoint of ST, also
at distance sin(θ+β)<2sin η=m from the end. This is impossible.

Consequently ST=m. In coordinates based at P along the common
bisector the two chords UV and ST are perpendicular to that
bisector, both of length m, with the respective ends U,S on
the same side. The abscissas are sqrt(D²−m²/4) and
sqrt(1−m²/4). Since US=m this gives
```
    D²=1+m²+2m sqrt(1−m²/4)
       >1+1/36+(1/3)(11/12)=4/3,
```
where m<3/10 gives the strict root bound. This contradiction
did not use any occupancy at the flank UV. It proves the
claimed weak gap.

## Remaining shape

The two hull slots of X,Y are distinct and their corresponding
junctions cannot be occupied by nonvertices, by the insertion
argument of 1646 applied to each separately; the argument
needs every center to have a spoke and XY=1, but no count
of vacancies. Every pivot flank consists of two consecutive
centers on the same open chain of XY, hence its slot is neither
of those two. As in 1646 its length h is strictly below one
by the diagonal sum and degree bound. If its junction were
occupied by a nonvertex, its distance to the pivot would be
```
     sqrt(D²−h²/4)−sqrt(1−h²/4)
       < sqrt(D²−1/4)−sqrt(3)/2,
```
contradicting the weak gap. Distinct pivots give different
flank pairs because a diameter four-cycle is impossible.

Let j count nonvertex doubles and e unit hull pairs.
By [1637](../n19-h9-seven-active-eight-marks-closed-1637/theorem.md)
and 1646 we have e=6 or 7. Since there are 10+j spokes,
e+10+j≥20, hence j≥3. Thus of seven junctions at most
four are vacant of nonvertices. Two vacancies are required
by X,Y and one further vacancy per pivot, so there are at
most two pivots. Among the four path partitions only
3+2+2 qualifies, with one pivot. Therefore j≤4, and
when e=6 equality is necessary. No untested shape is
claimed realizable. The argument does not exclude
unsupported nonvertices.
