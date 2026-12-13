# Five consecutive diameter edges: the complementary two-rank bound

Suppose that the largest three distinct distances of n distinct
planar sites are D>1>d in this scaling, and that their entire
diameter graph is one path v₀,…,v₅ with any number of isolated
sites. Put p=D²−1, δ=1−d². A cut is a unit pair of isolates.
Write ℓ for the number of connected components of the cuts
on participating sites, minus one, or zero if there is no cut.
Let μ count unordered pairs.

**Theorem.** If 0<δ≤p and d/D≥(√5−1)/2, then

    μ(1)+μ(d) ≤ 2n+3−ℓ.

Together with the complementary heptagonal result below this
gives the displayed bound throughout 0<δ≤p. No richness
assumption is made. The sum bound itself is not a second
rare-distance assertion.

We use the following local references:

* [B: five-edge rigidity and middle contacts](../five-edge-heptagonal-rigidity-2216/theorem.md);
* [L: the connected path](../connected-long-diameter-path-2196/theorem.md),
  [C: the wider estimates](../connected-eight-nine-diameter-paths-2201/theorem.md);
* [R: linear windows](../path-forest-two-rank-sum-2171/theorem.md),
  [A: shared panels](../adjacent-diameter-hinge-account-2146/theorem.md),
  [H: the single hinge](../low-deficit-diameter-single-hinge-2094/theorem.md);
* [G: split geometry](../low-deficit-single-fan-diameter-2064/geometry.md),
  [F: split payments](../low-deficit-single-fan-diameter-2064/theorem.md),
  [J: marked junctions](../low-deficit-separated-diameter-forks-2076/theorem.md),
  [K: shared fork payments](../low-deficit-adjacent-diameter-forks-2083/theorem.md).

We check the short closure against L §§2–4. In particular,
the two end windows here share a diameter, and one ordinary
side can itself be a unit **and** a window diagonal. There is
no application of a global matching or path bound to a subset.

## 1. Positions and supports

Use path indices also for the corresponding sites. By B §§1,4
the strict active polygon (the diameter endpoints) has order

    0 2 4 ; 1 3 5,

and the four seams 02,24,13,35 have length ≤d. We have

    D<1.261,   p<.591,   d²>.552,   D²<1+d²,
    D/d ≤ (1+√5)/2 < 1.619.

The only ordinary jump has opposed gaps 50 and 41, with
legs 04,15. The side b=05 is ≤d: scan at 0 from 1 past 3
toward 5, using the [strict scan](../exposed-targets-pinned-distance-degree-1899/theorem.md)
at scale D. The side 41 may be one; it is the middle of the
three diagonals 03,14,25. All active pairs are now listed.

Write Cᵢ for the arc of the common active unit-disk intersection
supported at i, and J(ab) for the junction of neighboring support
arcs. These are geometric positions, actual only if selected
as sites. As in L §2, each seam has its strict witness.
Indeed H §1 uses for a window P,U,Q,V only PQ=x≤d<1,
UV=y≤d<1, PV≤1, D²<D+1 and
2θ₀≤2(D−1)/√3<π/4<acos(D/2). Thus the inner tilt θ₀
is strictly below half the mate angle β=∠UQV, and
VJ(PQ)<UV. Apply this on both sides when the two supports
each have another mate. All points seeing the supports within
one are strictly closer to the seam than to the pivot by
height projection. This proves positivity of the arcs,
unit visibility even against virtual positions, the clipping
at interior pivots, cyclic order and absence of triple support
as in L. The radial step toward a terminal leaf is strict at
other disks by convexity and (D−1)²+1/D<1. A selected seam
has no unit contact off its two active supports.

The actives and cut endpoints form the strict polygon of L.
Each cut crosses all diameters so separates the two parities,
and joins precisely the ordinary gaps. Cut endpoints and
arms use the order of [the occupied strips §1](../pure-matching-all-cut-pairs-2040/theorem.md),
called O below. These comparisons use the two facing diameters,
the cuts and crossing, independently of δ. With cuts both
legs are subunit, the only possible active unit partners of
a cut endpoint are the opposite bounding ends, and noncut
ordinary junctions of this jump are impossible by O's opposite
corner argument. This argument needs only bases ≤1: exterior
sites project strictly between the two ends and the feasible
corner lies on the inner side. For the latter, even a side
of length one has its forward unit step excluded (the other
end is active); use the terminal radial witness or the
two-diameter restriction. Each cut site in a gap sees both
ends at distances strictly below the side length, by
[the exterior comparison (1)](../matching-junction-locality-1963/theorem.md).
Thus the subdivided sides are ≤d, including the subsegments
between cut sites by the same exterior test on the chains
(or the half-lens argument: any two sites in a single
gap lie strictly on the same side of a facing diameter, and
are within one of its ends, whose separation is D>1;
the same closed half of this lens has diameter <1).

