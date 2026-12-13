# Isolated empty jumps in the high-deficit regime

Let the two largest distinct distances of n distinct planar
points be D>1 and 1. Suppose the entire diameter graph is a
matching of f≥4 edges and isolated sites. Denote the 2f
active endpoints by A in cyclic order, with each site paired
to its opposite. A jump joins consecutive mate pairs T,U and
Q,V, where T,Q are consecutive in A with respective mates
U,V. Its unordered legs are UQ and TV, writing pair names
for lengths. Classify a jump as full, single or empty when
two, one or neither of these legs have length one.

**Theorem.** Suppose no pair outside A has length one, and
no two empty jumps are consecutive on the f-cycle. Write
d for the third-largest distinct length. Assume

    δ=1−d² ≥ p=D²−1.

If the unit length occurs on more than n unordered pairs then
d occurs on at most n−1. In particular two lengths are rare,
including D.

Unlike the [full-flanks case](../isolated-empty-jumps-mixed-runs-1982/theorem.md), this
allows empty jumps next to single jumps on either or both
sides, and arbitrary intervening runs, including the cyclic
pattern alternating empty and single. The price is the stated
inequality. No claim is made here with consecutive empty jumps
or with a unit pair among the inactive sites.

## 1. Accounts and transfers

Apply the [circumradius barrier](../diameter-matching-circumradius-barrier-1926/theorem.md):
d exists, D<1.084 and d≥D/√2. Active order also gives
strict decrease from a mate on either active chain. Use K
for the intersection of the unit disks about A, with closed
positive arcs C_T supported by T and their junctions J(T,Q)
in cyclic order. Count j selected junctions, s singles (sites
on open arcs), and t sites I in the interior of K, counting
only sites of the finite set. An arc is populated if it
contains a site including either endpoint. Put a=2f and
write e,h for the numbers of empty and single jumps.

Throughout assume μ(1)>n, with μ denoting pair multiplicity.
All inactive pairs have distance at most d; every member of
I is within d of every site. Thus

    n=a+j+s+t,   μ(1)=a−2e−h+2j+s,    j≥t+2e+h+1.          (1)

