# The two-rank sum for diameter forests of arbitrary paths

Let S consist of n distinct planar sites whose entire diameter
graph, apart from isolates, is the disjoint union of h≥4 paths
of positive edge lengths t₁,…,t_h (here t counts edges, not
Euclidean distance). Define

    M = Σ (t_j−2)₊.

Thus a single diameter and a two-edge path each contribute
zero, a three-edge path contributes one, and a longer path
contributes one for each consecutive pair of nonleaf vertices.
There is no restriction on cyclic order or unit contacts.

Normalize the three greatest distinct distances as D>1>d.
Write μ for unordered multiplicities. A cut is a unit pair
of inactive sites (sites not incident to a diameter). Use the
ordinary jumps of §1. At each jump carrying cuts count their
connected components on their participating sites minus one;
let ℓ be the sum, zero in the absence of cuts.

**Theorem.** If μ(1)>n, then

    μ(1)+μ(d) ≤ 2n+M−ℓ.                                     (1)

There is no deficit restriction on (1). Equality occurs, for
example, in [2100](../top-three-path-forest-obstructions-2100/theorem.md)
with its odd H, any admissible run sizes there and third-layer
size one: ℓ=0 and μ(1)=n+M+h−1>n. For M≥2 that construction
also allows simultaneous excesses in the two ranks. We do not
claim sharpness for every path profile, or a second rare length
in all these forests.

The issue with longer paths is that adjacent windows share
both a pivot and the single-site allowances of its arc. We give
a one-directional payment for the only possible overrun. The
additional tie-free conclusion of §4 requires a smaller deficit.

### References

* [A: adjacent hinges](../adjacent-diameter-hinge-account-2146/theorem.md),
  [F: mixed fork and hinge ends](../mixed-fork-hinge-account-2154/theorem.md),
  [H: the local hinge frame](../low-deficit-diameter-single-hinge-2094/theorem.md).
* [P: high-deficit paths](../high-deficit-diameter-path-star-forests-2062/theorem.md)
  and [its local calculations](../high-deficit-diameter-path-star-forests-2062/local.md).
* [G: arbitrary forests at high deficit](../high-deficit-arbitrary-diameter-forests-2081/theorem.md)
  and [its scan](../high-deficit-arbitrary-diameter-forests-2081/scan.md).

Write p=D²−1, δ=1−d², σ=D−1, w=√(D²−1/4)−√3/2.
G gives existence of d and the stronger bound 2n−ℓ for
δ≥p. We prove (1) for δ≤p, including equality. We use only
the stated order, scan and algebraic comparisons from P and G;
in particular we do not use the high-deficit exclusion of
consecutive seam selections or the high-deficit private pools.

## 1. The windows on the full set

A vertex is active if incident to a diameter. Use P §1:
on a path v₀,…,v_t its even and odd subsequences form consecutive
opposed blocks in active polygon order, each in increasing
index order, reversing the spelling if necessary. Each other
component crosses every edge of this path. The blocks occur
in two repeats of one cyclic component order by taking a
matching transversal. An ordinary jump consists of the two
opposed gaps between successive components, with a facing
diameter at each end. A seam at pivot v_j is the side between
its two mates v_{j−1},v_{j+1}; write J_j for the junction of
their two active unit circles inside the intersection K of
the active unit disks. In particular J_j is not a point on
the unit circle at v_j. There are l=Σ(t_j−1) seams, 2h+l
active sites, and M windows of the form

    P=v_{j−1},   U=v_j,   Q=v_{j+1},   V=v_{j+2},   1≤j≤t−2.

Pair names denote distances as well as endpoint pairs. Here
and below these local vertex letters are distinct from names of
references. Use the two inward slots Q→P and U→V **at this
window only**. They count PY=d with QY=1, and its reflection.
At an interior pivot having two inward directions they point
to different neighbors. For example Q→P belongs to j, and
Q→v_{j+3} when present to j+1. A diagonal PV at d is counted
separately. Let u,χ count windows with PV=1,d respectively.

