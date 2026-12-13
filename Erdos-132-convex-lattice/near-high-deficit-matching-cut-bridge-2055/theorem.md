# The radial strip for diameter matchings, including arbitrary cuts

Let n distinct planar sites have largest two distinct lengths
D>1 and 1. Suppose the entire diameter graph consists of f≥4
disjoint edges and any number of isolated vertices. Call diameter
endpoints active and write μ for unordered multiplicity. Let d
be the third largest distinct length. Put

    σ=D−1,      p=D²−1,      δ=1−d².

**Theorem.** If

    p−2σ² ≤ δ ≤ p,                                             (1)

then

    μ(1)>n    ⇒    μ(1)+μ(d) ≤ 2n−ℓ.

Here a cut is a unit pair of inactive sites. In each occupied
pair of opposite gaps of the active polygon, count the connected
components of the graph of the cuts there on their endpoints,
minus one; ℓ is the sum of these excesses. The sum can be empty.
All numbers of occupied gaps, all cut profiles, arbitrary active
unit contacts, shortened arms, and unsupported sites are allowed.

The left endpoint in (1) is D+d=2; both endpoints are included.
In particular the diameter and one of the next two distances
are rare (multiplicity at most n). Together with the low-deficit
result below this yields the same assertion for all δ≤p. The
argument makes no claim for fewer matching edges, nonmatching
diameter graphs, or here for δ>p.

## 1. Dependencies, notation, and the sign at the boundary

Use these proofs, denoted by letters below:

* [B: all cut arms, 2051](../low-deficit-all-cut-arms-2051/theorem.md),
* [A: intact arms, 2044](../low-deficit-intact-cut-arms-2044/theorem.md),
* [O: occupied strips, 2040](../pure-matching-all-cut-pairs-2040/theorem.md),
* [N: low-deficit no-cut, 2035](../low-deficit-no-cut-matching-2035/theorem.md),
* [L: low-deficit isolated empties, 2029](../low-deficit-no-adjacent-empty-jumps-2029/theorem.md).

We use their specified local accounting, not the global
D+d>2 conclusions of B,A,N,L. In particular we do not assume
the two-unit separation bound <2−D implies <d. We replace
the mixed-vertex table and reinstate the saturated strips.

By the [matching barrier](../diameter-matching-circumradius-barrier-1926/theorem.md)
d exists, D<1.084, p<.172, D≤√2 d, D²<1+d², and active
sites form a strict polygon with mates opposite. Here
d≥√(1−p)>.909, and δ≤3p gives at most two active d-contacts
for any site within d of all active sites. Use the f-cycle of
mate pairs, with an edge (jump) representing two opposite gaps.
A jump is O when occupied by cuts; otherwise it is F,S,E when
respectively two, one or zero of the two cross legs are unit.
Write o,h,e for counts of O,S,E; c for cut endpoints; a for
missing arms in occupied strips and η for those arms strictly
below d, in B §1. Among other inactive sites let s count
singles, j junctions and t unsupported sites (one, two, zero
active unit neighbors respectively). These singles and junctions
are called ordinary; each is within d of every other inactive
site. In particular at an occupied jump no junction is ordinary,
by O §1's opposite-corner argument, with no deficit assumption.

At a vertex (mate pair) T,U lift the order on active sites to

    … P T Q … P′ U V …,      PP′=TU=QV=D,

writing pairs for lengths. The arcs C_T,C_U of the intersection
of active unit disks are named by their supports. Place
T=(0,0), U=(D,0), with Q above TU. At T,U respectively
measure tilt from TU,UT, positive upward. For a position
(cos α,sin α) on the T-circle and (D−cos β,sin β) on
the U-circle with opposite weak signs and magnitudes <π/2,
the squared distance minus (2−D)² is

    2D(2−cos α−cos β)−2(1−cos(α+β))
        ≥ 2σ(2−cos α−cos β) ≥ 0.

Thus for separation ≤d the signs must agree strictly,
except when d=2−D and both are zero. This includes comparisons
with active unit partners and cut anchors when the actual
comparison distance is ≤d. We never apply it to a unit pair.

## 2. Reuse of the accounts

Take μ(1)>n. As in B (1),

    n=2f+c+s+j+t,       μ(1)=2f+c+o−ℓ−h−2e+s+2j−a.

The budgets for d-pairs are

* c−o+a for strip-internal pairs;
* 2t for unsupported pins, plus intermediate marks and
  reciprocal surcharges to be paid locally;
* h+2e for vacant jumps, with requests passed to vertices;
* 2+m at each vertex, m denoting its number of ordinary
  singles (sum m=s).

Here are the detailed transfers and the changes required.

