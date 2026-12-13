# Adjacent split components: a high-deficit bound for star forests

Let $S$ be $n$ distinct planar sites whose two largest distinct lengths are $D>1$ and $1$. Suppose **every nontrivial component of the diameter graph is a star** (a single edge is allowed), with $h\ge4$ such components, and arbitrary isolated sites. Write $t_j$ for the number of edges in component $j$. Write $\mu$ for unordered multiplicities, $d$ for the third-largest distinct length, $p=D^2-1$ and $\delta=1-d^2$. As in [2043](../high-deficit-separated-diameter-stars-2043/theorem.md), $\ell$ counts extra components of the unit cuts in paired opposite gaps: if there are $g$ connected components of unit pairs disjoint from the diameter endpoints, counting only sites on those pairs, in $q$ occupied gap pairs, $\ell=g-q$. It is zero without such pairs.

**Theorem.** If $\delta\ge p$ and $\mu(1)>n$, then
\[
        \mu(1)+\mu(d)\le 2n-\ell-2\sum_{j=1}^{h}(t_j-3)_+.       \tag{1}
\]
In particular, under the deficit condition there are at least two different lengths occurring on at most $n$ pairs each, since the diameter is rare and if the unit length is not rare, the third length is.

We remove the separation assumption of 2043. **Arbitrarily long runs of adjacent stars are permitted, including all components having more than one edge.** The proof is a local extension of its two-fork interaction, not an appeal to a density bound for separated subconfigurations. We refer to the [single-fork proof](../high-deficit-single-fan-diameter-2025/theorem.md) as F1 and to the [matching proof](../high-deficit-diameter-matching-with-cuts-2008/theorem.md) as M. The result does not cover nonstar components or the regime $\delta<p$.

## 1. Arbitrarily adjacent forks

First suppose all $t_j$ are one or two, using **fork** for a component of size two edges and **ordinary component** for a single edge. As in 2043 §1, the active order has one singleton block at each pivot and one consecutive two-leaf block opposite, or two singleton blocks at an ordinary component. Call a gap between leaves a seam; an ordinary jump consists of the two opposed gaps between consecutive components. Every cut belongs to just one such jump by crossing all diameters.

The initial transversals (one retained leaf per fork) for the geometric estimates in 2043 §1 require no separation. Nor does positivity of all unit-disk support arcs, which is proved at each fork from its own two leaves and pivot and the fact that every outside site sees the three within one. In particular $d$ exists, $D<1.084$, $d\ge D/\sqrt2$, and the only multiple supports in the unit-disk intersection are junctions of two consecutive centers.

Each leaf has at most one active unit: at its pivot, a neighbor on the other side of the fork sees its sibling strictly farther, by the scan at that neighbor along the two consecutive leaves. This holds also if the neighbor is a pivot, since the scan starts from the nearer end of its own mate block in that direction. Thus the only active units are still ordinary legs. In any transversal deleting $s$ leaves, one per fork, at most $s$ active units disappear. When deleted leaves are consecutive we may lose two contacts to the same inactive site; such a site must be the corresponding junction. There are at most $s$ such adjacencies and one junction per adjacency. Thus the number of unit contacts lost is at most
\[
                     |F|+2s < |F|+2h+s=n ,
\]
where $F$ denotes the inactive sites and $s\le h$. Therefore one remains. We require only a realized unit in a transversal, **not** $\mu(1)$ above its reduced order. Its literal third rank $d'\le d$ suffices for the matching comparisons exactly as detailed in 2043 §1, including the interval $[d',1]$ of radii for the two-full-jump test. As throughout 2043, all counts, site types and marks are in the full set.

