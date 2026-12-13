# A low-deficit hinge: the budget with one extra pair

Let S consist of n distinct points in the plane, with **whole**
diameter graph a path P–U–Q–V of three edges, h−1≥3 further
independent edges disjoint from that path, and isolated vertices.
Normalize the second largest length to one. Denote the three
largest distinct lengths by D,1,d in decreasing order, their
multiplicities on unordered pairs by μ, and put

    p = D²−1,    δ = 1−d².

A cut is a unit pair between two sites off the diameter graph's
nontrivial components. Group the cuts by opposite gap pairs as
below; ℓ is the sum over nonempty groups of the number of
components on their own endpoints minus one.

**Theorem.** For 0<δ≤p,

    μ(1)>n   ⇒   μ(1)+μ(d) ≤ 2n+1−ℓ,    μ(d) ≤ n−ℓ.

Consequently at least two lengths occur at most n times each:
the diameter has h+2 pairs. Together with the high-deficit
result below this gives that rarity conclusion at **all** gaps
for this diameter graph. We do not assert the sharper high-deficit
sum estimate here. The extra unit allows us to retain both inward
assignments in a troublesome case of equal incidence. We do not
treat two hinges, or fewer than four nontrivial components.

The local references are:

* H: [high-deficit hinge](../high-deficit-one-diameter-hinge-2054/theorem.md)
  and [HG: its geometry](../high-deficit-one-diameter-hinge-2054/geometry.md);
* A: [one split](../low-deficit-single-fan-diameter-2064/theorem.md)
  and [G: its geometry](../low-deficit-single-fan-diameter-2064/geometry.md);
* O: [occupied strips](../pure-matching-all-cut-pairs-2040/theorem.md).

H supplies the complementary range δ≥p. In the proof for δ≤p we
use only the local parts of H specified below. In particular, we
**do not** import the exclusion of simultaneous seam junctions,
the high-deficit direction of the inward slots or the high-deficit
end counts. We use the individual estimates in A, not its global
conclusion applied after deleting a point.

## 1. Geometry at the hinge

Write pair names also for distances. Diameter endpoints are
called active. We have the lifted order of H §1,

    … T P Q R … T′ U V R′ … ,    TT′=PU=QU=QV=RR′=D.

Indeed disjoint diameters cross strictly and the other diameters
must cross all three hinge edges. There are h ordinary jumps
between consecutive components, each with two opposite ordinary
gaps; at the hinge these are TP opposite T′U on the left,
QR opposite VR′ on the right. PQ,UV are the two seams, not jumps.
Reflection swaps P,V; Q,U; T,R′; T′,R.

The matching transversal and strict scan in H §1 give, independently
of δ, existence of d, D<1.084, p<.172, D≤√2 d, all active sides
and two-step chords ≤d, and in particular

    x=PQ<d,   y=UV<d,   TQ, PR, T′Q, UR, TV, PR′ ≤d.

The only possible active units are the two cross legs on each
jump (on the right VR, QR′), and PV. These statements use the
order of the mate block and strict decrease away from it. We use
d≥√(1−p)>.909.

Let K be the intersection of unit disks at the actives, C_B the
part of its boundary supported by B, and J(B,C) the junction of
neighboring arcs. Write J=J(P,Q), J′=J(U,V). These are geometric
points; selected means an actual site. Use HG §1 coordinates

    Q=(0,0), U=(D,0), P=D(1−cos α,sin α), V=D(cos β,sin β),
    x=2D sin(α/2), y=2D sin(β/2), ω=acos(D/2)<π/3,
    X(θ)=(cos θ,sin θ), Z(φ)=(D−cos φ,sin φ).

Both α,β lie in (0,ω), since D√(2−D)>1. On C_Q the angles
satisfy θ₀≤θ≤ω, where θ₀=asin(x/2)−α/2>0, by the disks at
P,U. Reflect for C_U and φ₀=asin(y/2)−β/2. On these intervals
PX(θ) and VZ(φ) respectively strictly decrease, since

    PX(θ)² = 1+x²−2x sin(θ+α/2).

