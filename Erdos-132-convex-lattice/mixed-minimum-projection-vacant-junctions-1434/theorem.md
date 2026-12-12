# Short mixed pairs: injectivity and lost sides without occupied junctions

The following local criteria apply at arbitrary set size. They extend
the leaf projection argument of
[1423](../n19-h8-four-second-pairs-seven-center-two-unsupported-excluded-1423/theorem.md)
to vacant junctions, a possible noncenter diameter partner, and
losses from mixed minima at nonleaves. They impose no counts of
spokes, unit hull pairs or occupied junctions. They do not by
themselves exclude a hull size.

## Statement

For distinct planar sites let H be the strict hull vertices and
I the remaining sites, which may include nonvertices on hull
edges. Normalize the second-largest distance to one. Write D
for the diameter, m the minimum, G the diameter graph on H,
A its nonisolated vertices and N(i) the partner set of i in G.
All distances touching I are at most one by strict convexity
of squared distance. Call a member of H with a unit contact
to I a center. The centers form C; the sites of I having any
such contact form Y. These sites are called supported. Assume
```
   1 < D ≤ 4/3,               D²−1 > m² + sqrt(3)m.           (1)
```
A mixed minimum here joins A to I. The following apply.

1. **Projection loss.** If |Y|≥3 and i in A has a minimum
   neighbor Z in I outside Y, project i onto the intersection
   K of the closed unit disks centered at H. The projection is
   strictly between consecutive Y-sites on the boundary of K,
   and their chord is **longer than m**. This also holds for
   Z in H outside A. One may instead use just the disks at C
   whenever i has a diameter partner in C.
2. **Injective mixed pairs.** Assume G has no triangles or
   four-cycles and each of the two open hull chains between the
   ends of **every** diameter contains a center. Then mixed
   minima form a matching. Moreover, if a leaf of G has a
   mixed minimum to Y, that site has just one support, the
   leaf's diameter partner. In particular if the partner is
   not a center, a mixed minimum at this leaf must go to an
   unsupported site.
3. **Unsupported degree.** Under the extra hypotheses of 2,
   if D≤1.2, each unsupported site has at most three minimum
   neighbors in A union Y, **even if one additional vertex
   from H outside A is included**. Consequently it has at
   most two such neighbors outside A when it has a neighbor
   in A at the minimum. This assertion does not count its
   edges to other unsupported sites.

For example, the diameter graph conditions in 2 hold in the
eight-center, nine-hull geometry of
[1408](../n19-h9-four-second-pairs-eight-center-occupancy-1408/theorem.md):
a center-side diameter and a hull-side diameter are both
impossible, and there is only one noncenter. In that setting
the bound D<1.18 for graphs with pivots in 1408 works before
any mark enumeration. Thus (1) holds whenever a pivot flank
is occupied. There is no premise that *every* flank is occupied.

## Boundary order

Put e=D−1, p=D²−1. By (1)
```
 e > sqrt(3)m/2,      m < sqrt(D²−1/4)−sqrt(3)/2 < .38,
 D+m < sqrt(3),       D(D−1)<1.                              (2)
```
A single supporting disk exposes its contact by its outward
normal in the disk intersection.

Here are details on order used below. For either choice of K
in 1, the supported sites lie on its boundary. We need a
nonempty interior when tracing the boundary. Use the center of
the smallest enclosing disk of the sites. Its radius is at most D/sqrt(3)<1. Indeed its
center is in the convex hull of its extremal sites (otherwise
move slightly toward them); take at most three enclosing it.
Either two are opposite or some two have angle at least 120°
there. Thus K is a strictly convex disk intersection with interior.

For a point W on K's boundary at unit distance from a defining
vertex P, the outward unit normal n=W−P satisfies
```
        n·(R−P) ≥ |R−P|²/2 > 0
```
for every other defining vertex R. Thus n lies strictly in
the inward normal cone at P of the polygon of defining vertices.
For the all-H intersection used in 2 these cones are in
cyclic hull order. Normals of K traverse
the circle in the same cyclic order, allowing a turn at a
corner. In particular between two such contact normals, along
either chosen direction of the normal circle, there is a contact
normal for each intervening center, since each has a supported
site. The site may be at a corner. This observation holds even
for the K using all H: all off-hull contacts remain in every
additional disk.

