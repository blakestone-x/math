# The exact runner-up diameter at even second-distance excess

For n distinct planar sites let D be the diameter, normalizing the
second-largest distinct distance to one. Put

    λ = (number of unordered unit pairs) − n,
    H(v) = 1/(2 cos(π/v)−1)   for v>3.

Fix any even λ≥4, allowing n to vary. The maximum of D is
H(λ+1) by the [sharp bound](../sharp-odd-rounded-top-gap-1882/theorem.md).
We determine the maximum **strictly below** that value. This
complements the [odd runner-up theorem](../top-gap-runner-up-odd-excess-1893/theorem.md).

**Theorem.** Write d=λ=2l for the formulas below. For x in
(π/(d+2),π/d), put

    U=1/(2 sin(lx)),       V=1/(2 sin((l−1)x)).

There is a unique solution x in that interval of

    U²+V²+2UV cos(3x)=1.                                   (1)

The second-largest attainable diameter is

    D* = √(U²+V²+2UV cos x)
       = √(1+sin(2x) sin x / [sin(lx) sin((l−1)x)]).

For d=4 it equals √2. For d≥6 we have x<π/(d+1).
In every case H(d+2)<D*<H(d+1).

Up to congruence the diameter endpoints are the following
alternating path in complex coordinates, with i=√(−1):

    P_j = U exp(ijx)      for even j,
    P_j = −V exp(ijx)     for odd j,      0≤j≤d.

When d=4 there is a second possibility: a unit square. In
either model let K be the intersection of the closed unit disks
at these endpoints. Include every junction (boundary point on
two of the circles), and any finite number of distinct additional
boundary points. Include no other points. This describes all
attaining configurations.

## Reduction to the path

In this section use λ for the excess, reserving d for the number
of diameter pairs until we prove them equal in the path case.
Set g=acos((1+1/D)/2), W=π/g, so D=H(W). We study only

    λ+1 < W < λ+2;                                         (2)

the configurations below will show that this interval is attained.
This suffices since H is strictly decreasing.

Use the [odd runner-up proof](../top-gap-runner-up-odd-excess-1893/theorem.md)
through its run estimate (4), including its even-excess cases.
Recall that the unwrapped lexicographic list of oriented diameter
pairs advances one or both indices by one at each step. Over d
jumps let s count simultaneous advances (B), and u,v the numbers
of adjacent identical and unlike single advances. Continue at
the seam using the reverse orientations as there. Let e count
unit pairs among diameter endpoints. Put C=2(√2−1).

There must be a B jump: with none, the cited no-simultaneous
case gives the maximum or W≥λ+3. Its (1) and (4) give

    λ ≤ 2s+v−u−q,     W > 2s+v+Cs+C · 1_{v>0},

where q≥0 counts B jumps with a unit chord between inactive
sites in opposite advancing gaps. If s≥3 or s≥2 with v>0
this contradicts (2), since 3C>2. If s=2 and v=0, necessarily
λ=4. Each B gap costs at least 2 acos(1/D) in radians by
the sharp bound, so D≤√2. At equality the two gaps spend
all π radians in a half-period, precluding any single, and
the two diameters have perpendicular lines. In that case
u=q=0 and e=4 by (1) of the odd runner-up proof, so the four
endpoints form a unit square (all four sides are one).

Otherwise s=1, v≥2. If 2+v≥λ+1 then W>λ+1+2C>λ+2.
Thus v=λ−2 and u=q=0, forcing e=λ by that same (1).
There are v+1 alternating singles between the B jumps,
d=v+2=λ diameter pairs and d+1 endpoints. Every length-three
path chord and both B cross legs are unit chords: the e units
exhaust all v+2 possible slots.

Read from just after B, choosing the half-period in which
the first single advances the first index. The d entries are

    (P₀,P₁), (P₂,P₁), (P₂,P₃), …, (P_d,P_(d−1)).

They cover d+1 endpoints and thus form a simple path. The next
entry is (P₁,P₀), so **for even d** the two unit cross legs are
P₀P_d and P₁P_(d−1).

## Concentric coordinates

