# A rare-distance alternative up to a vanishing margin from the side-ratio limit

Let n distinct planar sites have diameter D and second-largest
distance one. Suppose their diameter graph consists of at least
three disjoint edges and isolated vertices. Write A for its
a=2f endpoints T_i in cyclic order, U_i=T_(i+f) for their
mates, and x_i=|T_i T_(i+1)| (indices modulo a). Put

    h=√(D²−1),    p=h²,    B=√(2−120p).

**Theorem.** Suppose

    0<h≤1/100,
    |T_i U_(i+1)|=|T_(i+1) U_i|=1,
    x_i / x_(i+f) ≤ 2−120p                  for every i.    (1)

If the second-largest distance is rich (more than n unordered
pairs), the third-largest exists. If both are rich, the minimum
occurs on strictly fewer than n pairs. In particular, besides
the diameter, at least one of these three ranks is rare.

This is a local condition, not a regularity assumption, and
allows arbitrary further sites subject to the stated conditions.
The side ratio 2 is where the opposite junction reaches the
side line in the disk construction below. We approach that
threshold as h tends to zero, not including equality. The
[balanced-side theorem](../balanced-side-matching-third-rare-1905/theorem.md)
has a different range: it specifies the third rank under stronger
balance but permits h up to 1/10. Here we allow an active
third-distance chord to compete with occupied junctions, and
use the minimum in that case.

## Geometry and conventions

Use the notation of the balanced-side theorem, repeating the
estimates for our wider range. Put X_i=x_i/h. The opposite
side lengths x=x_i, y=x_(i+f) satisfy xy=p. Indeed the full
cross-leg equations give the trapezoid

    T_i,T_(i+1)=(±x/2,0),     U_i,U_(i+1)=(∓y/2,H),
    H=√(1−(x−y)²/4).

Thus 1/B≤X_i≤B and X_(i+f)=1/X_i.

Write K for the closed unit-disk intersection at A. The purely
geometric conclusions of the [support arc proof](../third-distance-support-arc-charge-1903/theorem.md)
apply since the ratios lie strictly between 1/2 and 2 and
D<√2. In particular K lies strictly inside the active polygon,
and distances within K are strictly below one. The same radial
witness as in the balanced-side proof exposes every center,
since D(D−1)<1. Thus K has interior, its positive arcs occur
in active order, and every transition is a two-circle contact
J_i at T_i,T_(i+1). To recall the order argument, on its own
circle each disk meets all the others in a connected short arc;
the negatives of its outer normals strictly expose its center
among A. The arcs therefore occur in center order, and three
positive arcs cannot end at the same point. In the trapezoid
above J_i has height √(1−x²/4) on the bisector. At the other
base's junction,

    J_(i+f)=M_i+b_i n_i,     b_i/p=(2−X_i²)/(4(H+√(1−y²/4))),

where M_i is the midpoint of side i and n_i its inward unit
normal. In particular

    0<b_i<.2p,      (2−X_i²)/8 ≤ b_i/p ≤ (2−X_i²)/7.99,     (2)

using 1/2<X_i²<2 and H,√(1−y²/4)>.9999.

Every site outside A is in K. Write j,s,t for the numbers of
junctions, other boundary sites (singles), and interior sites
actually used. The [pinned theorem](../exposed-targets-pinned-distance-degree-1899/theorem.md)
at diameter sources gives at most two active unit neighbors
per endpoint; both prescribed ones occur. Richness gives

    n=a+j+s+t,     a+2j+s>n,     so j>t.                    (3)

In particular a junction is present.

## Squared-distance estimates

Write b(P,Q)=(1−|PQ|²)/p, distinct from the shift b_i.
We use exact inequalities with terminating decimal constants.
At T_i read angles from the axis toward U_i. For a neighbor
T' of T_i at distance hX, its unsigned angle α satisfies

    cos α=hC,     C=(X+1/X)/(2D)≤1.061,     sin α≥1−2p,
    1−1.5p ≤ 2XC−X² = 1−(1−1/D)(1+X²) ≤ 1.

Indeed the neighbor is at unit distance from U_i. On the unit
circle at T_i, take a point tilted by z toward this neighbor.
The normalized deficit to the neighbor is

    2X(C cos z+sin α · sin z/h)−X².                        (4)

