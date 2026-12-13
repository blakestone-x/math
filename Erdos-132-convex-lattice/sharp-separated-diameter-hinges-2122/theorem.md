# A sharp two-rank sum for separated three-edge diameter paths

Suppose the whole diameter graph on n distinct planar sites has h≥4
nontrivial components: z≥1 paths on four vertices and h−z single
edges. Isolated sites are unrestricted. Call a path a hinge and a
single edge a regular component. In the h-cycle of components below
suppose **no two hinges are neighbors**. One intervening regular
component suffices, including across the cyclic seam.

Normalize the three greatest distinct lengths as D>1>d; write
μ for multiplicities of unordered pairs. Put p=D²−1, δ=1−d².
The nonnegative integer ℓ is the cut-component excess defined in §1.

**Theorem.** If δ≤p and μ(1)>n, then

    μ(1)+μ(d) ≤ 2n+z−ℓ.                                  (1)

In particular for z=2 simultaneous strict excess is possible only
with ℓ=0 and μ(1)=μ(d)=n+1. In that event every site with neither
a diameter nor a unit partner has at least two d-partners. There
are examples attaining the bound, including simultaneous strict
excess. Thus (1) alone does not settle the rare-distance problem.

The local references are:

* H: [the single hinge](../low-deficit-diameter-single-hinge-2094/theorem.md);
* F: [separated forks](../low-deficit-separated-diameter-forks-2076/theorem.md);
* A: [one fork](../low-deficit-single-fan-diameter-2064/theorem.md)
  and G: [its geometry](../low-deficit-single-fan-diameter-2064/geometry.md).

We use their **local** estimates only. H routes junction marks away
from one hinge, but one cannot simply do that simultaneously at
several hinges. We route incident junction marks **to** the hinges,
including chains in which every jump is marked. A hinge may then
need a saving at a side that has already paid such a mark.

## 1. Local structure and accounts

Use H's notation at each hinge. The lifted active order there is

    … T P Q R … T′ U V R′ … ,     TT′=PU=QU=QV=RR′=D,

where active means a diameter endpoint. Other components have
both blocks outside the gaps PQ,UV. Indeed their diameters must
cross all three hinge diameters strictly, giving one endpoint
on each open chain Q to U and V to P. The local order follows
also by applying H §1 on keeping any one diameter of each other
component. Collapse PQ and UV to blocks for indexing only.
Keeping one diameter of each component gives a crossing matching,
so opposite blocks are h steps apart. Identifying opposite blocks
gives the h-cycle. By hypothesis TT′ and RR′ are regular.

All comparisons in such restrictions use the **original** thresholds
and actual incidences; in particular we do not assume that d is still
attained, that richness persists, or that deleting a tight site
preserves a mark. At each ordinary gap between components the
diameters used are the two facing ones. Here are detailed checks
on the transfer of H §§1–2.

* **Scale and boundary.** On a matching transversal G §1 gives
  existence of d, D<1.084, p<.172 and D≤√2 d; δ≤p gives d>.909.
  Active sides and two-step chords are ≤d: for different components
  retain both endpoints in a transversal; at a hinge use H §1.
  On a jump (an opposite pair of ordinary gaps) the only possible
  active units across components are the two crossing-list legs,
  on the right VR, QR′. Indeed scanning at one endpoint from its
  mate block, only the first nonmate can be unit by strict decrease.
  This gives exactly the facing incidences, including for a regular
  component between two hinges. The only additional active unit
  candidate within a hinge is PV.
* **Support arcs.** The intersection K of all active unit disks has
  the arcs in active order with the positive lengths, endpoints
  and witnesses in H §1. In particular the seam junctions
  J=J(P,Q), J′=J(U,V) are strict at every other center. The
  only exceptional active comparison for J is with V; every site
  off that hinge is within one of P,Q,U, as required. The same
  applies by reflection at J′. The seam witnesses and radial steps
  at regular sites or pivots thus work simultaneously. For ordinary
  junction locality the proof in G §1 as transferred in H §1 uses
  the four facing endpoints, the two-step bounds above, and on
  each further side either two opposite witnesses or the common
  diameter mate of a seam. All are present. The resulting two-way
  tests allow ordinary pairs on mate lists or across an ordinary
  leg, with a seam junction requiring the common pivot. In
  particular there is no extra pair between the two hinge leaves'
  lists via PV.
