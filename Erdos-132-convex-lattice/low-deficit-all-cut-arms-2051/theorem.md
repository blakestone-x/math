# Low-deficit diameter matchings with arbitrary cuts and missing arms

Let n distinct planar sites have largest two distinct lengths
D>1 and 1. Suppose the **entire diameter graph** consists of
f≥4 disjoint edges and any number of isolated vertices.
Write d for the third-largest distinct length, μ for unordered
multiplicity, and ℓ for the number of excess cut components
as defined below.

**Theorem.** If D+d>2 then

    μ(1)>n    ⇒    μ(1)+μ(d) ≤ 2n−ℓ.

In particular, D and one of the next two lengths are rare
(occur at most n times each). We do not require symmetry,
any active unit pairs, any cuts or any arm conditions.
This assertion does not address D+d≤2, fewer than four
diameters, or a nonmatching diameter graph.

## 1. Framework

We extend the [intact-arm proof](../low-deficit-intact-cut-arms-2044/theorem.md),
called A. Its notation, local accounting and two-unit angular
lemma are used below. We also refer to

* [O, the occupied-strip proof](../pure-matching-all-cut-pairs-2040/theorem.md),
* [N, the low-deficit no-cut proof](../low-deficit-no-cut-matching-2035/theorem.md),
* [L, the isolated-empty proof](../low-deficit-no-adjacent-empty-jumps-2029/theorem.md).

We assume μ(1)>n. For zero occupied jumps the desired
bound is exactly N, so take at least one occupied jump. Take σ=D−1, δ=1−d², p=D²−1.
As in A, D<1.084, p<.172, 0<δ<2σ−σ²<p/D and
D≤√2 d. Active means a diameter endpoint; a cut is a
unit pair between inactive sites. In the strict polygon
H of active sites and cut endpoints, the active order
has opposite mates. Consider the f-cycle of jumps, each
between two mate pairs, i.e. two opposite active gaps.
Write O for the type of an occupied jump (a strip of
cuts between those gaps), F,S,E for vacant jumps with
two, one, zero unit legs respectively.

Use o,h,e for counts of O,S,E; c for the number of cut
endpoints. In a strip use the staircase of O §1, and
sum the number of its components minus one over strips
to get ℓ. Write a for the total number of missing arms,
i.e. those of its four listed outer active-to-cut contacts
which have length ≤d rather than one. Write η for the
number of those arms strictly below d. All cuts and
possible active-to-cut contacts are as in O §1. In
particular no occupied leg is unit. As in A, among the
remaining inactive sites count s singles, j junctions
and t unsupported sites according as they have one,
two, or no active unit supports. The opposite-corner
lemma of O §1, with **no** arms required, ensures that
every junction of this noncut group is at a vacancy.
The count is

    n = 2f+c+s+j+t,
    μ(1)= 2f+c+o−ℓ−h−2e+s+2j−a.                          (1)

At a mate pair T,U use the lifted local order

    … P … T … Q … P′ … U … V …,     TU=PP′=QV=D,

with no further active sites between consecutive active
labels on either three-site run. The tilts from TU and UT
are positive on the side of Q. The support arcs C_T,C_U
of the intersection K of active unit disks, in these
tilts, lie strictly between TV and TP′ and between UP
and UQ respectively. All tilt and ray order statements
of A §2 about these arcs use only the active set. The
**ordinary** lists consist of the singles and noncut
junctions on C_T,C_U. Each such site is at distance
≤d from every inactive site. Let m count the singles
on these two lists.

## 2. General inventory

The four accounts from A §3 now have targets

    occupied internal: c−o+a,   unsupported: 2t,
    vacant jumps: h+2e,         mate pairs: 2+m each.

Here and below extra charges are specified explicitly.

**Polygon and ordinary pairs.** The mutual immediate-flank
test of A §3 is unaffected: each side of H still has length
≤d, and a missing arm simply shortens the consecutive
long block of the respective pin on that side. Slots point
from active sites to their H neighbors; a slot T→X may
count XB=d with TB=1. The ray order proving capacity one
at A does not require a unit arm. Thus noninternal H-pairs
other than vacant legs still use two slots at one mate pair;
a contact from an ordinary position into H uses one.
Within occupied strips use the general turn/endpoint
bound in O §2, namely c−o+a−η−β in total, where β
is twice the number of simultaneous staircase steps with
an unsupported reciprocal edge. Saturation is impossible
by δ<p/D. This transfer uses, as in A, that any unit
extension on a vacant side is on the other side of
the pin's mate from the strip.

