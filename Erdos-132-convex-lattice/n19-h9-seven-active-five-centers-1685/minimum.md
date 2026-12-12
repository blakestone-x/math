# A same-partner minimum forces a second active minimum

In the nineteen-point exactly-nine-distance counterexample
setting for Erdős–Pach #132 suppose there are nine strict
hull vertices, seven diameter endpoints A and five centers.
A center is a hull vertex at the second-largest length,
normalized to one, from a nonvertex. Let I be the ten
nonvertices, X,Y the inactive hull vertices and
`B=I∪{X,Y}`. Write D for diameter, m for minimum, p=D²−1.

**Proposition.** Under the strict gap
```
                     p>m²+sqrt(3)m,                       (1)
```
at least two minimum pairs lie within A, and
```
           D−1 ≤ m ≤ π/12 < 11/42,      p < 3/5.
```

Use the counting and slot setup of
[1679](../n19-h9-seven-active-five-centers-weak-gap-excluded-1679/theorem.md),
before its weak-gap flank test. In particular XY=1,
all ten nonvertices are supported, and the diameter
graph G on A is a forest without isolates. Every diameter
crosses XY. The set B has diameter one, and all its sites
are exposed on the intersection K of the unit disks at all
nine hull vertices: each nonvertex has a unit contact and
X,Y have each other. Thus its twelve sites are strictly
convex. The perimeter bound for a convex polygon of diameter
one (integrate its projection widths) gives 12m≤π.

## Counting the three sorts of minima

First D<4/3. There are two disjoint diameters: otherwise
the forest is a star, forbidden since a pivot cannot have
more than two centers among its partners by the
[fan bound](../n19-h6-diameter-fan-1198/theorem.md).
Consider those two lines and XY modulo π. The angle
between the two diameter lines costs at least
g=2 acos((D+1)/(2D)), since the norm of the sum of two
diameter vectors oriented at the smaller angle is at
most D+1: among the two cross lengths at most one is D,
or there is a four-cycle. The angle between either and
XY costs at least γ=acos((3−D²)/(2D)) as the corresponding
sum has norm at most two. Here D≤2 by comparison through X.
Thus 2γ+g≤π as in
[1653](../n19-h9-seven-active-four-directions-1653/theorem.md).
Both increase with D; at D=4/3,
cos γ=11/24 < sqrt(15)/8=sin(g/2), impossible.

**Within B.** All minimum pairs are sides. For any such
pair the chosen unit contact normals differ in norm by at
most D+m<sqrt(3). Their shorter turn is below 120°.
An intervening B-site would see the chord under more than
60°, impossible for a minimum pair. This is the boundary
order argument of
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md),
using B on K, with the two inactive contacts included.
Thus there are at most twelve.

**From A to B.** At most seven, all ending in I. Indeed
for a minimum iZ with i in A and diameter partner P,
write l=PZ≤1. The angle γ′ between i−Z and Z−P has
```
 cos γ′=(D²−l²−m²)/(2lm)>sqrt(3)/(2l)≥sqrt(1−l²/4).
```
Thus angle PiZ is below 30°, giving at most one such
neighbor per i. If Z=X then angle YXP has cosine at
least l/2 since YP≤1. Thus angle iXY exceeds 90° and
iY>1, impossible. Likewise for Y.
We use the inactive-contact lemma of
[1674](../n19-h9-seven-active-six-centers-force-matching-1674/theorem.md)
below: these mixed minima form a matching, and for a
leaf they use a site supported only by its unique partner.
This is the local lemma, not the six-center conclusion:
K uses **all** hull disks, there are no diameter triangles
or four-cycles, X and Y lie in opposite open chains of
each diameter with their mutual unit contact in K, and
(1) and D≤4/3 hold. No unsupported-site bound is used.

**Within A.** Each minimum must join leaves with the
same diameter partner. Here are the estimates of
[1646](../n19-h9-seven-active-at-least-six-marks-1646/theorem.md)
with our D bound. Put the two ends at (0,0),(m,0).
An exclusive partner Q of the first has
```
     Qₓ ≥ (p+m²)/(2m) > sqrt(D²−1/4),   |Qᵧ|<1/2,
```
by (1) and squaring. An exclusive partner of the second
would be farther than D from Q since
2 sqrt(D²−1/4)−m>D (use D≥1 and m<11/42).
A common partner R has abscissa m/2 and
```
      QR² ≥ 2D²−Dm−D > 1,
```
using D−1<p/2, p>sqrt(3)m and D<4/3. This would
force a diameter triangle. Thus no exclusive partner
exists, and two common partners would give a four-cycle.

For each pivot with r leaf neighbors these leaves lie
on its radius-D circle in an arc of at most 60° by
pairwise distance at most D. Thus at most max(0,r−1)
of their pairs are minima, only between consecutive
leaves. Summing gives the cap in the incidence checker,
at most three over all 290 profiles. Even the crude
bound seven here suffices to see that some mixed minimum
exists: at least twenty minima are required since the
diameter is rare by the planar diameter bound. A mixed
minimum implies D≤1+m by comparison through its nonvertex
end to a diameter partner. This proves the size claims.

## The equality case

If there is at most one minimum within A, then
`1+7+12=20` forces equality everywhere. Every side of
B is minimal, and every active site has a mixed minimum.
Let i,j be the unique active minimum pair with common
partner P. Let S,T be their respective mixed neighbors,
distinct nonvertices each supported by P alone. Write
```
       β=2 asin(m/2),      θ=2 asin(m/(2D)).
```
These are the central angles of an m-chord on circles of
radii one and D. In particular θ<β. The angles iPS and
jPT have the same magnitude α≥0 since Pi=Pj=D, PS=PT=1
and iS=jT=m. Moreover
```
      4D sin²(α/2)=m²−(D−1)² < m²/4.
```
Indeed (1) implies D>1+sqrt(3)m/2 by squaring.
Consequently 2 sin(α/2)<m/2<2 sin(β/4), so α<β/2.

The shorter angular distance of S,T about P is therefore
at most θ+2α<2β. Both sites are on the same short P arc
of K: the shorter connecting circular arc lies in every
other disk by the cosine condition in
[1641](../n19-h9-seven-active-two-vacant-junctions-1641/theorem.md).
It cannot contain another B-site, since that would require
two angles of at least β each. Thus S,T are consecutive
on B and ST=m. Measure angles with Pi at zero and Pj at θ.
The two chosen rays have signed angles ±α and θ±α.
Equal turns leave separation θ<β; inward turns give
|θ−2α|<β. Hence they turn outward with θ+2α=β.
Both chord midpoints are on the common bisector ray,
and the chords are parallel with equal length m. This gives
```
        m=iS=sqrt(D²−m²/4)−sqrt(1−m²/4)=w(m),
        w(f)=sqrt(D²−f²/4)−sqrt(1−f²/4).
```

If any two partners of any active vertex have separation
f>m, that vertex has no mixed minimum: the two partners'
closed unit disks have nearest distance w(f)>w(m)=m
from it, by axial projection as in 1646 (f≤1 since
there is no diameter triangle). Thus every partner pair
must be the unique pair i,j. The diameter graph has
just one pivot with two neighbors and otherwise isolated
edges, path sizes 3+2+2. Part 1 of 1653 now gives D²<5/4
using only the three disjoint diameters with no additional
diameters on their six ends and the inactive unit pair.
Then (1) gives m<1/6. But the shorter chain by edge count
from X to Y on B has at most six sides, all minimal,
contradicting XY=1. This proves the proposition.