* **Clipping and passing.** On keeping a jump, its ordinary
  junctions persist: consecutive supports keep their transition
  by positivity and uniqueness. To keep both jumps at a regular
  vertex choose the two facing diameters in its neighboring
  components. The choices are independent, also at h=4. Both
  regular support arcs are unchanged. At a hinge keep the whole
  hinge; its neighbors are regular, so all its support arcs
  and ordinary end junctions are unchanged. This gives the tests
  of H §2 including clipping by the second mate. A slot A→B
  for the immediate polygon neighbor B counts at most one BX=d
  with AX=1. On the right use M,N for the next polygon vertices
  after V,Q respectively. The slots are V→M, Q→N, V→U (outer)
  and Q→P (inward). The passing UN=d with VN=1 uses V→U;
  passing PM=d with PV=QM=1 uses **only** Q→P. The reverse
  scan in H §2 stops at the first subunit, so no passing use
  goes beyond the neighboring regular component. Reflect on
  the left. In particular at a regular vertex common to two
  hinges the two passing tests use opposite ends of its lists,
  and the one-slot payments belong to the corresponding hinges.
* **Cuts and strips.** A cut is a unit pair of inactive sites.
  The strict polygon of actives and cut endpoints has every cut
  crossing all diameters and hence joining opposite ordinary gaps
  of one jump, never splitting a seam. Call such a jump O
  (occupied); use F,S,E for vacant jumps with two, one or zero
  unit legs. Write o,g,e for the numbers of O,S,E. As in H §2
  let c count cut endpoints and let ℓ sum, over O, the number
  of connected components of that strip's cuts on their own
  endpoints less one per strip. Write a for total missing outer
  unit arms among the four possible per strip. The staircase
  and internal strip count of A §2 use just their own facing
  diameters and intervening cuts, also for shortened arms and
  reciprocal cells. Both legs at O are subunit.
* **Pins and marks.** The other inactive sites consist of s singles
  (one active unit support), j ordinary junctions (two active
  supports, excluding seams), ε selected seam junctions, and i
  pins (no unit partner). An ordinary junction can only occur at
  a vacancy. Use H §2's marks: the intermediate d-contacts between
  extremes at a pin of degree above two, in its enclosing d-disk
  of contact span ≤π/2. The arguments in A §2 use the actual
  contacts. The reciprocal-pair crossing and nesting tests see
  only the bounding diameters and intervening cut cells since
  a reciprocal crosses every disjoint longer pair and hence
  cannot split a seam. No cut endpoint, seam junction or pivot
  can be marked. In particular a Q mark would need both extremes
  farther than d from U and V: the only candidates apart from Q
  are P and J′, and J′ cannot be tight. The ordinary marks are
  on the O or E wings, with the exclusions and strict-arm losses
  in A §2. At a marked ordinary junction both extremes are forced
  mates if its supports have unique mates; at a pivot only some
  mate is forced. The d-lens suppression in A §2 is independent
  of this choice. Thus a marked junction excludes its opposite,
  a single marked toward that jump excludes both junctions,
  and the opposite ordinary flank is blocked as there.

Write u,χ for the numbers of hinges with PV=1,d respectively.
The staircase gives c−o−ℓ cuts; adding 4o−a arms, vacant legs,
diagonals and ordinary contacts gives

    n    = 2h+2z+c+s+j+ε+i,
    μ(1) = 2h+c+o−ℓ−g−2e−a+s+2j+2ε+u.                   (2)

We use these accounts for d:

| account | allowance |
|---|---:|
| strips | c−o+a |
| pins | 2i |
| vacancies | g+2e |
| regular component | 2+m |
| each of two outer panels at each hinge | 2+m |
| hinge center | 3−r₀+m |
| diagonals PV at d | χ in total |

Here r₀=[PV=1]+[PV=d] locally. Each m counts just that account's
singles, with total s. At each hinge use H §2's partition. In
its angles the Q-list has inner part θ≤β/2 and outer part
θ>β/2, with J at the inner end. Reflect for U with φ≤α/2.
The right outer panel has the V-list including selected J′
and the outer Q-list. Reflect for the left. J,J′ also occur
as inner endpoints for counting **only** ties between the two
inner lists in the center. No junction supplies any m allowance.

## 2. Routing

Use A §2 and H §2 for the strip, pin and vacancy payments,
subject to the following end allocations. In particular subtract
pin pairs once, charging reciprocal surcharges at the designated
vacancy or strip cell. In the strip allowance keep the strict
arm losses for end use, and charge half a unit at each end for
a saturated strip. On vacancies pay legs first. A special is
the nearest-pair reading across a leg in A §2 (strict product
comparison on clipped arcs). Use the F opposite-junction, S
forward and singles-only reverse, and E two-reading rules there,
counting a common pair once. At E request both specials if both
legs are d, or one if there is a single d-leg and two specials.
With a junction and single request at the single's end; with two
junctions choose one end. In the one-request choice with a common
marked junction, **request at the end not paying the mark**.
A two-single assignment cannot be to the hinge: the V-list is
clipped by U, and the partner of an outer Q-single across the
jump sees U,Q,V within d, making the inner side impossible by
H §2. An ordinary tie not assigned as a special is counted by
the appropriate opposite lists. These tests use actual positions
and the two facing diameters with the local clipping just given.