Outside the polygon lists distinguish ordinary sites, with
one or two active unit partners and no others, and pins,
having no unit or diameter partners. An ordinary single
has one support, a junction two.

## 2. Actual scans and virtual endpoints

The only exceptional side in an actual scan is 14 when
it is one and there is no cut. The far-chain argument of G §1
still applies. Every other side seen from its outer closed
half-plane loses both endpoints as possible unit or d targets:
use the exterior comparison with the opposite witnesses,
or the common mate at a seam. The two endpoints of 14
are each on a short incident side as well. If the viewpoint
is exterior across 14, these endpoints either are excluded
on another side or are ends of the far chain, not internal
vertices of the near chain. On the line itself the viewpoint
in the unit disks lies on the open segment, and the far chain
is in the inward semicircle, with its end rays opposite.
The acute scan from a unit support to a d target uses an
angle <π/2 by D²<1+d², so no near-chain site need be scanned.
For the cut polygon the outer-side test uses the cut or
active witnesses as in L §2. Thus the ordinary flank and
first-subunit tests on the actual polygon persist.

For G §1 locality at an ordinary junction W, first suppose W
lies in the active hull. Use the quadrilateral of the four
facing vertices as in G. If deleting the one or two supports
of the tested site X could remove W, one of W's supports
would be deleted. Its removed cap (deleted vertices with
the adjacent flanking vertices) lies in the closed unit disk
about that support, so cannot contain the nonactive point W
at distance one from it by strict convexity. Here are the
short-order checks. For support 0 or 5 all vertices within
two steps are within one. For support 1 the only exception
within two steps is 2 across 4. This matters in the cap
only on deleting both 1 and 4, which gives X=W. Reflect
for support 4. Thus for X distinct from W the convex
combination argument gives XW<d when X has neither opposing
support.

For exterior W, insertion is across the opposite side by
the two crossings in G §1. At J(14) the new sides are
strictly below 05≤d. At an **actual** J(05) the new sides
are strictly below 14≤1, thus ≤d. So G's augmented scan,
with the same unit witnesses and the original two supports
as witnesses for the two inserted sides, proves locality
here too. In particular a tie to a selected ordinary junction
requires a support of the opposite gap. For seam junctions
use projection to the pivot.

The open-single test in G compares to virtual arc endpoints.
For C₁,C₄ the only ordinary endpoint is J(14); C₂,C₃
have only seams. Thus the preceding proof suffices on
all four. The unproved virtual comparison at J(05) could
matter only on C₀,C₅. For one leaf and one nonleaf single,
apply the endpoint test on the nonleaf arc: the only
possible leaf supports are its mate or a leg endpoint,
by the displayed order, since the opposite of a seam is
its pivot. Similarly for two nonleaves. We give separate
exclusions for the two leaf cases.

* Two singles at the same leaf, say 5, are on the same side
  of its radial ray toward 4 by clipping at the seam 35.
  Indeed the arc starts at J(35) strictly toward 3 from
  54; the radial position itself misses the disk at 3
  since the unit step from 5 toward 4 has squared distance
  1+|v₃v₅|²(1−1/D)>1 from 3.
  Each single makes angle <2 asin(d/2) with that ray:
  its distance to 4 is ≤d and D²+δ>D(1+δ).
  Thus they cannot tie. Reflect at 0.
