# Separated doubly missing jumps without unit cuts

Let n distinct planar sites have largest distinct lengths D>1
and one. Let the entire diameter graph consist of f≥4 disjoint
edges and isolated vertices. Write A for the a=2f active endpoints
in cyclic order, paired with their opposites. The diameter pairs
form a cycle of length f: a jump joins consecutive pairs {T,U}
and {Q,V}, with T,Q consecutive in A and U,V their mates.
Call it full if both unordered legs UQ,TV are unit and empty if
neither is unit, using pair names for lengths. A cut is a unit
pair with both endpoints outside A. Write μ for unordered pair
multiplicity.

**Theorem.** Assume there is no cut. Suppose every jump is full or
empty, and the e≥1 empty jumps are separated: for distinct empty
jump indices i,k in {0,…,f−1},

    min(|i−k|, f−|i−k|) ≥ 2.

If μ(1)>n, the third-largest distinct length d satisfies μ(d)≤n−1.
Hence D and some other length occur at most n times each.

This allows the alternating case e=f/2. It does not treat a
singly missing leg, two adjacent empty jumps, or the presence of
a cut. We use the [one-empty-jump case](../one-double-missing-diameter-jump-1972/theorem.md)
as a source of local lemmas, **not** its global count.

## 1. Setup and the alternating boundary

Write K for the intersection of the unit disks centered at A.
Its boundary consists of positive closed arcs C_T, supported
by their respective centers T and meeting consecutively at
junctions J(T,Q). Put j for the number of selected junctions,
s for the number of sites in open arcs (singles), and t for
the number of remaining sites outside A, the set I of sites
interior to K. A populated arc contains a site, endpoints included.
Every pair of sites outside A is at distance at most d and each
member of I lies within d of every site, by the no-cut hypothesis.
These facts do not assert a diameter bound on the continuous K.

As in the one-empty-jump setup, by active order,

    n=a+j+s+t,      μ(1)=a−2e+2j+s,      j≥t+2e+1.           (1)

Put p=D²−1 and δ=1−d². The [circumradius barrier](../diameter-matching-circumradius-barrier-1926/theorem.md)
gives existence of d, D<1.084 and d≥D/√2. If e<f/2 there
are two consecutive full jumps, so δ≤3p. If e=f/2 and
δ>3p, at any empty jump the two opposite junctions are
farther than one apart by [junction locality](../matching-junction-locality-1963/theorem.md),
since δ≥p. At a full jump their squared separation exceeds
1−p/√3 by the full trapezoid comparison in the
[one-leg proof](../one-missing-cross-leg-1932/theorem.md).
Thus at most one junction is selected per jump, giving j≤f,
contrary to (1). In every remaining case

    δ≤3p,       each site in I has at most two d-neighbors in A,  (2)

the latter again by the circumradius barrier.

## 2. Local charge inventory

