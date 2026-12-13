# Adjacent empty jumps below the radial threshold

Let n distinct planar sites have largest distinct distances D>1
and one, with third-largest distinct distance d. Suppose the
**entire** diameter graph is a matching of f≥4 edges together
with isolated vertices. A cut is a unit pair of isolated
vertices. Write μ for unordered pair multiplicity.

**Theorem.** If there is no cut and D+d>2, then

    μ(1)>n   ⇒   μ(d) ≤ n−[μ(1)−n] ≤ n−1.

Thus D and at least one of the next two distances are rare.
There is no restriction on the number or spacing of missing
unit pairs between diameter endpoints. This is not a result
for cuts or for the opposite radial regime.

The argument uses the [isolated-empty theorem](../low-deficit-no-adjacent-empty-jumps-2029/theorem.md),
here called **L**, extending its proof rather than applying its
conclusion to an enlarged class. In particular the following
proof does not require all the selected tilts at a vertex to
have one sign.

## 1. The accounts and the change at adjoining empty jumps

Put σ=D−1, p=D²−1, δ=1−d². As in L §1 and the
[matching barrier](../diameter-matching-circumradius-barrier-1926/theorem.md),
d exists, D<1.084, p<.172, d>.916, 0<δ<p, D≤√2 d,
and no point in the common d-disks of the active endpoints A
has three tight active constraints. In active cyclic order,
mates are opposite. Lift local labels before taking the
f-cycle of mate pairs:

    … P T Q … P′ U V …,    PP′=TU=QV=D,

writing pair names for lengths. The jump on the right of
vertex T,U has legs UQ,TV; the jump on the left has legs UP,TP′.
Call a jump F, S or E according as two, one or neither leg is
unit. Write h,e for the numbers of S,E steps. An EE vertex
meets two empty jumps.

For K the intersection of all unit disks at A write C_T for its
closed support arc centered at T, and

    X₁=J(P,T), X₀=J(T,Q), Z₁=J(P′,U), Z₀=J(U,V)

for the indicated junctions. Count the selected junctions,
open-arc singles and interior sites I by j,s,t. The selected
points are the sites of the given finite set. Since there are
no cuts, all inactive pairs are at most d, and every site in I
is within d of all sites. L (1) uses active order only and gives

    n=2f+j+s+t,      μ(1)=2f−h−2e+2j+s.                  (1)

As in L measure signed tilts at T from TU, at U from UT, both
positive into the half-plane of Q. The rays of C_T range from
negative X₀ to positive X₁ strictly between TV and TP′. The
rays of C_U range from negative Z₁ to positive Z₀ strictly
between UP and UQ. All these radial deviations are acute.
Each arc tilt has magnitude strictly below π/3 since the unit
position is within one of its opposite mate and D>1.

Retain the following accounts from L §§1–2.

* At T,U put m for the number of singles on C_T,C_U, and allow
  2+m for basic pairs, marks and requests paid here. Basic
  refers to active next chords, mixed flanks and the indicated
  adjacencies of L. At EE the basic list is simply the flank
  contacts to P,Q from C_T and to P′,V from C_U, the pairs
  X₁Z₀,X₀Z₁, and opposite singles. There is no active next
  chord by strict active order and the two empty jumps.
* Allow h+2e for the jumps themselves, including reciprocal
  edges as below. Each jump pays its subunit legs at d and
  its listed special pairs as far as its allowance goes.
  F requests its opposite junction pair if at d. S requests
  one special only if its subunit leg and that special are at d.
  An E with b legs at d requests all specials for b=2, one
  for b=1 with two specials, none otherwise. There are at most
  two specials at E, and two require one common junction.
  At the right jump the E readings are between C_T and C_V
  (singles or X₀,Z₀ respectively) and between C_Q and C_U
  (singles or X₀,Z₀ respectively). A common pair counts once.
  On each leg the two-arc product is strictly decreasing in
  angular deviations from that baseline, so actual ties can
  only use the positions nearest that jump in both lists.
* Use precisely L §2's assignments. With two junctions use
  either vertex, with one use the vertex of the participating
  single; when b=1 and two specials, prefer the end not paying
  a mark on that junction. With two singles choose the one
  across the other d-leg from the two supporting centers.
  This last assignment requires the opposite list to be empty
  and all selected tilts of the participating arc strictly
  outward, i.e. away from that jump. In particular the same
  vertex cannot receive two such assignments.