Put E_j=P_(j+1)−P_j, of length D. The successive vectors
(−1)^j E_j in the list turn positively by gaps in (0,π/3);
a gap π/3 would close a diameter triangle, impossible on this
path. The common length-three chord law from the odd runner-up
proof says

    1/D² = 3−2 cos A−2 cos B+2 cos(A+B)

for every two successive single gaps A,B. It is symmetric and
strictly decreasing in each, so the d−1 gaps alternate A,B,
starting and ending with A. Set x=(A+B)/2. The local angle
estimates in the sharp bound give x≥g and AB≥g². In particular
x>π/(d+2). The B jump costs more than 2√2 g, so

    (d−2)x + A < π−2√2 g.

Here A>3g²/π since B<π/3. Consequently x<π/d:
indeed 2√2/(d+2)+3/(d+2)²>2/d for d≥4, as multiplying
by d reduces the first term alone to more than 2 for d≥6,
and d=4 follows directly.

Let q₀=exp(2ix). We have E₁=−exp(iA)E₀ and E_(j+2)=q₀ E_j.
Thus there is a common center O with

    P_(2j)=O+u₀ q₀^j,     P_(2j+1)=O+v₀ q₀^j,
    u₀=(E₀+E₁)/(q₀−1),     v₀=u₀+E₀.

Indeed these expressions reproduce both starting steps and
their two-step rotations. By half-angle factorization

    v₀/u₀ = −exp(ix) sin(B/2)/sin(A/2).

The two unit cross legs therefore give
2|u₀| sin(lx)=2|v₀| sin((l−1)x)=1. Translating and rotating
gives precisely the U,V in the statement, with the stated
relative sign. A length-three chord now gives (1); an adjacent
chord gives the claimed D*, including its second formula by
subtraction.

## The unique root

For d=4, the left side of (1) simplifies to

    [(2 cos x−1/(2 cos x))/(2 sin x)]².

On the stated interval the positive numerator decreases
strictly and the denominator increases strictly; at π/6 the
ratio is greater than one and at π/4 less than one. The
second formula for D* gives √2. We have H(6)<√2<H(5)
by the exact cosines at π/6 and π/5.

For d≥6 let x₀=π/(d+2), x₁=π/(d+1) and use x₀≤x≤π/d.
The left side of (1) strictly decreases: U and V decrease,
and cos(3x) is nonnegative and decreasing. Write

    p=sin(lx) sin((l−1)x),     w=π−(d−1)x.

An identity useful at the two test points is

    U²+V²+2UV cos w = 1+sin²x/(4p²).                       (3)

Indeed place vectors of lengths U,V at angles π/2−lx and
−(π/2−(l−1)x); their horizontal components are each 1/2 and
their summed vertical component is −sin x/(2p). At x₀ we
have w=3x, so (1)'s left side exceeds one. At x₁ we have
w=2x, with 2p=cos w+cos x>1 and

    cos(2x)−cos(3x) > cos x−cos(2x)
                    = (1−cos x)(1+2 cos x) > sin²x.

The first inequality follows by integrating the increasing
sine on [x,3x] since 3x<π/2. As 2UV=1/(2p), (3) now shows
that (1)'s left side is less than one at x₁. This proves
existence and uniqueness, with x₀<x<x₁.

## The lower comparison D*>H(d+2)

Let d≥6. The comparison matters because configurations at or
below H(d+2) were not enumerated. Use the root x just found,
and put

    c=cos x,     Δ=3x−w=(d+2)(x−x₀)>0,     p₀=cos²(3x₀/2).

Subtracting (1) from (3) and using 2p=cos w+c gives

    cos w−cos(3x)=sin²x/(2p),
    p−cos²(3x/2)=(1−c)(1−cos w)/(4p).

The second follows by writing 2p−1−cos(3x) as
c−1+sin²x/(2p). Since w<3x<π/2, the first relation implies
Δ≥sin²x/(2p sin(3x)). Further,

    p₀−cos²(3x/2) ≥ (3/2) sin(3x₀) Δ/(d+2),
    sin(2x) sin x / (sin(2x₀) sin x₀)
                   ≥ 1+c Δ/[(d+2) sin x].

