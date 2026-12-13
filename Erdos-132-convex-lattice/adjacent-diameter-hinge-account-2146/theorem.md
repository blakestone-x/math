# Simultaneous third-rank accounts across adjacent diameter hinges

Let n distinct planar sites have whole diameter graph with h≥4
nontrivial components, each either a path on four vertices (a hinge)
or a single edge (a regular component). There are z≥1 hinges.
Arbitrary isolated sites, arbitrary component order, and even z=h
are allowed. Normalize the three greatest distinct lengths as
D>1>d and set p=D²−1, δ=1−d². Count unordered pairs by μ.

**Theorem.** If δ≤p and μ(1)>n, then

    μ(1)+μ(d) ≤ 2n+z−ℓ.                                    (1)

Here ℓ is the nonnegative cut-component excess in §1. In fact one
unit may be subtracted from the right side for **each** hinge
independently satisfying a saving test in §5. No saving is counted
twice at the same hinge.

This extends the [separated-hinge account S](../sharp-separated-diameter-hinges-2122/theorem.md).
The sum is attainable on separated examples as in S §5. The
inequality by itself does not force a second rare rank when z≥2.

We use S's notation and its local references, especially:

* [H: one hinge](../low-deficit-diameter-single-hinge-2094/theorem.md);
* [A: one fork](../low-deficit-single-fan-diameter-2064/theorem.md)
  and [G: its geometry](../low-deficit-single-fan-diameter-2064/geometry.md);
* [B: adjacent forks](../low-deficit-adjacent-diameter-forks-2083/theorem.md);
* [F: the marked-junction test](../low-deficit-separated-diameter-forks-2076/theorem.md).

The main issue is a boundary shared by two hinges. A hinge has
two distinct pivots, so a shared boundary is not literally a pair
of fork components. We check the local interfaces below; no rank
or multiplicity conclusion is applied to a set obtained by removing
vertices.

## 1. Geometry and counts before assigning a jump

A site is active if it is a diameter endpoint. As in S §1 the
active order has two opposite blocks for each component. At a
hinge P–U–Q–V the rows are … P Q … and … U V …, and the gaps
PQ,UV are seams. Every other component has its edges crossing all
three diameters of the hinge, so has its two blocks on the two
intervening open chains. Keeping one diameter per component gives
a crossing matching, identifying opposite blocks h steps apart.
There are h ordinary jumps between components, each consisting
of two opposed gaps between facing blocks. These statements do
not use regular neighbors.

Write K for the intersection of the active unit disks, C_W for
the arc at W, J(W,L) for the junction of arcs at consecutive
active sites. As in H §1 and S §1 the matching transversal and
the scans give existence of d, D<1.084, p<.172, D≤√2 d and
all active sides and two-step chords ≤d. Since δ≤p, d>.909.
To check the bounds at a hinge keep that whole hinge and one
facing edge at each of its neighbors. At a regular vertex keep
both neighboring facing edges too. These are independent choices
even for h=4. The scan uses d as an upper bound for every
original subunit distance. At one hinge the same-block lengths
PQ,UV are strictly below d, and PV is the only possible
nondiameter unit within that component. Across components only
the two legs joining opposite facing ends of a jump can be unit,
by strict decrease past the first nonmate in the active scan.

Use the full K. The seam J=J(P,Q) lies strictly within one of all
centers other than P,Q. The only exceptional center for the proof
of this in H §1 is V, treated by its explicit inequality VJ<UV;
all other components see P,Q,U within one. The seam, if selected
(i.e. an actual site), has exactly P,Q as unit partners. Reflect
for J′=J(U,V). Thus both seams are strict witnesses for adjacent
arcs. At regular sites use the radial step to the mate. The
other radial step at the pivot Q, toward V, is feasible and
strict in all other disks as in H §1, by the local comparison
at U and convexity on QV for the unrelated centers. Reflect
at U. As there, the arcs are positive, ordered by active order
and have only two supports at a transition. Junctions between
retained neighboring supports therefore persist in any local
restriction retaining both.