By the active scan of P §1 and matching bounds there,
D<1.084, D²≤2d², d>.909, all active sides and two-step
chords are ≤d and every seam strictly shorter than d. The
only active units are facing legs and window diagonals.
No part of these estimates uses δ≥p. At every window H §1
gives the coordinates

    Q=(0,0),    U=(D,0),      P=D(1−cos α,sin α),
    V=D(cos β,sin β),         x=PQ,   y=UV,
    0<α,β<ω=acos(D/2)<π/3.

At a seam PQ we have J_j=(cos θ₀,sin θ₀),
θ₀=asin(x/2)−α/2, with 0<θ₀<β/2. In the perpendicular
bisector frame U and J_j have respective heights
√(D²−x²/4), √(1−x²/4). Thus UJ_j≤w and any other site
Y seeing P,Q within one satisfies YJ_j<YU. For the two
possible exceptions, the other mate of Q or of P, the
two uses of H §1's inequality give VJ_j<UV and its
reflection with the other mate of P. That computation uses
only the four vertices of the corresponding window and
its diagonal ≤1. It follows that J_j is strict at every
other active disk and, if selected as a site, has precisely
the two unit partners P,Q and no inactive unit partner.
The unflanked seam of a two-edge path uses just the height
comparison. There is no claim here that J_j and J_{j+1}
cannot both be sites.

As in A §1 all active arcs C_W on the boundary of K are
positive: use these transverse seams at neighboring centers,
and the radial step toward a terminal mate for a pivot with
such a mate or a single-edge component. That step is strictly
feasible at every other disk by convexity along the diameter,
except for the other mate at the pivot, where the squared
distance is σ² plus the squared mate separation divided by D,
strictly below one. The steps and seams supply the same unit
witnesses as A §1. The arcs are connected in polygon order
with no triple contacts. In particular at a pivot Q between
two windows the entire arc on the Q-circle is clipped **between**
the two mate rays: it begins at J_j and ends at J_{j+2},
strictly past the bisector of QU,QV but strictly before QV,
by the reflected θ₀ inequality in the next window.

## 2. The scan and the ends

We give details of the transfers to avoid applying a result
about a single hinge to a longer component. Cuts cross every
diameter and sit in ordinary jumps; active sites and cut
endpoints are the strict polygon. As in A §1 write o,g,e for
the occupied jumps and the vacancies with one and zero unit
legs, c for the number of cut endpoints, and a for the missing
outer arms among four per occupied jump. Off this polygon
write s for the ordinary singles with one active unit support,
j₀ for ordinary junctions excluding seams, ε for selected
seam junctions, and i for pins (neither diameter nor unit).
Thus, with the cut staircase count of A §1,

    n    = 2h+l+c+s+j₀+ε+i,
    μ(1) = 2h+c+o−ℓ−g−2e−a+s+2j₀+2ε+u.                      (2)

For each component of at least two edges use one outer panel
at each terminal edge, and one center for each window. A single
edge keeps the usual regular account of A. At a terminal edge
QV with preceding U use the V-list and the portion of the
Q-list strictly past the bisector toward V, as in A §2; at a
fork use F's split, with its possible bisector single separately
paid. The slots V→M₀,Q→N at the ordinary jump (next polygon
sites after V,Q respectively) and V→U belong to that panel.
The slot Q→P is inward. A slot toward an immediate polygon
neighbor has capacity one: use the strict angular comparison
of P §2 on the adjacent-ray cone. For inactive unit partners
the needed cone placement follows from §1, with exactly A §2's
terminal wings; interior pivots have only the central interval,
between mate directions.

The ordinary scan of G §3 uses at most two steps on each row
out from the block of mates or cut partners. Its inputs here
are the same strict active scan, unit-scale visibility and acute
scan D²<1+d², with every vertex retained. No suppressed-leaf
step or G's high-deficit no-skipping calculation is needed.
In particular the following is the full change from A §2:
along a path the alternating single steps can have length
four. With X,Y the two single steps and Z a simultaneous step,
an external passage XYXY uses **two inward slots**. In path
order this means v_j v_{j+5}=d with

    v_j v_{j+3}=v_{j+2} v_{j+5}=1.

