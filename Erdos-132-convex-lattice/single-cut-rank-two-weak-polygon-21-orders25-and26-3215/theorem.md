# The rank-two single-cut weak polygon at orders 25 and 26 (3215)

Normalize the largest three distances of a finite planar set $S$ to $D>1>d$, and let $m$ and $\ell$ be its smallest and second-smallest lengths. A distance is rare if at most $n=|S|$ original pairs attain it. The original actives $A$ are endpoints of diameter pairs; a cut is an actual unit pair of diameter isolates. Let $C$ be the set of cut endpoints and $H$ the original polygon on $A\cup C$.

**Theorem.** Let $n=25$ or $26$, $m\ge\sqrt{D^2-1/4}-\sqrt3/2$, and $|A|+|C|=21$. Suppose there is exactly one original cut, some genuine diameter-component jump is vacant, and there are at least three edge-bearing diameter components, one containing a retained path on at least eight vertices. Retention suppresses strictly intermediate original fan leaves only in the description of those components. If every active–active side of $H$ has length $m$ or $\ell$, then $S$ has two distinct rare distances.

This does not assume any result for multiple matching cuts, shared cuts, rank-three active sides, or the unrestricted conjecture. The single-cut premises and the original occupied-arm status below are proved directly, not taken from batch 3214.

## 1. Original normalization, the occupied strip and its arms

Suppose failure. The original diameter forest and $\delta<p$ are from [2199][forest], where $p=D^2-1$ and $\delta=1-d^2$. Each non-diameter length is rich. [3200][population] supplies exactly twelve actual lengths, no selected seam, $h+q\le8$, and requires 22 active-or-cut sites for equality with cuts. Thus $h\le6$ since there is one occupied jump, $q=1$. At $n=25$ it gives $a-h\le14$. Here $a=|A|=19,c=|C|=2$. Put $F=S\setminus(A\cup C)$ and $s=|F|=n-21$. Since $s\le5$, [3202][smalloutside] excludes $\delta\le2p/3$. Its local two-junction comparison (allowing missing legs) also gives at most one actual ordinary double per vacancy, so $j\le h-1$ for the number of doubles.

We use the original diameter word [1960][cuts], [1964][word]. Write $\beta$ for the number of multiedge components, $u$ for the number of suppressed original leaves, $b$ for the number of missing real active switches or vacant crossed legs, $i$ for the number of unsupported isolates (pins), and $w$ for the missing actual cut arms. The one cut gives one cut component. The exact original unit ledger reads
\[
                 1\le\mu(1)-n=j+1-\beta-u-b-w-i.                 \tag{1}
\]
In particular before estimating $w$ we have $b\le h-2\le4$, so at least one of the $R-3\ge5$ actual original switch positions in the long retained path is marked. Suppression shortens only a run of one-coordinate advances, not its interfaces.

Apply [2444 §1][arc] to the original $H$. The two open arcs of the sole cut have nine and ten vertices. Each original interior chord of the ten-site long arc is low and strictly increases upon enlarging its index interval. A length from one boundary cut endpoint strictly increases in the same way: the additional far vertex is active, with its actual diameter mate in the opposite open arc. Hence a span-$k$ chord of the long open arc has rank $k$ or $k+1$. Any upper-rank chord forces its full nine-step open chord to equal $d$; extending this chord to either boundary cut endpoint gives a unit arm. If there were no upper-rank chord the open long arc would be a circular chain of equal $m$ sides and equal $\ell$ two-step chords by strict ordered turns. Its half-step $\alpha$ satisfies $18\alpha<2\pi$ and $\sin(9\alpha)>\sin(8\alpha)$, hence $\alpha<\pi/17$. Thus $\ell/m=2\cos\alpha>\sqrt{2+\sqrt3}$, forbidden for a rich minimum by [1319][gap]. The long open chord is consequently $d$, with both long-side genuine arms present.

