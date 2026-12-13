# Arbitrarily long single-leg runs between isolated empty jumps

Let n distinct planar points have largest distinct lengths D>1 and
one. Suppose their entire diameter graph consists of f≥4 disjoint
edges and isolated vertices. The a=2f diameter endpoints A in
cyclic order are matched to their opposites. The f-cycle of mate
pairs has a jump from T,U to Q,V for consecutive T,Q with mates
U,V. Write pair names for lengths; the legs of this jump are
UQ,TV. Call it F, S or E according as two, one or zero of the
legs are unit.

**Theorem.** Suppose no pair outside A is at distance one and
there is no EE in cyclic order. Write d for the third-largest
distinct length and μ for unordered multiplicity. If

    D+d>2,     μ(1)>n,

then μ(d)≤n−1. In particular D and d are two rare lengths.

There is no bound on the lengths or polarities of S runs: ESE
is allowed, as are alternating E,S all the way around the cycle
and a single E surrounded by S. The result does not treat cuts
(unit pairs outside A), adjacent empty jumps or the complementary
deficit regime.

## 1. Setting up the local accounts

Put σ=D−1, p=D²−1, δ=1−d². By the
[matching barrier](../diameter-matching-circumradius-barrier-1926/theorem.md)
d exists, D<1.084, p<.172, d>.916 and 0<δ<p. In particular
D≤√2 d, and no point in the intersection of the d-disks at A
has more than two tight active constraints.

Use K for the intersection of the unit disks centered at A. Its
positive closed support arcs C_T meet in consecutive junctions
J(P,T). By selected we mean belonging to the finite set. Count
j selected junctions, s singles (open arc sites), and t interior
sites I. A closed arc is populated if it contains any selected
position. As in the
[isolated-empty inventory](../high-deficit-isolated-empty-jumps-1991/theorem.md)
§1, for e empty and h single jumps, active order gives

    n=a+j+s+t,    μ(1)=a−2e−h+2j+s,    j≥t+2e+h+1.       (1)

We use the inventory and mark restrictions there, not its
assumption δ≥p, sign test, or conclusion. We detail the transfers
to avoid any implicit hypothesis on other jumps or on diam(K).
Lift local labels in the cyclic order modulo 2f:

    … P T Q … P′ U V …,        PP′=TU=QV=D,
    X₁=J(P,T), X₀=J(T,Q),     Z₁=J(P′,U), Z₀=J(U,V).

At T measure tilt from TU and at U from UT, both toward the
half-plane containing Q. The T-arc runs from negative X₀ to
positive X₁ strictly between the rays TV and TP′, the U-arc
from negative Z₁ to positive Z₀ strictly between UP and UQ.
Distance on C_T increases strictly toward X₁ for target P and
toward X₀ for target Q. All these radial deviations are acute.
These comparisons use only adjacent disk cuts and the four legs
being at most one. A center T is bad on the left if UP<1, on
the right if UQ<1, and good if neither holds.

At each vertex T,U write m for the number of singles on its two
arcs and assign a **basic budget 2+m**. Count the following pairs
at d as basic:

* next active chords P′Q,VP and active flanks from C_T to P,Q
  and C_U to P′,V;
* X₁Z₀,X₀Z₁; a T-single with Z₁ if T is bad only on the right,
  and its reflected and mate versions; opposite singles if both
  centers are bad. Call this second line adjacencies.

Besides its subunit legs at d, each jump counts the following
pairs at d:

* F: an opposite junction pair X₀Z₀.
* S, labeled TV=1, UQ<1: forward between a T-single or X₀ and
  a V-single or Z₀; reverse between a U-single and a Q-single.
* E: forward as above and the second reading between a Q-single
  or X₀ and a U-single or Z₀, counting X₀Z₀ just once.