It offers v_{j+2}→v_j and v_{j+3}→v_{j+5}; assign the pair
to just one (or overcount with both for an upper bound). Both
require their own diagonal at one. An ordinary XYZ passage
uses just the inward slot as in A; an XZ uses the leaf seam
slot. Transpose or reverse the rows for the opposite end.
The other possibilities are internal jump pairs, diagonals
and the regular ZZ rule. This is also P §2's path scan:
on going a step beyond a diagonal both scans must pass a unit
before their first subunit. A passing use at Q→P lies strictly
past QV in the angle at Q: the next polygon vertex after V
is in that order as seen from Q, whether an active or a cut
site. A pair of an ordinary site and a polygon site uses the
slot from its outermost support toward the first subunit on
that flank. All of these tests are on actual sites and ranks.

For ordinary pairs use H §1's two-way locality check as in
A §2. It needs the two facing side witnesses across an ordinary
gap and the common diameter mate on each seam, with the strict
seam projection of §1. Thus an ordinary junction needs support
at the opposing gap; a seam junction J_j needs support at
v_j. Two open-arc singles can tie only on opposite mate lists
or across an ordinary leg. We specify the division within mate
lists in §3.

No central single is marked at a pin: each pin sees all sites
within d, so both radial steps toward mates are strictly inside
its d-disk by strict convexity, hence so is the intervening
short unit arc. A seam is strict by §1. No active pivot can
be marked either. Here is the extra check for a fully interior
pivot, using P local §3 only through (L7). A marking pin with
middle target U would require both extreme d-targets to see
both P,Q above d. The inactive possibility J_j is not tight;
by the scan the two possible active targets are the extra
mates T,V of P,Q with TQ=PV=1. Thus a terminal pivot cannot
be marked. In the interior put P,Q at (∓x/2,0), U=(0,H₀).
The targets T,V have common positive height H₀−L₀ and
opposed abscissas ±b₀, by their distances D,1 to P,Q.
The pin has height s₀=H₀−d and abscissa zero, from equal
distances to T,V and proximity to P. As in (L6),

    b₀²=L₀(2d−L₀),       4L₀s₀=p.

Since 2b₀=TV≤d and 0<L₀<H₀≤D≤√2d, L₀≤(1−√3/2)d.
But 4L₀(1+δ/p)=2d+s₀+x²/(4s₀)>2d, impossible for
δ≤p. This argument does not use the later high-deficit
part of P local §3.

The strip, pin, vacancy, regular and outer panel bounds are
now those of A §§2–4 and F §§2–4. We spell out the local
interfaces to these payments.

* A regular end still retains both its neighboring facing
  diameters simultaneously. At every other end keep the
  terminal edge, the preceding edge, and if present the one
  before it. In A §2's table this is exactly the fork or
  hinge spelling, with any further vertices **behind** P.
  The terminal leaf V has unique mate Q, and Q has exactly
  U,V. The V-arc runs from J_{j+1} to its ordinary junction;
  the outer Q-arc is unchanged from the bisector to its
  ordinary junction. Their opposite-list comparisons and
  the strict radial wing needed for an ordinary-leg single
  therefore use the same ranges as A. Specifically an
  opposite ordinary single sees Q,U,V within d and J_j
  strictly within d, so it cannot tie a central Q-position.
  The terminal flank Q→N still requires the outer half
  since NQ,NU≤d and NV≤1. At the other end of the jump
  use the same facts in the reversed or parallel spelling.
* The cut and reciprocal-cell tests use the two facing
  edges and actual cut lists, with the saturated-arm test
  using the other mate U through its subunit distance to
  the cut target. A reciprocal crosses every disjoint
  longer edge, hence cannot split a seam. Active pivot
  marks were excluded above, so no additional mark enters
  from an inner vertex. At a vacancy the two-single requests
  are still excluded at a terminal panel by the radial wing
  and the clipping at V by U. Junction marks keep A §3 and
  F §3's actual owners: prefer a pivot support, and a leaf
  owner uses only uniqueness of its own mate and of the
  opposing leaf's mate. In the pivot payment no further
  mate at U need be unique.