Route every marked junction incident to a hinge to that hinge;
on regular-to-regular jumps route it to the forward component in
one fixed cyclic direction. Thus each regular component receives
at most one junction mark, and each hinge at most one **per
panel**. This permits even a chain marked from hinge to hinge.

Here are the other simultaneous end rules.

1. Use A §3 at each regular vertex, including its one-sided EF
   inequality (containment in a d-lens, not equality at the
   specified pivot mate). Its active-contact barrier is on the
   local matching transversal at threshold d. Marks of singles
   here have unique-mate supports. Both neighbors and incident
   ordinary and cut positions are retained as in §1. The
   regular tests need only the cap of one routed junction mark.
2. At a hinge panel taking **no** junction mark use the baseline
   of H §3. The right-hand application of A §§4–5 keeps V–Q–U,
   dropping P for these panel comparisons only. J′ persists;
   clipping by P of the Q-arc occurs below β/2. The exception
   at a seam flank, the four-charge test and the occupied
   saturation comparison are internal to this panel and its
   adjacent regular component and strip, with any passing PM
   charged inward only. Only a V-single, never a pivot single,
   can send an excess transfer from this panel. In the receiving
   test an R′-single sees U within d, as needed for the cone
   comparison when a mark uses the farther mate.
3. For transfers use F §4's simultaneous checks, which need
   unique mates at each **sending** support and one retained
   facing pair at each end. In particular the demand at E is
   from a marked flank-paying single with both junctions absent.
   This rules out a reciprocal. Two demands either contradict
   the scan at one sender or force both legs strictly below d
   with both special readings ruled out, leaving a separate
   spare for each. For one demand take a spare first, transferring
   one to the neighboring end only when none remains. A regular
   recipient uses A §3's one-receipt test, or its two-receipt
   test on EE (two distinct free receiving singles and neither
   can be repeated in a three-tie pattern). This includes two
   different hinge senders: the tilt signs at the recipient
   are opposite on any common arc. At a hinge the two receiving
   accounts are disjoint by the strict outer partitions.
   No marked-junction jump has such a transfer. These rules
   apply also at h=4 with both regular vertices shared.

## 3. A hinge panel taking a junction mark

Check the right side; the left reflects. This is E, with
M=R′, N=R. Put X=J(R′,V), Z=J(R,Q) here, leaving J,J′
for the seams. One of X,Z is marked, the other absent.
Let m₁,m₂ count V-singles, outer Q-singles respectively.
Use H §3's slots

    L₁: MY=d with VY=1,     S₀: UY=d with VY=1,
    L₂: NW=d with QW=1.

Let r count opposite-list ties as in H §3 including assigned
requests here, omitting a special paid at E. No passing case
is possible since both legs are subunit. H §3 gives

    L₁+S₀≤m₁+1,      L₂+r≤m₂+1,

without exception since MJ′<MQ≤d. All r ties use the last
outer Q-position W, and r≤2. The mark needs one further saving.

Apply the two cases of F §3 with its T,P,N,U,Q replaced by
R′,V,R,Q,U, and seam J by J′. In detail:

* For Z marked, X is absent. Exterior suppression kills L₁
  on singles, and MJ′<d. Thus L₁=0 and S₀≤m₁ since UJ′=1.
  If V itself is also marked, its ordinary list is empty,
  L₁=S₀=r=0, and L₂≤m₂ pays both marks within the budget.
* For X marked, V cannot itself be marked. Z is absent and
  L₂=0 by exterior suppression. Thus r≤m₂ suffices. The only
  exception to check is m₂=1,r=2. Then the two V-positions
  tying W include X by the short-arc endpoint test of F §3:
  all others are between X and J′ or at J′, and XW≤d. The
  other position B has VB strictly between VQ and VX by
  clipping. The special XW on the MQ reading is paid at E
  unless both legs are d, by our one-request choice. With
  both legs d the pin marking X has **Q,R** as extremes by
  the unique mates of V,R′. Also X is exterior across QR.
  Thus F §1 applies exactly: QW=1, VW≤d, WX=WB=d are
  impossible. The extra mate of Q affects none of these
  hypotheses. No such specified-extremes assertion was used
  in the Z case.

