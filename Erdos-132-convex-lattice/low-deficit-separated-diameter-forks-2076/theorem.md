# Low deficit with separated two-edge diameter components

Let S consist of n distinct planar sites. Assume that its whole
diameter graph, apart from isolated sites, has h≥4 components,
each a single edge or a path of two edges. Call a two-edge path
a fork. There are z≥1 forks. In cyclic order on the diameter
endpoints collapse each pair of sibling leaves to one block
and identify opposite blocks, giving the h-cycle of components
described below. Suppose **no two forks are consecutive** in
this cycle. In particular a single edge between two forks
suffices; the first and last components count as neighbors.

Normalize the second-largest distinct length to one; write D,1,d
for the three largest distinct lengths (existence below),
μ for multiplicity on unordered pairs, p=D²−1 and δ=1−d².

**Theorem.** If δ≤p and μ(1)>n, then

    μ(1)+μ(d) ≤ 2n−ℓ,

where ℓ≥0 is the cut component excess of §2. Thus D and one
of 1,d have multiplicity at most n. There are no other
restrictions on placements, incidence patterns or number of
isolated sites. We do not address adjacent forks or δ>p here.

The point in extending the [single-fork proof](../low-deficit-single-fan-diameter-2064/theorem.md)
(called A) is a chain of marked jumps from one fork to another.
Routing every mark away from both forks need not work. We
show instead that **the fork can always pay its incident
junction mark**. An asymmetric mark of the pivot's arc and
a symmetric two-leg obstruction at the leaf require separate
arguments. We use A's local results, including its accompanying
[geometry](../low-deficit-single-fan-diameter-2064/geometry.md)
(called G); we never apply A's global conclusion to a subset.

## 1. A marked junction with both cross legs at d

Use four active sites in cyclic order T,P,N,U with TN=PU=D.
Suppose

    TU=PN=d,     PT=b≤d,   UN=l≤d.

Let X be a site with XP=XT=1 and XU≤d. Suppose X is marked
by a pin Y in the following precise sense: YX=YU=YN=d and
X is strictly outside the quadrilateral across UN. These are
the only marking assumptions for this lemma.

**Claim.** On the P-unit circle, let the ray PB be strictly
between PU and PX. Then no W with

    UW=1,    PW≤d,    WX=WB=d

exists. In particular X cannot share such a tie with any
ordinary P-position farther toward PU.

*Proof.* The opposite-base trapezoid is isosceles. Indeed
T,P have equal distances to the midpoint of UN by adding
squared distances, and their projections onto UN are
symmetric by subtracting them. Both lie on the same side
of UN by convexity. Use coordinates

    T=(b/2,0),  P=(−b/2,0),  N=(−l/2,H),  U=(l/2,H).

Thus H²=d²−(b−l)²/4, bl=p+δ. Write

    A₀=√(1−b²/4),    X=(0,A₀),     ρ=A₀−H>0.

The sign is forced by exteriority. The equalities at Y put
Y on the vertical axis below X: the other point at distance
d vertically from X is too far from U. Hence Y=(0,A₀−d).
Writing r=XU gives

    l²=8dρ−4ρ²,     r²=2dρ,      p−δ=4ρ(d−A₀).           (1)

For the last identity equate A₀²−H²=2A₀ρ−ρ² with
(δ−p)/2+l²/4. In particular A₀≤d.

Let W* be on PX at distance d from X, i.e.
W*=dP+(1−d)X. We prove UW*<1. Equivalently put

    g=1−UW*²=δ−dp−(1−d)r²
             =(1−d)δ−2dρ(1+d−2A₀).

Indeed (bl)/2=δ+2ρ(d−A₀), so by (1)

    0 = (δ+2ρ(d−A₀))²−(1−A₀²)(8dρ−4ρ²)
      = (1+d)g + 2ρ [−2A₀(1+d−2A₀d)−d(1−d)²
                      +2ρ(1+d²−2A₀d)].

The bracket is negative: 0<ρ<A₀ and
1+d−2A₀d>1+d²−2A₀d>0. Thus g>0.

This also gives r²<p since g=(δ−p)+(1−d)(p−r²)
and δ≤p. In particular ∠UXP is obtuse by PU=D.
If W existed, PW would bisect the short angle XPB
(the opposite bisector gives WX>1, and W≠P).
Thus W is on the U side of the line PX. But ∠PXW is
acute by PW≤d, XP=1, WX=d. Consequently

    ∠UXW=∠UXP−∠PXW<∠UXP=∠UXW*.