Call the S,E pairs beyond the legs specials. As in
[the full-flank proof](../isolated-empty-jumps-mixed-runs-1982/theorem.md)
§1 and the isolated-empty inventory, this is exhaustive outside I.
In fact [junction locality](../matching-junction-locality-1963/theorem.md)
uses no retained-leg hypothesis for this reduction. A good single
has no boundary partner at d by its two opposite unit rays, and
[the full-jump comparison](../separated-missing-cross-legs-1939/theorem.md)
excludes a two-single pair across F using just that trapezoid
and the singles being within d of all active sites other than
their supports. At F an opposite junction pair at d requires
δ<p/√3. We retain this possibility.

We use repeatedly the two-baseline product rule from
[the run proof](../arbitrary-single-leg-gap-runs-1955/theorem.md).
Across a leg of length b≤1, separation on its two support arcs
strictly decreases in each angular deviation from the baseline:
both angles are between zero and acos(b/2) on the same side.
Thus any tie at d requires the unique selected positions nearest
that jump on both lists, because all selected inactive distances
are ≤d. This applies to either reading, including a subunit
baseline. Two different specials require exactly one selected
junction at that jump: with both selected only their common pair
is possible, with neither the two pairs would be noncrossing
disjoint diameters of four singles in cyclic order on ∂K. At S
a reverse special itself requires both endpoints absent.

### Interior sites

Use 2t units plus marks, subtracting one unit per d-edge within
I from the degree sum. In detail, mark every intermediate
d-neighbor B of Y∈I between the extreme rays YL,YR, when the
degree exceeds two. The width is at most π/2 since D≤√2 d.
Every neighbor is strictly exposed by the enclosing d-disk.
By [the separated proof](../separated-double-missing-jumps-1981/theorem.md)
§4 the dot product comparison is

    W≠Y, WB≥max(WL,WR)   ⇒   WL,WR>d.

In particular another site in I cannot see B at d. Thus marks
in I consume the subtraction, except one surcharge per reciprocal
edge whose ends mark each other. By the same §4 this is assigned
to a unique E, there is at most one per E and it precludes both
legs at d and all specials there. The crossing and nesting argument
uses only the d-lens of the two endpoints, all I distances ≤d,
cyclic active order and absence of inactive unit pairs.

As in §2 of the full-flank proof and §1 of the isolated-empty
inventory, a boundary d-contact to Y can occur only toward E:
the radial unit step is strictly inside the d-disk by convexity
on TU, and the other junction is strictly inside by the
[one-leg comparison](../one-missing-cross-leg-1932/theorem.md).
Thus on C_T with E on the right, such a contact must be the
unique selected position closest to X₀, strictly negative in tilt.
The same argument applies at U. If a position on C_T is marked
then U must be an extreme (otherwise the comparison at T forces
both extremes unit to T, impossible with three common circle
points). A marked X₀ therefore requires U,V as extremes.
If active U is marked, both extremes are unit to T. They cannot
both be active by the matching barrier, so one is a contact on
C_T toward E, the other an active unit neighbor of T. In this
case C_U is empty, by the comparison at any proposed site on it
against the boundary extreme. No mark is charged at a vertex
without E.

For either charge on C_T one has YU=YX=d with the same unique
contact candidate X on C_T. This costs at most one mark: the two
d-circles at U,X can have at most one common site in I, and at
Y one of U,X must be extreme. Count a marked junction at just
one of its supports. The mark rules need only one E incident
at each touched vertex, not that the other jump be full.
We use two further consequences:

1. A single on C_T contacting Y at d forces UQ<d and **neither**
   X₀ nor Z₀ selected, by the
   [strict lens lemma](../strict-lens-matching-mark-obstruction-2015/theorem.md).
   This applies also to a co-contact of an active mark. A marked
   X₀ excludes Z₀ by the perpendicular bisector argument in §5(iii)
   of the separated proof.
2. A marked boundary position on C_T kills the V flank for every
   U-single, and similarly at C_U for the Q flank. This is §4(2)
   of the isolated-empty inventory: the marked site is exterior
   across UV, and the scan with witnesses T,Q uses only actual
   inactive distances ≤d and the local ray order, not δ≥p.

