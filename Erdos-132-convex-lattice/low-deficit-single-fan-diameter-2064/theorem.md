# One split diameter: the low-deficit range

Let S be n distinct planar points. Suppose the **whole**
diameter graph consists of a two-edge path P–U–Q, h−1≥3
other disjoint edges disjoint also from this path, and
isolated vertices. Normalize the second-largest distinct
distance to 1; write D,1,d for the largest three distinct
distances (existence below). Write μ for multiplicity
on unordered pairs, p=D²−1 and δ=1−d².

**Theorem.** For 0<δ≤p,

    μ(1)>n   ⇒   μ(1)+μ(d) ≤ 2n−ℓ,

where ℓ is the cut-component excess defined in §1.
In particular D and one of 1,d occur at most n times
each. No condition on unit incidences, cuts, occupied
arms, or the number of unsupported points is imposed.
This proof includes δ=p. The range δ>p is not claimed
by this argument, nor a result for two or more splits.

## 1. Framework and costs

We use these local results with the roles identified below:

* [G: accompanying geometric lemmas](geometry.md);
* [H: the high-deficit fork](../high-deficit-single-fan-diameter-2025/theorem.md),
  using its ordering, slot and mark arguments only;
* [O: occupied strips](../pure-matching-all-cut-pairs-2040/theorem.md);
* [L: the isolated-empty account](../low-deficit-no-adjacent-empty-jumps-2029/theorem.md),
  [N: its adjacent-empty extension](../low-deficit-no-cut-matching-2035/theorem.md);
* [B: all arm patterns](../low-deficit-all-cut-arms-2051/theorem.md),
  [C: the radial strip](../near-high-deficit-matching-cut-bridge-2055/theorem.md);
* [V: the strict lens comparison](../strict-lens-matching-mark-obstruction-2015/theorem.md).

The matching results are **not** applied as numerical
bounds to a subset. Throughout, 1,d are the original
thresholds. All comparisons on deleting a leaf use the
unchanged facts that each remaining length below D is
≤1, each below one is ≤d, and that each retained unit
or d equality cited still holds. In particular no richness
claim is inherited.

Call diameter endpoints active. By G §1 their cyclic order
includes

    … T P Q R … T′ U V …,     TT′=PU=QU=RV=D,

where the gap PQ is the seam. We write pair names also for
distances. Contract PQ just for indexing and identify the
opposite blocks: this gives an h-cycle of vertices, one per
component, and jumps, each joining consecutive components
and representing two opposite ordinary gaps. At the split
vertex use the left jump of T,P and T′,U, the right jump
of Q,R and U,V. All calculations reflect on interchanging
leaves and reversing the cyclic order. G §1 gives existence
of d and

    1<D<1.084,   p<.172,   d≥√(1−p)>.909,    D≤√2 d.

Use K for the unit-disk intersection at the active sites,
C_A for the arc of support A and J(A,B) for an ordinary
junction. Write J for the seam junction, supported by P,Q.
These are geometric positions; selected means an actual
site. An ordinary junction persists on deleting the leaf
not required by its jump. Indeed the two neighboring
supports remain consecutive and their common transition
remains feasible; positive arcs in cyclic order make the
transition unique. A surviving open-arc position remains
in that open arc. The arcs at the regular vertices are
unchanged on the restriction keeping the incident jumps,
and a leaf or pivot arc may be part of a longer arc there.
At U keep P on looking left and Q on looking right.
No radial step at a leaf is assumed feasible for the
whole set. The step remains strictly inside any d-disk
containing that diameter, by strict convexity.

Take μ(1)>n. A cut is a unit pair between inactive sites.
In the strict polygon of actives and cut endpoints each
cut joins opposite ordinary gaps: it crosses all diameters,
so cannot split P from Q. Write O for an occupied jump
(one with cuts) and F,S,E for vacant ones with respectively
two, one and zero unit legs. The legs on the left are
TU and T′P. Write o,g,e for the numbers of O,S,E.
In each occupied strip the cut endpoints form two ordered
lists, the cut cells forming the staircase of O §1.
Write ℓ for the sum over occupied jumps of the number
of components of that strip's cuts on their endpoints
minus one; c for the total number of cut endpoints.
The four outer contacts (arms) are the possible units
from the active bounds of one list to the corresponding
ends of the other. Both legs are subunit. Write a for
the total number of nonunit arms and κ for those strictly
below d. These descriptions follow from crossings as in
H §§1–2, O §1, independently of δ. In particular only
legs can be active units.

