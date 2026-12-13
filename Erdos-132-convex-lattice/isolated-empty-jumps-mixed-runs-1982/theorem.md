# Isolated doubly missing jumps among arbitrary single-leg runs

Let n distinct planar sites have largest distinct lengths D>1
and one. Assume the entire diameter graph consists of f≥4
pairwise disjoint edges and isolated vertices. Denote by A
the a=2f active endpoints in cyclic order, paired with their
opposites. The jump between successive mate pairs {T,U} and
{Q,V}, with T,Q consecutive in A, has unordered cross legs
UQ and TV, writing pair names for lengths. Call it full, single
or empty according as two, one or none of the legs are unit.

**Theorem.** Assume there is no unit pair with both ends outside
A. Assume both neighbors of each empty jump are full, in cyclic
order on the f jumps. There is no further restriction on the
lengths, positions or orientations of the single-jump runs. If
the unit length occurs on more than n unordered pairs, then the
third-largest distinct length d occurs on at most n−1.

In particular this gives a second rare length besides D. It does
not cover an empty jump incident to a single or empty jump.

## 1. Local accounts

We combine the [single-run proof](../arbitrary-single-leg-gap-runs-1955/theorem.md),
its [high-deficit extension](../all-single-leg-gap-patterns-1958/theorem.md)
and the [separated empty-jump proof](../separated-double-missing-jumps-1981/theorem.md).
Only the local estimates identified below are being transferred.
The proofs do not require that every unselected point of the
disk body be at distance at most one from every other such point.

Let e,h be the numbers of empty and single jumps, p=D²−1,
δ=1−d². The [circumradius barrier](../diameter-matching-circumradius-barrier-1926/theorem.md)
gives d, D<1.084 and d≥D/√2. Write K for the intersection
of the closed unit disks centered at A, with positive closed
arcs C_T in cyclic order and successive junctions J(T,Q).
Write j,s,t for the numbers of sites at junctions, on open
arcs (singles), and in the interior I of K, respectively,
where I denotes only the selected interior sites. The no-cut
assumption puts each pair of sites outside A at distance at
most d and each site of I within d of the entire set. By active
order the only active unit pairs are the retained cross legs.
Thus under unit richness

    n=a+j+s+t,     μ(1)=a−2e−h+2j+s,     j≥t+2e+h+1.       (1)

A vertex of the jump cycle is a mate pair T,U. Use the local
active orders P,T,Q and P',U,V with P,P' mates. Write

    X₁=J(P,T),  X₀=J(T,Q),  Z₁=J(P',U),  Z₀=J(U,V).

A vertex meeting an empty jump is called touched; orient that
jump on its right, so UP=TP'=1 and UQ,TV≤d. All other
vertices are called ordinary. A center T is bad if UP<1 or
UQ<1, good otherwise. Allocate 2+S basic units per vertex for
S singles on its two arcs.

Here is the precise inventory of d-pairs not involving I.

* At every vertex count P'Q and VP, the flanks from C_T
  to P,Q and C_U to P',V, and adjacent junction pairs
  X₁Z₀, X₀Z₁. At a center T bad only because UQ<1, count
  a T-single with Z₁; use all reflected and mate versions.
  At vertices with both centers bad, count opposite singles.
  These are the basic charges.
* Full jumps can charge an opposite junction pair (a receipt).
* At a single jump, label so TV=1,UQ<1. Charge the missing
  leg if at d, and its special group: forward between a
  T-single or X₀ and a V-single or Z₀, reverse between a
  U-single and a Q-single. The group costs at most one.
* Empty jumps charge each missing leg at d and the union of
  their two special lists, between a T-single or X₀ and a
  V-single or Z₀, or between a Q-single or X₀ and a U-single
  or Z₀. The union costs at most two.

As in the empty-jump proof, [junction locality](../matching-junction-locality-1963/theorem.md)
and active order give the active, mixed and junction inventories
and confine a T-single's possible single partners to C_(P'),
C_U,C_V and possible junction partners to Z₁,Z₀. A good
single has no boundary contact at d, by the angular comparison
using its two opposite unit rays. At a full jump the
[full-jump lemma](../separated-missing-cross-legs-1939/theorem.md)
excludes any two singles on its leg arcs at d even if the
other jump at one end is empty and at the other is single.
Indeed this lemma needs only the full trapezoid and those
singles' distances ≤d to the other active endpoints. At a
single jump the single-run inventory applies unchanged since
neither end can be touched. In particular the reverse pair
forces both opposite junctions absent by angle monotonicity,
and then a concurrent forward pair would give noncrossing
disjoint diameters on four inactive sites. At an empty jump
both neighboring jumps are full, precisely the local assumption
of §2 of the separated empty-jump proof. All basic charges are
therefore local to the indicated vertex, and each nonbasic
charge to one jump. The inventory includes the wrap by
lifting labels first in order modulo 2f.