* For the two-sender and receipt rules of A §4, F §3
  the only sending position here is the terminal leaf
  single. A competing sender still has a terminal leaf,
  and a pivot receiver's additional mate is tested by its
  distance ≤d to the sender, who has just its named
  support. The regular EE rule and the two incident
  comparisons on a regular component are unchanged.
  A position beyond the bisector but before the terminal
  radial ray can give the independent saving of A §5 if
  its V-list and neighbor comparisons are strict. Its
  proof never uses terminality of P: a comparison target
  on the V-list cannot also have support P, and PN≤d for
  the actual polygon neighbor by the scan. The different
  panels on the same jump retain their respective marks
  and transfers. None uses an interior single allowance.

Consequently the allowances outside the window centers and
their separately counted diagonals are

    c−o+a+2i+g+2e   for strips, pins and vacancies,
    2 per regular component and 2 per terminal panel,
    one per single belonging to these accounts or to a
    separate fork bisector.

The only further offset used below is precisely A §5's
before-radial saving at a terminal panel.

## 3. Centers and the directed payment

Orient each path once from v₀ to v_t as in §1. For each
window P,U,Q,V take the half of C_Q from J_j through the
bisector toward QV, and the reflected half of C_U from
J_{j+1} through its bisector toward UP. Thus in the frame

    X(θ)=(cos θ,sin θ),      θ₀≤θ≤β/2,
    Z(φ)=(D−cos φ,sin φ),    φ₀≤φ≤α/2,

where φ₀=asin(y/2)−β/2. At a pivot shared by two windows
each ordinary single enters exactly one of the two half-lists;
assign a bisector equality once, to the earlier window. At
a terminal panel the bisector belongs to the window, not
the panel. Seam sites themselves have no single allowance.

These lists account for all remaining ordinary ties:

* A seam J_j can meet only a position supported by U=v_j.
  If that position is another seam, its index differs by
  one, and the pair belongs to the unique intermediate
  window. If it is a single, use the half-list or terminal
  panel owning that single. At the bisector both adjacent
  windows would contain the same seam point as a target;
  we use only the chosen window.
* Two singles on C_U and C_Q must be on the indicated
  halves, and not on bisectors. Indeed for a U-single the
  Q-bisector is strict by H §2: it sees Q,V within d and
  U at one. On the other side of that bisector, if there
  is another window, the arc ends at J_{j+2}, strictly
  within d from the U-single by projection from V. At a
  terminal end the ordinary junction is strict by the
  opposite-gap test (neither V nor its ordinary neighbor
  supports that U-single). Thus the intervening short arc
  is strict in its d-disk. Reflect the argument. An ordinary
  junction at a terminal jump pairs only with the opposing
  supports, already in the terminal accounts, by the same
  test.

There is at most one d-tie among the two lists of a window.
Indeed the distance X(θ)Z(φ) decreases strictly in each
variable, as in H §4. For example the argument of QZ(φ)
starts at β/2, has derivative with sign D cos φ−1, and at
ω equals ω. It is therefore ≥β/2 throughout. Reflect for
the other variable. All the pairs are subunit since these
are ordinary sites with no inactive unit partners. Thus only
the first positions could give a tie.

Reserve the **base** 3−[PV≥d] for each window, in addition
to its possible d-diagonal. A window spends at most two units
for inward slots and one for the tie. The only demand beyond
its base is therefore a single unit when PV≥d, both slots
are used and a tie occurs. If the tie involves a single,
pay this demand by one such single. These assignments are
injective since each single belongs to only one list or
terminal panel.

It remains to pay windows with a tie of the two seams:

    J=J_j,  J′=J_{j+1} selected,  JJ′=d,
    PV≥d,   both inward slots used.                          (3)