Negative z is tilt away. The junction with this neighbor is
tilted away by δ=acos(hX/2)−α>0, by the short-arc cut on
the circle as in the balanced-side proof (the two neighbor
rays on opposite sides make angles >π/3 with the axis). Hence

    sin δ/h = C√(1−pX²/4)−(X/2) sin α,
    |sin δ/h−1/(2X)| ≤ 3p,       cos δ≥1−p.                (5)

For the sine bound replace C by (X+1/X)/2 and both radical
and sin α by one. Errors total at most
(1.061/2+1.061/2+1.415)p using X≤1.415. The sine quotient
is therefore below .71, yielding the cosine bound.

At a junction J_i, the two next active sites (flanks) are
T_(i−1) and T_(i+2). Writing Z=X_(i−1) or X_(i+1)
respectively, their deficits obey

    |b(J_i,flank)−(1+Z/X_i)| ≤ 20p.                        (6)

Indeed apply (4) at the appropriate support with side parameter
Z and positive tilt δ from (5). The errors in the constant,
cosine and sine parts are at most
1.5p, 2(1.415)(1.061)p, and 2(1.415)(3+2·.71)p.
Thus both deficits lie in [1.498,3.002]. A single tilts
between the two junction tilts, so one neighboring deficit
is at most one (tilt away) and the other is at least .99
(nonnegative tilt).

For the next active chord through the same pair of sides,

    |b(U_i,T_(i+2))−(1+2X_(i+1)/X_i)| ≤ 20p.               (7)

Use the unit step from T_(i+1) to U_i. Its tilt η toward
T_(i+2) follows by cyclic order, and with Y=1/X_i,

    cos η=1−p(Y²−p/(D+1)²)/(2D) ≥ 1−p,
    (sin η/h)²=Y²(1−p/((D+1)²Y²))(1+cos η)/(2D).

Thus (1−1.5p)Y≤sin η/h≤Y: the squared relative quotient
is at least (1−p/2)³ and at most one. The sine part's
error in (4) is at most 2·2·(1.5+2)p, which together
with the same constant and cosine errors proves (7).
In particular the deficit is at least 1.998. Both formulas
also hold with order reversed.

By (3),(6) the third length d exists, and

    Δ=(1−d²)/p ≤ 3.002,    d>.999,    D²<1+d².

All active targets are visible at scale one by the pinned
theorem (or the radial witness). Hence at a single or a
junction, an active d-contact must be immediately beyond the
unit contacts on one side in polygon order. Indeed the d-ray
is acute relative to the support ray, and an intervening
visible subunit contact would have to be strictly farther
by the pinned order lemma. Angular order agrees with active
order since K is strictly inside the polygon. At an active
source U_i the same lemma at scale D gives strict decrease
of distances in either direction past the diameter mate:
all other rays are acute to the diameter and endpoints visible.
Thus all active d-pairs have the form in (7). These arguments
do not assume that every displayed candidate actually attains d.

## Two levels of disk contacts

All t interior sites belong to K_d, the intersection of the
closed radius-d disks at A. Each defining circle has a positive
arc even at this smaller radius. In fact take the point W at
distance d from T_i along T_i U_i. For another center Q,

    d²−|WQ|² = [d(D²−|U_i Q|²)−(D−d)|T_i Q|²]/D.

Here (D−d)/d=(1+Δ)p/[d(D+d)]<2.01p. For either neighbor
of T_i the first squared difference in brackets is p before
multiplication by d, while |T_i Q|²≤2p. For all other Q
it is at least 2.998p by (7) and the pinned order (trivial
for Q=U_i), and |T_i Q|²≤1+p. Both cases are strict.
Thus K_d has interior and the same consecutive support pairs
at its junctions, by the connected-arc and normal-order
argument above. Write J'_i for the junction at T_i,T_(i+1).
Its trapezoid height is √(d²−x_i²/4) since K_d⊂K.
Each interior site gives at most two active d-pairs, with
two only at a J'_i. Denote the number of such selected
inner junctions by t₂.

For the unit junctions, the exact midpoint calculation gives

    b(J_i,J_(l+f))=[b(J_i,T_l)+b(J_i,T_(l+1))]/2 + C_il,
    C_il=X_l²/4+[2b_l (J_i−M_l)·n_l−b_l²]/p.