## 2. Accounting for I

At each Y in I with more than two d-neighbors take as marks
the intermediate neighbors between the two extremes L,R in
the arc of width at most π/2 supplied by D≤√2d.
Thus the cost of pairs involving I is at most 2t plus marks,
minus the number of d-edges within I. As in §4 of the
separated empty-jump proof, for a mark B the comparison

    W≠Y, WB≥max(WL,WR)   ⇒   WL,WR>d

follows by dot products. No other site of I sees B at d.

The following boundary and reciprocal mark restrictions in that
section are unchanged. Indeed:

* Whenever a jump retains **at least one** leg, the
  [one-leg comparison](../one-missing-cross-leg-1932/theorem.md)
  puts both its junctions strictly inside the d-disk at Y.
  Each radial unit step is strictly inside by convexity along
  its diameter. Thus a boundary d-neighbor occurs only at a
  touched vertex, on the side toward the empty jump. At most
  one such site B_T on C_T is possible over all Y, the selected
  position closest to X₀. If marked it requires U as an
  extreme: **if U is absent**, the comparison at T forces
  both extremes to have unit contact to T, giving three
  common points of different circles. A marked junction
  X₀ thus has extremes U,V.
* Each d-edge XY inside I costs one unit beyond the subtraction
  only if both ends are marks of each other. In this case its
  two active gaps belong to one empty jump, both legs are
  below d, and no special occurs there. At most one reciprocal
  edge can belong to the same jump: any other one would have
  to cross XY yet be nested with one of the extreme d-edges
  at X. These are exactly the half-lens and ordering arguments
  of §4 there; they use no other jump's leg status.

If an active U is a mark, its mate T satisfies TL=TR=1.
At an ordinary vertex both extremes must be active: there is
no boundary contact at d on C_T, and no possible unit partner
in I. Thus U is the middle contact of a triple in A. The
local theorem of the high-deficit extension forces L,R to be
the immediate neighbors of U, and U to be good. This
application concerns the active contacts only; in particular,
it does not require every d-neighbor of Y to be active.

If an active U is marked at a touched vertex, at most one
extreme can be active, since T has only one active unit
neighbor P'. There is only one possible boundary contact
on C_T, so the extremes are P',B_T. The arc C_U is
unpopulated: a site there would be at one from U, forcing
its distance to B_T above d, impossible. For both types of
marks associated to C_T (active U or a boundary mark there),
YU=YB_T=d. Thus the one-charge-per-arc rule of §4 of the
separated proof holds: a second common point of the two
d-circles would be farther than one from Y, and at Y either
U or B_T is extreme. Both marks at a touched vertex must
be boundary marks. These facts do not require the survival
of every active arc at radius d.

## 3. Ordinary vertices and the single jumps

Allocate one unit per single jump besides the basic budgets.
A demand arises only if both the short leg and one special
are at d. The two regimes use different payment rules.

If δ≤3p, the circumradius barrier gives at most two active
contacts at any Y, so no ordinary vertex has a mark. Orient
the cycle coherently. Assign each demand to its initial vertex,
and each full receipt provisionally to its initial vertex.
At ordinary vertices the single-run proof gives basic cost
at most 2+S and at least one spare at either end of a demand
or full receipt. Those estimates use only the two incident
jumps and actual nonactive distances ≤d: for the exterior
estimate the other jump is full, and a shared vertex sees
two single jumps. Each vertex receives at most one assignment.
An assigned full receipt at a touched vertex is treated below.

If δ>3p there are no consecutive full jumps by the
circumradius barrier, and no full receipt by the full
trapezoid estimate δ<p/√3 that a receipt would require.
Use the high-deficit extension's ordinary budget and demand
proof on the ordinary vertices:

* An active mark at such a vertex costs one spare. At a vertex
  meeting one single jump this is the projection argument
  with the two active extremes as just verified. At a vertex
  with one twice-bad center and one good center the lost
  good center leaves two spares, one still available. A
  vertex with two once-bad centers has no loss.