These lists use only active order,
[junction locality](../matching-junction-locality-1963/theorem.md),
the local leg comparisons, absence of cuts and the one-jump
crossing test. L explicitly allows us to avoid any distance
bound for pairs of arbitrary virtual points of K.

For pairs incident to I use 2t plus marks as in L §1. In detail,
for Y in I with more than two contacts at d, mark its intermediate
neighbors between the two extremes on their arc of width ≤π/2.
Every such neighbor is strictly exposed by the enclosing d-disk.
Subtract the internal d-edges of I once after summing degrees.
Thus marks lying in I cost nothing extra except a reciprocal
edge, charged to its own E, where neither leg is at d and
no special occurs. At most one reciprocal can occur at any
one E. This is the d-lens crossing and nesting argument of
[the separated proof §4](../separated-double-missing-jumps-1981/theorem.md)
as used in L; it needs no adjacent unit leg.

There is one change to the contact account. At EE a d-neighbor
of a point of I on C_T can occur on **either** side, but still
only at the most extreme selected tilt on that side, over all
such contacts. Indeed the radial unit step on TU is strictly
inside the d-disk about Y, and this disk cuts a short arc.
On each nonempty jump its junction is strictly inside by the
one-leg comparison of L; the possible contacts lie toward E
only. The same rules hold for C_U.

A boundary mark B on C_T requires U among the extremes at Y;
an active mark U requires both extremes unit to T. These are
exactly the comparison-at-T tests in L and still apply. At EE,
an active U-mark needs two boundary contacts on C_T (one on
each side) since T has no active unit partner; it forces C_U
empty by the same mark comparison. On each side there is room
for only one mark on C_T including any active U-mark using
that co-contact B: YB=YU=d, a second common site in I is
impossible by the two-circle separation, and at Y one of B,U
must be extreme. Thus an active U-mark at EE uses both sides
and cannot coexist with any other mark there. Assign each
marked junction to the vertex immediately **left** of its
jump in the original cycle, once only. Throughout we use the
two further restrictions in L §1:

* A marked single toward a jump excludes both junctions there
  and makes the corresponding leg strictly below d. For example
  a positive marked T-single forces UP<d and X₁,Z₁ absent
  by the [strict lens lemma](../strict-lens-matching-mark-obstruction-2015/theorem.md).
  This also applies to a co-contact single of an active mark.
  A marked junction excludes the opposite junction.
* A positive marked position on C_T suppresses the P′ flank of
  every U-single. This is the reflected exterior visibility
  comparison of L §1, and uses only the marked position being
  exterior across P′U, the ray order and the incident legs
  being at most one. All reflections apply.

The basic, mark and request bounds (C) of L §§4–6 therefore
hold at every non-EE vertex: those tests need the two local
jump types only, not the types at their other ends. In particular
the EF rule for b=1 remains consistent even when the marked
junction is paid at an EE neighbor. At EE with at most one
populated arc each single costs at most one flank and no
junction costs a flank: the radial step from T toward U lies
strictly inside both d-disks at P,Q, so only positive tilt
can charge P, only negative tilt Q, and X₁ cannot charge Q
nor X₀ charge P. Interchange mates for the other arc.
There are at most two marks. A request here can only be for
two singles and then all positions are strictly on one side,
so there can be at most one mark. Thus 2+m suffices in this
case too.

## 2. A finite EE table

Suppose both lists at EE are populated. There are no active
marks, and no crossing assignment for two singles. Put r equal
to the number of **all** pairs at d between the two lists on
C_T,C_U. This upper-bounds the adjacencies plus requests paid
here, because a special with a single is assigned only at the
single's vertex, and a two-junction request is also between
these lists. A pair already paid at a jump or elsewhere can
be overcounted, never lost.

Call a mark **effective** if charged here and it is a junction
or a single paying a flank. Other marked singles spend their own
one unit from m. Call a single **free** if it is unmarked and
pays no flank. With k effective marks and u free singles the
required inequality is implied by

    r + k ≤ 2 + u.                                    (2)

In fact the flanks plus the paid marks cost exactly m+k−u,
since every single pays at most one flank and no junction
pays one. This definition does not discard an assigned single:
its pair with the opposing junction is still in r.