These are direct integral bounds on the cosine and sine
differences. Therefore for
p < p₀ sin(2x) sin x / (sin(2x₀) sin x₀)
it suffices that

    (1−cos w)/(1+c)
         < [3 sin(3x₀)+2p₀c/sin x] / [(d+2) sin(3x)].       (4)

Indeed multiply the desired comparison of error and gain by
4p/sin²x and use the lower bound for Δ.

For a uniform check, c>4/5, p₀>2/3 (use x₀≤π/8 and
cos(3π/8)>1/3). The left side of (4) is below
(5/2)π²/(d+1)², using 1−cos w≤w²/2 and w<3x₁. The right
side is at least

    [3/(d+2)+16/(15π)] (d+1)/(d+2),

since sin(3x₀)/sin(3x)≥x₀/x, sin x≤π/(d+1),
sin(3x)≤1. This last bound exceeds the preceding upper
bound already at d=6 (use π<22/7), and after multiplication
by (d+1)² the lower bound is increasing. This proves (4).
Finally H(d+2)²−1=sin(2x₀) sin x₀/p₀ by the triple-angle
formula, so the stated strict lower comparison follows.

## Realization, all junctions, and the upper comparison

Construct P₀,…,P_d from the root. Both radii are less
than one: (l−1)x>π/6 even at d=4, and lx<π/2.
The points are distinct, since dx<π. Within each parity
the distances increase with index difference because the
arcs span less than π; the maximum in each is the endpoint
chord of length one. Between parities the squared distance
at index difference j is U²+V²+2UV cos(jx), decreasing
strictly for 1≤j≤d−1. Thus exactly the path edges have length
D*>1, all d−2 length-three chords and both endpoint chords
are unit, and every other pair is strictly below one.

The intersection K of the closed unit disks at the endpoints
contains the origin in its interior. Its diameter is strictly
less than one. Otherwise two sites in K at unit separation
exist by convexity, and no P_j is in K because it has a diameter
mate. The unit lens at the two sites contains all P_j. Two of
them on the same closed side of the line through the lens
centers have distance strictly less than one: with lens centers
at (±1/2,0) their first coordinates lie strictly between ±1/2,
and for Y,Z with y_Y≥y_Z≥0 we have
|Y−Z|²<(|x_Y|+1/2)²+y_Y²≤1. Reflect for the other side.
Thus all path edges and the unit chord P₀P_d would have to
cross sides strictly, impossible on this odd cycle.

Every defining circle of K contributes a positive arc.
Indeed take any same-parity neighbors P_j,P_(j+2); there is
a unique point on the open radial segment from O=0 to P_(j+1)
at distance one from both, by symmetry, continuity and strict
radial increase (cos x>0). All other sites of that parity are
strictly closer by the angular formula for odd index differences,
now with one radius reduced. Sites of the pivot's own parity
are strictly within one by interpolation between the origin
and pivot: they have radius <1 and distance ≤1 to the pivot.
The contact circles meet transversely (positive center distance
at most one), so both have positive boundary arcs. Each center
occurs in at least one such same-parity pair.

There are therefore exactly a=d+1 junctions. To detail this
count, each circle is cut by the other disks in short arcs
of width <π, whose nonempty intersection is connected. The
positive arcs cover the boundary of the convex body. A
boundary point with two tight circles is an endpoint of
both arcs by transversality; at most two such positive
arcs can end at a point on the simple boundary. Thus there
is exactly one transition per arc and no triple contact.
All other boundary points are singles.

Now for j junctions, t interior sites and any boundary
singles, the excess is e−a+j−t=j−1−t. Taking all a junctions
and t=0 gives exactly λ=d and is necessary to attain it.
The upper comparison D*<H(d+1) follows from the sharp bound:
equality requires a regular odd polygon of diameter endpoints,
whose diameter graph is a cycle, not our path. This completes
the proof that D* lies in the interval (2) and is its maximum.

Finally at λ=4 the unit square also realizes D*=√2. Its four
unit disks have common interior (the center), all four boundary
arcs are positive by symmetry, and their intersection has
diameter less than one by the same lens argument, since any
three square vertices have all separations at least one.
Thus it has four junctions by the same transition argument.
With e=a=4 one needs and can use all four junctions, no
interior points and arbitrary boundary singles. The reduction
already accounts for every possible configuration at this value.
