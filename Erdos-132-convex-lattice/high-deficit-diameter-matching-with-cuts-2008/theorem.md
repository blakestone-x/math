# A two-rank sum bound for high-deficit diameter matchings

Let $S$ be $n$ distinct planar points with two largest distinct lengths $D>1$ and $1$. Suppose the entire diameter graph consists of a matching of $h\ge4$ edges and isolated vertices. Write $A$ for the $2h$ diameter endpoints, called active, and $\mu(t)$ for multiplicity in unordered pairs. Let $d$ be the third-largest distinct length (it exists) and put
\[
                    \delta=1-d^2,\qquad p=D^2-1.
\]

**Theorem.** If $\delta\ge p$, then
\[
                  \boxed{\ \mu(1)+\mu(d)\le 2n-\ell\ }          \tag{1}
\]
where $\ell$ counts extra components of unit cuts within opposite active gap pairs, as below. In particular $\mu(1)>n$ forces $\mu(d)\le n-1-\ell$. Thus two distinct lengths are rare, including the diameter.

Active-active units, any number of unit cuts, and arbitrary runs and orientations of the jumps are allowed. We do **not** assume the active layer is regular, that it contains every hull vertex, or that the whole unit-disk intersection has diameter at most one. This does not cover low deficit, a matching of fewer than four edges, or a nonmatching diameter graph.

The main input is the local proof of the [no-active-unit slot bound, 2000](../high-deficit-pure-matching-cuts-2000/theorem.md), called **Base**. We identify exactly which local arguments carry over, rather than applying that theorem outside its hypotheses. The new work is to let an active unit partner occupy a slot, prove the mark transfer, pay for jumps retaining a unit leg, and ensure a site does not spend one degree deficit twice.

## 1. Local geometry and the accounting goal

We recall the notation, relabeling a neighborhood in cyclic order as
\[
                  T,\ P,\ Q,\ \ldots,\ T',\ U,\ V,\ \ldots
\]
where $T',U,V$ are the mates of $T,P,Q$. Labels are always in this lift on $2h$ vertices; one may reverse or exchange the two halves at any end. The jump on the right of the mate pair $P,U$ has sides $PQ,UV$ and legs $UQ,PV$. The $h$ jumps make a cycle on the mate pairs. An **empty** jump has neither leg unit, a **retained** jump has at least one, a **full** jump has both. This convention is about active unit legs, not occupancy by cuts.

We use the [matching disk lemma, 1926](../diameter-matching-circumradius-barrier-1926/theorem.md): this strict cyclic order and mate shift hold, $d$ exists,
\[
             D<1.084,\qquad d\ge D/\sqrt2>1/\sqrt2,\qquad D^2<1+d^2.
\]
Active distances strictly decrease to either side from a mate. Thus all active units are legs and every side and two-step chord of $A$ has length at most $d$. The closed unit disks at the active sites intersect in $K$, with one positive closed arc $C_P$ per support $P$, in cyclic order. Precisely two arcs meet at each junction $J(P,Q)$. The radial unit step $R_P$ from $P$ toward $U$ is internal to $C_P$. Pair names can denote distances.

