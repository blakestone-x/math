# A two-rank bound with intact arms in every occupied strip

Let n distinct planar sites have largest two distinct distances
D>1 and 1. Suppose the entire diameter graph is a matching of
f≥4 edges and isolated vertices. Write d for the third-largest
distinct distance, μ for unordered multiplicity and A for the
2f active diameter endpoints. Call a unit pair of inactive
sites a cut.

In the strict polygon H of A and all cut endpoints, active
mates are opposite in the active order. A jump is an opposite
pair of gaps in this order. A jump is occupied if cuts join
its two gaps. Use the notation of the
[occupied-strip bound](../pure-matching-all-cut-pairs-2040/theorem.md)
(here called O₀): with P,U mates and Q,V mates an occupied
jump reads

    P,X₁,…,X_b,Q,…,U,Y₁,…,Y_c,V,…,        b,c≥1.

Its **intact arms** condition is the four actual equalities

    UX₁=PY₁=VX_b=QY_c=1,

using pair names for lengths. Write ℓ for the sum, over the
occupied jumps, of the number of connected components of
their cuts on cut endpoints minus one.

**Theorem.** Suppose D+d>2 and every occupied jump has intact
arms. Then

    μ(1)>n    ⇒    μ(1)+μ(d) ≤ 2n−ℓ.

In particular D and one of the next two lengths occur at most
n times each. The occupied jumps need not be separated, and
arbitrary active unit pairs and arbitrary unsupported sites
are allowed. No assertion is made here for missing arms.

## 1. A two-unit angular bound

Put σ=D−1, p=D²−1, δ=1−d²; the
[matching barrier](../diameter-matching-circumradius-barrier-1926/theorem.md)
gives D<1.084. We have d>2−D>.916, δ<2σ−σ²<p.
In particular every point in the common d-disks about A
has at most two active contacts at d, by that barrier.

Take T=(0,0), U=(D,0) and measure tilt at each from its
ray to the other, positive upward at both. Suppose

    X=(D−cos β,−sin β),    Y=(cos α,sin α),    XY=1,
    W=(cos γ,−sin γ),

where 0<α,β,γ<π/3, TX<1, and YW≤1. If β≤γ, then

    XW < 2−D.                                              (1)

Indeed γ belongs to [β,π/3−α]. For fixed X the derivative
of XW² in γ is

    2[(D−cos β)sin γ−sin β cos γ],

so the maximum is at an endpoint. At β the distance is
|2cos β−D|<2−D since D−1<cos β<1. At the other endpoint
YW=1 and, writing w=TX<1, the angle between TX,TW is
acos(w/2)−π/3: TY lies at positive tilt, TX at negative,
and XY=1. Thus

    XW² = 1+w²/2−√3 w√(4−w²)/2,

strictly decreasing in w on (0,1), since
3(2−w²)²−w²(4−w²)=4(1−w²)(3−w²)>0.
Decrease β continuously toward zero, maintaining the first
unit pair by taking

    w=√(1+D²−2D cos β),
    α=acos(w/2)−atan(sin β/(D−cos β)).

This formula starts at the original α. It stays positive,
since X is strictly within one of (1,0) by 2cos β>σ,
and below π/2. At zero it gives α=acos(σ/2)>π/3. By
continuity stop when α+β=π/3, still with β>0. The moving
endpoint value can only have increased, since w decreased.
It now coincides with the first endpoint already bounded.
This proves (1).

Consequently, when two opposite-tilt unit pairs between
the T and U circles have one point of each pair on each
side, with the positive points on different circles, the
two **same-side** separations are <2−D, provided all four
tilt magnitudes are in (0,π/3), each point is strictly
within one of the other center, and both same-circle
separations are ≤1. Indeed at either sign start with the
smaller magnitude, using its unit partner on the opposite
side in (1), reflecting and exchanging centers as needed.
In the application to an active point Q on the U circle,
TQ≤d already.

## 2. The occupied end

Use local order

    … P … T Q … P′ … U V …,         TU=QV=PP′=D,

with the jump on the left occupied and the right vacant.
Here X immediately precedes T in H, Y immediately precedes
U. Thus

    UX=TY=XY=1.

