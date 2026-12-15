# Four diameter components with all four jumps occupied at orders 25 and 26

Let $S$ consist of $n=25$ or $26$ distinct planar sites with
two largest realized distances $D>1$ and one. An active is
an original diameter endpoint, and a cut is an actual unit
pair of diameter isolates. A component jump is a simultaneous
step of the original rolling diameter word, occupied when a
cut joins its two advancing gaps.

**Theorem.** Suppose the original diameter graph has exactly
four edge-bearing components, a retained path on at least
eight vertices, and all four original jumps occupied. Only
strictly intermediate original diameter leaves are omitted
in the retained-path description. If
$$
                         m\ge \sqrt{D^2-1/4}-\sqrt3/2
$$
for the original minimum $m$, two distinct actual lengths
each occur on at most $n$ original unordered pairs.

This does not treat a vacant jump at four components, or
make an assertion for all values of the occupied-jump count.

## 1. Opening the remaining original case

Suppose failure. By [2199][forest] the original diameter is
rare, its graph is a forest, all other ranks are rich, and
at the third distance $d$ we have $\delta=1-d^2<p=D^2-1$.
At $h=q=4$, [3200][pop] forces the original roster to be a
bare $P_8$ and three bare single edges. The active-and-cut
polygon $H$ has 22 vertices, with 14 actives and 8 cut
endpoints, and each jump has exactly one cut with one
endpoint on each advancing gap. In particular the cuts
are a matching. Write $F$ for the original sites outside the vertex set of $H$,
$s_0=|F|=n-22$, and split $F$ as its
supported sites $E$ and its pins $I$, with $i=|I|$.
A pin has neither an original unit nor diameter partner.

The weak gap permits no selected fan seam by [3200 §1][pop].
An ordinary double would need both its disjoint unit support
contacts to cross a cut while those supports lie on opposite
sides of the cut, impossible. Since all jumps are occupied,
all sites in $E$ are singles. Let $b$ be the missing active
switch marks and $w$ the missing original occupied arms.
The original [1960][cuts] identity has $j=0$, $q=g=4$,
one multiedge component and no removed leaves, hence
$$
                          b+w+i\le2                              \tag{1}
$$
by original unit richness.

The sector $\delta\le2p/3$ is covered by the original
high-population application of [3202][lowpop]. The sector
$\delta>2p/3$ with $\delta/m+m\ge\sqrt3$ is covered by
[3203][highpop] at $h+q=8$. These statements are used only
at their literal published scope. We may therefore use
$$
                        2p/3<\delta<p,\qquad
                        \delta/m+m<\sqrt3 .                     \tag{2}
$$
Select diameters from distinct components to get
$D\le2/\sqrt3$, so $p\le1/3$ and $D^2<2d^2<1+d^2$.
The active and cut polygon is the original strict polygon;
its sides are low by the exact cut-arc equality of
[2444][cutarc].
All support witnesses, flanks and arms used below are
actual in this original word unless a comparison point
is expressly named.

**Visibility and the outside count.** Every vertex of
$H$ is visible at unit scale in the original set. A cut
site uses its cut mate; a bare endpoint uses the unit
step toward its actual degree-one mate by [1899][planar].
Each $P_8$ vertex is an extreme at one of its pivots
with another mate. The two consecutive support arcs
meet in the original active unit lens by [2255 §2][arcs].
Their inward junction sees all original actives within
one. In a frame with supports horizontal, its height
is $F_1=\sqrt{1-z^2/4}$ and the pivot height is
$G=\sqrt{D^2-z^2/4}>F_1$. Every original isolate sees
both supports within one and hence has height at most
$F_1$, so it is closer to the junction than to that
actual pivot, and therefore within one. Thus this is an
original-set witness. In particular [1899][planar] gives
at most two $d$-neighbors in $H$ for every supported
isolate in $E$, using its actual unit neighbor and
$D^2<1+d^2$. A pin also has at most two $d$-neighbors
in $H$ **combined**: its active targets must be extremes
of the entire short ray list by [2169][pin]; if a cut
target were intermediate its actual cut mate would have
to be unit from the two bracketing targets by the
dot-product argument of [2678 §5][transverse]
(reproduced in [3202 §1, item 2][lowpop]), contradicting
the two-circle intersection. This latter local argument
needs only $D\le\sqrt2\,d$, the original cut mate and
absence of larger pairs at the pin, not $\delta\le2p/3$.
Thus all $H$-to-$F$ contacts at $d$ cost at most $2s_0$.

## 2. The original $H$-to-$H$ contacts

### Inside the four strips