As XW=XW*=d this yields UW<UW*<1, impossible. ∎

The marker in this lemma really must have U,N as extremes.
It will be used only for the junction of the leaf and the
neighboring **regular** support, not for the junction of the
pivot and a neighboring support.

## 2. Accounts and simultaneous restrictions

Call diameter endpoints active. G §1 applies directly to these
forests. The active polygon is strict. Each fork P–U–Q has
the adjacent leaf block P,Q opposite U, and each regular
component has two opposite singleton blocks. Keeping one
leaf of each fork yields a transversal matching whose
opposites are h blocks apart. The h jumps are the edges of
this cycle of components. Each jump has two opposite ordinary
gaps between adjacent blocks, using their facing ends.
The remaining z gaps PQ are seams. By G §1, d exists and

    D<1.084,    p<.172,    D≤√2 d,    d>.909,

where the last bound uses δ≤p. In particular all uses of
the defect assumption in A are valid, including δ=p.

Take the notation of A §1. A cut is a unit pair of inactive
sites; all cuts cross all diameters and use opposite ordinary
gaps of one jump. Call a jump occupied (O) if it has cuts,
and otherwise F,S,E according as two, one or zero of its
cross legs are unit. Put o,g,e for the numbers of O,S,E
jumps, c for the number of cut endpoints, a for the number
of subunit outer arms and κ for those strictly below d.
Sum over O the number of connected components of the cuts
on their own endpoints in that jump, less one per jump;
this gives ℓ. Use K for the unit-disk intersection over
all actives. Count the other inactive sites as s ordinary
singles (one active support), j ordinary junctions (two
active supports, excluding seams), ε selected seam junctions
(0≤ε≤z), t interior pins (no unit support). Ordinary sites
have no inactive unit contact. As in A,

    n=2h+z+c+s+j+ε+t,
    μ(1)=2h+c+o−ℓ−g−2e−a+s+2j+2ε.                       (2)

To see the second identity, occupied jumps give c−o−ℓ
cut edges and 4o−a outer arms. The vacant legs give
2(h−o)−g−2e. The remaining terms are the ordinary
incidences. No seam has a cut or an active unit edge.

Here are the local transfer checks for the multiple-fork
case. All subconfigurations retain the **original thresholds**
D,1,d, whether or not each is still attained. We retain
all inactive sites for comparisons, but never count new
contacts or inherit richness by deletion.

1. **Sites and slots.** Each jump touches at most one fork.
   At a regular component keep both incident jumps in a
   transversal by choosing, for each neighboring fork, its
   facing leaf. These choices are independent even when both
   neighbors are forks: they are different components for
   h≥4. Both arcs of this regular component are unchanged,
   since the same consecutive supports keep the same
   geometric junctions by G §1 and A §1. Its neighboring
   regular or split labels, their cut bounds and slots
   persist. At a fork, to use the two-sided split tests keep
   the whole fork and choose one leaf at each other fork.
   Both neighbors are regular, so all four of its
   ordinary end incidences (two leaf ends and two pivot
   ends) survive as do the two leaf contacts at its seam.
   At a single jump one can also keep just its facing leaf.
   Clipped arcs remain subarcs on deletion, and the original
   ordinary positions remain ordinary in every comparison
   using their supports.
2. **Locality.** G §1 already treats all forks simultaneously.
   For singles their two directional necessities permit only
   mate supports or supports across a jump leg. In detail,
   a non-seam gap takes a mate block and one neighboring
   block on its opposite side; at a seam only the pivot
   can serve. For a leaf only its own outer gap and seam
   can be used, excluding the far side of its sibling.
   For junctions the same intersection test restricts
   partners to lists at the opposite gap endpoints.
   A seam junction can tie among ordinary sites only to a
   pivot position. G §2 uses solely the corresponding
   fork and its regular neighbors, so its division of the
   pivot arc and the W₀ exception apply separately at
   each fork. In particular the midpoint W₀ gets just
   its own single unit if selected, never an additional
   seam credit.