Of the remaining inactive sites call those with one
or two active unit supports ordinary singles or ordinary
junctions. Count s singles, j ordinary junction sites
excluding J, ε∈{0,1} for J, and t sites with no unit
support at all, called interior pins. An ordinary position
has no unit contact outside the active set. The seam J
cannot be a cut endpoint by G §1, and other ordinary
junctions only occur at vacancies by O §1's opposite
corner comparison (valid in the restriction for the jump).
Counting units gives

    n=2h+1+c+s+j+ε+t,
    μ(1)=2h+c+o−ℓ−g−2e−a+s+2j+2ε.                        (1)

Thus it is enough to pay d-pairs as follows:

| account | budget |
|---|---:|
| strips, internal | c−o+a |
| interior pins | 2t |
| vacancies | g+2e |
| ordinary matching vertex | 2+m |
| split, separately on each side | 2+m |

Here m counts ordinary singles at that vertex or side.
Use G §2 to partition the U-arc into left and right about
W₀. The left side takes the P-singles and left U-singles,
the right side takes Q-singles and right U-singles.
A single at W₀ itself has its own one unit, for the
possible pair W₀J only; G §2 excludes any other d-pair
involving it (the immediate flank rule below applies
also to cut targets). Thus the m budgets, including this
separate line, total s. There is deliberately no additional
ε budget.

## 2. Detailed local transfers

**Slots.** Use H §2 items 1–3, with no deficit comparison.
Each polygon side is ≤d; at the seam the two centers
have a common diameter mate. The exterior-side and acute
scan tests use only the active or cut witnesses and
D²<1+d². Unit visibility at leaves uses J, including when
it is not selected. At U the scan starts at either end
of its consecutive two-mate block. A slot A→B with B an
immediate polygon neighbor can count BC=d with AC=1;
its capacity is one by strict ray order. Ordinary-to-polygon
pairs use one slot. Polygon pairs not internal to strips
or vacant legs use two slots at a regular vertex, except
for a one-slot seam pair: on the left it is NQ=d with
PN=1, N the predecessor of U. Indeed from N one must
pass P, and going farther from Q past N on this side
is impossible since NQ cannot be one. No other passing
pair uses a split slot: P cannot pass Q on the far side
of its mate, and from N one cannot reach R past both P,Q.
More explicitly, at the slot P→M (M immediately before P)
the only potential passing polygon target on the left
is N, which would give a diameter or a cut, not d.
At U→N, a target toward the other jump would have to
reach N past P,Q. This also rules out such a cut target
from the right. Reflect for the right side.

**Interior and strips.** Mark intermediate d-contacts
between the two extremes at each interior pin with
degree above two, using its enclosing d-disk and span
≤π/2. As in O §2, subtract internal pin pairs once.
This pays from 2t except for active and ordinary marks
and one surcharge per reciprocal pair of pins marking
each other. A cut endpoint cannot be marked. The
d-lens crossing and nesting placements of B §2 apply:
reciprocals cross every disjoint longer pair, including
both split diameters, so use only ordinary jumps.
For a particular placement one can keep the corresponding
mate at the split: both pins and every cut remain and
the nesting test uses the two bounding diameters and
the adjacent cut cells, not a unique mate elsewhere.
A reciprocal in a vacancy requires E, excludes both
d-legs and specials, and is paid there. A reciprocal
at an occupied end forces both arm losses strictly below
d. Write β for twice the number of simultaneous strip
steps with reciprocal. By O §2 the internal count is
at most

    c−o+a−κ−β+b,

where b counts saturated strips: one cut only, with
all arms unit and both legs d. Indeed the internal
scan, turns and missing end comparisons see only their
two bounding diameters and the intervening cells.
The extra mate at U is on the far side of the relevant
mate in this scan. The β credit more than pays its
reciprocals; κ is reserved end by end as below. Reserve
half a unit for saturation at each end of each such strip.