A cut is a unit pair between inactive sites. The actives and cut
endpoints form the strict polygon. Cuts cross all diameters and
are in pairs of opposed ordinary gaps, never splitting a seam.
Use O for an occupied jump (cuts present), F,S,E for a vacancy
with two, one or zero unit legs. Let o,g,e count O,S,E jumps
respectively. On each O count connected components of the cuts
on their own endpoints minus one, and sum to get ℓ. Let c count
cut endpoints and a count missing outer unit arms among the four
per O. The ordinary sites off this polygon with a unit contact
are s singles, j junctions other than seams and ε seams. The i
remaining sites (pins) have neither a unit nor a diameter partner.
Writing u,χ for the numbers of hinges with PV=1,d respectively,
we obtain S (2):

    n    = 2h+2z+c+s+j+ε+i,
    μ(1) = 2h+c+o−ℓ−g−2e−a+s+2j+2ε+u.                   (2)

Indeed the cut staircases have c−o−ℓ edges. The cut lists and
four possible unit arms are determined by the two facing
diameters as in B §2, irrespective of additional mates behind
them. Both legs at O are subunit, and no ordinary junction can
occur on O by the same facing-diameter comparison in S §1.

## 2. The exact interface

On the right of P–U–Q–V take the ordinary gaps QR and VR′,
with RR′ the facing diameter on the other component. At this
panel use the following **local fork** notation, distinguished
from the hinge letters by lower case:

    (t,p₀,q₀,n₀,u₀) = (R′,V,U,R,Q).

Thus p₀ is a terminal leaf with unique mate u₀. The pivot u₀
has mates p₀,q₀. Its other mate q₀ is itself a pivot, unlike in
a fork. The extra leaf P of this hinge is joined to q₀. The
two shared ordinary junctions are

    X=J(t,p₀),        Z=J(n₀,u₀).

The seam at p₀,q₀ is J′. The jump legs are tu₀ and p₀n₀.
At an adjacent hinge the two possibilities, writing w for the
second mate of its facing pivot and l for its nonfacing leaf,
are as follows. Rows are displayed in reversed order from this
hinge's right-hand spelling, so as to agree with B's left end.

| form | first row | opposite row | neighbor's path | supports of X ; Z |
|---|---|---|---|---|
| parallel | w t p₀ q₀ | l n₀ u₀ P | t–n₀–w–l | leaf,leaf ; pivot,pivot |
| opposed | l t p₀ q₀ | w n₀ u₀ P | n₀–t–w–l | pivot,leaf ; leaf,pivot |

Here P is the original uppercase hinge label. The table
follows by making the facing pair t,n₀ the last pair in the
neighbor's rows. It covers either end after reflection and
the cyclic wrap after exchanging the two rows. At a regular
neighbor simply omit w,l.

**Checks on polygon slots.** At the right end write M,N for
the next polygon sites after V,Q respectively, so M=t,N=n₀
if vacant. A slot W→L counts a pair LY=d with WY=1. The outer
slots are V→M, Q→N and V→U; the inward slot Q→P belongs to
the hinge center. The left end reflects. Each has capacity
one by the ray-order comparison in H §2: all seam and ordinary
sides have their witnesses just proved, and the neighbors in
the slot are the actual nearest polygon vertices. In particular
the pivot slot Q→N uses only outer Q-positions: NQ,NU≤d and
NV≤1. For a cut this is the outer contact order, and in a
vacancy n₀ sees U below one past V. The flank comparison at
Q in H §2 therefore uses the same bisector and the same ray
order regardless of a second mate at N.

Here is a check of all passing polygon pairs, including those
meeting another hinge. Use the augmented staircase scan of
[2081 §3](../high-deficit-arbitrary-diameter-forests-2081/scan.md)
only for its integer steps, not a high-deficit estimate. There
are no inserted or hidden leaves: every pivot has exactly two
consecutive mates. The immediate-flank test used there is H §2's
scan at scales D and one: every target on the polygon has its
unit-scale witness by §1, and D²<1+d². From a basic mate
block, or a cut row or column, there can be just one flanking
unit in either direction, then at most the first subunit at d.
The two endpoints of the tested pair each give this same
bound. The ordinary-to-polygon version uses unit supports and
the same first subunit rule as in H §2.

