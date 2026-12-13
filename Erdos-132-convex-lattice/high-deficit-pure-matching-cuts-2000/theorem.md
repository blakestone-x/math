# The high-deficit slot bound for a pure diameter matching with unit cuts

Let $S$ be $n$ distinct planar points with largest distinct distances $D>1$ and $1$. Write $\mu(t)$ for the number of unordered pairs at distance $t$. Assume:

* The entire diameter graph is a matching of $h\ge4$ edges and isolated vertices. Thus its active set $A$ consists of $2h$ endpoints.
* **No pair within $A$ has distance one.**
* Writing $d$ for the third-largest distinct distance (it exists under the first hypothesis), we have
  \[
                    \delta=1-d^2\ \ge\ p=D^2-1 .
  \]

**Theorem.** If $\mu(1)>n$, then
\[
                         \mu(d)\le n-1-\ell ,
\]
where $\ell\ge0$ is the sum, over occupied pairs of opposite gaps, of the number of components of the unit cuts there minus one. In particular both $D$ and $d$ are rare. Under the displayed hypotheses the unit-rich case necessarily has cuts.

No symmetry or hypothesis on the whole convex hull is made. This result does not cover a unit between active sites or assert the unrestricted conjecture. The [regular slot theorem, 1993](../regular-even-diameter-slot-closure-1993/theorem.md) did not require the deficit inequality but needed a regular polygon and separation of **all** subunit active distances from $d$. Here some active distances may equal $d$. The main extra difficulty is paying for them in gaps with no cut. We give the geometric transfers and the full accounting; $XY$ may denote length.

## 1. Geometry and the unit count

We use the setup of the [matching disk lemma, 1926](../diameter-matching-circumradius-barrier-1926/theorem.md). In cyclic order on the strict active polygon, mates are $h$ steps apart: disjoint diameters must cross by strict diagonal-sum comparison. The third distance exists, and
\[
               D<1.084,\qquad d\ge D/\sqrt2>1/\sqrt2,\qquad D^2<1+d^2 .
\]
Active distances strictly decrease to either side from a mate, so an active $d$-pair can only use a neighbor of the mate. Active sides and two-step chords are at most $d$. Every site in $F=S\setminus A$ lies in $K$, the intersection of the closed unit disks centered at $A$. Its boundary has one closed positive arc $C_P$ for each support $P\in A$, in cyclic order. The radial unit step $R_P$ from $P$ toward its mate $P'$ is interior to this arc. Precisely two arcs meet at each junction $J(P,Q)$ for consecutive $P,Q$.

Use the $h$ **jumps** between consecutive diameter pairs. Write one as
\[
                 P,\ Q,\ \ldots,\ P',\ Q',\ \ldots
\]
in active order, with mates indicated by primes. The **legs** are $P'Q,PQ'$, here both $\le d$. By the [exterior test, 1963, Theorem 2](../matching-junction-locality-1963/theorem.md), $J(P,Q)$ inserts strictly in the opposite gap $P'Q'$, and $J(P',Q')$ in $PQ$; their separation is **greater** than one since $\delta\ge p$. So at most one of them is a site. These geometric conclusions do not require any further restriction on pairs in $F$.