## 2. Assignments

Give one extra unit per S and two per E, apart from the vertex
budgets. Any jump expenses not covered this way are **requests**
on its two vertices. Use the following table, reflected as needed:

| jump | requests | placement |
|---|---|---|
| F | opposite pair at d | either end |
| S | one, only if missing leg and special both at d | rule below |
| E, b=2 | one per special | rule below |
| E, b=1 | one only if two specials | rule below |
| E otherwise | none | — |

Here b counts the E legs at d. The reciprocal surcharge is already
covered by the E budget. At an S requesting, the reverse reading
is impossible by [the reverse obstruction](../reverse-single-jump-obstruction-2023/theorem.md):
in left jump notation TP′=1, UP=d, singles on C_U and C_P would
satisfy all its hypotheses, since UT and PP′ cross.

For a requested special use the following assignment.

* Two junctions: choose either end.
* One junction: use the vertex of the participating **single**;
  thus at the jump on the right a U-single W paired to X₀
  is assigned at T,U, and a V-single paired to X₀ at Q,V.
  With two specials these are distinct vertices. For b=1
  only one of the two is needed. If the junction is marked,
  choose the end not paying that mark; if unmarked, either.
  No single mark can occur here toward this E by the strict
  lens lemma.
* Two singles: use the crossing rule below.

In particular each jump assigns at most once at any given vertex.

**Crossing rule.** Write the special XZ between singles on C_T
and C_V. The other leg UQ=d both for S and for E, since an E
request of this form requires b=2. All six distances among
X,Z,U,Q are at most d, so XZ crosses UQ. The active endpoints
T,V are on the same side of UQ by cyclic order. Assign to the
participant on the other side, say X. At U, the ray UX is strictly
beyond UQ from UT, since the deviations are acute and we are on
the far side of line UQ. Hence X has positive tilt on C_T and
is strictly farther from every U-arc position other than Z₀
than from Z₀ itself. But XZ₀>XZ=d by the baseline product on
TV since Z is an open-arc position. This comparison is geometric
even for the virtual Z₀. Thus C_U is unpopulated, and every
selected T-tilt is positive, since X is nearest the right jump.
The other assignment is reflected.

This vertex takes no other request. A request not using the
crossing rule requires both arcs populated, and a crossing on
the other side requires the opposite sign on the same populated
arc. This proves the assertion independently of how neighboring
jumps are assigned, including at the cyclic seam.

## 3. Two angular tests
### An independent forward obstruction

With P,T,Q and P′,U,V as above, suppose TP′=1 and UP=d.
No conditions on the right jump are required.
If X′ on C_T satisfies X′P≥d and X′Z₁=d, then

    δ < σ(√3−σ).                                     (A)

Here X′ need not be a site. Write x=PT, y=UP′, both ≤d. We first show
xy<1.563p. Use an axis bisecting the two oriented equal diagonals
PP′,TU. Their common longitudinal component H is positive, since
strict crossing excludes opposite directions. The transverse
components are opposite. The vectors TP and UP′ have a common
longitudinal component t, and their scalar product is −p−δ/2
by subtracting the squared legs from the squared diagonals.
Thus their transverse components are opposite in sign; denote
their magnitudes by a,b. Taking the transverse component of TP
negative, the equal-diagonal equations give

    x²=a²+t²,      y²=b²+t²,       ab−t²=p+δ/2,
    D²=H²+(a+b)²/4,
    1=(H+t)²+(a−b)²/4,       d²=(H−t)²+(a−b)²/4.

Consequently t=δ/(4H), H²≥D²−d²>δ, and H>H−t≥
√(d²−1/4)>.767. The acute angle λ between PT and UP′
then satisfies

    sin λ=t(a+b)/(xy) ≤ δ(1+xy)/(4Hxy)
          < (.172+2/3)/(4·.767) < .274.