More explicitly, call a single step in the first or second row
X or Y in this paragraph only, and a simultaneous step Z.
The path from the last basic edge in the first endpoint's row
to the first in the second endpoint's column advances by at
most (2,2), starts with X or Z and ends with Y or Z, in the
orientation of that scan. Remove all pairs inside the opposed
closed lists of one jump, including its bounding actives.
The possibilities, up to reversed transposition, are:

| steps | account |
|---|---|
| XY | PV diagonal |
| XZ | leaf seam slot: UN=d with VN=1, or reflection |
| XYZ | inward slot only: PM=d with PV=QM=1, or reflection |
| ZZ | regular two-slot rule |

Indeed a lone Z is internal. An XXY or the two-step runs
within XXYY cannot occur in a hinge; runs within a cut strip
give internal pairs, since an external (2,2) would have to
pass two active vertices as in 2081 §3. A pure XYXY run
would require a longer path. In XZY the owner after the first
step has only one mate and cannot be unit two columns beyond
it; an internal cut step cannot be a passed site for an
external (2,2) either. Two consecutive simultaneous steps
outside one strip meet at a regular component. The seam
pass XZ requires the unit from the other endpoint to the
passed leaf; XYZ requires the two passed units. For XYZ we
do **not** also use V→M. In particular the two boundary
hinges cannot both demand the same passing pair as an inward
use; that would require two inward slots on a single (2,2)
word. Distinct uses supplied by a common unit are allowed
at separate slots. These tests justify the same hinge
partition on a shared jump, including the two possible
directions of its unit legs.

**Checks on ordinary positions.** Use H §§1–2's junction
locality. At an ordinary gap it uses the facing diameters,
two-step inequalities and the exterior comparison with either
ordinary side witnesses or a seam's common mate. For a seam J,
an inactive Y with YU≤d has YJ<YU. Hence each ordinary tie
to X requires support n₀ or u₀; a tie to Z requires t or p₀.
A seam tie requires the shared pivot of its two supports. For
two singles the two-way test leaves only mate supports or the
two ends of a leg: a nonfacing support can reach this jump
through neither an incident ordinary gap nor its seam. The
extra diagonal PV does not create a pair of single lists.

Use H's angle θ at Q from QU toward QV, with β=∠UQV.
On the right panel keep the V-list including J′ if selected
and the Q-list strictly beyond β/2. The center keeps the
Q-positions through β/2, and the reflected inner positions
at U. The proof of this partition in H §2 uses only the
following comparisons. The clipped arc at Q starts with J
strictly before β/2. A V-position other than J′ sees Q,U
within d and J strictly within d; its ties on C_Q are on the
outer half, at the last position. J′ has distance strictly
increasing there from the bisector. A t-single sees Q,U,V
within d and J strictly within d, so a tie on C_Q needs
the wing beyond QV, not merely the outer half. These tests
hold also for a pivot t: an ordinary single has **only** its
named support. The argument on the opposite hinge is the
reflection with the rows chosen as in the table. In particular
an ordinary junction common to both panels can meet the two
panels' seam slots, but these are different pairs.

For panel comparisons only, omit P and l. The two displayed
row forms now give precisely the facing forks of B §1. The
leaf support arc C_V is unchanged: its two junctions with U
and t remain, and similarly for the facing leaf at the other
end. The outer portion of C_Q is unchanged since J clips
only below β/2 and the transition toward n₀ is retained.
The same holds for a facing pivot on the other end. We never
assert that contact incidence or an entire pin mark survives
a deletion. We use the actual lists and the inequalities to
the actual sites. In particular P is kept in all original
inward uses and marks. The other pivot q₀ may have P as
a mate, but the panel comparisons needing q₀ use its ray,
its distance to a specified site or its mate relation to
u₀; they do not assert that u₀ is its only mate.

