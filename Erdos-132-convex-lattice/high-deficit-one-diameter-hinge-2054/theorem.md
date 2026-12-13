# One nonstar diameter component: high deficit with a three-edge path

Let $S$ consist of $n$ distinct planar sites with largest two distinct lengths $D>1$ and $1$. Write $\mu$ for unordered pair multiplicity. Suppose the entire diameter graph consists of

* one path $P-U-Q-V$ of three edges,
* $h-1\ge3$ further pairwise disjoint edges, disjoint from this path,
* any number of isolated vertices.

Call the path the **hinge**. There are $h$ nontrivial components, $h+2$ diameter pairs, and $2h+2$ active sites (diameter endpoints). Write $d$ for the third distinct length in decreasing order; it exists. Put
\[
                p=D^2-1,\qquad \delta=1-d^2 .
\]
A **cut** is a unit pair between two inactive sites. Group cuts in pairs of opposite open active gaps as in §1, and let $\ell$ sum the number of connected components minus one in each nonempty group ($0$ in the absence of cuts).

**Theorem.** If $\delta\ge p$ and $\mu(1)>n$, then
\[
                       \mu(1)+\mu(d)\le 2n-\ell .                \tag{1}
\]
In particular $\mu(d)\le n-1-\ell$. Thus for $\delta\ge p$ there are always at least two distinct lengths of multiplicity at most $n$ in this class, including the diameter. Arbitrary cuts and unit contacts of active sites are allowed.

Here and in the [geometry appendix](geometry.md) and [diagonal appendix](equal.md), use the following local proofs:

* **Base**: [2000](../high-deficit-pure-matching-cuts-2000/theorem.md);
* **M**: [2008](../high-deficit-diameter-matching-with-cuts-2008/theorem.md);
* **F1**: [2025](../high-deficit-single-fan-diameter-2025/theorem.md), including its [angle guards](../high-deficit-single-fan-diameter-2025/angles.md);
* the restriction convention of [2043 §1](../high-deficit-separated-diameter-stars-2043/theorem.md).

The hinge is **not** a star; in particular the [star-forest conclusion](../high-deficit-adjacent-diameter-stars-2046/theorem.md) does not apply. The new diagonal $PV$ can be either of the two counted lengths. Its charge will require two inward slots with different geometry from the two outer slots. The proof below is only for one such path and otherwise isolated edges, not all diameter forests or unrestricted sets.

## 1. The active diagram

The active sites $A$ are strict hull vertices by the diameter disks. Disjoint diameters cross strictly by diagonal sums. Since $PU,QV$ cross, and every other component has to cross all of $PU,QU,QV$, the cyclic order up to reversal is
\[
                T,\ P,\ Q,\ R,\ldots,\ T',\ U,\ V,\ R',\ldots,
                   \qquad TT'=RR'=D .                         \tag{2}
\]
Indeed all other edges must run from the open $Q$-to-$U$ chain avoiding $P,V$ to the opposite open $V$-to-$P$ chain, and cross one another. The two seams $PQ,UV$ are internal to this one component. More precisely, there are $h$ ordinary jumps between successive components. The two at the hinge are $TT',PU$ on the left and $QV,RR'$ on the right; each jump has the opposite gaps of its two facing diameters. The seams are not ordinary jumps. All cut pairs cross every diameter by the half-lens argument of Base §1; thus they join the two open gaps of an ordinary jump, never a seam. The same holds for any reciprocal pair of §2. Reflection throughout the proof interchanges
\[
                       P,V;\quad Q,U;\quad T,R';\quad T',R .
\]