For a jump between two forks, use cyclic order
\[
              \ldots,T,P,\ldots,T',U,\ldots,\qquad TT'=PU=D .
\]
The displayed gap endpoints are the **facing** endpoints. At the $P,U$ end take $U$ to be the pivot, $P$ the facing leaf, and write $Q$ for its nonfacing sibling, immediately after $P$. There are precisely two relative forms up to row exchange and reversal:
\[
\begin{array}{c|cc}
 & \text{first row}&\text{second row}\\\hline
 \text{parallel}& W,T,P,Q & T',U\\
 \text{opposed}& T,P,Q & W,T',U .
\end{array}
\]
In the first $T'$ is pivot with leaves $W,T$; in the second $T$ is pivot with leaves $W,T'$. A matching comparison at this jump retains the facing leaves at both ends. In particular it preserves both closed lists, including all cut sites, and the assignment and leg labels on **this** jump, but it is not called on to preserve either neighboring jump at the same time.

Pointwise estimates from F1 apply with the following conventions. Write $R$ for the next active after $Q$, and $V$ for the next after $U$, so $RV=D$. We have
\[
 TQ,TR,T'Q,PV,TV,RT'\le d,\qquad T'Q< T'P,\quad RT'<d.        \tag{2}
\]
Indeed $TQ$ is a two-step chord, $TR$ becomes one on keeping one leaf between them, and $TV,RT'$ skip a matched block in the cross scan. More precisely, at $T'$ scan from $T$ through $P,Q,R$ and at $V$ scan from $R$ through $Q,P,T$; $T,R$ are the facing ends even for pivots. This also gives the strict comparison $T'Q<T'P$ used in the angle test.

## 2. Both orientations of the two-extra-mate test

The argument of [F1 Guard A](../high-deficit-single-fan-diameter-2025/angles.md) still excludes a mark of $P$ with $PT'=1$: it needs $UT=1$ from the retained comparison, the right extreme $Q$, $R$ or an exposed right-wing position, and $TL\le d$ for that extreme $L$. Those facts only use (2), the two radial steps at $U$, the nonadjacency of $T,U$ as supports, and the two facing diameters. They do not require a unique mate at $T$ or $T'$. Likewise at the other leaves. The pivot mark exclusion uses only that its two leaves have just one common unit partner, their seam junction. All active marks at forks are therefore settled entirely on their own seams.

We now prove the enlarged **Guard B**. In an empty vacancy with $UT=T'P=d$, if the junction of the two supports on one row is marked, its two extremes are the facing endpoints of the other row. Each support needs a mate among the two extremes by the middle test M (5). No two diameter components have a common endpoint.