By reflection when necessary take Q above TU. X is below
and Y above by polygon order. Write C_T,C_U for the two
closed support arcs of the intersection K of the active
unit disks, and J=J(T,Q), Z=J(U,V) for its right junctions.
As in the [no-cut proof](../low-deficit-no-cut-matching-2035/theorem.md),
called N, directions on C_T run from negative J to the
positive left endpoint, strictly between TV and TP′,
and on C_U from its negative left endpoint to positive Z
strictly between UP and UQ. The radial steps are interior;
the tilt magnitudes are below π/3. These geometric facts
do not require any restrictions on inactive pairs.

Distinguish **ordinary positions**, meaning noncut sites
on these arcs, from X,Y. By O₀ §1 any selected junction
at the occupied jump is itself a cut site, so here the
ordinary positions on C_T are its noncut open-arc singles
and possibly J; analogously at U. All ordinary positions
are within d of all inactive sites. On C_T they lie
strictly below the tilt of Y. Indeed their distances to X
are ≤d, whereas YX=1, and the direction TX has negative
tilt, so increasing tilt beyond TY only increases distance
to X. Angular comparisons are within a common open
semicircle: all inactive positions as seen at T are acute
to TU by the U disk, and likewise at U. Thus on C_U
ordinary positions have tilt strictly above that of X.
The reflected conclusions hold at the other end of any
occupied jump. In particular:

* No pair of noncut singles on the two supports of a leg
  of an occupied jump can be at d. Replace the first
  single by its corresponding cut anchor (e.g. Y on C_T)
  nearer that leg. The baseline product of
  [2029 §1](../low-deficit-no-adjacent-empty-jumps-2029/theorem.md),
  called L, strictly increases the separation, impossible
  since the other single has no cut.
* An opposite tie (distance d) between ordinary positions
  on C_T,C_U requires the minimum ordinary T tilt and
  maximum ordinary U tilt. For instance the U-position
  sees Y within d, so no T-position strictly between Y
  and another ordinary position can tie, by short-arc
  cosine comparison. There is at most one such pair.

We claim that

    XJ<d if J is a site;   YZ<d if Z is a site;
    YQ<d if UQ=1;         XV<d if TV=1.                    (2)

For UQ=1, the four points X,Y,Q,J give the two unit pairs
XY=QJ=1 from §1. The nonzero tilts of X,Y,Q,J have
the indicated signs and magnitudes below π/3; for Q
this follows from UQ=1 and TQ≤d. Each of these four
points is strictly within one of the other center by
its support or arm list, and the same holds for virtual
J by nonadjacency of U and T. Here YJ<1 even for a virtual J:
any two points on C_T are strictly on the same side of
the diameter QV. Indeed any point of K on the line QV
lies strictly between Q,V by their disks and D>1. Since
TQ≤d and TV≤1, strict convexity puts this entire open
segment strictly inside the disk at T. Thus the connected
arc C_T cannot meet that line. The same half
of the two-unit-disk lens about Q,V has diameter <1:
with Q,V=(±D/2,0), two such points have horizontal
coordinates strictly between ±D/2; compare the higher
one to the farther end, reflecting the lens if needed.
Also XQ≤1. Thus XJ,YQ<2−D. The case TV=1 reflects.

Suppose UQ≤d and J selected. Write −β,−γ for the tilts
of UX,TJ. The inequality XJ<2−D holds by (1) if β≤γ.
If γ<β, suppose XJ=d (it is ≤d by the vacant jump and
O₀'s contact list: a cut endpoint needs a support across
its own occupied gap and cannot be J). Then δ≥σ:
vary γ on [0,β]; the endpoint at zero gives
XJ²=1−2σ cos β+σ²≤1−σ since TX≤1, the endpoint
at β gives less than (2−D)², and the derivative test
above applies. The radial step R=(1,0) satisfies
RQ²≤d²−σ by interpolation on TU, so

    4 sin(γ/2) ≥ JQ²−RQ² ≥ δ+σ ≥ 2σ,

using TQ≤1. Hence sin γ≥σ√(1−σ²/4) and
(2−D)sin γ>σ sin β since .916√(1−.084²/4)>√3/2.
But direct expansion gives

    1−XJ²−(2σ−σ²)
       =2[sin γ sin β−(1−cos γ)(D−cos β)−σ(1−cos β)]
       ≥2[(2−D)sin γ−σ sin β]tan(β/2)>0,

