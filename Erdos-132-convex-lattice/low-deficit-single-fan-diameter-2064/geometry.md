# Three local facts for a split diameter

These lemmas accompany the [account](theorem.md). They use
[the pinned order](../exposed-targets-pinned-distance-degree-1899/theorem.md)
(1899), [the matching barrier](../diameter-matching-circumradius-barrier-1926/theorem.md)
(1926), and [junction locality](../matching-junction-locality-1963/theorem.md)
(1963). Pair names may denote distances. All terminating
decimals are rational bounds.

## 1. Locality for a forest of edges and two-edge stars

Assume that the diameter graph consists of h≥4 disjoint
components with one or two edges each, and isolated vertices.
In particular each two-edge component has form P–U–Q, a
fork. Use A for the diameter endpoints and K for their
closed unit-disk intersection; D>1,1,d are the largest
three distinct lengths, with the second normalized to one.
Here and below all comparisons are at these **original**
lengths. No subconfiguration is assumed to have retained
the three ranks.

The components have two opposite blocks in active cyclic
order. Each leaf pair P,Q is a single block, opposite its
pivot U, and all other blocks are singletons. Indeed disjoint
diameters cross, so every other diameter has one endpoint in
each of the two open chains U to P and Q to U, with leaves
named so the gap PQ avoids U. Keeping one leaf of each fork
leaves a matching in which crossing forces the mate shift by h.
This proves the asserted block order and shift. Gaps within
leaf blocks are called seams; the others are ordinary. Each
ordinary gap gh between two consecutive blocks has a unique
opposite ordinary gap ab: ag,bh are diameters and a,b are
consecutive facing endpoints of the opposite blocks.
Orientations are interpreted on a lift of the cyclic order.

We recall the scale check of [1926]. The diameter directions
of such a transversal occur in their cyclic order, by the
ordering of supporting normals of a convex polygon. Consecutive
and two-step turns of size at most π/h and 2π/h respectively
exist on the projective half-period by averaging. Regrouping
the sum of the corresponding two oriented diameter vectors
as two cross vectors gives

    D cos(π/(2h)) ≤ 1,           D cos(π/h) ≤ d.

For the second bound the cross lengths are strictly below one:
they are at offset h−2 from the pin, so there is an intervening
nonmate on the angular scan from the mate, with distance ≤1.
Here use [1899] at scale D, as all active sites are exposed by
their diameter disks and all directions from an endpoint are
acute to its mate direction. This also proves existence of d
in the original configuration, and every active side and
two-step chord is ≤d: for different blocks take a transversal
containing both actual endpoints and use h≥4; for siblings
the scan from the mate passes at least two other blocks first.
In particular D≤√2 d, D²<1+d².

Each active circle supplies a positive connected arc to ∂K.
For a singleton block, take the unit step from the center
toward a mate. All other disks are strict by convexity on
the diameter, except possibly at the second mate of a pivot.
The latter is also strict since squared distance is
(D−1)²+PQ²/D<1 (PQ≤1 and D<1.084). At a seam write

    P=(−w/2,0), Q=(w/2,0), U=(0,H), J=(0,H₀),
    H=√(D²−w²/4), H₀=√(1−w²/4).

Every site other than U,P,Q and every point of K has
height ≤H₀, so J is strictly nearer to each than U is.
This statement includes comparison to any other active
center, all of which are within one of U. Since UJ<1,
this proves J is in K, with exactly P,Q tight. Their
circles meet transversely, giving positivity of the leaf
arcs. Each arc is connected because every other disk cuts
its circle to a short arc. As in [1926] the cyclic order
of positive arcs is the active order, and no point has
more than two active supports. Thus J is the seam junction;
it also witnesses unit-scale visibility of P,Q, even if
not a site. Any other active center's radial unit step
witnesses visibility since it is in K and lies on a
diameter segment. Each such witness is within one of
every point of K, including virtual junctions.

**Junction locality.** Let X be any actual inactive site
on ∂K with active support list H(X). For an ordinary gap
ab let W be its junction, i.e. the point of K with active
supports a,b, not necessarily an actual site. Then

    H(X)∩{g,h}=∅  ⇒  XW<d

where gh is the opposite ordinary gap. For the seam
junction J the analogous conclusion holds if U∉H(X).