The comparison at a support in N §1, H §3 uses the
enclosing disk, not a lower bound on δ. In particular
an active mark requires absence of inactive unit partners.
At an ordinary mark each support has some mate as one
of the extremes; when the support is U either P or Q
is possible. An active U-mark is impossible: comparison
with both leaves would require two distinct extremes
at unit distance from both, and only J can do so.
The seam J is not tight to a pin by G §1.

Radial strictness inside the pin disk and the one-leg
comparison in L §1 place any ordinary mark toward O
or E. At U the central arc between its two radial steps
is strict by G §2, so a left mark lies on the wing toward
T, and at P the arc is clipped to the side toward T′.
The placement proof of H §3, using strict exposure from
the marking disk and unit crossings, therefore applies.
At O an ordinary mark here is a single and forces the
corresponding arm strictly below d by the positive
combination test in H §4; it blocks the opposite directed
slot. Specifically a marked P-single inserts between N
and U, forces UM<d and blocks U→N. A marked left
U-single inserts between M and P, forces PN<d and
blocks P→M. There is at most one per side of each arc,
by the radial strictness and short-arc order.

At E any marked single (or one tight as an extreme)
excludes both junctions of that jump and forces the
leg from the ordinary mate to the neighboring active
strictly below d by V. Apply this to the local matching
restriction keeping P on the left. The single, both
junctions, and the marking disk's containment of all
active sites are preserved. In particular a marked
P-single forces UT<d and a left marked U-single
forces PT′<d, even if Q is the extreme. They suppress
the opposite flank as in L §1: a P mark at an ordinary
position suppresses U→T′ on singles and conversely.
This visibility comparison uses exteriority across
the opposite side, not the identity of an extreme.
For a marked junction, exteriority follows from the
marking disk, and the opposite junction cannot be
selected: the mark is strictly outside the opposite
side, the pin belongs to the d-lens of that side's
ends, and the opposite junction is strictly farther
from the mark than either corner of that lens, as in
V (use the projection between the ends from G §1).
This needs no assertion about a second pivot extreme.

**Ordinary pairs.** By G §1, the only candidates are
between lists on opposite supports at one vertex or
across a leg of a jump. In detail a tie to a junction
needs support by an endpoint of its opposite gap;
the other junction, if any, must also pass the reverse
test. Thus two junctions either share a pair of mate
supports, or are opposite junctions at one jump (which
share two such pairs). A tie to J requires support U.
For two singles use the two directional tests at the end
of G §1. This excludes crossing from a leaf to the
wrong neighboring component.

At O use B §2's crossing of the two support edges with
the cut: two ordinary positions supported at ends of
one leg are on the same side of the cut and cannot
form a d-pair. At F no two singles across a leg can
tie, by L §1's local full-jump test. Keep L §§1–2
and N §1's inventory and assignments on vacancies.
Specifically on a leg the baseline product is strictly
decreasing separately toward the interiors of both arcs;
ordinary distances are ≤d, so only the nearest actual
pair can tie. The product comparisons remain valid on
clipped subarcs. At F request the opposite junction pair
if at d. At S allow the forward reading on the unit
leg (including either corresponding junction), and
the reverse reading for singles only. At E either
reading includes the corresponding junctions. An
opposite junction pair counts once. Only two readings
with a common junction can give two specials at E.
Pay legs first, thus requesting at S only with leg d
and a forward special (the reverse is then impossible
by L §2); at E request every special with both legs d,
or one with a single d-leg and two specials. Two
junctions allow either end; with one use the single's
end; in the last one-request choice avoid the end
paying any mark on that junction.

There is a minor inventory convention here: a
single-junction tie not a listed special remains an
opposite-list adjacency at the single's vertex, just
as in L §1. In particular a full jump can have such
an adjacency at a split end even when the opposite
junction is absent. A two-single request is assigned
by L §2's crossing rule to the participant across the
other d-leg from the supports. This cannot be at a
split end: a P-single would have to be on the T side
of PU, contrary to clipping. A U-single would have
to be toward Q from UP. But its partner, a T-single,
sees U,P,Q within d, hence the radial step toward P
strictly within d, and sees J(U,V) strictly within
d by G §1. The whole intervening arc is then strict.
In this reasoning use the left matching restriction:
even the extended opposite arc has the required
distance comparison at the virtual endpoint of this
jump. No unrelated virtual pair is presumed short.

## 3. Routing on the path of regular vertices