We need strict room at **both** inner endpoints. We have

    θ₀<β/2,   φ₀<α/2.                                  (1)

Indeed PV²=D²+x²−2Dx sin(β+α/2) decreases strictly up to
β=ω, and at 2θ₀ is D²−2x²(D cos θ₀−1)>1 by x<1 and
2(D−1)<p. Here 2θ₀<ω, e.g. θ₀<(D−1)/√3 by the mean-value
bound for asin. Reflect for the other side.

The seam point J=X(θ₀) is inside triangle PQU, at distance
t=H−A₀=p/(H+A₀) from U, with H=√(D²−x²/4), A₀=√(1−x²/4).
As in HG (G1), any site W other than P,Q,U,V, or any W in K,
satisfies WJ<WU: in the frame on PQ with U at height H, W has
height ≤A₀ because WP,WQ≤1. For the exceptional site V one has
even VJ<y. In fact put λ=(α+β)/2. Then

    PV²=D²−2xy cos λ,     VJ²=y²+t²−2yt sin λ,
    x/(H+A₀) ≤ tan((α+θ₀)/2) < tan λ.

The weak inequality is convexity of cot on (0,π/2) applied
at α/2, α/2+θ₀. Since p≤2xy cos λ, this gives t<2y sin λ,
as required. Thus J is strict at every other center, covers
the set by its unit disk, and if selected has just P,Q as
unit partners. Reflect for J′=Z(φ₀). Neither is tight to
a pin seeing the entire set within d.

As in HG §1 these transverse junctions and the ordinary
radial witnesses give positive arcs for all centers. The
radial point X(β) is strict in every other disk: use convexity
on QV except at U,V, where the squared distances are
(D−1)²+y²/D<1 and (D−1)². Reflect for Z(α). The arcs are
connected, occur in active order, and have no triple contact
as in G §1. The seam points and the ordinary radial witnesses
give unit-scale visibility also against virtual junctions.

We record explicitly the locality transfer from G §1.
For an ordinary junction W and an actual inactive site on
the boundary, a tie or greater distance requires support
at one end of the gap opposite W. Indeed the proof in G
uses the two facing diameters, sides and two-step chords
≤d, unit-scale witnesses, and the exterior tests on polygon
sides. These tests use ordinary opposite endpoints at an
ordinary side, the common mate at **each** seam, and the
two original supports of W at newly inserted sides if W
is exterior. Neither mate uniqueness away from the side
nor separation of seams is used. For J, distance ≥d from an
inactive boundary site requires support U by WJ<WU above;
reflect for J′. For two open-arc singles the two-way endpoint
test in G §1 thus permits only opposite mate lists or two
ends of an ordinary leg: each support must meet the opposite
of a gap incident to the other, interpreting the opposite of
a seam as its common mate. In particular a P-single and a
V-single cannot tie by virtue of the extra diagonal PV.

## 2. Partition of the arcs and of the accounts

Assume μ(1)>n. Use the cuts, polygon and strip order of H §§1–2
and the accounts of A §§1–3. Here are the transfers, including
the modifications where the two forks meet.

The actives and cut endpoints form the strict polygon. A cut
crosses all diameters, so it uses the ordinary gaps of one jump
and never splits a seam. Use O for an occupied jump, F,S,E for
vacancies with two, one, zero unit legs, respectively. Write
o,g,e for the numbers of O,S,E and c for the number of cut
endpoints. At O both legs are subunit; let a count missing
outer unit contacts in the ordered strips and κ those strictly
below d. The four possible contacts in a strip are from each
active bound to its corresponding opposite list end. Off the
polygon we have s ordinary singles, j ordinary junctions
excluding the seams, ε selected seams (0,1 or 2), and i pins
with no unit contacts. Here ordinary sites have active unit
partners only. An ordinary junction not on a seam requires a
vacancy by the occupied corner comparison in O §1 at the
facing diameters. With u=[PV=1], χ=[PV=d], r₀=u+χ we have

    n=2h+2+c+s+j+ε+i,
    μ(1)=2h+c+o−ℓ−g−2e−a+s+2j+2ε+u.