If two chosen unit normals turn by less than 120° on the shorter
normal interval, the boundary portion traced in that turn has
the following property. For distinct points U,W,V in that order
on the portion, angle UWV exceeds 60°. Indeed all oriented
tangent directions lie in a sector of width below 120°. The
successive chord vectors from U to W and W to V lie in the
same sector by integration along the circular pieces. Their
mutual angle is below 120°. This proof includes endpoint
normals chosen from the normal cones at corners.

## Proof of 1

The projection X of i onto K satisfies
```
      |iX|≥D−1,        |XZ|² ≤ |iZ|²−|iX|² < m²/4.           (3)
```
The first inequality uses the disk at a diameter partner,
and the second is the convex projection inequality, since
Z belongs to every defining disk. Hence X lies on the boundary
and is not in Y, since Z differs from each member of Y.

Let U,V bracket X in Y boundary order. Suppose UV=m. Choose
any supporting unit normals at U,V from their centers. The
normals differ by at most D+m<sqrt(3). The shorter turn
therefore measures less than 120°, so its portion of the
boundary has no further Y-site: such a site would subtend UV
at more than 60°, impossible since its two distances to U,V
are at least m. As |Y|≥3, this portion must be the one
containing X.

Scale and reflect so U=(0,0), V=(1,0), X is above their line
and K is traversed clockwise from U to V along this portion.
The two outward normals take the form
```
       (−sin α,cos α),     (sin β,cos β),
       0<α,β<180°,         α+β<120°.
```
Indeed their horizontal signs follow by strict convexity, and
the clockwise turn is α+β. Any point of K strictly above the
line makes base angles at U,V at most α,β by the supporting
half-planes. It thus subtends UV at more than 60°. Therefore
Z is on or below the line.

The horizontal coordinate of X is strictly between −1/4 and
5/4. Otherwise, writing h>0 for its height, the dot product
of the two vectors from X to U,V is at least h²+5/16>h,
while the absolute cross product is h. Their angle would
be below 45°. By (3) the horizontal coordinate of Z lies
between −3/4 and 7/4 and its depth is below 1/2. Its distance
to the nearer endpoint is at most
`sqrt((3/4)²+(1/2)²)<1` in these units, a contradiction.

Thus each distinct bracketing side found in 1 is lost. This
does not count the same side twice when several projections
share it.

## Partner and support tests

We give the local estimates to make clear their range beyond
the particular parameters of 1408. If a mixed minimum joins
i to Z and P is any diameter partner of i, the angle at i
from iP to iZ is below 30°: the projection of iP on iZ is at
least (p+m²)/(2m)>sqrt(3)/2+m>sqrt(3)D/2, where D≤1+m.
This gives at most one mixed minimum at i. At Z the ray
to i makes angle below 30° with q_P=Z−P by
```
 (D²−|q_P|²−m²)/(2m|q_P|) > sqrt(3)/2,
 1 ≥ |q_P| ≥ D−m > a=1−.14m > .94 .
```

Suppose i,j share Z, with unit rays u,v from Z. They cannot
share a diameter partner, by 60° minimum separation of rays,
and ij≤2m<D. For any P in N(i), Q in N(j), both Pj and Qi
are at most one. Subtracting squared distances gives
```
           p ≤ m (q_P−q_Q)·(u−v).
```
If PQ≤1, the angle γ between q_P,q_Q satisfies
`sin(γ/2)≤z=1/(2a)`, by the cosine law. Thus γ+60°<180°,
and
```
 |u−v| ≤ 2 sin(30°+asin z)
       = sqrt(1−z²)+sqrt(3)z
       ≤ sqrt(3)+sqrt(3)(z−1/2) < sqrt(3)+m,
```
since z−1/2=.14m/(2a). This contradicts (1). Hence PQ=D
for **every** such pair of partners. Both i and j are leaves:
if i had two partners, they would give a diameter four-cycle
through i and Q, with Q≠i since ij<D.