This pays the mark inside 2+m₁+m₂, without using an inward
slot, the other panel, or an unallocated vacancy spare.

## 4. Paying the center when a side is marked

By H §4, besides the two inward slots, the inner lists together
have at most one tie: distances decrease strictly from their first
positions. Thus 3−r₀+m suffices except with r₀=1, both inward
slots used, a tie and **no central singles**. Then both seams
are selected with JJ′=d. H §4's reflection rules out PV=1
by the local comparison at J′, with an inward passing position
strictly beyond QV just as an ordinary one would have to be.
It remains to save one unit when PV=d.

Use only this hinge's **right** panel. If unmarked as to junctions,
H §3's extra spare applies, including the simultaneous saturation,
ordinary marks, arm losses and receipt checks in its last paragraph.
If taking a junction mark, check as follows. Q→P uses an outer
Q-single C=X(θ) in H's angular notation, with β/2<θ<β and
PC=d; there is no passing use. By H §3's estimate β−θ>θ₀
so CJ′<d. It is strict in every pin disk by radial interpolation.

* If a later outer Q-position occurs then C pays neither L₂
  nor any r tie: only the last can do so. There is no transfer
  at this marked jump and no two-single assignment at the hinge.
  C is not a junction or a mark. Apply §3 with C struck off
  the outer list, leaving at least the later position. All
  charged positions and flanks and the extreme W in any tie
  are unchanged, as are the two-junction exclusions and the
  choice of which special E pays. This saves one from m₂.
  C is used only in Q→P, not on a central list or on the
  left panel; the saving is exactly the unused outer allowance,
  not a second saving at the center.
* Otherwise C is the only outer Q-position, since PX(θ)
  strictly decreases and earlier open positions would see
  P at a length strictly between d and one. In particular
  Z is absent. The last-position test of H §3 gives L₂=r=0:
  N sees Q,U,V within d here, and every V-position Y has
  PY≤d, whence the ray VC lies beyond VY on the J′ side
  of VQ and CY≤CJ′<d. Only X could be marked on this jump;
  V itself cannot be, since J′ is selected. There is no
  single mark toward this end or transfer. Thus L₁+S₀
  plus the mark costs at most m₁+2, one less than the
  panel budget with m₂=1.

Each such use is confined to one side of its own hinge, never
to a shared regular component. The seams have contributed no
credit. Adding all accounts now gives

    μ(d) ≤ c−o+a+2i+g+2e+2(h−z)+4z+3z−u−χ+s+χ
         = 2n+z−ℓ−μ(1)

by (2). This proves (1), including δ=p.

## 5. Two hinges and sharpness

If z=2 and both ranks are rich, (1) forces ℓ=0 and
μ(1)=μ(d)=n+1. Deleting a pin of d-degree at most one
would preserve the entire nontrivial diameter graph, the
cuts and arms, and all three ranks: no D or unit is lost
and at least n d-pairs remain. Its new sum would be at
least 2n+1, against (1) with bound 2(n−1)+2=2n. Thus
every pin has at least two d-partners.

For example let ρ be the minimum and put
w*=√(D²−1/4)−√3/2. For z=2 the diameter and at least
one other length are rare if

    ρ≤w*,       (1−d²)/ρ+ρ>√3.

Indeed the diameter has h+2z pairs. If 1,d are both rich,
apply [the mixed-edge threshold](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md),
case 1: there are no sibling leaves, and all pins satisfy
the required degree condition. Any selected seam ensures the
first displayed condition, not necessarily the second.

To see sharpness take h odd ≥5 and 1≤z≤floor(h/2). In
[the path-forest construction](../top-three-path-forest-obstructions-2100/theorem.md)
take z lengths four separated cyclically by lengths two, in
all h runs. Here H=3h+2z is odd. The order of components
in that construction really is the specified cyclic order
up to reversal: in diameter traversal the starting index of
a diameter gives its line direction modulo π, with constant
increment −π/H. Choosing one surviving diameter in each run
therefore gives the run order, which agrees up to reversal
with the component order by the crossing transversal. There
are no cuts, δ/p lies strictly between zero and one, and
the construction's M equals z. For z=1 take t=h, giving
μ(1)=n+1, μ(d)=n. For z≥2 take t=h+1≤H−2h, giving
μ(1)=n+z−1, μ(d)=n+1. Both attain (1). The examples have
a rare minimum and are not counterexamples to the conjecture.

The proof is analytic. No statement for adjacent hinges or
an unconditional minimum bound is inferred.