Here C_il>0 since the projection is positive and (2) holds.
If l=i or l=i±1, then

    .48 < C_il < .52.                                      (8)

Indeed the projection is at most one. It exceeds .99 for
l=i since it equals √(1−x_i²/4). For adjacent sides, take
their common endpoint: the unit vector from it to J_i makes
angle asin(x_i/2)<h with n_i. The angle between consecutive
normals is at most 2 asin(1.061h)<2.2h, since the interior
angle is the sum of the two neighbor angles α. The common
endpoint differs from M_l along the side only. So the projection
is at least cos(3.2h)>.99. Inserting (2) gives (8), since the
main terms X_l²/4+(2−X_l²)/4 sum to 1/2.

## Assume the third length is rich

Within K only junction pairs can contribute at d by the cap
and interior arguments of the support arc proof. For selected
J_i and J_(l+f) to be at d their support comparison side l
must contain T_i or T_(i+1); otherwise both endpoint deficits
are at least Δ and C_il>0 excludes the tie. For l=i the
deficit is below .52. For l=i±1 the deficit is half a flank
deficit plus C_il; it exceeds one and is strictly below that
flank deficit by (6),(8). Such a pair therefore uses up one
distinct flank at each end.

If an opposite junction pair is selected then Δ<.52. Only
opposite junction pairs, at most one active d-contact per
single and at most two per interior site can contribute,
by the bounds above. This gives j/2+s+2t≤n. In the absence
of an opposite pair, j≤a/2. If s>0 then Δ≤1, so no active
pair, junction pair or mixed junction contact contributes.
The arc theorem gives at most s+a single contributions and
the total is at most s+a+2t≤n. Thus

    s=0,     t<j≤a/2,      n=a+j+t>4t.

Let E count active d-pairs. If F counts d-pairs between
junctions and G from junctions to A, then 2F+G≤2j by the
distinct consumed flanks. The t sites contribute at most
t+t₂. Consequently

    n < μ(d) ≤ E + 2j + t + t₂,       E+j+t₂>a.             (9)

In particular E>0 since j+t₂≤j+t<a. Hence Δ≥1.998.

Associate each active d-pair U_i T_(i+2) with index i.
The reversed cases are included because U_i T_(i−2)
is U_(i−2+f) T_(i+f). Indices for distinct pairs are distinct.
Call these E indices charged. A charged index i has
b(J_i,T_(i+2))<Δ by (6),(7), since X_(i+1)/X_i≥1/2.
So J_i is unselected. Equation (9) now forces a selected
J'_i whose index either has J_i selected or is charged.

## A strict separation for the shortest distance

Write m for the global minimum. We show

    m < h/B,     m < h/(2X_l) for every selected J_l.         (10)

If J'_i and J_i are both selected, then

    m ≤ (1−d²)/(√(1−x_i²/4)+√(d²−x_i²/4)) < 2p,

which suffices. Otherwise use the charged i found above.
With C=Δ−1≥.998, (6),(7) imply for every selected J_l

    X_i ≥ 2/[B(C+20p)],       X_l ≤ B/(C−20p).

Indeed the flank deficits of J_l are at least Δ. Hence

    X_i/X_l ≥ [2/(2−120p)](C−20p)/(C+20p)
             ≥ (1+60p)(1−41p) > 1+18p.

But the height difference between J'_i and the opposite
base is

    H−√(d²−x_i²/4)
       = [Δp+(2−1/X_i²)p/4]/[H+√(d²−x_i²/4)] < 1.8p.

Its distance to U_i therefore yields

    m ≤ |J'_i U_i| ≤ h/(2X_i) √(1+4 X_i²·1.8²p)
                  ≤ h/(2X_i) (1+13p) < h/(2X_l).

This is also below h/B since X_l≥1/B and B²<2.
This proves (10).

## Local order of exterior sites

Call A and the selected unit junctions exterior and the t
remaining sites interior. We show that two exterior sites
never realize m and each interior site has at most two
exterior m-neighbors. The details ensure that no global
near-regularity assumption enters.

