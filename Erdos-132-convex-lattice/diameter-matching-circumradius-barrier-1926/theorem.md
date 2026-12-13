# A circumradius barrier for shrinking the disks of a diameter matching

Let S be a finite planar set with largest distinct distances
D>1 and 1. Suppose its entire diameter graph consists of f≥4
disjoint edges and isolated vertices. Write A for the a=2f
endpoints, T_i for them in cyclic order, U_i=T_(i+f) for their
mates, and d for the third-largest distinct distance, which
exists as shown below. Put

    p=D²−1,       K_r = intersection of the closed disks
                         of radius r centered at A.

Say a center survives at radius r if its circle has a positive
arc in K_r. Define

    b=D−√3/2,    R_*=(b²+1/4)/(2b),
    g(z)=√(1−z²/4)+(1−√3/2)z,    c=cos(π/f).

**Theorem.** All centers survive for every r≥R_*, where

    1/2 < R_* < √(1−3p).

All centers survive throughout d≤r≤1 if **any one** of
the following holds:

* d≥R_* (in particular if d²≥1−3p);
* D>g(d);
* D>[(1−(1−√3/2)c)²+c²/4]^(−1/2);
* there are two consecutive full jumps, meaning that for
  k=i and k=i+1 both |T_k U_(k+1)| and |U_k T_(k+1)|
  are one, for some i.

In any of these cases each site strictly inside K_1 has
at most two active (i.e. A) neighbors at distance d. No
regularity or completeness of the cross legs is required
in the first three criteria. The conclusion concerns
contacts from interior sites, not all third-distance pairs.

## The two scales

The active sites are strictly exposed by their diameter disks.
Any two disjoint diameters cross by strict diagonal-sum
comparison. Hence the mate pairing is the stated shift.
Let v_i=(T_i−U_i)/D be the exposing normal at T_i. The
positive successive normal turns occur in vertex order, with
each half-period summing to π by antipodality. For one step
of turn at most π/f, adding the two diameter vectors and
regrouping into two cross vectors gives

    D cos(π/(2f)) ≤ 1,   D≤sec(π/8)<1.084,
    0<p≤3−2√2<.172.                                         (1)

By the [pinned order theorem](../exposed-targets-pinned-distance-degree-1899/theorem.md),
at a diameter endpoint distances to active vertices strictly
decrease in each direction from the mate: the other rays
are acute to the mate ray by the diameter bound and occur
in polygon order, and all targets are visible at scale D.
Thus only the vertices adjacent to the mate could be at
unit distance. In particular d exists and every two-step
active chord has length at most d, since f≥4. For a turn
across two steps of size at most 2π/f, the same vector sum
now uses chords of index difference f−2, both subunit. This
proves

    d ≥ D cos(π/f) = Dc > 1/√2.                             (2)

## A local lens inequality

Consider consecutive active vertices P,T,Q, and write U
for the mate of T. Put z=|PQ|≤d. If the angle at T is
obtuse, let R be the circumradius of P,T,Q. Then R<1 and

    D ≤ √(1−z²/4) + R − √(R²−z²/4).                        (3)

To prove this, write P,Q=(±z/2,0) and place T above their
line. Since the angle is obtuse, T lies on the upper minor
arc of the circumcircle with center O=(0,−√(R²−z²/4)).
The horizontal coordinate of T is strictly between those
of P and Q. Now U belongs to the two closed unit disks at
P,Q. The maximum distance from T in their lens is attained
at its lower corner L=(0,−√(1−z²/4)). Indeed at an interior
point of its boundary arc centered at P, a maximum would
have to be in the antipodal direction to PT. That ray from
P points away from Q and its unit step lies outside Q's
disk. The other arc works identically, and of the two
corners the lower is farther from T.

If R≥1, then L is at or above O. In

    |T−L|² = R² + |O−L|² + 2(T−O)·(O−L),

the scalar product is maximized on the upper minor arc at
an endpoint, so |T−L|≤1, impossible. For R<1 the same
formula maximizes the distance at the summit of the arc.
Its distance to L is exactly the right side of (3).

The right side of (3) increases strictly with z in (0,2R)
for R<1 and decreases strictly with R for fixed positive z.
We have 0<b<1/2, so R_*>1/2. If R≤1/2 then R<R_*
immediately. Otherwise we can increase z to one since
z≤d<1<2R. Thus

    b < R−√(R²−1/4),     R<R_*,