## 3. Baseline charges and shared marks

We detail the common boundary checks before spending any savings.

* Strip internals and pin pairs have the allowances c−o+a and
  2i subject to the adjustments of S §§1–2. At an occupied
  jump the staircase over its own two diameters is unchanged.
  The strict-arm credits stay on the corresponding end; deduct
  the simultaneous-step losses and charge half at each end
  of a saturated strip, as in B §2. The test against a seam
  flank uses the one cut, the active bounds of this jump and
  the other mate q₀, since the cut target sees q₀ within d.
  The same cut target may enter both end tests but the slots
  freed are on different ends. For pins use the intermediate
  contacts in the short d-arc of width ≤π/2 as marks and
  subtract internal pin pairs once. Mutual markings cross all
  disjoint longer edges, so the reciprocal nesting and
  simultaneous-step payment require only the two facing
  diameters and the original cuts of that jump.
* At vacancies use g+2e and pay d-legs first. Use S §2's
  nearest-pair readings: F opposite junctions, S forward or
  singles-only reverse, E the two readings, identical pairs once.
  For a requested pair with one junction and one single use the
  single's panel; with two junctions choose one panel only.
  A two-single request cannot go to a hinge by H §2: the crossing
  rule needs a V-single on the side excluded by U, or a Q-single
  on the side excluded by the strict wing test above. Thus two
  hinges can have a two-single special already paid by the
  jump but not a two-single request. The O exclusion uses both
  support edges crossing the cut as in B §3. The opposite-list
  panel test includes assigned requests; keep the omission in
  A §4 of the already paid forward special when tu₀=1,
  p₀n₀<d.
* The pin tests are S §1 and B §4 on actual extremes. A cut
  endpoint cannot be marked, a seam is not tight, and a leaf
  mark requires no inactive unit partner. A Q mark would need
  both extremes at distance >d from both U,V. Apart from Q
  only P and J′ could do this: the ordinary legs or cut partners
  of U,V are at different jumps, and the only possible ordinary
  unit partner of both is J′. The latter is not tight. Reflect
  for U. At a marked ordinary position each support needs a
  mate as extreme. At a pivot the mate need not be the facing
  one. The radial strictness and clipping above put single
  marks on O or E wings. Strict-arm losses and exterior flank
  suppressions use only the facing bounds and actual wings, not
  extreme identity. At E a marked single excludes both junctions
  and a marked junction excludes its opposite, by the strict
  lens tests of A §2. No such junction can coexist with a
  demand on that jump.

Use S §2's regular-component payments, with marked junctions on
regular–regular jumps directed consistently round the cycle and
on mixed jumps assigned to the hinge. Both incident jumps of a
regular component retain their facing diameters simultaneously.
For the hinge panel use allowance 2+m₁+m₂ with m₁ V-singles
and m₂ outer Q-singles. As in H §3 write L₁,S₀ for the V→M,
V→U slots, L₂ for Q→N and r for opposite ties including requests.
On not taking a junction mark, A §§4–5 apply by §2:

    L₁+S₀≤m₁+1,    L₂+r≤m₂+1.

If the first bound fails then m₁=0, MJ′=d and S₀ is used;
the second improves to m₂ by G §3 and H §3. This four-charge
test uses just t,p₀,q₀,n₀,u₀, X, J′ and the tested pivot
position; t and n₀ need not have unique mates. In particular
tq₀<1 follows by the active scan past the facing candidate.
At O there is no ordinary X and the saturation and strict-arm
payments above give A §5's simultaneous bound, also if both
ordinary marks and the reciprocal occur (both ordinary flanks
vanish and m₁,m₂≥1). At F,S an active leaf mark empties the
leaf list; no ordinary mark is needed.

At E assign a shared junction mark **once** by this table:

