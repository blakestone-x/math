# Separated gaps in a diameter matching

Let n distinct planar sites have largest distinct distances
D>1 and 1. Let the entire diameter graph consist of f≥4
disjoint edges and any number of isolated sites. Write A for
its a=2f endpoints in cyclic order T_i, with U_i=T_(i+f)
their mates. Let d be the third-largest distinct distance
(which exists), p=D²−1, and K_r the intersection of the
closed disks of radius r about A.

Consider the cycle with vertices i modulo **f** representing
the opposite pairs {T_i,U_i}. Its jump i joins vertices
i and i+1. Its two legs are the unordered pairs
U_i T_(i+1), T_i U_(i+1). A full jump has both legs unit;
a deficient jump here has precisely one unit leg.

**Theorem.** Suppose every jump is full or deficient. Suppose
the e≥1 deficient jumps are separated: for any distinct two
with indices i,k in {0,…,f−1},

    min(|i−k|, f−|i−k|) ≥ 2.

If e=f/2, assume also that each site interior to K_1 has at
most two active (i.e. A) contacts of length d. In particular
this extra hypothesis holds under any of the criteria of
the [circumradius barrier](../diameter-matching-circumradius-barrier-1926/theorem.md),
including d²≥1−3p, and is vacuous with no such sites.

Let μ(ℓ) count unordered pairs at distance ℓ. Then

    μ(1)>n  implies  μ(d)≤n−1.

For e<f/2 the contact bound is automatic: the jump cycle has
two consecutive full jumps, so the circumradius barrier applies.
The theorem therefore proves two rare distances in those
families, since D itself has multiplicity f. No condition is
placed on the orientations of the missing legs, including
at the half-period wrap where T and U labels exchange roles.

## Which local charges can interact?

Use the [one-gap proof](../one-missing-cross-leg-1932/theorem.md), retaining its
notation for the closed support arcs C_T of K=K_1 and their
junctions J(P,T). Write j,s,t for sites at junctions, in open
arcs (singles), and in the interior of K, respectively.
An arc is populated if it contains a site, including either
endpoint. The active order and positive-arc descriptions
require no leg assumption. The strict comparison (1) and
outer-side calculation of the one-gap proof use only one
unit leg per jump. Thus diam(K)<1, interior sites have no
d-contact in K, active contacts of length d from a boundary
site are immediate flanks beyond its active unit contacts,
and

    n=a+j+s+t,    μ(1)=a−e+2j+s,    j≥t+e+1              (1)

under unit richness. The t sites contribute at most 2t
d-pairs in all.

Each vertex of the jump cycle has two opposite support arcs.
Call a vertex clean if both incident jumps are full, and
touched otherwise. A touched vertex is incident to exactly
one deficient jump. At it just one center is bad, meaning
that at least one of its active neighbors is not at unit
distance from its mate. Its opposite center is good. Both
centers at a clean vertex are good. We may label a deficient
jump locally as in the one-gap proof:

    P,T,Q consecutive,   P',U,V their mates,
    |TV|=1,   |UQ|<1,   |TP'|=|UP|=1.

The bad centers here are T and V, and the same local
conditions hold at V after reversal. In particular both
neighbors of U are on the unit circle of T. The other
neighbor of V, apart from U, is on the unit circle of Q.

For each vertex the following table records the charges
from the one-gap proof. At a clean vertex use either T,U
labeling. S counts the singles on the two arcs.

