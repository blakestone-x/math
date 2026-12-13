# The three small excesses at the second-largest distance

Let a finite set of n distinct planar sites have second-largest
distinct distance one and diameter D>1. Let λ be its number of
unordered unit pairs minus n. Put

    φ = (1+√5)/2,       L = √(2+√3).

**Theorem.** Allow n to vary.

1. For λ=1 the supremum of D is L and is **not attained**.
   Every D in (√3,L) occurs. In this range the diameter endpoints
   form an isosceles triangle of sides D,D,1. The other sites
   consist of all three junctions of the intersection of its closed
   unit disks, together with any finite number (possibly zero) of
   further distinct boundary points.
2. For λ=2 and for λ=3 the maximum of D is φ. At this maximum
   the diameter endpoints are the vertices of a regular pentagon
   of side one, or four of those vertices. Let K be the intersection
   of the closed unit disks centered at the chosen vertices. Include
   j of its junctions, t interior sites, and any finite number of
   other boundary sites, all distinct. The exact rule is

       j−t = λ       for the pentagon,
       j−t = λ+1     for the four-vertex truncation.

   These prescriptions are necessary and sufficient.

A junction here is a boundary point where two unit circles meet.
Together with the [odd-rounded top-gap theorem](../sharp-odd-rounded-top-gap-1882/theorem.md)
this gives the sharp supremum at every positive integer excess.
At D=φ all excesses 1 through 5 occur (take that many pentagon
junctions) and none higher can occur. The first assertion does
not classify all configurations of excess one at D=φ. These
results concern the largest two distances, not the full
Erdős–Pach rare-distance conjecture.

## The count and the exceptional small sets

Call diameter endpoints active, their set A, and the other sites
inactive. Let a=|A| and let e count unit pairs within A. Inactive
sites are within one of every site. If two of them form a unit pair
then D≤√3: all sites are within √3/2 of the pair's midpoint by
the parallelogram identity.

Use the elementary small cases from the
[saturation proof](../second-distance-saturation-rare-length-1868/theorem.md),
whose bounds here do not require its equality hypothesis:
for a=2 one has λ≤1, and positive excess requires an
inactive-inactive unit pair (otherwise at most two sites touch
both active endpoints). For a≥3 we have e≤a and a lone inactive
site has at most three unit neighbors. Thus at positive excess
there is an inactive site; if it is unique then

    λ ≤ e−a+2.                                            (1)

In particular λ≥2 would require e=a and three unit neighbors.

For a≥3 use the [jump deficit](../second-distance-occupancy-defect-1867/theorem.md).
In the lexicographically ordered unwrapped list of all oriented
diameters (i,j), i<j<i+a, on the cyclic active polygon, each jump
advances the first or second index alone by one (a single), or
both by one (B). In d jumps, where d is the number of unordered
diameters, each pair (i,j) shifts to (j,i+a). Over these d jumps
let s count B jumps and let u,v count consecutive identical and
unlike singles respectively, by their second member, continuing
the actual list across the seam. Let q count B jumps across
whose two advancing hull gaps an inactive-inactive unit chord
occurs. The active-mark argument gives

    e ≤ 2(s−q)+v.

If there are at least two inactive sites, (1),(2) of the jump
deficit give

    λ ≤ e−u+q.                                             (2)

Indeed j+p≤a−u−2q in that notation and
ρ=a−b−u−2q−e. All uses of (2) below have this population.

## Three possible jump patterns

**Star.** The active leaves on the pivot's D-circle occupy an
arc of width at most π/3. The only possible unit pair among
them joins the extremes: the chord is strictly increasing with
angular width and no leaf pair is a diameter. Thus e≤1.
Here s=1, v=0, u=a−3, as seen by reading the pivot row and
the jump to its reverse orientation. If q=1 then e=0 by the
active-mark bound. Thus e+q≤1, so λ≤1 by (1) or (2).
When λ=1 and D>√3, (1) precludes a lone inactive and q=0,
so (2) forces a=3 and e=1.

**Nonstar with a B jump.** Its four endpoints are distinct:
a coincident endpoint forces a star, as in the jump argument
of the odd-rounded theorem (the first index stays fixed to the
half-period endpoint after a jump from (i,i+1); use the
half-period exchange for the other coincidence). The two
diameters are diagonals of a convex quadrilateral. Both cross
legs are at most one, since a diameter there would be an
intervening entry. Of the two advancing sides at most one
can be a diameter, since disjoint diameters must cross.
Ptolemy's inequality gives D²≤1+D, so D≤φ.

At equality the cross legs have length one, the advancing
sides have lengths D and one. Label the four vertices in cyclic
order 0,1,2,3 with 30 the long advancing side. Their full
distance table is that of four successive regular pentagon
vertices: 02,13,30 have length φ and 01,12,23 length one.
The sides 30 and 12 are actual consecutive active pairs.
Every further diameter must therefore meet 0 or 3, since it
cannot cross the side 30. A new partner of 0 must lie between
1 and 3 to cross 13, hence strictly between 2 and 3 in active
order. But on the D-circle at 0 the distance to 1 is strictly
increasing as the ray turns from 02 to 03 within the inward
angle. That partner would have distance to 1 strictly between
one and D. Reflection treats a partner of 3. Thus A consists
of just these four vertices.

