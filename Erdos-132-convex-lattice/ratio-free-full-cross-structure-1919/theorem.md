# Two rich long ranks force empty support arcs in a full-cross diameter matching

Let S consist of n distinct planar sites with largest and
second-largest distinct distances D>1 and 1. Assume that the
entire diameter graph consists of f≥3 pairwise disjoint edges
and isolated vertices. Denote its a=2f endpoints in cyclic
order by T_i, their mates by U_i=T_(i+f), and put p=D²−1.
Assume the two **cross legs** at every side have unit length:

    |T_i U_(i+1)| = |T_(i+1) U_i| = 1.

Let A be the set of endpoints. The remaining sites are in K,
the intersection of the closed unit disks centered at A. Write
J_i for the junction of the two boundary arcs supported at
T_i,T_(i+1), and let j,s,t count the sites at junctions,
elsewhere on the boundary (singles), and in the interior of K,
respectively. All subscripts are modulo a.

**Theorem.** Without a side-ratio or small top-gap hypothesis:

1. K has diameter strictly less than one, and the unit length
   occurs on exactly a+2j+s pairs. The third-largest distinct
   length d exists. If d²>p, every d-pair within K joins two
   junctions, at indices i and i+f or i+f±1.
2. If the second and third lengths both occur on more than n
   pairs, then

       s=0,    t<j≤a/2,    p<d²<1−p,

   and no two selected junctions are opposite. In particular
   all open support arcs are empty of sites.
3. In that regime let E count d-pairs in A, F those between
   junctions, G those between junctions and A. Then

       2F+G≤2j,        E≤a−j.

The point is that K can extend **outside** the active polygon.
We replace polygon containment by a signed midpoint comparison,
then charge adjacent junction pairs to empty arcs. The result
is a reduction for the two-rare-distances question, not a
solution for arbitrary matchings.

## Active order and junctions

The active sites are strictly convex by their diameter disks;
any two disjoint diameters cross (otherwise the crossing
diagonals of the quadrilateral have larger total length).
Thus their mates are opposite in cyclic order. Among f
diameter lines two make an unoriented angle at most π/3.
Adding the corresponding diameter vectors and regrouping into
two vectors of lengths at most one gives D≤2/√3, p≤1/3.

By the [pinned order theorem](../exposed-targets-pinned-distance-degree-1899/theorem.md),
at a diameter endpoint distances to active targets strictly
decrease in either direction from its mate. Indeed the mate
ray splits the convex vertex fan, all other rays are acute
to it and the diameter disks witness visibility. So the active
unit pairs are exactly the prescribed cross legs, a in all.
Each active side has length strictly below one (f≥3), proving
existence of d.

On the unit circle at T=T_i, the radial step toward U=U_i is
strictly inside every other defining disk. Indeed for that
point W and Q∈A other than T,

    1−|WQ|² = [D²−|UQ|²−(D−1)|TQ|²]/D > 0,

since D²−|UQ|²≥p and D²<D+1. Thus K has interior and each
center contributes a positive arc. These arcs are connected
by the short-arc cuts of the other disks and occur in active
order: at each point of a defining arc the negative of its
outer unit normal strictly exposes the center among A.
Consequently the successive intersections are the stated
junctions, each with precisely two supports. Indeed a third
support at a vertex of K would have its normal between the
two extreme ones, so could have no positive arc there or
elsewhere by connectedness.

For any active side, use coordinates

    T_i=(−x/2,0),    T_(i+1)=(x/2,0),
    U_i=(y/2,H),     U_(i+1)=(−y/2,H),
    xy=p,            H=√(1−(x−y)²/4).

These follow by reflection from the equal diameters and equal
cross legs. Here x,y<1. Write r_x=√(1−x²/4), r_y similarly.
Then J_i=(0,r_x), J_(i+f)=(0,b), b=H−r_y; the other circle
intersections are excluded by the opposite disks. A point
X of K with height v has b≤v≤r_x. The exact difference

    (|XT_i|²+|XT_(i+1)|²)/2 − |XJ_(i+f)|²
         = x²/4 + 2bv − b²                                    (1)

is strictly positive. For b≥0 this follows from v≥b. For
b<0 the lower bound is 1−(r_x−b)²>0: indeed
H>min(r_x,r_y), so 0<r_x+r_y−H<1. This proves |XJ|<1
for every junction J.

For fixed X∈K its farthest point in K must be a junction.
On an open arc centered at T a maximum could occur only in
the antipodal direction from TX. But T is outside K, and
every Y∈K satisfies (Y−T)·(U−T)>0 by |YU|≤1<D.
This excludes such a maximum. Compactness and (1) therefore
give diam(K)<1. The unit count follows.

## Inactive third-length competitors