An occupied jump has terminal diameters $WR,NS$ and
cyclic order $W,G,N,\ldots,R,L,S$, where $GL=1$ is
the singleton cut. Its strip is the nine pairs between
the lists $(W,G,N)$ and $(R,L,S)$. The two diameter pairs
and $GL$ do not cost a contact; the same-shore pairs
$WG,GN,RL,LS$ are consecutive polygon sides at one of
the lowest two lengths and are also below $d$. A missing arm costs at
most one. Moreover $WS=d$ requires $WL=SG=1$.
For instance if $WL\le d$, the original ray to $L$
lies strictly between $WR$ and $WS$ in the strict
polygon order, and the latter ray is acute to $WR$.
The diameter-scale monotonic comparison of [1899][planar]
at source $W$, using $R$ and the original visible cut
site $L$, forces $WS<WL\le d$. Reverse at $S$ for
the other arm. Similarly $NR=d$ requires $NL=RG=1$.
There are therefore at most $1+w_g+\nu_g$ contacts at
a strip with $w_g$ missing arms, where $\nu_g=1$ just
when all four arms are actual and both crossed legs
are at $d$. Put $\nu=\sum\nu_g$. The total strip bound
is $4+w+\nu$. The strip sets involve their own actual
gap lists; treating their union via this sum is an
upper bound without needing a second charge for a pair.

### Active pairs outside the strips

Use the original active high-block flanks, as in
[2702 §3][shoulder]. A pair with both inward flanks
diametral reads a missing active mark, at most $b$
outside the occupied strips. Otherwise it reads an
actual unit mark $UX$ and the other target $Y$ is the
immediate active neighbor of $U$ in the opposite direction.
For any genuine diameter mate $V$ of $U$ the cyclic
order gives $YV+1>YX+UV=d+D$, so $YV>d$.
All actual active unit marks here are internal $P_8$
switches. A cross-component $Y$ would need a unit across
an occupied jump, impossible. Within the path the
remaining readings from a three-step switch have either
one or five steps. One step is diametral. The two outer
switches of a possible five-step contact must both be
actual: its endpoint sees the intervening opposite-row
active strictly between its actual diameter mate and its
$d$-target, so the acute diameter-scale comparison would
exclude a low intervening contact. If $D+d>2$, the
five-step pair and the central diameter are opposite
sides whose two outer unit marks are diagonals, impossible.
If $D+d\le2$ and the middle switch is marked, the actual
five-vector calculation of [2680 §2][turnlocal] also
forbids the pair. Its premises are the three marked
switches on these six actual path vertices,
$D\le2/\sqrt3$, $d\le2-D$ and $\delta\le p$; no ratio
or missing-arm hypothesis enters. Otherwise the missing
middle switch determines the five-step pair. So all
active–active contacts outside strips cost at most $2b$.

### Cut exits, including reciprocal arms

For a cut site $G$ its only possible high partners in the
original polygon are the opposite strip's two terminal
ends and its own cut partner, in the consecutive block
$R,L,S$ above. A $d$-target outside that strip must
immediately flank this block at one of its actual filled
arms. Indeed at $G$ use the closest original unit
support on the relevant angular side. The ray to the
$d$-target is acute by $D^2<1+d^2$; any intervening
low visible site would give a strictly shorter later
target by [1899][planar]. Thus the exterior contact
uses the appropriate filled arm $XU=1$ at active $U$
to a cut source $X$, with target $Q$ the immediate
neighbor of $U$ in $H$ on the side away from the
actual cut mate $P$ of $X$, also a neighbor of $U$.
Its direction is a true neighbor slot. At the $P_8$
there are four such possible owning centers, the two
terminal leaves and their two terminal pivots. Each
belongs to only one occupied jump, so at most one
possible outside target per center: at most four
cut exits altogether here.

At a bare endpoint $U$ with mate $V$, the other neighbor
$Q$ in this cut exit is a cut endpoint of its other
jump. We show the **reciprocal arm $VQ=1$ is necessary**.
If $VQ\le d$, put $U=0,\ X=(1,0)$ and write the signed
heights of $Q,P$ as $h_Q,-h_P>0$; the supporting ray to
$X$ is strictly inside the polygon angle at $U$.
Their projections on it are $(|Q|^2+\delta)/2$ and
$|P|^2/2$, because $XQ=d$ and $XP=1$.
Their spans from $U$ are strictly below one.
Since $VP\le1$, the two comparisons give
$2V\cdot Q\ge |Q|^2+p+\delta$ and
$2V\cdot P\ge |P|^2+p$. Weight them by the opposite
heights and use $V_x\le D$, to obtain
$$
     h_P(|Q|^2+\delta-D-1)+h_Q(|P|^2-D-1)\ \ge\ 0 .
$$
Both terms are negative because $|Q|\le d$ and
$|P|<1$. This contradiction proves the reciprocal
arm. It is the tied-side low-arm calculation of
[2717 §4][twobare], valid without its opposite
sum or population assumption.