At PV=1 the reflection calculation H §4 gives

    PX(β)>J′X(β)>J′J=d.

Its only inputs are the four active sites with PV=1, the
common-mate formula and the order θ₀<β/2; it reflects J′ in
QV and compares the reflected U-distance against D=UP.
Thus the inward Q→P use would have to be past QV, whether
ordinary or passing. Its distance to J′ would exceed d by
the same bisector order, impossible since J′ has only U,V
as unit partners. This excludes PV=1 in (3).

Take PV=d. The use at Q→P is by a **single** X=X(θ),
with θ₀<θ<β. Passing is excluded and PX(β)<d by strict
convexity along QV. The terminal outer junction is past β.
For an interior Q the other endpoint J_{j+2} sees P strictly
closer than V does, by projection from V since P sees Q
and v_{j+3} within one. Neither endpoint can supply the slot.
From the two equalities PX=PV=d, H §3 gives

    sin(β+α/2)−sin(θ+α/2) = σ(D+1−x²−δ)/(2Dx),
    β−θ > σx/(2D√(1−x²/4)) ≥ θ₀.

Indeed D+1>2x²+δ by x<d; use the derivative of sine
at θ+α/2 and the secant bound for the two arcsines in θ₀ (their arguments are x/2 and
x/(2D)).
Therefore XJ′<d since θ is closer than θ₀ to the bisector.

If X belongs to this window, it is available: this window's
tie is already the seam pair. If X belongs to the next one,
it cannot be used in that window's tie. To see this, take a
position Y on C_V. Its V-ray is on the U side of VQ, starting
at VJ′ and turned no further than the clipped endpoint;
PY≤d by support order. In fact P,V are on opposite rows
and are not neighboring active supports. The rays occur in
the order VP,VQ,VJ′,VY, allowing a repeated final ray. The
same is true of Y=N with VN=1 at a terminal end by §2.
These are H §3's ray comparisons; when V has another mate,
the additional seam only clips the arc at its far end.
The ray VX is acute to VQ on the VJ′ side, since θ<β.
With ρ=VX<1,

    cos ∠PVY≥1/(2d)>ρ/(2d)=cos ∠PVX.

Thus VY precedes VX and XY≤XJ′<d. In the next window ties
involving X would need precisely such support V. If instead
X belongs to a terminal panel, this same strict comparison
gives one unspent unit by A §5 as checked in §2.

**Direction matters.** We have paid (3) using only the Q
side, never requesting both sides. The successive choices
of Q=v_{j+1} are different vertices even for consecutive
requests, and an ordinary single has just one support.
The strict comparison prevents overlap with the earlier
single-tie payments. A selected position may witness inward
slots toward both neighbors, but the slots were already
allowed separately: its single unit is used at most once.
A terminal saving touches only the panel receiving that
demand. Different paths have disjoint supports for these
singles and retain the shared-jump rules of §2. There is
no cyclic choice of directions to make at a jump, including
at the wrap of the component order.

## 4. Summation and a smaller-deficit consequence

Let r count single-edge components. Then l=h−r+M.
The two terminal panels per nonsingle component, regular
accounts, window bases, d-diagonals and all singles cost
at most

    2r+4(h−r)+3M−u−χ+χ+s = 2h+2l+M−u+s.

Adding c−o+a+2i+g+2e from §2 and using (2) gives exactly
μ(d)≤2n+M−ℓ−μ(1), proving (1).

There is a further simplification when δ≤p−2w². For each
window the geometric J,J′ satisfy JJ′<d, even without
selection. Indeed J′ lies on the Q-bisector with QJ′≤w.
For 0≤θ≤β, comparison at the two endpoints gives

    1−X(θ)J′² ≥ (p−σw²)/D > p−2w² ≥ δ,

where the strict inequality follows from w>σ. Use θ=θ₀.
Consequently **no inner tie can occur in any window** by
the same monotonicity, including for bisector equalities.
This assertion does not exclude every ordinary pair at d
or assert any extra universal saving. The proof is analytic.