**No B jumps.** Then d=a and u+v=a. The number v is odd,
because the symbols of the singles interchange after d jumps.
We recall the local angular proof from the odd-rounded theorem;
it uses no assumption on excess. The positive angular gaps
between successive directed diameters total π in d jumps.
For an unlike pair of singles with gaps x,y the alternating
sum of the three diameter vectors is an end chord of length
at most one (a fourth diameter would form a four-cycle; use
zero if the ends coincide). With w=(x+y)/2, x,y≤π/3,

    1−1/D² ≤ 8 cos w sin(x/2) sin(y/2) ≤ 4 cos w (1−cos w),

so w≥g=acos((1+1/D)/2), with equality only at x=y=g.
Charging the two half-gaps yields π≥vg since no gap is used
more than twice, including at the seam.

For D≥φ we have g≥π/5. If v=5 then equality is necessary
throughout: D=φ, every jump is adjacent only to unlike
singles, and every gap is π/5. The active polygon is a
regular pentagon: each row consists of two successive
vectors whose difference is a consecutive side vector,
and the row starts are two entries apart, so these sides
are equally long and turn by 2π/5.

Otherwise v≤3. The u redundant fan partners in the jump
proof are distinct leaves: the changing index in two
identical consecutive singles occurs just once between
its predecessor and successor. Deleting these leaves
therefore leaves v vertices and v diameter edges (the fan
pivot has degree at least three). This requires v=3 and
a triangle. Any inactive site must be within one of this
equilateral triangle, so D≤√3 by its circumradius. Further,
λ≥2 is impossible here. For one inactive, (1) needs e=a
while e≤v=3, ruling out a>3 and also the triangle itself
where e=0. For two or more, (2) needs e≥2+u, so u≤1. If
u=0 we again have the triangle; if u=1 then a=d=4, giving
e≤6−4=2, also insufficient.

Consequently for λ=1 and D>√3 only the three-vertex star
is possible. For λ≥2 and D≥φ only the two pentagonal
possibilities at equality remain.

## The isosceles limit is strict

Write the active star as B=(−1/2,0), F=(1/2,0), P=(0,h),
where h=√(D²−1/4). Two distinct inactive sites give by
their midpoint a point strictly inside all three unit disks.
The triangle is acute, so its enclosing radius is its
circumradius D²/(2h): the circumcenter is a convex combination
of the vertices and the same weighted mean of squared
distances from any point is at least the squared circumradius.
Thus D⁴<4D²−1, or D<L in this range. This excludes even
D=L.

Conversely fix √3<D<L. The intersection K of these three
disks has diameter less than one: the disks at P and B alone
confine it to radius ℓ=√(1−D²/4)<1/2 about their midpoint.
The BF junction X=(0,√3/2) satisfies 0<PX=h−√3/2<1.
For the BP junction take

    Y=(−1/4+hℓ/D, h/2−ℓ/(2D)).

It lies on both circles; its first coordinate is positive since

    h²ℓ²−D²/16 = D²−1/4−D⁴/4 > 0.

Hence FY<BY=1. Reflect Y in the vertical axis to give the
FP junction Z. These three distinct points each satisfy
the third disk inequality strictly and have transverse
circle intersections, so each incident circle contributes a
positive arc locally. No other junctions are possible:
the other BF intersection is outside the P disk, and the
other BP intersection has negative first coordinate, hence
is outside the F disk; reflect for FP. In particular the six
sites consisting of the triangle and X,Y,Z have just the
two stated diameters and 1+6=7 unit pairs, proving approach
to L from below. More generally if j junctions and t interior
points are used, all remaining inactive sites being boundary
singles, then λ=j−t−2. This gives exactly the first prescription.

## The two attained maxima

For the pentagon or its truncation, use the full pentagon's
center and radius R=1/(2 sin(π/5))<1. Its longest consecutive
angular gap among retained vertices is at most 4π/5. Thus a
point of K at radius z has

    z²+R²+2Rz cos(2π/5) ≤ 1.

This forces z<1/2, since R>4/5 and cos(2π/5)>3/10 give
R²+R cos(2π/5)>3/4. There are no inactive-inactive unit
pairs. On each ray from the center the farthest active
vertices are exactly the angularly nearest ones to the
opposite ray. A tie occurs precisely opposite the midpoint
angle of a gap between consecutive retained vertices.
Along each such ray the farthest distance increases strictly
from R to one at a unique positive radius, hence K has
exactly a junctions, one per gap. Its other boundary points
have one contact and interior points none. Every retained
vertex is still a diameter endpoint. Counting gives
λ=e−a+j−t, with e=5 for the pentagon and e=3 for the
truncation. This proves both directions, including availability
of the required junction counts in each model.