At any vacancy the two actual bases are active–active sides of $H$ and Ptolemy gives $p\le\ell^2$. Five induced original diameters (three in the long path, one each in two other components) give $p/D^2\le\sin^2(\pi/10)<1/10$ by projective head exchange as in [3207 §2][vacancy]. A genuine mark has fan sides $z_1,z_2\in\{m,\ell\}$ and the local signed identity there is
\[
 p=2z_1z_2v,\quad v=\cos(\arcsin(z_1/(2D))+\arcsin(z_2/(2D)))>1/2 .
\]
An $\ell,\ell$ mark contradicts $p\le\ell^2$. For a mixed mark, with $t=\ell/m\le\sqrt{2+\sqrt3}<2$, sine addition gives $v(1-v^2)\le(t+2+t^{-1})p/(8D^2)<9/160$. Concavity and the two endpoints of $[1/2,97/100]$ give $v>97/100$, and again $p>\ell^2$. Thus the existing true mark has $m,m$ fan sides and
\[
                         p=2m^2-m^4/D^2<2m^2 .                   \tag{2}
\]
Both arms at either one genuine terminal cannot be present: with same-shore sides $a_0,b_0\in[m,1)$ and real crossed arms to the unit cut, the centered chart [3207 §2][vacancy] gives
\[
           p=a_0^2b_0^2/2+2a_0b_0\sqrt{1-a_0^2/4}\sqrt{1-b_0^2/4}.
\]
It is increasing in each variable and equals $2m^2$ at $m,m$, a contradiction. Since each terminal has one present long arm, both short arms are absent, so $w=2$. Moreover $p<D^2/10$ gives $p<1/9$, and $p>m^2$ by (2) and $m<D$, so $m<1/3$. Throughout this proof we therefore have
\[
                    \delta/m+m<3m<1<\sqrt3.                     \tag{3}
\]
This strict original support ratio does not require a restriction on the sum $D+d$.

For the occupied strip, write the two terminal diameters as $WR$ and $NS$, and the actual cut as $GZ$, in cyclic advancing order $W,G,N,\ldots,R,Z,S,\ldots$. Reverse shores if needed so the two long arms are $WZ$ and $SG$; then $NZ,RG$ are both absent. The short same-shore crossed leg $NR$ cannot tie at $d$: from $N$ the arm-site $Z$ is low, between its real diameter support $S$ and $R$, so the actual acute flank scan blocks the farther target. Its visibility at the diameter scale follows by extending the covering unit disk at $Z$ along the same radial line; more generally a tight covering unit disk at $T$ with center $U$ gives a tight covering $D$ disk at $T$ with center $T+D(U-T)$ by the triangle inequality. The long crossed leg $WS$ is the actual long-open extremal chord $d$. The strip charges only that leg and the two missing arms, at most three; the cut and its two other arms are unit.

Let $H'=H$ with the (possible) original hidden mate omitted, **only** for naming the retained polygon targets in our disjoint counts. Any cut-to-$H'$ pair outside the strip at $d$ must lie beyond a filled actual arm: the original cut source has consecutive high targets consisting of its partner and its one filled arm, and the acute flank scan allows just the next retained polygon vertex on the corresponding side; the missing-arm side has its first low inside the strip. This is the original singleton-strip and exit comparison in [3207 §4][vacancy], with the opposite two long arms and the true original sources exhibited here. A hidden site, being intermediate within a fan and not a terminal, is not an immediate strip end. The two possible exits contribute at most two. Thus strip and retained exits together cost **at most five**. No pair to a hidden endpoint outside the active–active census was counted in this allowance.

## 2. Exact original topology and active-flank masks

With $w=2$, (1) and $j\le h-1$ give
\[
 \beta+u+b+i\le h-3,\qquad
 j\ge\beta+u+b+i+2,\qquad
 19\ge R+2h+\beta+u-3 .
\]
In particular $h=4,5,6$. If there is only one multiedge component, $19=R+2(h-1)+u$. For $h=6$, the population inequality gives $\beta+u\le2$. For $h=4,5$ the same follows from the unit ledger. Thus at most one original leaf is omitted in the description. With two multiedge components there is no omission, and let $T$ be the other actual path order; with just one put $T=0$. Counting original actives gives $R+T+2(h-\beta)+u=19$. The actual options are
\[
\begin{array}{c|l}
 h &(R,T,u;b\text{ at most})\\ \hline
 4 &(13,0,0;0)\\
 5 &(8,5,0;0),(9,4,0;0),(10,3,0;0),(10,0,1;0),(11,0,0;1)\\
 6 &(8,0,1;1),(8,3,0;1),(9,0,0;2).
\end{array}
\]
All other components are true bare edges. The $h=4$ row is only possible at order 26 from $a-h\le14$ at order 25.

We now bound original active–active $d$ pairs **outside** the strip, by exact finite masks using only original high flags and three local geometric exclusions. Explain each operation in [verify.py](verify.py).

