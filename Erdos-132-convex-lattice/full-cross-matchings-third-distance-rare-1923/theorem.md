# The third distance is rare after a rich second distance in every full-cross matching

Let n distinct planar sites have the two largest distinct
distances D>1 and 1. Suppose the entire diameter graph consists
of f≥3 disjoint edges and any number of isolated sites. Write
T_i (indices modulo a=2f) for the diameter endpoints in cyclic
order and U_i=T_(i+f) for their mates. Assume that the two
cross legs are unit at each consecutive pair:

    |T_i U_(i+1)|=|T_(i+1) U_i|=1       for every i.

**Theorem.** If the second-largest distance occurs on more than
n unordered pairs, the third-largest distinct distance exists
and occurs on at most n unordered pairs.

Thus the set has two rare distances, since the diameter occurs
only f times. The assertion allows arbitrary side ratios,
diameter gaps, and placements and counts of the other sites
subject to the hypotheses. It is not an assertion about
matchings with missing cross legs or general diameter graphs.

The proof has two steps. A four-position comparison pays for
every candidate among the active sites and selected junctions,
only once per active side. Then the circles cutting out the
unit-disk intersection retain their arcs at the third length:
a first collapse would require an impossible circumradius of
three consecutive active vertices.

## One pair per index

We use the [ratio-free structure theorem](../ratio-free-full-cross-structure-1919/theorem.md),
including its local strict comparisons. Put p=D²−1. The set
A of active sites T_i is strictly convex, each active side
has subunit length x_i=|T_i T_(i+1)|, x_i x_(i+f)=p, and
the third distance d exists. Denote by K_R the intersection
of closed radius-R disks centered at A. The unit intersection
has one positive arc per center, with consecutive junctions
J_i at T_i,T_(i+1). A junction is selected if it is a site.

Suppose both 1 and d occur on more than n pairs. Then, by
the ratio-free theorem, all remaining sites are j selected
junctions and t sites interior to K_1. Moreover

    n=a+j+t,    t<j≤a/2,    p<d²<1−p,

and no opposite junctions are both selected. Every site
interior to K_1 belongs to K_d; none makes a d-pair with
another site in K_1.

For each i consider the cross distances in the following
array, omitting a row or column if its junction is unselected:

                    T_(i+2)     J_(i+f+1)
       U_i
       J_i

All four distances are strictly below one. They strictly
increase on moving down or right. Indeed, at the junction
supported by P=T_i and T=T_(i+1), the comparison after (3)
of the ratio-free proof gives

    |U_i T_(i+2)| < |J_i T_(i+2)|,

and its adjacent-junction comparison gives

    |J_i T_(i+2)| < |J_i J_(i+f+1)|.

For the other two comparisons reverse the cyclic order and
start with P=U_(i+2), T=U_(i+1), Q=U_i. In particular a
selected top-right entry and a selected bottom-left entry
can never both be d: the bottom-right entry would be
strictly larger but still subunit. At most one d-pair is
therefore counted per array.

The arrays cover all possible d-pairs not meeting the t
interior sites. Indeed the active pairs must be U_i T_(i+2)
by active order. The two possible active flanks of J_l are
T_(l+2) in array l and T_(l−1) in array l−f−1.
The junction pairs have index difference f+1 or f−1,
the same up to reversal. These are exactly the bottom-right
possibilities. Thus at most a such pairs occur.

## Consecutive circumradii

We claim that every triple of consecutive vertices of A has
circumradius strictly below d.

First let f≥4. The two closest unoriented diameter directions
are at angle at most π/4. Orient them for that angle, sum
the diameter vectors, and regroup into two vectors of lengths
at most one. This gives

    D≤sec(π/8)<1.084,    p≤3−2√2<.172.

Choose i with x_(i+1)≤x_i, possible cyclically. As in the
first array, |U_i T_(i+2)|≤d. Subtracting squared distances
using the two cross legs and the diameter T_(i+1) U_(i+1)
gives

    1−d² ≤ 1−|U_i T_(i+2)|²
         = p+2(T_(i+2)−T_(i+1))·(U_i−U_(i+1))
         ≤ p+2 x_(i+1) p/x_i ≤ 3p.                         (1)