Indeed the cut staircases give c−o−ℓ cuts, with 4o−a arms.
Thus the required d budgets are

| account | allowance |
|---|---:|
| internal strips | c−o+a |
| pins | 2i |
| vacancies | g+2e |
| regular vertex (a nonhinge component) | 2+m |
| right and left outer panels of the hinge, each | 2+m |
| center, besides the pair PV paid separately at cost χ | 3−r₀+m |

Here each m counts the ordinary singles of its own account.
A component has two opposite lists supported by the two
active endpoints of its diameter. At the hinge take as
the right outer panel the V-list including J′ if selected,
and the Q-list **strictly above** θ=β/2. Reflect for the
left outer panel (P including J, and U strictly above α/2).
The center uses the remaining singles. It will count pairs
between the two inner lists

    X(θ), θ₀≤θ≤β/2,     and    Z(φ), φ₀≤φ≤α/2,              (2)

including J,J′ respectively if selected. The seam points are
not singles. A seam tie to the other **outer** half is
counted in that outer panel, not here.

To verify the division apply the bisector argument of G §2
at Q with leaves U,V. The bisector point X(β/2) is on C_Q
by (1), and any B with BQ≤d, BV≤1, BU≤d sees it strictly
within d; one may also exchange U,V. This algebra only uses
δ≤p, not actual feasibility of the radial point X(0).
In particular every ordinary V-position except J′ sees
that bisector strictly within d, and sees J strictly within
d by locality. Its ties on C_Q must be on the right outer
half, at the last selected position by the short-arc comparison.
Likewise a U-position other than J′ sees the bisector strictly
within d and sees J(Q,R) strictly within d by locality unless
it has support V (the already excepted J′). Thus it cannot
tie any outer Q-position. Reflect throughout. For J′ itself,
distance on C_Q is minimum at β/2 and strictly increases
on either side, by symmetry about QJ′. Thus there is at most
one participating Q-position in all outer-panel ties, the
last one if any. An R′-single sees Q,U,V within d, hence
both radial steps and the whole interval between them strictly
within d, and J strictly within d. Its ties on C_Q can only
occur on the wing beyond QV. The flank at Q toward R
uses only the outer half by G §2: its target N, the next
polygon vertex, has NQ,NU≤d and NV≤1 by the active scan
or cut arms. Its distance increases strictly with θ on C_Q
by the same ray-order proof (the ray QN is beyond QU away
from QV). All central positions are strict in the d-disk of
any pin by the radial comparison. The only exception to
bisector strictness needed for seam pairs is already included
in (2).

### Passing assignments and ordinary contacts

Use H §2 items 1–4 for the scan only. Their inputs are
the sides ≤d, strict visibility, D²<1+d² and consecutive
mate blocks, not δ≥p. At a slot A→B to a polygon neighbor B
one may charge BX=d with AX=1, at most once by ray order.
The right end has, with M the next polygon neighbor after V,

    V→M,     Q→N,     V→U (outer),     Q→P (inward).

The outer V→U slot can use an ordinary V-position or N
when VN=1. From U past Q toward N one must stop at N,
since UN≤d, and reaching it requires VN=1 in reverse.
To pass from P through U toward V and beyond PV requires
PV=1 and the first target M with QM=1 by the reverse
scan. If PM=d, charge **only** Q→P, not also V→M.
The inward slot otherwise uses an ordinary Q-position.
No second passing use is possible at the ordinary flanks:
the opposite facing target gives a diameter or cut;
a target farther across the seam cannot be reached past
the first subunit. This is precisely the split scan of
A §2 with the H passing exception just counted. Reflect
for the other two hinge sites. Nonhinge assignments are
unchanged.