**Original word and missing flags.** Name the long path $P_0,\ldots,P_{R-1}$, and start one half-period of diameter cells with $(P_0,P_1),(P_2,P_1),(P_2,P_3),\ldots$. This is possible by the original diameter word and one global exchange of coordinates. In the sole hidden case, choose each actual interior pivot $P_t$ in turn and insert the real diameter cell to its one extra leaf between the cells to $P_{t-1},P_{t+1}$. The cells of this original fan thus include the intermediate original active letter; neither the old retained switch nor any old retained mark is automatically present. Subsequent bare components can be labeled in their cyclic order without loss. The possible second path is put at every other component position, with both physical orientations of its end leaf relative to the two coordinates. Each consecutive same-component cell changes a single coordinate, switching to the other coordinate at interfaces. A jump advances both; at a half-period close the exchanged next copy gives the last jump as well. These are all original possibilities by the ordered cells of [1960][cuts], [1964][word]. The active-only cyclic order is the concatenation of the two coordinate lists with first occurrences retained (both include the original hidden leaf where present).

Pick each of the $h$ physical jumps as occupied. The only possible active unit flags are the fourth original corners at adjacent unlike single advances and both crossed legs at each **vacant** jump. At the occupied jump neither crossed leg is a unit (cut crossing), so no missing-flag debit is taken there. Choose every set of exactly $b$ missing flags, with all other eligible flags marked. No other candidate graph has been assumed. In particular actual hidden-side switched marks are obtained by that literal diameter word, not by reinserting a site in a retained unit ledger.

**Actual flank reduction.** Use the original diameter-scale angular comparison [1899][scan], [2594 §§2–3][bracket]. Its scale conditions hold, since $D^2=1+p<10/9$, $d^2=1-\delta>8/9$, and original actives have covering diameter disks at true mates. At any original active the genuine high block is its diameter neighbors plus at most the unit flag on either end; every original active-to-active $d$ target must be the immediately adjacent flank just outside the high block. Test this at both endpoints in the original active-only polygon (thus retaining the hidden vertex in these scans). For a candidate $XY=d$ with inward flank $XU=1$, the induced strict diagonal comparison $YV+1>D+d$ holds for each original mate $V$ of $U$; see [2594 §3][bracket] or the local statement of [2680 §1][turn]. Here $Y$ is the immediate opposite polygon neighbor of $U$, never a mate of $U$ because an active side is low. Thus if $D+d\le2$ every required $YV$ must be an actual high pair, and if $D+d>2$ it must be an actual diameter. Use this at each inward unit flag, and remove both possible occupied crossed legs from the active count because they were already considered by the strip.

**Explicit low-sum exclusions.** When $D+d\le2$, remove exactly these three families of candidates (it suffices to remove them, not to prove no other exclusion exists).
1. At a true bare cell bracketed by two full real vacancies, apply the reciprocal trapezoid comparison of [2672 §2][bareturn] to the two actual crossed exterior shortcuts. Its proof is on the three specified terminal diameters and four present unit legs, with ordinary sides below one. The code recognizes both pairs by taking opposite coordinates in the preceding and following actual cells, regardless of what their components contain.
2. For a full real vacancy followed, in either direction, by three consecutive diameter cells with two unlike single advances and their actual marked switch, use [2680 §2][turn]'s true terminal comparison. The original exterior target is the vertex on the terminal leaf's shore in the exterior cell; the other candidate endpoint is the last path site's opposite-coordinate letter in the third same-component cell. The code uses the leaf coordinate that advances first, the actual fourth site furnishing the unit mark, and the exact corresponding exterior coordinate. This is the specified four-cell chart, also when the fourth site is the hidden leaf.
3. For five consecutive diameter cells with four alternating single advances and **all three** actual original marks, use the five-step comparison of [2680 §2][turn]. The checked path has six actual sites and the three chords of span three are directly queried in the original mask. It is not applied across a jump or a repeated advance. Its two-step chords are low and at most $d$ by the active side/diameter-word comparison, so the same half-turn hypotheses hold in our low sum. This includes a genuine five-step path with an original hidden endpoint if all conditions hold; it does not substitute a missing marked chord of a retained old path.

These are local chart calculations; their whole-picture count assumptions about numbers of companions, selected doubles or all marks are **not** invoked. They give strict inequality below $d$ using just the displayed real roles and $\delta\le p$, $d\le2-D$. For $D+d>2$ only the preceding strict mate inequality is used. Each mask returns upper bounds on original active $d$ pairs outside the strip, even if no such mask is geometrically realizable. Selecting the upper bound for the real sum sign is safe.

The exact census below shows $b$ as an actual number, not the budget maximum. $L_{\rm AA},H_{\rm AA}$ are the respective upper counts for low and high sum, including all original hidden-active pairs. Each count is the maximum across its listed masks.