| Ordinary charges of T,U | Candidates at d |
|---|---|
| active next chords | P'Q and VP |
| active flanks | P,Q from C_T and P',V from C_U |
| adjacent junctions | J(P,T) with J(U,V), or J(T,Q) with J(P',U) |
| enlarged adjacency, at touched vertices only | a T-single with J(P',U) |

The ordinary budget is 2+S. Indeed active and adjacent
control in the one-gap proof are local. Mixed control uses
that at least one of UP,UQ is unit, true also with T,U
interchanged. The enlarged adjacency uses just the displayed
local relations: if present then J(P',U) is the only site on
C_U; distance to it increases strictly on C_T toward J(P,T),
so no other adjacent charge occurs. Thus the ordinary table
and both its equality consequences apply unchanged.
Candidates are counted once: an active next chord spans
the two-step offset from one mate, determining its middle
opposite pair; a junction flank is assigned at the support
next to that flank; an adjacent pair at offset f±1 uses
the common opposite pair of supports. An enlarged adjacency
belongs to its single's vertex. Opposite junctions at offset
f are not in the ordinary table.

Each deficient jump has two further charges:

* its missing leg UQ if at d;
* at most one special d-pair between a T-single or J(T,Q)
  and a V-single or J(U,V).

These are precisely the one-gap special charges. Recall
the strict product monotonicity: relative to T=(0,0),
V=(1,0), both arcs above their common axis, their points
have forms (cos α,sin α) and (1−cos β,sin β), where
0<α,β<π/3. Their squared separation

    3+2cos(α+β)−2cos α−2cos β

decreases strictly in either angle; this follows from
2α+β<π and α+2β<π. The two junctions named here minimize
their respective angles. Thus uniqueness includes endpoints
and any site at an angle above an occupied minimum cannot
make such a d-pair.

The one-gap recovery of a spare when **both** charges occur
uses only these two vertices, not the cleanliness of either
neighboring vertex. To specify the transfer: in the two-single
case their ordinary saturation forces both active flanks at
each single to tie; the resulting equal-radius parallelogram
contradicts the first-coordinate order. For one single,
at that vertex both arcs are populated and all ordinary
adjacencies fail by the product monotonicity and by presence
of the opposite endpoint. With both endpoints, putting
r=|U J(T,Q)|, w=|Q J(U,V)|, the four-point calculation gives
rw=1−d² and hence a nonpositive cosine at U or Q, again
excluding ordinary adjacency at the corresponding vertex.
In these last two cases ordinary saturation would require
a single on each of the two opposite arcs tying both its
flanks, impossible by the good/bad tie obstruction (it uses
UP=1 and UQ=d, or the reversed hypotheses). This saves one
ordinary unit at some endpoint of the deficient jump.
No two deficient jumps request the same vertex.

## The extra interaction across a full jump

Only good singles were excluded from d-pairs in K by the
one-gap cap argument. This remains valid: their two active
neighbors are unit from the mate. For a bad T-single only
the two opposite-arc endpoints J(P',U), J(U,V) can escape
the strict junction comparison, giving respectively the
enlarged and special charges. A single partner must lie
on an arc incident to one of those endpoints, because the
maximum of distance on a closed support arc can occur only
at an endpoint. The opposite arc C_U is good. Arc C_V
is special. But C_(P') may itself be bad from a *different*
jump. This is the extra overlap at cyclic distance two.
We exclude it by the following local fact.

**Full-jump lemma.** At a full jump, no two singles supported
by the endpoints of a unit cross leg of that jump can be
at distance d.

Relabel the full jump with sides TP and UV, T,U mates,
P,V mates, and consider singles X,Z on C_T,C_V.
By the full trapezoid coordinates put

    T=(−x/2,0), P=(x/2,0), U=(y/2,H), V=(−y/2,H),
    xy=p,     H=√(1−(x−y)²/4).

By swapping the ends and reflecting if needed take x≥y.
The two arcs lie on the same side of TV as P,U, with
angles 0<α,β<π/3 as in the product formula. For clarity,
the radial steps point into this side and TV cannot be
met on the two arcs, since T,V are not in K. All other
points of those arcs are strictly within one of V,T,
respectively, by nonadjacency of the two supports.

Set θ=asin((x−y)/2)∈[0,π/6). The unit directions TX,VZ
are respectively (sin(θ+α),cos(θ+α)) and
(sin(β−θ),−cos(β−θ)). The first coordinates of X,Z
increase strictly with their respective angles, and start
at zero at the full opposite junctions, by the perpendicular
bisectors. As |XP|,|UZ|≤d, subtracting squared distances
from |XT|²=|ZV|²=1 shows the two first coordinates are
at least ky/2 and kx/2, respectively, where k=(1−d²)/p.
Decrease both angles, if necessary, to attain these lower
limits on the arcs. This can only increase the separation.

The new heights are A and H−B, where locally

    A=√(1−(x+ky)²/4),   B=√(1−(y+kx)²/4).

Both cosines are positive. Furthermore A+B>H since
θ+α,β−θ are positive at these new points by the positive
first-coordinate bounds, and

    cos(θ+α)+cos(β−θ)>cos(θ+π/3)+cos(π/3−θ)=H.

Set C²=d²−k²(x−y)²/4. We claim H,C≥min(A,B) with C≥0.
For H this follows from x−y≤x+ky. If k≤1 then A≤B and

    4(C²−A²)=(1−k)x((1+k)x−2ky) ≥ 0.

If k≥1 then B≤A and

    4(C²−B²)=(k−1)y(2kx−(1+k)y) ≥ 0.

In particular C is real. Expansion gives

    H²+C²−A²−B²=(1+k²)xy/2>0.

Thus H+C>A+B: writing m=min(A,B), one has
(H+C−m)²+m²≥H²+C² since H,C≥m.
It follows that 0<A+B−H<C. The new squared separation,
k²(x−y)²/4+(A+B−H)², is strictly below d².
This proves the lemma. No adjacent jump was used.

## Paying opposite junctions without reusing a spare

The only remaining d-pairs are the opposite junctions at
full jumps. Assign each to either endpoint of its jump.
The following shows *any* choices work.

A clean vertex can receive up to two. The one-gap full
opposite calculation is unchanged: such a pair forces
d²>1−p/√3, so a good single contributes at most one active
d-pair. Both opposite arcs at a recipient are populated,
the opposite junctions forbid both active next chords, and
mixed junction charges are blocked. Thus ordinary charges
are at most S+1 with one receipt, or S with two receipts
as then all four endpoints are selected and neither adjacent
pair can occur. A clean vertex is never needed for a deficient
jump.

A touched vertex can receive only one, from its unique
incident full jump. Use the T,U labeling above. This receipt
means X₁=J(P,T) and Z₁=J(P',U) are selected with |X₁Z₁|=d.
As before both active candidates are forbidden and mixed
junctions contribute nothing. The good U-singles contribute
at most one each. In addition:

* Only one T-single at most can contribute two active pairs
  by strict flank monotonicity. Any such single forbids the
  ordinary adjacent charge. Indeed all T-arc sites except
  X₁ have distance strictly below d from Z₁ by the strict
  increase toward X₁ proved for enlarged adjacency (the
  monotonicity itself uses no charge hypothesis). That
  removes the enlarged charge and J(T,Q)–Z₁. For
  X₁–J(U,V), adjacent control would require the T-arc to
  contain only X₁ or the U-arc only J(U,V), contradicted
  by the single and Z₁. Thus ordinary charges are at most
  S+1, even when a T-single ties.
* If the vertex also has to pay a spare for its deficient
  jump then |UQ|=d. No T-single can tie: a tie forces
  d²<1−p by the one-gap tie obstruction, whereas the receipt
  forces d²>1−p/√3. Moreover X₁–J(U,V) is strictly shorter
  than X₁Z₁. Indeed ∠PUX₁=acos(|UX₁|/2)>π/3, while
  ∠PUQ≤acos(1/(2d))<π/3 since |UP|=1, |UQ|=d and |PQ|≤d.
  So UX₁ lies beyond UQ toward Q, and U J(U,V) lies strictly
  between UT and UQ, whereas UZ₁ is on the P side of UT.
  Angular comparison on the unit circle at U proves strict
  shortness. All ordinary adjacent charges are therefore
  absent. The ordinary total is at most S, leaving **two**
  units, one for each incident jump.

This covers the possible double use of endpoints: full/full,
full/deficient and no deficient/deficient by separation.
In particular if a full jump is between deficient jumps its
opposite charge uses only one of its two touched vertices,
even if both have deficient-jump requests. All arguments
use only local cyclic order, so they apply also to jumps
f−1 and 0 by lifting indices modulo 2f before any relabeling.

Sum the ordinary budgets 2+S over f vertices. Full opposite
receipts are paid within these budgets. The extra charges
of each deficient jump cost at most one beyond the budgets,
since if both occur the second has a distinct spare as just
shown. Adding the interior contacts and applying (1),

    μ(d) ≤ a+s+e+2t ≤ n−1.

The conclusion does not treat two adjacent deficient jumps,
jumps with both legs missing, or the exactly alternating
case without the stated interior condition.