3. **Polygon and strip pairs.** Use A §2. A cut cannot split
   a leaf pair, since it crosses both diameters of that fork.
   Exterior side comparisons and active visibility hold by
   G §1 including each seam. The pinned slot test uses only
   the incident nearest polygon neighbors, and the two
   extra seam slots for one fork reach only its regular
   neighbors. From a regular vertex the two tests toward
   its neighboring jumps use just the retained local labels
   in item 1: one cannot pass two leaf sites on a scan to
   d. Thus the only one-slot passing pair on the left
   of a fork remains NQ with PN=1 in A §2's notation,
   with its own reflection on the right. Such pairs
   from distinct forks use distinct slots. The internal
   strip counts use their own two bounding diameter pairs
   and staircase, unaltered. A junction in O cannot be
   ordinary, by the same opposite-corner comparison there.
4. **Pins.** Use A §2's enclosing-disk marks, radial
   strictness, reciprocal nesting, and opposite-flank
   suppression. A reciprocal crosses all diameters,
   so its two gaps are opposite ordinary gaps and its
   claim on a strip end or E uses the retained pair of
   bounds and intervening cut cells. Marked ordinary
   sites insert across one opposite ordinary gap, with
   the choice at a pivot governed by its wing and the
   choice at a leaf by clipping. The strict lens and
   opposite-junction exclusions there need only that
   jump. A seam junction cannot be marked, a pivot
   cannot be marked, and a leaf has a unique mate.
   A marked E junction has both ordinary extremes if
   both supports have unique mates; otherwise only the
   regular mate and one of the two leaves are forced.
   We retain precisely this distinction.

These checks suffice for the ordinary pairs and internal
payments of A §2, and for (2). In particular use the
vacancy requests of A §2, including the rule that if
exactly one leg of E is at d and two specials occur at
a common marked junction, the one request is at the
end **not** paying its mark. The other special uses the
jump's own budget. No request for two singles goes to
a fork: A §2's clipping and central comparison concern
only that fork, the adjacent regular component and the
opposite virtual junction on its other incident jump.

## 3. Paying a marked junction at a fork

Route every marked junction on a jump incident to a fork to
that fork. This gives at most one per side there: a marked
junction excludes selection of its opposite. No junction mark
coexists with a marked single toward that jump; no incoming
transfer uses such a jump either (A §3 requires both junctions
absent). A reciprocal and a request, if any, use their ordinary
rules from A §2; a reciprocal at E rules out both d-legs and
all specials.

Take the left end of a fork; the right end is the reflection.
The relevant active order and diameters are

    … T P Q R … N U V …,     TN=PU=QU=RV=D.

The left jump is E, so TU,PN≤d. Use A §§4–5 with
X=J(T,P) and Z=J(N,U) the ordinary junctions of this jump,
J=J(P,Q) the seam junction. Let m₁,m₂ count respectively
the ordinary singles at P and on the left half of the U-arc,
not including W₀. Write L₁ for the slot to T on the P-list,
S₀ for the slot to Q on that list, L₂ for the slot to N on
the left U-list. The seam passing polygon pair cannot
occur here since PN<1. Let r count the opposite-list ties
as in A §4 but drop any junction-single special already paid
by the jump itself. Such a pair has no second obligation
as an adjacency. All ties in r, including any assignment
here, use the same leftmost U-position W, and r≤2. From
A §4 (2),

    L₁+S₀≤m₁+1,          L₂+r≤m₂+1.                       (3)

The exception there is absent since TJ<TU≤d.
We must save one further unit for the junction mark.

* **Z marked.** Then X is absent. A §2's exterior
  suppression gives no T flank on P-singles; J cannot
  pay it either by TJ<TU. Thus L₁=0, and S₀≤m₁ (J sees
  Q at one). This saves the unit. If P is also an active
  mark, its list is empty, L₁=S₀=r=0 and L₂≤m₂, so
  both marks fit.
* **X marked.** Then P has an inactive unit contact and
  cannot itself be marked. Z is absent. By the same
  exterior suppression L₂=0. Thus r≤m₂ suffices. Otherwise
  m₂=1 and r=2. The P-list uses two distinct positions
  at d from W. If neither is X, this is impossible:
  X is the extreme toward this jump, all the other
  positions are strictly between X and the seam end J
  or at J, and an intervening position cannot be farthest
  on the P-circle. Indeed from P all these rays and PW
  are strictly acute to PU, and XW≤d. So one tie is XW
  and the other is BW for an ordinary P-position B with
  PB strictly between PU and PX by clipping.

  Now XW is the special on the TU leg. With at most one
  d-leg this tie is paid by E, not requested here: even
  for two specials the other end takes the request by
  our choice. Hence both legs must be d. The marking
  pin for X has both U,N as extremes since its supports
  are the leaf P and regular T. X is strictly exterior
  across NU by the mark test. Therefore §1 applies:
  UW=1, PW≤d since W is a U-single, and WX=WB=d
  are impossible.