* For singles on different leaves, each single is strictly
  within d of the other arc's seam endpoint by projection.
  A d-tie would therefore require both distances to J(05)
  to exceed d, by strict endpoint maximality on the open
  arc. The two leaf arcs would then have total angular
  span >4 asin(d/2).

  Orient the active order above counterclockwise and let
  γ be the positive turn from 54 to 01 (directed rays).
  It is <π: these are inward diameter normals at successive
  actives 5,0, and the opposite normal 45 occurs later
  at 4. In this turn the seam ray at 5 comes strictly
  after 54, that at 0 strictly before 01, by the two
  clipping signs. Between them the two arcs turn positively
  in order with a jump of 2 asin(b/2) between the radius
  rays at J(05). This reading does not wind: 5J(05)
  and 0J(05) are acute to their respective mate rays,
  the swept deviations toward these two junction rays
  are each <π/2 and the intervening jump is ≤π/3.
  Hence the arc sum is less than γ−2 asin(b/2).
  The difference of the vectors 54 and 01 has norm
  2D sin(γ/2)≤1+b by regrouping through 14,05. Thus
  the arc sum is less than

      2 asin((1+b)/2)−2 asin(b/2) ≤ 2 asin((1+d)/2)−2 asin(d/2)
                                  < 4 asin(d/2).

  The function increases by differentiation, and the last
  inequality follows by the triple-angle formula from
  d(3−d²)−1−d=(1−d)(d²+d−1)>0. This is a contradiction.

This proves the ordinary-pair inventory with no assertion
of general locality for a virtual J(05) across a unit 14.

## 3. The dual side and the slot table

Use either orientation of the terminal window as follows.
Let M,N follow V,Q on their rows in the polygon with cuts,
and let T₀,N₀ be the corresponding next active vertices.

| P,U,Q,V | T₀,N₀ | T₀U | N₀U | PN₀ | VN₀ |
|---|---|---|---|---|---|
| 2,3,4,5 | 0,1 | 03 | 13 | D | 15 |
| 3,2,1,0 | 5,4 | 52 | 42 | D | 04 |

The forms are parallel in A §2; the two nonfacing mates
are now connected to **each other** at D. We do not treat
them as independent edges or delete them. The lists of the
two panels are exactly the V-arc from J′=J(UV) to J(VT₀),
and the Q-arc strictly after the bisector W₀ of QU,QV,
ending at J(QN₀), for each of these two readings. The extra
clip J(PQ) lies strictly before W₀ by §1. The two panels
have distinct single lists but use the same two ordinary
junctions. At a cut N is a cut endpoint with NQ,NU,NP≤d
by §1 and the arm order; at a vacancy N=N₀ and PN=D.
In both cases NV≤1 and NU≤d.

As in H §2 each slot A→B toward the next polygon site counts
a pair BY=d, AY=1, at most once by ray order. For the panel
these slots are V→M, V→U, Q→N. Its inward neighbor Q→P
belongs to the window. The slot Q→N must still be on
the **outer** half of C_Q. For NQ≤d this is G §2 since
NU≤d and NV≤1. The angular order is the same for NQ=1:
from Q the ray QN is beyond QU away from QV; the arc
lies strictly between the neighboring active rays. This
last assertion follows from J(PQ) inside triangle PQU
and the forward unit steps along either neighboring ray
being outside its opposite mate's disk (at length one
the step is the neighbor itself). Thus NW increases
strictly as W runs along C_Q toward J(QN₀). It remains
to check NW₀<d when QN=1.

For NV≤d put H₀=√(D²−UV²/4). By G §2's identity,

    H₀(NW₀²−d²) ≤ H₀−D²+(H₀−1)δ < 0,

since H₀≤D and the last upper bound at D is
(D−1)(δ−D)<0. Also the radial position W toward V
has NW²≤2−D−δ/D<d² by interpolation on QV. Thus
the entire subarc from W₀ through that radial position
is strict when needed for a before-radial saving.

For NV=1 let x=PQ, y=UV, z=NU. In B (1) the diagonal
QN=1 uses the lengths z,x of the window N,P,U,Q;
PV≤1 uses x,y. Strict increase of the subtracted
expression in either length gives y≥z. Hence y≥1/2
by NV=1. Now ∠NQV=acos(D/2) includes β=∠UQV and

    NW₀² ≤ 2−2cos f(D),    f(D)=acos(D/2)−asin(1/(4D)).

Indeed β/2=asin(y/(2D)), and f stays positive since
√(1−D²/4)>1/(4D). It decreases:
f′=−1/√(4−D²)+1/(D√(16D²−1))<0. The right side
is 2−√(D²−1/16)−√(1−D²/4)/(2D). For D≤23/20
it is <.600 by evaluation at 1, and d²≥.6775.
For D≥23/20 it is <.523 by evaluation at 23/20
(√1.26>1.122 and √.669375/2.3>.355), while d²>.552.
This proves the dual-side test without assuming 14<1.

