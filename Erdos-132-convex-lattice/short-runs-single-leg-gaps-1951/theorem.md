# Arbitrarily many single-leg gaps in runs of length at most two

Let n distinct planar sites have largest distinct distances
D>1 and 1. Let the entire diameter graph consist of f≥4
disjoint edges and any number of isolated vertices. Write
A for the a=2f active endpoints T_i in cyclic order and
U_i=T_(i+f) for their mates. A jump i modulo f has unordered
cross legs U_i T_(i+1), T_i U_(i+1). Call it full if both
are unit and deficient if exactly one is unit. Let d denote
the third-largest distinct distance and μ count unordered
pairs. Write K for the intersection of the closed unit disks
centered at A.

**Theorem.** Suppose that

* every jump is full or deficient, and there is at least
  one deficient jump;
* no three cyclically consecutive jumps are deficient;
* each site in the interior of K has at most two d-contacts
  in A.

Then μ(1)>n implies μ(d)≤n−1. This gives two rare distances
as μ(D)=f. The contact hypothesis holds in particular if
there are two consecutive full jumps, or d²≥1−3(D²−1), by
the [circumradius barrier](../diameter-matching-circumradius-barrier-1926/theorem.md),
which also gives existence of d. Either criterion suffices;
only the two-contact conclusion is used. The hypothesis is
vacuous with no interior sites.

The result allows any number and orientation of deficient
jumps subject to these conditions, including runs separated
by just one full jump. Unlike the
[two adjacent gaps argument](../two-adjacent-single-leg-gaps-1946/theorem.md),
we cannot spend a global unit of slack on each two-gap run.
The key is a strict angular obstruction to saturation at
a selected exterior endpoint.

## The local account

Use the local geometry and ordinary tables in the
[two adjacent gaps proof](../two-adjacent-single-leg-gaps-1946/theorem.md)
and the [separated proof](../separated-missing-cross-legs-1939/theorem.md).
Here are the transfers in detail. The f-cycle has vertices
{T_i,U_i} and its edges are the jumps. A vertex is clean
if both jumps are full, exterior if exactly one is deficient,
and shared if both are deficient. Each shared vertex is
the middle of one run of two. Each deficient jump has
at least one exterior endpoint. These properties include
the seam; subscripts for the underlying active sites are
lifted modulo 2f before any local relabeling.

For the closed support arc C_T of K write J(T,Q) for its
junction with the next arc. A populated arc contains a site,
possibly at a junction. A single is an open-arc site. Let
j,s,t count junction sites, singles and interior sites,
respectively. The active order, positive arcs, comparison
at junctions, diam(K)<1, and angular location of active
d-contacts all follow as in the two adjacent gaps proof:
only one retained unit leg per jump and f≥4 are needed.
Interior sites meet no d-pair in K and by hypothesis give
at most 2t pairs in total. With e deficient jumps,

    n=a+j+s+t,       μ(1)=a−e+2j+s,       j≥t+e+1             (1)

under unit richness.

