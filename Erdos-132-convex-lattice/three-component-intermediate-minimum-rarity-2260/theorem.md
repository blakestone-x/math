# Minimum-distance rarity from three diameter components

Let n distinct planar sites have three largest distinct distances
D>1>d, after scaling, and minimum m. Write μ for multiplicity
on unordered pairs and δ=1−d².

**Theorem.** Suppose the diameter graph has at least three
nontrivial components, and

    m < D−1,          δ/m + m > √3.                            (1)

The graph need not be a forest. If λ=μ(1)−n>0 then μ(m)≤n.
In particular there are two rare distances (the diameter and
either the second or the minimum), with rare meaning at most n
occurrences. This is not a claim at m=D−1 or at equality in
the second test.

There is no hypothesis on leaf separation, on unit cuts, or on
the number of sites incident to none of the three largest lengths.
Compare [2120](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md),
especially test 2: here the component, support and count conditions
are relaxed, and the scalar condition in (1) follows from
(δ/m)²+δ+m²>3. As in
[2257](../strict-separation-shortest-distance-rarity-2257/theorem.md),
we spend the second-rank excess against the minimum.

## 1. The account

Let A denote the diameter endpoints, B the other sites with a unit
partner (active or not), I the remaining sites, with sizes a,b,i.
Write L for the number of diameter leaves beyond the first per mate;
v counts the B sites with at least two active unit partners and
none in B. All counts are original. Taking one diameter per component
gives three lines, two of which make unoriented angle at most π/3.
Adding vectors with that angle and regrouping across components gives
√3 D≤2, since every cross distance is at most one. In particular

    D ≤ 2/√3 < 1.155,   m < .155,   δ > m(√3−m) > 4m².       (2)

The active minimum argument and unit ledger from 2257 §§1–2
(commit 912258f7184d77f83b00326780b71a1e08a16ce4) give

    # minimum edges touching A ≤ L,       2i+2λ ≤ v+a−2L.     (3)

For precision neither use requires m<1−d. The first uses only
m<D−1: both endpoints must have identical diameter neighborhoods
and be leaves of the same mate. The second uses only D≤√2.
Indeed the unit count with q occupied cut-gap pairs gives
i+λ≤v+q−L and v≤a−2q; all unit pairs persist on A∪B.
We do not transfer the separated B/I conclusion of that theorem.

Write e(F,G) for minimum edges between the indicated sets (once
if they coincide). Our goal is

    e(B,B)+e(B,I)+e(I,I) ≤ b−v+3i+2.                           (4)

Indeed (3) and (4) give μ(m)≤n−L−2λ+2, as required.

## 2. Supports and their paths

A support of E in B means **any** actual unit partner of E. Thus
every support's unit disk contains B∪I, making each B point strictly
exposed in that set. We use the following consequence of
[2143 §1](../three-unit-disks-unsupported-minimum-contacts-2143/theorem.md):

    Two supports X,Y of the same B site satisfy XY < 1−m.      (5)

In fact a diameter in a component avoiding X,Y has both endpoints
within one of X,Y and of their supported B site. This uses the
component assumption for active supports, and is automatic for
nonactive ones. Put l=XY. If l≥1, (2) and the three-disk formula
give diameter at most one for the intersection. For 1−m≤l<1
that diameter is √3√(1−l²/4)−l/2≤2−l≤1+m<D, by its tangent
at l=1. Both are impossible.

If E in B is at m from a site U in I, then for every support X,

    cos ∠XEU ≥ (δ/m+m)/2 > √3/2.

Thus E has at most one such neighbor. Also all minimum pairs
inside B have identical support sets, as in the local argument
of [2150 §3](../sibling-minimum-overload-payment-2150/theorem.md).
Indeed if E,F at m have mutually exclusive witnesses X,Y (one
support belonging to each set difference), the projections of X,Y
along EF differ by at least δ/m>D, impossible. If E has an extra
support X and they share Y, then ∠XEF<π/6, ∠YEF=acos(m/2), so
XY>2sin(π/6−asin(m/2)/2)>1−m, contradicting (5). The last
inequality follows, even with asin(m/2) in place of asin(m/2)/2,
from √(1−m²/4)−√3 m/2>1−m by (2). Two sites sharing two
supports are impossible since the two unit-circle intersections
are separated by at least √(4−D²)>1, whereas B has diameter at
most one.