We detail a small change to N's bookkeeping. Every marked
ordinary junction is at E; at most one of the two junctions
there can be marked by §2. Some jump has **no** such mark.
Otherwise all jumps would be E, without cuts, with at
most one selected junction per jump. Then (1) gives

    μ(1)−n = j+ε−t−2h−1 ≤ −h,

impossible. Break the cycle at an unmarked jump, and
on each of the paths from the split toward a break end
charge each marked junction to its farther vertex from
the split along that path. If the break is incident
to the split, one path is trivial. Thus no split end
takes any junction mark, and no regular vertex takes
more than one. This chooses a payment, not a change
in the geometry of a jump.

**Regular accounts.** At a regular vertex keep both
incident jumps. If one is incident to the split retain
the corresponding leaf, otherwise use either leaf.
The vertex, its two support arcs and their four junctions
are unchanged. Its neighboring active and cut rays,
their unit status, and its opposite-list and assigned
charges are the local matching ones. In particular the
extra seam is not a neighbor on either of its own arcs.
The active mark test involving three tight active
constraints at full incident jumps uses only this
restriction: [the matching barrier](../diameter-matching-circumradius-barrier-1926/theorem.md)
applies at threshold d by δ≤p<3p (its circle
comparison needs the numerical inequalities and active
order, not actual attainment of d in the subset).
Marked junctions incident to the split meet the same
exclusions of §2 and have the regular mate as one
extreme at the pin. None of the following regular
tests requires the other extreme to be a specified
leaf, with this explicit inequality replacement in
the EF test of L §4. In [1981 §5(iii)](../separated-double-missing-jumps-1981/theorem.md)
a marked junction at an E with two d-legs must
exclude any full receipt. In that paragraph's names
and coordinates let x,y denote the bases, so xy=p+δ,
H²=d²−(x−y)²/4, A₁²=1−x²/4, B₁²=d²−y²/4.
The pin Y might no longer be the d-lens corner.
But Y is in the d-lens of U,V, with the marked X₀
exterior across UV and X₀Y=d. Its farthest corner
comparison therefore gives A₁−H+B₁≥d. Squaring
A₁≥H+d−B₁>0 yields

    δ≥xy/2+2(d−B₁)(H−B₁),
    δ−p≥y²(H−B₁)/(d+B₁).

Thus p−δ≤x²y²/[4(d+B₁)(H+B₁)]<xy/4, using
H,B₁≥√3 d/2, x,y≤d. In fact the denominator
exceeds 8d², so p−δ<xy/8 and δ>7p/9>p/√3,
as needed to exclude a full receipt. This uses
neither identity of the nonregular extreme nor
any additional equality. In the test for a **single** mark at the
regular vertex its support has a unique mate.

Here are precisely the accounts used:

1. At OO use O §2 and B §2, reserving the unused-slot
   half at either saturated end. At an O with one
   vacancy use B §§3–4 for D+d>2 and C §§3–4 otherwise,
   allowing the possible incoming transfer on E.
   Each sees the same cut anchors, ordinary lists, leg
   signs and nonunit comparisons. The calculation of
   B §3 creating a virtual contact needs only the
   matching restriction for that vertex; its distance
   comparisons are to retained points in those lists or
   the retained incident active sites. No such virtual
   contact is counted. At either type of vertex end
   reciprocals, marks and κ are used only on their own
   ends; as in C §4 a mixed end of a saturated strip
   gives at least the required half.
2. With two vacancies but not EE use L §§4–6 and N §1,
   with C §2's explicit replacements when D+d≤2.
   The vacant comparisons involve the local six
   active labels, selected ordinary positions and
   the leg statuses. In particular two-special choices
   at a common marked junction with just one d-leg
   use the end not paying that mark. If receiving a
   transfer use N §4's EF or ES receipt check with the
   same numerical replacements. There is no second
   possible incoming transfer at such a vertex.