Here x+y≤1+xy and xy≥p+δ/2. Hence cos λ>.96 and
xy=(p+δ/2)/cos λ<1.5625p<1.563p.

Measure tilts from TU at T and from UT at U, both positive to
the Q side of TU. Write the tilts of X′,Z₁ as α,−β. Both
α,β are strictly positive: the radial unit step R_T on TU satisfies

    d²−R_T P² = σ(D+d²−x²)/D > 0,

and distance to P increases strictly with tilt. The other radial
step R_U toward T gives 1−R_U P′²=σ(D+1−y²)/D. These order
and endpoint signs use only the neighboring rays, as in the
[two-gap comparison](../two-adjacent-single-leg-gaps-1946/theorem.md).
Put u=sin(α/2), v=sin(β/2). By taking differences on each unit
circle and applying Cauchy–Schwarz,

    4xu ≥ σ(D+d²−x²)/D,    4yv ≥ σ(D+1−y²)/D.

If (A) fails, the opposite ray coordinates give

    .268σ > (2−√3)σ ≥ d²−(2−D)²
        =4σ(u²+v²)+8u²v²+2 sin α sin β.

Thus u²+v²<.067 and cos(α/2) cos(β/2)>√.933>.965.
Now x²+y²≤d²+x²y²/d² since x,y≤d. Therefore

    (D+d²−x²)(D+1−y²)/D²
       ≥ 1+(1−x²y²/d²)/D
       > 1+(1−.269²/.839)/1.084 >1.84,

using xy<1.563·.172<.269 and d²>.839. It follows that

    2 sin α sin β > .965·1.84 σ²/(2xy)
         > [.965·1.84/(2·1.563·2.084)] σ >.272σ,

a contradiction. All terminating decimals here are rational
bounds, not floating point tests.

### Bisector debit

Conversely if W is at distance d from two distinct unit neighbors
of T separated by at most d, with r=TW∈[σ,1], then

    δ ≥ σ(√3−σ).                                     (B)

The bisector branch pointing away from the two neighbors gives
distances above one. On the other branch the cosine of the
half-angle is at least √3/2, so δ≥r(√3−r). The minimum on this
interval is at σ by concavity and σ<.084. In applications W is
on C_U, hence r≥D−1, and the two points are P′ and either V,
a T-single or X₀, all distinct from P′ by their roles.

## 4. Vertices not of type ES

The target at every vertex is

    basic + marks charged here + requests assigned here ≤ m+2.     (C)

All marks mentioned in (C) are active or boundary marks; reciprocal
marks were accounted for separately.

**EF.** Use [the separated proof](../separated-double-missing-jumps-1981/theorem.md)
§§5–6. Its touched-vertex calculation uses exactly the incident
full trapezoid and empty jump, actual inactive distances ≤d,
the local mark rules of §1 and δ≤3p. In particular a full receipt
at this end is allowed in addition to the E expense. With b=2 the
payment for a one-junction special is at the single's vertex,
and with b=1 and a marked junction it is at the end not paying
the mark. For b=1 and an unmarked junction the older proof chose
a particular end to handle a possible single mark; here the strict
lens lemma excludes that mark altogether. With two singles the
separated proof allows either participating end by the same local
estimate after reflection. This does not require the other end
of E to meet F: the selected positions on this end suffice, and
the b=2 opposite-junction inequality uses only the E trapezoid.

**FF, FS, SS.** There are no marks here. With at most one receipt
or request use the basic and either-end bounds in the
[run proof](../arbitrary-single-leg-gap-runs-1955/theorem.md).
They use only the incident jumps, the displayed active order,
d²>p and selected inactive distances ≤d, with no assertion of
diam(K)<1 needed for any unselected point. This includes a
crossing assignment at either end.

With two requests both arcs are populated. In the following
table take the left S to have TP′=1, UP=d. A request there
has X′Z₁=d with X′ a T-single or X₁. This follows from the
assignment rule: a single at the other vertex does not assign
to this one. The following are the possible right requests:

| type | left | right |
|---|---|---|
| FF | X₁Z₁ | X₀Z₀ |
| SF | X′Z₁ | X₀Z₀ |
| SS split (TV=d,UQ=1) | X′Z₁ | X₀W with W a U-single or Z₀ |
| SS doubled (TV=1,UQ=d) | X′Z₁ | X″Z₀ with X″ a T-single or X₀ |

Each displayed pair is at d. There are no active next chords:
P′Q=d would allow only X₀,Z₁ on the two lists, while VP=d
would allow only X₁,Z₀, by the
[shared-vertex table](../two-adjacent-single-leg-gaps-1946/theorem.md).
In the doubled case these chords are also strictly shorter than
UQ,UP respectively by active order. Mixed junction flanks are
absent by the same table.

There is no basic adjacency. X₀Z₁ would lose to the nearer left
position on C_T (baseline TP′); X₁Z₀ loses to Z₁ on C_U
(baseline UP). At SF and split SS a T-single with Z₀ loses
to X₀ on C_T (baseline TV); at split SS a U-single with X₁
loses to Z₁. Opposite singles are possible only in the split
case, and then would require the minimum selected tilt on
each arc by the reflected split argument of the shared-vertex
table. Indeed the unit rays TP′ and UQ lie beyond the positive
ends of their arcs; comparing from the other single forces the
maximum distance to be reached at the negative end of each
selected list. Both minima are occupied by junctions X₀,Z₁.

Each bad single contributes at most one active flank by the
mixed comparisons there. A good single with two flanks would
force (B), with mates exchanged if needed. This is impossible
with a full receipt since σ(√3−σ)>p/√3. In doubled SS only U
is good. If a U-single charges both flanks, then (A) on the
left and its reflection on the right imply X′P<d and X″Q<d.
Thus X′ and X″ are singles, and the most positive and negative
selected positions on C_T cannot charge their respective flanks.
No site on that arc charges a flank by monotonicity. This
saves at least one single, paying for the only possible extra
unit on C_U (at most two flanks in all on that arc). In every
row basic cost is at most m and both requests fit.

## 5. The ES vertex: basic charges

Orient E on the right, interchanging mates so that

    UP≤d,    TP′=1,    UQ,TV≤d.

T is twice bad and U once bad. Active next chords are strictly
shorter than UQ,TV by active order. Each T-single pays at most
one flank: the radial step is strictly within d of P,Q by
convexity along TU, so only positive tilt can charge P and
only negative tilt can charge Q. No T-junction charges an
active flank, by the endpoint signs.

If only C_T is populated, there is thus room for one mark and
one crossing assignment, the only possible expenses beyond
basic charges. If only C_U is populated the two flanks suffice
when m≥1: there is at most one mark, and the only possible
assignment is an E crossing (the S crossing at this vertex
would need a T-single). This needs b=2 with neither junction
of E selected, precluding a mark by the strict lens lemma.
When m=0 at most one flank occurs, since Z₁V=Z₀P′=d is
impossible by the one-arc angle test in §4 of
[the isolated-empty inventory](../high-deficit-isolated-empty-jumps-1991/theorem.md).
That test uses just TP′=1, TV≤d, P′V≤d and the two selected
positions, not the deficit hypothesis there. If neither arc
is populated there is nothing to charge.

Now let both arcs be populated. No crossing can be assigned,
no active mark occurs, and the
[mixed comparisons](../two-adjacent-single-leg-gaps-1946/theorem.md)
exclude junction flanks and bound each single by one flank.
For the latter at U the hypotheses are TP′=1, TV≤d, P′V≤d.
The comparisons need only selected distances ≤d, not a bound
on virtual junction pairs.

If X₀Z₁=d both lists consist only of those positions, by the
products on TP′,UQ. There is no other adjacency and neither
jump can assign here: the left requires X₁ or a T-single, the
right Z₀ or a U-single. There is at most one mark.