Left marks are at the positive maximum of C_T or the negative
minimum of C_U; right marks at the negative minimum of C_T or
the positive maximum of C_U. These four corners refer to
positions of the entire selected lists. There is at most one
effective mark per side. On either side a marked junction
excludes the opposite junction and any marked single on that
side by the strict lens lemma. Two marked singles toward the
same side suppress each other's possible flanks by the exterior
comparison, so neither is effective. In particular k≤2, and k=2
requires a marked **single** paying its flank on the left by
the convention for junctions.

### Polarity of a tie

A tie here means a cross-list pair XW=d with X on C_T and W
on C_U. Both positions are extreme on their respective lists,
by strict comparison with the larger endpoint distance on
the opposite circle: relevant directions are in the same
open semicircle. In particular there are at most two
participants per list. On the strictly convex boundary of K
the two lists occur in reverse tilt order relative to one
another. Two disjoint ties must cross (all four positions are
within d of one another). Hence if both lists supply two
participants, the disjoint combination is

    (maximum T, minimum U),     (minimum T, maximum U).

The other diagonal combination is impossible, so r≤3.

Here is the sign table. A condition on a single refers to the
flank it actually pays, and an endpoint condition applies whether
marked or not.

| tied position | sign | required partner |
|---|---|---|
| X₁ or T-single paying P | + | minimum U |
| X₀ or T-single paying Q | − | maximum U |
| Z₁ or U-single paying P′ | − | maximum T |
| Z₀ or U-single paying V | + | minimum T |

For the first row write w=UX≤d and b=UP≤d. Then WP≤d and

    cos ∠PUX ≤ (b²+w²−d²)/(2bw)
                 < (b²+1−d²)/(2b) ≤ cos ∠PUW.

Since UX has positive tilt and UP precedes the U-arc, UX is
strictly beyond UW from UP. Any smaller U-tilt would make
distance to X greater than d. The other rows are reflections.
Also a marked T-single of positive sign must use the minimum
U-tilt even without a flank: UX lies beyond the ray UP′ on
the exterior side of P′U, hence beyond UQ and the whole
U-arc. This is the side comparison of the strict lens lemma.
Again reflect for the other three corners.

Consequently **any participant with two ties is a free single**.
This includes mixed signs and repeated ties to junctions.

### Counting the exceptional positions

For two disjoint ties one more fact is useful. Each effective
mark forces a distinct free single in the opposite list.
For example let the mark be the positive T-maximum. It
participates since both lists have two participants, and its
mate in the disjoint combination is the U-minimum. This cannot
be Z₁ because of the mark, nor Z₀ since there are two distinct
participants. It cannot pay P′ by exterior suppression, nor V
since that would require a tie to the T-minimum. It cannot be
marked on the left by the one-effective-mark argument (a
second single mark here would nullify the first, and a
junction mark precludes a single mark). Nor is this U-minimum
a positive U-maximum. So it is free. Reflection gives the
remaining rows; the map along the two disjoint pairs is
injective on their four endpoints.

The exhaustive account is therefore

| r | incidence | lower bound on u | possible excess over 2+m |
|---|---|---|---|
| 0 | — | 0 | none |
| 1 | one pair | 0 | one only if k=2 |
| 2 | disjoint | k | none |
| 2 | common participant | 1 (the repeated participant) | one only if k=2 |
| 3 | three of four cells | 2 (one repeated participant per list) | one only if k=2 |

These are upper bounds, not assertions of realizability.
This table permits us to work with the overcount in r.
Excess is at most one unit and requires an effective left
single X. By interchanging mates in the three consecutive
pairs if necessary (leaving left and right unchanged), take
X on C_T at positive maximum with XP=d.

## 3. Moving an excess

At a vertex with excess take X as above. For the marking
site Y in I,

    YU=YX=d,      UP<d,      X₁,Z₁ absent.

Thus the left E has a spare from its two units unless TP′=d
and there is exactly one special; a reciprocal instead costs
only one. There is no request assigned from this E.

The special cannot be between a U-single W and a P-single Z.
Indeed Z,X,W lie in that cyclic order on the strictly convex
boundary of K, with the orientation of A. But U,X,W have the
opposite orientation: X is exterior across P′U and at U the
ray UX lies beyond UP′, with UW on the inner side of UX.
Hence at W the two rays WU and WZ flank WX. More explicitly
the turns WZ to WX and WU to WX are of opposite signs;
both WZ and WX make acute angles to WU since UZ,UX≤d<1=WU.
Thus WX intervenes strictly in that acute sector. The
[acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md)
past X (visible via its enclosing d-disk) gives WZ<WX≤d.