Place a proxy for each exterior site on the active boundary:
use the vertex itself for an active site, and the midpoint
of the opposite side for a junction. By (2) the displacement
is at most .2p. In cyclic proxy order there is at most one
midpoint per side. Each half of a side with selected midpoint
proxy has length h/(2X_l)>m, by (10) for the corresponding
junction J_l. The uncut sides also exceed m.

Take any two or three exterior sites of mutual distances
at most 2m. Assign each proxy an anchor vertex, choosing
the initial endpoint for a midpoint. The site-to-anchor
distance is at most .71h by (2), and m<h/(2X_l)≤Bh/2
for any selected J_l. Thus all anchors have pairwise
distances below 3h. They lie on a common chain of at most
ten active sides. To see this, use at each anchor the unit
normal pointing away from its diameter mate; it strictly
exposes the anchor. For two anchors these normals differ
by at most (3h+D)/D<√2. Along their shorter normal turn
(<90 degrees) the intervening directed side vectors are
in a sector of this same width. Hence the intervening
chain has length at most √2 times the anchor distance by
projection on the sector bisector. Since each side has
length ≥h/B, it uses fewer than six sides
(3√2 B<6). Starting at one anchor gives at most five
sides in either direction. Coincident anchors need no
steps. Adding the terminal side if needed gives a chain
of at most eleven sides containing the proxies. There is
no cyclic ambiguity: all active exterior angles are <2.2h
as proved above, so there are more than eleven sides.

Along this chain the directed sides turn by less than
22h≤.22 radians. Thus all forward proxy differences lie
within this sector and each has length at least .99 times
the intervening boundary length by projection. If two
proxies are consecutive on the chain, the actual distance
is either the exact uncut side or the hypotenuse from a
side endpoint to a normally displaced midpoint; both are
strictly above m. If nonconsecutive, the proxy difference
has length at least .99 h/B (each step is ≥h/(2B)).
This alone is not a strict comparison at m very near h/B;
however one proxy step exceeds m and a second is at least
h/(2B). Thus the actual distance is at least

    .99(m+h/(2B))−.4p > m

using m<h/B and h≤.01. This excludes all exterior
m-pairs since any such pair belonged to the cluster test.

Finally, for three exterior m-neighbors of an interior point
the same cluster argument applies. Every forward proxy
difference has length ≥.99h/(2B). The displacement error
in such a difference is ≤.4p, changing its direction by
at most asin(.4p/(.99h/(2B)))<.02. Hence the two successive
actual chord vectors in chain order make an angle below
.22+.04<π/3. The middle site of their triangle has angle
greater than 2π/3. But on a common circle of radius m all
three sides are at least m, so by the sine rule each angle
is at least π/6, a contradiction.

## Paying the exterior edges on the outer face

The straight-line m-graph is plane: an intervening point on
an edge or a proper crossing would contradict the minimum
(in the latter case compare the two opposite sides with the
crossing diagonals). Consider each connected component of
the internal m-graph on the t interior sites. Every vertex
with an exterior m-neighbor is on the outer face of that
component: the neighbor lies outside the convex hull of all
interior sites, since they lie strictly inside K while all
exterior sites are outside its interior, and its edge cannot
cross the internal graph.

For a component of v≥3 vertices let w be the length of its
outer face walk, counting bridge traversals. Euler's formula
and inner face lengths ≥3 give at most 3v−3−w internal
edges. At most min(v,w) vertices can send exterior edges
and each sends at most two. Thus their total including
internal edges is at most 4v−3. Components of sizes one
and two give at most two and five edges respectively.
There are no exterior m-pairs. Therefore μ(m)≤4t<n by
(9) and its preceding size bounds, proving the theorem.

## Verification and scope

All decimals are exact rationals. Run `python3 -B verify.py`
and compare with `replay.txt` for interval-endpoint arithmetic
and a finite check of the cyclic assignment and outer-face
ledger. These are diagnostics, not a finite search in place
of the proof. Nonregular examples arise by the
[matching deformation](../fixed-size-second-excess-diameter-1897/theorem.md)
at any regular even polygon of sufficiently large order:
h=tan(π/a) tends to zero, the initial ratios are one, and
strict inequalities persist. The result does not settle
all matchings or the general two-rare-distances conjecture.