For a leaf i with partner P and supported mixed site Z, every
support R other than P must satisfy PR=D. To verify this
disk margin test of
[1342](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md),
suppose PR=t≤1. Then iR≤1 since i is a leaf and R≠i.
On the unit circle at P, the direction Pi has angular margin
inside the disk at R at least
```
 acos(t/2) − acos((D²+t²−1)/(2Dt))
      ≥ π/3−acos(D/2).
```
The difference decreases in t on the feasible interval
D−1≤t≤1: on its interior the derivative is
`−1/sqrt(4−t²)+(t²−p)/(t sqrt(4D²t²−(t²+p)²))`,
negative immediately for t²≤p and by squaring otherwise
(the cross-multiplied difference is 4p(2t²−p)>0).
The sine of the last margin is at least e/sqrt(3) by
concavity of sqrt(4−D²) at D=1. But the acute or zero
angle iPZ has sine below m/(2D) by the sine rule and
the 30° bound at Z. So the radial projection along PZ is
strictly inside R's disk. Since P is in that disk, so is
Z strictly, a contradiction.

## Proof of 2

For any leaf i with partner P let X be on Pi at unit distance
from P. It lies on the open P arc of the disk intersection
using **all H**: for any R other than P, Ri≤1 (including
R=i), and the squared-distance identity on Pi gives
```
   RX² = (1−1/D) RP² + Ri²/D − (D−1)
       ≤ e²+1/D < 1.
```
In particular X is the convex projection of i; (3) applies
whether its mixed neighbor Z is supported or not.

If i and j shared Z, the preceding partner test gives leaves
with partners P,Q forming a diameter. Their projections X,X'
are each within m/2 of Z. At X,X' the normals differ by at
most D+|XX'|<sqrt(3). Thus a shorter turn below 120° connects
them. There is an intervening center by hypothesis, and a
supported site W on this portion by the boundary order. It
cannot be either projection since those lie on open arcs.
Nor can it be Z: the support test at both leaves would
make its center a common diameter partner of P,Q, giving a
triangle. Hence WZ≥m. Each of WX,WX' differs in direction
from WZ by less than 30° by (3), whereas angle XWX' exceeds
60° by the short turn. This proves injectivity.

Finally suppose i has a supported mixed neighbor Z, with
a support R distinct from P. Then PR=D. Apply the same
shorter-turn argument to X,Z with normals X−P,Z−R. Among
the intervening centers take the first S after P on this
chain. Then PS is not a diameter since there is no intervening
center between them. Its supported site W cannot equal Z
by the support test, or X by strictness of the open arc.
Angle XWZ would be above 60° but is below 30° by (3).
This proves the single-support assertion, including the case
of P not in C.

## Proof of 3

Now D≤1.2, so m<.225 by (2) and its square-root bound.
Fix an unsupported Z and consider four hypothetical minimum
neighbors in the stated set. For a Y-neighbor W with center
R use the vector q_R=Z−R of length at least 1−m>.775.
For an active neighbor use q_P as above, of length above .96.
For a possible inactive hull neighbor T take an outward unit
normal n exposing T in the entire set. All these directions
have pairwise angles below 110°. Indeed two q-vectors have
cosine greater than
`(2(.775)²−1.2²)/(2(.775)²)>−.2` by the cosine law
(if the numerator is positive no bound on the denominator
is needed); and n·q_R>−m since n·(T−R)>0. Use
`.225/.775<.3<sin(20°)` by the triple-angle formula.
There is at most one n.

There is at most one active neighbor by 2. If there is none,
each selected vector lies in the angular cell of its own ray
from Z, between the two angular midpoints with neighboring
rays. For q_R this follows since W is farthest from R among
these neighbors: all lie in R's unit disk. For n use its
exposing property. The vectors lie in a single arc of width
below 110° by lifting about one (a span below 220° cannot
wrap to produce an angle below 110° unless already below
110°). Yet each cell has width at least 60° by ray separation,
so meeting all four requires two complete cells, impossible.

If one neighbor is active, take its diameter partner P.
The other three are in P's unit disk. With r=|q_P| they
point within 100° of −q_P since their cosines against it are
at least
```
           (r²+m²−1)/(2rm)>−.14/.96>−1/6
```
by r>1−.14m and sin(10°)>1/6. Order these three rays in
that interval. Their middle ray has both angular midpoints
within 70° of −q_P, by the two 60° separations. Its vector
lies between those midpoints by the same cell argument applied
to the three alone. Thus that vector makes angle above 110°
with q_P, again impossible. This completes the proof.
