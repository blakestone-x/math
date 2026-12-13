# A single split diameter in the high-deficit regime

Let $S$ be a set of $n$ distinct planar sites, with largest distinct lengths $D>1$ and $1$. Use $\mu$ for unordered multiplicities. Assume the entire diameter graph consists of

* one path $P-U-Q$ of two edges,
* $h-1\ge3$ further disjoint edges, disjoint also from this path,
* any number of isolated vertices.

Let $d$ be the third-largest distinct length, which exists below, and put
$\delta=1-d^2$, $p=D^2-1$. Use pair names also for distances.

**Theorem.** If $\delta\ge p$ and $\mu(1)>n$, then
\[
                      \mu(d)\le n-1-\ell,                     \tag{1}
\]
where $\ell\ge0$ counts extra components of unit cuts in opposite gap pairs, defined below. Thus for $\delta\ge p$ there are at least two distinct lengths occurring at most $n$ times. No cut hypothesis, symmetry or exclusion of active unit pairs is needed.

We extend the [matching proof, 2008](https://github.com/blakestone-x/math/blob/b0bdd76005f1011835e51b0def314fa07ce71f1e/Erdos-132-convex-lattice/high-deficit-diameter-matching-with-cuts-2008/theorem.md), denoted **M**, with the [underlying slot account, 2000](../high-deficit-pure-matching-cuts-2000/theorem.md), denoted **Base**. We use their *local arguments*, not a numerical conclusion after deleting an endpoint. A split creates two slots at a seam where a pair of polygon vertices may have only one paying slot. It also gives a second possible mate in the middle test. We give the extra arguments in full, including the [angle guards](angles.md). The result is not for arbitrary diameter forests or the lower-deficit case.

## 1. The seam and its geometry

The active sites $A$ are the $2h+1$ diameter endpoints. They are strict hull vertices by their diameter disks; disjoint diameters cross by strict diagonal sums. Each single-edge component crosses both $UP,UQ$, hence has one end in each open chain from $U$ to $P$ and from $Q$ back to $U$, ordering $P,Q$ so the arc between them does not contain $U$. The order is therefore
\[
           T,\ P,\ Q,\ R,\ \ldots,\ T',\ U,\ V,\ \ldots,         \tag{2}
\]
where $TT'=RV=D$. There are $h$ ordinary jumps, each between consecutive disjoint diameters (including the half-period reversal as usual). The two next to the split are the **left** jump $TT',PU$ and the **right** jump $QU,RV$. The remaining single gap $PQ$ is the **seam**.

The third length exists: deleting $Q$ from the active list leaves a strict polygon of $2h$ sites with a diameter matching, where distances from one endpoint strictly decrease in each direction from its mate by [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) at diameter scale. The same scan on $A$ works to each side of a mate block, including the consecutive pair of mates of $U$.

A cut means a unit pair in $F=S\setminus A$. They occupy only ordinary jumps, one endpoint in each opposite gap, by crossing every diameter (the half-lens argument of Base §1, or the [component ledger, 1960](../unit-cut-diameter-component-ledger-1960/theorem.md)). Define $\ell$ as the sum over occupied jumps of the number of cut components there minus one. If there is a cut, (2) of the component ledger gives $\ell\le2h-2$: with $2h+1$ active vertices, one nontrivial path, no intermediate fan leaves, and positive unit excess, the total number of components is at most $2h-1$. The two arms share $U$, but their open gaps are disjoint; cut components use only inactive vertices, so the sharing does not merge any components. With no cut $\ell=0$.

Assume contrary to (1) that $\mu(d)\ge n-\ell$. Both $\mu(1)$ and $\mu(d)$ survive deletion of either leaf $P,Q$: its active degree at $d$ is at most two by the strict scan, so its total degree there is at most $n-(2h+1)+2<n-\ell$. Here survival means the **lengths** are unchanged, not the counts. Thus both deletions give genuine diameter matchings with the original top three ranks. We may use the geometric facts of M §1 and Base §§1–2 in either restriction. In particular
\[
       D<1.084,\quad d\ge D/\sqrt2>1/\sqrt2,\quad D^2<1+d^2 .
\]
Every active side and two-step chord is $\le d$, including $PQ,TQ,PR$ by the scan on (2). In fact $PQ<d$: the scan from $P$ goes at least three steps beyond $U$ to reach $Q$ in this direction, starting past $T'$. Also $T'Q,PV,TR,T'V\le d$; for $T'Q$ scan from $T'$ past $P$ and for $PV$ from $V$ past $Q$. Active units can only be ordinary legs: $PT',UT$ on the left, $QV,UR$ on the right, and as in M elsewhere. For example at $P$ the additional candidate $V$ is ruled out from the other end, and at $U$ the flanks of the block are $T,R$.

Write $K$ for the intersection of the closed unit disks at $A$, $C_W$ for its supporting arc centered at $W$. To discuss the seam, take
\[
      P=(-x/2,0),\quad Q=(x/2,0),\quad
      U=(0,H),\quad H=\sqrt{D^2-x^2/4},\quad x=PQ .
\]
Thus all other active vertices are above $PQ$. Put
\[
          J=(0,A_0),\qquad A_0=\sqrt{1-x^2/4},\qquad \eta_0=H-A_0 .
\]
Every site $X$ other than $P,Q,U$ is within one of both $P,Q$, so $X_y\le A_0$ and
\[
                       XJ<XU\le1 .                             \tag{3}
\]
In particular $J$ is the seam junction: it is strictly inside triangle $PQU$, $UJ=\eta_0<1$, and all constraints but $P,Q$ are strict there. The other intersection of the two unit circles is outside the disk at $U$. A selected $J$ is never a cut endpoint or tight at a site with no unit or diameter. Moreover the unit disk at $J$ covers the set through $P,Q$, whether or not $J$ is selected.

All active supporting arcs are positive. At $P,Q$ this follows by transversality at $J$. Every other center has a strict radial unit step toward its mate, with **both** steps toward $P,Q$ valid at $U$: e.g. the squared distance of the step toward $P$ to $Q$ is $(D-1)^2+x^2/D<1$. For the other constraints use strict convexity on the diameter. Thus the ordinary junctions occur between consecutive centers as in [1926](../diameter-matching-circumradius-barrier-1926/theorem.md). In fact they are the same as in the matching restriction deleting $Q$ for the left jump and $P$ for the right, and either for all other jumps. Indeed at a transition between two neighboring positive arcs the common feasible endpoint persists in the restriction; these neighboring centers there have just one transition (strictly convex intersection with positive arcs in cyclic order).

The arcs at $P,Q$ are **clipped**. For instance $C_P$ is between $J$ and $J(T,P)$, wholly on the $Q$ side of ray $PU$ and pointing above the horizontal. Indeed its unit rays are between $PV,PT'$ by the matching restriction; the unit cut by $Q$ gives angle to $PQ$ at most $\arccos(x/2)<\angle UPQ$. It is incorrect to place the radial step toward $U$ on this clipped arc. But that step remains available for any strict disk comparison on segment $PU$. The $U$ arc spans the unit steps in directions $UP,UQ$, bounded strictly by $UT,UR$ as rays. We call the interval between the two radial directions **central**, and the two remaining parts the left and right wings.

An ordinary jump is empty if both its legs are below one, retained otherwise, and full if both are one. At empty jumps the two junctions are exterior in their respective gaps and separated by more than one by [1963](../matching-junction-locality-1963/theorem.md) in the appropriate restriction. A selected junction is also visible at unit scale for the **full** set. Indeed the arc-midpoint witness in Base §2 works at both ends: for $J(T',U)$ the extra exceptional mate $Q$ satisfies the same midpoint bound as $P$, since $QU=D,QT'\le d$ and $D^2+d^2\le2$. In general a site tight to neither exceptional diameter belongs to the unit disks of both supports. At a retained jump use M (2) in the restriction: for example on the left, all $X\in K$ satisfy
\[
   XJ(T',U)<\max(XT,XP),\qquad XJ(T,P)<\max(XT',XU).            \tag{4}
\]
Thus such a junction cannot be a cut endpoint. At every ordinary jump at most one opposite junction is selected, by the same separation and sign tests as M §1. The sign test for opposing positions within $d$ applies on the left to $P,U$ relative to $PU$, on the right to $Q,U$ relative to $QU$; it is not used across arbitrary unit cuts.

## 2. Account including the seam

Use the partition of $F$ into cut endpoints $C$, remaining sites with unit neighbors $E$, and sites with none $I$. Write $c,e,i$ for their sizes, $B=C\cup E$, $\mathcal H=A\cup C$. A site of $E$ is within $d$ of all of $F$ and is either a single on one active support or a junction. Every member of $I$ is within $d$ of the whole set. An occupied ordinary jump is empty, and has opposite cut lists as in M (3), with four outer contact possibilities. A junction selected in an occupied jump is a cut site by strict exposure and crossing as in Base §1. Write $v$ for the number of vacant ordinary jumps, $a$ for missing outer contacts, $f_{\rm tot}$ for unit legs, $j$ for junctions in $E$ other than the seam, and $\sigma=\mathbf 1_{J\in S}$. Then
\[
 \begin{split}
 n&=2h+1+c+e+i,\\
 \mu(1)&=c+e+3(h-v)-\ell-a+f_{\rm tot}+j+\sigma .             \tag{5}
 \end{split}
\]
Indeed the cut staircase counts and the outer contacts use just the opposite open gaps and crossings; the singleton seam contributes no cuts, and the two arms sharing $U$ have different outer slots.

Use two directed slots per active site, each aimed at one immediate neighbor in the strict polygon $\mathcal H$. As in M, $W\to X$ can count a pair $XZ=d$ if $WZ=1$. The only two seam slots are $P\to Q,Q\to P$. All other slots are assigned to ordinary jumps with two at each end, e.g. on the left at the split end, the slot from $P$ toward $T$ and the one from $U$ toward $T'$ (toward the first intervening cut sites if occupied). The other slot from $U$ belongs to the **right** jump.

The following details justify the M §2 count, including the extra slot weights.

1. Every polygon site is visible at scale one: for $P,Q$ use the witness $J$, for $U$ use the single-mate witness from $P$ (the radial witness of [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md)), and for all other vertices use their matching or cut witnesses. Sides are at most $d$. The exterior-pin test for sides in Base §2 applies: on the side $PQ$ the common witness $U$ has both radii $D>1$, while the pin is within one of $U$, making the common-witness estimate only stricter. On other sides choose the corresponding matching restriction's witnesses, using $P$ as mate of $U$ toward $T'$ and $Q$ toward $V$. The cross distances and witness separation are at most one. Thus angular order, block contiguity and the immediate-neighbor tests in M §2 continue to hold. In particular $U$ now starts its scan on each side from the corresponding end of its **two** consecutive diameters. An $E$ pin's two supports when present are consecutive in $\mathcal H$, including a seam junction.
2. Slot capacity is one by strict angular order. At $U$ the unit candidates lie in the interval from $UT$ to $UR$, while the immediate-neighbor rays of $U$ in $\mathcal H$ are strictly beyond it. At $P$, $C_P$ is clipped toward $PT'$ and that is the only active unit possibility; both neighbor rays are outside. All other cases are as in M, including $Q$ by reflection.
3. Count pairs internal to an ordinary jump as in M §2: across its two closed lists including bounding actives. These pairs are unambiguous even when one bounding endpoint $U$ is shared with the next jump. Every $E$-to-$\mathcal H$ pair uses one slot by the pin's immediate-neighbor rule. Every **noninternal** pair within $\mathcal H$ at $d$ uses two slots as in M, **except** a seam use, which takes just one. Here is the full exception check. At a cut pin one must pass a bounding active unit partner to get beyond the opposite list, supplying a slot. At a regular active pin, or at $U$ scanning from its outer mates, reaching beyond an adjacent closed list requires passing an active unit partner. At $Q$ looking through its mate $U$ toward $T'$, however, the first neighbor $Z$ of $U$ on that side is not internal to a jump with $Q$. A contact $QZ=d$ then requires $PZ=1$ by the reverse test: from the cut site $Z$ one must pass $P$, or if $Z=T'$ one must pass $P$ from the mate $T$. No farther target is possible since the first cannot be a unit partner of $Q$ (only $V$ on the right or inactive contacts of the right gap can supply such polygon units). This is precisely the one slot $P\to Q$. Reflect at $P$. Neither of these pairs takes an ordinary slot; they cannot be the same pair since $PQ<d$. This also proves that from $U$ into a left vacancy there is no noninternal polygon charge via $R$: from $T'$ one could not pass both $P,Q$. A cut neighbor of $U$ on the left likewise cannot reach $R$ past both $P,Q$. Reverse on the right.
4. On an ordinary slot give weight $t=+1$ to an $E$-active pair, $-1$ to unused, zero to other uses. On **either seam slot** give weight $+1$ to **any** use, $-1$ to unused. Write $z_X=2-\deg_{d,B}(X)$ for $X\in E$, $z=\sum z_X$. By the middle test M (5), each $z_X\ge0$ and the slot-counted pairs together with pairs inside $E$ number exactly
\[
                      2h+1+e+(\textstyle\sum t-z)/2.
\]
Indeed each ordinary two-slot pair gets two halves, each one-slot polygon pair a half plus a half in its weight, and the $E$-to-$C$ and $E$-to-$E$ pairs use the $B$-degrees at $E$ as in M.

At each pin in $I$ mark every intermediate $d$-target between its two extremes on the short arc of width at most $\pi/2$. The middle test of M (5) again excludes cut-site marks and any second pin in $I$ tight to a marked site. With $m_A,m_E$ the numbers marked there and $r_0$ the number of mutually marked edges within $I$, the $d$ pairs touching $I$ number at most $2i+m_A+m_E+r_0$.

Reciprocal edges cross every disjoint pair of length at least $d$ by the half-lens. Thus they occupy only ordinary jumps, with placements as in Base §4. All internal $d$-pair bounds in M (6) apply. Indeed inside either arm the two scans at a cut still stop at the first site outside the contact interval. At the active $U$ on the left, scanning from $P$ and toward $T$ is unchanged, and likewise for the right. In the reciprocal uniqueness argument, the two bounding diameter edges still confine the $d$-targets to the opposite closed interval by crossing; in particular crossing $PU$ already precludes going past $P$ to $Q$ from the opposite left gap. Retain $\eta,\beta$ from M (6), the total losses for outer contacts strictly below $d$ and for simultaneous steps carrying reciprocal edges. For each vacant ordinary jump use $b,f,j_*$ for counts of legs at $d$, legs at one, and selected junctions there. Put $\lambda=2-f-b$. Thus
\[
 \mu(d)\le c-(h-v)+a+2h+1+e+2i+\sum_{\rm vac} b+
       m_A+m_E+r_0-\eta-\beta+\tfrac12(\textstyle\sum t-z).      \tag{6}
\]

Our claim is that with the indicated mark and degree assignments the last five terms after $\sum b$ cost at most
\[
                        2v-f_{\rm tot}-\sum b-j + 1-\sigma .    \tag{7}
\]
In doubled units the ordinary targets are $0$ at occupied jumps and $2(\lambda-j_*)$ at vacant ones, exactly M (8). The additional seam target is $2(1-\sigma)$. The two leaf marks, when present, will be paid **only at the seam**, not also on the ordinary jumps. We must also keep the ordinary degree debits distinct from the seam payments.

## 3. Marks at the split

The marked-site rules of M §3 apply unchanged at every other active vertex and every site not supported by $U$: a marked $E$ site requires a mate of each support as an extreme, and a marked active has no unit partner in $F$ by the three-common-points test. No two pins of $I$ can mark and use the same site even as mark and extreme, by M (5). At a regular mate pair the two active marks cannot coexist, by M §3 using the restriction keeping its neighboring ordinary jumps: if the pair is next to the split, keep $P$ on the left, $Q$ on the right. Its consecutive full jumps and the resulting three active tight constraints would survive in that restriction, contradicting [1926](../diameter-matching-circumradius-barrier-1926/theorem.md). The full-jump exclusion and active payment of M §§3,5 similarly use only the two jumps incident to that pair, with the same retained local labels.

The pivot $U$ cannot be marked. Otherwise each of the two extremes has distances above $d$ to **both** $P$ and $Q$ by M (5), hence is unit to both since neither is $U$. Only $J$ in $F$ can have both contacts, and no active site has both by the available legs. This cannot supply distinct extremes.

If $P$ is marked, then $PT'<1$ by [Guard A](angles.md). It follows that $P$ has no unit partner anywhere. Thus $P\to Q$ is unused; likewise $Q\to P$ for a marked $Q$. This conclusion will pay the **whole** active mark at the seam, even if another ordinary mark occurs next to that leaf.

For any pin of $I$, the radial unit steps along all diameters lie strictly inside its $d$-disk. On each half of a support arc as measured from the corresponding radial step, only the farthest selected position in that direction can be tight, by the short-arc cut on a unit circle. This remains true on the clipped $C_P,C_Q$ despite the missing step, and the entire central interval of $C_U$ is strict by the two steps. The retained half-arcs are strict by (4) and the corresponding radial comparisons. Consequently every ordinary $E$ mark belongs to an empty ordinary jump, with at most one per side at each end as in M. This includes a single supported by $U$: on the left wing it inserts in the $TP$ gap, on the right in $QR$, by crossing the disjoint diameters and by wing side. It cannot be marked in the seam. A marked site supported by $P$ but not a junction inserts in $T'U$ by the same crossing test, since its ray at $P$ lies on that side of $PU$. Reflect for $Q$. Crossings with cuts place these targets before the first local cut neighbor on the indicated side. The selected seam junction is never marked by (3).

We give two additional local comparisons to handle a nonunique mate.

### 3a. The neighboring support cannot reach across the split

Suppose $M_0\in E$ is a single on $C_{T'}$ assigned to $T'\to U$ at a left vacancy, so $M_0U=d$. Then
\[
                  M_0 Z<d\qquad (Z\in C_Q\cap F).               \tag{8}
\]
Indeed $M_0$ lies strictly on the polygon's inner side of $T'U$ by the external-side test, since $T'U\le d$. At $U$, the angle from $UT'$ to $UM_0$ is strictly greater than the angle to $UQ$: compare $T'M_0=1>T'Q$ with $UM_0=d<D=UQ$. For any fixed angle the opposite distance from $T'$ increases as the ray length runs from $d$ to $D$, since $UT'\le d$. Both rays are on the inner side, so $M_0$ is on the $P$ side of line $UQ$, as is the clipped $Z$.

At $Q$ the rays to $M_0,Z$ are thus on the opposite side of $QU$ from $QT'$, all acute to $QU$ by $UM_0=d$, $UZ\le1$ and the diameter. Put $g=QT'\le d$. Then
\[
 \cos\angle M_0QT'=\frac{g^2+QM_0^2-1}{2g\,QM_0}<g/2
                                     <\cos\angle ZQT'
\]
since $QM_0<1$, $QZ=1$ and $T'Z<1$ (nonadjacent supports). Thus $QZ$ lies strictly between $QU$ and $QM_0$. The unit radial step from $Q$ toward $U$ is strictly within $d$ of $M_0$ since $QM_0\le d$ and $UM_0=d$. The angular improvement proves (8). This rules out the extra support $Q$, not the ordinary support $P$. The same comparison works reflected.

### 3b. The two possible extremes of a single on $C_U$

Suppose a marked single $M_0\in E$ on the left wing of $C_U$ has $M_0T'=d$. One extreme at its marking pin $Y$ is necessarily $P$ or $Q$. For the option $Q$ the following substitute for a two-circle exclusion is useful. There is no $Z\ne Y$ with
\[
          M_0Z=PZ=d,\qquad QZ\le d,\qquad UZ\le1 .             \tag{9}
\]
In fact at $M_0$ the rays to $P,Q$ are on the same side of $M_0U$ by the wing condition. Both make angles **strictly greater** than $\arccos(d/2)$ with it: for $P$ the cosine is $(M_0P^2-p)/(2M_0P)<d/2$, using $M_0U=1$, $M_0P\le d$, and similarly for $Q$. But both $M_0Y$ and $M_0Z$ are in the closed cone of half-width $\arccos(d/2)$ about $M_0U$ by their length $d$ and $UY,UZ\le1$. For either extreme ray to $P,Q$ the angular differences from the two tested directions keep the same sign, and are acute: both tested points have distances $\le d$ to both $P,Q$, so each cosine is positive by the cosine law. There is no wrap since the raw angular difference is less than $\pi+\pi/2$. Thus going from $Y$ to $Z$ at radius $d$ changes the distances to $P,Q$ strictly in the same direction. But $YP\le d=PZ$ and $YQ=d\ge QZ$, impossible.

If instead $P$ is the extreme, (9) with $UZ\le1$ and $QZ\le d$ is excluded whenever $Z$ is an active or an $E$ site by the usual two-circle test of Base §5: the common $d$-neighbors $Y,Z$ of $M_0,P$ would be separated by $\sqrt{4d^2-M_0P^2}>1$ although $Y$ sees $Z$ within $d$.

For a marked junction $K_0=J(T',U)$ the extra extreme $Q$ requires a different test. Only when $UT=T'P=d$ will the identity of this extreme be needed; then [Guard B](angles.md) forces the ordinary extremes $T,P$.

## 4. Ordinary payments

We verify the transfer of M (8) in detail. On ordinary jumps only, use the mark assignment of §3 (no active halves at $P,Q,U$), with a marked ordinary single paid on its wing or half-arc and a marked ordinary-jump junction on its own jump. Denote the resulting local mark and reciprocal costs by $w,\rho$. We continue to use doubled units.

### Occupied jumps

On occupied jumps the unused-slot blocking and outer losses are unchanged. A visible marked single inserting between the initial active site and the first cut site blocks that slot by the inner-side and scan proof of Base §2. The active candidates, if any, are actual polygon vertices and the single is within $d$ of any such candidate distinct from its support. In the exterior-side test for an inactive candidate the witnesses at the short inserted side are the single's unit support and the cut partner, with all mutual and cross distances $\le1$. The unit direction to an inactive candidate is on the inner side of the initial ray: the ordinary slot's unit cone is between rays to the active neighbors bounding the opposite mate block as in §2. This holds at $U$ with bounding rays $UT,UR$ and at the leaves with clipped cones. The same positive-combination argument of M §3 and Base §4 charges the particular opposite outer contact strictly below $d$. Each side has at most one such mark. Regular active halves still have unused slots by M §3. Thus
\[
                    \sum t+2w+2\rho-2\eta_*-2\beta_*\le0
\]
as in M, since two outer losses at an end with a reciprocal cover the cost even with the two ordinary marks. Here subscripts $*$ denote local losses.

### Flank rules and vacant empty jumps

A vacant slot is good if the leg from its owner's mate to its target is unit, otherwise bad. At $U$ use mate $P$ on the left, $Q$ on the right. Apply M (9) in the respective matching restriction. In particular $P\to T$ cannot take an inactive position when good: the required tilt is opposite to the clipped $C_P$. At $U\to T'$ any assignment on $C_U$ is **strictly before** the radial step toward $Q$ when traveling from the left to the right wing, since $QT'\le d$, $UT'\le d$ and distance to $T'$ decreases strictly, with strict radial inequality. Thus the opposite wing junction $J(U,V)$ cannot supply that slot. Nor can the seam junction supply $P\to T$: in the good case by tilt, and otherwise $JT<UT\le d$ by (3). The bad slot $U\to T'$ can use only a left-wing position. These statements and their reflections leave exactly the ordinary bad-slot positions at empty vacancies.

For such a vacancy write $m$ for the number of used slots, $m\le2$ by sign. All count $E$ assignments. The target in M §4 is
\[
                    b+j_*+w+\rho\le 4-m+z_*/2,                \tag{10}
\]
where $z_*$ is the degree deficit locally assigned. The reciprocal case has $b=j_*=m=0$ by the half-lens and crossings, and $w\le2$. With no reciprocal:

* For $j_*=0$ there is at most one mark unit per end by the sign comparison and the regular active rules. When an end has both a mark debit and a used slot, its position is the assigned single by monotonicity and the farthest-position rule (Base §5). This is unchanged for a clipped arc: any farther position toward the tested junction would need to be that missing junction. If the assignment is $M_0$ at $U\to T'$, the possible extra mate as extreme is harmless by (9): substitute $Z=T'$ if $PT'=d$, or $Z$ the opposing $T\to P$ assignment at $d$ from $M_0$ when testing the degree debit. Both have $QZ\le d$, the latter by nonadjacency of $Q,T$. Thus exactly as in Base (11), a mark and used slot at the same end exclude the corresponding $d$-leg. For $b=2$ we have $m+w\le2$, for $b=0$ the separate bounds suffice, and for $b=1,m\le1$ they also suffice.
* At $b=1,m=2,j_*=0$, use one degree unit at each assigned single carrying an ordinary mark. Here is the neighbor check. For a single assigned to $W\to X$, two $B$ neighbors at $d$ force one supported by the mate of $X$ by M (5) with the third target $X$: a middle $X$ forces the two unit supports by its mate, and a middle $B$ site needs some unit partner farther than one from $X$. When $X=U$ only the ordinary mate $P$ can supply it, by (8). On the mate's arc the arc-product test M §5 makes this neighbor the first selected position toward $W$, strictly beyond the mate's radial step toward that side. This uses the radial step in the restriction even on a clipped arc: the single sees both ends of that diameter within $d$. The opposite slot at $X$ is therefore impossible by sign and the other slot at that end would have to use this neighbor itself by strict monotonicity and the missing junction. This contradicts the ordinary two-circle test with the marking pin, or (9) for the extra mate, exactly as above. This proves the required debit and in fact excludes such a neighbor even without assuming a second neighbor once both slots are used.
* With $j_*=1$, the two slots on the insertion side of the selected junction are blocked by Base §2, and the positive-combination test at the junction excludes ordinary marks on the other side, as in Base §5. The insertion-side positions cannot be ordinary marks either, by the farthest-position rule. There remain at most the active halves on the insertion side or the junction mark itself, not both: at a regular support the extreme is its mate, and no active half at the split is charged here. At each used slot $W\to X$, any $B$ neighbor of the assigned single at $d$ must be supported by the ordinary mate of $W$, by the radial comparison with the selected junction in Base (12). For this argument a common support $W$ is excluded by [1963, Theorem 1(3)](../matching-junction-locality-1963/theorem.md) in the matching restriction, which keeps the single and the shared support. If $W=U$ the radial step toward $P$ suffices: unless supported by $P$, a neighbor without support $U$ sees both $U,P$ within $d$. Two such neighbors would force one supported also by the mate of $X$ as in the preceding bullet, with (8) removing the extra option. This would require the absent opposite junction.
  
  Thus take one degree unit per used slot, plus one if its owner's mate is charged an active half (then it has no inactive unit partner). This gives (10) unless $b=2$ and the junction is marked. In that case the two ordinary mates are the extremes, including at $J(T',U)$ by Guard B. Base §§5–6 apply: each $B$ neighbor at $d$ of that junction needs one of these two supports by M (5), at most one per support by the three-target comparison, and each used slot excludes its corresponding support by Base (13). That last argument uses only the two $d$ legs, the designated extremes, and the assigned single strictly between the matching radial step and the junction, so no clipping change is needed. Thus the junction has deficit at least $m$, giving at least $2m$ units including the singles, sufficient for (10).

### Retained jumps

The doubled target at a retained jump with no selected junction is $2\lambda$ and otherwise $2(\lambda-1)$. As in M §6, if a junction is selected, each $B$ neighbor at $d$ needs support by one of the opposite vertices by (4), at most one per support by arc-product monotonicity. Debit its entire own deficit, and let $\iota$ be one at each end whose opposite support does supply such a neighbor and zero otherwise (zero if absent junction). The end target becomes
\[
       t_1+t_2+\text{number of charged active halves}
                                   -z_{\rm ordinary}\le\lambda-\iota.  \tag{11}
\]
We verify M §§5–7 for these ends:

1. A single at $W\to X$ with its leg $\ge d$ costs one of its degree units. The proof of ordinary payment in M §5 uses the same third-target test as above, with (8) if $X=U$, so one of two $B$ neighbors would be supported by the ordinary mate of $X$. There is at most one on that arc by the product test. All its comparisons, including a radial step before clipping, are valid in the matching restriction, since the single sees that diameter within $d$. For a good slot, the neighbor then needs the adjacent second support, contradicting the middle test; for a leg at $d$ the two equal diameters in M §5 would not cross. The sign exclusion there still applies since the assignment is in $E$. A leg below $d$ instead uses the allowance $\lambda$. Any charged regular active half has the unused slot payment of M §5.
2. At a regular mate pair the two neighboring jumps, active candidates, paired use and angular exclusions of M §§5–6 are unchanged in the restriction keeping those jumps. In particular an active $d$-pair passing two unit partners uses the same two slots; the immediate neighbors determining them are unchanged there. Any ordinary junction assigned as an $E$ position to a neighboring ordinary flank can be paired as in the table of M §6, without using its junction deficit. At the split end no such pairing of **ordinary** slots is needed: $J$ does not supply $P\to T$, and $J(U,V)$ cannot supply $U\to T'$, as proved above. Nor is there a passing active pair at these two slots: $P$ has no unit candidate on the seam side, and the $U$ slot cannot use $R$ by §2. A use at $P\to Q$ is reserved for the separate seam account.
3. When $\iota=1$ the extra unused-slot argument of M §§6–7 applies to this one jump in its matching restriction. Both opposite arcs are populated, the bad-slot exclusions use only sign or the open-unit-arc comparison, and the full-jump exclusion uses only the marked positions on these arcs and the coincident cut endpoint. The active-use case there applies at regular ends and is absent at the split. Neither the center of a removed disk nor its radial step is used as a site. Thus (11) holds, allowing the same paired-end summations as in M.

### No duplication between ordinary jumps

Only the following overlap needs inspection beyond M §8. A single charged by both slots at $T'$ in the presence of target $U$ cannot have a neighbor supported by the extra mate $Q$ by (8), so the same three-target test and opposite-side exclusions of M §8 apply. At $P$ there is only one ordinary slot. At $U$, a single $M_0$ charged by both ordinary slots has $M_0T'=M_0V=d$. The bad-bad option is impossible since the bad positions lie in opposite wings, but **both good** are possible in the central interval and must be tested.

If $Z\in B$ is a $d$ neighbor, it must be middle among $T',V,Z$ at $M_0$, since the other alternatives violate M (5) with $T$ or $R$, using $TV,RT'\le d$. Hence $Z$ needs support by $T$ or $R$. For support by $T$, if the left is good then the good-side test forces $Z=J(T,P)$; M (5) with $P$ now contradicts $PT'=PZ=1,\ PV\le d$. If the left is bad and retained, its debit requires $PT'=d$ and the ordinary crossing exclusion applies. If it is empty with no junction, the $b=1,m=2$ neighbor exclusion just proved applies when charged. If empty with a junction, the debit requires that junction $J(T',U)$ and the neighbor must be supported by $P$, forcing the absent opposite junction. Reverse for support by $R$. Thus the single has both degree units available. No double charge within one jump at this split end is needed since there is no charged active half there.

## 5. The two seam payments

If $\sigma=0$, a leaf marking costs two doubled units, but its seam slot is then unused by §3. So each of $P\to Q,Q\to P$ with its own leaf mark costs at most one, as required. This includes simultaneous marks even at different pins.

Suppose $\sigma=1$. Neither leaf is marked. We must offset a potential $+1$ for **each used seam slot**, not merely a half-charge at a cut or active assignment. We do not use the degree deficit of $J$.

### The compressed support

For any selected position $Z$ on $C_U$ we have $ZJ\le d$ since $J\in E$. In the coordinates of §1 subtract the two squared distances:
\[
     p\ \le\ \delta\ \le\ 1-ZJ^2=p-2\eta_0 Z_y .
\]
Thus $Z_y\le0$, and
\[
                 Z_x^2=1-(H-Z_y)^2\le x^2/4-p<x^2/4.
\]
In particular $Z$ is strictly central: both side inequalities hold for the rays $UP,UQ$. If $Z_y=0$ then $\delta=p$, $ZJ=d$, and $Z$ is **strictly inside the segment** $PQ$, regardless of whether the ordinary junctions are available. No such $Z$ is an ordinary mark or supplies a bad slot at $U$.

Fix any assignment $M_0$ at $P\to Q$. Thus $PM_0=1,\ QM_0=d$. Subtraction gives $(M_0)_x=\delta/(2x)>0$, and $(M_0)_y>0$ by the clipped arc or by active order. The ray $PM_0$ is strictly between the positive horizontal and $PJ$. The ray $PZ$ points right and has nonpositive slope. Therefore
\[
     0<\angle ZPM_0<\angle ZPJ<\pi,\qquad ZM_0<ZJ\le d .         \tag{12}
\]
This argument also holds for $M_0=T'$ whenever $PT'=1$, even just using $T'Q\le d$, since then $T'_x\ge\delta/(2x)$. In particular the comparison is strict also at $Z_y=0$. In the reflected calculation use the horizontal pointing left and interchange $P,Q$ and the two arms.

### Ordinary single

If $M_0$ is a single in $E$, use one unit of $z_{M_0}$. Indeed with two $B$ neighbors at $d$ the third target $Q$ forces a neighbor supported by $U$ by the three-target test of §4, contrary to (12).

The only possible other debit at this single is from $P\to T$ at a left vacancy. It can take at most one degree unit since $U$ is unmarked, and the slot is bad. In this case $z_{M_0}=2$. For any $B$ neighbor $Z$ at $d$ would have to be middle among $T,Q,Z$ at $M_0$, by M (5) with $T',U$ since $T'Q,UT\le d$. Thus $Z$ needs support by $T'$ or $U$. The latter is excluded by (12); the former is excluded by the ordinary neighbor checks of §4. Explicitly, a retained debit requires $UT=d$ and uses the crossing exclusion. With an empty jump without selected junction the $b=1,m=2$ neighbor test applies if charged; with one, a charge requires $J(T,P)$ and the neighbor would need support by $U$. This proves the simultaneous payment.

### Polygon site or ordinary junction

The remaining options for $M_0$ are exactly:

* $T'$ with the left jump vacant;
* the first cut neighbor of $U$ on the left, with the left jump occupied;
* a selected $J(T,P)\in E$, with the left jump vacant.

Indeed the polygon possibilities were determined in §2, and $C_P$ has just two endpoints, of which $J$ is not an assignment. In the two vacant cases, there is no other selected position on $C_P$ except $J$ and, when inactive, $M_0$. The unit rays start at $PJ$ toward $PT'$; a position strictly between $PJ$ and $PM_0$ has distance strictly between $d$ and one from $Q$, impossible. In the occupied case this excludes all intervening positions too, though positions farther away are not ruled out by this argument.

**Occupied.** The slot from $U$ toward the cut neighbor $M_0$ is unused: a selected candidate on $C_U$ is excluded by (12), and there is no active use by §2. There is no ordinary mark charged to this end. Indeed $C_U$ is central at all selected positions, and a marked single on $C_P$ would insert between $M_0$ and $U$ in hull order, hence have its ray from $P$ strictly between $PM_0$ and $PU$. Clipping would put it strictly between $PM_0$ and $PJ$, impossible. Neither endpoint has an active debit here. There is no reciprocal placement at this end since $PM_0=1$ rules out the two outer losses required there. Thus the unused slot saves at least one actual doubled unit, paying the seam use.

**Vacant.** Both slots at this split end of the left jump are unused. For $P\to T$, the position $J$ was excluded in §4 and $TM_0$ is either $D$ or one. For $U\to T'$ there is no active use; a bad use is impossible by centrality, a good one by (12) applied to $T'$. If the jump is retained, $\iota=0$ at this end: $J(T',U)$ is excluded by centrality and for $M_0=J(T,P)$ there is no $U$-supported neighbor at $d$ by (12). No paired-end transfer is made at this split end. Hence (11) has at least one spare unit.

The remaining case is the **empty** vacancy with $M_0=J(T,P)$. Here $j_*=1,\rho=0$ and $m\le1$ at the other end by sign. We need one spare unit in (10), i.e.
\[
                    8-2m+z_*-2(b+1+w)\ge1 .                    \tag{13}
\]
The used slots have at least $m$ units of ordinary credit and $w\le1$. Thus $b\le1$ suffices. For $b=2$:

* If $M_0$ is not marked, the only possible charged active half is at $T'$, so $2w\le1$. When $m=1$ and $2w=1$ the used slot is $T\to P$ (the junction blocks $T'\to U$). Its single supplies **two** units since $T'$ has no inactive unit partner. This yields (13) throughout.
* If $M_0$ is marked then $w=1$. Its $B$ neighbors at $d$ need support by $T'$ or $U$, at most one apiece. By (12) support by $U$ is impossible regardless of slot usage. When $m=1$ the used $T\to P$ excludes support by $T'$ by the same Base (13) comparison as §4. Hence $z_{M_0}\ge1+m$ and $z_*\ge1+2m$, again giving (13).

The same proof reflected pays the opposite slot. The two jumps are distinct; they use no grouped credit at either split end. A single paid at one leaf cannot also be paid at the other since the only common position would be $J$ itself. The extra credit from an ordinary junction in (13) is **on its own jump**, where we verified the strengthened inequality, not a duplicate debit. Thus both payments are simultaneous.

## 6. Sum

This proves (7). Substitution into (6) gives
\[
 \mu(d)\le c-(h-v)+a+2h+1+e+2i+2v-f_{\rm tot}-j+1-\sigma .
\]
Adding (5) gives $\mu(1)+\mu(d)\le2n-\ell$, contradicting $\mu(1)>n$ and $\mu(d)\ge n-\ell$. This proves (1). The diameter itself has multiplicity $h+1<n$, giving the asserted two rare lengths also when the unit distance is already rare. $\square$

Run `python3 -IB verify.py` and compare to [replay.txt](replay.txt) for exact arithmetic safeguards on the angle bounds, the last spare-unit ledger, and compressed coordinates. The proof is analytic; these are diagnostics, **not** claims that each algebraic branch is geometrically realizable. No claim of priority, external peer review, formal verification or general resolution is made.
