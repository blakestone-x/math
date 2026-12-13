# A heptagonal rigidity threshold for five diameter edges

Let n distinct planar sites have largest three distinct distances
D>1>d after scaling. Write μ for unordered multiplicities. Suppose
the entire diameter graph is a path v₀,…,v₅ and arbitrary isolated
vertices, and put

    p=D²−1,    δ=1−d²,    q=d/D,    r=(√5−1)/2.

Assume δ≤p.

**Theorem.** If q<r, the six active sites (diameter endpoints)
are the vertices of a regular heptagon with one vertex removed.
There is no unit pair between inactive sites, and at most one
inactive site has any unit partner. In fact, writing b for the
number of these latter sites,

    μ(1)=5+2b≤n,        μ(d)≤2(n−6),
    μ(1)+μ(d)≤2n−5.

Thus D and 1 are both rare (multiplicity at most n). The last
sum bound is attained.

For **q≥r**, including equality, we prove only a complementary
local result: D²<1+d², and the middle-contact lemma of §4 below
holds. We make no rarity or sum claim in this complementary range.

## 1. Five-edge geometry

The active sites are strictly exposed by diameter disks at
their mates. Their cyclic order up to orientation, in path
indices, is

    0,2,4 ; 1,3,5.

This is the consecutive path order of
[the connected account §1](../connected-long-diameter-path-2196/theorem.md)
before its scale calculation. Directly, the line of 01
separates the alternating vertices 2,3,4,5 since disjoint
diameters cross strictly (by strict diagonal sum on four
convex vertices). Orient with 2,4 in the gap from 0 to 1.
Crossing 12 with 34 puts 2 before 4, and crossing 23 with
45 puts 3 before 5 after 1.

For each of the four seams vᵢvᵢ₊₂ the length is at most d.
Indeed at 0 start with mate 1 and pass 4 to reach 2; at
4 start with mate 5 and pass 0 to reach 2. The intervening
active is a nonmate, at distance ≤1. Apply the
[strict angular scan at scale D](../exposed-targets-pinned-distance-degree-1899/theorem.md),
then reflect the path for 35 and 13. This use of the scan
does not require D²<1+d²: every active has a diameter witness,
and all directions from a diameter endpoint are acute to a
mate ray by the enclosing disk at the mate.

Use the complex plane, orient the polygon counterclockwise
as displayed and write eᵢ=(vᵢ₊₁−vᵢ)/D. Then

    eᵢ₊₁=−exp(i aᵢ)eᵢ,       xᵢ=|vᵢvᵢ₊₂|=2D sin(aᵢ/2),
    0<aᵢ<π/3,                  0≤i≤3.

Indeed each ordered triple of successive path vertices is
clockwise on that polygon, so the directed turn from eᵢ
to −eᵢ₊₁ is positive; its magnitude is the angle between
the two mate rays, with chord xᵢ≤d<D. For the three diagonals
gᵢ=|vᵢvᵢ₊₃|, summing the vectors or taking the scalar product
of the two opposed seam vectors gives

    gᵢ²=D²−2xᵢ xᵢ₊₁ cos((aᵢ+aᵢ₊₁)/2).                    (1)

The product being subtracted increases strictly in either
turn. For instance the derivative of
sin(a/2) cos((a+b)/2) in a is cos(a+b/2)/2>0.

## 2. Rigidity when q<r

Set both seam lengths in (1) to their upper bound d. Then

    gᵢ²≥D²−2d²+d⁴/D²=D²(1−q²)²>d²,

since 1−q²>q. As these are not diameters, all three lengths
are one. Strict monotonicity at a fixed intervening turn
now gives a₀=a₂=a and a₁=a₃=b₀. Write the corresponding
seam lengths as x,y, and let c=2cos((a+b₀)/2). Thus

    p=cxy,          |v₀v₄|=cx,          |v₁v₅|=cy.

For the latter identities the two successive seam vectors
along each row have equal length and the second is obtained
by rotating the first by a+b₀, with the **same** turn signs
as above. Both lengths cx,cy are ≤1.

