# Arbitrary runs of singly deficient jumps in a diameter matching

Let n distinct planar sites have two largest distinct distances
D>1 and 1. Suppose their entire diameter graph consists of
f≥4 disjoint edges and isolated vertices. Write A for the a=2f
active endpoints T_i in cyclic order, U_i=T_(i+f) for their
mates, and K for the intersection of the closed unit disks
about A. Write μ for unordered pair multiplicity and d for
the third-largest distinct distance.

A jump i modulo f joins {T_i,U_i} to {T_(i+1),U_(i+1)}.
Its two unordered legs are U_i T_(i+1) and T_i U_(i+1).
Call the jump full if both legs are unit, deficient if
exactly one is unit.

**Theorem.** Suppose every jump is full or deficient. Suppose
each site interior to K has at most two d-contacts in A.
Then

    μ(1)>n    implies    μ(d)≤n−1.

There is no restriction on the number, orientation or runs
of deficient jumps. In particular the proof includes the
cyclic case with no full jumps. The diameter is also rare.

The [circumradius barrier](../diameter-matching-circumradius-barrier-1926/theorem.md)
gives existence of d, and supplies the interior-site condition
for example if there are two consecutive full jumps anywhere,
or if d²≥1−3(D²−1). It is also vacuous without interior sites.
The theorem does not assume that every site of K is selected.
It does not address arbitrary excess contact at interior sites
or a jump with neither leg retained.

## One vertex budget

The geometric inputs are the
[one-gap comparison](../one-missing-cross-leg-1932/theorem.md),
[full-jump lemma](../separated-missing-cross-legs-1939/theorem.md),
[shared-vertex table](../two-adjacent-single-leg-gaps-1946/theorem.md)
and [exterior spare](../short-runs-single-leg-gaps-1951/theorem.md).
We detail which of their local conclusions hold without run
restrictions.

Put p=D²−1 and δ=1−d². The circumradius barrier gives
D<1.084, p<.172 and d≥D/√2. The support arcs of K are
positive closed arcs C_T, in cyclic active order, with
junctions J(T,Q) for consecutive centers. Adjacent arcs
share these endpoints. A single is a site on an open arc.
An arc is populated if it contains at least one site.
Write j,s,t for the numbers of junction sites, singles and
interior sites respectively, and e for the number of
deficient jumps. By active order and the one-gap comparison,

    diam(K)<1,      n=a+j+s+t,      μ(1)=a−e+2j+s,
    j≥t+e+1   if μ(1)>n.                                      (1)

Indeed the comparison for any consecutive T,Q with mates
U,V requires only one retained unit leg:

    |X J(U,V)| < max(|XT|,|XQ|)      for X in K.

Thus an interior site has no d-neighbor in K and contributes
at most two d-pairs by hypothesis. All *selected* pairs in K
are at distance at most d. The outer-side calculation
locating active d-neighbors of singles or junctions at the
immediate flanks of their active unit contacts likewise
requires just one retained unit leg per jump and d²>p.