For ordinary pairs use A §2's O exclusion and F,S,E inventory.
For clarity, at a vacancy use the two unit or subunit legs as
baselines for the two readings across the jump. The nearest
positions are the only possible equalities by the baseline
product rule. F can request opposite junctions; S the forward
reading, with the reverse reading for singles only; E either
reading, coincident pairs once. Pay the d-legs first. Requests
and their endpoint choices are exactly A §2: at S only a d-leg
with forward special; at E both d-legs and a special, or one
d-leg and two specials. With two junctions use either end,
with one use the single's end, avoiding the end paying a
junction mark in the one-request choice. Two-single assignment
cannot be at the hinge: the crossing rule would require a
V-single on the wrong side of VQ, excluded by U's disk, or
a Q-single on the inner side of QV, excluded by the strict
wing result above. The O exclusion uses the two support
edges crossing the cut. These local comparisons retain the
facing jump, its two diameters and the actual cut and ordinary
sites; restrictions only clip the arcs. All lengths are compared
with the original thresholds. No rank inheritance is needed.

### Marks, regular vertices and routing

Use the intermediate d-contacts in each pin disk as marks,
as in A §2. The enclosing width is ≤π/2. Subtract internal
pin pairs once; 2i pays except for active or ordinary marks
and one extra per pair of mutually marking pins. Cuts cannot
be marked and such reciprocal pairs cross every disjoint
longer edge, hence lie across ordinary jumps. The strip
and nesting calculations of A §2 use only the facing diameters
and their intervening cuts. The internal count is at most
c−o+a−κ minus twice the number of simultaneous steps with a
reciprocal, plus one per saturated strip (one cut, all arms
unit and both legs d). Reserve a half for such saturation
at each end. Use κ for the strict arm losses only at their
own ends as in A. Vacancy reciprocals require E, excluding
d-legs and specials.

As in H §3 neither pivot can be marked: for a Q-mark both
extremes at the pin would have to see U,V at distances >d.
Apart from Q the only possibilities are P and J′, and J′
is never tight. Indeed the extra active possibility requires
a mate or unit at each of U,V, by the active scan with the
two consecutive mate blocks. A leaf mark requires its ordinary
list empty. The other mark rules in A §2 hold on each ordinary
end: ordinary contacts at a pin occur on the outer wing
toward E or O, each support requiring an extreme mate,
with the same slot blocking and end loss. This uses only
the radial strictness at the pin, the corresponding leg or
arm and visibility. The seam junctions cannot be marked.
In particular a marked single at a vacant end excludes both
junctions there, and a marked junction excludes its opposite.

As in A §3 break the cycle at a jump with no marked ordinary
junction. Otherwise all jumps would be E with j≤h, giving
μ(1)−n=j+ε+u−2h−2−i<0. Assign marks on each path away
from the hinge, never to the hinge, at most one per regular
vertex. The regular accounts and their simultaneous transfers
are those of A §3: each sees both incident jumps on retaining
PU on the left, QV on the right, or QU away from the hinge.
The two immediate neighbors are distinct, including at h=4.
The two regular arcs, junctions and incident lists persist
by locality and positivity, with the same active and cut rays.
Extra mates are behind the facing ones. A marked incident
junction has the regular extreme, with the one-sided lens
inequality of A §3 in place of any assumption on the other
extreme. All vacant and occupied tests there use actual
comparisons, δ≤p and the matching barrier at the original
threshold. Thus one may use the ordinary costs, mark debits,
saturated-end savings and E transfers of A §3 without applying
a counting theorem to a subset. In particular transfers
between two regular ends or to and from an outer panel obey
the same opposite-demand and double-receipt checks.