At $P$ and $U$ measure tilts from $PU,UP$ respectively into the same half-plane containing $Q$ as positive. The $P$-arc runs from negative $J(P,Q)$ to positive $J(T,P)$ and the $U$-arc from negative $J(T',U)$ to positive $J(U,V)$. The rays of $C_P$ lie strictly between $PV$ and $PT'$, all acute to $PU$, with the reverse rule at $U$. Indeed the radial step is inside, the unit extension on either bounding ray is outside the disk at that ray's endpoint's mate, and the two neighboring disk cuts give the indicated signs. Distance to $Q$ strictly decreases on $C_P$ with increasing tilt, distance to $T$ strictly increases. These comparisons use only that the legs are $\le1$; see [1972, §2](../one-double-missing-diameter-jump-1972/theorem.md).

Two consequences will be used repeatedly.

* **Sign.** Positions on $C_P,C_U$ at separation $\le d$ have nonzero tilts of the same sign. For opposite weak signs the squared separation is at least $(2-D)^2=1-p+2(D-1)^2>d^2$ by Base §5. This test is not applied to a unit cut.
* **One retained leg.** For every $X\in K$, if either leg is unit, then
  \[
                XJ(P,Q)<\max(XU,XV).                          \tag{2}
  \]
  For example if $PV=1$, the unit direction to the junction at $P$ is strictly between the radial direction and $PV$. On that short interval the distance to $X$ is strictly below the maximum at its ends by the acute directions; extending $R_P$ to $U$ does not reduce the distance since $XP\le1$. Reverse the labels for the other leg. This is the local [1932 one-leg comparison](../one-missing-cross-leg-1932/theorem.md). Similarly for the other junction. It implies a selected junction here has no unit partner in $K$. The two opposite junctions cannot both be selected, since by sign their separation would then be greater than $d$ and by (2) less than one. At an empty jump both are exterior and farther apart than one by [1963, Theorem 2](../matching-junction-locality-1963/theorem.md).

Write $F=S\setminus A$. A **cut** is a unit pair in $F$. As in Base §1, each cut crosses all disjoint units and diameters by the half-lens inequality. Thus it occupies a pair of opposite open active gaps, giving on the polygon of active and cut sites the lists
\[
                 P,\ X_1,\ldots,X_s,\ Q,\ \ldots,\
                 U,\ Y_1,\ldots,Y_l,\ V,\ \ldots .              \tag{3}
\]
Every occupied jump is empty: neither leg crosses the cut. In a vacant jump the lists are void. The cut cells $X_uY_w=1$ run from $(1,1)$ to $(s,l)$ with steps $(1,0),(0,1),(1,1)$; the last kind counts extra components. Let $\ell$ be their total number, $v$ the number of vacant jumps, $a$ the total number of missing contacts from $PY_1,UX_1,QY_l,VX_s$ over occupied jumps, and $f_{\rm tot}$ the total number of retained legs of length one.

As in Base, partition $F$ into cut endpoints $C$, other sites with unit neighbors $E$, and sites $I$ with none. Write $c,e,i$ for the sizes, $B=C\cup E$, $H=A\cup C$. Each site in $I$ is within $d$ of the entire set, each in $E$ within $d$ of $F$. A single has just one active unit support, a junction two. The four possible active contacts in (3) follow from crossings as in Base: an exposed inactive site's unit edge crosses every disjoint diameter by strict diagonal sums; crossing the other cuts restricts to these four positions. A selected junction at an occupied jump is in $C$ by Base §§1–2: the unit-arc-midpoint witness uses just that jump's two missing legs and $\delta\ge p$, and the exposed junction's two units cannot otherwise both cross a cut there. Let $j$ count the selected junctions in $E$, thus all in vacant jumps by (2) and the gap rule for empty jumps. Then
\[
       n=2h+c+e+i,\qquad
       \mu(1)=c+e+3(h-v)-\ell-a+j+f_{\rm tot}.                \tag{4}
\]

## 2. Slots, marked targets and the cut account

We detail the changes to Base §§2–4, since active unit partners are now possible. A *selected position* on a supporting arc will always mean a point of $F$ on that arc.

All of $H$ and all $d$-targets of pins in $I$ are visible in the sense of Base §2 (on an enclosing circle of radius at most one). All sides of $H$ have length $\le d$. At a pin in $E$ the targets of $H$ at distance $\ge d$ are in far-chain order by the external-side test of Base §2, including its coincident-witness case: the side witnesses are active mates or cut partners, at mutual and cross distances at most one and within one of the pin. This uses uniqueness of mates and no diameter side, not strictness below one. At an $H$ pin use polygon order.

As there, targets in $H$ above $d$ form one block, and $d$-targets in $H$ are immediately outside it, by the [acute scan, 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) from the mate at scale $D$ or the nearest unit ray at scale one. Indeed an intervening visible target at most $d$ makes a later one strictly shorter; the sectors are acute by the diameter bound and $D^2<1+d^2$, respectively. At an active pin its mate has at most one flanking unit contact per side: the first cut site if occupied, the adjacent active vertex if vacant. Cut pins have the same row or column block extended by active contacts as in (3). An $E$ pin sees one or two consecutive supports by vacancy; it need not itself be visible.

Give each active $P$ a directed slot $P\to X$ toward each of its two immediate $H$ neighbors. A slot can count $XZ=d$ with $PZ=1$. Its capacity is one. Unit rays to $F$ are strictly between $PV$ and $PT'$, and active unit rays are these bounds themselves. The ray $PX$ is outside this closed interval, by polygon order; all rays lie in the interior angle at $P$, so the cosine law gives strict monotonicity.

* An $E$-to-$H$ pair at $d$ uses the slot at the adjacent support on that flank.
* Call the $H$ pairs across the two closed lists (3), including bounding active endpoints, **internal** to the jump. In a vacant jump internal $d$-pairs are just the legs at $d$. No leg is shared by distinct jumps.
* Every other $H$-to-$H$ pair at $d$ uses two slots. At an active pin, reaching past a closed list is possible only past an adjacent active unit partner in a vacant jump; otherwise the immediate-neighbor rule stops inside the list. At a cut pin one can pass the opposite list only past a bounding active unit partner. Either way this gives a slot, and the reverse test gives the second. In particular for a vacant jump $P\to Q$ can count such a pair only if **$UQ=1$**: a cut site supported by $P$ would have to lie in the preceding jump, or the other endpoint is $T'$ with $PT'=1$ (not $V$, since $VQ=D$); both require passing $U$ from $Q$. The active case $T'Q=d$ then uses exactly $P\to Q,U\to T'$.

Let $t$ be the following signed weight on each slot: $+1$ for a pair from $E$ to an active site, $-1$ for unused, and zero otherwise (including $E$ to $C$). In particular there is no positive slot in an occupied jump.

We recall the *middle test* of Base §3. The $d$-neighbors of a pin $Y$ occupy a short arc of width at most $\pi/2$, since their pairwise distances are $\le D\le\sqrt2d$. If three are ordered $L,M,N$ on that arc,
\[
  W\ne Y,\quad WM\ge\max(WL,WN)
                      \ \Longrightarrow\ WL,WN>d .             \tag{5}
\]
In particular the middle's unit partner, if within one of both extremes, would give three common points of two distinct circles, impossible.

Thus $z_M=2-\deg_{d,B}(M)\ge0$ for $M\in E$, since each $B$ site has a unit partner within one of all other $B$ sites. Write $z=\sum_{M\in E}z_M$. The slot-counted pairs and those inside $E$ together number
\[
                   2h+e+\tfrac12\big(\textstyle\sum t-z\big)
\]
as in Base (6), by counting a slot and a $B$-degree at $E$ as half each.

At every $Y\in I$ mark the intermediate $d$-targets between its two extremes, if any. A marked site has no second such pin at distance $d$ by (5), since a pin in $I$ sees everything within $d$. No $C$ site can be marked, by its cut partner and (5). Write $m_A,m_E$ for the numbers marked there, and $r_0$ for the number of reciprocal $I$ edges (each end marks the other). The $d$-pairs touching $I$ number at most $2i+m_A+m_E+r_0$ by Base (7), counting extreme targets and subtracting duplicated internal pairs.

Here are the occupied-jump payments independent of the mark distribution. Use the internal bound of Base §4,
\[
                        s+l-1+a_*-\eta_*-\beta_* ,              \tag{6}
\]
where $a_*$ is local missing contacts, $\eta_*$ those strictly below $d$, and $\beta_*$ twice the number of simultaneous steps carrying a reciprocal edge. To recall why the argument transfers: reciprocal edges cross every disjoint pair of length at least $d$ by the enclosing half-lens. Their ends straddle the same jump and match an end placement or a simultaneous step, at most one edge per placement by the crossing proof there. That proof uses only strict exposure, uniqueness of mates, and unit crossings of exposed inactive targets with disjoint diameters and the reciprocal edge. In a retained jump no reciprocal edge is possible since the unit leg does not cross it. At a simultaneous step with such an edge both off-diagonals are below $d$, and at an end with one both end contacts are below $d$.

The immediate-neighbor tests inside (3) are unchanged since occupied jumps are empty. For $g$ components, $s_0$ of size two, the cut-list pairs at $d$ number at most $s+l-3g+s_0+2(g-1)-\beta_*$ by counting turns and off-diagonals. Add $a_*-\eta_*$ and at most one further active-cut pair at each end whose component is not size two. This gives (6); an active $d$-leg needs two singleton lists by the same tests, where a spare remains, and both such legs would require opposite junctions. Write $\eta,\beta$ for the totals of the local losses.

In a vacant jump let $b$ be the number of legs at $d$, $f$ the number at one, $j_*$ its selected $E$ junction count, and set
\[
                          \lambda=2-f-b .
\]
Combining the preceding accounts gives
\[
 \mu(d)\le c-(h-v)+a+2h+e+2i+\sum_{\rm vac} b+
       m_A+m_E+r_0-\eta-\beta+\tfrac12\big(\textstyle\sum t-z\big).    \tag{7}
\]
Debit each active mark one half per incident jump, each ordinary (single) $E$ mark to its indicated jump below, each marked junction to its own jump, and each reciprocal edge to its placement. With local totals $w$ of marks and $\rho$ of reciprocal edges, our goal in **doubled units** is
\[
 \begin{array}{ll}
 \sum t+2w+2\rho-2\eta_*-2\beta_* \le0 &\quad\text{occupied},\\
 \sum t+2w+2\rho-z_*\le2(\lambda-j_*) &\quad\text{vacant}.
 \end{array}                                                     \tag{8}
\]
Here $z_*$ is assigned degree deficit, never using a site's budget more than once in aggregate. We may group two adjacent retained ends at the same mate pair. We next justify all such assignments.

## 3. Marks in the presence of active units

A marked site of $E$ supported by $P$ requires $U$ as an extreme: otherwise $P$ sees both extremes within one, contradicting (5) by three common points. In particular a marked junction needs both corresponding mates. For any marking pin in $I$ its $d$-disk contains $R_P$ strictly by strict convexity on $PU$, and cuts the unit circle at $P$ in a short arc. Hence on each half of $C_P$ only the farthest selected position on that half could be marked or be a tight extreme, simultaneously for all such pins. No position on a retained half can be tight: both the junction by (2) and the radial step are strict. A marked ordinary site therefore belongs to an empty jump. It is visible, and its active unit crosses disjoint diameters; it inserts in the corresponding gap next to $U$ on the side of its tilt, before any cut there by crossing the first cut. It blocks the slot from $U$ on that side by Base §2. For clarity, an inactive candidate for that slot is excluded by the same exterior-side tests and acute scan (the marked single has just its one support); for an active candidate the inner-side tests are automatic by polygon order and its distance to the marked single is $\le d$, so the same scan applies.

A marked active $U$ has **no** unit partner in $F$, by (5) and three common points. Its mate $P$ sees both extremes at one by (5) and the matching. The extremes occur one on either side of $PU$. Indeed the short circular cap at the marking pin cut off by the two extremes and containing $U$ has diameter equal to the distance of the extremes, attained only by that pair (take the convex hull of the short arc). It cannot contain $P$ since $PU=D$. As $P$ is in the same enclosing disk, $PU$ crosses the extremes' chord, strictly since the extremes are exposed. Thus at an empty right jump the local extreme must be on the negative half of $C_P$, while at a retained right jump it must be **$V$, with $PV=1$**. In particular two active marks at one vertex $P,U$ are impossible: both arcs would have no selected position, requiring consecutive full jumps and a pin in $I$ tight to three actives, contrary to [1926](../diameter-matching-circumradius-barrier-1926/theorem.md). A mark at $U$ excludes any ordinary mark supported by $P$ since $U$ would have to be an extreme of the same pin, and an ordinary mark supported by $U$ is impossible.

### A full jump cannot lead into a boundary extreme

Suppose $U$ is marked, the left jump is full, and the right extreme is $L\in C_P$ on its negative half. The left extreme is $T'$. In this calculation let $H$ denote height and use the isosceles trapezoid
\[
 T=(-x/2,0),\quad P=(x/2,0),\quad
 T'=(y/2,H),\quad U=(-y/2,H),
 \qquad H^2=1-(x-y)^2/4,\quad xy=p .
\]
This follows by subtracting squared distances to $T,P$; $0<x,y\le d$. Since $L$ is not the left junction, $TL\le d$, and $T'L\le d$ since $T'$ is not an adjacent support to $P$. Put
\[
 s=(1-TL^2)/x\ge\delta/x\ge y,\qquad
 L=(-s/2,a),\qquad a^2=1-(x+s)^2/4 .
\]
The marking pin $Y=(0,z)$ has $z=H-B_1$, $B_1=\sqrt{d^2-y^2/4}$: the upper solution $H+B_1>1$ is outside the disks at $T,P$.

Here $U$ lies between $T'$ and $L$ on the **short** arc of the $d$-circle at $Y$, by the width $\le\pi/2$ in (5). In fact $T'L\le d$ gives width $\le\pi/3$. The rays to $T'$ and $L$ have opposite horizontal signs and the ray to $T'$ points upward. The arc is the one through the upward direction: the ray to $T'$ has angle at most $\pi/6$ to vertical since $y\le d$, so even after a turn of $\pi/3$ the downward direction is impossible. It follows that
\[
              C_1=a-z=\sqrt{d^2-s^2/4}\ge d/2,\qquad B_1\ge C_1 .
\]
Subtract squares:
\[
 \begin{split}
 z(2B_1+z)&=\delta+xy/2-x^2/4,\\
 z(2C_1+z)&=\delta-xs/2-x^2/4 .
 \end{split}
\]
The difference gives $2z(B_1-C_1)=x(s+y)/2>0$, excluding $s=y$ and giving $z>0$. But the first minus **twice** the second has right side $xs-\delta+xy/2+x^2/4>0$. This forces $2B_1>4C_1+z$, impossible.

Consequently if $U$ is marked next to an empty right jump, then $UT\ne1$: otherwise the left is retained, hence full by the required left extreme. Since $UQ\ne1$ as well, **$U$ has no unit partner at all** and its slot into that empty jump is unused. This applies also when the local extreme is itself the first cut site.

### Occupied payments

This proves the unused-slot assertion needed at active marks in empty jumps. For an occupied jump the first line of (8) now follows exactly as in Base §4. Each ordinary mark blocks its own slot and forces its corresponding end contact into $\eta_*$: for example at a mark between $P$ and $X_1$, $PY_1<d$ by the positive-combination argument there using the marking pin and $X_1Y_1=1$. Such losses are distinct by the farthest-position rule. A reciprocal edge at that end forces both contacts into $\eta_*$. Even if they overlap the ordinary losses, there are at most two ordinary marks, so the unused slots pay half of each ordinary mark and all active halves, and the two losses pay the remainder plus that reciprocal edge. The simultaneous placements are covered by $\beta_*$.

## 4. Empty vacancies and the record of their charges

At a vacant jump call $P\to Q$ **good** when $UQ=1$, otherwise **bad**; $U\to V$ is good when $PV=1$. At the other end use the same definitions in reverse. A bad slot can be used only by $E$. If $M\in C_P$ is assigned to $P\to Q$, so $MQ=d$, then
\[
 \begin{cases}
 M\text{ has negative tilt, strictly between }R_P,J(P,Q),
                                       & UQ\le d,\\
 M\text{ has positive tilt},          & UQ=1 .
 \end{cases}                                                    \tag{9}
\]
Indeed $R_PQ<d$ in the first case by strict convexity, while in the second
\[
           1-R_PQ^2=\frac{p-(D-1)PQ^2}{D}<p\le\delta .
\]
For $U\to V$ the signs are reversed.

The second line of (8) for empty vacancies is Base §§5–6, **with the following explicit record of which deficits may be used**. The proof there is local: (9) gives the same assignments, all bad, at most one per end by sign. An active half requires a tight position in $E$ on that side, as the extreme is visible and a cut site in that gap would imply occupancy. A marked ordinary position also lies in $E$. The blocking of slots by a selected junction uses only inactive candidates in this jump. Neither a reciprocal placement nor the geometric exclusion in Base §6 uses the neighboring legs. For the latter the marked-junction pin still has exactly the indicated two extreme mates. Thus, with $m\le2$ the number of used slots, the required inequality is
\[
                  b+j_*+w+\rho\le4-m+z_*/2 .
\]

* If $j_*=0$, the only deficits needed are when $b=1,m=2$, **one** per ordinary full mark at the assigned single $M$, say for $P\to Q$. There is then a pin in $I$ at $d$ from $U,M$ by Base (11). In that case **no** $B$ neighbor $Z$ of $M$ at $d$ is supported by $V$. To recall the proof, the arc-product comparison below makes $Z$ the first selected position toward $P$ on $C_V$, with tilt from $VQ$ toward $P$, since $R_V M<d$. This disables $Q\to P$ by sign. A used $V\to U$ would have to use $Z$ itself by (9) and the missing junction. But then $U,M$ have two common $d$-neighbors, $Z$ and the pin, at mutual distance $\sqrt{4d^2-UM^2}>1$, impossible. This argument needs only the asserted neighbor $Z$, not a second $B$ neighbor.
* If $j_*=1$, name the selected junction $J(P,Q)$. The only assigned singles that can be charged are at $P\to Q,Q\to P$, **one** apiece plus at most one additional unit at $P\to Q$ if $U$ is marked (symmetrically for the other end). By Base (12) every $B$ neighbor at $d$ of such an $M$ at $P\to Q$ is supported by $U$, at most one, none if $U$ is marked. There may also be a charge up to the junction's own deficit when it is marked. These suffice for all cases there, including both legs at $d$.

We will ensure below that an adjacent retained end never duplicates any of these credits.

## 5. Retained ends: ordinary flank and active payments

Fix a retained jump on the right at $P,U$. There is at least one good slot at this end, $b=0$ or $1$, and $\lambda$ is the number of legs strictly below $d$, either zero or one. No reciprocal, ordinary mark or junction mark belongs to this jump. Only active halves need payment.

For the estimates below recall the following strict arc-product inequality from Base §5. Relative to the baseline $PV=g$ put $P=(0,0), V=(g,0)$ and both mates above. Points $M\in C_P,\ Z\in C_V$ have form
\[
   M=(\cos\alpha,\sin\alpha),\qquad
   Z=(g-\cos\gamma,\sin\gamma),\qquad
           0<\alpha,\gamma<\omega=\arccos(g/2).
\]
Indeed the rays lie on the inner side and neither point can be supported by the opposite baseline endpoint, since $P,V$ are nonconsecutive. The squared distance
\[
 g^2+2+2\cos(\alpha+\gamma)-2g(\cos\alpha+\cos\gamma)
\]
strictly decreases in either angle. This holds also when $g=1$: by sine concavity, $\sin(\alpha+\gamma)-g\sin\gamma$ is positive in the interior since its endpoint values at $\alpha=0,\omega$ are nonnegative and strictly positive, respectively (the latter is $\sin(\omega-\gamma)$).

**Ordinary flank.** Suppose $P\to Q$ is used by a single $M\in E$. If $UQ=1$ or $UQ=d$, then $z_M\ge1$. To prove it, if $M$ has two $B$ neighbors at $d$, include $Q$ as third target. A middle $Q$ forces both neighbors supported by $V$ via (5) with $V$. A middle $B$ target needs support $V$, since any unit partner within one of $Q$ gives the three-point contradiction.

In fact at most one $B$ neighbor $Z$ at $d$ is supported by $V$, by strict arc-product monotonicity. Such a $Z$ must be tilted at $V$ from $VQ$ toward $P$, since $R_VM<d$ by $MQ=d,MV\le d$ and strict convexity. We record the two possibilities even for just one such neighbor.

1. If $UQ=1$, then $R_VU>d$ by the radial formula in (9). Tilting toward $P$ strictly increases the distance to $U$, forcing $ZU=1$, so $Z=J(U,V)$. A middle $Q$ is impossible by uniqueness, and a middle $Z$ now gives the three-point contradiction with $U$, unit to both $Z,Q$ and within one of the other $B$ site.
2. If $UQ=d$, (9) puts $M$ toward $V$ from the radial direction. The possibility $Z=J(U,V)$ is excluded by sign with $M$, so $ZU\le d$. All six distances among $M,Z,U,Q$ are $\le d$, with $MZ=UQ=d$. The two diameters must cross, impossible. Indeed $M$ is on the same side of $UQ$ as $P,V$: from $R_P$ along the arc toward $V$ one cannot cross the line $UQ$. Only the extension past $U$ is on that side of $PU$ away from $Q$, and this extension lies outside the unit disk at $P$ since $PU=D>PQ$. Interchanging $P,V$ and $U,Q$ proves the same for $Z$.

This proves the ordinary payment. Assign **one** of $z_M$ to this slot when $UQ\ge d$. If instead $UQ<d$, let $\lambda=1$ pay it. Apply the reflected rule at $U$. A slot assigned a **junction** of $E$ will be treated in §6, without this debit.

**Active use.** If $P\to Q$ is used via $T'Q=d$ with $PT'=UQ=1$, then the only possible selected positions on $C_P,C_U$ are respectively $J(P,Q),J(T',U)$. Indeed all $C_P$ rays are farther angularly from $PQ$ than $PT'$ and hence all positions farther than $d$ from $Q$. Likewise on $C_U$ compare to $UQ$ for distance to $T'$. Symmetrically a use of $U\to V$ via $TV=d$ permits only $J(T,P),J(U,V)$ on $C_P,C_U$.

If $U$ is marked, its slot $U\to V$ is unused unless it counts this last active pair, since $C_U$ has no selected position. In the latter case $UT=PV=1$; the mark requires $PT'=1$ on the left, so the left is full. The right cannot also be full by 1926, since the extremes are $T',V$ and $U$ is tight. Thus $P\to Q$ is bad, and the only possible selected position $J(T,P)$ has the wrong tilt by (9). Hence $P\to Q$ is unused instead. In either case an unused slot pays the active half in doubled units.

## 6. Retained junctions and paired ends

When a retained jump has a selected junction, orient the names so it is $J=J(P,Q)$. Every neighbor of $J$ in $B$ at $d$ is supported by $U$ or $V$, by (2). It cannot be supported by both since the opposite junction is absent. There is at most one per support by arc-product monotonicity (baseline $QU$ or $PV$). At the $P,U$ end let $\iota$ count the one supported by $U$, if any, and define it at $Q,V$ using $V$. Put $\iota=0$ at both ends if no junction is selected. Therefore a selected $J$ supplies
\[
                           z_J=2-\sum_{\rm ends}\iota .
\]
Use this entire deficit on its own jump. To obtain (8) it suffices at each retained end to prove
\[
          t_P+t_U + m - z_{\rm ord} \le \lambda-\iota ,         \tag{10}
\]
where $t_P,t_U$ are the two slot weights toward this jump, $m\in\{0,1\}$ counts active marks of $P,U$, and $z_{\rm ord}$ counts the ordinary single debits of §5 at this end. Indeed $m$ is exactly the doubled active-half cost. We allow summing (10) across the two retained ends incident to the same mate pair. Without a slot assigned to an $E$ junction, §5 proves (10) for $\iota=0$.

### A junction used on a neighboring flank

Relabel and reverse if necessary, so that the selected $J=J(P,Q)\in E$ supplies $P\to T$ in the **left** jump: $JT=d$. Here the right jump, the home of $J$, may be empty or retained. By (9) and the negative tilt of $J$, **$UT=1$**, so the left is retained. The only possible positions on $C_P$ are $J$ and $J_L=J(T,P)$ since any other position would have distance strictly above $d$ from $T$.

There is no selected position on $C_U$. Indeed let $b_1=UQ$, $w_1=UJ<1$. We have
\[
     \cos\angle QUJ=\frac{b_1^2+w_1^2-1}{2b_1w_1}
                          < b_1/2 < \cos\angle QUT ,
\]
the latter by $UT=1,TQ\le d$. The rays $UJ,UT$ are on the same negative side of $UP$, opposite $UQ$, and all three are acute to $UP$. Thus $UJ$ lies farther in the negative direction than $UT$, and every $C_U$ position would have distance greater than $JT=d$ from $J$, impossible since $J\in E$. In particular at this mate pair $\iota=0$ for **either** incident retained jump, and $P$ cannot be marked.

If the right is empty, the two left weights are simply
\[
           (t_{P\to T},t_{U\to T'})=(+1,-1).
\]
The second slot has no inactive candidate and its only possible active candidate $Q$ would need $UQ=1$. This cancellation uses **no** deficit of $J$. Independently $U$ cannot be marked since $UT=1$ and the right is empty, by §3. This proves (10) on the left without disturbing the empty-jump account, even if $J$ is itself marked.

If the right is retained, combine both ends at this vertex. The slot $U\to V$ is unused: no position on $C_U$, and the active option $TV=d$ is excluded by the presence of $J$ and §5. The only possible active use among $U\to T',P\to Q$ is the paired $T'Q=d$ using **both** slots; otherwise $U\to T'$ is unused. A nonactive use of $P\to Q$ must be via $J_L$, a site of $E$ if selected, since the left is retained. The complete weight ledger is
\[
 \begin{array}{c|rrrr|r}
  &P\to T&U\to T'&P\to Q&U\to V&\text{sum}\\\hline
  T'Q\text{ paired}&1&0&0&-1&0\\
  J_L\text{ assigned}&1&-1&1&-1&0\\
  \text{neither}&1&-1&-1&-1&-2
 \end{array}
\]
In either of the first two rows $UQ=1$ by the active rule or (9). A marked $U$ would then require $PT'=PV=1$, making both jumps full and the marking pin tight to the three actives $T',U,V$, impossible by 1926. In the last row both active halves, if present, are paid by the sum. This proves the grouped (10). Group only once per mate pair, including when two junctions supply slots there. No junction's own deficit was spent on a neighboring flank.

### When one extra unused slot is needed

Suppose $\iota=1$ at $P,U$, with $J$ as above and $Z\in B$ supported by $U$ at distance $d$ from $J$. Both arcs are populated, so neither active is marked and the preceding paired-end exception cannot apply. By sign, $Z$ has negative tilt from $UP$. It suffices to exhibit **one unused slot** here, since the positive weights are paid by §5.

* If $UQ=1,PV<1$, then $U\to V$ is bad and its required positive tilt by (9) contradicts sign with $J$.
* If $UQ<1,PV=1$, then $P\to Q$ is bad. Its use would require $M\in E$ strictly between $R_P$ and $J$. But $ZM\le d$ and $ZV\le d$ (no opposite junction), and $J$ is strictly between $M$ and $V$ on their minor unit arc at $P$. This forces $ZJ<d$.
* Suppose now $UQ=PV=1$. An $E$ site at $P\to Q$ is impossible by (9) and sign with $Z$. If that slot uses $T'Q=d$, then $Z=J(T',U)$ by §5. An active use of $U\to V$ is excluded by $J$, and any other use needs $ZV=d$. But $PT'=PV=1$, and
  \[
     \angle T'PZ=\arccos(PZ/2)>\pi/3>\angle T'PV
  \]
  by $PZ\le d$ and $T'V\le d$. The directions to $Z,V$ are negative, to $T'$ positive, all acute to $PU$. Since $PJ$ is strictly between $PV$ and $PU$, the inequality places $PZ$ beyond $PV$, giving $ZJ>ZV$.

It remains in the full case to consider $P\to Q$ used via a cut site $L$, thus $PL=1,LQ=d$, with positive tilt. Sign forces $LZ=1$: they are distinct by the different tilts and no distance in $F$ exceeds one. Any use of $U\to V$ must likewise be via a cut position $W$ on $C_U$ of negative tilt (an $E$ assignment contradicts sign with $L$, and the active case is excluded by $J$). Thus $LW=1$. The two unit circles at $U,L$ intersect in at most one site of $S$, since the two intersections are at distance $\sqrt{4-UL^2}\ge\sqrt3>D$. Hence $W=Z$. In particular **the coincident cut endpoint must be checked**, not deleted as a possible duplication.

## 7. The full-jump collision is impossible

The remaining configuration is
\[
      PL=UZ=LZ=1,\qquad LQ=ZV=ZJ=d,\qquad J=J(P,Q)\in E .
\]
With $H$ again denoting height, put
\[
  P=(-x/2,0),\quad Q=(x/2,0),\quad U=(y/2,H),\quad V=(-y/2,H),
  \qquad H^2=1-(x-y)^2/4,\quad xy=p
\]
by fullness. Thus $J=(0,\sqrt{1-x^2/4})$ and
\[
                  Z_x=-\delta/(2y)\le -x/2,\qquad L_x=\delta/(2x).
\]
Let $w=PZ$. We have $0<w<1$ since $U$ is its unit support and $P,U$ are nonadjacent. At $P$ measure angles from the upward vertical, positive toward the right. The rays to $J,V$ have angles
\[
              c_1=\arcsin(x/2),\qquad b_1=\arcsin((x-y)/2).
\]
The direction $PZ$ bisects them internally because $ZJ=ZV=d$ and the scalar product of $Z-P$ with either unit ray is $(w^2+\delta)/2>0$. Put
\[
        -\gamma=(c_1+b_1)/2,\qquad \theta=(c_1-b_1)/2 .
\]
By the horizontal bound on $Z$, $\gamma\ge0$, so $y\ge2x$ and
\[
       0\le\gamma\le\theta\le\pi/12,\qquad
                 \gamma\le (y-2x)/(2\sqrt3).
\]
Indeed $2\theta\le\arcsin(y/2)$ by superadditivity on $[0,1/2]$ (increasing derivative), and the derivative is bounded by $2/\sqrt3$ there.

Now $\delta=w(2\cos\theta-w)<1/2$. Since $\cos\theta>.96$, concavity on $[.32,1]$ gives $w<.32$ (both endpoint values of $w(1.92-w)$ exceed $1/2$). Thus $a_1=2\cos\theta-w>1.6$. Use $w\sin\gamma=(\delta-p)/(2y)$, writing $r=x/y\in(0,1/2]$ and $k=\delta/p$:
\[
         k=\frac{a_1}{a_1-2y\sin\gamma}
           \le\frac{1.6}{1+1.2r}.
\]
Here $2y\sin\gamma\le y^2(1-2r)/\sqrt3\le .6(1-2r)$, with positive denominator throughout. Hence $r+k\le1.6$ by convexity and the endpoint values at $0,1/2$.

The ray $PL$ points above the horizontal since its support arc is bounded by the rays to the two neighbors of $U$, both above $PQ$. Its angle $\beta_1$ from the upward vertical satisfies
\[
           0<\sin\beta_1=(x+\delta/x)/2=y(r+k)/2<.8 .
\]
So $\cos\beta_1>.6$ and, using $\sin\gamma<.26$,
\[
            \cos\angle ZPL=\cos(\gamma+\beta_1)
                      > .96\cdot.6-.26\cdot.8=.368>w/2 .
\]
This gives $LZ<1$, the required contradiction. In particular (10) is established with no unverified split at $\delta=p$.

## 8. Disjointness, sum and sharpness

The only remaining issue is reuse of $z_M$. A junction is charged only in its own jump, by §6 and the empty-vacancy record of §4. A single has just one support, say $P$, hence can be charged by only the two slots from $P$. If both charge it, then $MT=MQ=d$, and by the opposite sign requirements (9) one is good and one bad. Orient so $UT=1$, $UQ\le d$. The right cannot charge **two** by itself: by §4 this would require $U$ marked at an empty jump, contrary to §3 since $UT=1$.

We show that in this double-use case $M$ has **no** $B$ neighbor $Z$ at $d$. Among the three targets $T,Q,Z$ at $M$, a middle $T$ is impossible by (5) with $T'$ since $T'Q\le d$, and likewise for $Q$ using $V$ since $VT\le d$. A middle $Z$ must be supported by $T'$ or $V$; any other unit partner is within one of $T,Q$, giving the three-point contradiction. Support by $T'$ forces $Z=J(T',U)$ by the good-side test of §5 reflected to the left. But $UZ=UT=1,UQ\le d$ violates (5). For support by $V$:

* if the right jump is retained and charges $M$, then $UQ=d$, excluded by the crossing argument of §5;
* if it is empty with no selected junction, the $b=1,m=2$ test of §4 excludes such a neighbor;
* if it is empty with a selected junction, a debit at $P\to Q$ requires that junction to be $J(P,Q)$ and any such neighbor supported by $U$, impossible since the opposite junction is absent.

Thus $z_M=2$ when the two distinct charges are made. This proves disjointness. The paired-end exception of §6 requires no transfer beyond its own mate pair and incurs no other debit.

Now (8) and (7) yield
\[
     \mu(d)\le c-(h-v)+a+2h+e+2i+2v-j-f_{\rm tot}.
\]
Adding (4) gives (1). $\square$

The $2n$ bound with $\ell=0$ is sharp for each $h\ge4$. Use just the regular $2h$-gon, scaled so that with $\theta=\pi/(2h)$ its diameter is $\sec\theta$. Then $d=\cos(2\theta)/\cos\theta$ and $\delta/p=\sin(3\theta)/\sin\theta>1$. Both $1$ and $d$ occur exactly $2h=n$ times, on steps $h-1$ and $h-2$. This example does not assert optimality in the unit-rich branch.

Run `python3 -IB verify.py` and compare with [replay.txt](replay.txt). The checks exercise the local ledger and exact margins, not an enumeration of geometric configurations. The proof is analytic. This matching result makes no claim of historical priority, external peer review, formal verification or a resolution of the unrestricted problem.