* If both supports are leaves this is immediate. If precisely one is a pivot, use F1 Guard B with that pivot as $U$ and the other support as $T'$, interchanging rows or reflecting. The proof only requires (2) and $T$ as the unique mate of $T'$, not uniqueness of the mate of $T$.
* If both supports are pivots, use the parallel orientation with marked junction $K_0=J(T',U)$. If only one extreme is a nonfacing mate, use the original Guard B with the nonfacing one designated $Q$ and the other extreme $T$. To see that it still applies, $YT=d$ is the needed premise at the marking pin $Y$, and no later step of that calculation needs to know whether $T'$ has another mate. Reflection exchanges the two roles.

It remains that both nonfacing mates $Q,W$ are extremes in the parallel form. In the coordinates of Guard B,
\[
 T'=(-x/2,0),\quad U=(x/2,0),\quad
 T=(y/2,H),\quad P=(-y/2,H),\quad
 H=\sqrt{d^2-(x-y)^2/4},\quad xy=p+\delta ,
\]
\[
 K_0=(0,A),\qquad A=\sqrt{1-x^2/4},\qquad Q=P-(w,u).
\]
In particular $0<x,y\le d$. Reflect horizontally and exchange the names of the forks if necessary to take $Y_x\le0$; this is legitimate because **both** nonfacing mates are presumed tight. Our goal is $YQ<YP\le d$. Just as in Guard B, $w,u>0$ by the strict scan $T'Q<T'P$, $UQ=UP$, and the active order; that proof's inequality (C), using $TQ\le d$, gives
\[
 \frac uw\le \tan\left(\arctan\!\frac{a}{\sqrt{4-(a-b)^2}}+\xi/2\right)
       \le\sqrt3,\quad
      a=x/d,\quad b=y/d,\quad \xi=\arccos(D/(2d)).
\]

Here one must **not** assume $YT=d$. Instead $YK_0=d$ and $YU,YT'\le d$ give
\[
             Y=(-d\sin\psi,A-d\cos\psi),\qquad 0\le\psi<\pi/2.
\]
Indeed $Y_y<A$ since the two upper distance bounds put $Y_y^2\le d^2-x^2/4<A^2$. Expanding $YU^2\le d^2$ using $A^2+x^2/4=1$ gives
\[
              A\cos\psi-\tfrac x2\sin\psi\ge1/(2d)>1/2 .
\]
Thus $\psi<\pi/3$ and $\tan(\psi/2)<1/\sqrt3$ strictly. As in (B) of Guard B,
\[
 \frac{Y_y}{x/2-Y_x}\le
 \max\left\{\frac{2(A-d)}x,\tan(\psi/2)\right\},\qquad
 \frac{2(A-d)}x \le
  G(a,b):=\frac{2(\sqrt{1+ab-a^2/4}-1)}{a}.
\]
When $\sin\psi=0$ only the first fraction is needed. The tangent term times $u/w$ is strictly below one. The $G$ term times $u/w$ is also strictly below one, by precisely the three scalar comparisons after Guard B (C): they bound $G$ itself and use no $YT$ constraint. Consequently
\[
            YQ^2-YP^2=2(U-Y)\cdot(Q-P)
                     =-2(x/2-Y_x)w+2Y_yu<0 .
\]
This contradicts $YQ=d$. In particular **no equality case** $Y_x=0$ or $\delta=p$ evades the exclusion.

## 3. One-slot pairs and the ordinary account

Use the full active polygon with all cut endpoints inserted, as in F1 §§1–2. The only changes from 2043 occur at a jump joining two forks or on a seam next to such a jump. The side witnesses are still the two bounding diameters and the cut partners; the sides of each insertion are unchanged in the matching restriction. At an empty jump, the midpoint witness for exposing a selected junction must cover all the exceptional mates of its two supports. For either support these mates see the other support within $d$ by the missing leg and the continued scan, so the same squared midpoint comparison works also for **four** exceptional mates. Opposite junctions cannot both be selected by the same separation and sign tests. The reciprocal placements use only crossings with both bounding diameters, and cannot straddle a seam. The internal lists use the scans from the facing ends of the mate blocks.

Here are the details of the polygon slot exception. From $Q$ looking through its mate $U$ toward $T'$, a first $d$-target $M_0$ outside the right jump must be the first cut neighbor on the left or $T'$ itself when vacant. From the cut neighbor's reverse scan one must pass $P$, so $PM_0=1$. At $T'$ the same is true since $T$ is the facing mate for this scan in **both** forms. Thus $P\to Q$ counts the pair. No farther target is possible: this first neighbor cannot be a unit partner of $Q$, by the cut contact restriction or $T'Q<1$. There is no second slot on a neighboring fork:

* If $M_0$ is a cut neighbor, the only possible active polygon neighbors of $M_0$ there are $U$ and $T'$. Neither is a unit partner of $Q$.
* If $M_0=T'$, the preceding active on its side is $W$ in the opposed form. Then $WQ<T'Q$ by scanning from $Q$ beyond its mate $U$ past $T'$. In the parallel form, the preceding polygon site, if active, is likewise beyond $T'$ in this scan. The next neighbor is $U$, at diameter from $Q$.
* In particular in the opposed form even if $PT'=1$ makes **both** $QT'=d$ and $PW=d$ possible, these are two different pairs. The far-leaf pair $QW$ is strictly below $d$ by (2) and the same scan.

The other leaf exceptions follow by reflection. This proves exactly the F1 one-slot rule. In all other noninternal polygon pairs the forward and reverse tests pay two slots. In particular no passing active use is possible at a fork end of a vacancy: $P$ has only the facing $T'$ as an active unit candidate and $T'T=D$; the other flank at $U$ would use $R$, but $RT'<d$, and a cut neighbor of $U$ on the left cannot see $R$ past both $P,Q$ either. These statements concern ordinary slots; the special $P\to Q$ was already reserved.

We next check the debit tests in F1 §4. We use the term **single** there for a site in $E$ with one active unit support, with $E$ and $B$ as in 2043. No active half is charged at either fork end. At a vacant jump $P\to T$ is blocked when good by the clipped arc; $U\to T'$ uses no position at or beyond the right radial step toward $Q$ since $QT',UT'\le d$. The retained comparisons at a jump and the radial and angular comparisons on the two support arcs use its facing matching restriction. In particular neither split end calls for a paired transfer of a junction across to its other ordinary jump.

In the middle test all $B$ sites and all their supports are considered in the **original** set. The following lists the cases where the extra labels matter.

1. Whenever a single at a vacant slot $X\to Y$ is being tested for a $B$ neighbor at distance $d$ supported by a mate of the target $Y$, a possible **nonfacing** such mate is excluded individually by F1 (8). In the displayed orientation, when $Y=U$ take $X=T'$; that comparison uses $T'U\le d$, $T'Q\le d$, the clipped arc at $Q$, and nonadjacency of $Q,T'$. It uses no uniqueness of the mate of $T'$. The reflected argument handles a pivot at either end or in either row.
2. At an empty vacancy with no junction, a mark on a single at $U\to T'$ can use the nonfacing extreme $Q$. The substitutes in F1 (9) are still $T'$ when $PT'=d$, or a tested assignment at $T\to P$. Each is within $d$ of $Q$ by (2) or nonadjacency of the supports $Q,T$, respectively. The tests are separate: first exclude the extra **support** from item 1, then use the substitute to exclude the extra **extreme** at the other fork. Both work even with pivots at both ends.
3. With a selected empty-jump junction, the same-support exclusion and arc-product comparisons of F1 §4 use the retained supports and the facing radial steps. The requirement of a facing support at an assigned single follows by testing its opposite facing mate, not by assuming uniqueness of all mates. Forcing the second support by another target uses item 1. When both legs are at $d$ and the junction itself is marked, §2 gives both facing extremes. Thus the two-support test and the flank exclusion in [2000 §§5–6](../high-deficit-pure-matching-cuts-2000/theorem.md) use exactly the required labels.
4. On a retained jump a selected junction has at most one $d$-neighbor in $B$ per facing opposite support by the two-arc product; the strict radial comparison F1 (4) involves just those two supports. If such a neighbor supplies an obligation, M §§6–7 use only this jump, including the coincident-cut-endpoint case. At a regular neighbor of any fork the grouped ends are handled as in 2043 §3: they require just a simultaneous choice of the facing leaf at each neighboring fork. Those two choices are at distinct components.

For the possible double debit of a single on the pivot $U$, the tests are $U\to T'$ and $U\to V$ at the two arms. If either **target** is also a pivot, first exclude its extra mate by item 1. If both are pivots perform both exclusions independently. In the three-target test at that single, $TV,RT'\le d$ exclude either active target being middle. The only remaining possible supports of a $B$ neighbor at distance $d$ are therefore $T,R$, excluded exactly as in the last paragraph of F1 §4: the good side forces the junction with the facing leaf, the retained bad side uses crossing, and the empty charged side excludes the support in the no-junction or absent-opposite-junction test. On a fork leaf there is only one ordinary slot. Ordinary components use 2043 §3 unchanged. This accounts for degree losses among all ordinary slots.

## 4. Simultaneous seam bills

In the doubled ledger the seam allowance is two if its leaf junction is not selected and zero otherwise. In the former case each leaf mark is paid by its own unused seam slot by §2, as in F1 §5. In the latter case the compression F1 (12) at this pivot is unchanged: the selected seam junction is strictly inside the unit disks about all other inactive sites, so it sees each selected position on the pivot arc within $d$. The projection is strictly between the two leaves, including the $\delta=p$ boundary. Thus for a seam assignment $M_0$ at $P\to Q$, every selected position on the pivot arc has distance **strictly less** than $d$ to $M_0$. The four cases of the F1 seam payment now apply with the following checks.

* For a single $M_0$ at $P\to Q$ the third target $Q$ has only the mate $U$, so compression gives one degree unit as before. If $P\to T$ also charges it, $T$ might now be a pivot. Its extra support $W$ is excluded by §3 item 1 for this latter slot. In the remaining middle test at $M_0$, use $T'Q,UT\le d$ ($P\to T$ is bad), leaving only $T',U$ as possible supports. The ordinary debit test excludes $T'$ and compression excludes $U$. This gives both degree units, and the opposite seam cannot charge the same single as that would require another support.
* At an occupied jump a cut neighbor assignment earns its own unused pivot slot, independently at each end. There is no mark or reciprocal debit there by the F1 §5 argument: no central position on the pivot arc is marked, no marked leaf-supported position can intervene before the cut assignment, and the assignment supplies a unit outer contact. In the parallel form the same singleton cut endpoint could be tested at both ends, but the two savings are the **different** pivot slots into it.
* At a retained vacancy an active or junction assignment earns its opposite spare at that fork end by F1 §5. There is no paired transfer at either fork end and no opposing-support obligation there, by compression. Even when both ends request the spare, these are distinct end inequalities.
* For a seam assignment through a selected junction at an **empty vacancy**, F1 (13) earns one extra doubled unit on that home jump. This argument uses that the requesting end is unused, and, if both legs are at $d$ and the junction is marked, that its facing extremes are the two mates. Both still hold by compression and §2. If there are two such demands, they require the same selected junction, since opposite junctions cannot both be selected. Hence the two facing leaves are on the **same row**, the parallel form with assigned junction $J(T,P)$, and both pivot arcs obey their compression inequalities. There are no ordinary uses ($m=0$) and no active halves here. With $b$ legs at distance $d$ and mark debit $w$, $b\le 2,\ w\le1$. The doubled spare before junction deficit is $8-2(b+1+w)$, at least two unless $b=2,w=1$. In that last case both facing extremes are forced, so every $B$ neighbor at distance $d$ from $J(T,P)$ must be supported by $U$ or $T'$ by M (5) at the marking pin. Both are impossible by their respective compressions. Thus $z_{J(T,P)}=2$, supplying **exactly** the two required extra units.

No third seam can use the shared junction credit. Its only supports are its two facing leaves; an assignment through it on a seam needs a leaf of that seam as support. Every mandatory junction debit remains within its own jump, and no ordinary single credit from a regular component is used in the two-demand case. The remaining one-demand cases at an ordinary neighbor already have the disjointness check of 2043 §3. Thus the seam inequalities hold simultaneously, with no iteration along a chain of forks.

## 5. Conclusion and larger stars

The active counts and the slot weights have not changed. The summation of 2043 §4 gives $\mu(1)+\mu(d)\le2n-\ell$ for all one- and two-edge components under the stated assumptions.

For longer stars apply the local [pruning argument of 2043](../high-deficit-separated-diameter-stars-2043/pruning.md). Strict angular convexity on each fan removes no units and at most two $d$-pairs per star with at least three leaves, regardless of its neighbors. The remaining set has the same $\ell$, the same unit count above its smaller order, and third distance $d'\le d$ with $1-(d')^2\ge p$. **Use the present theorem for two-edge stars** on that set: if $d'<d$ there are no surviving pairs at $d$, and otherwise they are exactly the new third-rank pairs. The same subtraction yields (1). $\square$

Run `python3 -IB verify.py` against [replay.txt](replay.txt). The diagnostic checks the one-slot bookkeeping on subsets of odd regular polygons as in 2043, now retaining adjacent runs in either orientation, and a separate elementary enclosure of the scalar $G$ term in §2. The polygon subsets do not have a rich unit distance; the slot rule under test does not require it. These are exact arithmetic and combinatorial diagnostics, not a finite reduction, an assertion of realizability of arbitrary ledger cases, or a formal verification.
