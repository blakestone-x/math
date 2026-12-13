# At maximum second-distance multiplicity, another length is rare

Let X be a finite planar set with n points and at least two distinct
positive distances. Write D for the diameter, normalize the second
largest distance to one, and write m for the minimum. Count unordered
pairs. Call a distance rare if it occurs at most n times.

**Theorem.** If the second-largest distance occurs exactly 3n/2
times, then X determines a rare distance other than D. In fact m
is rare unless X is the eight-point square configuration below;
in that configuration the third-largest distance is rare instead.

This is the equality regime of
[Vesztergombi's 3n/2 bound](https://doi.org/10.1016/0012-365X(87)90027-6),
not the general Erdős–Pach two-rare-distances assertion. Compare the
simultaneous-multiplicity question in
[Clemen, Dumitrescu and Liu, Problem 1.6](https://arxiv.org/pdf/2505.04283v5).
The argument does not assume that the two-ring construction describes
all equality cases, nor claim priority for the equality result.

## Applicability of the deficit

Call the endpoints of diameters active; let a be their number.
Other points are inactive. We use the notation and proof of
[the jump deficit](../second-distance-occupancy-defect-1867/theorem.md).
In particular there are at most a active unit pairs, by the row
and column argument there (which needs no inactive sites).

We first settle the cases outside its theorem. If there is just
one inactive point, its active unit neighbors cannot include three
in any open semicircle around it: this is precisely the three-point
contradiction in the [degree lemma](../second-distance-local-degree2-1030/README.md),
where a second inactive point is used only to get an open semicircle
in the first place. There are at most three such neighbors in all.
Indeed four would be two antipodal pairs, since all four successive
two-gap sums in their angular order would have to be at least π.
That gives D=2 but also a cross distance at least √2 and less than
two, impossible. Thus with a≥3 and at most one inactive site
equality cannot occur: a+3<3(a+1)/2 for a>3, and at n=4 not
all six pairs can be unit.

If a=2 there is just one diameter AB. For n≤4 equality is
impossible as before; assume n>4. With no unit pair between
inactive sites, at most two sites can touch both A and B,
so the unit count is at most n. Otherwise both ends of any such
pair are strict hull vertices by strict convexity of squared
distance, and the pair must cross AB by the diagonal rule in
the jump proof. Use the two closed hull chains from A to B
and B to A. The same matrix count with an interior mark applies,
now with **both** pairs of opposite endpoints identified:
U₀=Vₖ, Uₗ=V₀. Neither coincidence can occur in a strict inversion,
and every hull unit pair is represented across the two chains.
There are at most h+1 such pairs for h hull vertices (l+k=h
if l,k count the steps on the two chains). By the strict
half-lens observation in the jump proof, no nonvertex could
touch both A and B: they are on opposite sides of the chosen
inactive unit chord. Thus nonvertices add at most n−h
pairs, giving at most n+1<3n/2 overall.

We may now apply the deficit in its stated domain. Equality forces

* a=n/2, with all a possible active unit pairs present;
* all a inactive sites double contacts, one at each transition
  of the unit disks centered at the active vertices;
* either the active diameter graph is the alternating odd cycle,
  or it is the perfect matching of opposite vertices in even order.

The inactive sites are on the boundary of the intersection of
the active disks. They are strictly convex in their own right,
since a supporting unit disk exposes its contact. Their cyclic
order is that of the transitions. In particular the transition
for a counterclockwise pair of consecutive active vertices is
the **left** unit intersection: the outward normals there turn
counterclockwise through an angle below π.

## Odd cycle

Write a=2d+1. The diameter graph has step d in active order,
and the unit pairs have step d−1 by the alternating jumps.
Here a≥5. Follow the diameter walk in step d, and write βᵢ
for the angle at its ith vertex between its two diameter rays.
Each such angle lies in (0,π/3), since the other endpoints
are consecutive active vertices, not diameter mates. The turns
of the walk all have the same sign by cyclic order, with turn
magnitudes π−βᵢ. Chords skipping three steps have length one
because 3d is congruent to d−1 modulo a. Summing those three
edge vectors gives

    1/D² = 3−2 cos βᵢ−2 cos βᵢ₊₁ + 2 cos(βᵢ+βᵢ₊₁).

The right side is symmetric and strictly decreasing in each
variable on this square, since sin(x+y)>sin x for 0<x,y<π/3.
Thus βᵢ=βᵢ₊₂, and odd period implies all are equal. The walk
is an orbit of a fixed rotation: the direct isometry taking one
edge to the next is a nontranslation and carries the succeeding
edges along by the constant signed turns. The a distinct vertices
therefore form a regular a-gon.

Put θ=π/a. Its radius R=1/(2 cos(3θ/2)) is less than one.
By the left-intersection rule its junctions have radius

    r=√(1−R² sin² θ)−R cos θ,

opposite the outer side midpoints. Here 0<r<R, the upper
inequality following from 2R cos(θ/2)=D>1 by squaring.
Because a is odd the two sets of radial directions coincide.
The only candidates for the minimum are the inner side
(occurring a times) and the same-ray mixed distance R−r
(also a times). Even a tie gives at most 2a=n.

## Even case: metric preliminaries

For a=4 the four active sides are all unit and both diagonals
are diameters. This is a square, and its four junctions form
the inner square of radius (√3−1)/2 rotated by π/4 from the
outer square. The inner diameter √3−1 occurs twice and is
third largest: the smaller mixed distance and inner side
both have square 2−√3. The latter minimum occurs 8+4=12 times.

Henceforth a≥6. Consecutive active vertices B,P and their
respective diameter mates F,Q are in order B,P,…,F,Q,… .
Both cross legs PF,QB have length one by the full B-jump
condition. Their bases BP=x and FQ=y are less than one:
the unit active pairs join vertices at cyclic step a/2−1,
and the diameters are the opposite pairs. There are at least
three diameter directions, so two make a smaller line angle
at most π/3. Adding their vectors in these orientations
gives √3 D≤2 by the two cross distances. Thus D≤2/√3.

The interchanged distances of F,Q to B,P and their common
side of BP give reflection symmetry. In coordinates with
L=√(1−(x−y)²/4), l=√(1−x²/4) we have

    B=(−x/2,0),    P=(x/2,0),    F=(y/2,L),    Q=(−y/2,L),
    D²−1=xy,       X=(0,l)

where X is the junction of B,P (also using X as a point name
in these local coordinates). In particular

    FX²=QX²=y²[1/4+(2x−y)²/(16(L+l)²)] < y²/3.

So m<1/√3 and no active side is a minimum, since every side
arises as an opposite base FQ.

Every minimum within either polygon (active or inactive) must
be a side. For two active endpoints at distance m, take outward
unit normals from their diameter mates, dividing by D; their
difference is at most (D+m)/D<√3. For two inactive endpoints
choose outward unit normals from their supporting centers; the
difference is at most D+m<√3. These normals support the respective
polygons by the closed diameter disks or closed unit disks.
Hence their shorter normal turn is below 120°. On that portion
of the polygon every intermediate vertex sees the chord at
angle above 60°: all directed side vectors lie in the tangent
sector of width below 120°, and so do their partial sums.
An angle above 60° is impossible opposite a minimum, since
the other two sides are each at least m. This proves adjacency,
and in particular there are no active-active minima.

## Mixed minima

At the junction X above the only possible mixed minimum ends
are F,Q. Indeed every other active vertex except the supports
lies in the open chain from P to F or from Q to B. Consider
the former and write V for the vertex. It is opposite X across
the chord PF, since X lies strictly on the interior side of PF:
the determinant has sign (y−x)l+xL>0, immediate if y≥x and
otherwise from L>l. Use PF as horizontal unit segment, P
at the origin, and X above it. Write X=(cos γ,sin γ) with
cos γ=1−FX²/2>5/6, and V=(v,−w) with w>0. If v≤0 then
VX≥cos γ>FX; if v>0 then

    VX²−VF²=2v(1−cos γ)+2w sin γ>0.

In neither case can VX attain the minimum. Reflection handles
the other chain. Thus a junction has either two or zero mixed
minima, since FX=QX. Call these types full and empty.

## The charge

No two full junctions X,Y can be at minimum distance.
Suppose otherwise. They are consecutive by the normal argument,
so share a supporting center P and have the common mixed minimum
neighbor Q opposite P. In particular

    PX=PY=1,    QX=QY=XY=m,    PQ=D.

Along the bisector of XY this forces
D=√(1−m²/4)+√3 m/2 (the difference is less than one).
Consequently each of the two active sides at P has length x
satisfying

    x=(D²−1)/y ≥ (D²−1)/(2m)
      = m/4 + (√3/2)√(1−m²/4) > √11/4,

because its opposite base y joins the two mixed minimum ends
of a full junction and m<1/√3. Each such side has projection
of magnitude xL/D on the line perpendicular to PQ, by the
coordinates above. As L≥√3/2 and D≤2/√3, this exceeds 3x/4.
The two sides project to opposite signs by strict convexity.
The distance between their other endpoints is therefore above
3√11/8>1. But those endpoints are two active steps apart, not
diameter mates when a≥6. This is impossible.

Now charge the two mixed minima at each full junction there.
Charge each minimum side of the inactive polygon to **one**
empty endpoint, which exists by the preceding contradiction.
An empty endpoint receives at most two charges because only
its two incident polygon sides qualify. There are a junctions,
so all minimum pairs together number at most 2a=n. The proof
requires no regularity of the even active polygon.