Consequently each actual cut exit across a bare edge
can be read both ways, at the two respective active
ends, with both needed real arms. The only two possible
pairs connect the cut endpoint on one shore of one
incident gap to the cut endpoint on the opposite shore
of the other gap, or the exchanged choice. If both tied,
the reciprocal arms let both be read at the same bare
endpoint, spending its two opposite mixed slots:
for the above neighbors $P,Q$, the two sources satisfy
$XU=YU=XP=YQ=1$ and $XQ=YP=d$, naming the first source
to tie $Q$. Each source's actual cut mate is the other
source's target. The mate $V$ is unit to both
$P,Q$ by reciprocity, $PQ\le d$ since these are cut
endpoints of distinct jumps, and the actual two sources
are mutually low for the same reason. The local
two-mixed-slot obstruction of [2702 §2][shoulder]
therefore excludes two exits at this bare edge.
It depends on $\delta\le p$, $D<7/6$, the actual
neighbor arms and the two polygon-angle readings, not
on the sign of $D+d-2$ or the global saturation
hypotheses of 2702. At most one cut exit is paid per
bare component. A pair shared by two jumps uses their
unique common component, so the three bare components'
categories do not duplicate a pair.

There is no exit at a bare component whose two incident
jumps both have $\nu_g=1$; we give the local
double-$\nu$ check of [2717 §4][twobare] explicitly to
separate it from the sum and palette hypotheses there.
At such a strip its two low ordinary bases $x,y$ form
the centered trapezoid with diagonals $D$ and legs $d$.
So $xy=p+\delta$, and the actual inward unit cut
junctions' separation one gives
$$
 \delta=p-4(1-F_1(x))(1-F_1(y))>4p/5,\qquad
 F_1(v)=\sqrt{1-v^2/4}.
$$
The identity follows by expanding the centered height
$\sqrt{d^2-(x-y)^2/4}$ and the separation
$F_1(x)+F_1(y)-\sqrt{d^2-(x-y)^2/4}=1$.
The strict lower bound follows from $1-F_1(v)<v^2/6$:
equivalently $\delta>4xy/9=4(p+\delta)/9$.
At fixed $xy$, the product $(1-F_1(x))(1-F_1(y))$
determines $x^2+y^2$, since it equals
$(xy)^2/[16(1+F_1(x))(1+F_1(y))]$, whose denominator
strictly decreases with $x^2+y^2$. Indeed both the
product and the sum of the two positive $F_1$ values
strictly decrease as that sum of squares increases.
So all $\nu$ jumps have the same unordered bases.

At a bare endpoint $U$ its two cut neighbors $P,Q$ are
on opposite sides of the actual line $UV$ and are unit
to $V$. The same-shore distance from an active endpoint
of a base of width $x$ to its cut neighbor is
$\sqrt{2-2F_1(x)}$, by the centered coordinates.
If $UP=UQ$, the two neighbors reflect in $UV$, and
the two candidate cut sources reflect too by their
unit-circle incidences and strict shore positions.
Either exit then implies both, already excluded.
If $UP\ne UQ$, an exit source $X$ from the $Q$-jump
has $XV=UP$, because the common base widths swap
across that jump. Since its cut to $Q$ crosses $UV$,
$X$ and $P$ are on the same side of $UV$. The swapped
distances $XU=PV=1$, $XV=PU$ make $X,P$ reflections
across the perpendicular bisector of $UV$. The projection
of $P$ from $U$ is $(p+(UP)^2)/(2D)$, so
$$
                           XP=(1-(UP)^2)/D<d .
$$
For the strictness, $(UP)^2\ge x^2/4>81p^2/100$ since
each base exceeds $9p/5$ (their product is
$p+\delta>9p/5$ and each is below one), whereas
$1-Dd\le1-\sqrt{1-p^2}<13p^2/25$ for $0<p\le1/3$.
The reflected exit is ruled out in the same way.
Thus the double-$\nu$ saving applies in either sum band.

Let $r_\nu$ count bare components whose two incident
jumps both have $\nu_g=1$. Across the three bare
components the four jump positions form a path (its
ends are the two jumps bordering the $P_8$).
Hence $\nu-r_\nu$ counts runs of chosen positions on
that four-vertex path and is at most two. The total
inside $H$ is therefore at most
$$
     (4+w+\nu)+2b+(4+3-r_\nu)\ \le\ 13+w+2b.                    \tag{3}
$$

## 3. Original pairs within the small outside layer