**Vacancies.** Use B §2 and A §3 on vacant jumps and
vertices between two vacancies. The special assignments,
the intermediate mark and active mark rules and the
vacant-only vertex tables are those of N §§1–5 and L §§1–6.
They use the active ray order, D²<1+d², d²>p, δ≤3p,
ordinary mutual distances ≤d, and the strict lens and
exterior comparisons on actual marks. They do not require
the no-cut global inequality on j. In particular a request
between two singles assigned at a vertex requires the
opposite list empty even of cut anchors: its single sees
all such anchors within d, as in L §2. Requests involving
a junction are counted on the opposite lists at the chosen
vertex; marks on junctions keep the fixed orientation of N.
Only an EE vertex can transfer an overload, at most one
unit to its predecessor, received at most once. The N §3
transfer test and N §4 receiver proof use the same arc
comparisons and the marking disk; receivers incident with
O will be counted below.

For precision the numerical changes to those local proofs
are as follows.

* The premise of L §3 (A) is impossible here: UP=d and
  X′P≥d force positive T-tilt, since the radial T-step is
  strictly within d of P and distance to P increases with
  tilt. The junction Z₁ has strictly negative U-tilt.
  Thus even for virtual positions X′Z₁>2−D≥d. This
  replaces that whole angular estimate. L §3 (B) is
  unchanged. Full receipts cannot occur since they require
  δ<p/√3, whereas 2σ−σ²>p/√3.
* In the estimate following L §5 (D), w<p now gives
  q≥d−w>.737, so q²>.737²>.344>p+δ and
  D/(2d)<1.084/1.818<.6. This preserves the two derivative
  bounds and strict decrease on [d−w,d]. No other use
  of d>.916 is required. The angle tests in N use D>1,
  d<1 and the indicated acute directions, not a strict
  radial threshold or δ<p.

These arguments also suffice when there are no cuts,
including the cyclic assignment in N §5. The rest of the
proof deals with vertices incident to O.

**Occupied jumps.** The inventory and immediate-flank
scan of B §2 and A §3 use only the exterior comparison,
the acute scan and the matching and strip order. In
particular a directed slot T→N toward a neighbor in the
polygon of active sites and cut endpoints can be used by
NW=d with TW=1, with capacity one even for active W.
Noninternal polygon pairs use two such slots at one vertex;
ordinary-to-polygon pairs use one. An ordinary pair on
the two supports of a leg of O is excluded by the half-lens
argument of B §2. Opposite arcs at the same vertex still
require accounting. The arm loss and reciprocal charges
of B §2 use no radial sign assumption: an ordinary mark
toward O forces the associated arm below d, and an end
reciprocal forces both arms below d. At most one such mark
per arm is possible by the strict radial step in the marking
disk. Write β₀ for twice the number of simultaneous staircase
steps with a reciprocal. A saturated strip is a singleton
cut with all four arms unit and both active legs d. If
there are b such strips, the exact upper allowance on
internal pairs from O §2 is

    c−o+a−η−β₀+b.

We must find half a unit at each saturated end. At OO use
the slot and unused-slot count of B §2 and O §2 unchanged:
at a saturated end one of its two directed slots is unused
by O §1, and neither is needed for an active or ordinary
mark or reciprocal debit there. In fact any target using
those slots at OO is inactive since neither jump has a
unit leg. Thus this supplies the half unit independently at
each such end. At a mixed vertex we prove a whole spare
when its occupied jump is saturated.

## 3. Mixed vertices without the saturation debit

Orient O on the left, a vacancy on the right, with
the immediate preceding polygon neighbors X of T and
Y of U; these lie below and above TU respectively and
XY=1. Write

    x=UX,     y=TY,      q=UQ,     v=TV,
    J=J(T,Q),             Z=J(U,V).

Each lowercase distance is unit or ≤d. Use the ordinary
lists on C_T,C_U, including J,Z when selected; these
junctions have negative and positive tilts respectively.
Slots on the T-row toward X,Q may count flanks from its
ordinary list, and similarly the U-row toward Y,V.
The only other slot uses are YQ=d requiring y=q=1,
and XV=d requiring x=v=1, by the mutual scan.

We retain the following rules from B §§3–4. All are
independent of the two-unit angular exclusion B (2).

* Ordinary U-tilts are strictly above UX, and ordinary
  T-tilts strictly below TY, by comparing distances to
  Y and X respectively. This applies even for missing
  arms. If x<1 then XJ<d for selected J by strict radial
  interpolation on TU and the negative tilt of J; if
  y<1 likewise YZ<d. The sign and strict angular tests
  for **nonunit** flanks in B §3 are unchanged: a T-single
  paying X with x<1 has positive tilt and paying Q with
  q<1 requires negative tilt. With both ordinary lists
  populated no T-single can pay both unless x=q=1,
  as the nonunit test uses only XQ≤d and the ordering
  of the ordinary positions. Reflect for U.