| $h$ | $R$ | $T$ | $u$ | $b$ | masks | $L_{\rm AA}$ | $H_{\rm AA}$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
|4|13|0|0|0|4|2|2|
|5|8|5|0|0|40|4|4|
|5|9|4|0|0|40|4|4|
|5|10|0|1|0|40|4|4|
|5|10|3|0|0|40|4|4|
|5|11|0|0|0|5|2|2|
|5|11|0|0|1|80|5|3|
|6|8|0|1|0|36|4|4|
|6|8|0|1|1|540|7|5|
|6|8|3|0|0|60|4|4|
|6|8|3|0|1|900|7|5|
|6|9|0|0|0|6|2|2|
|6|9|0|0|1|96|5|3|
|6|9|0|0|2|720|7|4|

The finite coverage concerns literal original word and sine-chart applicability only. It uses no numerical approximation and no geometric sampling.

## 3. The remaining original pairs

A hidden original leaf $M$ (if present) has its true pivot $O$ and two extreme true mates $A_0,B_0$ of $O$ on the same diameter circle. If an original isolate $X$ sees both $A_0,B_0$ within $d$, its $d$ disk cuts that circle in an interval of angle less than $\pi$: $D>d$, so the projection threshold in the circle's central coordinates is positive. Because $M$ is strictly between the extremes in their short fan interval, $XM<d$. Thus any original isolate tying $M$ is unit to at least one of the two true extremes. The extreme and $M$ are consecutive original sites in that fan row (there is only one suppressed leaf). For each extreme, one unit circle and the $d$ circle about $M$ yield at most one eligible intersection: the original fan exterior comparison [2594 §2][bracket] leaves only the strict inner half-plane at that actual side when tested against the common diameter witness $O$. This charges at most $2u$ for all hidden–isolate pairs, including hidden–cut pairs. It does not charge a hidden-active pair again. No deletion is used to reclassify an original unit mark.

Every vertex of $H'$ has an original tight covering unit disk. The two cut endpoints use each other. For retained active ends at a true seam use the inward virtual junction of its extreme mates, which sees the original set within one by the fan-height comparison [2594 §1][bracket], [2255 §2][arcs]. Otherwise the unit step toward an actual leaf mate serves, by the original leaf-mate visibility calculation [2594 §2][bracket], [3207 §4][vacancy] (this includes true bare endpoints and fork pivots). These are witnesses for the whole original set; the intermediate hidden disk is redundant in the original active lens, not a reset of any marks. Thus each actual supported $F$ source has at most two $d$ contacts into $H'$ by the original acute unit scan [1899][scan], from a genuine unit support. A pin has at most two into the entire original $A\cup C$ by the simultaneous original cap of [3202 §1 item 2][smalloutside], whose ray proof only needs $\delta\le p,D<\sqrt2 d$ and $h\ge3$ ([2169][pin] for active intermediate rays, and an actual unit mate for a cut intermediate ray). In particular no separate allowance is made for both target types. Within $F$ every pair is at most $d$ as there are neither diameters nor cuts; its number of $d$ pairs is at most $s$ by the planar diameter bound [1899][scan] if $d$ occurs, zero otherwise. The default cost for $F$ to $H'$ and within $F$ is therefore $3s$.

This gives the initial full bound $5+\max(L_{\rm AA},H_{\rm AA})+2u+3s$. With the actual population inequality $j+i\le s$ and $j\ge\beta+u+b+i+2$, the only rows in the table where it can exceed $n$ are
\[
   n=26,\quad h=6,\quad
   (R,T,u,b)\in\{(8,0,1,1),(8,3,0,1),(9,0,0,2)\}.
\]
In all three rows $j=5=s$, and there are no singles or pins. All five vacancies have exactly one actual double. The first row is the original long path with one genuinely present intermediate fan leaf and one genuinely missing original active flag; it was covered by 540 actual masks.

We show that in these three rows the default $15$ for $F$ can be replaced by $12$. For clarity the rest of this argument uses **original** $d$ contacts and true unit supports only.

**Local opposite-side condition.** A contact at $d$ between two ordinary doubles requires each to have an actual support on the other's opposite ordinary side. This is the virtual-bracket inequality [2594 §4][bracket] applied to the original ordinary side at a vacancy. Its exterior comparison uses the actual four terminal actives across that jump and the two crossing diameter witnesses, not an absence of bare components. Its interior comparison uses the convex hull of retained actives after removing the supported source's one or two true active supports just for the disk argument: a patch removed at a support contains only vertices within two polygon steps of it, hence within one, and the nonvertex virtual junction is at one from that support or in the four-end quadrilateral on the tested side. The two-step comparison here uses a third original component, independently of stars; active lens membership and the angular order hold at the original scales. At the opposite ordinary side in the present comparison the virtual junction is itself the **actual second double**. No cut vertex belongs to either ordinary side of a genuine vacant jump. This is the local virtual-bracket comparison only, not the closed estimate of [2594][bracket], which has additional multiedge and deficit hypotheses.