We use the following local directions. Measure signed tilt at $P$ from $PP'$ toward the half-plane containing $Q$ as positive, and at $P'$ from $P'P$ toward that **same** half-plane as positive. On $C_P$ the junction $J(P,Q)$ has negative tilt; on $C_{P'}$ the junction $J(P',Q')$ has positive tilt. In fact the arc directions at $P$ are strictly between the rays to the two active neighbors of $P'$: the ray to $Q'$ extended to unit length is already outside the disk at $Q$ (the start is in it, and $Q'$ is outside), and similarly on the other side. The arc contains the radial step, and all these directions are acute to $PP'$ by the diameter bound. The junction sign follows from its gap, and the same reasoning applies at the mate. Distance to $Q$ on $C_P$ strictly decreases with tilt by the cosine law and active order; use the reflected rule on $C_{P'}$. These are the local tilt comparisons of [1972, §2](../one-double-missing-diameter-jump-1972/theorem.md); no other jump is required to have any particular lengths. In particular
\[
   R_P Q<d,\qquad
   M\in C_P,\ MQ=d\ \Longrightarrow\
       M\text{ strictly between }R_P\text{ and }J(P,Q)
                                                        \tag{1}
\]
by strict convexity on $PP'$ and $J(P,Q)Q=1$.

A **cut** is a unit pair in $F$. Partition $F$ into its cut endpoints $C$, other sites with unit contacts $E$, and the remaining sites $I$. Use $c,e,i$ for their sizes, $B=C\cup E$ and $H=A\cup C$. All $I$ sites are within $d$ of all sites; $E$ sites are within $d$ of all of $F$ and have one or two active supports. Every $H$ site is strictly exposed by its diameter or cut disk.

A cut crosses every disjoint unit or diameter pair. More generally if a pair of length $L$ encloses all sites in the two disks of radius $L$ at its ends, all pairs of other sites on one closed side have length **less** than $L$. Put the ends at $(\pm L/2,0)$: every other first coordinate is strictly between theirs. For the higher of two points $(u,v)$ on the upper side, the squared distance is strictly less than $(|u|+L/2)^2+v^2\le L^2$. Reflect on the other side; any required crossing is interior to the enclosing edge too.

Each cut therefore connects the two opposite gaps of one jump on the polygon $H$. Write
\[
            P,\ X_1,\ldots,X_s,\ Q,\ \ldots,\
            P',\ Y_1,\ldots,Y_l,\ Q',\ \ldots .               \tag{2}
\]
These $X,Y$ lists consist of cut sites. In an occupied jump both lists are nonempty; in a vacant jump both are empty. Write $v$ for the number vacant. By crossing, the cut cells $(u,w)$ with $X_uY_w=1$ increase coordinatewise, using all indices. From $(1,1)$ to $(s,l)$ steps are $(1,0),(0,1)$ or $(1,1)$. The last kind separates components, so $g$ components in this jump give $s+l-g$ cuts. Put $\ell=\sum_{\rm occupied}(g-1)$.

For any strictly exposed inactive site, a unit edge to an active vertex crosses every disjoint diameter: otherwise the diagonals have sum strictly greater than $1+D$, though the diagonal through the inactive site is at most one. This restricts active supports to the two opposite bounding vertices. By crossing with other cuts the only possible active unit contacts in (2) are
\[
                    PY_1,\quad P'X_1,\quad QY_l,\quad Q'X_s .
                                                               \tag{3}
\]
Let $a$ be the number missing from (3) summed over occupied jumps. A selected junction in an occupied jump must be a cut site: otherwise its two active unit edges cannot both cross a cut there. Here junctions are strictly exposed, as also follows from the witness below. Thus the $j$ selected junctions of $E$ are in vacant jumps, at most one per jump. We obtain
\[
 \begin{split}
 n&=2h+c+e+i,\\
 \mu(1)&=c+e+3(h-v)-\ell-a+j,\\
 \mu(1)>n&\ \Longrightarrow\ i+\ell+a+3v-j\le h-1 .            \tag{4}
 \end{split}
\]
In particular there is an occupied jump if the last line holds.

## 2. A geometric replacement for the regular outer cap

A site is **visible** if on the boundary of a disk of radius at most one enclosing all sites. All of $H$ is visible: use a cut partner for $C$, and the radial witness from the mate in the [pinned scan, 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) for $A$ (mates have degree one and $D<1.084$). A $d$-target of a pin in $I$ is visible too.

A selected $J=J(P,Q)$ is visible. Put $L=(P+Q)/2$ and $b_0=JL=\sqrt{1-PQ^2/4}$. The midpoint $W$ of the short unit arc at $J$ through $P,Q$ has $WL=1-b_0$. Every site except $P',Q'$ is within one of both $P,Q$, hence of the entire arc: a closed unit disk through or over its ends cuts the circle in a short arc or contains it. For the two exceptions,
\[
            LP'^2\le (D^2+d^2)/2-PQ^2/4\le b_0^2
\]
and likewise at $Q'$. Thus $W$ also covers them.

For the polygon $H$ every side has length $\le d$: the active case is known; a side within $C$ in one gap cannot be a cut; an active-to-cut side cannot be one of the opposite contacts (3). At a pin in $E$ the targets in $H$ at distance at least $d$ occur in polygon order on the far chain. Here are the external-pin details. For a side $L_1L_2$ use as witnesses the active mates or any cut partners of the respective ends. The witnesses lie strictly on the polygon's inner side, the two witnessed distances are $\ge1$, both cross distances and the distance of the witnesses are $\le1$, and the pin is within one of both witnesses. These follow from the matching and the absence of a diameter side; cut partners are inactive. By [1963, comparison (1)](../matching-junction-locality-1963/theorem.md), if the pin lies in the closed outer half-plane it is strictly closer than $L_1L_2$ to both ends. If the witnesses coincide, they are a common cut partner. With $L_1=(0,0), L_2=(b,0)$ and the witness $(b/2,t)$, $t>0$, a pin $(x,y)$ with $y\le0$ in its unit disk has $x^2+y^2\le bx$ and $(b-x)^2+y^2\le b(b-x)$, yielding the same strict conclusion for a pin distinct from both ends.

Thus near sides and tangent sides exclude both endpoints as targets. From an exterior pin the far intersections of the rays in the sector meeting the polygon trace the far chain in order; on a side use the inward semicircle after excluding the side endpoints. An interior pin gives cyclic order and a polygon vertex sees all the others in order.

At a pin in $H$ the targets in $H$ strictly above $d$ form one block: at an active pin the mate and immediate flanking unit contacts, at a cut pin the row or column of cut partners extended by its active contacts. At an $E$ pin the block is one or two active supports, consecutive in $H$ by vacancy. Every $d$-target in $H$ must be immediately outside this block. Indeed from a unit ray at a nonactive pin the tested direction is acute by $D^2<1+d^2$; use the nearest starting contact on that side. An intervening visible target at most $d$ would make every later target strictly shorter by the acute scan of 1899. At an active pin use the same scan at scale $D$ from the mate. No strictly exposed point can be the nearer of two distinct targets on the same ray.

Give $P\in A$ two directed **slots**, one toward each adjacent point $U$ of $H$. A slot $P\to U$ can count $UZ=d$ for $Z\in F$ supported by $P$. Its capacity is one: the unit rays from $P$ are between the two rays to its mate's active neighbors, whereas $PU$ lies outside this interval in polygon order. The rays are acute to $PP'$ so the cosine law gives strict monotonicity.

We assign slots as follows.

* Each $E$-to-$H$ pair at $d$ uses one slot by the immediate-neighbor rule, from the adjacent support on that flank. It is an active contact at $d$ only in a vacant jump.
* Call pairs across the two closed lists of (2), including their bounding active vertices, **internal** to that jump. An occupied jump's internal pairs will be counted separately. For a vacant jump the internal $d$-pairs are just those of its legs at $d$. No active leg is counted in two jumps, as $h\ge4$.
* Remaining $H$-to-$H$ pairs at $d$ use two slots each. Indeed an active pin can reach only into a neighboring closed gap of the mate since the next active vertices are $\le d$. A cut pin can look outside the opposite closed list only past a bounding active vertex in its unit block. Both ends must therefore be cut sites and the reverse test gives the second slot.

Let $U_0$ count unused slots, and $M_{EA},M_{EC},M_{EE}$ count the indicated pairs at $d$.

**Blocking.** If visible $X\in E$ supported by $P'$ inserts between $P$ and $U$ on the augmented polygon, $P\to U$ is unused. For any potential $Z$ with $PZ=1,\ UZ=d$, we have $XZ\le d$. It is enough that $P'$ is one support; we allow another support. The direction $PZ$ between the rays to the active neighbors of $P'$ places $Z$ strictly on the inner side of $PX$. It also lies strictly on the inner sides of $PU$ and $XU$: automatic for $Z\in H$; otherwise use the preceding exterior test. For $XU$ take witnesses $P'$ and the mate or cut partner of $U$. They are distinct, the cross distances and mutual distance are $\le1$, and $XU\le d$ since $X$ has no cut and no active support there. Thus $ZX$ lies strictly between $ZP$ and $ZU$: for example these three oriented side tests put $ZX$ in the positive cone on the other two rays. The angle $PZU$ is acute by $PU\le d$. The scan at unit scale past $X$ excludes $ZU=d$.

## 3. Marks and the two degree accounts

Every pin's $d$-neighbors lie in an angular interval of length at most $\pi/2$: pairwise this follows from $D\le\sqrt2 d$, then unwrap about any one ray. If $L,M,N$ occur in this order there at pin $Y$, the middle comparison reads
\[
        W\ne Y,\quad WM\ge\max(WL,WN)
                    \quad\Longrightarrow\quad WL,WN>d .          \tag{5}
\]
With $Y$ at zero, $W\cdot M\le\min(W\cdot L,W\cdot N)$ puts $-W$ between the two internal bisectors for $L,M$ and $M,N$; both extreme dot products with $W$ are strictly negative, even at total width $\pi/2$.

An $E$ pin has at most two $d$-neighbors in $B$: among three the middle's unit partner sees both extremes within one, so (5) forces three points on two distinct circles. Let
\[
                    z=\sum_{X\in E}(2-\deg_{d,B}(X))\ge0 .
\]
The total of the noninternal pairs counted by slots and of pairs within $E$ is at most
\[
 \frac{4h-U_0-M_{EC}-M_{EA}}2+M_{EC}+M_{EA}+M_{EE}
          =2h+e+\frac{M_{EA}-U_0-z}{2}.                       \tag{6}
\]
Here we used $M_{EC}+2M_{EE}=2e-z$.

For each pin $Y\in I$ mark all intermediate $d$-neighbors between the two extremes, if present. There is no second $I$ pin at $d$ from a marked site, by (5) and the enclosing $d$-disk at such a pin. No $C$ site can be marked: its cut partner sees both extremes within one, giving the same three-point contradiction. Write $m_A,m_E$ for the numbers of marks in $A,E$. An $I$-to-$I$ edge is **reciprocal** if both ends mark one another, and $r_0$ counts such edges. Summing degrees at $I$ and subtracting one per edge within $I$ bounds all $d$-pairs touching $I$ by
\[
                          2i+m_A+m_E+r_0 .                       \tag{7}
\]
Indeed nonreciprocal internal edges of $I$ cost at most one mark each.

Distribute the remaining marks locally.

* A marked $P'$ has **no** unit partner in $F$: that partner would see both extremes within one in (5). Its mate $P$ sees both extremes at one, by (5) and unique mating. Both extremes are on $C_P$ since there are no active unit pairs.
* A marked $X\in E$ supported by $P$ needs $P'$ as one extreme: in its absence the extreme distances to $P$ are at most one, again giving three common points of distinct circles. In particular a marked junction $J(P,Q)$ needs extremes $P',Q'$.

For $Y\in I$, $R_P$ is strictly inside its $d$-disk by convexity on $PP'$. That disk cuts the unit circle at $P$ in a short closed arc. On either half of $C_P$ measured from the radial step only the farthest selected position on that half can be tight, simultaneously for all such pins. Thus the two extremes at a marked $P'$ are on opposite halves, one per incident jump. Each lies on the corresponding side of $P'$ in hull order by its unit crossing with diameters and the tilt sign. Debit a half mark to each slot from $P'$, both unused. A marked ordinary $E$ site (a nonjunction) on $C_P$ also lies in the indicated gap next to $P'$, and inserts before the first $H$ neighbor there: in an occupied jump its unit edge to $P$ must cross the first cut. It blocks that slot by §2 and costs one mark there. It cannot coexist with a mark of $P'$ by uniqueness at (5), since $P'$ must be its extreme. A marked junction costs one in total, not one per support.

## 4. Reciprocal placements and occupied jumps

Both ends of a reciprocal edge are strictly exposed. The half-lens argument of §1 at radius $d$ shows it crosses every disjoint pair of length at least $d$. Its ends therefore occupy opposite gaps of a jump. In (2) they may be just before the first cut on both sides, just after the last cut on both sides, or at a simultaneous step $(u,w)\to(u+1,w+1)$, in the open intervals between those successive points on both lists. Indeed each cut cell has both indices before, or both after, the two ends. In a vacant jump the only such **placement** is the two whole open gaps.

At most one reciprocal edge $WW'$ uses each placement. Here is the crossing argument from [1993, §4](../regular-even-diameter-slot-closure-1993/theorem.md) in hull order. Every $d$-edge from $W$ crosses each disjoint diameter and cut: its ends are strictly exposed, so if not, the crossing diagonals have greater total length, impossible since the diagonal from $W$ is $\le d$ and the other is $\le1$ (diameter mates unique). Thus the targets are in the opposite closed placement interval by the two bounding diameters and any bounding cuts. Its two extreme targets bracket $W'$ in hull order. Neither is in $I$ because $W$ is marked. So its later extreme $N$ is the later $H$ endpoint of the interval, or an $E$ site inside it supported by the terminal active vertex on the $W$ side, by the unit crossings with diameters and $WW'$. For another reciprocal edge, disjoint by (5), with first end later than $W$, the other end is later than $W'$ by crossing but earlier than $N$ (use that unit edge if needed; $N$ is not in $I$). This prevents crossing $WN$. Reverse if earlier than $W$.

For an occupied jump let $a_*$ be the number of missing contacts (3), $\eta_*$ the number in (3) strictly below $d$, and $\beta_*$ twice the number of simultaneous steps carrying a reciprocal edge. We claim the internal $d$-pair bound
\[
                        s+l-1+a_*-\eta_*-\beta_* .              \tag{8}
\]
A reciprocal edge before the first cut forces $PY_1,P'X_1<d$ since neither pair crosses it; likewise at the last cut. At a simultaneous step with such an edge both off-diagonal pairs $X_uY_{w+1},X_{u+1}Y_w$ are below $d$.

Within the cut lists a nonunit cell at $d$ must immediately adjoin both the row and column intervals by §2. Such a cell is the unoccupied corner of a turn in a staircase component, or one of the two possible off-diagonals at a simultaneous step: for instance a cell just before its row interval must be just after its column interval, so that cells $(u,w+1),(u-1,w)$ are occupied. A component with $m$ vertices has $m-2$ steps and at most $\max(0,m-3)$ turns. If $s_0$ components have size two, the bound for these pairs is
\[
                    s+l-3g+s_0+2(g-1)-\beta_* .
\]
Add exactly $a_*-\eta_*$ from (3). At the start the only additional active-to-cut possibilities are $PY_2,P'X_2$ if present. The first requires both $PY_1=1$ and $X_1Y_2=1$ by the forward and reverse block tests. The second requires the first step in the other coordinate. Thus there is at most one extra at this end, none if the first component is of size two. The same applies at the last end. If $s_L,s_R$ indicate size two at the first and last components, $s_0-s_L-s_R\le g-1$, yielding (8) before active legs.

An active leg at $d$, say $PQ'$, requires **both** lists to have length one and $PY_1=Q'X_1=1$ by the immediate-neighbor tests at $P,Q'$. Both legs at $d$ would require all four contacts and therefore both opposite junctions as sites, impossible by §1. In the singleton-list case $g=s_0=s_L=s_R=1$ leaves one spare in the preceding inequality, paying the one possible leg. This proves (8).

Each ordinary $E$ mark at an occupied end forces a specific loss in $\eta_*$ as in [1993, §5](../regular-even-diameter-slot-closure-1993/theorem.md). For instance let the mark $X$ occur between $P$ and $X_1$; then $PY_1<d$. Otherwise take $Y_1$ as origin; the quadrilateral $P,X,X_1,Y_1$ is strictly convex, so $X=\lambda P+\tau X_1$ with $\lambda,\tau>0,\ \lambda+\tau>1$ by diagonal crossing. The marking pin $Z\in I$ satisfies $2Z\cdot P,2Z\cdot X_1\ge |Z|^2$ since $PY_1\ge d,\ X_1Y_1=1$ and $Z$ is within $d$ of both sites. Thus $2Z\cdot X>|Z|^2$ and $ZX<Y_1X\le d$, impossible. These charges for the four contacts are distinct by §3.

Sum (6), (7), (8), adding the active legs in vacant jumps separately. Write $\eta,\beta$ for the totals in (8). For the occupied jumps the mark, reciprocal and slot contribution to
\[
            m_A+m_E+r_0-\eta-\beta+
                         (M_{EA}-U_0-z)/2                      \tag{9}
\]
is nonpositive even without using any $z$. Indeed the simultaneous placements are covered by $\beta$. At either end there are two slots. Each unused one pays a half for an active or ordinary mark. If $m\le2$ ordinary marks occur there, the specific losses in $\eta$ are at least $m$, or two if a reciprocal edge occurs at that end. Even when the losses overlap, this covers the remaining $m/2$ plus the possible reciprocal unit. No $M_{EA}$ occurs in occupied jumps.

## 5. The spare from sign and the vacant-jump test

**Tilt rule.** On opposing arcs $C_P,C_{P'}$, sites at distance $\le d$ have strictly the same sign of tilt (same geometric side of the diameter). Indeed use
\[
     P=(0,0),\quad P'=(D,0),\quad
     X=(\cos\alpha,\sin\alpha),\quad
     Z=(D-\cos\beta,\sin\beta).
\]
For $\alpha\beta\le0$,
$1-\cos(\alpha+\beta)\le(1-\cos\alpha)+(1-\cos\beta)$, so
\[
             XZ^2\ge(2-D)^2=1-p+2(D-1)^2>d^2.
\]
This includes radial steps, even if not sites. We apply this sign comparison only to pairs known within $d$, not arbitrarily to two cut sites.

In a vacant jump put $b\in\{0,1,2\}$ for its active legs at $d$ and $j_*\in\{0,1\}$ for the selected-junction indicator. Each of its four slots, if used, counts exactly one pair of $M_{EA}$. In the two at $P,P'$ at most one can be used, since (1) and its mate rule require opposite tilts and the charged sites belong to $E$. The same holds at $Q,Q'$. Let $m$ count the slots used, $m\le2$. Let $w$ be the total local mark debit from §3, $\rho$ the reciprocal indicator and $z_*$ the degree deficit from distinct $E$ sites specified below. To give an upper bound of $2-j_*$ for (9) plus the jump's $b$ it suffices to show
\[
                       b+j_*+w+\rho\le 4-m+z_*/2 ,             \tag{10}
\]
since the slot contribution before $z_*$ is $(m-(4-m))/2=m-2$.

When $j_*=0$, each end (meaning the mate pair $P,P'$ or $Q,Q'$) supplies at most one mark unit: two opposing ordinary marks are excluded by the tilt rule, and an active half excludes marks on both sides at that end, since the marked active's arc is empty and its opposite mark would require it as an extreme. In all these uses a marked ordinary site is in $E$. At a marked active its two extremes are supported by the mate and occur on the two opposing half-arcs of that **one** support, hence in this vacant jump its local extreme is also in $E$ (a cut site there would make the jump occupied).

If $\rho=1$, then $b=j_*=0$: neither leg crosses the reciprocal edge, and a selected junction would have its two supports on opposite sides, impossible for the two unit crossings. Also $m=0$, since a site unit from $P$ lies across the reciprocal line from $P$, on the same side as $Q$, hence within strictly less than $d$ of $Q$. The other slots are identical. Thus (10) follows from $w\le2$. Assume $\rho=0$ hereafter.

### No selected junction

At an end $P,P'$ with both a mark debit and a slot used, adjust primes so the slot is $P\to Q$, from a site $M\in E$ with $MP=1,\ MQ=d$. The local position of the mark (or the boundary extreme paying an active half) **is $M$**. Indeed a position supported by $P'$ would have the other tilt sign by the gap and is impossible by the sign rule. The position on $C_P$ must be the farthest selected toward $J(P,Q)$ by §3. This is $M$ by (1) and strict monotonicity: a farther site would have distance above $d$ from $Q$ and would therefore be the absent junction. Hence some $Y\in I$ has
\[
                              YP'=YM=d .                       \tag{11}
\]
In particular $P'Q\ne d$. Otherwise $Y,Q$ are the two distinct intersections of the $d$-circles centered at $P',M$, separated by
$\sqrt{4d^2-P'M^2}>1$ since $P'M\le1$ and $d>1/\sqrt2$, impossible.

If $b=2$, there is consequently no end with both a mark and a used slot. Each end can therefore contribute at most one to $m+w$, proving (10). For $b=0$ the bounds $w,m\le2$ suffice. Let $b=1$. If $m\le1$ we are done. For $m=2$ we prove that each end charged a **full** mark yields at least one unit of degree deficit at its assigned $M$; a half or zero needs none. This suffices since the residual charge per end, after half its deficit, is then at most $1/2$.

Suppose to the contrary $M$ has two $d$-neighbors in $B$. Include $Q$ as a third target. At least one of the two neighbors, say $Z$, is supported by $Q'$. If $Q$ is middle, apply (5) to $Q'$ using $Q'Q=D$: both extreme distances to $Q'$ are one. If a $B$ site is middle, its unit partner would force the three common points contradiction unless farther than one from $Q$; then the unit partner is $Q'$.

Consider angles on $C_{Q'}$ measured from the ray $Q'P$. The distance from $M$ strictly decreases as this angle increases, and $Z$ must be the first selected position: $M$ sees all of $F$ within $d$. For clarity this is the arc-product comparison of [1972, §2](../one-double-missing-diameter-jump-1972/theorem.md). Put $P=(0,0),Q'=(g,0)$ with their mates above. The two arc points $M$ and $Z$ respectively read
\[
             (\cos\alpha,\sin\alpha),\quad (g-\cos\gamma,\sin\gamma),
              \qquad 0<\alpha,\gamma<\omega=\arccos(g/2).
\]
The strict side follows from the bounding rays and the strict upper angle bounds from the disks at the opposite supports (not neighboring supports). The squared separation
$g^2+2+2\cos(\alpha+\gamma)-2g(\cos\alpha+\cos\gamma)$
strictly decreases in either angle: for instance $\sin(\alpha+\gamma)>g\sin\gamma$ by concavity in $\alpha$ between zero and $\omega$, with endpoint difference $\sin(\omega-\gamma)>0$ at $\omega$ and $g<1$ at zero.

The radial step $R_{Q'}$ is strictly within $d$ of $M$ since $MQ=d,\ MQ'\le d$ (its sole support is $P$). Hence $Z$ is tilted from $Q'Q$ toward $P$, the direction of the $Q'\to P'$ slot's position. The other slot $Q\to P$ is impossible by the sign rule with $Z$, even if $Z$ is a cut site, since the charged flank would be in $E$. A used $Q'\to P'$ slot requires a site of $C_{Q'}$ at distance $d$ from $P'$. It must be the selected position nearest the baseline $Q'P$ by (1) and monotonicity, since $J(P',Q')$ is absent. Thus it must equal $Z$. But $ZP'=ZM=d$ contradicts (11) by the same two-circle argument. This rules out $m=2$ in this situation, proving the claimed degree deficit.

### A selected junction

Use primes so the selected site is $J=J(P,Q)$, inserting in $P'Q'$. It is in $E$. Its two upper slots $P'\to Q',Q'\to P'$ are blocked. No ordinary site on that side can be marked: its farthest position would be $J$. On the other side the active sites $P,Q$ cannot be marked because they have a unit partner in $F$. A marked ordinary site between $P,Q$ is also impossible by the positive-combination argument of §4, now with $J$ as origin and $P,Q$ both at one. Thus the only debits are the active halves at $P',Q'$, or the single mark of $J$ itself, not both; $w\le1$.

Consider a used slot $P\to Q$ with position $M$. We show
\[
       \deg_{d,B}(M)\le 1,\quad
       \deg_{d,B}(M)=0\ \text{ if }P'\text{ is marked}.        \tag{12}
\]
Every $Z\in B$ at $d$ from $M$ must be supported by $P'$. A common support $P$ is impossible by boundary locality [1963, Theorem 1(3)](../matching-junction-locality-1963/theorem.md): $M$ is a single by (1), and for $h\ge4$ no site on the same arc can be such a partner. Otherwise if $ZP'\le d$, also $ZP\le d$, and $R_P$ lies strictly inside the $d$-disk about $Z$. This disk contains $J$ since $J\in E$, so contains $M$ strictly by (1) and the short arc on the circle at $P$. This proves the support assertion. Two such neighbors are impossible: with $Q$ as third target the argument using (5) above forces at least one supported by $Q'$ as well, but the opposite junction is absent. A marked $P'$ has no inactive unit partner. This proves (12).

Consequently $z_*\ge m$, and if there are $u$ active halves here then $z_*\ge m+\max(0,u+m-2)$ by (12). These inequalities yield (10) when $b\le1$, or when $b=2$ and $J$ is not marked (in the latter case $w=u/2$). It remains to handle $b=2$ and $J$ marked.

At the marking pin $Y\in I$ the extremes are $P',Q'$. By (5) every $B$ neighbor of $J$ at $d$ needs unit support $P'$ or $Q'$ since otherwise it sees both extremes within $d$. There can be at most one per support: for two supported by $P'$, include $Y$ as third target at $J$. A middle $B$ site gives the three-point contradiction using $P'$ and $P'Y=d$; a middle $Y$ is impossible by (5) with $Q'$ since both $B$ sites are within $d$ of $Q'$ (no opposite junction). Reverse to treat the other support.

We will prove, in this last case,
\[
  P\to Q\ {\rm used}\quad\Longrightarrow\quad
       \text{no }Z\in B\text{ has } ZP'=1,\ ZJ=d .             \tag{13}
\]
Applying this also at the other end gives $\deg_{d,B}(J)\le2-m$. Combining $J$'s deficit with (12) gives $z_*\ge2m$, exactly sufficient for (10).

There is no reuse of degree deficits in these accounts. The sites charged in $z_*$ are selected junctions in this jump or ordinary positions strictly on its indicated half-arcs by (1). A single has one support and one tilt side, a junction has just one jump. No other jump can therefore charge these sites.

## 6. The last marked-junction exclusion

Here $P'Q=PQ'=d$ and $J$ is marked. In this section $H$ denotes a height, not the polygon. Equal diagonals and equal legs give the isosceles trapezoid
\[
 P=(-x/2,0),\quad Q=(x/2,0),\quad
 P'=(y/2,H),\quad Q'=(-y/2,H),\quad x,y>0 .
\]
Indeed subtracting the squared distances to $P,Q$ gives opposite horizontal coordinates for $P',Q'$, then the positive heights agree. We have
\[
    H^2=d^2-(x-y)^2/4,\quad xy=p+\delta,\quad x,y\le d,\quad
    A_1=\sqrt{1-x^2/4},\qquad B_1=\sqrt{d^2-y^2/4}.
\]
The upper junction is $J=(0,A_1)$ with $A_1>H$. Its marking pin has
$YP'=YQ'=YJ=d$ and $J$ intermediate on the short arc, hence $Y=(0,H-B_1)$. Thus, as in the marked-junction identity of [1981, §5](../separated-double-missing-jumps-1981/theorem.md),
\[
     A_1-H=d-B_1,\qquad
     \delta-xy/2=2(d-B_1)(H-B_1),\qquad
     \delta-p=4(d-B_1)(H-B_1).                               \tag{14}
\]
The second identity follows by subtracting squares and using $d^2-B_1^2=y^2/4$. In particular $H\ge B_1$, or $x\le2y$ since $H^2-B_1^2=x(2y-x)/4$.

Let $Z_0=P+(1-d)(J-P)$ on the $d$-circle about $J$. We claim $Z_0P'<1$. The strict margin is
\[
          1-Z_0P'^2=\delta-dp-(1-d)JP'^2,\qquad
          JP'^2=2d(d-B_1).
\]
If $y\le x\le2y$, then
$\delta\ge xy/2\ge y^2/2>dy^2/(2(d+B_1))=JP'^2$.
Thus the margin $(1-d)(\delta-JP'^2)+d(\delta-p)$ is strictly positive even at $\delta=p$. If $0<x\le y$, then
\[
             2(H-B_1)>1-d .
\]
Indeed after multiplying by $1+d$ and using (14) this is $2(1+B_1)(H-B_1)>xy/2$, or
$(1+B_1)(2y-x)>y(H+B_1)$, true since $H<1$. Hence
$d(\delta-p)=4d(d-B_1)(H-B_1)>(1-d)JP'^2$, again sufficient.

If $Z$ in (13) existed, it would be strictly left of the vertical axis since $ZQ'\le d<ZP'$, and strictly below $J$ by the unit disks about $P,Q$. Write
\[
                    Z=J+d(-\sin\phi,-\cos\phi),
                 \qquad 0<\phi<\pi/2 .
\]
In this interval
\[
           ZP'^2=d^2+JP'^2+dy\sin\phi-2d(A_1-H)\cos\phi
\]
is strictly increasing. Since $Z_0$ has $\sin\phi_0=x/2$ and $Z_0P'<1$, we have $\phi>\phi_0$. Thus $Z$ is strictly on the left of the directed line $PJ$ (equivalently $\det(J-P,Z-P)>0$). The assigned $M$ is to its right by (1): at $P$ its direction is strictly between $PJ$ and $PP'$. All three directions $PZ,PJ,PM$ are acute to $PP'$ by the diameter bound, so the angle from $PZ$ to $PM$ is strictly larger than to $PJ$ and below $\pi$. Since $PM=PJ=1$, the cosine law gives $ZM>ZJ=d$, impossible for $M\in E$. This proves (13).

## 7. Summation and scope

The occupied bounds for (9) and the vacant bounds (10) give, by (6)–(8),
\[
           \mu(d)\le c-(h-v)+a+2h+e+2i+2v-j .
\]
Subtracting $n$ yields $-h+3v+a+i-j\le-1-\ell$ by (4), proving the theorem. $\square$

The sign observation in §5 is shared with the separate no-cut investigation of adjacent missing jumps. It was used only on subunit pairs, not on arbitrary arc positions. The no-cut results allowing active unit pairs, such as [1991](../high-deficit-isolated-empty-jumps-1991/theorem.md), have different hypotheses. No claim of historical priority, formal verification, or external peer review is intended.

See [the fixture and reproduction notes](fixture.md) for a certified nonregular, unit-rich example reaching the marked-junction case with both active legs and both usable flanks present. Run `python3 -IB verify.py` and compare to [replay.txt](replay.txt). Finite diagnostics do not replace any continuous part of the proof.