Consequently the only special in the no-spare case is

    XB=d,     B a P′-single.

Here X is the nearest selected position to the jump on C_T.
We have BU<d: otherwise B and Y are two solutions of the
d-circle equations at U,X, separated by √(4d²−UX²)>1.
Likewise B cannot be an intermediate boundary mark or a
co-contact for a marked active P: a site Y′ in I with
Y′B=Y′P=d would be the second solution besides X at B,P.

At P′, the direction P′B is strictly toward T from P′P.
Indeed X is exterior across P′U and strictly exposed in the
polygon augmented by X. The ray P′X is beyond P′U on the
side of P′P opposite P′T; it is acute to P′P since XP=d<D.
The whole P′-arc is on the polygon side of this ray and its
radial step toward P is strictly within d of X since XP=d,
XP′≤d. To reach d on that arc one must therefore go toward
T past the radial direction, by strict angular comparison.
The arc order gives the same conclusion after reflection.

Pass the one unit to the vertex P,P′. To check the recipient,
**reverse** cyclic direction and relabel afresh:

    new T,U,P,P′  =  old P′,P,U,T.

Keep the letters B,X for the same actual sites. Now the incoming
jump is on the left. We have

    BT=1,     BX=UX=d,    TX≤d,
    BP<d,     TP′=d,      UP<d.                         (3)

B is the positive maximum selected tilt on C_T, by the sign
just proved and the baseline product. Neither incoming junction
is present. No active mark occurs here: an active T-mark
requires C_T empty, and an active U-mark requires a boundary
co-contact toward this jump (two such co-contacts, one from
each side, if the other jump is also E). This would have to be
B, already excluded. A real boundary mark toward the incoming
jump cannot occur on C_T for the same reason, nor on C_U since
a single there would force TP′<d by the strict lens lemma.
The other side, now on the right, was originally the **left**:
no junction mark there is charged here.

### A lower angle bound for the receipt

Let w=UB≤d. Then γ=∠TUB is strictly greater than π/6.
In fact χ=∠TUX≤acos(D/(2d)) by (3), since

    cos χ=(D²+d²−TX²)/(2Dd) ≥ D/(2d).

But ∠BUX=acos(w/(2d)). If γ≤π/6 then by the triangle
inequality for angles and the cosine subtraction formula,

    D ≤ √3 w/2 + √(d²−w²/4).

Here acos(w/(2d))≥π/3, so subtracting π/6 leaves a positive
angle. The unit side BT instead gives

    D = w cos γ + √(1−w² sin²γ)
      ≥ √3 w/2 + √(1−w²/4),

a contradiction. The minus root is at most w≤d<1<D.

If B ties two U-positions, their signed tilts have average
γ, since UB has positive tilt and the two angles to UB are
equal, each below π. Both tilts are strictly positive: even
at γ=π/6 the larger tilt is strictly less than π/3.

## 4. Paying the transferred unit

### EE recipient in the new labels

B is free: BP<d, its positive tilt excludes BQ=d, and no
mark is possible at B. If C_U is empty, there is at most
one additional mark and at most one assignment (both from
the other jump). Thus m−1 flank charges, these two and the
incoming unit fit. Suppose both lists are populated. Keep
the same r including any assignment and the same u including
B. At most one effective mark remains (k≤1), necessarily a
single on the right. We need

    r + k + 1 ≤ 2 + u.                                  (4)

The following checks cover all rows:

* For r≤1, u≥1 suffices. For r=2 and k=0 it also suffices.
* For r=2 disjoint with an effective mark, that mark forces
  a free partner by §2, distinct from B. Indeed a T-mark
  forces a U-partner, and a positive U-mark forces the
  T-minimum whereas B is the maximum on a list with two
  distinct participants.
* For r=2 sharing a participant, that participant is free.
  If it is B and k=1, both U-participants have positive
  tilts by §3. The lesser cannot be a junction since it is
  positive but not the maximum. It cannot be marked since
  a positive mark on C_U must be the maximum. Nor can it
  pay P′ by sign, or V since the larger tilt would give a
  strictly larger distance to V. Thus another free single
  exists.