## 3. Outer-panel bound and one spare

We detail the right panel, with reflection understood. Its basic
flanks are

    L₁: MY=d, VY=1,      L₂: NW=d, QW=1,     S₀: UY=d, VY=1.

Here L₁ uses the V-list, S₀ that list or Y=N, and L₂ a
Q-single of this panel. Write m₁,m₂ for the corresponding
single counts (V,Q respectively). Count r opposite ties
as in A §4, including adjacencies and assigned costs on
this panel. Thus include all d-ties between these lists
except the omitted forward special of A §4: when QM=1,
VN<d, the tie of J(V,R′) with the opposing single or
junction is already paid at S. No inward charge is included.

**Baseline.** With its extra marks, saturation and transfers
the panel fits 2+m₁+m₂. Here is the application of A §§4–5
in detail. Delete P for the panel comparisons, keeping
the fork V–Q–U. Relabel A's left (P,U,Q,M,N) as our
(V,Q,U,M,N). The ordinary V-list persists, with seam
J′ and the ordinary junction J(V,R′) at its ends; the
Q-list on the open outer half is unchanged, since J
clips only the inner side. J itself is not on either
outer list. The extra possible polygon use via P has
already been taken out and charged only inward. Neither
a marked position nor an ordinary pair needed for these
comparisons is created by the deletion. In applying the
inequalities we use just the original lists and marks;
we need no assertion that a restricted pin would retain
all its original extreme contacts.

Consequently A (2) gives

    L₂+r ≤ m₂+1,     L₁+S₀ ≤ m₁+1

with its sole exception m₁=0, MJ′=d, S₀ used. That
exception has QM=1, and L₂+r≤m₂ by the four-charge test
of G §3: in a vacancy its five labels are V,Q,U,M,N,
and if occupied no ordinary J(V,R′) is present. The
test needs no other diameter incident to U. In the
occupied case the inward polygon use, if any, is not an
extra L₁ candidate. At E a marked V-single overrun can
send as in A §5, using V's unique diameter mate Q.
The exclusions on receipt at Q use a sender on R′
within d of U by support order and the extra-mate
test in A §5. At O two marks and a reciprocal, if
present, suppress both ordinary flanks; saturation
uses A §5's contradiction to MJ′=d, with seam UV,
the two singleton cut endpoints M,N and UN≤d. These
arguments use no extra charge on the inward slot and
no availability at the opposite panel. This proves
the baseline.

**Extra spare.** Suppose

    PV=d,   J,J′ selected,   JJ′=d,

and both inward slots are used. Then this panel can save
one unit on its baseline (one such saving suffices).

The Q→P use is by a single X=X(θ) with θ₀<θ<β:
inward passing would need PV=1, and PX(β)<d by
strict convexity on QV, so the position is not the
ordinary junction at the outer end. Moreover

    sin(β+α/2)−sin(θ+α/2)
      = (D−1)(D+1−x²−δ)/(2Dx).

Since D+1>2x²+δ, and cos(θ+α/2)<√(1−x²/4),
the mean-value inequality gives

    β−θ > (D−1)x/(2D√(1−x²/4)) ≥ θ₀.

The ray QJ′ bisects the two mate rays. Thus X is strictly
nearer to J′ than J is, and XJ′<d. In using this spare
assume θ>β/2: otherwise X is a central single, already
contributing the needed one unit to that account instead.

X is not tight at a pin, by the radial interval. If
another Q-position occurs later than X, the single X
has no ordinary tie here (only the last can), cannot pay
L₂ by strict increase, and is neither sender nor receiver
of an E transfer: these are at the extreme single toward
this end. It is not a two-single assignment either.
Thus applying the baseline with X omitted from this list
saves one. Equivalently remove the point for these local
comparisons: it participates in no paid panel pair and
no used comparison needs the nonextreme single.

