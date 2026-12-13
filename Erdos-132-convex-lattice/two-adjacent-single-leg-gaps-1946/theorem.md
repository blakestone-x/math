# Two adjacent single-leg gaps in a diameter matching

Let the two largest distinct distances of n planar sites
be D>1 and 1. Suppose the entire diameter graph consists
of f≥4 disjoint edges and any number of isolated vertices.
Let A be the a=2f active endpoints T_i in cyclic order,
with U_i=T_(i+f) their mates. Jump i modulo f has the
unordered cross legs U_i T_(i+1), T_i U_(i+1). It is
full if both are unit, deficient if exactly one is unit.

**Theorem.** Suppose two adjacent jumps on this f-cycle
are deficient and all others are full. If μ(1)>n, the
third-largest distinct distance d exists and μ(d)≤n,
where μ counts unordered pairs. Both orientations of
each gap are allowed.

The result, together with the
[full-cross case](../full-cross-matchings-third-distance-rare-1923/theorem.md),
[one-gap case](../one-missing-cross-leg-1932/theorem.md),
[separated case](../separated-missing-cross-legs-1939/theorem.md)
and [alternating case](../alternating-missing-cross-legs-1942/theorem.md),
proves two rare distances for the stated matching when
at most two jumps are deficient and all others are full:
the diameter already has multiplicity f. A jump missing
both legs is not included.

## Geometry and local comparisons

Write K for the intersection of unit disks centered
at A. We use [the one-gap comparison and arc table](../one-missing-cross-leg-1932/theorem.md),
specifying below the changes when two gaps share a vertex.
A vertex of the f-cycle represents a pair of opposite arcs
C_T,C_U, the closed arcs of K supported at the mates T,U.
A site at a junction J(T,Q) of consecutive circles belongs
to both arcs; a single lies on an open arc. An arc is
populated if it contains any site. Call a center bad if
its mate misses a unit leg to at least one of that center's
two active neighbors; call it good otherwise.

Let L,M,R be the three cycle vertices on the two deficient
jumps LM,MR. All other vertices are clean (both centers
good), and at L,R one center is bad and the other good.
At M write P,T,Q consecutive, P',U,V their mates, with
T bad at the right jump, so UQ<1 and TV=1 (using pair
names for lengths). For the left jump there are two cases:

* **Doubled**: UP<1, TP'=1. Then T is twice bad, U good.
* **Split**: TP'<1, UP=1. Then T,U are both once bad.

