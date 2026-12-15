# Mixed occupied and vacant jumps at total count eight

Let $S$ consist of $n=25$ or $26$ distinct planar sites, with its
two largest realized lengths normalized to $D>1$ and one. An active
site is an original diameter endpoint, and a cut is an actual unit
pair of diameter isolates. Let $h$ count the original edge-bearing
diameter components. An original jump is a simultaneous step in the
cyclic diameter word, and $q$ counts jumps occupied by an actual cut.

**Theorem.** Suppose that $(h,q)$ is $(5,3)$, $(6,2)$ or $(7,1)$,
some diameter component has a retained path on at least eight
vertices, and the original minimum satisfies
$$
                      m\ge \sqrt{D^2-1/4}-\sqrt3/2 .
$$
Here the retained order omits only original strictly intermediate
diameter leaves. Then two distinct realized distances each
occur on at most $n$ original unordered pairs.

The three cases are mixed: both occupied and vacant jumps occur.
For $(5,3)$ the remaining high-deficit case is excluded by the
original unit count. For $(6,2)$ and $(7,1)$ it is excluded by
an original third-rank count. Only these three component and occupied-jump profiles are claimed.

## 1. The original data in the remaining band

Suppose failure. By [2199][forest] the original diameter graph is
a forest, $D$ is rare, and at the actual third distance $d$ we have
$\delta=1-d^2<p=D^2-1$. Every non-diameter rank is rich. Since
$h+q=8$, [3200][pop] gives the original bare $P_8$ plus $h-1$
single edges, exactly one actual cut at each occupied jump,
and $a+c=22$ for the original active and cut-endpoint counts.
Write $H$ for these 22 original sites in their strict polygon
order, $F=S\setminus H$ for the remaining sites, and
$s_0=|F|=n-22\le4$. There are exactly twelve ranks. Write
$L=\lambda_2$ for the actual rank just above the minimum $m$.
Every side of $H$ is $m$ or $L$ by the equality statement
of [2444][cutarc]. The original rich minimum gives
$$
                             L/m\le\sqrt{2+\sqrt3}<2              \tag{1}
$$
by [1319][richgap]. This includes equality in that sharp gap bound.

There are no actual selected fan seams, by the weak
disconnected condition as checked in [3200 §1][pop].
The low-deficit case $\delta\le2p/3$ is already excluded by
[3202][lowpop], with at least three components, no selected
seam and $s_0\le4$ with cuts. In the rest of the proof work
with $\delta>2p/3$. The local original two-junction comparison
of [3202 §3][lowpop] excludes two ordinary doubles at one
vacancy, without requiring any actual leg marks.
Write $v=h-q$ for the vacancies and $j$ for the ordinary
doubles, so $j\le\min(v,s_0-i)$, with $i$ the number of
pins (sites with neither an original diameter nor an
original unit partner). No noncut double belongs to an
occupied jump: a cut strictly separates its ordinary
supports and both unit rays could not cross that cut.

Let $b$ be the unused original active marks, including
switches and vacant legs, and $w$ the unused actual occupied
arm positions. The original unit identity of [1960][cuts]
has $g=q$, $u=0$ and exactly one multiedge component here, so
$$
                      1\le\mu(1)-n=j+q-1-i-b-w,
                \qquad b+w+i\le j+q-2.                          \tag{2}
$$
For $q=3,2,1$ the bounds on $j$ are respectively $2,4,4$;
in particular $b\le4$. The bare $P_8$ has five genuine
switch positions, so at least one original switch is
marked. Its six original two-step chords are sides of
$H$: they are ordinary fan sides between consecutive
mates in the original active rows, with no cut insertion
inside a component. Each thus has length $m$ or $L$.

## 2. A marked switch forces two lost arms at every occupied jump

The induced diameter matching consisting of edges $01,34,67$
of $P_8$ and the $h-1$ bare edges has at least seven elements.
Two successive projective directions have gap at most
$\pi/7$. Orient the corresponding diameter vectors to
subtend that gap. The sum of their exchanged head vectors
has the same norm, and each exchanged distance is at most
one, by the induced matching. Thus
$$
                  p/D^2\le\sin^2(\pi/14)<1/19.                    \tag{3}
$$
For the last strict inequality, $\sin x<x$ on this
range and $\pi<22/7$ give $\sin^2(\pi/14)<(11/49)^2<1/19$.

At any vacancy the terminal diameter diagonals form a strict
convex quadrilateral, with ordinary bases $x,y$ and crossed
legs $r_1,r_2\le1$ (there are no cross-component diameters).
Both $x,y$ are sides of $H$ because no cut is inserted at
a vacancy. Ptolemy's inequality gives
$$
                       D^2\le xy+r_1r_2,\qquad p\le xy\le L^2.    \tag{4}