No d-pair between ordinary positions on the two leg
supports of an occupied jump is possible. Indeed the
two supporting centers are on the same side of a cut
in that strip. Each of the two support edges crosses
the cut by its unit lens (both other endpoints are within
one of both cut endpoints). Thus both ordinary positions
are on the other side. But a d-pair between them would
cross the cut: both cut endpoints are within d of both
ordinary positions, and on one closed side of the
d-lens they would be strictly less than d apart by the
half-lens comparison of O §1. Their projections along
the d-pair are strictly internal, so the crossing is
inside both segments. This argument uses no arm.

Thus the remaining ordinary-pair inventory, full-leg
comparison, specials and payments at vacant jumps are
as in A §3. In detail, an opposite-arc tie uses the
two ordinary lists at a vertex. For a vacant jump pay
its d-legs and specials from the number of missing legs,
requesting the remainder at its two ends as in L §2
and N §1. A special involving a single and a junction
is assigned only at the single's vertex, where it too
is an opposite-arc tie. The opposite junction pair can
use either end, with the same one-leg, two-special and
marked-junction conventions as in N. A request between
two singles can now be assigned to an O-end. The crossing
test in L §2 still forces the opposite support list
empty (including all cut positions) and all positions
of the participating arc tilted away from that vacancy.
At most one such request enters a mixed vertex.

**Marks.** Use the middle comparison and subtraction of
N §1 and O §2. Mark intermediate d-targets at unsupported
pins. No cut endpoint can be marked, and active marks
require the absence of an inactive unit partner. A marked
ordinary site on C_T needs U as an extreme; an active
mark at U requires both extremes at unit distance from
T. Every tight inactive position on the arc is the
farthest selected tilt on its half because the radial
step is strictly inside the unsupported pin's d-disk.
There is no such tightness toward F or S. These facts
use only active and ordinary distances and the enclosing
d-disk. Besides marks at active and ordinary sites the
only extra cost is one per reciprocal unsupported pair.
The placement and nesting arguments used in A §3 still
apply, with the occupied **end** placements of O §2
now permitted: a reciprocal at an end forces both its
arms strictly below d. Simultaneous placements use β,
and a reciprocal at a vacancy consumes its E allowance
without a competing leg or special as in A.

Where both jumps are vacant, A §3's transfer from N
continues unchanged. There are no incident cut anchors,
and all singles or junctions participating in specials
on a vacant jump are noncut. Assign each marked junction
once at the original left vertex of its jump. The only
possible extra unit from an EE vertex is still sent
to its preceding vertex by N §§3–5. An O-end receiving
one is considered below.

**OO.** Use exactly the occupied-end payments of O §2
at these vertices. In detail the two incident occupied
ends have four slots. Noninternal H-pairs here cost
two slots, single-to-cut pairs one. No noncut junction or
active unit partner occurs on these two arcs. Among
noncut singles at these vertices, opposite-arc pairs
and single-to-cut pairs together use at most two incidences
per single by the middle test: three inactive targets,
each with a unit witness within one of the other two,
are impossible. Thus if u of the four slots are unused,
these two kinds of pairs plus noninternal H-pairs cost
at most 2+m−u/2. Active marks consume an unused slot
half per side. Ordinary marks force the corresponding
unused slot and arm loss in η, and at most one such
mark per side of each arc. As in O, their other halves
and a possible reciprocal are paid by η at that end;
no saturation reserve is needed. No incidence or loss
at an OV end (one occupied and one vacant jump) was used.

## 3. Mixed vertices: shortened-arm geometry

Orient the O jump left and the vacancy right. Let X,Y
immediately precede T,U on H, so XY=1, X below TU, Y
above. Write

    x=UX,     y=TY,     q=UQ,     v=TV,
    J=J(T,Q),             Z=J(U,V).

Each lower-case length is unit or ≤d. A **T-row**
has possible flank targets X,Q and considers anchors
x,q on the U-circle when these lengths are unit.
The U-row reverses this, using Y,V and y,v. As in A §2,
if x=1, every ordinary U-position has tilt strictly
above UX: all are strictly within one of Y, which sees
X at one and whose ray from U has positive tilt.
The same ray order holds when x<1. Indeed, writing
z=UY≤d, every ordinary W on C_U satisfies

    cos ∠WUY ≥ (1+z²−d²)/(2z) > z/2
              > (x²+z²−1)/(2xz) = cos ∠XUY,

since (1−x)(1+x−z²)>0. The ray UY lies above UX
in the common open semicircle, so UW lies above UX.
Similarly, whether y=1 or not, every ordinary
T-position has tilt strictly below TY.

We first recover the exclusions

    XJ<d when J selected,       YZ<d when Z selected;
    YQ<d if y=q=1,             XV<d if x=v=1.             (2)

For x<1 both TX and UX are ≤d, so the radial T-step
is strictly within d of X. The tilt of TJ is negative
and TX lies below the T-arc by polygon order. This
gives XJ<d, and the analogous argument works for YZ.