For passing pairs use the actual lifted scan of L §2,
with visibility and rank order as in §§1–2 above.
There are six advances per half-period before adding
cut sites; the scan has at most two on each coordinate.
For clarity all active d possibilities beyond legs and
window diagonals are:

| pair | necessary units at vacancy | payment |
|---|---|---|
| 24,13 | respectively 04,15 | XZ, respectively 0→2,5→3 |
| 02,35 | respectively 04 and 25, or 15 and 03 | XYZ, respectively 4→2,1→3 |
| 05 | 03 and 25 | XYXY, 3→5 or 2→0 |

For example 02 passes 4 from 0 and 5 from 2; 05 passes
3 and 2. With cuts the rows requiring unit legs are
impossible, and the same XZ and XYZ words use the actual
flanking polygon sites; passing through an internal cut
cell stays within the strip as in L. XYXY need only be
paid once. The ordinary side 14 is paid as a diagonal
and never as a leg or an extra slot. If this diagonal
is one, moving beyond it on the far side toward 2
from 4 at 1, or toward 3 from 1 at 4, meets a mate.
There is no second assignment from going around the
short polygon. The two strict scans give exactly the
outermost-support slot rule of L for ordinary-to-polygon
pairs, with NQ=1 handled above.

## 4. Pin marks and vacancies

Use the marks of L §3 on intermediate d-neighbors
of a pin, between its two extremes. B §4 gives span
<2π/3 and the full middle comparison, including
WT<max(WL,WR) when W is a different site and both
of its distances to the extremes are ≤d. Thus marks
are unique per target, since no other pin can see it
at d. Subtract internal pin pairs once, leaving the
2i pin budget, active and ordinary marks and one
extra unit for each reciprocal of two pins marking
one another. No positive degree assumption on pins
is needed. The crossing and nesting test of L §3
uses only strict bracketing of the marked ray between
its extremes and the closed halves of the d-lens.
A reciprocal crosses all disjoint longer edges; hence
its placement uses the sole jump. In a vacancy it
requires E, excludes d-legs and specials, and costs
one at most, as in F §2. At occupation the same
ordered arms and simultaneous steps apply.

Cut sites cannot be marked (their partner would be at
one from three common d-neighbors). Similarly an active
leaf mark precludes any inactive unit partner. An
ordinary mark requires some mate of **each** support
among the extremes. Seams and central positions are
strict by projection and radial interpolation. For
a pivot U between P,Q, both extremes would have to
see P,Q both above d. A nonmate seeing both at one
is impossible by the active order (the two available
unit flanks of a block of one or two mates in a hexagon
are not adjacent); the inactive choice is the strict seam.
Thus as in R §2 both extra mates T,V must occur with
TQ=PV=1. This rules out terminal pivots. For the
others TV is a leg, so TV≤1. In the frame P,Q=(∓x/2,0),
U=(0,H₀), put T,V=(±b₀,H₀−L₀), pin=(0,s₀).
Their coordinates and identities in R §2 give

    s₀=H₀−d,    b₀²=L₀(2d−L₀),    4L₀s₀=p,
    4L₀(1+δ/p)=2d+s₀+x²/(4s₀).

Indeed T,V have the same positive height by the
D,1 equations and convex order; the upper pin position
at H₀+d misses P. Since 0<L₀<H₀≤D<1.619d and
2b₀≤1, we get L₀/d≤1−√(1−1/(4d²))<.261; the
larger root is excluded. If d²>4/7 the bound is <1/4,
impossible. Otherwise p≥δ≥3/7 and B (1) gives
p≤2xy≤2x for the adjacent seam y. Then the right
side is ≥2d+x≥2d+3/14 by AM–GM, whereas the left
is <2.088d. Thus no pivot can be marked.

### Vacancy and receipt checks

Use L §3's allowances g+2e on vacancies (one at a
single unit leg, two at none), with the table of A §3.
All tests use the two facing diameters 01,45.
Restricting to these four for a geometric comparison
retains the ordinary junctions and the indicated
single positions. Their radial steps are strict by
D²<D+1. The ordinary gap lengths in this restriction
are b≤d and l=14≤1, not necessarily l≤d. Here are
the checks at this changed bound.