* Marks toward O are paid by η as in B §3. The only
  simultaneous excess there would require a reciprocal
  with both arms below d and both ordinary marks; use
  exactly B's saving at the two marked singles. There
  is no active mark on a center with an inactive unit
  partner. A right ordinary mark requires E. An incoming
  transfer also requires E, excludes right ordinary
  marks and right requests and uses a T-single missing
  Q, or a U-single missing V, as in N §3 after reversal.
  A two-single crossing request at T needs x<1 and q=d,
  and its opposite arc empty even of cut sites.
  A junction request needs both ordinary lists.
* If **both arms are missing**, the only parts of B (2)
  needed are XJ<d and YZ<d just proved. Neither external
  polygon pair is possible. Apply B §4 in full in this
  case: with both lists populated each single pays at
  most one flank, the repeated-position and disjoint-pair
  tests use only the nonunit comparisons, actual ordinary
  distances ≤d and the mark and transfer rules. In
  particular no x=q=1 or y=v=1 case is needed. This gives
  the required 2+m.

Assume henceforth x=1, by symmetry. Every ordinary T-tilt
is strictly negative since it sees X within d. If y=1
every ordinary U-tilt is positive. Thus intact arms forbid
both ordinary lists being populated. In addition if q=1
no T-single is possible, by the sign test with Q (the
junction J is allowed because JQ=1).

**External polygon pairs.** If YQ=d, then y=q=1. Every
ordinary U-position would be farther from Y than Q:
the ray UY lies strictly beyond UQ by polygon order, and
the U-arc lies strictly below UQ. These directions are
in the common mate semicircle. Thus there is no ordinary
U-position, and at most J on the T-row. The same conclusion
with rows reversed holds for XV=d, even for y<1: there is
no T-position (TX precedes TV, which precedes the T-arc,
so every such position would be farther from X than V is),
and a U-single above UX is farther
from V than X is, since UV lies strictly below UX in
tilt and XV=d. Thus only Z is possible on the U-row.
The corresponding comparison with X and Y interchanged
also proves the first case.

Consequently the cost is at most two: there may be another
external pair only if all four lengths are unit and no
ordinary positions occur; otherwise the only extra flank
could be XJ or YZ. There is no right mark, crossing,
junction request or transfer. With y<1 the XV case
allows a possible active T-mark, but then YZ<d, and U
has the unit partner X. This covers all cases with an
external polygon pair.

**No external polygon pair.** The following cases include
all marks and changes in assignments.

* If the T-list is empty, only the U-list needs attention.
  For y<1 this is precisely B §4's one-list case, with
  YZ<d, and no other part of B (2) needed. Explicitly,
  at most one active or right mark fits with at most
  m+1 flanks when a list is populated. A crossing or
  transfer on U requires v≤d and then the two nonunit
  flanks cannot be paid by the same single. If both lists
  are empty even two active marks fit. For y=1 with
  the U-list populated use the next case by symmetry.
* If only the T-list is populated, neither center can
  be marked and no crossing can be assigned. A junction
  paying X precludes all singles on that list by strict
  increase of distance from X with tilt. Thus the two
  slots cost at most m+1 even allowing XJ. At most
  one right mark or transfer completes the count.
* If both lists are populated, y<1 and all ordinary tilts
  are negative. No junction can pay a flank. Indeed
  YZ<d and for J, with w=UJ<1, we have

      cos ∠QUJ = (q²+w²−1)/(2qw) < q/2 < cos ∠QUX,

  using XQ≤d. As UQ is above both directions, UJ lies
  strictly below UX. Any ordinary U-position would
  then be farther from J than X is, excluding XJ=d.
  Thus flanks cost at most m: this follows by the
  nonunit comparison, or for x=q=1 from absence of
  T-singles. All opposite ties, including requests,
  must use the maximum U tilt, as X at U is below every ordinary
  position and within d of all T-positions. Could two
  T-positions tie that U-maximum? By angular
  comparison at most two can do so. In that event
  the repeated U-position is a free single as in B §4:
  it is not Z by its strict negative tilt, has no flank
  by the strict nonunit comparison or third circle
  intersection, and cannot be marked by the exterior
  test. This saves one additional unit of m. Hence
  opposite ties plus flanks cost at most m+1 in either
  case. The only possible right mark is on the negative
  T-list, so that mark or a transfer completes 2+m.

In the last case the assertion about the maximum U tilt
is a restriction on one side, not a uniqueness assertion
about both participants.

## 4. A saturated mixed end

We now strengthen the bound at this end to **m+1**.
Both arms x,y are unit. We first give two geometric
checks. The first extends O §1 from inactive slot
targets to arbitrary targets; the second prevents an
extra payment precisely where an E mark might arise.

