# A sharp angular bound on the largest distance from excess at the second

Let n distinct planar sites have second-largest distinct distance
one and diameter D>1. Count unordered pairs and put

    λ = (number of unit pairs) − n.

**Theorem.** If λ≥4 and k is the least odd integer at least λ, then

    D ≤ 1/(2 cos(π/k) − 1).                                (1)

For **each** λ≥4 the bound is attained. In every equality case
the diameter endpoints form a regular k-gon. With their closed
unit disk intersection K, add distinct sites as follows:

* If λ is odd, include all k junctions of K.
* If λ is even, include either all but one junction, or all
  junctions and exactly one interior point of K.
* In either case add any finite number, possibly zero, of distinct
  nonjunction boundary points of K. Use no other sites.

These prescriptions are necessary and sufficient, up to congruence.
The regular polygon is scaled to second-largest distance one.
The attaining examples are not constrained to a single size n.

In particular D²−1 ≤ (2π²+o(1))/λ² with optimal leading
constant. For 1≤λ≤3 we give only the elementary fallback D≤2:
otherwise distance at most one is an equivalence relation,
and unit pairs are diameters of their classes. Summing the
planar diameter bound gives at most n of them. The theorem
concerns the top two distances, not the general two-rare-distances
conjecture. For surrounding multiplicity bounds see
[Vesztergombi, 1987](https://doi.org/10.1016/0012-365X(87)90027-6)
and [1996](https://doi.org/10.1016/0012-365X(95)00202-8).
No priority claim is made.

## The count to be paid for

Write a for the number of active sites (diameter endpoints) and
d for the number of diameters. We use the
[jump deficit](../second-distance-occupancy-defect-1867/theorem.md).
For λ≥4 we can assume a≥3 with at least two inactive sites,
by the small cases of [the saturation proof](../second-distance-saturation-rare-length-1868/theorem.md):
a=2 gives at most n+1 unit pairs, and at most one inactive
site gives at most n+2 for a≥3. These preliminary bounds in
that proof do not require saturation.

Recall the infinite list of oriented diameter pairs (i,j)
on the counterclockwise active polygon labeled modulo a,
where i<j<i+a and all lifts are included. The order is
lexicographic and both coordinates are nondecreasing. A jump
is a change of both indices by one (B) or of just the first
(X) or second (Y) by one. A shift by d replaces (i,j) by
(j,i+a). Count d jumps, continuing through the seam on the
infinite list: the next half-period swaps X and Y.

Let s count B jumps, r singles, b singles immediately after B
and u singles immediately after an identical single. Thus

    v=r−b−u

counts unlike consecutive single pairs, by their second member,
and a=2s+r. The two inequalities (1),(2) of the jump deficit
give, using their nonnegative q,t,ρ,

    λ ≤ a−2u−b−q−t−ρ ≤ 2s+v−u.                            (2)

A B jump with a coincident endpoint would make the graph a
star: for example if (i,j) to (i+1,j+1) has j=i+1 then the
first index stays j from the latter entry to (j,i+a). Reversing
the half-period treats coincidence modulo a on the other side.
A star has s=1 and v=0 since all jumps between successive
entries of its pivot row are of the same kind. This contradicts
(2), so every B jump below uses four distinct endpoints.


## Direction accounting

Attach to an oriented diameter (i,j) its vector directed
from i to j. These directions occur in increasing angle
order over a full period, totalling 2π: their negatives are
strictly exposing outer normals at the starting vertices by
the diameter disks centered at their mates. Within a row
the angular order is the cyclic order of the partners inside
the strict inward angle. The vector reverses after d terms,
so the positive successive angular gaps total π per half-period.
In particular pairs counted across a seam have exactly their
actual directions, and each angular gap after d terms repeats.

Set

    β=acos(1/D),         g=acos((1+1/D)/2).

For a B jump of angular gap z, both cross legs have length
at most one: a diameter at either off-diagonal corner would
lie strictly between the successive entries. Regrouping the
sum of the two directed diameter vectors into the two
cross-leg vectors gives 2D cos(z/2)≤2. Thus

    z ≥ 2β > 2√2 g,

since sin(g/2)=sin(β/2)/√2 and arcsine is strictly convex
on (0,1).

Now take two adjacent unlike singles of angular gaps x,y.
They give three consecutive diameters on a path, possibly
closing to a triangle. In all cases 0<x,y≤π/3: each is the
angle between two radii D whose ends are at most D apart.
For example the list (i,j),(i+1,j),(i+1,j+1) gives along
the path the first directed vector minus the second plus
the third. The other order is equivalent by the half-period
exchange. The end chord has length at most one: if the ends
are distinct a fourth diameter would produce a four-cycle,
impossible by crossing, and if they coincide use length zero.

Squaring the alternating sum and putting w=(x+y)/2 gives

    1−1/D² ≤ 8 cos w sin(x/2) sin(y/2)
           ≤ 4 cos w (1−cos w).

The last inequality is strict unless x=y. Hence
(2 cos w−1)²≤1/D² and

    (x+y)/2 ≥ g,     with equality only if x=y=g.           (3)

In fact

    xy ≥ g².                                                (4)

Indeed the first inequality and cos w≤cos g force
sin(x/2) sin(y/2)≥sin²(g/2), using
4 cos g(1−cos g)=1−1/D². The function log sin(exp(t)/2)
is concave for 0<exp(t)≤π/3: its derivative is z cot z
with z=exp(t)/2, strictly decreasing by sin z cos z<z.
Thus sin²(√(xy)/2) bounds that product from above, proving (4).

## The odd rounding

Sum (3) using half of each of the two single gaps every
time. No gap is used more than twice across the cyclic seam.
With the B estimates this gives

    π ≥ (v+2s)g,      strictly if s>0.

For λ odd this suffices. For λ even we need one more g.

* If s=0 then v is odd: the continued word of single symbols
  goes from its initial symbol to its opposite in d changes,
  and v counts the switches. Thus v≥λ+1.
* If s≥2 the B estimates more than pay for the extra g,
  since 2s(√2−1)>1.
* If s=1 we may assume v+2=λ, else we are done.
  Then u=0 by (2). There is one run of alternating singles
  of odd length r=v+1≥3. For its first three gaps x,y,z,
  (4) gives x+y+z≥y+2g²/y≥2√2 g. Partition the remaining
  r−3 gaps into adjacent pairs and use (3) on each. Together
  with the unique B jump the total exceeds
  (4√2+r−3)g>(r+2)g=(λ+1)g.

This proves π≥kg, hence (1), with strict inequality in the
angle budget if there is any B jump.

## Equality and attainment

If π=kg, all jumps are single, v=k and all neighboring
changes are unlike. Indeed any unused half of a gap would
make the angular inequality strict. All the gaps are g=π/k
by (3), with a=d=k. The directed diameter vectors are equally
spaced on the circle. Every active vertex occurs exactly
twice as first coordinate, in adjacent entries. The difference
of the two vectors in each such row is a consecutive active
side vector, as the second index increases by one. These
side vectors are all equally long and successive ones turn
through 2π/k since the row starts are two entries apart.
Therefore the active polygon is regular.

Conversely take the regular odd k-gon, k≥5, and put θ=π/k.
Its radii and longest chords are determined by

    R=1/(2 cos(3θ/2)),     D=2R cos(θ/2)=1/(2 cos θ−1).

It has k diameter pairs and k unit pairs. In particular
1/2<R<1. For a point at radius z, one of the polygon vertices
is at angular separation at least π−θ. Thus a point in K,
the intersection of the k unit disks centered there, satisfies

    z²+R²+2Rz cos θ ≤ 1,
    z ≤ r=√(1−R² sin² θ)−R cos θ < 1/2.

The strict bound follows since R cos θ>1/2 and r>0 since
R<1. Equality z=r holds exactly on the rays opposite the
side midpoints; these k points are in K with exactly the
two corresponding unit contacts. Indeed for any noncentral
point the farthest vertices are determined by angular
separation, and a tie occurs precisely on such a ray.
All other boundary points have one unit contact, all
interior points have none; there are no inactive-inactive
unit pairs since 2r<1. All active vertices remain diameter
endpoints. If j₀ junctions and t₀ interior sites are used,
the excess is exactly j₀−t₀, irrespective of the number
of singly supported sites. Since j₀≤k the alternatives in
the statement follow. This both realizes equality at every
specified excess and verifies the sharp leading constant.