For x=1,y<1 create a virtual Y* on the X-centered short
unit arc from U to Y, at unit distance from T. The
endpoint distances are D and y<1, so take any such
intermediate position. It is in K: all active disks
except T's contain U and Y, hence this short arc by
the equal-radius cosine test on the X-circle (the
concentric case is automatic). Y* is above TU: on the
X-circle the ray XU has angle β∈(0,π/3) to the positive
horizontal when TU points right, and the ray XY has
angle strictly between β and π−β because Y is above
TU. Thus the geometry of A §2's proof of (2) is
available with Y* in place of Y: UY*<1 by its being
intermediate, Y*J≤1 by the same-support bound, and
XQ≤d as before. In particular the two-unit comparison
on the right if q=1 gives XJ<d; for q≤d the same
shorter-tilt or radial comparison there gives XJ<d.
It also gives XV<d if v=1: to make the reflected
application explicit, V,Z give the second unit pair,
and XV is one of the same-side separations. Here
Y*V≤1 from K and XZ<1 from the U-arc. The other
shortening reflects, and intact arms use A directly.

The virtual point is used only for these comparisons.
In particular it is not a site. An ordinary U-single
sees U at one, not d, and need not see Y* within d;
no opposite-list count is inferred from that bracket.

The only H-pairs external to a strip at this vertex
could be YQ or XV under the exact unit conditions
in (2), by the two slots. They are gone. The selected
junctions cannot pay any flank by (2) and their own
supports. Thus only singles pay flanks.

**Nonunit flanks.** When q≤d a T-single B paying Q
has negative tilt and its ray UB lies below every
ordinary U-position W. For the sign use the radial
step on TU in the d-disk about Q; for the strict
comparison put w=UB≤d to get

    cos ∠QUB = (q²+w²−d²)/(2qw)
              < (q²+1−d²)/(2q) ≤ cos ∠QUW.

All directions are acute to UT and UQ is above the
tested rays. The same applies to B=J if selected,
replacing the first equality by ≤ since JQ=1.
When x≤d a T-single B paying X must have positive
tilt and UB lies **above** every ordinary U-position:
the calculation reflects with X instead of Q, using
WX≤d, the ray UX below every ordinary U-position and the ray TX below
the T-arc. In particular when the opposite ordinary
list is populated, a T-single cannot pay both flanks
unless x=q=1. Indeed two nonunit flanks require
opposite signs; for one unit and one nonunit, the
same strict comparison applies with the unit flank
as W (XQ≤d), placing UB beyond that unit flank, so
every ordinary opposite position is farther from B
than its tied unit flank. The U-row rules are identical
after interchanging mates.

**Marks toward O.** A tight ordinary position on the
left side of an arc is a single. Such a B on C_T is
strictly exterior across P′U by the
[strict lens proof](../strict-lens-matching-mark-obstruction-2015/theorem.md),
so UB is above UP′ and hence above UQ and the entire
U-arc (all deviations acute). It cannot pay Q if
the U-list is populated: the opposite positions would
be farther than Q. Here even when q<1 this last claim
follows from the opposite flank sign, and when q=1
it is strict angular comparison. Reflect also for a
right-side tight single, which cannot pay X against
a populated opposite list. A charged single mark
toward O needs an arm loss, as in O §2: B inserts
between Y and U and forces UX<d. Indeed its unit
edge to T crosses the cut and its tight enclosing
disk exposes it; the positive-combination comparison
of the cut slot bound §4 needs only this tightness,
so also works for a tight extreme.

We do not require such a loss to pay an **active**
mark here: if its extreme were a cut endpoint the
same positive-combination argument need not apply.
We keep active marks in the vertex account instead.

Pay ordinary left marks from η at this end. There
is at most one per side of each arc, and the two
possible left marks use different arms. An end
reciprocal, if present, requires both arms strictly
below d and costs one. Thus η pays everything except
possibly when both left marks and the reciprocal occur.
In that case pay the two marks from their own singles
in m: the marked singles cannot pay the right flanks
as just shown, nor their left flanks since each blocks
the other's slot by the visible-site blocking argument
of the cut slot bound §2.

## 4. Mixed vertex table

**At most one ordinary list populated.** There is no
opposite tie and there are at most m+1 flanks (zero
if m=0). Allow at most one right mark or active mark
when a list is populated. Indeed a right ordinary mark
on the T-row needs U as an extreme, so cannot coexist
with U marked, by uniqueness of the unsupported pin
tight to a marked site. There is at most one right
mark on that row by the radial test. T itself cannot
be marked if its ordinary list is populated. With
neither list populated even two active marks fit.

An incoming N transfer excludes right marks and
requests by N §3; active marks, if any, are still
allowed here. If the transfer involves a T-single B
then its tilt is negative, it misses Q and the right
jump is E. If x≤d no single can pay both its flanks,
since q≤d. If x=1 then U cannot be marked, so no
active mark occurs and the ordinary m+1 estimate
suffices. Thus the transfer fits. The U case reflects.