Use the saturated-strip notation

    b₁=TX, b₂=UY,    X=(u,−v₀),   u=(p+b₁²)/(2D).

By O §1, using only the one saturated strip,

    0<b₁,b₂<.52,   √3 b₁b₂<p≤2b₁b₂,
    p−δ=b₁²b₂²,   δ>p/D,   v₀>√5 b₁/3.

Hence b₁b₂<.1 and b₁+b₂<.72 by expanding
(.52−b₁)(.52−b₂)>0.

Suppose TW=1 and XW=d for a site W. This allows active
W since UW≤1 also in that case. By O §1 the radial
T-step has squared distance 1−p/D+σb₁²/D>d² from X,
so W=(w,−z) with z>0 and w≥D/2. We claim

    z<.27p,       UW<.6p,       ∠TUW<π/6.                     (2)

The proof z<p in O §1 uses only these incidences:

    2v₀z = δ−p/D + b₁²σ/D + (p+b₁²)(1−w)/D,
    δ−p/D ≤ p²/4.

Indeed z≥p would make the right side at most
(.26+.26+1.56/√3)b₁z by (1−w)/z<1/√3,
a contradiction. Thus w>.98 and (1−w)/z<.087.
If z≥.27p the right side divided by b₁z is at most

    (b₁+b₂)/.54 + 1.56·.087 < 2√5/3,

again impossible. Hence 1−w=z²/(1+w)<.007p and
UW²<[(.507)²+(.27)²]p². Also
tan ∠TUW=z/(D−w)<.27(D+1)<1/√3. This proves (2).

**First check.** The simultaneous charges TW=1, XW=d
and UB=1, YB=d are impossible for any two site targets.
They would be distinct, by (2) and its reflection, one
below and the other above TU. Their horizontal separation
is positive and ≤2−D, giving

    d² < WB² < (2−D)²+4p² < 1.

Here the lower bound is the sign test (δ>p/D gives
d<2−D), and the last comparison is 4p(D+1)<2−σ.
The targets need not be inactive. In particular the
two slots toward the strip cannot both be used.

**Second check.** If q=UQ≤d, then W as in (2) satisfies
WQ<d. Otherwise, writing r=UW, we have
q≥d−r>.909−.6·.172>.805. Since TQ≤d,

    cos ∠TUQ ≥ (D²+q²−d²)/(2Dq).

The right side is increasing up to q=d on this interval
since q²>p+δ, so this formula alone does not bound the
angle by its value at d. Instead, as in L §5 (D), take
the difference

    ∠TUW ≥ acos((r²+q²−d²)/(2rq))
                     −acos((D²+q²−d²)/(2Dq)).

Both arguments are in range (for the first use
d−r≤q≤d and d>r). The right side is decreasing:
the first derivative is negative with magnitude at
least 1/(2r), while the second acos has derivative
of magnitude at most 1/(2D·.8) since its cosine is
positive, increasing, and at most D/(2d)<.6.
At the left endpoint use continuity. At q=d the
difference is

    asin(D/(2d))−asin(r/(2d)) > π/6,

since √3 r/2 + √(d²−r²/4) ≤ √3 r/2+d < D
by r<.6p and D−d≥2σ. This contradicts (2).

**Payment.** There are no active or ordinary left marks
and neither end-arm loss nor end reciprocal. At most one
of the two ordinary lists is populated, and no crossing
request can go here. An external polygon pair precludes
the second occupied-side slot by the first check;
there is no right mark or transfer and only the
possible junction of §3 remains, unable to pay another
flank. Thus that case costs one.

Without such a polygon pair we may assume the T-list
alone is populated (otherwise reflect or there is
nothing to pay). The ordinary flank bound m+1 suffices
except with a right mark or transfer. Either requires E,
so q≤d. Now J cannot pay X since JQ=1, and a T-single
cannot pay both X and Q, by the second check. Hence
the flanks cost at most m, as desired even with the
extra debit. This proves the whole spare.

## 5. Summation

Each saturated strip has two ends. At each we have
reserved at least a half unit in disjoint local budgets,
paying b altogether. All other occupied debits are
exactly the ones in B §2; in particular η and β₀
are not needed for these saturation savings. N's
transfers among vacant vertices still run in the fixed
cyclic orientation, at most one per receiver; at an
O-end that charge stops by §§3–4. Slots out of one
active site on different sides are distinct, including
when f=4. Thus there is no double expenditure at an
OO vertex or across the seam. Adding gives

    μ(d) ≤ c−o+a+2t+h+2e+2f+s = 2n−ℓ−μ(1).

This proves the stated bound. Combining (1) with B
for D+d>2 gives the corollary. The proof is analytic.