Call each T_i active and each site outside A inactive. Fix
an inactive X. If X is interior to K, every active distance
from X is at most d; (1) and the farthest-point assertion
exclude any d-pair from X into K. If X is a single supported
at T, the same argument works for junctions whose comparison
side in (1) misses T. The two exceptions are on the arc of
the mate U of T. Denote T's active neighbors by P,Q.
They are both on the unit circle about U, strictly outside K.
The connected U-arc in K contains the radial step toward T,
so lies strictly between UP and UQ on their short angular
interval. Indeed UT is between those rays by strict convexity
and both angles to UT are acute. Since UX is acute to UT
as well, the farthest point from X on that closed circular
interval is attained only at one or both endpoints P,Q.
All points of the U-arc are therefore strictly closer to X
than max(|XP|,|XQ|)≤d. This proves the single exclusion.

For X=J_i only comparison sides containing one of T_i,T_(i+1)
can evade (1), giving exactly the listed candidate indices
i+f,i+f±1 for a junction d-partner. These arguments in fact
do not need d²>p.

When d²>p, a d-neighbor in A of a single or junction must
be immediately beyond its active unit contacts in cyclic
order. Here are details because the viewpoint may lie outside
the polygon. If X=(u,v) in the coordinates of (1) has v≤0,
the opposite disks force |u|≤(x−2y)/2<x/2, and

    |XT_i|²−x² ≤ (x+y)(u−x/2)+2Hv < 0,

by |XU_i|≤1. The other endpoint satisfies the reflected
inequality. Hence neither endpoint of a side seen from
its outer closed half-plane can be at distance 1 or d,
since x≤d. The relevant vertices thus lie on the far chain
in angular order. Explicitly, from an exterior viewpoint the
directions meeting a convex polygon form a sector of width
less than π. The far ends of the ray sections trace the
chain of sides whose lines have the viewpoint on the inner
side, in angular order; a tangent along a side loses both
endpoints by the inequality just proved. On the boundary
the only possible viewpoint is inside a side and the other
vertices are strictly ordered between the opposite endpoint
rays. Inside the polygon cyclic order holds as usual.
In particular consecutive unit vertices on the far chain
are consecutive in this angular order, with no intervening
vertices on their short angular interval.

All active targets are visible at scale one by the matching
part of the pinned theorem, and d-rays are acute to a support
ray by D²<1+d². The pinned order property excludes a d-ray
between unit rays and excludes an intervening subunit active
target between a unit ray and a d-ray on the same side.
This proves the assertion. For two unit contacts use the
outermost one on the side of the candidate d-ray. No ray
of a d-contact can coincide with a unit ray by visibility.

## A strict angle at either end of an active diameter

Retain P,T,Q,U in active order P,T,Q,...,U. At the junction
J supported at P,T, put w=|UJ|<1. Set

    η_P=∠TUP,     η_Q=∠TUQ,     γ=∠TUJ,     δ=∠UTJ.

The first two angles sum to at most π/3 because UP=UQ=1
and PQ≤1. At T let θ_P=∠UTP and θ_Q=∠UTQ. For x=|TP|,

    cos θ_P=(p+x²)/(2Dx) ≤ D/2,

since p<x<1 by the opposite-side product. The same holds
at Q. The unit contact J lies on the Q side of TU, with

    0<δ=acos(x/2)−θ_P<asin(D/2).

Indeed cos θ_P>x/2; the other intersection direction
−θ_P−acos(x/2) measured toward Q is outside the acute
sector about TU and so excluded by U's disk. We claim

    γ>asin(D/2).                                             (2)

If w≥p then w+p/w≤1+p and cos γ=(p+w²)/(2Dw)≤D/2,
which suffices since D<√2. If w<p, use |PJ|=|PU|=1
to get γ+η_P=π/2−asin(w/2). Also

    sin(η_Q/2) = √(|TQ|²−(D−1)²)/(2√D)
               ≥ p√(1−1/(D+1)²)/(2√D).

Thus η_Q>.80p. For 0<p≤1/3 we have asin(p/2)<.51p
and asin(D/2)−π/6≤p/(2√3)<.29p. The former follows
by differentiating: the derivative is at most 3/√35<.51. The latter derivative is
1/(2D√(4−D²))≤1/(2√3). Consequently
γ≥π/6+η_Q−asin(w/2)>asin(D/2), proving (2).

For the flank Q this implies

    1−|JQ|²−p = 2(Q−T)·(J−U)
                = −2|TQ| w cos(θ_Q+γ)>0.                   (3)

The same strict deficit holds for the other flank by reversal.
The mate of P is on the unit circle at T, on the Q side
of TU. Its tilt from TU is strictly greater than δ by its
diameter distance to P, and at most acos(D/2)≤θ_Q by its
distance at most one to U. Thus it is strictly closer to Q
than J is. By active order every subunit active pair is no
longer than such a next chord from a mate to a second
neighbor. In particular **all** subunit active lengths
have squared deficit from one strictly greater than p.