Hence all B-internal minimum edges occur within lists of B sites
having just one support, grouped by this unique support X.
All B sites with X as a support lie in an angular span at most π/3
on its unit circle: unwrap about any such site and use the diameter
of B. Put γ=2asin(m/2). Only consecutive sites at angular gap γ
can be adjacent at m. The singleton-support lists therefore induce
paths, including isolated vertices. Let C count all these paths.
Since v counts only sites outside the lists,

    e(B,B) ≤ b−v−C.                                            (6)

## 3. Double contacts at an I vertex

Suppose E,F in B both see U in I at m. First consider a common
support X. Put l=EF, so m≤l≤2m. Both X and U lie on the same
side of EF: X's height √(1−l²/4)>d≥XU. Their rays at E make
angle

    β=asin(l/(2m))−asin(l/2),
    π/6−γ/2 ≤ β < π/6,                                        (7)

using monotonicity in l and the support-cone estimate in §2.
In particular asin(l/(2m))<π/6+asin(m)<π/4 by (2), so l<√2 m.
The directions UE,UF are symmetric about the direction away from
X and deviate from it by asin(l/(2m)) in [π/6,π/4). This follows
also by projecting onto the common perpendicular bisector.

No third B site G can be at m from U in this common-support case.
Choose a support Y of G. It cannot be X by the two circles about
X and U. If Y also supports E or F, apply (7) to that second pair.
The two central gaps at U from the shared B site to the other
two are each in [π/3,π/2) by the preceding paragraph applied
twice, so they must be on opposite sides by minimum separation.
The two support rays from the shared B site therefore flank the
ray from it to U (each support lies farther out along its pair's
midpoint bisector than U). Hence
∠XEY or ∠XFY is at least π/3−γ, giving XY≥√(1−m²/4)−√3m/2>1−m,
contrary to (5).

Otherwise YE,YF≤d. The rays UX,UY have angle <π/2 since both
lengths are at least 1−m and 2(1−m)²>D² by (2). Thus one of
UE,UF is within π/3 of the direction away from Y: take the
deviation in [π/6,π/4) on that side. The squared distance from
that site to Y is at least

    (1−m)²+m²+(1−m)m = 1−m+m² > d²,

again impossible.

Now take incomparable support sets, and choose exclusive supports
X of E and Y of F. Consider the outward unit normals E−X,F−Y
and their smaller angle θ. Then

    π/3 < θ < 2acos(2/3) < 2π/3.                              (8)

Indeed the difference of the normals has length at most D+l
<1.465<2√5/3. Its projection on the chord direction, up to sign,
is at least δ/l+l by XF,YE≤d. If θ≤π/3, the two vectors E−U,F−U
would have angle at most θ+π/3 by the support cones. This gives
l≤√3 m, and δ/l+l≥δ/(√3 m)+√3 m>1 by (2) and (1), a contradiction.

If three B neighbors had pairwise disjoint support sets, choose
one normal per site. Their pairwise angles obey (8). They must
unwrap on an arc of length <2π/3 (unwrap about one; a longer
extreme span would require at least 4π/3 by the pairwise bound).
This contradicts two successive gaps >π/3. Together with the
common-support case, every I site has at most two B neighbors
in the minimum graph.

Call a double contact **wide** if the two support sets are
incomparable; otherwise call it **linked**. For a linked pair
they share one support X and at least one endpoint has only this
support. For a wide pair fix exclusive witnesses, even if another
support was shared.

## 4. The boundary order