In view of δ≤p,

    p≥(1−q²)/(1+q²)>1/√5>.447.

We have c≥2−q²>1.618, so x,y<.619. Substituting this
improved bound in the half-angle formulas gives

    c≥2−max(x,y)²/D²>2−.619²/1.447>1.735.

Both x and y are at least p since cx,cy≤1. Consequently

    min(cx,cy)>1.735p>.619√(1+p)>d;

the middle inequality holds already at p=.447 by squaring,
and p/√(1+p) increases. Thus both legs are one. It follows
that x=y=p, a=b₀ and c=2cos a=1/p.

The seam formula then gives 2p−p³/(1+p)=1, or

    p³−2p²−p+1=0.

The polynomial decreases on (0,1) and has opposite signs
at .5549 and .555. With u=1/p=2cos a the identity
cos(7a/2)/cos(a/2)=u³−u²−2u+1=0 and 0<a<π/3 give
a=π/7. Hence the common multiplier −exp(i a) is rotation
by −6π/7, of order seven. Summing the geometric progression
of equal-length vectors gives successive vertices on a
circle with precisely this rotation about its center.
The first six vertices are distinct and leave just one of
the seven positions missing. In this circle of radius R,

    2R sin a=p,     2R sin(2a)=1,     2R sin(3a)=D.

Thus among active sites there are five pairs at each of
D,1,p (deletion of a vertex loses two of each chord).
There are no active d-pairs: p<.555 and
d≥√(1−p)>.667. This proves the active rigidity independently
of any restrictions on the inactive layers.

## 3. Inactive sites in the rigid case

We give rational bounds to keep strictness at the layer
comparisons explicit. From .5549<p<.555 and u=1/p,

    .639<R=p/(2√(1−u²/4))<.640,
    .398<R cos(2a)=R(u²/2−1)<.400,
    .22<cos(3a)=(u³−3u)/2<.225,
    .667<d<.771.

For the first three bounds use the two interval endpoints
for each positive factor, squaring the radius test; for
the last use r<.6181 and D<1.247. All decimals in the proof
are exact rational bounds.

Take the center as origin. Let K_s be the common intersection
of the radius-s disks about the six active sites. Every ray
is within 2a of a retained direction since the longest
angular gap is 4a. Applying this to the ray opposite a
nonzero point of K_s and using the cosine law shows its
radius is at most

    √(s²−R²sin²(2a))−R cos(2a)=√(s²−1/4)−R cos(2a).

Thus K₁ lies within radius .47 and K_d within radius .19:
use √.75<.867 and √(.771²−.25)<.588. All inactive sites
are in K₁. No two form a unit pair. Every inactive site
without a unit partner is in K_d, so is strictly closer than
d to **every** inactive site since .19+.47<.667<d.

Let Z be an inactive site with a unit partner. Its radius
satisfies |Z|≥1−R>.36. At least two retained directions are
within 3a of the ray opposite Z: the closed arc of width
6a centered there includes at least three of the original
seven equally spaced directions, of which only one was
removed. For every such retained direction the squared
distance of its vertex to Z is at least

    R²+|Z|²+2R|Z| cos(3a)>.639²+.36²+2·.639·.36·.22>.771².

Therefore both distances must be one. There cannot be
three, by intersection of the circle of radius R with
the distinct unit circle about Z. Both directions must be
nearest to the opposite ray, by strict decrease of the
squared distance with angular deviation in [0,π]. They
therefore bracket that ray at equal angles with no retained
direction between, and the ray is their gap midpoint. At
a gap of width 2a at least one of the two neighboring
directions at deviation 3a was retained, a contradiction.
Only the midpoint of the width-4a gap works. This fixes
the ray of Z and its unique positive radius by the
K₁ calculation with equality. Hence b≤1, and this one
possible site has exactly two unit contacts.

Now μ(1)=5+2b≤6+b≤n. All d-pairs must go from inactive
to active sites, with at most two per inactive site by
the two-circle bound; the origin cannot be an exception
since R<d. This proves the sum and rarity assertions.