using γ<β and 2cos β>1. This contradicts δ<2σ−σ².
Reflection proves the other assertion of (2).

## 3. The inventory and transfers

Write o for the number of occupied jumps O; call a vacant
jump F,S,E if two, one, zero of its legs are unit. Let
h,e count S,E. Denote the numbers of cut endpoints,
noncut singles, selected noncut junctions and unsupported
sites by c,s,j,t. Unsupported means no diameter or unit
contact. Only the outermost cut endpoints on a list have active
support; we allow intermediate positions without one.
The staircase and crossing count of O₀ gives

    n = 2f+c+s+j+t,
    μ(1) = c−o−ℓ+4o+2(f−o)−h−2e+s+2j
         = 2f+c+o−ℓ−h−2e+s+2j.                              (3)

Here every vacant junction site is noncut: a cut endpoint's
active supports can only be the opposite bounding vertices
of its occupied gap. The labels used in the local proofs
are lifted before identifying mates modulo f.

We aim to pay d-pairs as follows:

* c−o internal to occupied strips;
* 2t for unsupported pins, with intermediate marks and
  reciprocal edges as specified below;
* h+2e in separate vacant-jump budgets;
* 2+m at each mate pair, where m counts its noncut
  singles; summing m gives s.

We give the transfer details because deleting all cut
endpoints and simply adding a fixed cost per endpoint
would not justify this accounting.

**Polygon flanks.** Use the polygon scan and slots of O₀ §2
with active unit legs allowed at vacant jumps. All H-sites
are visible by the same mate or cut witnesses; their
long block at each pin is extended to the immediate
active neighbor instead of a cut endpoint on a vacant
side with a unit leg. A d-target in H from an H-site or
an ordinary position must immediately flank its long
block in H. Indeed the exterior-side argument of the
[cut slot bound §2](../high-deficit-pure-matching-cuts-2000/theorem.md)
uses only active mates and cut partners as side witnesses,
with their mutual and cross distances ≤1; none of the
sides of H is a diameter or unit. The acute scan needs
D²<1+d², not a deficit sign. For an ordinary position
the long block consists of its one support or consecutive
supports. For a slot T toward a neighboring H-site N
the charged pair is NW=d with TW=1; W can now be an
active unit partner. The active unit rays are the extreme
rays bounding the feasible T-arc, so the same strict
monotonicity gives capacity one including these endpoints.

Thus a d-pair from an ordinary position to H uses one
slot, at its support next to that flank. Besides legs
and pairs internal to occupied jumps, an H-pair at d
uses two slots at one mate pair. To see this, starting
from an active pin one can pass the adjacent active
endpoint of a closed list only past a unit leg on a
vacant side. From a cut pin one can pass its opposite
list only past an active unit contact. The reverse
scan gives the second slot. Explicitly in §2 notation
these positions at a mixed vertex are YQ (requiring
TY=UQ=1) and XV (requiring UX=TV=1), excluded by (2).
At OO they are the two comparisons between one cut
anchor on each side. With no incident O they are just
the two active next chords in L. These positions use
distinct intermediate mate pairs also for f=4.

The internal occupied-strip calculation in O₀ §2 is
unchanged: the extension by a vacant-side leg is on
the other side of the mate from the strip, and cannot
change an internal flank. All arms are retained, and
saturation is impossible since O₀ §1 gives δ>p/D,
whereas 2σ−σ²=p/D−σ³/D. Thus the allowance c−o
suffices, with a saving of two per simultaneous step
carrying an unsupported reciprocal edge.

**Unsupported sites.** As in N §1 mark intermediate
targets on each unsupported pin's d-circle. The pin's
disk encloses all sites and its contact span is ≤π/2.
No cut site can be marked: its cut partner is within
one of every site, giving the three-circle-contact
contradiction of O₀ §2. No active site with an inactive
unit partner can be marked either. In particular neither
active at an O-end can be marked. Any marked ordinary
position has its mate-support's opposite active endpoint
as an extreme (for a junction, both such endpoints);
this is N's middle test, since only that mate can be
farther than one from the support. The radial step of
any active support is strictly inside the marking
d-disk. On a half-arc toward O, the anchor Y or X is
within d, so no ordinary position there can be marked
or even tight, by the bracket in §2. On a half-arc
toward F or S the same holds by L's one-leg comparison.