A vertex of the f-cycle is a pair T,U governing C_T,C_U.
Write P,T,Q and P',U,V in active order (P,P' mates), and

    X₁=J(P,T),   X₀=J(T,Q),   Z₁=J(P',U),   Z₀=J(U,V).

Orientations and prime labels are local: use the lift of the
active cyclic order modulo 2f before identifying mates. At
T measure signed tilt from TU, positive toward the side of
Q, and at U from UT, positive into that same half-plane.
All arc rays at T are strictly between TV and TP' and
all at U strictly between UP and UQ. The T-arc runs from
negative X₀ to positive X₁, the U-arc from negative Z₁
to positive Z₀. All deviations from the radial directions
are acute, and distance to P on C_T strictly increases with
tilt, to Q strictly decreases. Use the reflected statements
on C_U. These are the local angles in the
[one-empty proof](../one-double-missing-diameter-jump-1972/theorem.md);
only the four incident legs being at most one is needed for
these order statements.

A center T is bad on the left when UP<1, on the right when
UQ<1, good if neither. Apply the same terminology at U. At
each vertex give 2+S units for S singles on its two arcs.
Use the following **basic** d-pairs:

* P'Q and VP, and active flanks to P,Q of C_T or to P',V
  of C_U;
* X₁Z₀ and X₀Z₁;
* a T-single with Z₁ if T is bad only on the right, and
  all reflected and mate versions;
* a T-single with a U-single if both centers are bad.

Call the last three items adjacencies. In addition, a jump
charges its missing legs if at d and its **special** group:

* single jump TV=1, UQ<1: forward between a T-single or X₀
  and a V-single or Z₀; reverse between a U-single and a
  Q-single;
* empty jump: the union of the same forward group and the
  corresponding group between a Q-single or X₀ and a
  U-single or Z₀.

Include all relabelings. A full jump's opposite junction
receipt is impossible since it would give δ<p/√3 by the
[full-jump estimate](../separated-missing-cross-legs-1939/theorem.md).
The same estimate excludes two singles across a full leg:
it uses the full trapezoid and the two singles being within
d of all other active sites besides their supports. A good
single has no boundary d-neighbor by comparison with the two
unit rays at its mate. As in the full-flanks inventory,
[junction locality](../matching-junction-locality-1963/theorem.md)
therefore makes these lists exhaustive outside I. It bounds
the active flanks and allows at a T-single only Z₀,Z₁ and
singles on the arcs at P',U,V. For example, a T-single
with Z₀ is special if UQ<1 and otherwise requires left-only
badness and is basic. All pairs are counted once, including
for f=4 where the offset f−2 has a unique middle mate pair.

Use also the two-baseline product of the
[run proof](../arbitrary-single-leg-gap-runs-1955/theorem.md).
For either leg of length b≤1, distances between its support
arcs strictly decrease in each angular deviation from the
leg (the arcs on the common side have deviations between
0 and acos(b/2)). Thus a d-pair requires both selected
positions nearest the jump. This applies to either leg
independently. Each reading costs at most one; if neither
junction is selected the two readings cannot coexist, by
noncrossing of the proposed disjoint diameters of the four
singles. At an empty jump both junctions cannot be selected:
their separation exceeds one by junction locality and δ≥p.
Thus two specials at an empty jump require one junction and
a participating single at each end. None of this assumes diam(K)<1.

### Interior account

Use 2t plus marks as in §2 of the full-flanks proof:
at each Y in I with more than two d-neighbors take as marks
the intermediate neighbors between extremes L,R on their
arc of width at most π/2. Every such neighbor is a strict
hull vertex by the d-disk at Y. For an intermediate B,

    W≠Y, WB≥max(WL,WR)   ⇒   WL,WR>d,

by the dot-product calculation there. An edge within I is
subtracted once from the degree sum, so costs nothing beyond
2t unless reciprocal (both ends mark one another). At most
one reciprocal edge belongs to any given empty jump and then
neither leg is at d and no special occurs. This is the
crossing/nesting argument of §4 of the
[separated proof](../separated-double-missing-jumps-1981/theorem.md):
an I–I d-edge gives a d-lens, every disjoint edge at least d
crosses it, and the reciprocal extremes in the two opposite
active gaps bar a second reciprocal. No neighboring unit is
used there.

Call a vertex touched if it meets an empty jump, ordinary
otherwise. A boundary d-contact to I occurs only on the
side of an empty jump, since the junction on any other side
is strictly within d by the [one-leg comparison](../one-missing-cross-leg-1932/theorem.md),
and each radial unit step is strictly within d by strict
convexity on a diameter. Each touched arc has just one empty
side. The contact if present is the selected site nearest
that end, by the short arc cut by the d-disk at Y. A mark
on C_T requires U as an extreme: in its absence both extremes
would be unit to T by the mark comparison, impossible on two
distinct circles. Thus X₀ marked requires U,V as extremes.
This conditional comparison does not assert that TU≤1.

If active U is marked then TL=TR=1 by the mark comparison.
At an ordinary vertex L,R must both be active. At a touched
one at most one is active; since just one possible boundary
contact occurs on C_T the two extremes must be that contact
and one active unit neighbor of T. As in §4 of the separated
proof, the arc C_U must then be empty (a site on it would
be farther than d from the boundary extreme). Associate this
mark to C_T. Together with the boundary marks this costs at
most one per touched arc, counting each marked junction at
just one of its supports: both types require YU=YX=d for the
unique candidate X on C_T. Two such centers Y in I would
be separated by √(4d²−UX²)>1, impossible. At a given Y one
of U,X has to be extreme.

## 2. Outward assignments

At a single jump TV=1,UQ<1 give one unit of extra budget.
A reverse special is impossible. Indeed the radial unit
step B at Q toward V satisfies

    1−TB² = [p−(D−1)TQ²]/D < p ≤ δ.

A Q-single W is within d of T, so tilted strictly **away**
from QU beyond QV: T and U lie on opposite sides of QV,
and moving toward T decreases the distance to T. For a
U-single X, both XQ and XV are ≤d, hence XB<d by strict
convexity along QV. The product comparison from QU now
gives XW<XB, as asserted. This argument applies however
the adjacent jumps are marked.

An extra unit beyond the single jump's own unit is needed
only for UQ=d and a forward special. At each empty jump
give two extra units. These cover the reciprocal case.
Otherwise let b count its legs at d. Expenses over two
require b=2 with one or two specials or b=1 with two.
For b=2 charge a further unit for each special, for b=1
and two specials charge one for either one of the two.

Every further charge has a participating outward single
at one of the ends. To specify this, take the reading
between C_T and C_V (otherwise interchange the roles).
Then outward at T means strictly positive tilt, away
from the baseline TV beyond TU. At V use the reflected
definition. The participating sites occupy the positions
nearest this jump, so if a participant is outward, every
selected site of its arc is strictly tilted that way.

If X₀ participates then the radial unit step at V
toward Q is farther than d from X₀, by the same formula
as for B above with QX₀=1. Thus the participant at V
is outward by product monotonicity. Likewise for Z₀.
In the remaining case the participants X,Z are singles
and UQ=d, both for a single and for an empty jump.
If neither is outward, X and Z lie strictly on the TV
side of the line UQ. In fact at T the unit arc between
the directions TV and TU cannot meet UQ: the segment
from U toward Q and beyond (excluding U) lies on the
Q side of TU, and U and the extension past U away from
Q are outside T's disk by TU=D>TQ. The unit point on
TU is on T's side of UQ. Reflect for V. But X,Z,U,Q
have all six distances ≤d by single support and the
no-cut condition; their diameters XZ and UQ must cross.
This contradiction proves the assertion also when the
baseline TV is subunit.

An assigned outward participant X on C_T requires T
twice bad: if UP=1 then the radial step from T toward U
is farther than d from P by the same deficit formula, so
XP>d by positive tilt. Also UQ<1 by this reading. Thus
no vertex with a full jump receives such a charge.
When there are two charges at an empty jump, one junction
participates against two singles, so they go to distinct
ends. At any vertex only one center can be twice bad
because the two jumps cannot both be empty. And the same
center cannot supply outward participants for both jumps:
all selected positions of that arc would need opposite
strict tilts. Hence no vertex is assigned twice.

## 3. Vertices already covered by local estimates

For an ordinary vertex, use the basic table of the run proof:
cost ≤2+S, and ≤1+S with a bad single. Its estimates use
only the two incident jumps and actual inactive pairs ≤d.
An active mark here can occur only when δ>3p, by the
circumradius barrier. The [three-contact theorem and high-deficit account](../all-single-leg-gap-patterns-1958/theorem.md)
then apply as in §3 of the full-flanks proof: both extremes
are active, so consecutive in A with the marked good center
between them. There are no consecutive full jumps in that
regime. At an ordinary vertex with one single jump the
projection estimate there pays the mark (no outward
assignment can occur). At one with two single jumps a
marked good center forces its own arc empty and leaves
at least two basic spares, paying a mark and even an
outward assignment. With no mark the bad-single spare
always pays any outward assignment.

At a touched vertex with the other jump full use the basic
table plus marks from §§4–6 of the separated proof, in
the no-receipt case. No outward assignment occurs here.
As explained in §4 of the full-flanks proof the table
transfers also when δ>3p, with the only needed repair that
simultaneous X₀P=X₁Q=d is impossible when the opposite
arc is empty. That repair uses the local full trapezoid,
the subunit leg on the empty side, PQ≤d and X₀P≤d,
not the status of any other jump. The mark argument
uses the actual contact and co-contact conditions
verified above. This gives 2+S including marks.

## 4. An empty jump next to a single jump

Orient the empty jump on the right and interchange mates
if necessary so that

    UP≤d,   TP'=1,   UQ≤d,   TV≤d.

Thus T is twice bad and U once bad. Neither active next
chord occurs, by comparison with UQ,TV. A T-single can
contribute at most one active flank even if the opposite
arc is empty: the radial step is strictly within d of
both P,Q by convexity, so a positive single can charge
only P, a negative single only Q. Neither X₀ nor X₁
can charge an active flank here by the same comparison.
Every U-single has **positive** tilt since the U radial
step toward T is farther than d from P' by TP'=1 and
δ≥p. With both arcs populated, junction flanks are absent
and a U-single cannot charge both active flanks, by the
[mixed comparisons](../two-adjacent-single-leg-gaps-1946/theorem.md)
using TP'=1, TV≤d, P'V≤d; any would force two selected
inactive sites farther apart than d.

### At most one populated arc

If only C_T is populated, its flanks cost at most S and
there is at most one mark, leaving room even for an outward
assignment. If only C_U is populated, there is no outward
assignment and again at most one mark. The two possible
flanks suffice for S≥1. For S=0 we show Z₁V=Z₀P'=d
is impossible, leaving room for the mark as well.

Set w=TZ₁≤d, r=TZ₀≤d, v=TV≤d, η=∠P'TV. Then
γ=∠P'TZ₁=acos(w/2)>π/3 and η<π/2 by P'V≤d<1.
Since TV,TZ₁ lie on the same side of TU, Z₁V=d gives
|γ−η|≥acos(w/(2d))≥π/3, hence γ>η and

    η ≤ asin(w/(2d))−asin(w/2) ≤ (1−d)/√3

by the derivative through 1/2. But VZ₀=1 and Z₀P'=d
give, by the triangle inequality for angles and cosine's
unit Lipschitz bound in radians,

    η ≥ cos ∠P'TZ₀ − cos ∠VTZ₀
      = [vδ+(1−v)(1+v−r²)]/(2rv)
      ≥ δ/(2d) > (1−d)/√3.

### Both arcs populated: the basic bound

The only basic adjacencies are X₀Z₁, X₁Z₀, a U-single
with X₁ and opposite singles. If X₀Z₁=d, Z₁ must be the
only U-arc site by product monotonicity on the leg UQ.
There is then only one adjacency. Otherwise each adjacency
has the form XW with X a T-single or X₁, W a U-single
or Z₀. Write α,β for the tilts of TX,UW and γ,τ for
those of UX,TW. Since WP'≤d=XW, comparison at T gives

    τ ≥ (α+tilt(TP'))/2 > α.

Thus X must be the unique minimum selected T-tilt,
otherwise W would have a longer pair. At most two W
can tie, by the two circles at U,X.

In any two such ties γ must bisect the two distinct
β angles, using acuteness to UT. Both β are positive,
so γ>0, hence α>0. We record a useful strict gate valid
also if one tie is a special XZ₀. Put b=UP and w=UX<1.
If XP≥d then, for either tied W,

    cos ∠PUX ≤ (b²+w²−d²)/(2bw)
               < (b²+1−d²)/(2b) ≤ cos ∠PUW,

by b≤d and WP≤d. Thus UX must be beyond both rays UW
since UP has negative tilt, contradicting bisection.
Consequently X is a single with no flank charge. This
pays the second adjacency. The basic cost is at most S+1
before marks, and at most S except for possible adjacency
excess as just described.

### Marks with both arcs populated

All marks at this vertex are boundary marks. A marked
T-site is X₀ or a negatively tilted single; a marked U-site
is Z₀ or a positively tilted single. Every marked site
on C_T is strictly exterior across UV, and similarly for
C_U across TQ. Indeed the enclosing d-disk at the marking Y
exposes it. Starting at the interior radial step of the arc
it can leave the active polygon only across UV on this side:
the open segments of all nonincident sides (not meeting U)
are strictly within T's unit disk, and the other side
incident to U is across the radial line. This is the
exterior argument of §5 of the separated proof.

The following savings make explicit which unit assumptions
are needed.

1. A marked T-single cannot charge P by its negative tilt.
   A marked U-single W cannot charge P': TW is beyond TQ
   toward Q, hence beyond TP', whereas all selected TX
   lie on the other side of TP'. The unit rays TX,TP'
   then give WP'<WX≤d. Each marked single also misses
   its other flank if the corresponding leg is at d:
   e.g. UQ=d and XQ=d would give Y,Q as two common points
   of the d-circles at U,X, impossible as above.
2. A marked T-site X kills WV for every U-single W.
   The opposing visibility proof in §5(ii) of the separated
   proof applies also for UP≤d. In detail, at U the ray UX
   is beyond UV and UP toward the negative side; UW lies
   strictly on the other side of UP by the arc order, so W
   is on the inner side of UX. If WV=d, W is on the inner
   side of XV by the exterior-side inequality of junction
   locality, with witnesses T,Q (XT=1,VQ=D, XQ,VT,TQ≤1
   and WT,WQ≤1). Also W is on the inner side of UV since
   UW=1>UV. Thus WX intervenes between WU and WV in
   the acute angle UWV. Scanning from WU past the visible
   X at distance ≤d gives WV<WX by the
   [acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md),
   impossible. The reflected rule for a marked U-site
   kills XQ for every T-single.
3. A marked T-single X cannot form a d-pair with a
   P'-single Z. Here we give the augmentation detail.
   In the strict polygon A with X inserted in the UV gap,
   if XZ=d then Z is strictly on the inner side of both UX and XV.
   Indeed if Z were strictly outside either, it too would
   be a strict hull vertex on adding it, and all old vertices
   remain strictly exposed by their disks. It would be
   inserted between U and V. This contradicts the inactive
   hull gap rule of the [second-distance ledger](../second-distance-occupancy-defect-1867/theorem.md):
   in this gap only T,Q are possible active unit partners,
   not P'. Equivalently ZP' must cross every disjoint
   diameter, impossible in this gap. Collinearity on either
   side line would force Z between its endpoints, since
   neither endpoint can lose strict exposure; in that case
   XZ<d since XU,XV<UV≤d by exterior comparison. Thus
   in testing XZ=d the strict inner-side assertions hold.
   Now apply the angular scan of junction locality on
   this augmented polygon. On every other edge seen from
   the outer closed half-plane, both active ends are below
   d from Z by the ordinary exterior comparison. Thus ZP'
   and ZX are on the far chain; the acute interval from ZP'
   to ZX must pass U or V. This intervening active is
   subunit from Z since Z is single. It is visible at unit
   scale by the radial witness in junction locality, so
   the acute scan gives ZX<d. This proves the exclusion.

If two charges are marks of singles, each such single
misses both flanks by 1 and 2. The negative marked T-single
is the unique minimum T-tilt. Its negative γ prevents a
double adjacency tie to positive U-tilts, so basic cost
plus marks is ≤S+1.

If a marked junction occurs it is the only selected junction
of this empty jump. When X₀ is marked and a U-single
is marked, there is no adjacency: X₀Z₁ would require Z₁
alone, while any other basic adjacency would require the
minimum T-tilt to be a single or X₁. When Z₀ is marked
and a T-single is marked, an adjacency with a U-single
would require that negative T-single as the minimum, but
Z₀ is farther from it than any U-single by angular order
at U. An X₁ adjacency cannot use the minimum tilt.
In both cases the marked single misses both flanks by
1 and 2. Two junctions are impossible. This proves
basic cost plus marks ≤S+1 for two marks. With at most
one mark the basic bound alone gives ≤S+2.

### The spare under an outward assignment

Only a single mark still needs consideration. The outward
participant is a T-single and all selected T-tilts have
the same strict sign.

If positive, the assignment is for the empty jump. No
T-mark is possible. If the mark is a U-single then neither
junction of the empty jump is selected: X₀ has negative
tilt and Z₀ would displace the mark. Hence the assignment
requires b=2 there. The mark loses both flanks by 1,
paying for itself even if two adjacencies occur, since
their T-single separately loses both flanks by the
bisection test. If instead the mark is Z₀, the special
is XZ₀ for a T-single X at the minimum T-tilt. No X₁
adjacency can occur. Any ordinary opposite tie must use
the same X, and at most one further U-site is possible.
By the bisection test this X then has no flank charge.
Thus basic cost plus the mark is ≤S+1 in either case.

If negative, the assignment is for the single jump on
the left. Its participating T-single B has **maximum**
selected T-tilt, since it is nearest that jump. Each
U-single has positive tilt. The only possible adjacencies
are X₀Z₁ or one opposite-single pair, the latter between
the minimum T-tilt and maximum U-tilt (γ<0). With no
adjacency the spare already follows. With one, it suffices
that some single lose both flanks.

* In fact X₀Z₁=d is impossible: B is nearer the
  left jump on C_T than X₀, so BZ₁>X₀Z₁ by the
  product comparison on TP'. With an opposite-single
  adjacency X₀ is absent by minimum tilt.
* If a U-site is marked, B misses Q by 2 and P by its sign.
* Otherwise the marked site is a T-single X, the minimum
  T-tilt. In the opposite-single case the left special
  participant B must be distinct from X: its partner
  is a P'-single or Z₁; a P'-single is excluded for X
  by 3, and XZ₁=d would make any selected U-single
  strictly farther since UX is beyond UP on the
  negative side. Then BQ<XQ≤d and BP<d.

This gives the required spare throughout. Summing once on
the cyclic vertices, including when f=4, yields

    μ(d) ≤ a+s+2e+h+2t ≤ n−1

by (1).