Retain one of $PU,QU,QV$ and the $h-1$ ordinary edges, first considering their active vertices alone. The two normal-sum inequalities of [1926](../diameter-matching-circumradius-barrier-1926/theorem.md), as explained in 2043 §1, give
\[
  D\cos(\pi/(2h))\le1,\quad D\cos(\pi/h)\le d,\qquad
  D<1.084,\quad d\ge D/\sqrt2,\quad D^2<1+d^2 .
\]
Here the two-step cross lengths are strictly below one by the strict diameter scan of [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md); hence $d$ exists in the full set and the argument does not need simultaneous rank preservation. In the full active polygon the same scan decreases strictly on either side away from a mate block. Thus sides and two-step chords are at most $d$; in particular
\[
   x=PQ<d,\quad y=UV<d,\quad
   TQ,PR,T'Q,UR,TV,PR'\le d.                                  \tag{3}
\]
For strictness at $PQ$ scan at $P$ from $U$ past at least two intervening vertices toward $Q$; reflect at $V$. For $T'Q,UR,TV,PR'$ scan respectively at $T',R,T,R'$ past $P,V,U,Q$. Thus the only active unit pairs are ordinary legs, namely $UT,PT'$ on the left, $VR,QR'$ on the right and as in M elsewhere, together with possibly $PV$.

Use $F=S\setminus A$, $K$ the intersection of closed unit disks at $A$, $C_W$ the arc supported by $W$, $J=J(P,Q)$ and $J'=J(U,V)$ the seam junctions. A selected arc position means a point of $F$ there. [Geometry §1](geometry.md) proves directly, before any deletion, that all centers have positive arcs, only consecutive centers can both be tight and at most two can be tight, and that $J,J'$ are strict interior points of their hinge triangles and never both selected. Each covers the set by its unit disk and if selected has just its two named unit partners. Write
\[
     \sigma=\mathbf1_{J\in S}+\mathbf1_{J'\in S}\le1,\quad
     u=\mathbf1_{PV=1},\quad \chi=\mathbf1_{PV=d},\quad r=u+\chi .
\]

For a **matching restriction** keep $F$ and one of $PU,QU,QV$, removing the two other hinge vertices. The unit distance survives: at most $|F|+1$ unit contacts to $F$ are lost (the two removed centers have at most one feasible common junction), and at most four active unit contacts are lost by the scan. This is less than $n$; we assume $\mu(1)>n$ from now on. We do **not** assert richness in a restriction. The new third distance $d'\le d$ has $1-(d')^2\ge p$. As in 2043 §1, any retained $d$ pair gives $d'=d$; common-support exclusions at distances at least $d$ use [1963, Theorem 1(3)](../matching-junction-locality-1963/theorem.md) already at threshold $d'$. Exteriority and separation in its Theorem 2 use missing legs of length at most $d'$. The consecutive-full-jump exclusion of 1926 applies to three tight centers in the intersection at **any** radius in $[d',1]$, in particular $d$. A facing ordinary jump is kept with its own boundary vertices and cut lists, retaining $PU$ on the left, $QV$ on the right. Its full-set junctions persist by feasibility and uniqueness of the transition between positive neighboring arcs. Counts, marks, slots and classes always refer to the full set, never to a deletion.

## 2. The four seam slots and the count

Use $C$ for cut sites, $E$ for other sites of $F$ having a unit partner, and $I$ for sites of $F$ with none. Put $c=|C|,e=|E|,i=|I|$, $B=C\cup E$, $\mathcal H=A\cup C$. A site of $I$ sees every site within $d$; one of $E$ sees every site in $F$ within $d$. The latter is a single on one active support or a junction.

For an ordinary jump **empty** means neither cross leg unit, **retained** at least one unit, **full** both unit. As in M §1 the opposite open cut lists are either both nonempty (occupied, necessarily empty in the leg terminology) or both void (vacant). The strict-exposure and crossing arguments apply: at a cut site only the opposite facing active contacts of M (3) are possible since its unit edge crosses every disjoint diameter and cut. In particular an extra active beyond the facing one is blocked by the intervening diameter. The cut staircase counts its endpoints minus its components in edges. At an empty jump the two junctions are exterior, separated by more than one by 1963 in the facing restriction, and visible for the full set by the arc-midpoint test of Base §2. For example the extra exceptional mate $Q$ at the $T',U$ junction has $QU=D,\ QT'\le d$, sufficient by $D^2+d^2\le2$; reflect at the right arm. Thus any selected junction at an occupied jump is a cut site. At a retained jump use M (2) in the facing restriction: the junction is strictly within one of every site of $F$, and at most one of the two opposite junctions can be selected by sign.