Otherwise all basic adjacencies are of form XW with X a T-single
or X₁, W a U-single or Z₀. Here the pair of a T-single and Z₀
is **special**, not basic; the next test also includes this pair.
Since WP′≤d=XW, the tilt τ of TW is at least the average of
the tilts of TX and TP′ by comparison at T. The latter are in
strict increasing order, so τ is strictly above the tilt of TX.
Thus X is necessarily the unique minimum selected tilt on C_T.
At most two W can tie, by circle intersection. With two, the
tilt γ of UX must bisect their tilts at U. Indeed UX, UW are
acute to UT and the two W lie on the U-circle. Then no other
U-position can lie outside the closed interval of the ties.

**Double tie saving.** In this last case X is a single with no
active charge. To see this put w=UX≤d and b′=UP≤d.
If XP≥d, then at either tie W, since WP≤d,

    cos ∠PUX ≤ (b′²+w²−d²)/(2b′w)
               < (b′²+1−d²)/(2b′) ≤ cos ∠PUW.

Strictness uses w<1 and b′≤d. The ray UP precedes both U-tilts
and γ lies between them, a contradiction. Hence X is a single
and XP<d.

Suppose XQ=d. Then γ<0 by the negative T-tilt. Since γ is
strictly between two U-tilts,

    |γ| < |tilt(UZ₁)| ≤ asin(D/2)−asin(y/2),   y=UP′≥p.     (D)

Indeed TP′=1 gives cos ∠TUP′=(p+y²)/(2Dy)≤D/2 since
p≤y≤1 (the product of the two opposite sides is at least p
by subtracting squared legs from squared diagonals). Now
|tilt(UZ₁)|=acos(y/2)−∠TUP′. Similarly w≥p would give
cos γ=(p+w²)/(2Dw)≤D/2, impossible in (D) since D<√2.
Thus w<p.

Put q=UQ. Then d≥q≥d−w>.744. The cosine laws using XQ=d,
TQ≤d place the negative ray UX at angular distance

    |γ| ≥ F(q) := acos((w²+q²−d²)/(2wq))
                     −acos((D²+q²−d²)/(2Dq))

from UT, since UQ has positive tilt. The minimum of F on this
interval occurs at q=d. To check this without assuming UQ=d,
both acos expressions are defined, the first by d−w≤q≤d.
The second has cosine positive and increasing, since
q²>.744²>p+δ; at d it is D/(2d)<.6. Its slope in absolute
value is therefore at most 1/(2D·.8), by differentiating
(the derivative of its cosine is at most 1/(2D)).
The first acos has negative slope of magnitude at least
1/(2w) in the open interval, since d>w. This proves strict
decrease, including the endpoints by continuity. Consequently

    |γ| ≥ asin(D/(2d))−asin(w/(2d))
         > asin(D/2)−asin(y/2),

by w<p≤y and the strict increase of asin(cD)−asin(cw) in c.
This contradicts (D), proving the saving.

Thus basic cost is at most m+1. When Z₁ is selected there is
at most one tie of the displayed form, even including a special:
neither tied endpoint W could be Z₁, so Z₁ would lie strictly
outside their interval.

## 6. The ES receiver table

Keep both arcs populated and the X₀Z₁ case set aside. If S
assigns here we have UP=d and X′Z₁=d with X′ a T-single or
X₁. If E assigns here it supplies one of

    X₀Z₀,    X₀W (W a U-single),    XZ₀ (X a T-single).

In particular if both assign there is no basic adjacency.
Indeed X₀ precludes any XW of §5 by the minimum-tilt rule.
If XZ₀ is assigned then Z₁ is selected, so no other tie can
occur. With no marks this proves (C), since one assignment
alone needs only the bound m+1.

Here are the required upper bounds for basic cost, including
only feasible numbers of assignments:

| marks paid here | none assigned | S alone | E alone | both |
|---|---|---|---|---|
| none | m+2 | m+1 | m+1 | m |
| one single | m+1 | m | — | — |
| two singles | m | m−1 | — | — |
| one junction | m+1 | m | m | m−1 |