* For F the [full-jump test](../separated-missing-cross-legs-1939/theorem.md)
  uses two positive bases ≤1 (their difference has
  absolute value <1), the two unit legs and singles
  seeing other actives within d. For S the
  [reverse test](../reverse-single-jump-obstruction-2023/theorem.md)
  compares singles and the opposite mates; its ≤d
  assumptions are distances from singles, not from one
  pivot to the other. The baseline-product test in
  F §2 uses the leg length ≤1 and ordinary pairs
  ≤d. It applies up to either baseline length one:
  the arcs are on the same side, since a forward step
  along the leg is at or beyond the other end, outside
  its mate's disk, and the backward step misses its
  own neighboring disk. Thus pay legs first, then the
  nearest-pair readings and requests of F §2. A two-single
  request is impossible by clipping at the leaf and
  the pivot wing: a single on T₀ sees U,Q,V within d
  and J(PQ) strictly within d by projection, so it cannot
  tie a Q-single before or at QV. At O the two support
  edges cross the cut, giving the exclusion in K §3.
* At a vacant ordinary mark the one-leg test in F §2
  still puts it at E. For a marked single apply the
  [strict lens comparison](../strict-lens-matching-mark-obstruction-2015/theorem.md)
  with the facing mate. Its exterior and lens proof
  allows either side length up to one: in the proof's
  notation b/(2d)<1, the quadratic in r has endpoint
  bounds b²≤1 and 1+b²(1−1/d)≤1, and TP≤1<D suffices
  for the acute angle. Thus both junctions are absent
  and the corresponding leg is strictly short. For
  a marked junction the opposite exclusion likewise
  uses only the projection and the two lens heights,
  since both bases are <2d. The [opposite flank suppression](../high-deficit-isolated-empty-jumps-1991/theorem.md)
  §4 item 2 also holds: a marked X exterior across
  a side has both endpoint distances strictly below
  the side, hence ≤d even at side length one, since X
  is actual. The interior-side test on each inserted
  edge therefore excludes a d-contact from its outer
  side. The unit ray to one end and a proposed d-ray
  to the other are acute to one another by side ≤1;
  scanning past visible X gives the same contradiction.
* Assign a mark on J(14) to one pivot; a mark on J(05)
  to one leaf. The nonowner counts ordinary contacts
  only. The pivot rule needs just some mate as extreme.
  At a leaf both supports have unique mates, so when
  both legs are d use J §1 for the repeated-participant
  obstruction. In J's notation b=05≤d and l=14≤1.
  Its proof through (1) uses only exteriority, the
  isosceles trapezoid with positive bases, the equal
  d-contacts with the pin, and d≥l/2. The subsequent
  sign of g and angular exclusion use (1), ρ<A₀,
  δ≤p and PW≤d. Thus no l≤d is needed. With one d-leg
  the one-request choice avoids the owner, as in A §3.
* K §4 and A §4 apply in **parallel** form. Only a
  terminal leaf single can send. Two senders exclude
  each other's alternative special by the scan through
  the exposed sending position; each facing leaf has
  a unique mate. With just one sender B₀ at V the
  only no-spare case has VN₀=B₀T₀=d, QT₀<d and
  B₀C=d at an N₀-single C. Then QC<d by the common
  d-circle comparison (separation ≥√(4d²−1)>1,
  with an inactive participant). The receipt misses
  its flank and cannot repeat since it is on the wing
  past N₀T₀. A T₀-single mark would shorten VN₀.
  If C is marked, the T₀ extreme fails by the same
  two-circle test and the other mate P fails by K §4's
  cone test: CT₀,CP≤d, B₀P≤d, B₀N₀≤1 and
  B₀T₀=B₀C=d. In particular the rays CT₀,CP are
  on the same side of CN₀, each more than acos(d/2)
  from it by the diameter lengths, while B₀ and the
  pin are within this half-width and see both targets
  within d. The two angular distances vary strictly
  together, precluding reversed equality. No unit
  upper bound on PU is assumed. There is no regular
  component or regular transfer.

## 5. Basic panel test and saturated strip

Use L §3's two panel bounds of two plus the corresponding
singles. More explicitly, on each panel H §3 and F §§4–5
count V→M and V→U (the latter can also use N at VN=1),
Q→N, and opposite-list ties including assignments. In
the list comparison F (2), ties share the last Q-position
by G §2 and H §2: V-positions other than J′ see the
bisector strictly within d and the other inner endpoint
J(PQ) strictly by projection. The angular comparison for
an N flank uses only VN≤1, and if VN=1 the repeated
tie obstruction uses N as a third intersection or the
junction at N itself. In particular it does not require
QN<1. The marks and receipts of §4 have the owners in
A §§3–4 on these same lists.