Thus a $d$ pair of doubles at distinct jumps requires two distinct shared original terminal centers between the jumps: in one direction a shared center is on the first support side and second opposite side; it cannot also lie on the second support side in the other direction. Since $h\ge4$ the distinct jumps have distinct unordered neighboring component pairs, so their shared centers must come from a single common component. Only a bare component has two shared terminal centers; a $P_3$ can share only its pivot, and a longer retained path shares none. A hidden intermediate mate is not a terminal center. Hence all such double–double pairs lie on the path of five consecutive physical vacancies, in its consecutive edges around bare components. The occupied jump breaks the cycle and is never a wrap edge.

**Two distinct missing legs.** Call a double good when it ties two sites of $H'$ at $d$, bad otherwise. A good double ties both actual outward flanks of its support interval in $H'$ by the original angular scan; it has no cut support or further high flags. For a prospective good–good $d$ pair $X,Y$ at consecutive vacancies around the same bare edge $UV$, the two supports on that bare must be the opposite ends $U,V$, by the opposite-side condition. Take $X$ supported by $U$ and $Y$ by $V$. At the second vacancy let $Q$ be the true next retained active neighbor of $U$ across that jump. This is also the actual next polygon site there: no cut is inserted and no hidden intermediate fan mate occurs at a jump. Goodness gives $XQ=d$; $Q$ lies opposite the selecting shore of $Y$ at the second vacancy, so $YQ<1$. If the specific original crossed leg $VQ$ were marked, then both $Q$ and $Y$ would be unit to $V$ and at $d$ from $X$. For $z=XV\in[m,1]$, (3) and $\delta<\sqrt3-1$ give $z+\delta/z<\sqrt3$ by concavity of $z(\sqrt3-z)$. The common chord of the unit circle about $V$ and the radius-$d$ circle about $X$ would therefore be longer than one, since its midpoint projection from $V$ has length $(z+\delta/z)/2<\sqrt3/2$. This contradicts $YQ<1$. So $VQ$ is one true missing leg. Reversing roles produces another specific true missing leg at the **other** vacant jump. In particular good–good ties cannot occur if $b\le1$, and if $b=2$ at most one consecutive edge can have such a tie, since it requires both missing legs in its own two adjacent vacancies. This argument does not count a hidden polygon target as the good double's true flank. It applies unchanged to the $P_3$ companion row, where adjacency requiring two terminal centers is still only around a bare component.

If $r$ of the five actual doubles are bad, then the $F$ to $H'$ count is at most $10-r$. The path has four possible consecutive double pairs. Those incident to some bad double cost at most $2r$, and at most $\lfloor b/2\rfloor$ more are good–good. Thus the combined cost is at most
\[
                  10-r+\min\{4,\,2r+\lfloor b/2\rfloor\}\le12
                  \quad (0\le r\le5,\  b\in\{1,2\}).
\]
In each tight row the original total is now at most $5+7+2u+12\le26$. In all other rows the default count already gives $\mu(d)\le n$. The four pair categories used are disjoint: original active–active outside the strip; strip plus cut exits with retained targets; pairs $F$ to $H'$ and within $F$; and hidden to original isolates. The original diameter and $d$ are distinct rare distances. This contradiction proves the exact single-cut rank-two theorem. $\square$

**Reproduction.** Run sha256sum -c 3215.sha256 and python3 -IB verify.py | diff -u replay.txt -. The census enumerates original labeled role masks and checks their upper costs, not geometric realizability.

## Immutable references

[gap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[scan]: https://github.com/blakestone-x/math/blob/9593a6a90dead263daab180e1e53cb13263cc9df/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[pin]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/no-active-third-distance-mark-2169/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[bracket]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[bareturn]: https://github.com/blakestone-x/math/blob/7bda4a2ebe292763bb625b18d3de2240b859cac0/Erdos-132-convex-lattice/low-ratio-p3-one-edge-shoulder-2672/theorem.md
[turn]: https://github.com/blakestone-x/math/blob/7cbfdcfc5ed5a9086603866eb9c4156825648fc3/Erdos-132-convex-lattice/arbitrary-path-low-ratio-shoulder-2680/theorem.md
[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[smalloutside]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