This proves the cost bound 2+m₁+m₂ on a side taking a
junction mark, counting that mark. The opposite half of
the pivot arc was never used, and neither the seam junction
nor an unselected virtual point has supplied an extra unit.
In the two side accounts the seam junction can contribute
on both sides only by its actual pairs, accounted separately
in A §4 and G §2.

## 4. Remaining simultaneous payments

Orient the entire component cycle once. For each marked
junction between two regular components charge its forward
end. Thus a regular vertex gets at most one junction mark:
it can get one only on its incoming regular-to-regular edge.
A fork can receive two junction marks, on different sides,
paid in §3. This choice is independent of the direction of
an excess transfer.

For clarity we give the residual checks against A's ledger.

* At a regular vertex the accounts of A §3 items 1–3
  use the one transversal of §2, item 1 above, retaining
  both incident jumps even for a regular vertex between
  two forks. The active-contact barrier at that vertex
  uses only the retained matching at the original
  threshold. Its two opposite lists, their cuts and
  virtual ends agree. Ordinary marks of singles supported
  here have unique mates. A neighboring pivot can have
  two mates; the one-sided EF lens bound of A §3 uses
  containment in its d-lens, not tightness to a specified
  leaf. The orientation needs only the cap of one junction
  mark here, not which side it comes from. At an EE overrun
  the two effective marks therefore include a flank-paying
  single. Choose one such single for that demand.
* A split side not taking a junction mark retains all the
  cases of A §§4–5: its four-charge test depends only on
  the two neighboring components, and its occupied
  saturation test only on its own neighboring strip,
  the fork and the directed seams. Its only possible
  demand is from a marked leaf single and never from a
  marked pivot single. On either side receiving a transfer,
  the two-circle test when the ordinary leaf is an extreme
  and the separate cone test when the far leaf is an
  extreme are exactly A §5. They do not require the
  neighboring regular component's other jump to have any
  specified type.
* On E an actual demand uses a marked flank-paying
  single with unique mate and no selected junction.
  Thus A §3's spare ownership argument applies to each
  jump. In cyclic labels M,P,N,U with MN=PU=D, a
  marked P-single paying M cannot claim the same jump
  as a reciprocal, by the two crossing tests. An
  N-single's simultaneous demand is impossible by
  the scan past that marked N-single from the P-single.
  An M-single's simultaneous demand forces both legs
  below d and the two opposite special readings exclude
  each other in the two sender tests. In this last case
  **both** units are available, one per sender. With
  just one demand take one spare if available; only in
  its absence is one unit transferred to the other end.
  This rule handles regular-to-regular and both directions
  at regular-to-fork edges. No fork-to-fork edge occurs.
* A regular recipient has the same one-receipt table
  of A §3 including the no-repeated-recipient angle
  test, and may receive from either side. With two
  receipts it is EE, has no marked junction or demand,
  and the two receiving singles are distinct (opposite
  tilt requirements on one arc). Each is free, and if
  there are three opposite ties neither repeated
  participant can be one of these two singles. This is
  exactly the two-receipt allowance there, including
  the case of two different fork senders. With one
  receipt there is no effective mark on the incoming
  side and hence no excess to send. At a split the
  two side accounts are disjoint, and no side can
  both send and receive.

Consequently even a chain of E jumps marked all the way
between successive forks is accounted for without a
break assumption. All statements concern lifted active
order before taking the h-cycle quotient, and hold at
h=4 also when two forks have the same two regular
neighbors.

Sum the strip, pin and vacancy allowances of A, and
2 per regular vertex or per split side, with one for
each of the s singles including a possible W₀ at each
fork. The preceding checks give

    μ(d) ≤ c−o+a + 2t + g+2e + 2(h−z)+4z+s
         = 2n−ℓ−μ(1)

by (2). This proves the theorem. The proof is analytic;
no enumeration of masks or new finite computation
is required.