A single mark precludes any selected junction at E by the
strict lens lemma, hence also any E assignment with both
arcs populated. A marked junction excludes the other junction.
These are all the possibilities.

**Marked T-single X.** The exterior comparison of §1 implies
WV<d for every U-single. X has negative tilt and is the
minimum selected T-tilt, so the only possible basic adjacency
is XW with a U-single. There is at most one such W: UX is
strictly beyond UV toward the negative side, hence beyond UP,
and distance to X strictly increases along C_U toward Z₀.
The same argument excludes XZ₁=d in the presence of XW=d.

If there is a second marked single on C_U, it kills every
T-single's Q flank. It also misses P′ itself: its ray from T
lies beyond TQ and hence beyond TP′ by exteriority, while
TX is on the other side of TP′. The unit directions TX,TP′
then show this marked single is strictly closer to P′ than
to X. Thus each marked single misses both flanks, giving
basic cost at most m−1 even with the adjacency.

With just the T-single mark and an S assignment we need only
exclude an adjacency XW when every single pays a flank. In
that case WP′=d, XQ=d. By (B) at X,P′ we have δ≥σ(√3−σ).
But X′Z₁=d for X′≠X. Either X′=X₁ or X′ is a single paying
P (X already pays Q by strict tilt order). Thus X′P≥d and
(A) contradicts (B).

**Only a marked U-single.** If S assigns, Z₁ is selected.
Any adjacency XW must have both endpoints single: X₁ with
a U-single loses to Z₁ by product on UP, and Z₀ is absent.
If XP=d, radial convexity requires positive tilt. Thus
the strict cosine comparison in §5 puts UX beyond UW from UP,
giving XZ₁>XW=d, impossible. Hence XP<d.
The marked U-site kills XQ, giving the required saving.

**Junction mark.** Suppose S assigns. For a marked X₀ no
adjacency occurs by minimum tilt. For a marked Z₀, both
Z₁,Z₀ are selected. A U-single cannot tie a T-site since
one of the two endpoint distances is then strictly greater
(distance on the U-circle increases with absolute angle
difference within the acute tilt interval). X₁Z₀ loses to
Z₁ by product on UP. This yields basic cost at most m.
If instead only E assigns, X₀W similarly leaves no adjacency.
With XZ₀, any additional adjacency must be a second tie
with the same X, paid by the double tie saving of §5.

Finally suppose **both** assign, so there is no adjacency,
and we need a single without a flank.

* For marked X₀ the E assignment is X₀W. If all singles pay,
  WP′=d since WV<d by §1. Apply (B) to X₀,P′. But X′Z₁=d
  and X′P≥d. Indeed if X′ is a single and X′Q=d its tilt
  γ at U is negative. It must lie strictly above the tilt
  of UZ₁, since otherwise X′W>X′Z₁=d by the angle order.
  This gives (D) for X′. The argument following (D) used
  only that inequality, X′Q=d and X′ on C_T, so rules out
  this possibility as well. Thus the paying single charges P,
  while X′=X₁ gives X′P=1 directly.
* For marked Z₀ the E assignment is XZ₀. By §1, XQ<d.
  If XP=d, the same positive-tilt cosine comparison with
  W=Z₀ shows XZ₁>XZ₀=d. Thus this X is free.

In the first bullet the resulting contradiction is (A) against
(B). This proves the table.

Summing (C) and the separate jump and interior budgets gives

    μ(d) ≤ a+s+2e+h+2t ≤ n−1

by (1). In this sum each jump request is assigned once only;
there is no carry to a second vertex from its recipient.
For example in ESE the central S may choose either end for
an opposite-junction pair, is forced to its single's end
in a one-junction reading and uses only the crossing end
in a two-single reading. Both ES vertices have already allowed
an independent E request with these rules. The same reasoning
applies to every length of S run, through the half-period seam,
including f=4.