For a single on T's arc, choose the neighbor P or Q on the
side away from the single's tilt relative to TU (either if
the tilt is zero). Its distance to the single is at least
its distance to the radial step W, by the angular formula
on T's circle. The latter squared deficit is

    [p−(D−1)|TQ|²]/D < p

for Q, and likewise for P. Hence a single forces d²>1−p.

## Junction pairs and arc charges

For J as above and the junction Y on the U-arc toward Q,
supported at U and the mate of Q, we have

    |JY|>|JQ|.

In fact γ+η_P=acos(w/2)>π/3≥η_Q+η_P, so the ray UJ
is beyond UQ on that side of UT. The ray UY is strictly
between UT and UQ by the U-arc description and the sign
of the tilt. These inequalities prove the comparison.
This is exactly the pair of index difference f±1 with
comparison side TQ. The other such pair uses the other
flank of J. Thus every d-pair of this type consumes a
distinct flank at each end: that flank is strictly shorter
than d. Together with the angular location of the mixed
contacts this gives 2F+G≤2j when d²>p and opposite pairs
are absent.

Moreover if |JY|=d, the open T-arc cannot contain any single.
Indeed TY makes angle greater than asin(D/2) from TU toward
Q by (2) applied with the roles reversed at the opposite end
of that diameter. TJ makes angle δ<asin(D/2). On leaving
J into T's arc the tilt decreases, so the distance to Y
strictly increases, and does so throughout the arc (both
end directions and TY are acute to TU). Such a single
would have distance in (d,1) to Y by diam(K)<1. Likewise
the open U-arc is empty. Charge one vacant arc at each end
in this way. Each arc can receive at most two charges,
one per endpoint, since for each endpoint there is only
one such partner using its specified side. Consequently if
c arcs have selected singles and opposite pairs are absent,

    F≤a−c.                                                   (4)

For an opposite pair its length is L=r_x+r_y−H. Suppose
x≥y by interchange. Then

    1−L = (1−r_y)+(H−r_x)
          = (y²/4)/(1+r_y) + ((2xy−y²)/4)/(H+r_x)
          ≤ p/(2√3).

Thus its squared deficit is below p/√3. An opposite pair
forces d²>1−p. In this case each single has at most one
active d-neighbor: otherwise P,Q both realize d at a
single X on T's arc by angular location. UX bisects UP,UQ
internally, since X is equidistant to P,Q and UX is acute
to UT. With v=|UX|∈[D−1,1] this gives

    1−d² ≥ √3 v−v² ≥ (D−1)(√3−D+1)>p/√3.

The middle inequality uses v+D−1≤D<√3, the last
uses D≤2/√3<(2+√3)/(1+√3).
This contradicts the opposite pair.

## Finishing the count

Unit richness gives j>t. Whenever d²≥1−p we have d²>p,
and each interior site gives at most two d-contacts in A.
To verify that bound, the t sites lie in the intersection of
closed radius-d disks at A. Each defining circle has a positive
arc: the radial step of length d from T toward U lies strictly
inside every other such disk because for each R∈A other than T,

    d(D²−|UR|²) > (D−d)|TR|².

If |UR|=1, then |TR|≤d and (D−d)d<p by d²≥1−p.
Otherwise |UR|≤d, and d(D+d)>D²≥|TR|² since d²≥2/3
and D²≤4/3. This includes R=U. Subtracting squared distances
as for K proves the assertion, so there are at most two
contacts by the same arc-order argument.

Suppose d²≥1−p. By (3) there are no active d-pairs or
active-to-junction d-pairs. If an opposite pair is selected,
the d-pairs within K are diameters among selected junctions
and hence at most j by the planar diameter bound. With the
single and interior bounds, μ(d)≤j+s+2t≤n since t<j≤a.
Otherwise j≤a/2. The
[support arc charge](../third-distance-support-arc-charge-1903/theorem.md)
bounds the single contributions by s+c, and (4) bounds
junction contributions by a−c. Thus μ(d)≤s+a+2t≤n
since t<j. Here n=a+j+s+t throughout.

So simultaneous richness forces d²<1−p, excluding both
singles and opposite pairs. Also d²≥p by xy=p and x,y≤d.
Equality would force every active side to have length √p.
Then each trapezoid is a rectangle, so consecutive diameter
midpoints coincide. The active sites are equally spaced
on the common diameter circle by equal successive chords
(the mates split the turns into half-periods). This is
the [regular even case](../regular-even-unit-polygon-third-rare-1892/theorem.md),
where unit richness already forces d rare. Thus d²>p.

Finally, the only active d-pairs possible are U_i T_(i+2)
over cyclic i by the strict active order, including the
reverse readings by interchanging ends. Each such pair
excludes J_i since the latter is strictly farther from
T_(i+2) and still at subunit distance, by the strict chord
comparison after (3). This proves E≤a−j. The third-rank
counts above do not assert a universal bound of two active
contacts per interior site when d²<1−p, or settle that
remaining regime.