| form | mark X | mark Z |
|---|---|---|
| parallel | either leaf end | either pivot end |
| opposed | neighbor, at its pivot t | present panel, at its pivot u₀ |

Thus whenever a pivot supports the mark it is paid at a pivot.
Use S §3: at a pivot mark owner (Z here), X is absent, L₁=0
by suppression and MJ′<MQ≤d, and S₀≤m₁. This leaves the unit
without requiring the extreme at a specified mate. If V itself
is marked its list is empty and L₁=S₀=r=0, leaving room for
both marks since L₂≤m₂. At a leaf owner (X here), both
supports have unique mates n₀,u₀. Then Z is absent, L₂=0 and
V cannot be marked. To pay X one needs r≤m₂. In the only
exception m₂=1,r=2, one tie must be XW where W is the sole
outer Q-single: the other tied leaf position is strictly between
the rays p₀u₀ and p₀X by clipping. With at most one d-leg the
jump already pays XW: when choosing one of two requests put
the request on the nonowner. With both legs d the marking pin
has exactly n₀,u₀ as extremes; F §1 applies with T,P,N,U
there equal to t,p₀,n₀,u₀, contradicting the two ties. The
nonowner meanwhile counts this junction as an ordinary position
only, using the no-mark panel bounds. It does not lose a unit
for a mark paid on the other side.

## 4. Demands, receipts and cyclic ownership

Use A §5 for the remaining E payments. With X,Z absent, a
marked pivot single blocks L₁, excludes a repeated opposite
tie on that wing and can be paid even with a marked V-single
blocking L₂. A marked V itself gives an empty leaf list and
S₀=0, leaving room for it and a pivot mark or receipt. The
only possible demand from this end is at a marked leaf single
B₀ with m₁=m₂=1, r=2 and

    p₀B₀=1,    tB₀=q₀B₀=d,    tu₀<d.

Its marking pin Y has YB₀=Yu₀=d by uniqueness of the mate
of p₀. Use the exact two-demand checks of B §4, with ends
reversed as necessary:

| form | other possible sender | simultaneous test |
|---|---|---|
| parallel | t-single | p₀n₀<d too; each special ruled out by the other sender |
| opposed | n₀-single | impossible by the scan from B₀ past the other exposed single to t |

The exclusions use just strict exposure across the opposite gap
from each marking disk and the two ordinary readings; both leaf
supports have unique mates. A reciprocal is impossible since it
would separate t,p₀ and have to cross both B₀t and B₀p₀.
Thus two demands get distinct jump spares. For a single demand
use a spare first. Only if p₀n₀=d and the p₀,n₀ special survives
is one unit transferred, with receiving n₀-single C and

    B₀C=d,   u₀C<d,   n₀B₀≤d.

Here B₀ is the extreme sender, and u₀C=d would give C and
Y as two common d-neighbors of u₀,B₀ too far apart. In B §4's
two receipt rows the receiving end has:

* **opposed**: n₀ is a leaf. It misses the incoming flank;
  a pivot mark toward this jump would shorten p₀n₀ and a
  receiving-single mark would need a second common d-neighbor
  of t,C besides B₀, impossible.
* **parallel**: n₀ is a pivot. The receiver lies on the wing
  beyond its facing mate t toward the jump. Its flank is absent
  and it cannot repeat in two opposite ties. A t-single mark
  would shorten p₀n₀. If C itself were marked, the t extreme
  fails by the same two-circle test; for the other mate w the
  separate cone comparison of B §4 applies: Cn₀=1,
  B₀C=B₀t=d, B₀w≤d and B₀n₀≤1. In particular B₀w≤d
  because B₀ has only the p₀ support; the extra mate l
  at w changes none of these distances. Thus A §5's receipt
  fits even if t is itself marked.

This pays each receipt on its own panel; sending back is not
possible. On jumps with a regular end use S §2 including its
EE two-receipt test: the two receiving singles are distinct
and cannot be repeated in the three-tie row. A regular vertex
still takes at most one junction mark, and takes none on an
incident hinge jump. Different ends of a hinge have disjoint
panels, and only a leaf single can send. No cyclic consistency
of temporary vertex deletions or of transfer directions is
needed.