Write $v$ for the number of vacant jumps, $a$ for the total missing outer contacts in the occupied ones, $f_{\rm tot}$ for the number of ordinary unit legs, $j$ for ordinary junctions in $E$. We obtain
\[
  n=2h+2+c+e+i,\qquad
  \mu(1)=c+e+3(h-v)-\ell-a+f_{\rm tot}+j+\sigma+u.               \tag{4}
\]

Give every active $W$ two slots $W\to L$, one toward each adjacent vertex of $\mathcal H$ in polygon order. A slot can count a pair $LM=d$ with $WM=1$. Use M §2 and F1 §2 with these details.

1. Every site of $\mathcal H$ is visible (on a disk of radius at most one covering the full set): use $J,J'$ as witnesses at the four hinge vertices, cut partners and the ordinary radial witnesses elsewhere. Every side is at most $d$. The external-pin test of Base §2 uses the ordinary facing diameter or cut witnesses on ordinary sides; witnesses and cross distances there are at most one apart as required. A seam uses a common witness, $U$ for $PQ$ and $Q$ for $UV$, seeing both ends at $D$ and the inactive pin within one, only strengthening the coincident-witness estimate. Thus angles are ordered on the far chain. The $>d$ block and immediate-$d$-neighbor tests of M §2 hold: the active scan at $U$ starts from $P,Q$ and that at $Q$ from $U,V$. A junction in $E$ has consecutive supports in $\mathcal H$, including a seam junction.
2. Capacity is one by strict angular order. At $P$ the rays to unit partners lie between $PT'$ and $PV$, inclusive, by clipping for inactive partners; the neighbor rays in $\mathcal H$ are strictly outside. At $U$ use $UT,UQ$ as bounds for inactive positions, with only $T$ a possible active unit there. If a neighbor ray is $UV$ itself it is beyond $UQ$ on the opposite side from $UT$. Reflect, and use M elsewhere.
3. Each $E$-to-$\mathcal H$ pair at $d$ uses one slot at the support on its flank. For pairs within $\mathcal H$ first count separately the pairs internal to an ordinary jump (across its two closed lists, as in M) and the hinge diagonal $PV$ itself if at $d$. The other pairs use **two** slots except as specified next. At a cut pin reaching past the opposite closed list requires passing a bounding active unit; at an ordinary active pin or going outward from a mate block through an ordinary jump one similarly has to pass a unit bounding vertex. This supplies one slot from each scan.
4. The exception: from $Q$ past $U$ toward $T'$, the first neighbor $M$ of $U$ there can be at $d$ with no intervening unit. It cannot be at one from $Q$ by the allowed contacts. The reverse test requires $PM=1$: from a cut site one must pass $P$, or from $T'$ pass $P$ after the mate $T$. It takes only the **outer** slot $P\to Q$. Reflect for $V\to U$. From $P$ through $U$ toward $V$ one first sees $PV$, already accounted for. One can proceed farther only for $PV=1$, when the next target $L$ (first cut or $R'$) at $d$ requires $QL=1$ in reverse. This takes **both** $V\to L$ and the **inward** slot $Q\to P$; reflect for $U\to V$. No farther target can occur. This exhausts the scans through the two seams. In particular inward polygon assignments require $PV=1$.

Assign weight $t_s=+1$ to an $E$-active use, $-1$ to unused and zero otherwise, **except** that each outer slot has $+1$ for any use. Write $z_X=2-\deg_{d,B}(X)$ for $X\in E$, $z=\sum z_X$. By M (5), $z_X\ge0$: three $d$-targets in $B$ are impossible since a unit partner of the middle one sees both others within one. More generally a middle target on the short $d$-arc cannot have a unit partner within one of both other targets. The slot-counted pairs and those inside $E$ together number
\[
                       2h+2+e+\tfrac12(\textstyle\sum t_s-z).
\]
A two-slot polygon pair has two halves, a one-slot polygon pair its extra half in the weight, and the $E$-to-$C$ and $E$-to-$E$ pairs use $B$-degrees at $E$ as in M.

As in M §2 mark, at each pin of $I$, every intermediate $d$-target between its extremes on the short arc of width at most $\pi/2$. No cut site can be marked, and no marked site can be tight at another such pin by M (5). Let $m_A,m_E$ count marks in $A,E$ and $r_0$ reciprocal edges within $I$ (each end marks the other). Pairs at $d$ touching $I$ number at most $2i+m_A+m_E+r_0$. A reciprocal crosses every disjoint pair at least $d$ by the half-lens; thus placements and uniqueness in Base §4 use the same two bounding diameters and cut lists on just one ordinary jump, as in F1 §2. In particular the facing diameter at the hinge already prevents going past its facing endpoint to an extra mate. The internal bounds M (6) apply with total outer losses $\eta$ at contacts below $d$ and $\beta_*$ twice the number of simultaneous steps carrying a reciprocal; the two scans at a cut still stop at the first sites outside the contact interval, and at the hinge the outward scan starts at the facing mate. For vacant jumps let $b,f,j_*$ be their numbers of legs at $d$, at one, and selected junctions. Set $\lambda=2-f-b$ locally. Hence
\[
\begin{split}
 \mu(d)\le{}&c-(h-v)+a+2h+2+e+2i+\sum_{\rm vac} b+\chi\\
      &+m_A+m_E+r_0-\eta-\beta_*+\tfrac12(\textstyle\sum t_s-z).  \tag{5}
\end{split}
\]
The ordinary jumps will obey M (8) after grouping, with the ordinary half-marks, marked singles, marked junctions and reciprocal costs as in F1. Their doubled targets are $0$ at an occupied jump and $2(\lambda-j_*)$ at a vacancy. We charge the two possible leaf marks entirely on the outer slots. The remaining target for the four seam slots, in doubled units and net of assigned credits, is
\[
              (2-\sigma)+(2-\sigma-2r)=4-2\sigma-2r .           \tag{6}
\]
We prove the first bound for the two outer slots including leaf marks, the second for the two inward slots. Extra ordinary savings used at a seam must be beyond the ordinary target.

## 3. Ordinary transfers at the hinge

We detail the local hypotheses of F1 §§3–4 since neither pivot now has two ordinary arms.

**Marks.** A pivot such as $U$ cannot be marked: by M (5) both extremes would have distances $>d$ to **both** $P,Q$. Besides $U$ itself only $V$ and possibly $J$ qualify by (3) and support order. But $J$ lies strictly inside triangle $PQU$ and is never tight at a pin in $I$. Thus there cannot be two distinct extremes. For a marked $P$, the usual three-point test precludes any inactive unit partner. Also $PT'<1$ by F1 Guard A. Indeed if $PT'=1$, the retained comparison and radial step force the left extreme $T$ with $UT=1$. The other extreme beyond $UP$ toward $Q$ must be $Q$: $U$ has no further active unit toward that side, and positions of $C_U$ on that side are central and strict at the pin by the two radial steps along $UP,UQ$. This is Guard A with $L=Q$, $TQ,T'Q\le d$. Thus the only possible unit partner of a marked $P$ is $V$, which cannot supply $P\to Q$ since $VQ=D$.

At any pin of $I$ all radial steps along diameters are strictly within $d$, even the clipped ones. The entire central interval between two steps is strict by the short-arc cut of a unit circle. Hence marked ordinary singles at $U$ can occur only beyond $UP$ toward $UT$, and at $P$ only on its clipped ordinary side. They belong to empty jumps by M (2), only at the farthest selected point on the corresponding half or wing. They insert on the facing side by crossing the disjoint diameters and by the tilt direction as in F1 §3; a mark before the first cut lies between that cut and the facing vertex. Neither seam junction can be marked. At a marked ordinary junction with both legs at $d$, the two ordinary mates are the extremes: the only extra possibility on the left is $Q$ for $J(T',U)$, excluded by F1 Guard B using just $T,T',P,U,Q$, the active order and (3). Reflect on the right. At ordinary mate pairs the two active marks cannot coexist, using both incident jumps and the full-jump radius exclusion in a matching restriction retaining those jumps. The strict choices and full-jump payment of M §3 use exactly these neighbors. Such a restriction exists even next to the hinge, since the ordinary components on its two sides are distinct.

**Occupied and empty-vacant payments.** At the left end use $P,U$ as the facing pair. The unit rays occupy subsets of the corresponding cones in F1 except for the extra active candidate $V$ of $P$, which is a polygon vertex. In an occupied left jump it can supply the ordinary slot $P\to L$ only in the paired case of §2: $L$ would be a cut site on the $TP$ side with $VL=d$. From $L$ its opposite cut list is in $T'U$, so to reach $V$ it must pass $U$ with $UL=1$; the pair then uses $U\to V$ and $P\to L$ with zero weights. In this case the mark blocking proof is still the active-candidate case of F1 §4: the candidate $V$ is a polygon vertex, and a marked single supported by $U$ sees it within $d$. The reciprocal outer losses and the inner-side blocking for inactive candidates use the same side witnesses as F1. Thus the occupied target holds; in the paired case just described no positive debit was added.

For an empty vacancy, there is no such active passing use. The bad-slot and tilt tests of M (9) apply on the facing restrictions. In particular $P\to T$ can never use $J$: a good assignment has the wrong tilt for this clipped arc, and otherwise $TJ<TU\le d$ by (G1). Nor can $U\to T'$ use $J'$, by reflected (G1) and $T'Q\le d$. A bad $U\to T'$ position is strictly on the left wing by (9) of M. In the three-target test at an assigned single with target $U$ the extra support $Q$ is excluded by [geometry §3](geometry.md) (F1 (8)). In the marked single test on $C_U$ the extra extreme $Q$ is handled by F1 (9): the two tests use $T'$ or an opposing assignment on $C_T$, both within $d$ of $Q$ by (3) or support nonadjacency. Thus F1 §4, (10) applies: at $b=1,m=2$ without a junction the charged marked single excludes any neighbor supported by the opposite mate of its target; with a junction the radial comparison to the facing mate and that junction forces any neighbor of an assigned single to have support by the owner's facing mate, and the two-$d$-leg mark test uses Guard B just verified. The number $m$ here counts used slots. All ordinary active marks at $P,U$ are omitted, not charged again on this end.

**Retained ends.** Use F1 (11), i.e. M (10), with ordinary single debits and with $\iota=1$ at an end if the retained junction has a $B$ neighbor at $d$ supported by the corresponding opposite vertex, zero otherwise. The junction spends its own deficit at home. Singles with leg at least $d$ spend one of their own units by the third-target, arc-product and crossing tests of M §5, with the extra mate at $U$ excluded as above. Legs below $d$ use $\lambda$. These comparisons take place in the restriction retaining $PU$; if a radial step was clipped it is used for disk comparison, not as a selected position. At the hinge end there is no charge of an active half and no ordinary junction supplying the neighboring ordinary slot, by (G1) and tilt as just proved. There is no active use at $U\to T'$: the only active unit candidate $T$ sees $T'$ at $D$. The **new** active use at $P\to T$ via $V$ has $UT=PV=1,\ TV=d$ by §2; in [geometry §4](geometry.md) the unused $U\to T'$ pays any $\iota=1$. Otherwise the extra unused-slot test of M §§6–7 is the same one-jump test as F1 §4, using the facing restriction with both populated arcs and accounting also for a coincident cut endpoint. The only possible junctions on the neighboring seams at the hinge end, $J$ and $J'$, were already excluded from these assignments. Here and below $J,J'$ denote seam junctions, not the junctions of the ordinary jump itself.

At every regular mate pair the two incident ordinary jumps and their junctions, active choices and contact lists are retained together. The paired-end transfer of M §6 and active and degree tests of F1 §4 apply there. To specify why the extra mates cause no change: a slot looking to $U$ from $T'$ uses F1 (8) against any extra support $Q$; a pair looking through the mate block to a further vertex cannot pass its two consecutive mates in reverse as a single flanking unit. The exceptional $T'Q=d$ itself uses $P\to Q$ only, not a regular slot. The ordinary pair passing through $T,T'$ still uses the two slots of that pair by §2. No debit outside the regular pair results from the paired-end ledger. For a double charge on a single at a regular vertex use F1 §4 or M §8, with that same elimination (8) if one of its targets is $U$. Reflect on the right. Each hinge vertex has only one ordinary slot; no charged active half at its facing mate can require an additional single debit there.

These checks prove the ordinary targets of §2. We next identify any saved units over those targets and specify every shared use of $z_X$.

## 4. Outer payments

We show that the residual at $P\to Q$, including twice the mark indicator at $P$, is at most $1-\mathbf1_{J\in S}$. Reflect at $V\to U$ for the other bound.

If $J$ is absent this follows from the unused slot when $P$ is marked (§3). Otherwise $P$ is not marked and the only need is one unit for an assignment $M$ with $PM=1,\ QM=d$. The active candidate $V$ does not qualify. We give the F1 §5 payment with its additional support check.

* For a selected $Z$ on $C_U$, (G3) gives the strict F1 (12) comparison $ZM<ZJ\le d$. Indeed in the coordinates of (G3) the first coordinate of $M$ is $\delta/(2x)>0$, its second is positive by clipping or active order; $PM$ points strictly between the positive horizontal and $PJ$. The ray $PZ$ points right with nonpositive slope. Thus $0<\angle ZPM<\angle ZPJ<\pi$, also for $v=0$ in (G3). This also gives $ZT'<ZJ$ if $PT'=1$ by $T'Q\le d$.
* For $M$ an $E$ single, two $B$ neighbors at $d$ together with $Q$ would force one supported by $U$ or $V$, impossible by the preceding comparison and (G4). Take one unit of $z_M$. If $P\to T$ also charges $M$, it does so at a bad slot for at most one unit. Then a $B$ neighbor at $d$ would have to be middle among $T,Q$ and itself by M (5) at $T',U$, since $T'Q,UT\le d$. Its support must therefore be $T',U$ or $V$. The last two are excluded as above. The first is excluded by the ordinary bad-slot tests of F1 §5: either the retained $d$-leg crossing exclusion, the empty no-junction $b=1,m=2$ exclusion, or the empty junction case requiring support by $U$ and hence the absent opposite junction. Thus $z_M=2$ for the two debits.
* In an occupied left jump $M$ may be the first cut neighbor of $U$. The unused slot $U\to M$ gives the required spare: its inactive uses are excluded by the strict comparison with $J$, and a use via the active $T$ would require $UT=1$, impossible at an occupied jump. No mark is charged there: all selected $C_U$ positions are central and an inserted marked single on $C_P$ between $M$ and $U$ would be strictly between $PM$ and $PJ$ by clipping, giving distance strictly between $d$ and one from $Q$. No reciprocal end placement is possible because $PM=1$. This is one actual spare over the occupied target.
* Otherwise the nonsingle choices are the active $T'$ or $J(T,P)\in E$, both at a vacancy. The only selected positions on $C_P$ are $J$ and possibly $M$ by the same intervening-distance test, with $M$ at its outer bound or junction. Both ordinary slots of this end are unused: at $P\to T$ the position $J$ fails by §3, $TM$ is $D$ or one, and the active option via $V$ is incompatible with $J$ by geometry §4. At $U\to T'$ centrality rules out a bad slot, the comparison with $T'$ above rules out a good one, and there is no active use. No ordinary half is charged there. Thus on a retained end the two unused slots give at least one spare even with $\iota=1$.
* In the remaining **empty vacancy** $M=J(T,P)$ the strengthened F1 (13) applies: there is no mark on an ordinary single at the hinge end, no active half there, and $M$ has no $B$ neighbor at $d$ supported by $U$. Its other possible support for such a neighbor when marked is $T'$ (the two extremes then are $T',U$ since $P,T$ have unique mates). The opposite-end availability proof is recorded below.

For use here and again at an inward junction, here is the common **spare-unit test** for an empty vacancy with a selected junction $M$ on one side, both slots unused at the hinge end and no ordinary single mark there. Require that $M$ has no $B$ neighbor at $d$ supported by the opposite hinge vertex, and that for $b=2$ a marked $M$ has the two facing mates as extremes. As in F1 (13), $j_*=1$, $\rho=0$ (a selected exterior junction's two contacts preclude a reciprocal by crossing), $m\le1$ at the regular end, and the ordinary mark cost $w\le1$. Need
\[
                      8-2m+z_*-2(b+1+w)\ge1 .                 \tag{7}
\]
The ordinary $m$ assignments already give $z_*\ge m$. Thus $b\le1$ suffices. For $b=2$, if $M$ is unmarked there is at most the one regular active half; if that half and the slot are both present the used single gives **two** units, since its mate has no inactive unit partner. If $M$ is marked, the two extremes force its neighbors in $B$ at $d$ onto their supports by M (5), at most one apiece. The hinge one is excluded by hypothesis and the regular one by Base (13) when $m=1$. Thus $z_M\ge1+m$ and $z_*\ge1+2m$. This proves (7) in every case. The underlying regular usage is exactly F1 §5: if the selected junction is at $T,P$ the only possible other-end slot is $T\to P$ and the only possible active half there is $T'$; reverse the sides for a junction on the other side. In particular the extra unit comes from the **home** jump, not a second use of its junction deficit.

## 5. Inward payments

The two inward weights including credits must sum to at most $2-\sigma-2r$. We analyze $Q\to P$; reflection is always available. A selected single $X\in E$ there has $QX=1,\ PX=d$. An inward polygon use has weight zero; there is **no** exceptional $+1$ for such a use.

### $PV<d$

If $\sigma=0$ no credits are needed. Otherwise assume $J$ is selected. It suffices to make $Q\to P$ nonpositive. Any use is by a central $E$ single $X$ by the scan and geometry §2. Every $B$ neighbor $Z$ of $X$ at $d$ must be supported by $V$: common support $Q$ is excluded by 1963, and otherwise if $ZV,ZQ\le d$ the radial position $X(\beta)$ is strictly in its disk and $J$ is weakly in it, putting $X$ strictly inside. If two such neighbors existed, the middle test with third target $P$ forces one supported by $U$, hence the absent $J'$. Thus $z_X\ge1$.

### $PV=d$

By the [diagonal appendix](equal.md), each inward use is a central $E$ single which can supply one degree unit. The target is $-\sigma$. An unused inward slot gives $-1$. If both are used and $J$ is selected, the appendix gives **two free units** at $X$, including exclusion of a simultaneous ordinary use at $Q\to R$. Reflect when $J'$ is selected.

### $PV=1$

First we make each used inward slot nonpositive.

* A polygon assignment already has weight zero. For a single $X\in E$ its direction has $\theta>\beta$ by geometry §2. The junction $J'$ is absent by reflected (G3), since otherwise no selected $C_Q$ position would be possible. Therefore every selected position on $C_U$ is beyond $UP$, i.e. $\phi>\alpha$. But $XZ(\alpha)<d$ by $XU\le d,\ XP=d$; now (G2) excludes any neighbor supported by $U$ at $d$. The three-target test with $P$ gives $z_X\ge1$.
* A junction assignment is necessarily $X=J(Q,R)\in E$ in a right vacancy. By geometry §4, $C_V$ is unpopulated and both ordinary slots at $Q,V$ are unused. There is no ordinary single mark at this end since only $J,X$ are possible at $Q$. If retained, these two unused slots give at least one spare in F1 (11) even with $\iota=1$. If empty, apply (7) with the regular pair $R,R'$: no neighbor of $X$ is supported by $V$, and for $b=2$ the facing extremes at a marked $X$ are given by Guard B (§3). This gives the required one spare, without charging $X$ twice.

If $J$ is selected, the opposite inward slot $U\to V$ is **unused**: $C_U$ has no selected position by (G3), and the only active realization via $T$ contradicts selection of $J$ by geometry §4. This additional $-1$ gives the target $-\sigma$. Reflect if $J'$ is selected.

### Joint single debits and disjointness

Consider an inward degree debit at $X$ also charged as an ordinary single at $Q\to R$. Each of these costs at most one, except for the extra payment already handled in the diagonal appendix which excluded that ordinary charge. We show $z_X=2$.

If there is a $B$ neighbor $Z$ at $d$, then in the three targets $P,R,Z$ at $X$ neither $P$ nor $R$ can be middle by M (5) with $U,R'$ respectively ($UR,PR'\le d$). Thus $Z$ needs support by $U$ or $R'$. For $PV<d$ a charged $X$ requires $J$, so $Z$ would have to be supported by $V$ and cannot be supported also by $U$. For $PV=d$, support by $U$ would require $Z=J'$ by the diagonal appendix. But the ordinary slot is then good, $VR=1$, since $X$ is central. This gives $VZ=VR=1,\ VP=d$, contradicting a middle $Z$ by (5). For $PV=1$ support by $U$ was already excluded.

For support by $R'$, when $PV\le d$ the ordinary slot is good and the good-side comparison M §5 forces $Z=J(R',V)$, again impossible for a middle $Z$ by $VR=VZ=1,\ VP\le d$. When $PV=1$, $\theta>\beta$ makes this ordinary slot bad by M (9). If charged, the retained crossing exclusion, empty $b=1,m=2$ neighbor exclusion or selected-junction radial test of §3 rules out this $R'$ support. In the last case the debit requires $J(Q,R)$ and support also by $V$, forcing the absent opposite junction. Thus there is no such $Z$.