$$
In particular $p\le L^2$ since there is at least one vacancy.

At a marked switch of the actual bare path, write the
two successive half-turns as $\alpha,\eta>0$ and their
two-step chord lengths $z_1,z_2$, each $m$ or $L$. In
the actual rolling orientation successive edge-vector
turns have one sense; the two-step chords give
$z_1=2D\sin\alpha$, $z_2=2D\sin\eta$, with
$\alpha,\eta<\pi/6$ since $z_1,z_2<1<D$.
The alternating three-vector calculation in
[2680 §2][turnlocal], or expansion of
$|1-e^{2\mathrm i\alpha}+e^{2\mathrm i(\alpha+\eta)}|^2$,
gives
$$
                         p=2z_1z_2\cos(\alpha+\eta).              \tag{5}
$$
This identity itself does not assume a sign of $D+d-2$.
If both chords are $L$, the cosine is strictly greater than
$1/2$ and (5) contradicts (4). If they are $m,L$, (5) first
gives $mL<p$. Since $1<L/m<2$,
$$
 \sin^2(\alpha+\eta)\le (m+L)^2/(4D^2)
   <\frac{9p}{8D^2}<9/152 .
$$
Indeed $(m+L)^2/(mL)=L/m+2+m/L<9/2$.
Now $2\cos(\alpha+\eta)>\sqrt{143/38}>\sqrt{2+\sqrt3}$;
the last square comparison is $67/38>\sqrt3$.
Thus (5) again gives $p>L^2$ by (1). Hence every
actual marked switch has $z_1=z_2=m$, and the existence
of one gives the strict identity
$$
                         p=2m^2-m^4/D^2<2m^2 .                   \tag{6}
$$
Both the equal-$L$ and the mixed exclusions use actual
original marked switches only.

At an occupied jump choose its actual singleton cut $UV$.
The strict polygon in order at this opening has the
extreme active neighbors of the cut endpoints denoted
$P_1,P_t$ on one shore and $Q_1,Q_t$ on the other
(in order $U,P_1,\ldots,P_t,V,Q_t,\ldots,Q_1$).
These are the adjacent active sites in its two gaps; no
other cut endpoints lie in them. The two actual terminal
diameters of this ordinary jump are $P_1Q_t$ and $P_tQ_1$
by the original opening and half-period exchange of
[1960 §1][cuts]. Their respective possible arm pairs are
$$
                   (VP_1,UQ_t),\qquad (UP_t,VQ_1).
$$
They are four distinct original arm positions. If both
arms in the first pair are unit, put $U=(0,0),V=(1,0)$
and write $a_0=UP_1$, $b_0=VQ_t$. The endpoints of that
actual diameter have coordinates
$$
 (a_0^2/2,a_0 G(a_0)),\quad
 (1-b_0^2/2,-b_0 G(b_0)),\qquad G(x)=\sqrt{1-x^2/4}.
$$
Here they are on opposite sides of the cut, and
$a_0,b_0$ are original sides of $H$ in $[m,1)$.
Their squared separation gives
$$
              p=a_0^2b_0^2/2+2a_0b_0G(a_0)G(b_0)\ge2m^2 .
$$
Both terms strictly increase in either variable for
$0<a_0,b_0<1$ (the derivative of $xG(x)$ is
$(1-x^2/2)/G(x)>0$), and evaluation at $(m,m)$ gives
$2m^2$. This contradicts (6). Reverse the cut and the
two shores for the other terminal diameter. Consequently
each of its two distinct arm pairs requires a loss,
at every occupied jump. Different jumps have different
cut endpoints in their advancing gaps, so these are
distinct original arm losses:
$$
                          w\ge2q,\qquad j\ge q+2+b+i .             \tag{7}
$$

At $q=3$, (7) requires at least five doubles but there
are just two vacancies with at most one each. This is
the unit-only contradiction for that row.

## 3. The exact $q=2$ and $q=1$ roles

At $q=2$, $j\le4$ and (7) force $j=4,b=i=0$;
in particular $s_0=4,n=26$, and (2) forces $w=4$.
All vacant legs are marked. At $q=1$, (7) and
$j+i\le s_0\le4$ force $i=0$, $j\ge3+b$, and $b\le1$.
Of the six vacancies at least one has both legs
marked. In both rows there is therefore some fully
marked vacancy. Its base product is $p$ by the local full-trapezoid
calculation in [2672 §2][barelocal]: with one base at
$(\pm x/2,0)$, subtract the two squared endpoint distances
$D^2$ and one to get other abscissas $\pm p/(2x)$.
The other two vertices have the same positive height
by these squares and convex order, so the other base
has length $p/x$. Also (6) implies
$$
 p>mL,\quad\text{since}\quad
 p/m^2=2-m^2/D^2>2-p/D^2>37/19>\sqrt{2+\sqrt3}.