The supported singles' bad-bracket tests from
[2594 §4][bracket], [2717 §2][twobare] give the following
original localization. A single tying a second supported
site needs a bad bracket on its short unit arc. A bad
seam bracket needs the partner to be unit at the seam
pivot. A bad ordinary bracket needs opposite-shore
support, and a filled actual cut arm is a good bracket
in that direction. Two bad seam brackets are impossible
by the actual adjacent-pivot calculations: for high sum
use [2660 §3][highsum], with
$2(D-1)^2<p-\delta$ following from $D+d>2$; for low
sum use [2680 §4][turnlocal] with
$\delta\ge(2-(D-1))(D-1)$ from $D+d\le2$.
Their local pivots and outboard diameters are actual
within the $P_8$, and the low-ratio and scale
requirements hold by (2). Thus both possibilities for
the sum satisfy the original localization; no global
one- or two-bare theorem is applied.

For the numerical common-support cap, concavity of
$t(\sqrt3-t)$ between $m$ and one gives
$t+\delta/t<\sqrt3$ for every $m\le t\le1$:
the low ratio gives it at $m$, and $\delta\le1/3$
gives it at one. Therefore for an actual isolate
\(X\) two \(d\)-targets with the same unit support
would have separation greater than one by the
two-circle formula, contrary to their actual being
in $E$. At a failed ordinary arm only the actual
extreme facing that direction can pay if the other
bracket is good, by clipping its short unit-circle
arc with a $d$-disk. These are the local
supported-pair tests also used in [2750 §2][supports].

We claim at most $w$ actual $E$–$E$ pairs at $d$.
A same-component path match uses one genuine
terminal leaf-pivot pair and a missing pivot arm:
the other seam bracket at that terminal pivot is
good against a single supported by its terminal
leaf. There is at most one such pair per failed
pivot arm by the actual extreme and common-support
cap. A same-bare match requires failed ordinary
directions at **both** mate endpoints. Since
$w\le2$, its two actual disjoint failures pay at
most one such match; the other bracket at each
end is good in that case. Same-support pairs
have no bad bracket. A different-component pair
requires two opposing failed arms at its unique
common jump. If such a pair exists, it uses both
of the available failures, and its two facing
extremes name at most one pair (the alternate
reading would require the other failed arms).
At most one failure is on the only nonbare
component, so at most one path match can coexist;
no bare match can coexist, since two failures in
different components cannot both be on one bare.
If no different-component pair exists, the path
and bare match charges alone are at most $w$.
This proves the claim without charging any nonexistent
vacant direction or treating two failed arms as the
same occurrence.

A pin has no $d$-contact in $E$ here. If it had one,
its original $d$-disk would expose that supported
site outside the active polygon. The radial
insertion test of [2678 §5, occupied insertion][transverse]
rules out insertion at a seam. In an ordinary occupied
gap it requires **two separate failed arms**: the
opposite cut-endpoint arm across the inserted
side (or its radial disk excludes the insertion)
and the supported site's own active-support arm
(or the protected bracket would lie on the
outward unit-circle arc outside the pin disk).
This is the source's original occupied-gap
comparison with actual cut mates, not any
low-deficit sum estimate: it uses the pin's
original $d$-disk containing all other actual
sites, the membership in the unit lens, and the
cut's strict side order. All of these hold here.
But $i\ge1$ gives $w\le1$ by (1). Therefore internal
$F$ contacts cost at most $w+\binom i2$,
with the latter term paying any original pin-pair.

Add (3), the $2s_0$ mixed bound, and the internal $F$
bound. Since $i\le2$ and $b+w+i\le2$,
$$
 \mu(d)\le13+2s_0+2(b+w)+\binom i2
        \le17+2s_0-2i+\binom i2
        \le17+2s_0 .
$$
For $s_0=3$ or $4$ this is at most 23 or 25,
respectively, strictly below the required rich
multiplicity. This finishes the remaining low-ratio
case and proves the four-occupied theorem. $\square$

**Reproduction.** Run sha256sum -c 3205.sha256 and
python3 -IB verify.py | diff -u replay.txt -. The
diagnostic covers the four-jump run counts, reciprocal
arm slots, and the integer conservation of charges.

[planar]: https://github.com/blakestone-x/math/blob/9593a6a90dead263daab180e1e53cb13263cc9df/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[pin]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/no-active-third-distance-mark-2169/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[bracket]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[highsum]: https://github.com/blakestone-x/math/blob/f4ae8af93f382591c7aa6f7ae02d9ddedc232646/Erdos-132-convex-lattice/original-low-ratio-saturated-one-edge-2660/theorem.md
[transverse]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[turnlocal]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-path-low-ratio-shoulder-2680/theorem.md
[shoulder]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/saturated-path-forests-low-sum-low-ratio-cut-2702/theorem.md
[twobare]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/weak-two-bare-low-ratio-single-defect-sum-split-2717/theorem.md
[supports]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/high-sum-two-defects-2750/theorem.md
[pop]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[lowpop]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[highpop]: https://github.com/blakestone-x/math/blob/1c5167eded8830128c830edce9f72ea1411d79f2/Erdos-132-convex-lattice/component-jump-eight-high-ratio-3203/theorem.md
[cutarc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