For the seam this follows from XJ<XU≤d. For an ordinary
gap, if W lies in conv A it lies even in conv{a,b,g,h}.
Indeed if it were outside this quadrilateral it would
insert strictly across gh: all four endpoints remain
strictly exposed by the disks at their mates, and Wa,Wb
cross bh,ag respectively by strict diagonal sums. Those
two crossings force insertion between g and h in the
four-point order. This contradicts gh being an actual
side of the active polygon.

Hence with W in conv A we have W in conv(A minus H(X)).
This is immediate if H(X) misses a,b. If it contains a,
deleting one vertex or two consecutive vertices only
removes a cap contained in the triangle or quadrilateral
formed by those vertices and the two flanking neighbors.
All its vertices are within two steps of a, so the cap is
within d of a, whereas aW=1. Similarly for b. Each retained
vertex is within d of X and W is not itself active. Strict
convexity now gives XW<d.

If W lies outside conv A, the same crossing test forces
insertion between g and h in the full polygon. Use the
exterior comparison (1) of [1963] on every ordinary side
with its opposite endpoints as witnesses; the two mates
are on the inner side of the line, their cross distances
are ≤1 and their separation is ≤d. On a seam PQ with
common mate U use the common-witness version: a point
on the outer closed side within one of U is closer to
both P,Q than PQ. Indeed in the seam frame the point
has height y≤0, horizontal displacement z with
z²+y²≤1−H²+2Hy<w²/4, giving the assertion by the
triangle inequality via the midpoint. The same
comparison (1) on gh gives Wg,Wh<gh. On the two new
sides Wg,Wh use witnesses b,a and a,b respectively,
with the first radius one, the second D. Thus in the
enlarged polygon any edge seen from its outer closed
half-plane loses both endpoints as candidates at
distance ≥d from X.

Now scan from X as in the angular argument of [1963].
If XW≥d it is acute to each active unit ray since
W is in K. From a nearest such ray to W on this short
interval at least one of g,h intervenes, by far-chain
order. The witnesses above preserve unit visibility
even after W is added. The intervening site is within d
of X, so the acute scan [1899] gives XW<d, a contradiction.

**Consequence for singles.** Two actual singles can be
at distance d only if the support of the second is an
endpoint of a gap whose opposite touches the first
support (opposite of a seam interpreted as its pivot).
Indeed distance to the first single on the second
support arc is strictly smaller in the open arc than
the maximum at the two ends: viewed from that center
all points involved are acute to a common mate ray.
The same condition holds after reversing the roles.
In particular singles on opposite leaves of one fork
cannot tie. At a single fork with lifted order
T,P,Q,R,…,T′,U,V,…, diameters TT′,PU,QU,RV,
there is no tie between a P-single and a V-single, or
between a Q-single and a T′-single, when those neighboring
components are ordinary edges.


## 2. Bisecting the pivot arc when δ≤p

Write w=2a, hence P=(−a,0), Q=(a,0), U=(0,H),
J=(0,H₀), H=√(D²−a²), H₀=√(1−a²), and put
δ=1−d², p=D²−1. Assume δ≤p. Define W₀=(0,H−1)
whether or not it is a site. This is on C_U, strictly
inside that arc: the two radial unit steps from U toward
P,Q are strict at all other active disks, and every
intermediate position on this short U-arc is also strict
there by the equal-radius cosine comparison. In particular
W₀ is the midpoint along this arc between those steps.

**Bisector inequality.** If BP≤1, BQ,BU≤d then
BW₀<d. The same holds on interchanging P,Q. Indeed

    H(BW₀²−d²) =
        (H−1)BU² + (BP²+BQ²)/2 − D² + Hδ.

When H≥1, including H=1, the right side is at most

    H−D²+δ/2 ≤ D−D²+p/2 = −(D−1)²/2<0.

When H<1 discard the first nonpositive term instead to
get at most −p+(H−1/2)δ<0.

From now on take just a single fork with active order T,P,Q,R,…,T′,U,V,…
and ordinary diameters TT′,RV. Call the left part of C_U
the portion from J(T′,U) up to but not including W₀, the
right part from W₀ (excluded) to J(U,V). The names refer
to the x-coordinates of the two parts: the arc meets the
vertical only at W₀, and the two radial steps have negative
and positive x-coordinates respectively.