After subtracting internal unsupported pairs once,
only reciprocal edges in that set cost extra, precisely
as in N. For these, the placement and nesting argument
of the cut slot bound §4 applies: the enclosing d-lens
forces crossings with all disjoint cuts, diameters and
units; strict exposure of the extreme targets forces
the same opposite placement, with at most one reciprocal
edge per placement. This uses only uniqueness of mates
for the diagonal-sum crossing with a disjoint diameter,
not absence of other active units. End placements in an
occupied strip are impossible by the intact arms;
simultaneous steps have the saving above. A reciprocal
in a vacancy can occur only at E, with neither leg at d,
and prevents specials there as in N: a unit support edge
crosses the reciprocal, placing both positions on the
same d-lens side when their two supports are on the same
side. This uses the enclosing d-lens, not the absence
of cuts elsewhere.

**Ordinary pairs and requests.** Use the local inventory
of L §§1–2 and N §1 on noncut sites only. More explicitly,
junction locality and the support-arc tests allow
opposite-arc ties at a vertex, and across a jump the
specials or opposite-junction pair of L. Two singles
across O are excluded by §2; across F the same full-leg
comparison as in L applies. Any pair involving a noncut
junction and a noncut single uses the opposite arcs at
the single's vertex. A pair of adjacent junctions on
opposite arcs uses their common mate pair. When both
incident jumps are vacant these are exactly the local
positions of L and N, since neither arc can contain
a cut endpoint. No such junction belongs to O. All
ordinary positions see all inactive sites within d.

For clarity, on a right vacant jump, the baseline product
allows one nearest pair per reading, between the arcs at
T,V or those at U,Q. On S with TV=1, the first reading
can involve J or Z as well as singles, the reverse
reading is only for two singles. On E either reading
can involve J or Z. Count JZ just once. Use L §2 and
N §1's payments: after its d-legs, F requests JZ if
at d, S requests a special only with its missing leg at d,
E requests all specials with both legs at d, one with
one leg at d and two specials, none otherwise. The
reverse S obstruction uses just that single jump.
An opposite junction pair may be assigned either way;
a single with a junction goes to the single's vertex.
With one d-leg and two E specials use the end not
paying a mark on the common junction if it is marked.
Two singles use L's crossing rule, at most once there.
These tests transfer because the nearest-pair product,
four-single crossing, and assignment bounds use only
positions without a cut, the active endpoints, and
for the crossing rule distances from a noncut single
to the opposite arc's sites. The latter are still ≤d,
**including the cut anchor**. Thus an assignment for
two singles cannot go to an O-end: it would force the
opposite arc unpopulated. No assignment is needed
from O itself.

**Vertex transfers.** Where both jumps are vacant,
use N §§1–5 including L's local tables exactly as there.
The basic, mark and request comparisons on this vertex
use the two vacant jumps, actual active lengths, and
positions with no cuts. At a vertex next to this one
where an O occurs, any ordinary position used in a
vacant-jump special is still noncut. In particular the
opposing-arm tests for a marked single (or an active
co-contact) need its marking disk and the vacant
junctions there; all distances between such tested
inactive sites are ≤d. A hypothetical EE overload uses
only its original left E. N §3 excludes one orientation
of its special by the exposed mark and the acute scan,
and in the other orientation transfers one unit to
the previous vertex. When that vertex is incident to
O we check the receiving cost below rather than using
N §4 there. Charge a marked junction once at the vertex
immediately left of its vacant jump in the original
cycle, as in N, including at OE. No charge from the
O side changes this convention.

## 4. Vertices next to cuts

At OO the two cut anchors bracket all ordinary positions
on each arc. No opposite pair of ordinary positions can
tie by strict comparison to the two anchors, since the
other position has no cut. There are no requests or marks
here. The two cross-strip comparisons cost two slots
each; ordinary-to-cut charges cost one each, with at most
two per single on its support. Thus if there are r
cross-strip comparisons at d, the cost is at most
r+min(4−2r,2m)≤2+m.

At a mixed vertex orient O to the left, with §2 notation.
After (2) the four possible H-flanks are

    at T: X or Q from a T-single;
    at U: Y or V from a U-single.