We may therefore suppose X is the sole outer Q-position:
no earlier position on (θ₀,θ) is possible by its P-distance.
We show L₂=r=0. For any V-position Y, including N if VN=1,
we have PY≤d. For N this follows by the scan at R or cut
contact order. At V the rays VP,VQ,VJ′,VY are ordered
as written, allowing coincidence of the last two; VX lies
on the J′ side of VQ since θ<β. Indeed VJ′ begins
the clipped arc and VN, if a unit, lies beyond that arc
by polygon order and exclusion of the forward step in
the vacancy, or the cut comparison on ordinary positions.
All the rays are acute to VQ. With ρ=VX<1, PX=PV=d,

    cos ∠PVY ≥ 1/(2d) > ρ/(2d) = cos ∠PVX.

Hence the ray VX is strictly beyond every such VY,
so XY≤XJ′<d. If VN≤d then N sees U,V,Q within d,
so NX<d directly by strictness at the two radial steps
and angular interpolation. This proves the claim.

We verify that all other debits still leave the unit.
At a vacancy without marks or receipts we need at most
m₁+2, automatic even in the exception. The occupied
saturated case uses ≤m₁+1 by the exclusion of MJ′=d
above, leaving the required half as well. No V-mark
is possible since J′ is present, and X is not marked.
In an unsaturated strip an ordinary V-single mark or
end reciprocal uses its reserved arm losses (even both
together fit since the reciprocal requires two); the
second ordinary mark is absent. At E, L₁+S₀≤m₁+1
since QM≤d. Thus one V-single mark or one receipt is
affordable. They are exclusive as in A §5: a receipt
at V excludes the mark there and a receipt at Q would
require X on the wing beyond QV. No E overrun is needed.
This proves the saving including simultaneous costs.

## 4. The two inward slots

Besides PV, the center need only pay the two inward
slots and all d-ties between the lists (2). There is
**at most one** such tie. Indeed for fixed Z(φ) the
direction QZ(φ) has angle at least β/2 to QU on the
upper side. It starts at that angle for J′; on the
whole range φ₀ to ω its derivative has sign
D cos φ−1, changing at most from positive to negative,
and the terminal angle is ω. Hence X(θ)Z(φ) decreases
strictly in θ up to β/2; likewise in φ by reflection.
All such pairs are subunit since ordinary sites have
no inactive unit contact. Only the two first positions
can realize d.

Thus 3−r₀+m suffices unless r₀=1, both inward slots
are used, the tie occurs, and m=0. The latter two
conditions give selected J,J′ with JJ′=d. For PV=d
the extra spare in §3 supplies the needed unit.

For PV=1 we show that the inward use is impossible.
Reflect J′ across QV to L. In the reflected seam frame
write H=√(D²−y²/4), A₀=√(1−y²/4). Then

    VL=VP=1,     UL² = 1+2p y² H/[D²(H+A₀)] < D².

Indeed reflection adds four times the product of the
heights of U,J′ above QV to UJ′²=1; these heights are
yH/D and py/[2D(H+A₀)]. For the strict inequality
use y<1 and D²A₀>H by squaring. The rays VL,VP are
on the same side of VQ, opposite VU; each is acute to
VQ and so is VU. Since UP=D>UL, it follows that
∠QVP>∠QVL=∠QVJ′. Thus, since X(β) is between Q,V,

    PX(β)>J′X(β)>J′J=d.

The last strict comparison uses the bisector QJ′ and
θ₀>0. Any Q→P use would be at unit distance from Q
with distance d from P. An ordinary position must then
have θ>β; a passing active or cut M is also strictly
beyond QV by polygon order, and acute to QV (VM≤1).
In either case its distance to J′ is strictly larger
than J′X(β), impossible since J′ has just U,V as
unit partners and is inactive. This proves the claim.

Summing the simultaneous accounts gives the theorem.
All comparisons are at the actual three largest distances
of the original set and include δ=p. The proof is analytic.