Only one hinge support belongs to any single; §4 and this paragraph exhaust its possible double charge beyond the ordinary rules. An ordinary junction keeps its deficit at home. On the left, an extra ordinary spare can be requested by $P\to Q$ only with $J$ selected, and by $U\to V$ only at $PV=1$ with an inward junction on $C_U$. These exclude one another by (G3). Reverse on the right. The two home jumps are distinct and registered at separate ends; paired-end transfers at a regular pair do not use a spare at a hinge end. The zero weight of each paired inward polygon assignment was counted only as its own weight, not again as an unused slot. This proves (6) with no repeated credits.

## 6. Conclusion

With the ordinary and seam targets, (5) reduces to
\[
 \mu(d)\le c-(h-v)+a+2h+2+e+2i+\chi
              +2v-f_{\rm tot}-j+2-\sigma-r .
\]
Adding (4) and using $\chi+u=r$ gives (1). Since the diameter occurs $h+2<n$ times, the two-rare-length conclusion follows also when $\mu(1)\le n$. $\square$

Three rational ten-site examples exercise all three positions of the hinge diagonal relative to $d$ and one, without requiring unit richness. Run `python3 -IB verify.py` and compare to [replay.txt](replay.txt). These are exact arithmetic and local-account diagnostics, not a geometric enumeration, a realization assertion for all sign masks, formal verification, external review or a priority claim.