The sole four-charge exception to test has no V-singles,
J′ selected, MJ′=d and V→U used. Since MU≤1
(including 03 or 25 at vacancy), projection gives
MJ′<MQ, hence MQ=1. At occupation the opposite ties
vanish as in F §4. At vacancy the only obstruction left
requires X=J(VT₀) selected, XU=d and VN∈{1,d}.
Indeed if V→U uses N then VN=1, NU=d, and XU>NU
by the ray order in F §4: N lies past X on the V-circle,
away from J′, toward VU. This would contradict XU≤d.
The remaining obstruction needs a Q-position W with
XW=d and WN∈{1,d}.

**Exact certificate.** Apply C §1 with its local
(T,P,Q,N,U) equal here to (T₀,V,U,N₀,Q). We retain
all its contact hypotheses, but allow

    p≤3/5,     TQ,UN ∈ (0,d] ∪ {1},     TP,PQ≤d.

In particular TQ can be 03 or 25 and UN is 14.
The equality TP=PQ=b in the certificate's notation,
the sign choices, Ptolemy test z=p/(2b)≤1/2 and
all expressions through C's final q test are unchanged:
the angle TPQ and heights use the same cyclic order,
the strict sine comparison needs b<1, and the two
relaxed side bounds enter only as interval discards.

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt).
The [checker](verify.py) uses C §1's integer enclosures
in units of 2⁻⁴⁰, including the normalized lower test
at ν=0. Starting separately at ν=0,k with 0≤b≤1,
0≤z≤1/2, each split keeps both closed halves, even
on a test boundary. Discards require p>3/5, k≤0,
v²<0, horizontal UN² component >1, or a TQ² or
UN² test strictly above one or strictly in (d²,1)
throughout the box. In the last test UN² is
(2+ν)²z²+(u−v)². The remaining leaves prove the
quadratic conditions of C, then

    0<q<k                                           at ν=0,
    q<k/(1+k) or k/(1+k)<q<2k/(1+k)                 at ν=k.

Neither allowed equality for WN is possible. At formal
b=0 or z=0 use C's normalized lower test only as a
certificate for positive b,z; no interval division by
zero occurs. There are 18 and 113 leaves respectively.

**Strip.** Use the ordered strip account and adjustments
in L §3: simultaneous steps with a reciprocal are charged
there, and missing arms strictly below d pay the corresponding
end marks and reciprocal. Both marks with a reciprocal block
both outer flanks and leave at most one opposite tie and one
seam slot, with at least one single on each list as in F §5.
An active leaf mark empties its list, and precludes a unit
arm there. The only saturation test is one cut, four unit
arms and both legs d. Both actual cut targets are within d
of the extra mate U, since it is not a bounding active.

In C §2's notation for saturation, one base is ≤d, the
other ≤1; the half-base parameters satisfy 0<α,β≤π/6
with at least one inequality strict. Hence as in O §1,

    x,y<.52,     √3 xy<p≤2xy,     p−δ=x²y²,     δ>p/D

(the last follows also from D(D+1)<3). For one slot
write its tilt coordinates w,z as in C, so w≥D/2,
z>0. The coefficient argument giving z<p is unchanged.
Then (1−w)/z=z/(1+w)<.334 since z<.6. If z≥3p/4,
the identity for 2vz would require

    2√5/3 < 2·.26·4/3 + 1.56·.334,

impossible. Thus z<.45 and (1−w)/z<.238. Now z≥p/2
would require 2√5/3 < 2·.52+1.56·.238, again impossible.
This gives z<p/2, and the reflected slot is excluded
by the mutual squared distance in

    [(2−D)²,(2−D)²+p²) ⊂ (d²,1),

using p²/(D−1)=p(D+1)<1.36<2−(D−1).
For the last seam exclusion in C §2, saturation with
the tested seam flank would give, in those coordinates,

    0<M_y<(D+1)p/6<.377p,       M_y<1.131·.52 b₁/√3<.34 b₁.

The same first-quadrant argument using PN=1 and QN≤d
in that seam frame gives the leftward sign, impossible
since 2H M_y<2·1.261·.377p<p. Thus the half-unit
saturation charges fit separately at the two different
panels even though the cut is shared.

## 6. Inward payments and the opposite mate at D