* For r=3 there are two free repeated participants, neither
  equal to B. To verify this last assertion, suppose the
  T-maximum B were repeated. The U-maximum W would be
  positive by §3, and BW=d. Write α,β for the positive
  tilts of TB,UW, and γ,τ for those of UB,TW respectively.
  Since B has smaller-tilt alternatives on C_T and W has
  them on C_U, comparison of BW with these alternatives
  gives γ<β and τ<α. For example the angular distance
  of UW to UB must be at least that of the smaller tilt,
  hence γ is at most their average. But γ>α and τ>β by
  the sine law in the two triangles with base TU: the
  new angles are opposite unit sides, the old ones opposite
  strictly subunit sides, and all four angles are acute.
  This contradiction proves u≥3.

This proves (4), with the unit counted once.

### EF recipient

Only B's arc and its opposite at this vertex matter. There
are no real marks or incoming-jump requests here. By the
[separated proof §2](../separated-double-missing-jumps-1981/theorem.md)
the basic cost is at most m+1, enough unless the full jump
assigns a receipt too. Then both arcs are populated, there
is at most one basic adjacency and it must be opposite singles
since the full junction pair precludes the other adjacencies.
It uses B if it occurs: the single on C_U is within d of V,
and TV=1, so comparison at T puts that single's direction
strictly below the tied T-tilt, forcing the maximum T-tilt B.
Then B cannot pay Q, because a tie BW=BQ=d would give (B)
of L §3 using center U, the two unit neighbors W,Q at
separation ≤d, and the point B. This contradicts δ<p/√3
from the full receipt. It already misses P. Each other
single pays at most one flank and junction flanks are absent
by opposite occupancy. Hence basic cost is at most m,
sufficient for both the receipt and the transfer.

### ES recipient

Reorient once more to match L §§5–6: E now on the **right**,
S on the left with TP′=1, UP≤d, choosing mates accordingly.
The transferred single B is either the negative T-minimum,
with BQ<d, or the positive U-maximum, with BV<d. The right
junctions X₀,Z₀ are absent, there is no right assignment
and there are no real marks.

If only C_T is populated the flanks cost at most m, leaving
room for the transfer and an S assignment. If only C_U is
populated the two flanks fit with the transfer since m≥1,
and S cannot assign here: its two-single crossing at this
vertex would require a T-single.

With both arcs populated basic cost is at most m+1 by L §5.
If S assigns, UP=d and X′Z₁=d for X′ a T-single or X₁.
Then there is at most one basic adjacency (Z₁ is selected)
and it must have the form X″W with X″ a T-single and W a
U-single. Indeed X₁W loses to Z₁ by the product on UP.
It suffices to save one flank in the presence of that tie.

If B is on C_T then BP<d by negative tilt and UP≤d, so B
itself supplies the saving. Otherwise W=B: only a U-extreme
can tie, and Z₁ is the other extreme. Suppose every single
pays. Then BP′=d since BV<d, so BX″=BP′=d gives (B) of
L §3. Meanwhile X″ cannot pay P: that would put UX″ beyond
UB by the strict cosine comparison of L §5 (its tilt would
be positive), so X″Z₁>X″B=d. Thus X″Q=d. The position
X′ is distinct from X″, since X″Z₁=X″B=d would force
the direction UX″ to bisect these two U-tilts and in
particular be strictly above the tilt of UZ₁. This is
excluded for X″Q=d by inequality (D) and the argument
following it in L §5. Therefore X′P≥d by strict flank
monotonicity: a distinct paying single cannot also pay
Q, and X₁P=1. The equality X′Z₁=d now gives (A) of L §3,
contrary to (B). This proves the saving and completes all
recipient cases.

## 5. Cyclic accounting

Only an EE vertex with one unit of real excess uses its own
original left jump, and at most one vertex can use that jump
this way. Either its spare suffices or a unit is transferred
to the preceding vertex. A recipient can receive from only
its original right neighbor. Section 4 shows it pays its
entire bill including the transfer and cannot have been a
sender, so there is no propagation or cyclic debt. The local
reversal was used only for checking the bill: it never changes
the charged end of a marked junction. All calculations use
the active order modulo 2f before mates are identified,
and apply at the seam and for f=4.

Summing the vertex bounds, interior account and jump allowances,

    μ(d) ≤ 2f+s+2t+h+2e = n−[μ(1)−n]

by (1). This proves the theorem.