Now fix any consecutive triple P,T,Q with U the mate of T.
Take U as origin. P,Q are unit vectors separated by an angle
2β≤π/3 because PQ≤1. The ray UT lies between them. Write
λ≤β for its angle to the internal bisector. The circumcenter
of P,T,Q is on that bisector, at distance

    s = p/[2(D cos λ−cos β)]

from U, by equating its squared distances to P,T. The
denominator is positive since λ≤β. Its circumradius R obeys

    1−R² = 2s cos β−s² ≥ s(√3−s).

Here

    p/.436 < p/[2(D−√3/2)] ≤ s ≤ (D+1)/√3 < 1.204.

Concavity bounds s(√3−s) below by the lesser endpoint value
on [p/.436,1.204]. Both exceed 3p:

    (1.732−.172/.436)/.436 > 3,
    1.204(1.732−1.204) > 3·.172.

Thus R²<1−3p≤d² by (1).

If f=3, the even and the odd vertices of A each form a
unit-side equilateral triangle by the cross legs. The directed
diameter differences from one parity to the other, listed
from the even indices 0,2,4, are C+w, C+ωw, C+ω²w, where C
is the difference of triangle centers and ω is rotation
by one third of a turn in the chosen orientation. Indeed the
corresponding vertices advance one step on each equilateral
triangle in the same orientation. We have w≠0 since distinct
diameters cross. Equal norms then imply C=0 by uniqueness
of the circumcenter. Thus A lies on a circle of radius 1/√3.
All successive angular gaps are less than π since even the
vertices of one parity alone have spacing 2π/3.
At least one exceeds π/3 unless A is regular. In that
regular case the
[regular even theorem](../regular-even-unit-polygon-third-rare-1892/theorem.md)
directly excludes simultaneous richness because the longest
subdiameter active chord is one. So d is at least the largest
active side, strictly above 1/√3. This proves the claim in
the six-vertex case as well.

## No support arc can vanish

Decrease the common disk radius from 1 to d. For each radius
say that a center survives if its circle has a point strictly
inside all the other disks. Such survival is open in the
radius, by continuous radial displacement of that point.
It is equivalent to the presence of a positive arc, since
distinct circles meet only finitely often. All centers survive
at 1.

At any radius where all survive, the arcs are connected
and occur in center order as for K_1. Indeed each other
disk cuts out a short arc on the circle, and a negative
outward normal to a defining circle at a feasible point
strictly exposes the corresponding center. Adjacent arcs meet
at the successive junctions of the convex intersection. The
intersection has interior by moving a strict witness slightly
inward. There cannot be an additional contact at a junction:
the normals of all touching circles lie in an open semicircle
by the interior, and an intermediate normal between the
two extreme ones would leave its circle no feasible arc in
a neighborhood of the point, hence none by connectedness.

If some radius in [d,1] fails simultaneous survival, let R₀
be the largest such radius, which exists by closedness and
is below one. Take radii decreasing to R₀ from above. By
compactness pass to a subsequence on which all consecutive
junctions converge. At each center the two adjacent limits
are feasible on its radius-R₀ circle. They are distinct:
otherwise the center and its two active neighbors would
have circumradius R₀≥d. Hence the circle still contains a
positive feasible arc, since every other disk cuts out an
arc of width less than π containing both points and thus
the shorter interval between them. This holds for every
center, contradicting failure at R₀. The reasoning includes
simultaneous attempted collapses.

Consequently every site of K_d is on at most two defining
circles. The t interior sites of K_1 therefore make at most
2t pairs at d in total, all to A. Including the arrays gives

    μ(d) ≤ a+2t < a+j+t = n,

a contradiction. This proves the theorem.

## Checks

The argument is analytic. Run `python3 -B verify.py` and
compare against `replay.txt` for rational endpoint checks
and a finite diagnostic of the cyclic array indexing and
charge. The diagnostic is not a geometric enumeration.