Apply R §3 to the three windows, orienting from 0 to 5.
The central single lists are clipped at the mate-ray
bisectors as in L §4. Pay each bisector at most once,
in the earlier window at an internal pivot and in the
window at a terminal pivot. The strict seam projections
of §1 and ordinary comparisons of §§2–3 give the same
partition: no two singles tie across the wrong halves,
and seam-junction ties to the common pivot go with their
corresponding halves. Each window has at most one inner
tie by strict monotonicity. It has budget 3−[PV≥d],
plus the diagonal if at d, and can use a single of its
own in a tie. For a seam-pair tie with both inward
slots used and PV≥d, the reflection at PV=1 still
excludes this case: the passing position, if any,
is strictly beyond QV by the actual polygon order.
For PV=d use R's directed request at Q.

Here are the strictness checks for that request. The Q→P
slot then needs a Q-single X before QV: the radial
position sees P strictly within d by interpolation
on QV even when PQ=d. At interior Q, the far endpoint
of its arc projects strictly from V since P sees the
two supports within one (the index-four chord is a
leg). The tilt comparison XJ′<d uses D+1>2x²+δ,
strict since x≤d. If X belongs to the next window,
its possible tie there would require a V-position Y
of that window with PY≤d. This last bound holds also
for the middle window P=1,V=4: the additional support
at 1 of J(14) is on the **outer panel**, not in the
next window. That inner V-list uses singles or the
seam supported by 2,4. For P=0,V=3 no neighbor of
V is P. Thus R §3's cosine comparison applies to
the required Y and the single cannot be double spent.

If X instead belongs to the terminal panel, the
V-positions there see P within d (2 and 5 are not
adjacent supports). Thus again XY≤XJ′<d for every
such position. To use A §5's before-radial payment
we check the neighbor N. For VN<1 use §3's strict
radial bracket when QN=1; otherwise use G §2 and
convexity as usual. For VN=1 at occupation PN≤d
gives R's cosine test. But at vacancy PN=D, so
another proof is needed.

Suppose XN=d there. We have PV=PX=d, QX=1, VX≤d,
PQ≤d and QV=D. At P the angles made by PV,PX
with PN are respectively

    acos((d²+p)/(2dD)),      acos(D/(2d)).

Both are acute, the former larger and the latter
at least π/5 by d/D≥(√5−1)/2. Since ∠VPX≤π/3,
both rays are on the same side and

    a=∠VPX=asin(D/(2d))−asin((d²+p)/(2dD))>0.

At V, ∠PVX≥π/3>acos(D/(2d))≥∠PVQ.
By the angle triangle inequality the closest possible
comparison at radius D from V is on the side toward
VX with angle acos(D/(2d)) from VP. Call this point
Q*. Thus PQ*=d and ∠VPQ*=2 asin(D/(2d))>π/3
on the side toward PX. Hence

    1=QX ≥ Q*X = 2d sin(asin(D/(2d))−a/2).

In fact the right side exceeds one. It suffices that

    asin(D/(2d))+asin((d²+p)/(2dD)) > 2 asin(1/(2d)).

Both terms increase with D at fixed d, the second
argument being (D−δ/D)/(2d). Take D₀=√(1+δ)≤D.
Write A=asin(D₀/(2d)), B₀=asin(1/(2d)).
Then 0<2B₀−A<π/2, since A>B₀ and A<2B₀
by D₀²<4−1/d² (use d²>.552). Comparing the second
sine at D₀ with sin(2B₀−A) reduces to

    2d²+D₀²(2d²−1) > D₀√((4d²−1)(4d²−D₀²)).

Both sides are positive and the difference of their
squares is 4δ²(1−δ)²>0. This proves the strict
angle test, contradicting QX=1. Therefore XN<d
since X is a single.

Thus the unused single of A §5 is available even
in the vacancy with PN=D. Each demand uses only
its own directed Q, here respectively 2,3,4; no
jump credit or mark is counted a second time.

## 7. Sum

Let c count cut sites, a the number of missing unit arms, o indicate
occupation and g,e indicate vacancies with one or zero
unit legs. Write j for ordinary junctions other than
seams, ε selected seams, i pins, s ordinary singles,
v unit window diagonals. The one strip or vacancy,
pin, two panel and three central accounts give

    n    = 6+c+s+j+ε+i,
    μ(1) = 2+c+o−ℓ−g−2e−a+s+2j+2ε+v,
    μ(d) ≤ c−o+a+2i+g+2e+4+3·3−v+s.

This proves the displayed sum, without any conclusion
at δ>p or for shorter paths.