Use the cyclic order of B on the hull of B∪I. Any chosen support
normal E−X strictly exposes E, so these normals follow the same
cyclic order as the sites, by rotating a supporting line. In the
order of positive rotation, if two such normals delimit an arc of
width ω<π, the successive chords of the B-list between them project
on the positively oriented tangent at the middle normal with
factor at least cos(ω/2). Indeed a chord from the earlier to the
later site has negative dot product with the first outward normal
and positive with the last, so its direction is between their
positive tangents. This argument also works on a two-site list;
with at most one B site no pairs are considered.

For a wide pair the short arc of its chosen normals has width θ
as in (8). It contains at most one other B position: three or more
steps would project to more than 3m·(2/3)=2m. The arcs of distinct
wide pairs are disjoint. Their endpoints are disjoint by §2.
Containment would violate this projection bound. Partial overlap
would alternate the four B endpoints, impossible because the
two paths through their I pins are disjoint and noncrossing.
Here all minimum edges are planar, by strict diagonal sum and
minimum separation. One may draw an exterior circle and continue
the paths from the B sites to that circle in their order (extend
radial rays from an interior point of the hull), to apply the
alternating-endpoint obstruction. A collinear hull has at most two
strictly exposed sites. It follows that

    the number of wide pairs is at most five.                   (9)

For a linked pair choose both normals at the common support X.
Their separation is 2asin(l/2)≤2asin(m), with l<√2 m by (7).
They are consecutive in B order along that arc, since even two
steps would project to at least 2m√(1−m²)>√2 m. The same argument
works for any two B sites at m sharing a support. In both counts
all other B sites can use any available normals.

## 5. Paying for linked pairs

For each X take the list of all B sites supported by X in positive
angular order on its short arc. Only the first and last can have
another support: any other support's unit disk contains the short
open arc between the two ends strictly. Thus the number of
singleton-support paths for X is one plus the number of gaps
exceeding m **between consecutive singletons in this list**,
if it has any singletons.

Each linked pair assigned to X is a consecutive pair in this
list and contains at least one singleton. The pairs are disjoint.
Pay for the first with one path. Between each two successive
linked pairs, consider the interval from the exit (last member
of the first pair) to the entry (first member of the next pair).
These two sites and all intervening sites are singleton-support
sites since they are internal in the full list. If there is a
gap exceeding m in the interval, pay for the later linked pair
with that path break. All such payments are distinct.

The remaining intervals consist entirely of γ-steps, thus run in
actual consecutive B order by §4. Call a B site touched if it has
an I neighbor at m, its **anchor**. In each remaining interval,
read just the touched sites, including its endpoints. Successive
anchors are distinct: if a pin touched two, they would give an
intervening linked pair (or reuse an endpoint whose pair is fixed).

**Marking rule.** Some successive anchors in each such interval
have separation strictly greater than m. Mark one transition
between their B sites. This is a directed consecutive step of
the touched B list in cyclic order, even if it skips untouched B
sites. Different intervals mark distinct steps.

To prove the rule, suppose all successive anchors are adjacent
at m. For an adjacent γ-step between touched sites, the
displacements from the two sites to their respective anchors
are identical: the four m-edges make a rhombus (the two other
vertices lie at the two circle intersections about opposite
vertices). Write the direction of a displacement as the inward
normal direction plus a signed offset. At the exit site, this
offset is at least π/6−γ/2, by (7); at the entry it is at most
−π/6+γ/2. The signs follow since the first displacement points
towards the preceding site in its tangential component, and
the last towards the following one. At every touched site
the offset is strictly between −π/6 and π/6. The angular length
of the interval is at most π/3−2γ, because of the two end pairs
outside it. Thus a constant displacement throughout is impossible:
its offset decreases by just the traversed angle, without wrapping.

If a touched step skips any B site, take the first such step.
Its angle τ is at least 2γ. At its start the displacement is
still the original one; its offset β is at least

    π/6−γ/2−(π/3−2γ−τ) = −π/6+3γ/2+τ.