3. At EE use N §§1–2. To spell out its only possible
   overrun, an effective mark is a charged junction
   mark or a marked single paying a flank. With both
   lists populated each single pays at most one flank,
   and repeated participants in opposite ties are
   free (unmarked singles paying no flank). Each
   effective mark forces a distinct free partner in
   the disjoint two-tie row. These are the angle,
   exterior and visibility tests of N §2, with
   both junctions absent at a marked single, and
   the opposite junction absent at a marked junction.
   Thus an overrun is at most one and requires two
   effective marks, including a single by our path
   assignment. Choose such a single and orient the
   calculation with it on the left. N §3 either
   pays from the E budget or transfers one unit to
   the neighboring vertex. The N §3 crossing,
   marking-disk and two-circle arguments use only
   this jump, the ordinary pairs and the exposed
   sending single. When the destination is the
   split, all these positions belong to the
   restriction retaining that jump, and the receiving
   position is still an open-arc single. Its no-mark
   check with the extra mate is supplied in §5 below.

**Spare ownership, before transfers.** A possible
overrun directed toward an E, here called a demand,
uses a marked single paying its flank on this jump
with both opposite lists populated. This holds for
a split demand too by §5. To check simultaneous
payment name the four local active bounds M,P,N,U
in cyclic order with MN=PU=D, and take the demanding
single B supported by P, BM=d. (These names are
local here, not imposing a split.) It inserts in
NU by the strict lens test; UT in the later notation,
here UM, is strictly below d.

A reciprocal on this jump is impossible: it would
separate M and P on opposite open sides of its
line, yet by the enclosing d-lens must cross both
BM=d and BP=1. Equivalently, its endpoints are strict
vertices inserted in MP and NU, so the separation
follows by convex order. If there is just one demand,
assign it the first available spare after paying the
legs and specials; absent a spare use the transfer
already described. With two demands:

* An N-single B′ demanding at the other end inserts
  in MP. All of M,B′,P and B are strict vertices
  simultaneously (use each marking d-disk), with
  B in NU. Therefore BB′ is strictly between BM
  and BP in angular order at B. The angle MBP is
  acute since MP≤d. But B′ and M are visible at
  unit scale (the enclosing d-disk and the active
  witness respectively), and BB′≤d. The
  [pinned scan](../exposed-targets-pinned-distance-degree-1899/theorem.md)
  gives BM<d, impossible.
* An M-single demanding at the other end forces
  PN<d as well. Neither special is possible:
  the N §3 exclusion of the alternative reading
  applies from **each** sender, leaving at most
  the reading on the P,N supports from the first
  and at most the reading on the M,U supports from
  the second. No junction is present. Thus both
  units are available; assign one to each end.

This also works if one of the two raised demands
is the split demand of §5. At each involved end
the sending single's support has a **unique** mate,
including at the split where only a leaf can send.
The letter U, for instance, may be a pivot but no
leaf beyond P is needed for this comparison.

**Receipts in either direction.** These transfers need
not all point the same way. Their senders are situated
at a single mark toward E, with neither junction there;
they send only if the special goes to a neighboring
single, following N §3. A sending and a receiving
role cannot coexist on one jump: the receiving single
misses its incoming flank, and no single mark toward
that jump is possible at the receiving end. For a
regular recipient this follows exactly from N §3:
the transferred single cannot be a co-contact or
mark by the two-circle test; on the other arc a
mark would shorten the leg known to equal d. At
a regular EE recipient there is no active mark,
since the arc containing the transferred single is
populated, and the other active mark would require
co-contact by that very single. In particular an
EE recipient cannot send an excess, since it cannot
have two effective marks.

Check one incoming transfer to EE in N §4's names,
the transferred single B the positive T-maximum.
Unlike N we admit an effective *junction* on the
remaining side. The same estimate holds. In the
disjoint two-tie case its forced free partner is
not B: a T-mark forces a U-partner, and a U-mark
on this side is the positive U-maximum, forcing
the T-minimum. In fact **B cannot tie two U-positions**
in this range. This last point avoids assuming the larger
of two such positions sees V at a subunit distance; a
marked junction could instead see V at one.

To prove it, use N §3 (3) and its strict tilt test.
Let w=UB, γ=∠TUB>π/6. The two distinct U-tilts
would satisfy 0<β<θ<π/3 with average γ. Write
τ=(θ−β)/2, so τ<π/6<γ. By the two d-ties and BT=1,

    δ=2w cos τ−w²,        p=2Dw cos γ−w².

In particular w<.12: on [.12,1] the concave lower
bound w(√3−w) exceeds .172 at both ends. This gives
w<.621δ, and

    δ>p/D−(D−1)w²/D>.85p