* Every forward demand requires an outward single at a twice-bad
  center. Indeed the proof uses only the unit leg baseline,
  the two reaching arcs, active order, and that all actual
  pairs outside A are ≤d. A vertex supplying an outward single
  cannot supply one for the other direction, since all sites
  on that arc are strictly tilted to one side. Charge each
  forward demand at such an end. Reverse demands require
  both ends to have two once-bad centers (the competing
  supports are good at the demand itself). They have a spare
  from the bad single, so orient these assignments coherently
  as before.

For clarity the active mark comparison excluding any site on
the lost arc also transfers: such a site would be at one from
the mark, hence at one from both other tight active extremes,
impossible by the absence of a triple junction. The ordinary
loss payments thus use exactly the hypotheses of the original
single-run argument without imposing any diameter bound on K.

## 4. Touched vertices and empty jumps

Allocate two units per empty jump. If δ≤3p use §§2–6
of the separated empty-jump proof, in particular the
boundary-mark and full-receipt safeguards in §§5–6. Those
arguments use only the empty jump and its two flanking
full jumps, (2) of that proof, and the actual selected
pairs being at most d outside A. The angular visibility
argument at a boundary mark uses its enclosing d-disk
and the original active polygon, not a global bound on K.
A full jump assigned here charges its end just once; the
argument allows a full receipt incident to either end of
each empty jump.

Suppose δ>3p. There are no full receipts. The estimates
in that proof need one repair before applying its no-receipt
cases. In its §2 the ordinary spare when one arc is empty
and neither has any singles used δ≤3p to exclude X₁Q=d.
In fact it suffices to exclude simultaneous X₁Q=d and
X₀P=d, since no other charge is possible at this vertex:
C_U is empty, the two active next chords are strictly below d
by their offsets from UQ and TV respectively, and reversal
covers the other choice of empty arc.

If X₀ is selected, write y=UP', so TP=p/y by the full
trapezoid. The triangle inequality alone supplies

    δ ≤ 1−X₀P² ≤ 2 TP = 2p/y,

since TX₀=1 and X₀P≤d. If X₁Q=d as well then the
[alternating proof](../alternating-missing-cross-legs-1942/theorem.md)
cosine estimate gives

    .80p < ∠PUT < ∠PUQ ≤ asin(w/(2d))−asin(w/2)
           ≤ √(12/11) wδ/(2d(1+d)) < .72p,

where w=UX₁≤y/√3 from the full trapezoid and y≤d.
Here δy≤2p<4dp is stronger than (5) there. The
remaining hypotheses of that calculation are precisely
UP=TP'=1, UQ≤d, PQ≤d and the local angle order.
This contradiction proves the same spare. It works also
for a marked junction with the other arc empty; no
assumption that the mark is active is needed.

All remaining estimates in §§4–6 of the separated proof
transfer: the characterization of active marks at a touched
vertex has already been re-established without (2) there,
and the arguments using receipts (including the radical
comparison and marked-junction exclusion at b=2) are not
needed. More explicitly:

* At most one active mark occurs at a touched vertex; it
  forces the opposite arc empty, so the spare above pays
  that mark. A single boundary mark also fits that spare.
  For two boundary marks, each marked single loses both
  flanks by the exterior direction and opposing visibility
  comparisons in §5 there. Two marked junctions opposite
  one another are impossible by the bisector ordering
  there. If one mark is a junction and one a single,
  the adjacency charge is excluded by product monotonicity.
  Thus both marks fit.
* After subtracting edges in I, a reciprocal extra uses
  only an empty jump with neither a leg at d nor a special.
  For b legs at d, costs above the two units otherwise
  require b=2 with a special or b=1 with two specials.
  With two junctions selected and special there is no
  mark or adjacency. With one junction and an opposing
  single special, their vertex has no adjacency; if both
  marks are charged there the marked single loses both
  flanks. Therefore at least one spare remains at this
  vertex even after marks. Two specials use distinct ends.
  With neither junction, a special requests a spare only
  when b=2. At its single-support endpoint, with both
  arcs populated, each marked single loses both flanks
  because the corresponding active leg is at d and the
  opposite arc is populated. At most one adjacency then
  leaves a spare. With one arc empty and a mark, its
  co-contact B_T is the participating single, which
  cannot be at d from Q by the two-circle comparison;
  hence all sites on C_T miss that flank and the spare
  remains after the mark. Without a mark the ordinary
  spare already suffices.

Each touched vertex sees only its own empty jump and no
single-jump demand. Together with the coherent orientation
of full receipts (or their absence), this includes the cyclic
seam and f=4. Summing gives

    μ(d) ≤ a+s+2t+2e+h ≤ n−1

by (1). No conclusion about adjacent empty and nonfull
jumps is used.