Label a deficient jump by T,Q and their mates U,V, choosing
UQ<1, TV=1. Write P,T,Q consecutive with mates P',U,V;
the local order may be reversed. Put

    X₁=J(P,T),   X₀=J(T,Q),   Z₁=J(P',U),   Z₀=J(U,V).

A center is bad if its mate lacks a unit leg to one or
both of its active neighbors. Thus T and V are bad. At
T,U write S for the number of singles on their two arcs.
At each vertex take the ordinary budget 2+S, with these
charges at length d:

1. the active next chords P'Q, VP, and the active flanks
   P,Q from C_T and P',V from C_U;
2. adjacent junctions X₁Z₀ or X₀Z₁;
3. at a once-bad T, the enlarged adjacency of a T-single
   with Z₁ (using this same labeling from its missing arm),
   and the analogous charge for U if once bad;
4. at a shared vertex with T,U both once bad (split),
   a pair between singles on C_T and C_U.

At a clean vertex use just 1,2 in either orientation.
By the two adjacent gaps proof, items 2–4 together give
at most one ordinary adjacency. Active next chords are
excluded by a single. With only one arc populated ordinary
cost is at most two. With both arcs populated, no junction
contributes a mixed active pair. Also a bad single then
cannot tie both active flanks: the opposite arc would be
empty by the strict angular comparison. In particular at
a shared vertex with a **bad single** the ordinary cost
is at most S+1. For split this follows by one active pair
per single and at most one adjacency; for a twice-bad
center T, if both arcs have singles the good U-arc has at
most two active pairs in all and adjacency is impossible,
and otherwise the same bound follows directly. These
local rules use only the two incident jumps.

Outside this account each deficient jump has the missing
leg UQ and at most one **special** d-pair: between a
T-single or X₀ and a V-single or Z₀. The latter includes
X₀Z₀. The special pair, if realized, uses on each arc the
selected position nearest in angle to the joining leg TV:
in the positive-angle coordinates of the two adjacent gaps
proof, 3+2cos(α+β)−2cos α−2cos β decreases strictly in
each angle for 0<α,β<π/3. In particular a participating
T-single has the largest distance to Q among actual sites
of C_T: starting from X₀ toward X₁ this distance strictly
decreases and the angle from TV strictly increases.

Only opposite junction pairs at full jumps remain to be
booked. Indeed by the comparison at junctions, a single
at T can have a single partner only on arcs at U,P',V.
Good singles have none in K. For the arcs at V or P',
a full intervening jump is covered by the full-jump
lemma of the separated proof. At a deficient jump such a
pair uses the retained unit leg: if its supports formed
the missing leg, the support at the exterior vertex would
be good. Thus the two adjacent gaps inventory applies;
it does not require the *next* jump beyond that exterior
vertex to be full as well.

Assign each full opposite receipt (a selected opposite
junction pair at d) to either endpoint of its jump.
Use the separated proof's receipt calculation:

* A clean vertex receives at most two; one receipt leaves
  ordinary cost at most S+1, two at most S.
* An exterior vertex receives at most one, leaving ordinary
  cost at most S+1, and at most S if its incident missing
  leg is at d. Indeed the receipt selects X₁,Z₁ together
  and forces d²>1−(D²−1)/√3; good singles have at most
  one active pair each, and bad singles cannot tie because
  both arcs are populated. When UQ=d, X₁Z₀ is shorter
  than X₁Z₁ by the separated proof: UX₁ lies beyond UQ
  since ∠PUX₁>π/3>∠PUQ. Every C_T site except X₁ is
  strictly closer to Z₁ than that endpoint, so X₀Z₁ and
  the enlarged adjacency are also excluded. No next chord
  or mixed junction is available. Hence the ordinary budget
  has two spare units before spending one on the receipt.
* A shared vertex has no full jump and takes no receipt.

Hence a vertex touching a full separator pays at most one
receipt if exterior, regardless of the other end. A
one-full-jump separator has two exterior ends belonging
to different runs even at the cyclic seam, and only
**one** of them is debited. Either
end still has one spare if its missing leg is at d. Longer
separators can assign both receipts to the same intervening
clean vertex without conflict.

Give each deficient jump one further unit of budget.
Only when UQ=d and a special pair occurs is there a
**demand** for one more unit. A spare means an unused
unit of the ordinary budget *after* any full receipt.

## Every exterior endpoint can pay its demand

Consider a demand with T,U exterior, so UP=TP'=1.
Let X,Z be its special pair on C_T,C_V. We prove that
this vertex always has a spare, whether X is a single
or X₀. A full receipt already leaves a spare, so suppose
there is no receipt at this vertex.

**If a single occurs on C_T**, with C_U empty the cost is
at most two, less than 2+S. With both arcs populated,
each T-single contributes at most one active pair because
T is bad. If C_U has singles too it contributes at most
two active pairs and there is no ordinary adjacency. If
it does not, there is at most one adjacency and no active
charge from C_U. Thus ordinary cost is at most S+1.

**Otherwise X=X₀**. Both active next candidates are excluded:
P'Q<UQ=d by active order at Q, and VP=d would permit only
X₁ on C_T by active control. Suppose first C_U is populated.
There are no mixed junction charges. If it has no singles,
only the one adjacency is possible. If it has a single,
we show there is no adjacency, yielding ordinary cost at
most two, again less than 2+S. Indeed X₁Z₀ at d would force
C_T to contain only X₁ or C_U only Z₀, impossible. For
X₀Z₁, put r=UX₀≤d. We have

    cos ∠X₀UQ=(r²+d²−1)/(2rd)<1/2,
    cos ∠PUQ≥1/(2d)>1/2,

since X₀Q=1, UQ=d, UP=1 and PQ≤d. Thus UX₀ lies beyond
UP toward P: both are on the P side of UT and the angles
with UQ compare in the common open semicircle. The U-arc
runs from Z₁ strictly between UP and UT toward Z₀ on the
other side. So X₀Z₁ is its strict minimum distance to X₀;
if at d, every other arc site would be farther but below
one. This rules out X₀Z₁=d. The enlarged ordinary charge
would require a T-single, absent here.

Finally take X=X₀ and C_U empty, with no T-single. Only
X₀P and X₁Q could charge, and we exclude X₁Q. Put
δ=1−d²>0 and r=UX₀≤d. From X₀P≤d and X₀Q=1 we obtain

    cos ∠PUX₀ − cos ∠QUX₀
        ≥ [(1+d)δ−(1−d)r²]/(2rd)
        ≥ δ(1+2d)/[2(1+d)d²] ≥ 3δ/4.

Here the expression decreases with r, and the last
comparison is equivalent to
(1−d)(3d²+6d+2)≥0. Consequently ∠PUQ≥3δ/4 by the
angular triangle inequality and the 1-Lipschitz property
of cosine in radians.

But if X₁Q=d, put w=UX₁≤d. Since UP=PX₁=1, we have
∠PUX₁=acos(w/2)>π/3>∠PUQ. The ray UX₁ is on the Q side
of UT and therefore beyond UQ. Using UQ=X₁Q=d gives

    ∠PUQ = ∠PUX₁−∠QUX₁
          = asin(w/(2d))−asin(w/2)
          ≤ (1−d)/√3 < 3δ/4,

by the derivative bound 2/√3 through 1/2. This contradiction
saves one unit also in the last case.

## Counting

Assign each demand to an exterior endpoint of its jump.
This works for a single-gap run by choosing either end,
and for a two-gap run by choosing its two distinct exterior
ends. Since every exterior vertex has only one incident
deficient jump, there is no double assignment, even when
runs are separated by a single full jump. The full receipts
were accounted for before the spare test. Shared vertices
need pay no extra demand.

Summing the ordinary budgets and the one additional unit
per deficient jump, and including interior charges, gives

    μ(d) ≤ a+s+e+2t ≤ n−1

by (1). This proof requires no assertion about longer runs
or jumps with neither leg retained.