## 5. Center payments and the local saving tests

Use the inner lists of H §2. Each hinge center has allowance
3−r₀+b, with r₀=[PV≥d] and b central singles; the diagonal
PV at d is separate. Only its two inward slots and at most
one inner tie occur, by H §4. The one possible overrun is
r₀=1, b=0, both slots used and both seams selected with JJ′=d.
PV=1 is then excluded by H §4 at the local seam (a passing
position has θ>β by polygon order). For PV=d apply S §4's
side saving: the inward use on the right is an outer Q-single
C before QV with CJ′<d. This employs no panel unit already
spent on the same center.

Here are the precise reusable tests, including when the center
does not overrun.

1. If the actual inward slots plus inner tie cost at most
   2−r₀+b, the center itself saves one.
2. Suppose the center fits 3−r₀+b without assistance. A
   before-radial inward Q-single C (β/2<θ<β, PC=d) saves
   one if CY<d for every ordinary V-position Y in the panel
   and also for Y=N whenever VN=1. Reflect for the other side.

We justify the second test and the overrun payment jointly.
Earlier open Q-positions would see P strictly between d and
one. C is strict at every pin and on no transfer wing by the
radial comparison. If there is a later outer Q-position, C
uses neither L₂ nor an opposite tie. Delete only its unused
single allowance from the panel as in S §4; all paid positions,
extreme choices and jump transfers persist. In the overrun case
the required CY<d follows directly as in H §3: PV=d gives
cos ∠PVY≥1/(2d)>VC/(2d)=cos ∠PVC since PY≤d; hence VY
precedes VC and CY≤CJ′<d. Here PY≤d holds for N by the scan
or cut order and for V-positions by support order; the rays
VP,VQ,VJ′,VY remain ordered when N belongs to another hinge.
The before-radial and CJ′ comparisons in that case are H §3's
local trigonometric calculation.

If C is the sole outer Q-position the tie count r is zero and
L₂=0: use the hypothesis at N if VN=1, otherwise N sees Q,U,V
within d and the angular bracket between radial steps is strict.
Hence m₂=1 and one needs at most m₁+2 remaining charges, as
in [the panel calculation of R §4](../two-separated-diameter-hinges-rare-distance-2133/theorem.md).
For completeness:

* At F,S the two V slots fit, and an active V mark empties
  its list so L₁=0.
* At E the V slots cost ≤m₁+1. If V is marked, both vanish;
  otherwise a junction mark, V-single mark or incoming receipt
  fits and these charges are exclusive. A junction excludes
  the other two; a receipt on V excludes a mark there by §4,
  and receipt on Q would need C on the wing past QV. This
  end needs no outgoing transfer.
* At O the strict-arm payments cover ordinary marks and any
  reciprocal (C cannot be marked). A V mark empties its list
  and forces VN<1, so both V slots vanish. The saturated
  half-charge fits since the V slots cost ≤m₁+1 there by
  the saturated seam-flank exclusion in §3.

These tests allow either orientation of the adjacent hinge.
They leave the assigned mark owner unchanged, and an unneeded
outgoing demand can be dropped. If two earlier demands shared
a jump, their two distinct spares remain available. If two
panels claim the saving on the same jump, they use distinct
before-radial singles, different slots and only their own
allowances. Neither uses any spare of the other panel or an
extra credit for a seam or outer junction. An overrun payment
uses this side saving to restore baseline, not to improve it.
Each hinge is credited at most once.

Summing the strip, pin, vacancy, regular, two-panel, central
and diagonal accounts, with k credited hinges, gives

    μ(d) ≤ c−o+a+2i+g+2e+2(h−z)+4z+3z−u−χ+s+χ−k
         = 2n+z−ℓ−μ(1)−k

by (2), proving the theorem. The argument is analytic.
It does not by itself show that sufficiently many hinges satisfy
the local saving tests.