since D<1.084 and D−1<p/2. At U the sender X has
UX=BX=d, TX≤d. Comparing the angle BUX to TUX
therefore gives, as in N §3,

    γ ≥ acos(w/(2d))−acos(D/(2d))
      ≥ π/6+(D/d−1)/√3−.56w > π/6+.20p.

Here asin has derivative at least 2/√3 above 1/2,
and at most 1.003 on [0,.07] containing w/(2d).
Use d>.909, D/d−1≥p/2.084+δ/2 and δ≤p for
the last estimates.

But δ≤p implies cos τ≤D cos γ, whence

    tan γ ≤ (D−cos θ)/sin θ.

The position at tilt θ sees T within d, so
cos θ≥(1+1.85p)/(2D). The quotient increases in θ
on [π/6,π/3] since D cos θ<1 there. Consequently

    tan γ ≤ (1+.15p)/√(3+.30p−1.85²p²)
           ≤ (1+.15p)/√(3−.29p) < (1+.21p)/√3,

where the final strict comparison follows by squaring
for 0<p<.172. This contradicts the lower bound on γ
since the derivative of tan is at least one. All other
rows use just the one-mark bound and N §4's free counts.

For two simultaneous receipts there are no incident
junctions, effective marks or assigned requests.
The two transferred singles are distinct (on one
arc their necessary tilt signs are opposite) and
free. With r ties and u free singles the requirement
is r≤u. This follows from u≥2 unless r=3. Then both
repeated participants are free, and neither can be
a transferred single by the r=3 angle comparison
of N §4 applied from either side. Thus u≥4.
The same count with one list empty is immediate.
This proves the regular account even if both paths
use opposite transfer directions. It applies also
to the possible transfer **from** a split end
described below.

## 4. Opposite ties and flanks at the split

Check the left end; the right end reflects. Let M,N
be the immediate predecessors of P,U respectively
in the polygon of active and cut endpoints. Thus
M=T,N=T′ in a vacancy; otherwise M,N are the
adjacent cut pair. Put

    x=UM,    y=PN,     X=J(T,P),     Z=J(T′,U).

Use the lists of ordinary positions on C_P (including
J if selected) and the left part of C_U. Put m₁,m₂
for the numbers of singles on these lists, m=m₁+m₂.
Keep these charges, each flank slot with capacity one:

    L₁: MB=d with PB=1,
    L₂: NW=d with UW=1,
    S₀: QB=d with PB=1.

In L₁ and S₀ the candidate B is in the P-list,
except that S₀ may also be used by B=N if y=1.
In L₂ the candidate W is a left U-single (Z sees
N at one when Z is ordinary). These are the slot
and half-arc rules of §2 and G §2. Let r count
opposite-list ties, covering all adjacency and
assigned costs here. We may overcount opposite ties,
**except** that when x=1 and y<d we omit XW if
W is a U-single or Z: this is exactly the forward
special on the unit leg TU, already covered by the S
jump since its missing leg is below d. G §2 shows
that every relevant opposite tie is on its own half,
and that all r ties here use a single common position
W of the left U-list, the one farthest toward Z.
In particular r≤2 by the circle equations at P,W.

The following inequalities are independent of marks:

    L₂ + r ≤ m₂+1,      L₁ + S₀ ≤ m₁+1                   (2)

with **one possible exception** to the second: m₁=0,
J selected and MJ=d, S₀ used.

Indeed if r=2 the shared W is a single not paying
L₂. If W=Z or pays L₂ and y≤d, then w=PW≤d gives

    cos ∠NPW ≤ (y²+w²−d²)/(2yw)
                  < (y²+1−d²)/(2y) ≤ cos ∠NPB

for every ordinary P-position B (NB≤d). Thus PW
is not between the two rays PB; all lie in the same
open semicircle about PU. This contradicts equal
separations. For y=1 with W paying L₂, N is a third
intersection of the P-unit and W-radius-d circles.
For y=1 with W=Z, use the same angular comparison
with NW=1, giving cos ∠NPW < y/2. This proves
the first assertion. For the second, X cannot
pay L₁ (when ordinary it sees M=T at one).
This gives exactly the stated exception.