Each vertex of the f-cycle represents the two opposite arcs
at T,U. Write P,T,Q for consecutive centers, P',U,V for
their mates and use juxtaposition for lengths. Put

    X₁=J(P,T),    X₀=J(T,Q),    Z₁=J(P',U),    Z₀=J(U,V).

Measure tilts at T from TU and at U from UT, positive toward
the half-plane of Q. Arc endpoints X₁,Z₀ have positive
tilts, X₀,Z₁ negative. All arc rays and rays to the adjacent
active sites are acute to their radial axes. The T-arc lies
strictly between TV and TP', the U-arc strictly between
UP and UQ, even for nonunit legs, by radial extension and
the adjacent cuts, as proved in the shared-vertex argument.

A center T is bad at the Q side if UQ<1 and bad at the
P side if UP<1. If neither holds T is good. Vertices are
clean, exterior or shared according as they meet zero,
one or two deficient jumps. Shared vertices are **split**
if both centers are once bad, **doubled** if one is twice
bad and the other good.

Give a vertex budget 2+S for S singles on its two arcs.
Take exactly these ordinary charges at distance d:

1. active next chords P'Q,VP and flanks to P,Q from C_T
   and to P',V from C_U;
2. adjacent junctions X₁Z₀ or X₀Z₁;
3. for a once-bad T oriented with UQ<1, a T-single with
   Z₁, using the reflected labels when its other arm is
   missing, and likewise for a once-bad U;
4. at a split vertex, a T-single with a U-single.

The shared-vertex table gives these local facts:

* With at most one populated arc the ordinary total is
  at most two. With both populated, mixed junction flanks
  are excluded. A single excludes both active next chords;
  otherwise at most one such chord is possible with both
  arcs populated. Each arc contributes at most two active
  flanks. When both arcs are populated, every bad single
  contributes at most one active flank.
* Items 2–4 together contribute at most one charge. In
  item 2 at least one of the two arcs is populated solely
  at the indicated endpoint. In item 3 the opposite arc
  is populated only at the indicated endpoint.
* Thus the ordinary total is at most 2+S. With any bad
  single it is at most 1+S: with both arcs populated this
  follows by the one-flank rule for bad singles, since
  if a good arc also has singles it has at most two active
  flanks and then no adjacency is possible. At a split
  vertex with singles all singles are bad and one adjacency
  is allowed.

These are statements only about the listed ordinary charges.
The proof at each vertex uses only its two incident jumps:
the mixed control comparison there also works when both
UP,UQ are subunit, and the two-single comparison at split
uses UP=TV=1 after labeling UQ,TP' subunit. No exterior
assumption enters those arguments.

## Accounting for the two possible readings of a gap

Write each deficient jump locally with TV=1 and UQ<1.
Its additional charges are UQ itself if at d, and the
following special group:

* **Forward:** pairs between a T-single or X₀ and a
  V-single or Z₀ at d.
* **Reverse:** pairs between a U-single and a Q-single
  at d.

The reverse option is new when three or more consecutive
gaps occur. The two lists together cost at most **one**
d-pair. We give the details.

Consider first any one of the two legs, of length b≤1,
as the baseline, with its endpoints serving as centers
of the two arcs. Put these endpoints at (0,0),(b,0).
Their diameter mates are on the same open side by active
order; take them above the line. Both closed arcs are above
it. They contain their radial steps toward their mates,
and the forward unit step on the baseline from either
center is outside K. Indeed the other endpoint is outside
its mate's disk and the starting center is inside that
disk (their mutual positions are active neighbors after
taking that mate). Extending along the ray therefore keeps
the step outside, also when b=1. The backward step is
outside the other endpoint's disk.

Write points of the two arcs as

    (cos α, sin α),     (b−cos β, sin β),
    0<α,β<H=acos(b/2)<π/2.

The strict upper bounds follow from strict distance below
one to the other center, since the two supports are not
adjacent. In each angle the minimum on the arc is its
junction at this jump: the two minima are X₀,Z₀ in some
order. Indeed the cut by the other center's mate truncates
the arc toward the baseline by the neighboring cut sign
above. Squared separation equals

    b²+2+2cos(α+β)−2b(cos α+cos β).

This is strictly decreasing separately in α and β. For
example sin(α+β)>b sin α, by strict concavity between
α and α+H, since sin α≥b sin α and

    sin(α+H)−b sin α = sin(H−α)>0.

Consequently any d-pair must use the unique minimum
selected angles on both arcs: every pair of actual sites
in K is at most d. This proves uniqueness separately
for each reading. A reverse pair requires X₀,Z₀ absent,
since it uses two singles. A concurrent forward pair would
therefore also use two singles. But their four open arcs
are in cyclic order T,Q,U,V on the strictly convex boundary
of K. The pairs T–V and Q–U would be disjoint noncrossing
diameters of the four points: their sum 2d is strictly
less than the sum of the crossing diagonals, impossible
as both those diagonals are at most d.

For completeness, a good single has no d-neighbor in K
by the one-gap opposite-arc comparison. A T-single has as
possible d-junctions only Z₀,Z₁ by the strict comparison
in (1), and as possible single partners only the arcs
at P',U,V since maximum distance on each arc is attained
only at an endpoint. For Z₀ this is a forward pair when
UQ<1, and otherwise an ordinary item 3 if T is bad;
similarly for Z₁. For a single partner on C_V the full-jump
lemma excludes a full jump; at a deficient one it is
forward or reverse as just considered. The C_(P') reading
is reflected. Singles across opposite arcs are covered
by item 4 since both centers must be bad. For junctions,
only the index offsets f±1 (item 2) and f (opposite at
the same jump) are possible by the one-gap comparison.
Opposite junctions at a deficient jump are forward. Those
at a full jump are counted below. This exhausts all
nonordinary charges: active order leaves only the missing
legs and active next chords below one as d-candidates in
A, and mixed flanks are assigned at their adjacent
supports. All local label changes are lifted modulo 2f
before pairing opposite arcs, so the inventory includes
the half-period seam.

## Either endpoint can pay

Each full jump with opposite junctions at d requests one
extra unit. Each deficient jump gets one unit unconditionally
for the two possible extra charges (the missing leg and
the special group). It requests another unit only if *both*
occur. We show that any requesting jump has at least one
spare ordinary unit at **each** endpoint.

**Full jumps.** Each end is clean or exterior. The full
opposite receipt calculation of the separated proof gives
ordinary cost ≤1+S at either end. In detail both arcs are
populated, neither next chord nor a mixed junction fits,
and good singles contribute at most one by the local full
opposite deficit δ<p/√3. Bad singles have that same
one-pair bound by opposite occupancy. At most one adjacency
remains.

**Reverse requests.** Both participating singles are bad,
so the ordinary bound with a bad single suffices at each
end. In fact both vertices have to be split.

**Forward requests.** Label TV=1, UQ=d. We check the
T,U end; reverse the order and exchange (T,U,Q,V) with
(V,Q,U,T) for the other. An exterior end has the required
spare by the exterior proof: here both UP and TP' are
unit. Importantly its own ordinary estimate when it takes
no full receipt uses nothing about the gap at the far
end. If its other jump also requests, we need the spare
only once, as explained below.

It remains to treat a shared end. If the T-arc contains
a single, it is bad and we are done. Otherwise X₀ must be
selected by the forward request, and both active next chords
are impossible. Indeed P'Q<UQ=d by active order and VP
at d would permit only X₁ on C_T by active control.

At a split end, if C_U has a single, it too is bad, and
if C_U is populated with no singles, only one adjacency
can contribute. If C_U is empty, the only possible ordinary
charges are X₀P and X₁Q. The last cosine argument in
the exterior spare proof excludes X₁Q unchanged: UP=1,
UQ=d, X₀Q=1, X₀P≤d give ∠PUQ≥3δ/4, whereas X₁Q=d
would force ∠PUQ≤(1−d)/√3. This uses neither TP'=1
nor a full jump.

At a doubled end UP≤d, TP'=1, and U is good. The radial
unit step from T toward U is strictly within d of both P
and Q by strict convexity, since the respective distances
from T and U are at most d. Monotonicity toward the two
endpoints now gives X₀P<d, X₁Q<d. Thus C_U empty poses
no problem. With C_U populated and no U-single, only one
adjacency can contribute. If there is a U-single, we show
no adjacency is possible, leaving at most two ordinary
charges and hence a spare.

Indeed X₁Z₀ at d would require the T-arc populated only
at X₁ or the U-arc only at Z₀, excluded by X₀ and the
single. Suppose X₀Z₁=d. Use

    r=UX₀≤d,  γ=∠TUX₀,  β=∠TUZ₁,

both rays pointing toward the P side. Then γ<β: otherwise
Z₁ is the strict nearest point of the U-arc to X₀,
impossible because another U-arc site exists. We have
β<asin(D/2). In fact for y=UP'∈[p,1) the unit TP' gives

    cos ∠TUP'=(p+y²)/(2Dy)≤D/2,

and β=acos(y/2)−∠TUP' by the junction sign. Here y≥p
follows from the product of opposite active side lengths
being at least p (subtract squared cross lengths from
squared diameters). Similarly if r≥p, then
cos γ=(p+r²)/(2Dr)≤D/2. This contradicts γ<β because
D<√2. Thus r<p.

But UZ₁ lies strictly between UT and UP, so

    ∠X₀UQ < ∠PUQ ≤ π/2

using PQ≤d=UQ. Since X₀Q=1 this gives r²>δ. Therefore

    cos ∠X₀UZ₁=(r²+δ)/(2r)<r<p<.172,

impossible for ∠X₀UZ₁=β−γ<asin(D/2) with D<√2.
This completes the check for both endpoints of each
forward request.

## Cyclic allocation

Orient the f-cycle consistently and charge each requesting
jump, full or deficient, to its initial vertex. Every vertex
has just one outgoing edge, so the spare at a vertex is
used at most once, even for an all-request cycle. No full
receipt has been precharged. Summing the ordinary budgets,
the extra unit per deficient jump and the interior pairs
gives

    μ(d) ≤ a+s+e+2t ≤ n−1

by (1). In particular no separation between runs is needed.