$$
Here $p>m^2$ by (6) and $m<D$, and the last strict
comparison follows by squaring $647/361>\sqrt3$.
Thus (4) already forces both ordinary bases of
**every** vacancy to be $L$. A full vacancy now gives
$p=L^2$, and (4) forces $r_1r_2\ge1$ at every vacancy.
Since neither leg can exceed one, all original vacant
legs are actually unit. From this point $b$ counts
only missing switches; $b=0$ in the $q=2$ row and
$b\le1$ in the $q=1$ row. These conclusions do not
assume that an empty vacancy has an actual double.

## 4. The remaining third-distance pairs

In both remaining rows we use all original sites and
all original distances. We partition the $d$-pairs
as follows.

### Strips and cut exits together: at most $5q$

For an occupied singleton strip write its order as
$W,G,N,\ldots,R,Z,S$, with $GZ=1$, terminal
diameters $WR,NS$, and crossed legs $WS,NR$.
The opposed three-site lists are $(W,G,N)$ and
$(R,Z,S)$. Among their nine cross pairs, only the
four arms (if missing) and two crossed legs can
contribute at $d$. Moreover $WS=d$ requires both
$WZ=1$ and $SG=1$: if $WZ\le d$, the ray to $Z$
lies strictly between the diameter ray $WR$ and the
acute $d$-ray $WS$, so the diameter-scale monotone
scan of [1899][planar], with the actual cut vertex
visible, would give $WS<WZ\le d$. The other
condition is its reflection at $S$. Similarly
$NR=d$ requires $NZ=RG=1$. As $w_g\ge2$ at each
occupied jump by (7), both crossed legs cannot
contribute. Thus each strip charges at most $1+w_g$,
where $w_g$ counts its actual missing arms.

For a cut site's $d$-contact in $H$ outside its own
strip, its actual high interval in the cyclic order
at that site is a subinterval of the three consecutive
original opposite sites (a terminal, its cut mate,
the other terminal). Indeed the cut mate is the only
unit partner which is an isolate (the actual cuts
are a matching), its only possible active high
partners are the two actual arms, and all three
sites are consecutive at this singleton cut.
Every cut site is visible at scale one by its actual
cut mate. Every active is visible there too: a bare
endpoint has a unit-step witness toward its degree-one
mate by [1899][planar]; at a $P_8$ site use any
genuine adjoining seam with its other support mate
and common pivot. By [2255 §2][arcs], its inward
junction in the original active lens sees all original
actives within one. On the support
bisector its height is $\sqrt{1-z^2/4}$, strictly below
the pivot height $\sqrt{D^2-z^2/4}$ for support span $z$.
Every original isolate is within both support disks and
has height at most the junction height. It is therefore
strictly closer to the junction than to that active pivot,
and the junction sees all original sites within one.
The original active-lens interior and its cyclic arc
order hold since $D<\sqrt2$ (use an active bounding-box
center and the strict exposing normal on a smooth arc).
Thus for an outside $d$-contact, start the acute scan
at its nearest actual high ray: an intervening low
visible site would give a strictly smaller later
length by [1899][planar]. Acuteness follows from the
unit high ray and $D^2<1+d^2$. The target therefore
immediately flanks the high interval, outside the
three opposite sites. Such an outside exit necessarily
passes a **filled actual arm**, and the next site past
that arm in the strict polygon order is unique. This
argument allows the target to be an active near an empty
vacancy or a cut site of another jump. Neither target
requires an actual ordinary double. It is the original
flank rule of [2594 §§2–3][bracket] with the actual
visibility and interval checked here. There is at most
one d-pair charged per filled arm. A pair with two cut
ends can choose either legitimate exit only once, and
a pair internal to a strip cannot be a cut exit in
another strip since the actual cut endpoint belongs
to its own jump. The strips plus cut exits thus
cost at most
$$
                          (q+w)+(4q-w)=5q.                        \tag{8}
$$

### Active–active pairs outside the strips: at most $2+2b$

We verify the local original active-flank rules of
[2702 §3][shoulder] in these roles. The active order here
is the original active polygon **before** inserting cut
sites; the original forest has no hidden leaves, and
all separate components other than the sole $P_8$ are
bare. The original active high intervals and strict
acute comparisons survive having both vacant and
occupied cuts: they use the original diameter partners,
$D^2<2d^2<1+d^2$, and visible original vertices as
in [2594 §§2–3][bracket]. At a $d$-pair $XY$ of actives
with both inward flanks diametral, the mark-position
rule gives a missing switch or crossed leg. The occupied
crossed legs are already in their strips and all
vacant crossed legs are actual units, so at most $b$
distinct pairs arise here.