Without a transfer the only possible extra request
is a two-single crossing. A crossing charged at a
T-single requires q=d and the U-arc unpopulated even
by X, so x≤d. Thus the T-row costs at most m and
the extra request fits with the one mark. Reflect
for a crossing at U. A single-junction or two-junction
request here would require both ordinary lists.

**Both ordinary lists populated.** Neither active site
can be marked. Count all r opposite ordinary ties, so
any assigned request is included, as no two-single
crossing can be assigned. The following cases cover
all unit polarities.

* If x=q=1, a T-single has no opposite tie: on the
  U-circle each ordinary position lies strictly between
  X and Q, both within d of that single. If J ties an
  opposite position there can be only one, by the
  baseline product on UQ since J also has support Q.
  Thus r≤1. There is no right mark since q=1. Each row
  costs at most its number of singles plus one in
  flanks. The other row needs no extra one unless
  y=v=1 too, by the nonunit comparison. In that
  fully good case a tie requires JZ and both rows
  lose their double flanks by A §4, OF. There is no
  incoming transfer. This also treats y=v=1 by
  exchanging mates.
* In the remaining cases every single pays at most
  one flank. Among right marks only a junction or
  a single paying a flank is **effective**: count
  these by k. Every other right mark pays from m.
  We have k≤1, since the right marks are possible
  only toward E and two right single marks suppress
  each other's right flanks (L §1), with the left
  flanks already suppressed by §3. As in N §2 a
  right junction mark excludes the opposite junction
  and either ordinary single mark toward it. Those
  tests use only the marking disk, the vacant jump
  and the noncut status of the positions there.

In this latter case call an unmarked single without
a flank free, and let u count free singles. It suffices
for the budget 2+m that

    r+k+τ ≤ 2+u,                                            (3)

where τ indicates an incoming transfer. The left marks
already paid by η can conservatively be omitted from u.

Indeed all ordinary sites are mutually within d,
so as in N §2 the r ties have at most two participants
per list, always extremes, and r≤3. In two disjoint
ties the maximum T tilt corresponds to the minimum
U tilt and vice versa: the pairs must cross by the
d-lens, and the two lists run in opposite tilt order
on the convex boundary.

A repeated participant is free. To verify this for
the T-row:

* it cannot have a nonunit flank by §3, since the
  direction from U then lies strictly beyond all
  ordinary U-directions. Nor can it have a unit
  flank, which would give a third intersection
  of the same two circles, distinct from the two
  opposite partners;
* it cannot be J, by the same angular test if
  q≤d, or by the product on UQ when q=1;
* a marked single sees the opposite arc from
  beyond all its rays at U (§3), so has at most
  one opposite tie.

Reflect for the U-row. Thus two ties sharing a
participant give u≥1, and three ties give u≥2.
Either bound proves (3), since k+τ≤1 by N §3.

It remains to check two disjoint ties when k+τ=1.
Here each of x,y must be subunit. Indeed if x=1, every opposite
tie must use the maximum ordinary U tilt by the
X bracket, since each T-position sees X within d;
similarly y=1 forces the T-minimum. Also q,v
are subunit since the right jump is E.

* For k=1 take a right effective mark on the T-row.
  It is J or a negative T-single paying Q. It is
  the T-minimum and tied to the U-maximum. Its
  partner is free. In detail, that partner cannot
  be Z by the mark restrictions; it cannot pay
  V by right flank suppression, or Y because a
  nonunit Y charge would require a tie to the
  T-maximum by §3. It cannot be marked on the
  left (a marked U-single there is the minimum),
  nor on the right (a marked junction precludes
  it and two right single marks would nullify
  the T-mark's effective flank). Reflect as needed.
* For τ=1 take the transferred position B on the
  T-row. By N §3 it is the negative T-minimum,
  it misses Q and it is not marked. It cannot pay
  X by the nonunit flank sign. Thus it is free.

Hence (3) holds in every case. In particular the
account does not require a new transfer chain:
every incoming unit is received once and cannot
leave through O. The one-list and two-list checks
allow empty lists of singles when the list contains
only a junction.

## 5. Summation

The transfers at all-vacant ends are exactly those
of N, with the original orientation determining the
charged end of a marked junction even when a local
calculation was reflected. Occupied losses η and β
are attached to individual arms and simultaneous
steps. The two ends of a strip always have distinct
arm incidences, even if their cut endpoints repeat,
and all directed slots are distinct across vertices.
Thus no budget is reused across a seam, including
for f=4. Summing the accounts gives

    μ(d) ≤ c−o+a+2t+h+2e+2f+s = 2n−ℓ−μ(1)

by (1). If there are no occupied jumps this also
follows directly from N. This proves the theorem.