These are exhaustive after exchanging T,U and the primed
and unprimed sides as needed. All local labels refer to
the lift modulo 2f; the gap positions are cyclic modulo f.
For brevity put

    X₁=J(P,T), X₀=J(T,Q), Z₁=J(P',U), Z₀=J(U,V).

The active and arc order, strict comparison (1) at every
junction in the one-gap proof, and outer-side argument
there apply because **at least one unit leg per jump**
suffices. Thus diam(K)<1, all inactive sites are in K,
and d-contacts from a single or junction into A are limited
to the immediate flanks of its active support list. At
an interior site of K there are no d-contacts into K,
and at most two into A by the
[circumradius barrier](../diameter-matching-circumradius-barrier-1926/theorem.md):
even when f=4 the remaining f−2 full jumps are consecutive.
It also gives d≥D/√2 and existence of d. Counting the
j junction sites, s singles and t interior sites gives

    n=a+j+s+t,     μ(1)=a−2+2j+s,     j−t≥3                 (1)

under unit richness, since active order permits only the
a−2 unit cross legs among active unit pairs.

Here and below the local labels P,T,Q and mates can also
be used at any vertex with an arbitrary choice of direction
and either of the two opposite centers as T. Measure angles
from TU at T and UT at U, positive toward the half-plane
containing Q. Then X₁,Z₀ have positive tilt, X₀,Z₁ negative,
by the signs of the neighboring cuts as in the one-gap proof.
All rays to K and to the active neighbors are acute to the
respective radial axes. The T-arc lies strictly between the
rays TV and TP', and the U-arc strictly between UP and UQ:
the active points V,P',P,Q are outside their respective
mates' disks, so their unit radial extensions remain outside
by convexity. This reasoning works even for a nonunit ray.

We need two local refinements, stated also for use at other
vertices. Assume |PQ|≤d, as holds by active order for f≥4.

**Mixed control without a unit assumption on UP,UQ.** If
X₁ is selected and X₁Q=d then C_U is unpopulated. Indeed
put w=UX₁≤d, q=UQ, γ=∠TUX₁, η=∠TUQ. The rays UX₁ and UQ
are on the same side of UT. We claim γ>η. For q=1 and
b=UP the one-gap proof gives

    cos ∠PUX₁=(b²+w²−1)/(2bw)<b/2≤cos ∠PUQ

by w<1 and PQ≤1. Otherwise q≤d. If γ≤η then η−γ≥π/3
since d≥max(w,q) in the triangle X₁UQ. Thus

    TQ²−X₁Q²
      = D²−w²−2q[D cos η−w cos(η−γ)]
      > (D−w)(D+w−q)>0,

as cos η≤1/2, γ>0 and D>q, even for q=d or w=d.
This contradicts TQ≤d. Since the U-arc ends strictly
before UQ on the positive side, all its points are farther
from X₁ than the unit step on UQ. That step is at least d
from X₁ by convexity along the ray (UX₁≤d and X₁Q=d).
All such distances in K are below one. This proves the
claim, with all reversals.

**A bad single cannot tie both flanks with its opposite
arc populated.** On C_T, distance to Q decreases strictly
with tilt, and distance to P increases strictly, as the
rays to the active neighbors extend beyond the arc.
If UQ≤d the radial unit step toward U is strictly within
d of Q, by TQ,UQ≤d and strict convexity. A T-single X
with XQ=d must therefore be tilted toward P. When also
UP≤d, a tie XP=d would conversely require tilt toward Q,
so a twice-bad single cannot tie even if C_U is empty.
When UP=1 and XP=XQ=d, set w=UX<1, q=UQ≤d. Then

    cos ∠XUQ=(w²+q²−d²)/(2wq)
              <(1+q²−d²)/(2q)≤cos ∠PUQ

by PQ≤d and strict increase in w (also for q=d).
Hence UX extends beyond UP toward P. Every U-arc point
is strictly farther than XP=d from X, again impossible
for a site in K. This proves the assertion.

## Inventory at the shared vertex

The ordinary charges per vertex in the one-gap proof are:

* active next chords P'Q, VP;
* to active flanks P,Q from C_T and P',V from C_U;
* adjacent junction pairs X₁Z₀ and X₀Z₁.

These cover active pairs except the two missing legs,
all active pairs with boundary sites, and the junction
offsets f±1, respectively. This follows by the same
indexing as in that proof: each next chord uses the
middle opposite pair of its two-step offset, and each
junction flank uses the support next to that flank.
Only offset f remains for other junction pairs.

At each deficient jump written with UQ missing, put in
its own **special** group all d-pairs between a T-single
or X₀ and a V-single or Z₀, including X₀Z₀ itself. As in
the one-gap proof the group has size at most one: relative
to the unit leg TV, the signed acute angles α,β of these
arcs into the half-plane of U,Q lie in (0,π/3). The
squared distance 3+2cos(α+β)−2cos α−2cos β decreases
strictly separately by 2α+β,α+2β<π. Therefore only the
two minimum selected angles can give d. Moreover the
angles at X₀,Z₀ are the respective minima on the closed
arcs. The corresponding opposite junction pair at a full
jump will be paid separately.

For clarity, here is the rest of the inventory. Good
singles have no d-pair in K by the opposite-arc cap
argument of the one-gap proof. For a T-single, the strict
junction comparison leaves only Z₀,Z₁ as candidate d-pairs
with junctions. A single partner has to be on an arc at
one of those endpoints, so on C_U, C_V or C_(P'):
otherwise both endpoints of its arc are strictly closer
than d, as is every point between. For a partner on C_V
(or analogously C_(P')), the intervening jump is either
full, covered by the full-jump lemma of the separated case,
or deficient. If deficient with TV=1 it is a special pair.
If deficient with TV<1, T and V are both good with respect
to that jump. At least one is good altogether: at least
one end of each deficient jump is an exterior vertex L
or R, where the other incident jump is full.

Consequently the only remaining single–single possibility
is across C_T,C_U at split M. The single–junction pairs
at L,R outside special groups are the enlarged ordinary
charges in the one-gap proof (at the endpoint of the
opposite arc on the full side). At doubled M, both T-single
possibilities with Z₁ or Z₀ are special, one in each group.
At split M the nonspecial single–junction possibilities
are a T-single with Z₁ and a U-single with X₀. Add these
last two and the opposite single–single possibility to
the ordinary adjacency column at M. No single or junction
pair is charged to two groups.

## The ordinary budget

As before let S count singles on the pair of opposite
arcs. At clean vertices and L,R the ordinary budget
2+S and its equality conditions are the one-gap table:
those local arguments only use the two incident jumps.
For both forms of M, the usual active control remains valid:
a next chord P'Q=d leaves only X₀ and Z₁ as possible sites
on the arcs, and VP=d leaves only X₁ and Z₀. Indeed the
unit extension on TP' is beyond X₁ toward Q and at least
d from Q, and the U-side statement follows by reversal.
Also each arc contributes at most two active flank pairs
by strict monotonicity. With at most one arc populated,
each next chord at d forbids its corresponding flank,
so ordinary charges total at most two.

With both arcs populated, no junction can contribute a
mixed pair by the refined mixed control. At most one
next chord can contribute, none when a single is present.
For the two ordinary junction adjacencies, the one-gap
tilt proof applies verbatim: if X₁Z₀=d, the endpoint with
smaller absolute tilt has no other arc site, and both
are exclusive at equal tilts. Likewise for X₀Z₁. Thus
there is at most one, and none with singles on both arcs.
At doubled M this gives the original table:

| Arcs with singles (both populated) | Ordinary bound |
|---|---|
| 0 | 1+1 |
| 1 | 2+1 |
| 2 | 2+2 |

Each is at most 2+S.

At split M the enlarged adjacency column still totals
at most one. First suppose a T-single X satisfies XZ₁=d.
As in the one-gap proof, XP≤d and UP=1 imply that the
direction UX toward P has angle at least the average of
the angles of UZ₁ and UP. Thus Z₁ is the only U-arc site:
any other one is farther. Also TZ₁ is beyond TV toward P.
Indeed with b=TP' and w=TZ₁<1,

    cos ∠P'TZ₁=(b²+w²−1)/(2bw)<b/2≤cos ∠P'TV,

since TV=1 and P'V≤1. This replaces the earlier use of
a unit TP'. Therefore distance to Z₁ increases strictly
toward X₁ along the T-arc, precluding another such charge
or X₀Z₁=d. The case of a U-single with X₀ reverses this
argument, since its available legs are TV and UP.

Finally take d between a T-single X and a U-single Z.
The previous adjacencies are now excluded by the two
singles. Let signed angles of TX,UZ,UX,TZ be α,β,γ,τ
respectively, measured from the radial directions as before.
The signed angles p₀,v₀ of UP,TV satisfy p₀<β and v₀<α,
since both unit rays precede the arcs on the negative
side. Now XP,ZV≤d=XZ gives

    γ≤(p₀+β)/2<β,        τ≤(v₀+α)/2<α.

Indeed the respective inequalities compare two points on
the U-circle from X, and two on the T-circle from Z, with
angle differences less than π. Any larger tilt on C_T
would give distance greater than d from Z, and any larger
tilt on C_U would do likewise from X. Thus the pair uses
the two unique largest selected tilts and costs at most
one charge.

At split M both centers are bad, so when both arcs are
populated, each single contributes at most one active pair
by the bad-single comparison. With a single present the
ordinary count is at most S+1, and with none at most two.
This proves the ordinary bound 2+S throughout.

## Spending the margin

Each d-pair of opposite junctions at a full jump can be
assigned to a clean vertex incident to that jump. Every
full jump has such an endpoint, even for f=4 where the
same clean vertex may receive two charges. Exactly as
in the separated-gaps proof, one receipt at a clean vertex
forces both arcs populated, both next chords forbidden,
and each single contributing at most one active pair by
the opposite-trapezoid length estimate. This leaves ordinary
cost at most S+1. Two receipts populate both endpoints
on both arcs, also forbidding adjacency and leaving ordinary
cost at most S. Thus the receipts fit without using any
budget at L,M,R.

Beyond the ordinary budgets there are the two missing
legs and the two special groups. By (1) three such charges
are harmless. Suppose all four occur. It suffices to save
**one** unit at L,M or R, as follows.

* At split M the right special uses a T-single or X₀, and
  the left a U-single or Z₁. Hence both arcs are populated.
  With any single we have already saved one. Otherwise
  X₀ and Z₁ are selected, forbidding VP by active control.
  The other next chord P'Q is strictly shorter than UQ≤d
  by active order at Q, since U lies between V and P'.
  Only one adjacency remains.
* At doubled M both specials use C_T. With a T-single
  and the opposite arc empty, ordinary cost is at most two
  and saves one. With both populated, neither next chord
  is possible and neither junction gives mixed charges.
  The T-singles give at most one active pair each. If C_U
  has a single it gives at most two active pairs in all
  and there is no ordinary adjacency. If C_U has no single,
  there is at most one adjacency. Either way ordinary
  charges total at most S+1.
* It remains at doubled M to have no T-single. Then both
  X₀ and X₁ are selected. If an exterior partner in a
  special pair is a single, its vertex L or R has both
  arcs populated: the other arc contains the corresponding
  X₀ or X₁. At that vertex use the endpoint/single
  calculation of the one-gap proof. Explicitly the other
  endpoint of the single's arc, away from the deficient
  jump, is strictly closer than d to its partner by
  product monotonicity; its endpoint at that jump is
  absent because it would be farther. These rule out
  both ordinary junction adjacencies. The enlarged
  ordinary adjacency would force the opposite arc to
  contain only its endpoint at the full jump, also
  impossible. Thus no adjacency occurs, and the bad
  single cannot tie both flanks with the opposite arc
  populated. The ordinary equality condition fails,
  saving one.
  If both exterior partners are endpoints, Z₀ and Z₁
  are selected as well. All four endpoints at M then
  forbid every ordinary adjacency, both active candidates
  and the mixed junction charges. Only U-singles can
  contribute, at most two charges if present, none
  otherwise. This again saves one.

Summing the budgets over the f vertices, together with
the interior contributions, now gives

    μ(d) ≤ a+s+3+2t ≤ n

by (1). The proof uses a single global unit of slack; it
does not assert independent savings for arbitrarily many
adjacent deficient jumps.