Label a vertex by its two mates T,U. Locally use

    … P T Q … P' U V …        (P,P' mates),
    X₁=J(P,T), X₀=J(T,Q), Z₁=J(P',U), Z₀=J(U,V).

At a vertex incident to an empty jump, called touched, choose
the right jump to be that empty one by possibly reversing order.
The other is full. Thus UP=TP'=1 and UQ,TV≤d. Every other
vertex is clean. All labels refer to the lift in the order of
the 2f active sites, not a repeated word with mates identified.

Give a vertex the ordinary budget 2+S, where S counts the singles
on its two arcs. Ordinary charges at d are:

1. active next chords P'Q and VP; active flanks to P,Q from
   C_T or to P',V from C_U;
2. adjacent junction pairs X₁Z₀ and X₀Z₁;
3. at touched vertices, a T-single with Z₁, a U-single with X₁,
   or a T-single with a U-single.

The last two items together are called adjacencies. At a full
jump the two opposite junctions at d give a further **receipt**,
to be placed at either incident vertex. At an empty jump count
separately its b legs at d, 0≤b≤2, and the **special** pairs
at d in the union

    (T-single or X₀) with (V-single or Z₀),
    (Q-single or X₀) with (U-single or Z₀).

In particular X₀Z₀ is counted only once.

These lists exhaust pairs outside the I account. Indeed the
active next chords have offset f−2 with a unique middle opposite
pair and the immediate active flanks are assigned at the support
next to the tested flank. Junction locality limits junctions
to offsets f, f±1, and singles on C_T to the two junctions on
C_U or singles on C_(P'),C_U,C_V. A clean single has no boundary
d-neighbor, as in §1 of the one-empty-jump proof. The additional
overlap across a full jump between two touched vertices causes
no new charge: the [full-jump lemma](../separated-missing-cross-legs-1939/theorem.md)
excludes a pair of singles on the two leg supports of a full
jump. That lemma uses the full trapezoid and the two tested sites'
distances to the other two active endpoints being ≤d, not either
of the neighboring jumps. Thus even for f=4, where an active
next chord has offset two and a full jump may have two touched
ends, the inventory and uniqueness of assignment stay valid.

We record precisely which estimates from §2 of the one-empty-jump
proof are used.

* At a clean vertex ordinary charges and up to two receipts cost
  at most 2+S. These bounds use only the two incident full jumps.
* At a touched vertex ordinary cost is at most S+1. The two
  active next chords are absent. With both arcs populated,
  junction flanks are absent and each single contributes at most
  one active flank. At most one adjacency occurs. A junction
  adjacency requires one of the two arcs populated solely at
  that endpoint; a single with the opposite remote endpoint
  requires that endpoint alone on its arc. Opposite singles at d
  exclude X₀,Z₀. The one-arc spare calculation there uses only
  the local full jump, (2) and the two subunit legs.
* On each pair of arcs supported by the two ends of a jump leg,
  the separation is strictly decreasing in each angular deviation
  from the leg. The minimum deviations are at the two junctions
  of that jump. Hence a d-pair must use the nearest selected
  position to this jump on each arc, since every actual pair
  outside A is at most d. This holds on full and empty jumps.
  Consequently the special cost is at most two, and two requires
  exactly one selected junction there, say X₀, together with
  singles at U,V. If neither junction is selected, two specials
  would be disjoint noncrossing diameters on four singles.
* A full receipt forces δ<p/√3. At a touched vertex it requires
  X₁,Z₁ selected. By the preceding product comparison on that
  full jump neither a single with a remote endpoint nor X₁Z₀
  nor X₀Z₁ is possible: the latter comparisons use the two
  respective full legs. Thus the only possible adjacency in
  the presence of a receipt consists of two opposite singles.

## 3. A separation estimate for competing receipts

Suppose b=2 at the empty jump and a full receipt occurs anywhere.
At either of its touched vertices **no opposite singles are at d**.
We prove it at T,U.

Use the equal diagonals and equal legs UQ=TV=d to set

    T=(−x/2,0),  Q=(x/2,0),  U=(y/2,H),  V=(−y/2,H),
    H²=d²−(x−y)²/4,     xy=p+δ,    k=δ/(p+δ)<3/8,

where x=TQ, y=UV are at most d and H>0. The bound follows
from δ<p/√3. At T measure tilts from TU toward Q as positive,
and at U from UT into that same half-plane as positive.

Suppose a T-single X and a U-single W have XW=d. Write α,β
for the tilts of TX,UW and γ,τ for those of UX,TW. All
are acute deviations in absolute value. By the opposite-single
comparison in §2 of the one-empty-jump proof,

    γ<β,     τ>α.

Indeed XP≤d, WP'≤d, whereas UP=UW=TP'=TX=1, and
the tilt of UP is below β and that of TP' above α.
The signs of γ,τ are those of α,β respectively.

The radial unit step from T toward U is strictly within d
of Q by convexity along TU (UQ=d,TQ≤d). Moving toward
X₀ gives a unique tilt α₀<0 at which the Q-distance is d,
by strict monotonicity and X₀Q=1. Similarly moving from
the U radial step toward Z₀ gives a unique β₀>0 at which
the V-distance is d. Thus α≥α₀ and β≤β₀. Replacing
α,β by these limits cannot decrease XW. If β≥0 first
decrease α, since τ>α; then increase β since the new
γ is negative. If β<0 first increase β using γ<β,
then decrease α since the new τ is positive and α<0.
These are comparisons on unit circles in open semicircles.

At the limits the points are

    (ky/2,A₀),      (−kx/2,H−B₀),
    A₀²=1−(x+ky)²/4,       B₀²=1−(y+kx)²/4,

with A₀,B₀ positive: subtract the squared distances to the
two base endpoints, and use that these arc directions are
between TU and TV at T, and UT and UQ at U. Set

    C²=d²−k²(x+y)²/4>0.

We prove H+C>A₀+B₀ with all radicals positive. Write

    L=H²+C²,    L₀=A₀²+B₀²,
    G=|H²−C²|,  G₀=|A₀²−B₀²|,   r=|x−y|/(x+y).

Directly

    L−L₀=(1−2k−k²)xy/2>7xy/128,
    4G/(x+y)²=|k²−r²|,        4G₀/(x+y)²=(1−k²)r.

If r≥k² then G≤G₀ by factoring the last comparison
on either side of r=k. If r<k² then

    G≤k²xy/(1−r²)<.15xy,
    G²<.0225xy < (L−L₀)(L+L₀),

since xy<1 and L>L₀>1 (each of A₀²,B₀² exceeds 1/2).
In both cases

    (H+C)² = L+√(L²−G²) > L₀+√(L₀²−G₀²) = (A₀+B₀)².

Also A₀+B₀>H. Thus the limiting squared separation is

    k²(x+y)²/4+(A₀+B₀−H)² < d²,

a contradiction. This estimate uses no regularity assumption.

## 4. Unsupported-site marks

For Y in I mark the intermediate d-neighbors of Y as in §3
of the one-empty-jump proof, if it has more than two such
neighbors: all lie on an arc of width at most π/2 because
D≤√2d. The two extreme neighbors are denoted L,R. Every
d-neighbor of Y is a strict hull vertex, by the enclosing
d-disk. For an intermediate B the dot-product comparison gives

    W≠Y, WB≥max(WL,WR)   ⇒   WL,WR>d.

In particular no other site of I sees B at d. At a full
jump every junction even if unselected is strictly within d
of Y by the unit-leg comparison in the one-leg proof. The
radial unit step of every arc is also strictly within d by
strict convexity on the segment to the mate. Thus a boundary
d-neighbor of Y must lie on an arc incident to an empty jump.
On C_T only the portion toward X₀, of strictly negative
tilt, can supply such a neighbor: the d-disk cuts a short
arc, and the other endpoint and radial step lie strictly
inside it. There is at most one such site on C_T across
all Y: it must be the selected position farthest along
toward X₀. Apply this also with the labels reversed.

An active mark U with mate T requires TL=TR=1 by the same
comparison. At least one extreme is a boundary site on C_T by
(2), so this vertex is touched. Also C_U must be unpopulated:
any site on C_U would force distances above d to both extremes,
impossible for its distance to the boundary extreme.

A boundary mark X on C_T has U as an extreme. Indeed **if U
were absent from the extremes**, both extreme distances to T
would be at most one; applying the comparison to T would force
both to be one, putting three points on both the d-circle about Y
and the unit circle about T. When U is present this comparison
at T need not apply. In particular a marked X₀ has extremes U,V
by applying the result at each of its supports.

Thus for a mark associated to C_T, whether the active mark U
or a mark on the arc itself, we have

    YU=YX=d   for a site X on C_T.                            (3)

Use either support for a marked junction, counting it once.
There is at most one charge to each arc. In fact X is the unique
possible selected position from the nearest-position rule
above. The two d-circles about U,X share at most one point in I:
two would be separated by √(4d²−UX²)>1, as UX≤1 and d>1/√2.
At the same Y a boundary mark X requires U extreme, whereas
an active mark U requires X extreme. Both marks at a vertex
must be boundary marks since an active mark empties the
opposite arc.

For edges within I subtract one unit per edge from the
sum of the degrees in I when counting their incident pairs.
The endpoint marks lying in I therefore cost nothing extra
except when both endpoints are marked by one another
(a reciprocal edge). We recall explicitly how §4 of the
one-empty-jump proof localizes here. Each edge XY=d in I
has all sites in its common d-lens. Every disjoint edge
of length ≥d crosses it, by the strict half-lens inequality.
Thus the two strict hull sites X,Y lie in opposite gaps of A
and the jump there is empty, with b=0 and no specials: in
order T,X,Q,…,U,Y,V the pairs TV,UQ are each on one side,
and unit contacts to T,V are both across, as are contacts
to U,Q on the other side.

At most one reciprocal edge uses a given empty jump. For
a reciprocal XY all d-targets of X lie in the closed UV gap,
by crossing all disjoint diameters. This last crossing uses
only the diagonal-sum inequality: a noncrossing d-edge from
X and a disjoint diameter would have sum d+D, but the two
crossing diagonals sum to at most d+1. The extremes at X
bracket Y and cannot be in I by the uniqueness of the mark Y.
The later one is V or a unit contact of Q and the earlier
one is U or a unit contact of T, by crossing disjoint
diameters and XY. A further reciprocal edge X'Y' in these
same gaps is disjoint. If X' follows X then Y' follows Y
by crossing but precedes the later extreme (use its unit
contact to Q if it is not V), so the d-edge from X to
that extreme cannot cross X'Y'. Reverse for X' earlier.
This argument does not require other jumps to be full.
Different gaps can use different reciprocal edges; each
is charged only to its own gap.

## 5. Savings at boundary marks

A boundary mark X on C_T is strictly exposed by the d-disk
at Y and visible at unit scale in the terminology of the
[pinned scan](../exposed-targets-pinned-distance-degree-1899/theorem.md).
It is inserted in the active gap UV and lies strictly outside
UV. Indeed, as in §3 of the one-empty-jump proof, the portion
of C_T from the radial step toward X₀ can exit the polygon only
through UV. The open segments of active sides are strictly
inside the unit disk at T unless incident to U. Of the two
incident sides only UV is on the negative-tilt side of TU.
That segment cuts the circle once, as U is outside the disk
and V strictly inside. This proves the claim for singles
and junctions. At U the ray UX is beyond UV toward the P
side, since X is exterior and all these rays are acute to UT;
UV in turn is beyond UP by active order.

We use three savings.

**(i) The marked single's own flanks.** If X is a marked
T-single and C_U is populated, XP<d. In fact every selected
point W on C_U has UW=UP=1 and UW's direction lies strictly
toward Q from UP. Angular comparison gives XP<XW≤d. If UQ=d
then also XQ<d, since otherwise Y,Q are distinct intersections
of the d-circles at U,X and their distance would exceed one.
This second argument works even without opposite occupancy.

**(ii) The opposing single's flanks.** For any boundary mark
X on C_T, a U-single W has WV<d. Suppose WV=d. The ray WX
intervenes strictly between WU and WV. To justify the angular
order, W is on the interior side of UX since UW lies toward
Q from UP, whereas UX is beyond UP. Also W is strictly on
the interior side of XV: otherwise apply the exterior comparison
(1) of junction locality to X,V with witnesses T,Q. Indeed
XT=1, VQ=D, VT,XQ,TQ≤1, the witnesses are on the inner
side in the polygon augmented by X, and WT,WQ≤1. It would
give WV<XV≤d. Thus UX and XV are on the far chain from W,
giving the asserted order (equivalently WX is inside the
angle UWV because W is on the inner side of both edges).
Here W is also on the inner side of UV by the same exterior
comparison for the original active side, since UW=1>UV.
The angle UWV is acute since UV≤d. From W scan from U
at unit scale past visible X at distance ≤d. The strict
scan gives WV<WX≤d, a contradiction.

If moreover XW=d and a full receipt occurs, then WP'<d.
Otherwise W is equidistant at d from X,P' on the unit
circle at T. Their separation is at most d since P' is not
a support of X. On the bisector the branch pointing away
from X,P' gives distances above one, so TW points toward
their short-arc midpoint. For r=TW∈[D−1,1] we get

    δ=1−d²≥r(√3−r)>p/√3,

since the cosine of the half-angle is at least √3/2, and
the concave quadratic exceeds p/√3 at both endpoints by
D<1.084. This contradicts the receipt.

**(iii) Junction marks.** If X₀ is marked, then Z₀ cannot
be selected. The extremes U,V in (3) lie on the d-circle
about Y with X₀ intermediate on their short arc. Y lies on
the inward perpendicular bisector ray of UV, and Z₀ is
farther out on that same ray as its distances to U,V are
one. Thus X₀Z₀>X₀Y=d. Here Z₀ is the inner unit-circle
intersection at U,V, as given by the arc construction
(the ray UZ₀ is strictly between UT and UQ, both in
the inner half-plane of UV).

When b=2, a marked X₀ excludes a full receipt anywhere.
Use the trapezoid of §3 and write

    A₁=√(1−x²/4),       B₁=√(d²−y²/4).

Then X₀=(0,A₁), Y=(0,H−B₁). Since X₀ is exterior across
UV and X₀Y=d, we have A₁−H=d−B₁. Rationalizing,

    δ−p = y²(H−B₁)/(d+B₁)
         = xy²(2y−x)/(4(d+B₁)(H+B₁)).

Thus p−δ≤x²y²/(4(d+B₁)(H+B₁))<xy/4, since xy≤d²
and H,B₁≥√3 d/2. This forces δ>3p/5>p/√3, as required.

## 6. Local payment

Assign each full receipt to either endpoint. A clean vertex
can pay up to two; each touched vertex can receive at most
one. We check that the ordinary charges plus marks and any
assigned receipt fit 2+S at every touched vertex, and then
identify the additional spares for the empty jumps.

* With an active mark the other arc is empty, so there is
  no second mark or receipt; the ordinary spare suffices.
* With a receipt but no mark, or one mark but no receipt,
  the same spare suffices.
* With a receipt and one boundary mark the ordinary cost
  must be at most S. The only possible adjacency is opposite
  singles. If present, the mark must itself be one of these
  singles: the pair excludes X₀,Z₀ and uses the selected
  positions nearest these endpoints by the angular comparison
  in §2 of the one-empty-jump proof. The other single loses
  both active flanks by (ii), giving the claimed cost.
* With two marks, both are boundary marks. If both are
  singles, each loses both active flanks by (i) and (ii).
  Ordinary cost is at most S−1, allowing even a receipt.
  Otherwise one is a junction X₀ and the other a U-single,
  say W. By (iii) the other junction is absent. Again W
  loses both flanks, by (i) at W and (ii) at X₀. There
  is no adjacency: X₀Z₁ would force X₀W>d by product
  monotonicity; X₁Z₀ is absent, the single–remote-end
  candidates require the opposite arc populated only at
  that remote endpoint, and opposite singles forbid X₀.
  This gives at most S−1, as needed.

At each empty jump take two extra units. They pay its b
active legs, specials and reciprocal surcharge unless b=2
and there is a special, or b=1 and there are two specials.
In fact b=0 pays even a reciprocal edge, which excludes
specials. Consider the remaining cases.

**Both junctions selected.** For a special X₀Z₀, neither
junction can be marked by (iii), and no other mark at these
vertices is possible because both arcs at each are populated
and the nearest positions are the junctions. At either vertex
neither adjacent junction pair can occur by product comparison
against X₀Z₀; the single–remote-end and opposite-single
options also fail. Ordinary cost is at most S, leaving a
spare even after a receipt, as needed.

**One junction selected.** Say X₀ is selected and Z₀ absent.
For a special X₀W with a U-single W use vertex T,U (for a
V-single use V,Q). Both arcs are populated, there is no
adjacency by the same argument used above for X₀ and W,
and the only possible marks are X₀ and W.

If X₀ is unmarked and b=2, a mark on W loses both flanks
by (i) applied to W (TV=d). Thus ordinary cost plus marks
is at most S, leaving a spare at each participating vertex
even after a receipt. When X₀ is unmarked and b=1, two
specials together need only **one** spare. Use T,U if TV=d,
or Q,V if UQ=d. At that end the same argument works:
the corresponding participating single, if marked, loses
both flanks by (i), so one spare remains after a receipt.
No such saving is asserted at the other end.

If X₀ is marked and b=2, no receipt occurs by (iii).
Ordinary cost is ≤S, or ≤S−1 if W too is marked by
the two-mark argument. A spare therefore remains even
at the vertex paying the X₀ mark. This supplies distinct
spares for two specials.

Finally if X₀ is marked and b=1, two specials together
need just **one** spare. At the end not charged the X₀
mark, ordinary cost is at most S, and ≤S−1 if the
participating single is marked: (i) at the marked single
kills its remote active flank, and (ii) at X₀ kills its
other flank (WV in the displayed orientation), regardless
of which vertex pays the X₀ mark. There is thus a spare
even with a receipt. All cases with only Z₀
selected are reflected.

**Neither junction selected.** Here at most one special
occurs, so b=2 is required. Write the special as X on
C_T with Z on C_V, both singles. Use the T,U end. Without
marks or a receipt there is a spare. If there is an active
mark, it is U, its boundary extreme in (3) is X by the
nearest-position rule, and XQ<d by the two-circle argument
in (i). No position on C_T can then reach Q at d by tilt
monotonicity and C_U is empty. Only one possible charge to
P remains, giving ordinary cost at most 1≤S.

For a boundary mark with its opposite arc empty the same
argument applies: the mark is X, with XQ<d. If both arcs
are populated, every marked single loses both flanks by
(i) since b=2. Thus after adding the marks, at most S+1
charges occur. In the presence of a receipt no adjacency
occurs by §3, so at most S charges occur before paying
that receipt. Either way the spare survives. Reflect for
the second reading of the special group.

Empty jumps have disjoint incident vertices even across
the seam. In particular a full jump between two empty
jumps uses only one receipt and the argument permits either
end to pay, including the alternating case f=4. Summing,

    μ(d) ≤ a+s+2e+2t ≤ n−1

by (1), as claimed.