**Attainment.** Take the regular heptagon with one vertex
removed, scaled so its second chord is one. Use the site Z
on the ray opposite the missing direction at radius
s=√.75−R cos(2a), so .466<s<.47. These same R and p
are obtained directly from the chord formulas (u=2cos a
solves the cubic above and p=1/u). Exactly two Z-distances
are one, and the next two have common square

    d²=R²+s²−2Rs cos(3a) ∈ (.49,.50),

since their deviation is 4a; the last two are strictly
smaller. The interval follows by using the preceding
rational bounds in each term. Hence this d exceeds p and
is the literal third distance, δ≤p and d/D<r. The diameter
graph is the seven-cycle of longest chords with one vertex
removed and Z isolated. Here n=7, μ(1)=7 and μ(d)=2,
attaining 2n−5.

## 4. The complementary middle comparison, q≥r

This section uses only the original path and q≥r. First
D<1.261. In the projective half-turn of directions of
01,23,45, add the two vectors across each cyclic gap γ
with orientations making that angle and exchange heads.
In each case 2D cos(γ/2) is bounded by the sum of the
exchanged lengths. For 01 and 45 both are ≤1; in each
other gap at most one is D, the other ≤1. Therefore

    4 acos((1+1/D)/2)+2 acos(1/D)≤π.

The left side is increasing and exceeds π at D=1.261:
for j=1000/1261, (1+j)²(1−(1+j)²/4)>j², giving
sin(2 acos((1+j)/2))>j. Thus D²<1.591 and
D²−d²≤D²(1−r²)=D²r<1. Further,

    d²≥max(r²D², 2−D²)≥2r²/(1+r²)>.552.

**Local lemma.** At any site Y the rays to its d-neighbors
are on a short arc of width less than 2π/3. For three
targets L,T,V in that order, any point W≠Y with
M=max(WL,WV)≤d has WT<M. If WT≥max(1,WL,WV), then
both WL,WV>d. In particular another site W≠Y seeing T
at least as far as L,V must see both extremes above d.

Indeed D/d≤1/r<√3 gives the short arc: the smaller angle
between any two rays is <2π/3, so unwrapping about any ray
gives span <4π/3, and any span ≥2π/3 in that range is
impossible. Put Y at zero and C=∠LYV, A=∠TYV. Then

    T=sL+tV,      s=sin A/sin C,     t=sin(C−A)/sin C,

where both coefficients are positive and s+t>1 by strict
triangle inequality. For M≤d and W≠Y both 2W·L and 2W·V
are at least |W|²+d²−M²>0. Thus 2W·T is strictly larger,
as required.

For the second assertion suppose WV≤d. We have
W·L≥W·T and W·V≥|W|²/2>W·T, so

    (1−s)W·T≥t|W|²/2.

The case s≤1 is impossible since t>1−s. If s>1 then
by Cauchy and WT≥1,

    1−d≤|W|≤2d(s−1)/t.

Use the angular identity of
[the obtuse contact test](../obtuse-middle-contact-2208/theorem.md).
Since s>1 we have A+C>π, so LV>√2 d>1 and LV=D.
The shorter chord TV is therefore ≤1. Put
a₁=√(4d²−D²), b₁=√(4d²−1), both positive. Then

    (s−1)/t = (tan(A/2)tan(C/2)−1)/(tan(A/2)tan(C/2)+1)
             ≤ (D−a₁b₁)/(D+a₁b₁).

In particular a₁b₁≤D, which squares to
4d²(4d²−D²−1)≤0. Thus d≤√((D²+1)/4)<.805.
But now

    (a₁b₁/D)²=(4q²−1)(4d²−1)>(4·.618²−1)(4·.552−1)>.797²,

so 2d(s−1)/t<2·.805·.203/1.797<.182<1−d.
This contradiction excludes WV≤d; reflection excludes WL≤d.
The final implication follows since no site distance lies
strictly between d and one. This proves the local lemma,
not a global assignment of third-rank pairs in this range.