Project the vector from the first anchor to the second along
the positive chord of this step. In units of m the projection
is at least

    2sin(τ/2)/m − sin(π/6+τ/2) − sin(π/6−3γ/2−τ/2)
       ≥ 2cos(γ/2) − 2sin(π/6−3γ/4) > 1.

Indeed a displacement of offset β at the first end projects
as sin(τ/2−β); one of offset β′ at the second projects as
−sin(τ/2+β′). All comparisons are in the increasing range of
sine. The two subtracted sines sum to at most twice the sine
of their average by the sum formula; that average is positive.
The last bound is strict since the right side equals one at
γ=0 and has positive derivative for 0<γ<.16. This contradicts
anchor adjacency and proves the rule.

## 6. Faces and the possible sharing of costs

Let r=e(B,I), the number of touched B sites. We prove

    e(I,I)+r ≤ 3i+C+2.                                        (10)

For r≤2 this follows from the planar bound e(I,I)≤3i. Otherwise
take the graph of minimum edges on I, omitting components not
connected to a touched site (their edges cost at most three
per omitted vertex). Write i′ and e′ for its vertex and edge
counts. Add the r spokes to touched B sites and a surrounding
cycle through those sites in their cyclic order. Such a cycle
can be drawn using exterior arcs enclosing all edges: for
instance take an interior point of the hull of B∪I and use
polar radii equal to the hull radius at the touched vertices
and strictly larger elsewhere, varying continuously. There is
interior since r≥3. This is a connected simple plane graph
with i′+r vertices, e′+2r edges, and exterior face length r.
Counting bounded face degrees, with repeated edges and vertices
counted per occurrence, gives by Euler

    e′+r = 3i′+r−3−Σ_faces (length−3),                         (11)

the sum over bounded faces. All terms are nonnegative, since
the graph is simple and connected with a cycle.

A bounded face incident to t>0 surrounding cycle steps has
length 3t+j, where j is the total number of I-edge traversals.
Every cycle step is bracketed by two spokes since each touched
vertex has degree three. The I portions between those spokes
may be empty. We require one credit per cycle step with
distinct anchors, and **one additional credit** per marked
step of §5, from that face's length minus three.

* For t=1 the I portion has length at least one if the anchors
  are distinct, and at least two if marked.
* For t≥3, 3t−3≥2t suffices. For t=2 the same holds if j≥1.
* For t=2 and j=0 there are three credits. Both steps cannot
  be marked, as we now verify.

Write these last two steps as A₁→A₂ and A₃→A₄ in positive
cycle order (letters here are touched B sites). Zero I steps
means A₁,A₄ use one anchor and A₂,A₃ the other. If both steps
are marked these anchors are distinct. The steps use singleton
sites, with supports X for the first and Y for the second.

If X=Y, order the two marked intervals linearly on this same
support, swapping the names if necessary. Then A₁ precedes A₂,
which is no later than A₃, preceding A₄. But A₁,A₄ at one
anchor would form a linked pair with an intervening member of
the X list, contrary to §4.

If X≠Y the four sites are distinct and the two anchor pairs
are wide. Their short normal arcs are disjoint, so must be
the arcs from A₂ to A₃ and A₄ to A₁ in positive order: the
other arc in either case contains the opposite pair's endpoints.
Both arcs are shorter than 2π/3 by (8). But the remaining
arcs A₁ to A₂ and A₃ to A₄ each have width at most π/3, by
the respective positive X and Y lists. This totals less
than a full turn, impossible. This proves the credits even
for a nonsimple facial walk.

The number of cycle steps with equal anchors is at most the
number of double contacts: each anchor has at most two spokes,
and r≥3. There are at most five wide pairs by (9), while the
number of linked pairs is at most C plus the number of marks
by §5. Therefore the required credits total at least r−5−C.
Using (11) and restoring omitted components proves (10).
Together (6) and (10) yield (4), proving the theorem.

The optional [diagnostic](verify.py) checks rational margins
and small abstract face and charging accounts. Run python3 -IB verify.py and compare [replay.txt](replay.txt). The proof does
not rely on computer enumeration.