There is no flank from J or Z here: (2) excludes the
cut flank and the other is its own support. The noncut
lists at T,U in this paragraph include selected J,Z
respectively. At most one opposite pair among them can
tie by §2. We count any requested mixed single-junction
or two-junction pair within that allowance (even if
paid elsewhere); two-single assignments here are already
excluded. Each row's flank count is at most one plus
its number of singles.

Two observations refine these costs.

* If UQ=1, a T-single has no opposite ordinary partner
  at d: on the U-circle all ordinary positions are
  strictly between X and Q, both within d of that single.
  The reflected statement holds for TV=1.
* If UQ≤d, a T-single B paying Q cannot also pay X
  when the U-list is nonempty. Indeed B has negative
  tilt since the T radial step is strictly within d of Q.
  Put w=UB≤d, b=UQ≤d. Then

      cos ∠QUB = (b²+w²−d²)/(2bw)
                 < (b²+1−d²)/(2b) ≤ cos ∠QUX,

  since XQ≤d and b²−d²≤0. The ray UQ is above
  both rays, so UB lies strictly below UX. Any
  ordinary U-position W therefore has BW>BX, by
  the common acute tilts to UT. This excludes BX=d.
  The same applies with mates exchanged if TV≤d.

**OF.** There are no marks and the only possible
opposite tie is JZ. If this receipt occurs then
δ<p/√3 as in L. A double flank at a T-single
would be at d from X,Q, two unit neighbors of U
with XQ≤d, and analogously at U. This contradicts
L §3 (B), since the distance to the bisector center
lies in [σ,1] by the triangle inequality on TU,
and σ(√3−σ)>p/√3. Thus with a receipt the flanks
cost at most m, otherwise at most 2+m.

**OS.** Take UQ=1, TV<1. There are no marks.
An opposite tie needs J by the first observation.
In its presence the U-row flank cost is at most
its number of singles by the second observation
with mates exchanged. Otherwise the ordinary
two-row bound suffices.

**OE.** There is at most one effective mark in the
following accounting. If just one list is populated,
there is at most one mark: only the extremal position
on the right half can be tight, it requires the mate
as extreme, and two different unsupported pins are
impossible by the middle test. The row's flank bill
plus this mark fits 2+m. With neither list populated
there is nothing to pay.

Suppose both are populated. Each single pays at most
one flank by the second observation. A marked single
cannot pay even its cut flank: for example a marked
T-single B toward the right is strictly exterior across
UV and the ray UB lies below UV, by the
[strict lens comparison](../strict-lens-matching-mark-obstruction-2015/theorem.md).
Thus it lies below UX, and again BW>BX. Indeed UV precedes UP,
which
precedes UX by the arc order, and all these directions
are acute to UT, including UB, so the comparison is
strict with no wrap. Apply the same argument to the
other row.

A mark on a single with no flank pays itself from m.
At most one additional mark remains to pay. Indeed
a marked junction excludes both the opposite junction
and any marked single here (N §1 and the strict lens
comparison, since all these positions are noncut).
And if there are marked singles on both lists, each
prevents the other's active flank, by L §1 restriction 2.
Thus m covers flanks and all except at most one mark;
one opposite tie and that mark fit the remaining two.

It remains to check N's incoming transfer at OE. This
is possible only from the vacant E. There are then
no marks here: by N §3 there are no junctions, the
nearest position in one list cannot be a mark by the
second-intersection argument there, and a mark on the
other would force a leg known to equal d strictly below
d instead. These tests use only the sending mark's
disk, the participating singles and the active legs,
and the product order still holds for the noncut
positions. There is no request from that E (the
single special and the one d-leg are covered at the
jump). With both lists populated the cost is at most
m+1 from the flanks and possible opposite tie. With
only one list populated there is no opposite tie,
and the cost is again at most m+1. Thus one transfer
always fits; there can be no second transfer because
an EE sender uses only its original left jump.

## 5. Conclusion

Each OO or mixed end pays for its own directed slots
and interactions. Even an isolated occupied strip
between two vacant runs has distinct slots at its two
ends, whether the two cut anchors repeat or not.
Receipts and transfers in the vacant runs are assigned
just once, and OE is only a potential recipient, never
a sender. All arguments use the lifted cyclic order;
there is no exception at the seam or when f=4.

Summing the allowances and using (3) gives

    μ(d) ≤ c−o+2t+h+2e+2f+s = 2n−ℓ−μ(1),

proving the theorem.
