# A jump deficit for the second-largest planar distance

Let a finite planar set of n sites have diameter D and second-largest
distinct distance normalized to 1. Let N be the number of unit pairs.
Both endpoints of any diameter are strict hull vertices. Call these
sites **active**; all others are **inactive**. Assume there are a≥3
active and at least two inactive sites. We impose no bound on the
number of distances and no gap or richness hypothesis.

Vesztergombi proved [the sharp N≤3n/2 bound](https://doi.org/10.1016/0012-365X(87)90027-6)
and studied [joint bounds with the diameter count](https://doi.org/10.1016/0012-365X(95)00202-8).
See also [Clemen, Dumitrescu and Liu, §2](https://arxiv.org/pdf/2505.04283v5)
for convex-layer bounds and constructions. Our object here is a
structural deficit in terms of the *order* of diameter endpoints,
missing marks and occupied junctions. No priority claim is made.

## The jump word

Label the active vertices cyclically by the integers modulo a.
Use the unwrapped list of all oriented diameter pairs

    (i,j),      i<j<i+a,

including every translate by (a,a), sorted lexicographically.
The second coordinate never decreases: otherwise two disjoint
diameters are nested, contrary to the strict diagonal-sum inequality
in a convex quadrilateral. Every integer occurs in each coordinate.
Successive pairs therefore advance by

    X=(1,0),     Y=(0,1),     B=(1,1).

The operation (i,j) ↦ (j,i+a) is an increasing bijection and
squares to translation by (a,a), a shift by 2d terms if there
are d unordered diameters. It thus shifts by d terms. This is
the half-period convention throughout: take d successive jumps,
and at the seam continue using the actual infinite word, so that
after d the single jumps X,Y are **interchanged**, not copied.
All counts below are invariant under choosing the start.

Let s count B jumps and r single jumps (X or Y), so a=2s+r.
Among single jumps let b count those preceded by B and u those
preceded by the same single symbol. Thus r−b−u count adjacent
unlike singles by their second member. If there are only singles,
b=0; if only B jumps, b=u=0. In each half-period every active
hull gap (open chain between successive active vertices) occurs
once, as one advancing coordinate. A B jump carries two such gaps.

A mark is a unit pair of strict hull vertices. Call a B jump
**occupied across** if some two inactive hull vertices, one in
each of its gaps, form a mark. Count these jumps by q, regardless
of how many such marks occur in each. Call the other jumps clean.
Let p count inactive hull vertices in clean gaps that have two
active unit neighbors. Write e for the number of marks wholly
within the active set. Define

    ρ = 2(s−q) + r−b−u − e = a−b−u−2q−e.

Finally j,t count nonvertices (sites other than strict hull
vertices) having respectively two and zero unit neighbors.

**Theorem.** With the preceding definitions,

    ρ ≥ 0,               p ≤ 2(s−q),
    j+p+2q ≤ min(a−u, n−a−t),                              (1)
    N ≤ n + j+p+q − t−u−b−ρ,                               (2)
    3n−2N ≥ 3u+2b+2ρ+2q+3t + |2a−n−u+t|.                (3)

In particular j+p+q≤t+u+b+ρ suffices for a second distance
occurring on at most n pairs, because the diameter count d≤a.
This is a sufficient condition, not an unconditional proof of
the two-rare-distances conjecture.

## Where marks can occur

For two disjoint noncrossing chords, if one is a diameter and
one a mark, **both** diagonals must be diameters. For two marks,
at least one diagonal must be a diameter. Indeed, the diagonals
have strictly larger total length, and only D exceeds one.

Consider a mark with both ends active, written (i,j) on the
unwrapped grid. Its row (first coordinate i) and column (second
coordinate j) are disjoint contiguous blocks of diameter pairs.
Orient the mark so the row precedes the column: if not, replace
(i,j) by (j,i+a), which exchanges the blocks by the half-period
shift. Write (i,v) for the last row entry and (w,j) for the first
column entry. Any intervening pair (k,l) has i<k<l<j, so forces
both (i,l) and (k,j) to be diameters. Monotonicity and extremality
then imply l=v and k=w. Thus there is at most one intervening
entry. Either

* the passage is a B jump, supplying at most two candidate
  marks per half-period jump (one per orientation of the list), or
* the passage is X followed by Y, supplying at most one candidate
  per unlike single pair across the two halves.

Now let z be an inactive hull vertex in the gap i to i+1.
Use the jump (i,v) to (i+1,w) with w=v or v+1 and represent
z by a nonintegral index between i and i+1. A mark from z must
end at an index in [v,w], unwrapping after z. An earlier end
would put both ends strictly between i and v, and a later one
would enclose the diameter (i+1,w). Either would force a
diameter incident to z. Hence inactive-inactive marks occur
only across B jumps. If one exists both active candidate corners
(i,w),(i+1,v) are forbidden: a distinct marked corner would be
noncrossing with this mark and neither diagonal can be a diameter.
This proves ρ≥0. A coincident corner is never counted as an edge.

In a clean gap of a B jump at most one inactive vertex can
contact both opposite active endpoints. Two would give a
noncrossing pair of marks with both diagonals touching inactive
vertices. Single jumps supply no such vertices, proving the
bound on p.

**Full trapezoid corollary.** Take two disjoint diameters at
positions t and v with t<v<t+d in the unwrapped list. Write their endpoints as
(i,j),(k,l), i<k<j<l<i+a. If il and kj are both marked, the
jump sequence from t to v is B, XYX or YXY. Thus a diameter
has at most two full links (both legs marked, joining another
disjoint diameter): one looking forward, determined by its
first jump if it exists, and one looking backward by reversing
the order. Indeed in the complementary half-period reading from
(k,l) to (j,i+a) the cross marks tested are ik and jl, the
other pair of opposite sides. We do not require these to be
unmarked.

The first mark's row i precedes its column l since the list
passes through (i,j),(k,l). For the other mark, column j precedes
row k. Every intermediate (x,y) must therefore satisfy:

* if x>i and y<l, it is the sole intermediate entry between
  (i,y),(x,l), by the mark il;
* if x<k and y>j, it is the sole intermediate entry between
  (x,j),(k,y), by the mark kj after the half-period exchange.

At least one holds because the two missing corners are marked.
Both cannot hold, since (i,y),(x,j) would violate monotonicity.
Each rule can cover at most one intermediate entry. A sole
entry would require its two bounding diameters to be the given
two, making the entry itself a marked corner. Two entries impose
XY followed by YX, or the reverse, with the middle jump shared.
In the case of one B jump, the two base lengths have product D²−1 by reflection symmetry:
the cross-legged quadrilateral has opposite vertices interchanged
by reflection in the perpendicular bisector of a base, and
subtracting the squared leg from the squared diagonal yields
the product.

## Counting a jump with many inactive marks

At an occupied-across jump, list the two closed chains as
U₀,…,Uₘ and V₀,…,Vₖ, each in forward order. Here m,k≥2 and
m+k−2 counts their inactive vertices. The only possible diameter
cells (i,j) for UᵢVⱼ are (0,0) and (m,k): any other active
corner, if distinct and a diameter, would fail to cross the
inactive-inactive mark. One pair of chain endpoints may coincide
in a star. This does not invalidate the following rule:

    An inversion (i,j),(i′,j′) of marked cells with
    i<i′, j>j′ requires (i,j′)=(0,0) or (i′,j)=(m,k).

For four distinct ends this is the diagonal rule. If Uₘ=V₀,
sharing this end across the two cells requires either i=m or
j=0, both impossible under the strict inequalities. Similarly
U₀=Vₖ would require i′=0 or j′=k. Thus the seam coincidence
does not create further inversions.

Fix an interior marked cell (x,y). Every marked cell is comparable
to it in product order. In the lower rectangle [0,x]×[0,y]
let h,l count marks in row 0 and column 0. The other marks
form a chain and have coordinates at least max(1,l) and
max(1,h) respectively, since no such mark may invert with
a boundary mark. Their count is at most

    x−max(1,l)+y−max(1,h)+1.

Thus the rectangle has at most x+y+1 marks. Reverse both
coordinates for the upper rectangle and subtract the shared
cell once. There are at most m+k+1 marks in all. This is just
**three** more than the inactive population of the two gaps,
irrespective of the number of inactive-inactive marks present.

If z is the total inactive hull population, clean gaps supply
at most their inactive population plus p marks meeting inactive
vertices in aggregate. Together with the active marks, the hull
therefore contributes at most

    e+z+p+3q = a+z+p+q−u−b−ρ.                              (4)

## Distinct junctions and blocked gaps

An inactive site is within one of every site. It has at most
two active unit neighbors by the
[local degree lemma](../second-distance-local-degree2-1030/README.md),
using the existence of a second inactive site. A nonvertex
cannot be farthest from any site by strict convexity of squared
distance, so its unit neighbors are all active. This adds
n−a−z+j−t to (4), proving (2). Also j+p+2q≤n−a−t by taking
two inactive endpoints per occupied-across jump; different jumps
use disjoint open gaps.

Let K be the intersection of all closed unit disks at active
vertices. The midpoint of two distinct inactive sites is interior.
Each contributing circle meets the others' disks in short-arc
cuts, so has at most one positive boundary arc. Positive arcs
occur in active order: a contact X on the circle at P has outward
normal X−P strictly exposing P in the negative direction among
the centers, by expanding the other disk inequalities. These
normals run in cyclic order. Each inactive double contact is a
transition between two positive arcs: just two constraints are
tight and they meet transversely (K has interior). Distinct double
sites use distinct transitions.

The u equal successive changes represent exactly the intermediate
diameter partners in the fan at an active vertex. Indeed an
unchanged coordinate gives a contiguous fan; its internal entries
are precisely these pairs of equal changes. Each intermediate
partner is a leaf: in the other coordinate its occurrence is
bracketed by strictly smaller and larger indices, so cannot repeat.
Delete those u letters, leaving a reduced list of a−u centers.
Each deleted disk strictly contains the reduced intersection:
on the D-circle of a pivot the neighbors lie on a short arc
of width at most π/3 by the diameter bound, and the unit disk
at a point of the reduced intersection contains both fan extremes.
It cuts out a short arc on that D-circle (D>1), so the intermediate
inclusions are strict. The two extremes survive since only leaves
are deleted. In particular j+p≤a−u. This already proves (1)
if q=0.

Suppose q>0. Select one inactive mark across each of these
q jumps, thus selecting 2q hull gaps. Neither active end of a
selected gap is deleted: an intermediate partner is bracketed
in its changing coordinate by two single changes of that
coordinate alone, so cannot border a B jump. This includes
the star seam, where the pivot may bound both gaps of one jump.
The selected marks have distinct ends and cross pairwise by
the diagonal rule, as neither diagonal could be a diameter.
Their endpoints therefore split the reduced cyclic list into
2q nonempty consecutive blocks, such that any two distinct
blocks lie on opposite sides of at least one selected chord.
Indeed in cyclic order the endpoints occur in some order
followed by their mates in the same order: cut at one selected
pair and use crossing on the two sides. So moving between
different blocks by at most q cuts changes at least one side.

For any selected chord write its ends as X,Y=(±1/2,0).
All sites lie in their common unit lens. Any two on the
same closed side of this line, distinct from X,Y, have
distance strictly below one. Indeed their first coordinates
are strictly between −1/2 and 1/2, and for U,V with
y_U≥y_V≥0,

    |U−V|² ≤ (x_U−x_V)²+y_U² < max(|X−U|²,|Y−U|²) ≤ 1.

Reflect for the other side. Thus each double counted by j
or p has both its supports in one block: it is not X or Y,
and must be on the strictly opposite side to its supports
for every selected chord.

For a block of k centers choose one such chord and take
the block above its line. Every counted double supported by
that block is below the line. At its first coordinate x,
the lower circle functions for the centers in the block,

    f_i(x) = y_i − √(1−(x−x_i)²),    −1/2 < x < 1/2,

have a tie for the maximum, equal to its second coordinate:
the site lies in all the disks and is on the lower boundary
of both supporting disks. Centers with equal first coordinate
cannot tie. For x_i<x_j, the difference f_i−f_j is strictly
increasing, since the derivative of −√(1−t²) is strictly
increasing on (−1,1). Hence the upper envelope changes
winners only from larger to smaller center coordinates.
There are at most k−1 tie locations: for instance, at a
tie all maximizers just before it must have first coordinate
at least the largest tied one and all just after it at most
the smallest tied one. Each tie gives at most one point.
Summing over the 2q blocks proves j+p≤a−u−2q.
Combining the two bounds (1) in (2) gives (3).

## Extremal structure

Equality N=3n/2 requires a=n/2 and u=b=q=t=ρ=0. Then j+p=a,
so every inactive site contacts two active sites and every active
disk transition is occupied. All a possible active marks must
be present. If all jumps are B, a is even and the diameter
graph is the matching joining opposite vertices, with both
cross marks at every successive pair of diameters. If there
are single jumps, b=0 forces all jumps single, and u=0 makes
them alternate. Since the half-period exchanges X and Y, a=d
is odd. Each vertex occurs twice in its coordinate and has two
partners; in fact the graph is the odd cycle of longest-step
chords. To see the step, start with an X jump at (0,k). The
next jumps alternate, and after a jumps the first coordinate
is (a+1)/2, which must equal k. The marks are the corresponding
next-step chords, except that a=3 cannot have a active marks
as all three pairs are diameters.

These are necessary structures, not a general claim of
regularity or a resolution of the two-rare-distances problem.

## Checks

The bound is attained, for example, by an even regular a-gon,
a≥6, with its a opposite unit junctions. In units of second
length one the radii are R=1/(2 cos(π/a)) and
r=√(1−tan²(π/a)/4)−1/2, with the inner angles shifted by π/a.
Here 0<r<1/2=R cos(π/a), so the inner vertices are distinct
nonvertices. Exactly two outer vertices are at unit distance
from each inner vertex, at the two greatest angular separations;
the largest inner distance is 2r<1. There are a outer marks.
Taking any k≥2 inner points thus gives n=a+k, N=a+2k, j=k,
with equality in (2); k=a also gives equality in (3).

The optional Python 3 check

    python3 -B census.py | diff -u replay.txt -

enumerates all labeled crossing diameter graphs on 3 through
10 active vertices including stars and all seam choices coming
from labeling. It checks the candidate mark locations, including
a dummy inactive vertex in every gap, and the two possible
local jump types of a fully cross-marked diameter pair. It also
checks the small rectangular inversion count by exhaustive
search. This is a diagnostic, not a hypothesis of the proof.