**Resolving the exception.** Since MJ<MU we have
x=1. The ray UM is on the left side of UP and
strictly farther left than every ordinary U-position.
For a vacancy this is the strict arc bound at UT;
for a cut it follows as in B §3 from MN=1 and the
ordinary positions seeing N within d. Thus no tie
with J is possible, by G §2 and JM=d. For an
occupied jump no X is ordinary, so r=0.

In a vacancy a tie still counted requires X and
y∈{1,d}. Also XQ=d: the only alternative for S₀
is y=1 and NQ=d, but then X is strictly farther
from Q than N is. In fact PN=1 gives N on the
P-circle beyond X away from J (the forward step
toward N is N itself, excluded by the T disk).
The distance to Q strictly decreases from J
toward N within angle TPQ. Now if L₂+r>m₂,
the tie XW=d requires NW=1 or d: either W=Z,
or W is the sole left U-single, and pays L₂.
This contradicts G §3. Hence L₂+r≤m₂ in the
exception as well as at its occupied version.
In all cases the total in (2) fits m+2.

We will use two further rules.

* If x=1, all ties other than ones using X are
  impossible. For P-positions other than X,J use
  the strict bracket between M and W₀ at U: these
  positions see M within d and W₀ strictly within d.
  For J use strict increase from W₀ and JM≤d.
* A left U-position on the wing strictly toward T
  from UP cannot be the repeated participant of two
  opposite ties: the ray from P to it is on the
  T side of PU whereas every ray from P to the
  P-list lies on the Q side by clipping. It cannot
  bisect the two rays. All rays are acute to PU.
  This works also for a marked U-position on this
  wing. In particular if the extreme W is there,
  r≤1.

## 5. The extra debits at the split

### Vacant end

If P is marked there are no ordinary P-positions,
L₁=r=0, S₀≤1. At a retained vacancy there is no
ordinary mark or transfer toward this jump, so P
itself fits using L₂≤m₂. At E we have also S₀=0
since y≤d. There is room for P and one further
unit, for a left U mark or a transfer (their
exclusivity is checked below). Thus no extra
angle guard on an active leaf is needed.

If P is not marked, F,S are done by (2) and its
exception. Consider E, first without an incoming
transfer. No junction mark is charged to the split.
Both bounds of (2) hold without exception; indeed
x≤d and MJ<MU. If there is a left U-single mark
it excludes X,Z, blocks L₁ on singles and gives
r≤1 by the wing test of §4. Thus L₁=0 and S₀≤m₁
since y<1. This pays the mark. If there is also a
P-single mark, then L₂=0 and m₂≥1, so L₂+r≤m₂
pays that mark too.

There remains just one possible mark, at a P-single
B. This excludes X,Z and blocks L₂. For an overrun
both inequalities (2) must be sharp. Then

    m₁=1,    MB=BQ=d,    m₂=1,    r=2.

Indeed there is no other way to use m₁+1 slots
with m₁≥1; there must be an opposite position
and no Z, and both ties go to one U-single.
In particular B is the outermost P-single toward
this jump. Its marking pin Y satisfies YU=YB=d;
also UT<d by V. As in N §3 use the spare at E,
unless PT′=d and there is one special. The reciprocal and simultaneous
claims have already been handled in §3. In the exceptional case, the special must
be between B and a T′-single. Indeed the other
candidate, a U-single with a T-single, is excluded
by the N §3 acute scan past B, which needs only
the exterior position of B across T′U, the
ordinary incidences and the cyclic order of their
support arcs. Equivalently this is that proof with
its T,U,P,P′ replaced by P,U,T,T′ respectively;
the other leaf does not intervene on this jump.
The two-circle test and sign argument there then
send the one excess to the regular neighbor T,T′
as in §3. By §3 this exceptional case has a single
demand. The two split ends use different jumps.

### Receiving at the split

In the labels of §4 an incoming N §3 transfer
through a vacancy has E with X,Z absent. Distinguish
its receiving single W by support. The two lines
are N (3) after reflection, where B′ denotes the
sending single; the receiving single is closest to
this jump on its arc by the product rule:

| support of W | sender | required equalities | strict |
|---|---|---|---|
| P | B′ on N | WB′=UB′=PN=d | WM<d, UT<d |
| U | B′ on T | WB′=PB′=UT=d | WN<d, PN<d |

