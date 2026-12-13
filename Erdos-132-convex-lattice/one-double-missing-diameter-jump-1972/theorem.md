# One doubly missing jump, with no unit cut

Let n distinct planar sites have largest distinct lengths
D>1 and 1, and suppose their entire diameter graph consists
of f≥4 disjoint edges and isolated sites. Let A be the
a=2f endpoints in cyclic order, paired with their opposites.
A jump on the cycle of f diameter pairs joins successive
pairs T,U and Q,V, with T,Q consecutive in active order,
U,V their respective mates. Its two unordered legs are
UQ,TV, using pair names for lengths.

**Theorem.** Suppose exactly one jump has both legs below
one, every other jump has both legs unit, and **no unit pair
has both ends outside A**. If the unit length occurs on
more than n unordered pairs, then the third-largest distinct
length d occurs on at most n pairs.

Hence there are two rare lengths, since the diameter has
multiplicity f. There is no restriction on the number of
sites supported by neither of the top two lengths. This is
not a statement about unit cuts, additional deficient jumps,
or general diameter graphs.

## 1. Notation and inputs

Use T,Q,U,V for the exceptional jump, writing the active
order locally as

    … P T Q … P' U V …       (P,P' mates).

Use K for the intersection of unit disks at A. On its
boundary the positive closed arc supported by a center B
is C_B; consecutive arcs meet at J(B,B'). Set

    X₁=J(P,T),   X₀=J(T,Q),   Z₁=J(P',U),   Z₀=J(U,V).

A junction is selected if it is a site. A single is a
site in an open arc. An arc is populated if it contains a
site, endpoints included. The sites outside A are either
on this boundary or in the interior of K; call the latter
set I. Put j,s,t for the number of junction sites, singles
and members of I. By hypothesis **every** site in I is
within d of the entire set, and every two distinct sites
outside A are at distance at most d.

The [circumradius barrier](../diameter-matching-circumradius-barrier-1926/theorem.md)
gives existence of d and

    D<1.084,     d≥D/√2,     δ=1−d²≤3p,    p=D²−1,

the last inequality since there are two consecutive full
jumps. It also gives at most two active d-neighbors per
site of I. Active distances strictly decrease in either
direction away from a mate. Hence there are exactly a−2
active unit pairs, and unit richness gives

    n=a+j+s+t,     μ(1)=a−2+2j+s,     j≥t+3.                   (1)

Here μ counts unordered pairs. To prove the theorem we show

    μ(d) ≤ a+s+2t+3.                                          (2)

We use [junction locality](../matching-junction-locality-1963/theorem.md)
for all boundary and mixed d-pairs. Its active-flank and
boundary conclusions apply without unit legs. In particular
a single at B can have a d-junction only on C_(mate of B).
If its mate has unit legs to both neighbors of B, the
single has **no** boundary d-neighbor: the opposite arc lies
strictly between those two unit directions, so distances
on it are below the farther neighbor distance, at most d.
All other junctions are strictly closer than d by locality,
and arc maxima occur only at endpoints. This is the local
good-single argument in the [one-gap proof](../one-missing-cross-leg-1932/theorem.md).
We do not use diam(K)<1.

## 2. The boundary account

A vertex of the jump cycle consists of two mates B,B'
and governs their two arcs. Give it an ordinary budget
of 2+S where S counts singles on those arcs. Start with
these ordinary d-pairs, in local labels P,T,Q and P',U,V
at any vertex T,U:

* active next chords P'Q,VP (offset f−2), and active
  flanks to P,Q from C_T and P',V from C_U;
* adjacent junctions X₁Z₀ or X₀Z₁ (offset f±1).

Mixed junction flanks use the support next to the tested
flank. The two active next chords use the middle opposite
pair of their two-step offset. This counts each once,
including f=4. At the two exceptional vertices alone add
the ordinary adjacencies specified below.

At the vertices off the exceptional jump both incident
jumps are full. Apply the one-gap ordinary table and the
[full receipt rule](../separated-missing-cross-legs-1939/theorem.md).
For clarity: active control and mixed control there bound
the ordinary count by two when one arc is empty. When
both are populated there are no mixed junction charges;
at most one active next chord, none with singles; at most
one adjacent junction pair, none with singles on both
arcs; and at most two active flanks per arc with singles.
These bounds give 2+S. A full jump's opposite junction
pair at d can be assigned to either such incident vertex.
A receipt excludes the active next chords and forces
δ<p/√3 by its trapezoid, so each single has at most one
active flank. Two receipts also exclude both adjacent
junction pairs. Thus even with up to two assigned receipts
the ordinary budget suffices. Every full jump has such a
vertex. These comparisons use only the local unit legs
and actual pairs outside A being at most d, not a bound
on the whole continuous K.

At the exceptional vertex T,U label so UP=TP'=1,
UQ,TV≤d. The second exceptional vertex is treated by
interchanging the ends of the jump and reversing order.
Add to the ordinary adjacency column:

* a T-single with Z₁, or a U-single with X₁;
* a T-single with a U-single.

Put in a separate **special** account the pairs at d in

    (T-single or X₀) with (V-single or Z₀),
    (Q-single or X₀) with (U-single or Z₀).

Take the union, not counting X₀Z₀ twice. This is exhaustive
for boundary interactions beyond the ordinary columns and
full receipts: only singles on the four exceptional arcs
can have boundary d-neighbors. Junction locality limits their
partners to the two opposite junctions or to singles on
the opposite or either neighboring arc, and the other
neighbor across a full jump has no such single partner
since its center is good. Of the active pairs, only the
two missing legs themselves remain for separate counting;
write b∈{0,1,2} for how many have length d.

### Local geometry when both legs are missing

We recall the arc product comparison of the
[arbitrary-runs proof](../arbitrary-single-leg-gap-runs-1955/theorem.md).
For either baseline of a jump, of length h≤1, put its
endpoints at (0,0),(h,0) with their mates above it.
The two arcs supported there lie on that side, with points

    (cos α,sin α),   (h−cos β,sin β),   0<α,β<acos(h/2).

Indeed the radial steps toward the mates belong to the
arcs. The unit step on the forward baseline is outside
the disk of the other end's mate (already that end is
outside, and the starting point is inside); the backward
step is outside the other end's disk. The two supports
are not neighbors, giving the strict upper angle bounds.
The smallest angles are at the two junctions at this
jump by the neighboring cuts. Squared separation is

    h²+2+2cos(α+β)−2h(cos α+cos β),

strictly decreasing separately in both angles: if
H=acos(h/2), then sin(α+β)>h sin α by concavity between
β=0,H and sin(α+H)−h sin α=sin(H−α)>0, and likewise
for β. This works for **each** nonunit baseline at our
jump without a condition on the other. Since actual pairs
outside A are at most d, any d-pair on these two arcs
must use both smallest selected angles.

Each special list therefore costs at most one. With
neither junction selected the two readings cannot both
occur: the four singles would lie in cyclic order
T,Q,U,V by their supports on K, giving two noncrossing
disjoint diameters of that four-point set, impossible by
the strict diagonal-sum inequality. With both junctions
selected the only candidate is X₀Z₀. Thus a cost of two
requires exactly one selected junction at this jump,
say X₀, and a U-single and a V-single both at d from it.

At T measure tilt from TU toward the Q side as positive;
at U use UT and that same half-plane. Then X₁,Z₀ have
positive tilt, X₀,Z₁ negative. The T-arc lies strictly
between TV and TP', the U-arc between UP and UQ, by the
two neighboring disk cuts and radial extension, exactly
as in the baseline proof. In particular distances to P,Q
on the T-arc are respectively strictly increasing and
strictly decreasing with tilt (their directions extend
beyond the arc by active order); use the reflected rule
at U.

At most one ordinary adjacency occurs. For two junctions
use adjacent control of the one-gap proof: one of the
arcs must be populated only at the indicated endpoint.
If a T-single X has XZ₁=d, then XP≤d and UP=1 imply
that the direction UX lies at or beyond the bisector of
UZ₁ and UP toward P. Hence Z₁ is the sole U-arc site,
since any other site there would be farther. Also X₀Z₁
cannot be at d: it is strictly shorter than XZ₁ by the
product comparison on the full baseline TP', whose two
minimal angles are at X₁,Z₁. The case of a U-single with
X₁ is reflected.

If singles X on C_T, W on C_U have XW=d, these preceding
adjacencies are excluded. Write α,β for the signed tilts
of TX,UW, and γ,τ for those of UX,TW. Write p₀,v₀ for
the tilts of UP,TP', respectively. Then p₀<β, v₀>α.
Since XP,WP'≤d=XW, comparison on the two circles gives

    γ≤(p₀+β)/2<β,      τ≥(v₀+α)/2>α.

All directions being compared are acute to the respective
radial axes. Thus W has largest selected U-tilt, X smallest
selected T-tilt, since otherwise another selected pair is
longer. This gives uniqueness and excludes Z₀ and X₀.

### A spare at each exceptional vertex

At T,U both active next chords are strictly below d,
since P'Q<UQ and VP<TV. If both arcs are populated,
no junction charges an active flank and every single
charges at most one. These are the mixed control and
bad-single comparison of the
[shared-vertex proof](../two-adjacent-single-leg-gaps-1946/theorem.md):
for C_T the hypotheses are UP=1, UQ≤d, PQ≤d and for
C_U they are TP'=1, TV≤d, P'V≤d. In these arguments
angular containment between the bounding rays, not unit
length of the missing ray, suffices; the contradiction
is a pair of actual sites outside A farther than d.
Consequently ordinary cost is at most S+1.

With one arc empty and at least one single, the two
possible flanks already suffice for the same bound.
If only junctions are present we exclude X₁Q=d, and
symmetrically Z₁V=d. Indeed suppose X₁Q=d with X₁
selected, and set y=UP', w=UX₁. The full trapezoid on
P,T,P',U gives w≤y/√3 as in
[the alternating proof](../alternating-missing-cross-legs-1942/theorem.md).
Explicitly, x=PT satisfies xy=p and

    w²=y²/4 + (√(1−(x−y)²/4)−√(1−x²/4))²≤y²/3

by rationalization, using x,y<1. Put γ=∠PUX₁=acos(w/2)
and η=∠PUQ≤π/2 by UP=1, PQ≤d. The rays UX₁ and UQ
are on the same side of UT, so ∠X₁UQ=|γ−η|≥π/3
since X₁Q=d≥max(w,UQ). Therefore γ>η as γ>π/3.
Now ∠X₁UQ≥acos(w/(2d)) by UQ≤d and the cosine law.
It follows that

    ∠PUT < η ≤ asin(w/(2d))−asin(w/2)
             ≤ w δ/(√3 d(1+d)) ≤ p/(1+d) < .59p,

using the derivative bound on [0,1/2], y≤d and δ≤3p.
But

    2 sin(∠PUT/2) = √(x²−(D−1)²)/√D > .80p

since x≥p and D<1.084. This contradiction leaves at most
one ordinary charge. Thus every exceptional vertex saves
one of its 2+S units, before further charges.

## 3. Extra contacts from unsupported sites

For Y in I, its closed d-disk contains the entire set.
Thus each d-neighbor is a strict hull vertex. A boundary
d-neighbor on K must be on one of C_T,C_Q,C_U,C_V, and
for each such arc there is **at most one candidate across
all Y**. Indeed the strict junction comparison in the
one-gap proof gives distance <d to Y at every junction
away from the exceptional jump, selected or not. This
uses only the corresponding retained unit leg and
distances ≤d from Y to both mates. On an exceptional
arc the remote endpoint is therefore strictly within
the d-disk; so is the radial step toward its mate by
strict convexity along a diameter. The circle's intersection
with that disk is a short closed arc, so the only possible
contact is on the exceptional-jump side of the radial step,
and is the selected arc position nearest that end. In
particular a C_T candidate is strictly negatively tilted,
a C_U candidate strictly positively tilted. On all other
arcs both endpoints are strictly within the disk, hence
so is the entire short arc.

The d-neighbors of Y lie on an arc of angular span ≤π/2
as D≤√2d. For three or more neighbors call the two
extreme ones L,R and mark each intermediate neighbor B.
Every marked B is used only once. To see this, put Y
at zero. Whenever W≠Y satisfies WB≥max(WL,WR),
the dot products give

    W·B≤min(W·L,W·R).

Thus −W lies between the two internal bisectors for L,B
and B,R, implying W·L,W·R<0, or WL,WR>d, even if the
span is π/2. This excludes WB=d at any other W in I.

### Paying marks in A or on the boundary

We associate each such mark to one of the four exceptional
arcs. For C_T the condition used for the association is

    YU=YB_T=d    for a site B_T on C_T.                         (3)

Use the corresponding renaming for the other arcs.

* If a mark is active, say U with mate T, then applying
  the dot comparison to T forces TL=TR=1. The two extremes
  cannot both be active, by the two-active-contact bound.
  Hence one is supported by T, forcing T to be one of the
  four exceptional centers and giving (3). Associate the
  mark U to C_T. Also C_U is empty: if a site W on C_U
  existed, the comparison would give WL,WR>d, impossible
  since W and at least one extreme are outside A and a
  unit cut is forbidden.
* If a mark is a boundary site B_T supported by T, one
  extreme must be U. Otherwise TL,TR≤1 and the comparison
  forces both to be one. The unit circle about T and the
  d-circle about Y would share three distinct points.
  Thus (3) holds. Associate this mark to C_T; for a junction
  either support may be used, but count its mark only once.

No arc pays two marks. The site B_T of (3) is unique as
shown above. The two d-circles at B_T and U can have at
most one common point in I: two would be separated by

    √(4d²−UB_T²) > 1

since UB_T≤1 and d>1/√2. At the same Y the active
mark U requires B_T extreme whereas the mark B_T
requires U extreme. They cannot both occur.

### What two marks at a vertex entail

If both C_T,C_U pay marks then neither mark can be active
by the empty-arc rule. Thus both are boundary marks,
say B_T and B_U, on their respective arcs. No mixed
junction charge occurs at the vertex and each single
has at most one flank charge.

If one marked site is an endpoint, say B_T=X₀, the
ordinary cost is at most S. Indeed X₁Z₀ cannot occur
since the C_T × C_V product would give X₀Z₀>d.
And X₀Z₁ cannot occur since the C_Q × C_U product
would give X₀B_U>d (B_U is toward Z₀ from Z₁).
The two single-junction adjacencies require the opposite
arc populated only at its remote endpoint, and opposite
singles at d would exclude X₀. These arguments also
work whenever X₀ is selected and the opposite arc
contains a single, whether marked or not: use that
single instead of B_U.

Suppose now both marked sites are singles. We show that
B_T cannot charge P. Recall that B_T is a strict hull
site and lies on the negative-tilt portion of C_T.
This portion, from the radial step toward X₀, can be
outside conv A only across UV. To see this, the arc
starts strictly inside conv A and can leave only through
a side whose opposite gap is incident to T: on any
active side the open segment lies strictly inside
every unit disk other than those centered at its two
mates. The positive-tilt and negative-tilt portions
are separated by the line TU; of the two candidate
sides P'U and UV, only UV is in the negative half-plane.
The segment UV crosses the unit circle at T only once
as U is outside and V strictly inside; the arc must leave
since B_T is strictly exposed. Thus B_T lies across UV. At U the ray UB_T is beyond
UV toward the P side: the angles with UT are acute
and the exterior side has the opposite orientation
from T. In turn UV is beyond UP by active order.
Since UB_U tilts strictly toward Q and UP=UB_U=1,
angular comparison yields

    B_T P < B_T B_U ≤ d.

If UQ=d, also B_T Q≠d. Otherwise Q and Y in (3) would
be two distinct common points of the d-circles at U,B_T,
separated by more than one, contradicting QY≤d.
The reflected statements hold for B_U.

Thus when b≥1 at least one of the two marked singles
contributes no active charge. The ordinary cost is
then at most S including one possible adjacency.
For b=0 use the original S+1 bound. Combining these
results at the two exceptional vertices, after adding
all associated marks to the ordinary costs, gives

* at most the ordinary budgets if b≥1;
* at most one extra per vertex if b=0.

There is a useful refinement for **two special pairs**.
In the notation of Section 2, X₀ is selected with singles
on both C_U and C_V. The ordinary cost at either vertex
is then at most S by the endpoint argument above.
Furthermore at most three marks in all can be associated
to the four exceptional arcs. Indeed neither U nor V can
be an active mark since their arcs are populated, and the
only possible marked site on C_T or C_Q is the common
X₀ by the nearest-position rule. Thus in this case there
is at least one unused ordinary unit after the marks,
regardless of b.

## 4. The reciprocal case

Summing the d-degrees at sites in I gives a bound of 2t
plus the total number of marks. To count the corresponding
pairs we subtract the number of d-edges within I. Each
such edge therefore costs no extra unless both its ends
are marked in the count at the other end. Call this last
case reciprocal.

For any XY=d with X,Y in I, all sites are in the common
radius-d lens at X,Y. Any two other sites on the same
closed side of XY have distance strictly below d: in
coordinates X,Y=(±d/2,0), all other first coordinates
are strictly between ±d/2. For two points on the upper
side, take the higher point (u,v); their squared separation
is strictly less than (|u|+d/2)²+v²≤d². Reflect for
the other side. Consequently every disjoint edge of
length ≥d crosses XY in relative interiors.

In particular X,Y are strict hull vertices by each other's
enclosing disks. The diameters all cross XY, so X,Y lie
in opposite active gaps: each hull chain between X and Y
contains exactly one endpoint of each diameter. The two
cross legs of this gap pair are noncrossing with XY and
therefore strictly shorter than d. Thus this is the unique
exceptional jump, b=0, with order

    T, X, Q, …, U, Y, V, … .

Also there are **no special pairs**. Indeed T,V lie on
the same side of XY and U,Q on the other; sites with
unit support at T or V lie strictly across XY from both,
and similarly for U,Q. Apply the half-lens inequality
within each side. Neither exceptional junction X₀ nor
Z₀ can be selected, since its two supports would be on
opposite sides.

Suppose XY is reciprocal. The two incidence diagrams,
with extremes labeled in forward hull order, are

    X sees    U ≤ L < Y < R ≤ V    on the closed UV gap,
    Y sees    T ≤ L' < X < R' ≤ Q  on the closed TQ gap.

Here ≤ permits coincidence with a named active endpoint.
Indeed all d-neighbors of X are strict hull vertices.
An edge from X to one of them must cross every disjoint
diameter: if not, their crossing diagonals would have
sum >d+D but at most d+1, since X is in I and the
endpoint of the d-edge has no diameter to either end
of that disjoint diameter. The edges TU,QV therefore
confine the targets to the closed UV gap (a target at T
or Q also fails one crossing). Hull order and angular
order from X agree there. The other diagram is identical
with the roles reversed. Since Y is a mark at X, Y has
no other neighbor in I at d, by the uniqueness comparison
of Section 3, and similarly for X. In particular L,R,L',R'
are not in I. If R is not V, it is an inactive hull site
strictly between Y and V. It must be unit-supported and
can only be supported by T or Q. Indeed a unit edge to
an active vertex must cross every disjoint diameter by
the same diagonal-sum argument (upper sum 1+1);
equivalently use the inactive-gap rule of the
[second-distance ledger](../second-distance-occupancy-defect-1867/theorem.md).
Since the unit edge crosses XY, the support is Q.
Likewise L is U or supported by T.

Now any additional d-edge X'Y' in I must be disjoint
from XY, with X' in TQ and Y' in UV by the preceding
gap rule. If X' is later than X, then Y' is later than
Y because the edges cross. Moreover Y' precedes R:
this is immediate for R=V; otherwise QR is unit and
crosses X'Y'. The order is then

    X < X' < Y' < R,

and XR cannot cross X'Y', a contradiction. If X' is
earlier than X, then Y' precedes Y but follows L since
L=U or TL is unit. The order starting in the TQ gap is

    X' < X < L < Y',

so XL cannot cross X'Y'. In both comparisons the tested
extreme cannot be X' or Y' since it is not in I. This
proves that any reciprocal edge is the only d-edge in I,
and its one extra unit never coincides with a special
pair.

## 5. Summation

Start with a+s from the ordinary budgets (including full
receipts) and 2t for the unsupported sites. Charge each
mark in A or on the boundary as in Section 3, and count
the two possible missing legs, the special pairs and the
reciprocal surcharge. The worst excesses above a+s+2t are:

| Case | Ordinary excess after marks | Missing legs | Special or reciprocal | Total at most |
|---|---:|---:|---:|---:|
| Two special pairs | −1 | ≤2 | 2 | 3 |
| At most one special, b≥1 | ≤0 | ≤2 | ≤1 | 3 |
| At most one special, b=0 | ≤2 | 0 | ≤1 | 3 |

Thus (2) holds in all cases, proving the theorem.