the latter obtained by squaring with R>b. Also R_*<1
since b>1−√3/2. For the quantitative margin put
s=D−R_*=p/(2b). Then 1−R_*²=s(√3−s). By (1),
√3>1.732 and √3<1.733,

    p/.436 < s < .172/.267 < .645.

The quadratic is increasing on that interval, so

    (1−R_*²)/p > (1.732−.172/.436)/.436 > 3.                 (4)

This proves the claimed barrier for obtuse consecutive
triples. No bound for all acute triples is asserted.

## No first collapse above the barrier

A center survives precisely when there is a point of its
circle strictly inside all other defining disks. This follows
because distinct circles have finitely many intersections.
Survival is open as a condition on positive radii by radial
continuation of a strict witness. All centers survive for
all sufficiently large r: move from T_i distance r in the
direction −v_i. The squared distance to another active
vertex Q minus r² equals

    |T_i−Q|² − 2r v_i·(T_i−Q),

which is eventually negative by strict exposure.

Whenever all centers survive, the feasible part of each circle
is a connected short arc by the disk cuts. The negative outward
normal at each of its points strictly exposes its center among
A by expansion of the disk inequalities. So the arcs occur in
active order, each pair of successive arcs sharing a junction
on the boundary of the convex intersection. The intersection
has interior by moving a strict witness slightly inward. No
three arcs can meet: tight normals at a common point lie in
an open semicircle by the interior, and an intermediate
normal would leave its circle no local feasible arc there
and hence none anywhere by connectedness.

If any positive radius fails simultaneous survival, take the
largest failing radius R₀, by continuity and eventual survival.
As successful radii decrease to R₀ from above, take convergent
subsequences of all successive junctions simultaneously. The
two limits at any failed center T must coincide: otherwise
all disk cuts on its limiting circle contain both points
and thus the shorter interval between them, giving a positive
arc. The two points cannot be antipodal since another center
cuts out at most a short arc. Therefore the limit X of those
junctions satisfies

    |XP|=|XT|=|XQ|=R₀,      A ⊂ closed disk (X,R₀),

where P,Q are the original active neighbors of T. This also
treats simultaneous collapses, without reindexing centers.

The angle PTQ must be obtuse. If it were at most π/2,
the arc PQ of this circle away from T would be minor or
semicircular. All remaining active vertices lie in the
corresponding closed cap, by strict cyclic convexity and
disk containment. The cap has diameter |PQ|: the circular
arc has that diameter by chord monotonicity, and taking
its convex hull preserves diameter. Yet at least one diameter
edge is disjoint from P,T,Q since f≥4. This contradicts
|PQ|≤d<D. Thus (3) applies with R=R₀ and gives R₀<R_*.

This proves all-center survival at every r≥R_*.

## Third-rank consequences

If R₀≥d, (3) also implies

    D ≤ √(1−z²/4)+d−√(d²−z²/4) ≤ g(d),

by z≤d and the two monotonicities. This proves the second
criterion. The function g decreases on [1/√2,1], as is
seen from its derivative. By (2), D>g(Dc) suffices, and
squaring the equivalent positive-root inequality gives
precisely the displayed threshold involving c.

For the final criterion, let x_k=|T_k T_(k+1)|. On each
full jump x_k x_(k+f)=p by the isosceles trapezoid obtained
from the two equal cross legs and two equal diameters.
Pass to i+f if necessary so that x_(i+1)≤x_i. As in the
[full-cross proof](../full-cross-matchings-third-distance-rare-1923/theorem.md),
the two-step chord comparison gives

    1−d² ≤ 1−|U_i T_(i+2)|²
         = p+2(T_(i+2)−T_(i+1))·(U_i−U_(i+1))
         ≤ p+2 x_(i+1) p/x_i ≤ 3p.

Only the two indicated successive jumps are used. Finally
a site in the interior of K_1 has all active distances at
most d, so belongs to K_d. Under any of the criteria,
all defining circles there have positive arcs, hence no
point of K_d can have three tight constraints, as proved
above.

This is an analytic disk-survival criterion. In particular
a failure in the matching case f≥4 requires both the absence
of consecutive full jumps and D≤g(d); no converse or solution
of the unrestricted rare-distance problem is implied.