* Take any ordinary position B on C_P except J, where
  ordinary means a site having at least one active unit
  partner and no unit partner off the active set. Then
  BQ,BU≤d since no third support occurs and U does not
  neighbor P. Thus BW₀<d. The right endpoint J(U,V)
  is strictly within d of B by locality: its opposite
  gap QR is disjoint from the possible supports P,T.
  By the short-arc comparison the whole right part is
  strictly within d of B. Therefore every d-contact
  of B on the pivot arc is on the left. Moreover among
  any list of sites on the pivot arc all within d of B,
  such a tie can only use the leftmost position in the
  arc order (farthest toward J(T′,U)). Reflect for Q.
* For flanks take N the immediate preceding neighbor of U
  in the polygon of actives and cut endpoints, so either
  T′ or an intervening cut endpoint on the T′U side.
  Then UN≤d since it is a polygon side, NP≤1 and NQ≤d:
  from T′ one must scan past P on the far side of the
  mate, while a cut endpoint in the T′U interval can
  reach P but not Q at unit distance by crossing its
  cuts. Thus NW₀<d. At U the ray UN lies strictly beyond
  the right end of the arc in the direction of UR, by
  polygon order: the rays UT,UP,UQ,UR,UN occur in
  order. The arc cannot cross UR since the unit step
  on that ray lies outside V's disk. All considered
  directions lie in the interior angle of the polygon
  at U, since the arc is strictly between UT,UR. Hence
  distance from N to the positions of C_U decreases
  strictly from left to right. In particular any d-tie
  to N is strictly on the left. Reflect for the other end.
* Every site Y within d of all active sites has YW₀<d
  by the bisector inequality. In fact it has strict
  inequality along the entire subarc between the radial
  steps by strict convexity on UP,UQ and the angular
  comparison on the U-circle. Thus tightness at such a
  site cannot occur centrally.