Here N=T′ and M=T. For a receipt on P the
receiving single W misses M strictly and is the
closest ordinary P-position toward X. Thus L₁=0.
A mark toward this jump at a U-single would force
PN<d; a mark at the P-single would have to be at
W and force a second common d-neighbor of W,U
besides B′, impossible as in N §3. Thus there
is no other charge and L₁+S₀≤1≤m₁ pays the
transfer.

On the second line W is on the left U-wing. Indeed
B′ is exterior across UN, so the ray UB′ lies beyond
UN away from UP. The radial step toward P is strictly
within d of B′ by PB′=d and UB′≤d. The whole arc
is on the inner side of UB′ as in N §3 (the exposed
B′ inserts between U,N). Thus the tie forces W
toward T from UP. Hence
L₂=0 by monotonicity, and r≤1 by §4. No P-single
can be marked toward the jump since UT=d. A U-single
mark there would have to be W, the farthest position.
If its marking pin uses P as extreme this is impossible
by the two-circle test with B′. If it uses Q, apply
H §3b (9) with Z=B′: WB′=PB′=d, QB′≤d and UB′≤1.
That proof uses only the wing, the unit-to-pivot
contact and the d-disk containing the set; in particular
it compares the rays to P,Q on the same side, each
making angle >acos(d/2) to WU, with the two tested
d rays within that cone. It does not use the sign
of δ−p. This proves the claimed exclusion. Thus
when P is unmarked, L₂+r≤1≤m₂ pays the transfer;
the marked P case was allowed above. These rules
also show that a receiver cannot be a sender along
the same jump.

### Occupied end

The κ credit pays its ordinary marks and end
reciprocal exactly as in B §3, except possibly
when both marks and the reciprocal occur. In
that event L₁=L₂=0 by opposite slot blocking,
r≤1 by the U-mark wing test, and S₀≤1.
Since m₁,m₂≥1 there is space for the extra unit.
If P is itself marked, the P-list is empty and
PN<1 since N is inactive. Thus L₁=S₀=r=0 and
L₂≤m₂, leaving space for the active mark. No
saturation at this end accompanies any such debit.

Finally suppose the strip saturated. Here x=y=1,
r=0 by §4, and L₁+L₂≤1 by O §1 applied to its
two actual inactive targets. Thus m+1 suffices
unless m=0 and L₁ or L₂ is used. With m=0, L₂
cannot be used and L₁ would require MJ=d. We
exclude this last case so that a whole spare,
in particular the required half, remains.

In the seam frame of G §2 put b₁=PM, b₂=UN.
Saturation gives (O §1)

    b₁,b₂<.52,    √3 b₁b₂<p,    p−δ=b₁²b₂².

As MU=1, MJ=d would give

    M_y = (p−δ)(H+H₀)/(2p) < .35p,      0<M_y<.32 b₁.

The latter bounds use H+H₀<2.084 and
1.042·.52/√3<.32. Also N is above PQ with
positive first coordinate: PN=1, QN≤d, and
N is J(T,P) since the two lists are singletons
with all arms. So PN points into the first quadrant.
The ray PM must point left. Indeed in cyclic order
M,P,N the turn from PM toward PN is clockwise by
acos(b₁/2)>π/3, since MN=PN=1. Were PM in the
closed first quadrant, M_y would exceed √3 b₁/2.
Thus M lies left of P. Consequently

    UM² ≥ D²−2H M_y > 1,

a contradiction. This completes the payment for
saturation.

## 6. Conclusion

The accounts are simultaneous. The two halves at U
use disjoint singles, marked contacts, flanks and
ordinary ties, with W₀ treated separately. If both
arms next to the split are occupied the ordinary
slots are still distinct even if a strip has just one
cut on its lists. Vacancy payments attach to distinct
edges of the h-cycle. A transfer is received exactly
once at its destination, with two receipts allowed
as checked in §3 or on different sides in §5.
In particular the vertices adjacent to the split
remain distinct at h=4. No pin subtraction, slot or
strip saving is needed twice.

Adding the budgets gives

    μ(d) ≤ c−o+a+2t+g+2e+2h+2+s
         = 2n−ℓ−μ(1)

by (1), as required. This proof is analytic. The
[arithmetic check](check.py) and [receipt](replay.txt)
are diagnostics for G §3 and the saturation calculation
here; run python3 -IB check.py. No formalization,
priority or general claim about arbitrary diameter
graphs is made.