Otherwise there is a real unit mark $UX$ and the
target $Y$ is the immediate original active neighbor
of $U$ opposite that mark's interval. For every actual
diameter mate $V$ of $U$, strict diagonal sum in the
order $Y,U,V,X$ or its reversal gives
$$
                         YV+1>YX+UV=d+D .
$$
In particular $YV>d$. If $Y$ is outside the component,
it must thus be unit from every mate of $U$; such a
cross-component unit requires a vacant jump. A path
pivot with two mates cannot have this outside target:
the two marked crossed legs of its sole common jump
with the other component use distinct active ends,
so neither outside end is unit to both mates. These
facts explicitly exclude any reading beyond an
occupied side.

For a bare owner both original gaps in such a
reading are vacant: the actual mark at $U$ uses one,
and $YV=1$ requires the other. Both legs are full at
both jumps, so [2672 §2][barelocal] rules out the two
original bare shortcuts (its square comparison needs
these full trapezoids, $D<\sqrt2$ and $\delta\le p$,
not a condition on the other blocks).

At a path terminal, a cross-gap shortcut using an
internal switch has the exterior active neighbor and
the actual fourth path vertex as its two targets.
It is impossible at an occupied gap by the preceding
strict comparison, and at a full vacancy it is the
exact terminal calculation of [2680 §2][turnlocal]
if $D+d\le2$. Its alternative reading at the terminal
pivot uses the outer leg; if the original first
switch were missing, the strict mate test would
require that very low switch pair to exceed $d$,
impossible. If $D+d>2$, the cross-gap strict sum
already precludes the shortcut: in the exterior
reading the relevant mate comparison cannot exceed
one, and in the alternate pivot reading the comparison
to the first leaf at the internal fourth vertex is
also at most one (it is not a diameter). The only
ordinary fallback left is a true terminal leaf from
its marked vacant leg toward its inner sibling side.
There are only two such leaf places on the sole
$P_8$.

With both directions inside the $P_8$, a three-step
mark and a true original neighbor nominate a one-step
diameter or a five-step candidate. For the latter its
two outer switches must be real: the corresponding
intervening two-step-hull ray lies between the endpoint's
actual diameter ray and the proposed $d$-target; a low
value would contradict the acute scan. In high sum,
the central diameter and five-step side have two
exchanged actual unit diagonals, a strict-diagonal-sum
contradiction. In low sum, if all three switches
are real, the five-vector calculation of
[2680 §2][turnlocal] excludes it, using the actual
six path vertices, $d\le2-D$, $D\le2/\sqrt3$ and
$\delta\le p$. Otherwise the missing middle switch
names just that one five-step pair, costing at most
$b$ extra. Thus outside strips there are at most
$b+2+b=2+2b$ active pairs. The count did not use the
presence of an ordinary double at a vacancy, only
its actual two legs, and did not use a no-cut result.

### Pairs involving $F$: at most $3s_0$

There are no pins in the two remaining rows. Thus
an original site of $F$ has a unit partner, and by
[1899][planar] and $D^2<1+d^2$ it has at most two
$d$-neighbors in the entire original $H$, whose
unit visibility was established above. At most
$2s_0$ pairs go from $F$ to $H$. Within $F$ no pair
is diametral (all its members are original diameter
isolates) or unit (otherwise its endpoints are cut
sites in $H$). If there is an internal $d$-pair,
$d$ is its diameter and the planar diameter bound
[1899][planar] gives at most $s_0$ such pairs.
Otherwise their count is zero. These classes are
disjoint from all $H$-internal pairs and from each other.

Combining (8) with the last two bounds gives
$$
                            \mu(d)\le5q+2+2b+3s_0.
$$
For $(h,q)=(6,2)$, $b=0,s_0=4$, so this is at most 24.
For $(h,q)=(7,1)$, $b\le1,s_0\le4$, so it is at most 21.
Both are rare at the original order, a contradiction.
Together with the unit-only $q=3$ path and the public
low-deficit result this proves all three stated mixed
cases. $\square$

**Reproduction.** Run sha256sum -c 3206.sha256 and
python3 -IB verify.py | diff -u replay.txt -. The checker
tests the rational comparison constants, exact original
integer roles and the pair-budget implications.

[richgap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[planar]: https://github.com/blakestone-x/math/blob/9593a6a90dead263daab180e1e53cb13263cc9df/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[cutarc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[bracket]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[barelocal]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/low-ratio-p3-one-edge-shoulder-2672/theorem.md
[turnlocal]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-path-low-ratio-shoulder-2680/theorem.md
[shoulder]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/saturated-path-forests-low-sum-low-ratio-cut-2702/theorem.md
[pop]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[lowpop]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