* If the seam junction J is itself a site, one cannot
  apply the bisector inequality with B=J: both distances
  to the leaves equal one. With η=H−H₀>0 since D>1, for X on C_U

      XJ² = 1−2η(H−X_y)+η².

  Here H−X_y is the cosine from the downward ray UW₀.
  On each half the deviation increases from zero to an
  angle strictly below π (the upward direction misses
  P's unit disk). Thus the displayed quantity
  has its unique minimum at W₀ and increases strictly
  toward either end. Therefore J has at most one tie
  in each open half, and each tie to an ordinary
  U-position there uses the far end of that ordinary
  list. If the minimum equals d and W₀ is itself a site,
  no other U-position can be a site since J is not a cut
  endpoint. This lone pair costs one, paid by W₀ itself:
  W₀ is a single: it is strict on every other disk,
  and cannot be a cut endpoint since it lies in triangle
  PQU for H≥1 and otherwise exterior across the seam
  PQ, which cannot contain a cut endpoint by crossing
  both diameters. It has no active flank at d, cannot be
  tight to an unsupported pin, and cannot tie any other
  ordinary position. For the latter, a single on an arc
  other than P,Q can only reach a d-tie against C_U
  from the supports adjacent to the mate block P,Q,
  namely T,R, by locality. But for a T-single B the
  same estimate BW₀<d applies since BP,BQ,BU≤d, and
  likewise at R. In fact for any ordinary site other
  than J and those supported by U the inequality
  already gives this directly.


## 3. A seam and a unit leg: the four-charge obstruction

Keep the left labels and suppose T U = 1. Suppose
the ordinary junction X=J(T,P) and the seam junction J
are sites and

    TJ = XQ = d.

Then, writing N=T′, **no** W on C_U can satisfy

    WX=d,    NP∈{1,d},    NW∈{1,d}.                       (†)

This test at a single neighboring jump uses neither
the rest of the ordinary list nor a richness bound.

Put b=PT, w=PQ and α_r=acos(r/2). The angle
β=∠XPJ belongs to (0,π/3), since XJ≤d. Orient PT horizontally right and Q into the upper
half-plane. The arc C_P lies in the open angle TPQ:
J is inside triangle PQU, the arc is connected, and
neither boundary ray can be attained (the forward
unit steps beyond T,Q miss the respective mate disks).
Distance to T increases with the angle from PT, so
the order is PT,PJ,PX,PQ. Thus
∠TPX=α_b, ∠JPQ=α_w and
∠TPJ=α_b−β, ∠XPQ=α_w−β.
Subtracting the two squared lengths d² from one gives

    δ = 4b sin(β/2) sin(α_b−β/2)
      = 4w sin(β/2) sin(α_w−β/2).

For 0<r<1 the variable factor r sin(α_r−β/2)
equals sin(2 asin(r/2)+β/2)−sin(β/2), strictly increasing.
Hence b=w.

Let z=p/(2b), k=δ/p, A=√(1−b²/4), H=√(D²−b²/4),
θ=∠TPQ. We have

    cos ∠TPU=(b/2+z)/D,     cos ∠UPQ=b/(2D),
    2H b sinθ=p+b²(1−cosθ),   1−k=2b sinθ/(A+H).

The third expression expands UT²=1 in the seam frame;
the fourth uses TJ²=1−p+2(H−A)b sinθ. We record the guards

    b<.54,    A>.962,    k>.663,    1−k>.92 b².

Indeed, for b≥.54 the two cosines are at most .586 and .5
by convexity of b/2+.086/b on [.54,1]. This gives
cos θ<−.408 and b<.597 by TQ²=2b²(1−cosθ)<1.
Repeating with [.54,.597] gives cosine bounds .443 and
.299, hence cos θ<−.72 and b<.54, a contradiction.
Now H(A+H)>1.85, so

    1−k < (.172+2b²)/1.85,
    1.85(1−k)<p+d²/2 ≤ .5+.172(1−k/2),

giving the k bound. Moreover z≤1/2 by Ptolemy
D²≤PT·UN+UT·PN≤b+1. Thus θ>π/2 (the two cosines
are at most .77 and .27), and θ=2α_b−β<2α_b.
So sinθ>b A, giving 1−k>.92 b² since A+H<2.084.

For (†) write ν=0 if PN=1 and ν=k if PN=d.
Use coordinates

    P=(0,0), T=(b,0), X=(b/2,A),
    U=(b/2+z,u), N=(b/2−(1+ν)z,v),
    u=√(1−(b/2−z)²),   v=√(1−b²/4+(1−ν)bz−(1+ν)² z²).

The positive branches are forced by polygon order. Set

    l=(A−u)/z=(z−b)/(A+u),
    r=(A−v)/[(1+ν)z]=[(1+ν)z−b(1−ν)/(1+ν)]/(A+v).

Since UN≤d, (2+ν)z≤d<1, so u>.866 and v>.694.
For W=(ξ,y) subtract WX²=d² from WU²=1 to get
ξ=b(1−k)+ly. Substitution in WX²=d² gives

    (1+l²)y²−2By+C=0,
    B=A+lb(k−1/2),        C=δ−b²k(1−k).

Now |l|<.30, B>.881 and C<.172, so the polynomial is
negative at 1. Since |W P|≤1 the smaller root is required:

    y/b = k[2z−b(1−k)]/[B+√(B²−(1+l²)C)],
    −.61 b(1−k)<y/b<1.22 z.

But WN²=d² or 1, compared to WX², requires

    1−k+(l+r)y/b ∈ {ν/(1+ν), (ν+k)/(1+ν)}.             (‡)

This is impossible. Here are details of the strict estimates.
For ν=0, u=v and l+r=2(z−b)/(A+u); it has the sign of
z−b and magnitude at most 1.10|z−b|. The left side is
positive: any negative correction is bounded in magnitude by
.61·1.10bz(1−k) or 1.22·1.10 z(b−z)≤.336 b².
It is also strictly below k. Indeed a positive correction
is bounded by .61·1.10 b²(1−k) or 1.22·1.10 z²;
for b≥.26 use z<.331, while for b<.26 the first k
estimate gives k>.833 and z≤.5. These bounds are below
2k−1.

For ν=k we have

    −.68 b < l+r ≤ 1.76 z−b/2.

Indeed 1/(A+u)<.55, 1/(A+v)<.605 and
(1−k)/(1+k)<.203. A positive correction from y<0
is at most .61·.68 b²(1−k)<.041. For y≥0 a
positive correction is at most 1.22 z(1.76 z−b/2).
The following rational bounds use the displayed estimates
for k, z<1/(2+k) and bz<.086, with the left interval endpoint
used in the negative term:

| b interval | k lower | z upper | correction upper if positive, y≥0 | k/(1+k)−(1−k) lower |
|---|---:|---:|---:|---:|
| [0,.26] | .833 | .354 | .270 | .287 |
| [.26,.33] | .789 | .331 | .184 | .229 |
| [.33,.40] | .734 | .261 | .094 | .157 |
| [.40,.54] | .663 | .215 | .047 | .061 |

So the left side of (‡) is strictly below k/(1+k).
This proves the obstruction.
