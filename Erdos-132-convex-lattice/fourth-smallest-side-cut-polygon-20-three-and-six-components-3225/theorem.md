# Fourth-smallest sides in the 20-site cut polygon at three or six components (3225)

Let $S$ have $n=25$ or $26$ distinct planar points. Normalize its three largest lengths to $D>1>d$. A length is rare if at most $n$ original pairs attain it. Let $A$ be original diameter endpoints (actives), $C$ the endpoints of original unit pairs between diameter isolates (cuts), and let $H$ be the polygon on $A\cup C$.

**Theorem.** Suppose $m\ge\sqrt{D^2-1/4}-\sqrt3/2$, $|A|+|C|=20$, an actual cut is present, an actual diameter-component jump is vacant, and one component has a retained path of order at least eight. Retention suppresses strictly intermediate true fan leaves only in the description of the original diameter forest. If the diameter graph has exactly three or exactly six edge-bearing components and some original active–active side of $H$ has the fourth-smallest actual length, then two distinct distances are rare.

For this fourth-smallest-side alternative an original failure at $h\ge3$ must therefore have $(h,q)\in\{(4,1),(4,2),(5,1)\}$, where $q$ is the number of occupied jumps. These three placements are necessary only. No exclusion of a general rank-three or rank-four side at these residual placements is asserted.

## 1. Exact short slope and full original strips

Suppose failure. By [2199][forest] it is an original diameter forest with $p=D^2-1>\delta=1-d^2$. By [3200][population] there are twelve actual lengths, no selected seam and $h+q\le7$ (cut equality eight would require 22 active-or-cut sites). Use increasing ranks $\lambda_1=m$, $\lambda_2=\ell$, $\lambda_3=\tau$, $\lambda_4=\kappa$, $\lambda_{10}=d$, $\lambda_{11}=1$, $\lambda_{12}=D$. There is an original active–active side of length $\kappa$.

The two open arcs of any actual cut have total 18 vertices and at most ten each by [2444 §1][arc]. A side in a 9-open arc has rank at most three, and in a 10-open arc rank at most two, by strict nesting and the ten possible low ranks. Thus **every cut** has 8/10 open vertices and every $\kappa$ side lies in the common 8-site short arc of all cuts. Each actual cut has forward span 9 or 11 in the cyclic 20-site order. If any endpoint had two true mates they would be at both those spans. Take the endpoint as index 0. The two open long arcs $10,\ldots,19$ and $1,\ldots,10$ would then cover all original active–active sides and force rank two, contradictory. Hence the cuts match.

On any 10-vertex long open arc a span-$k$ chord has rank $k$ or $k+1$ by strict nesting. If all are lower-rank, equal consecutive sides $m$ and equal two-step chords $\ell$ give a circular chain with constant positive half-step $\alpha$, by the strict convex turns. Its order makes $18\alpha<2\pi$ and $\sin(9\alpha)>\sin(8\alpha)$, so $\alpha<\pi/17$. Then $\ell/m=2\cos\alpha>2\cos(\pi/12)$ contradicts [1319][gap] under richness of $m$. Consequently the full long-open chord has rank ten, $d$. For actual cut $UV$ and its long arc $X_1,\ldots,X_{10}$ the genuine diagonal comparison in cyclic order $U,X_1,X_{10},V$ gives $UX_{10}+X_1V>UV+X_1X_{10}$, and symmetrically at the other end. As the cut endpoints are isolates, both endpoint extensions are strictly above $d$ and hence unit.

Matching and the genuine coordinatewise cut order [1960 §1][cuts] imply that two consecutive cells of the same occupied jump would translate by one physical position on both shores, including at the cyclic wrap. The earlier cut's long arc would start with another cut site at one of its ends. Its just-proved far endpoint extension would be a **second cut** to that site, impossible in a matching. Thus exactly one cut occurs at each occupied jump: $c=|C|=2q$.

On the 8-site short open arc, any original interval containing an interior $\kappa$ side and **not** both cut endpoints has rank $k+3$ for span $k$. Indeed the $\kappa$ starting side has rank four. Extend inside the short arc and then, if necessary, to the one-endpoint span eight (at most unit, rank 11). Strict comparisons also hold for distances from one cut endpoint to successive sites: each far site has a genuine mate in the opposite open arc (matching rules out either endpoint as another cut mate). This gives both the lower bound $4+(k-1)$ and the upper $11-(8-k)$. Thus the full span seven equals $d$ and both endpoint extensions equal one. They are genuinely present short arms, not ghost marks.

The short and long arms and both crossed original open-extreme chords $d$ are now all actual. The terminal diameter pairs at this singleton are the end cells of its two advancing lists. The two equal short/long crossed lengths $d$ and equal terminal diagonals $D$ reflect the two opposite terminal bases into themselves across their common perpendicular bisector, by the unique same-side $d,D$ circle intersections. Each cut endpoint lies on this bisector by its two actual unit arms, so that line is the true cut line. This is the local reflection of [3214 §4][matching21], transferred with the actual extreme roles; no 21-site population assertion is used. If $AB=D$ is one terminal, $A$ is the long-side active, $B$ the short-side active, and $U$ is the cut endpoint near $A$, $V$ its partner near $B$, the actual sides are
\[
     a=UA,\quad b=VB,\quad UB=VA=UV=1,\quad a,b\in\{m,\ell\}.
\]
Indeed the two near long-arc sides have at most rank two by the strictly increasing ten-step endpoint prefix (this prefix uses the unique cut mate and genuine opposite witnesses); the opposite near sides reflect to them. Squaring in the reflected chart gives
\[
       p=a^2b^2/2+2ab\sqrt{1-a^2/4}\sqrt{1-b^2/4},
       \qquad p-\delta=a^2b^2 .                                   \tag{1}
\]
For each $q$ this is the actual full singleton strip. In particular $w=0$ and $a^2b^2<4p^2/9<p/3$ (the product of the square roots is strictly above $3/4$ and $p\le1/3$). Thus $\delta>2p/3$, and the genuine two-junction comparison of [3202][smalloutside] gives at most one ordinary double per vacancy.

Write $u$ for the number of suppressed **original** fan leaves, $\beta$ for the multiedge component count, $b_{\rm def}$ for the number of missing original active switches or vacant crossed legs, $i$ for pins and $j$ for original doubles. The original unit ledger [1960][cuts], with $g=q,w=0$, gives
\[
 \begin{split}
       &1\le \mu(1)-n=j+q-\beta-u-b_{\rm def}-i,\qquad j\le h-q,\\
       &\beta+u+b_{\rm def}+i\le h-1,\qquad
         |A|=20-2q\ge R+2h+\beta+u-3.                           \tag{2}
 \end{split}
\]
This has not removed any original support or actual unit pair. Each cut has $q-1$ other genuine disjoint crossing cuts, one endpoint on each open shore. Its actual active shore sizes are therefore $9-q$ and $11-q$, with the smaller one the $\kappa$-bearing shore. Every original diameter crosses the reference cut, so a true path alternates between its shores.

If $h=6$, (2) gives $q=1$, $|A|=18$, $R=8$, $\beta=1,u=0$. A true $P_8$ and five bare edges put 9 actives on either open shore, a contradiction. The same population comparison also excludes $(h,q)=(5,2)$ (a true $P_8$, four bares and one other cut endpoint per shore give $9,9$) and $(4,3)$ (a true $P_8$, three bares and two other cut endpoints per shore give $9,9$). The unit and geometric counts are original in each row.

## 2. No actual fourth-rank switch, and the local exit test

We need the following scalar restrictions in the remaining $h=3$ case. There are six induced original diameter edges. Otherwise at $h=3$ the long retained path would have order at most ten, and each companion retained order at most four: a retained $P_{11}$ has four induced edges, a $P_5$ has two and can combine with the long path's three and the other companion. If $\beta=1$, (2) allows $u\le1$ so $|A|\le10+2+2+1=15$, incompatible with $q\le2$. If $\beta=2$, $u=0$ and $|A|\le10+4+2=16$; equality would require a true $P_{10}$, $P_4$, bare edge, and $q=2$, which put 8 actives plus one other cut endpoint on each shore, not 8/10. A third multiedge component is excluded by (2). Thus $p/D^2\le \sin^2(\pi/12)<67/1000$ by the exchanged-head comparison for the six actual induced edges [3207 §2][vacancy].

Since the long retained component supplies $R-3\ge5$ actual switch positions and (2) gives only finitely many fewer defects, at least one genuine switch is marked. Use its standard actual two-side formula as in [3207 §2][vacancy]:
\[
       p=2 z_1z_2 v,\quad
       v=\cos\bigl(\arcsin(z_1/(2D))+\arcsin(z_2/(2D))\bigr)>1/2 .
\]
One side is on the long shore of any reference cut and thus at most $\ell$, and both are at most $\kappa$. Consecutive rich-gap bounds [1319][gap] give $\ell/m\le\sqrt{2+\sqrt3}<1.933$, $\tau/m\le 2+\sqrt3<3.733$, and $\kappa/m<37/5$. Indeed if $M=2+\sqrt3$, the first two iterates are $M,M^2=4M-1$, and the third maximum is $4M^2-1<(37/5)^2$.

For the larger/smaller side ratio $t$ we have $v(1-v^2)\le(t+2+t^{-1})p/(8D^2)$ by sine addition. First $t<37/5$ gives $v(1-v^2)<.08$, hence $v>.95$ by concavity and the two endpoints of $[1/2,.95]$. Equation (1) gives $p\le2\ell^2$, so $t\le(\ell/m)^2/v<4$. This improves the right side to at most $(25/4)(67/1000)/8<.053$, and hence $v>.97$ by the same concavity test. Any real switch with a $\kappa$ side would then have $p>\kappa\ell$ since $2v>\ell/m$, impossible by Ptolemy at any genuine vacancy (its long base is at most $\ell$ and its short base at most $\kappa$). **No actual marked switch uses $\kappa$.** Also (1) gives $p\ge2m^2$, so $m/D<.184$ and $\ell/D<9/25$. The latter and $D<21/20$ give $\ell<.378<\sin(\pi/8)$.

Here are precise local exit tests, with actual and virtual uses separated. Suppose $AB=D$ is a true terminal of an occupied cut, where $B$ is its short-side active and the original cut source $U$ is near $A$, with $AU=a\in\{m,\ell\}$ and $UB=1$. Let $X$ be the next short-shore exit target, past $B$ (in the original short row, inside its component or across the next vacancy), with $BX=z$. In the cyclic order across the terminal, $X$ and $U$ occur on the same side of $AB$: starting at $B$ into the component, $X$ comes before $U$, which is the cut endpoint immediately before $A$ on the opposite shore. The other terminal is the reversal. Write
\[
                      r_s=(p+s^2)/(2Ds),\qquad c_s=\sqrt{1-r_s^2}.
\]
The local bound from (1) is $r_a\le b/D+a/(2D)$, but a sharper uniform bound $r_a<.45$ follows here: (1) gives $p>(3/2)ab$; $\max(a,b)/\min(a,b)<1.933$; hence $\max(a,b)^2/D^2<(2/3)(.067)(1.933)<.09$. If **the actual flag** $AX=1$ is present, squared-distance subtraction in $A=(0,0),B=(D,0)$ gives $U=(a r_a,a c_a),X=(D-zr_z,zc_z)$ on the same side. Therefore
\[
                  UX^2=1-p-2az(c_ac_z-r_ar_z)<d^2               \tag{3}
\]
whenever $r_a^2+r_z^2<1$. This is the same-side reciprocal calculation; it does not put the cut line on the diameter.

* At an original bare short-side end $B$, if the next vacancy is full then $AX$ is its true marked crossed leg. The two bases have product $p$ by the actual full vacant trapezoid with equal $D$ diagonals and equal unit legs. The opposite base is at most $\ell$, so $r_z=(p/z+z)/(2D)<(9/25+1)/2=.68$ since $z<1$. This proves (3).
* At an original terminal leaf $A$ opposite the short pivot $B$, if the next short vertex $X$ is its fourth actual path site and the actual first switch is $AX=1$, then $z$ is one fan side of this mark and the opposite long fan side is at most $\ell$. There is no marked $\kappa$ side, so $z\le\tau$ and $p\le2z\ell$. Therefore $r_z\le\ell/D+z/(2D)<9/25+3.733(.184)/2<1/\sqrt2$. Again (3) applies.
* In a true $P_3$ centered at the sole short vertex $B$, let its other true long mate be $A'$ and suppose the real next-vacancy leg $A'X=1$ is present with that vacancy full. The ray of $A'$ is on the other side of $BA$ from $U,X$, at angle $-\phi$ when $BA$ is horizontal and $U,X$ are above it: $A'$ is beyond $A$ in the actual long row while $X$ is beyond $B$ in the short row. Since $AA'\le\ell$, one has $\phi<\pi/8$. In coordinates at $B$, the angle of $BX$ is $\arccos r_z-\phi$, by the actual leg to $A'$ (the positive cosine fixes this branch). This follows as $0\le\arg(BX)+\phi<\pi+\phi<3\pi/2$. The cut source angle $\psi=\arg(BU)$ is less than $\pi/8$: $BU=1,AU<\sin(\pi/8)$ and the horizontal coordinate is positive. Here $r_z<.68$ by the true full-vacancy bases. In particular $\arccos r_z>\pi/4$, so changing the angle of $X$ to $\arccos r_z$ **increases** its separation from $U$ on the radius-$z$ circle about $B$. The rotated point $X_0$ is virtual only, with the same $BX_0=z$ and $AX_0=1$ by construction. Formula (3) for that point proves $UX<UX_0<d$. No additional unit flag is assumed.
* If instead $A$ is a true original terminal leaf whose next pivot $B$ has the sole original hidden mate $M$ strictly between $A$ and the retained extreme $P$, then the word begins with $AB,MB,PB,PX$, where $X$ is the actual next short site, and its true first switch is $MX$. If that actual switch is marked, then the previous rotation argument applies using $M$ in place of $A'$ and $r_z<1/\sqrt2$ from this real switch: the other fan side $MP$ is a real long side at most $\ell$, $BX\le\tau$, and $AM\le\ell$ gives $\phi<\pi/8$. The angle of $BM$ is negative just as in the \(P_3\) comparison; it precedes no additional short site since $M$ is on the long shore. Again $X_0$ is a virtual comparison point, not a claim that $AX$ is marked. This proves the hidden terminal case with exactly its true first switch.

For later use in a **bare between two occupied cuts**, take its original D edge $AB$. The two near cut vertices in the same geometric side of the diameter are each unit to the opposite bare mate by true filled arms, and both near lengths are $m$ or $\ell$. Thus (3) applies directly with both inward cosines less than $.45$. This comparison concerns the original cross-cut pair of near sites; its line is not the bare diameter or either cut.

## 3. Three components: two occupied jumps

Since $q\le h-1$, the two occupied jumps at $h=3$ are consecutive in the physical component cycle. Unwrap at the first cut so its endpoints have indices $(0,K)$ with $K=9$ or 11. If the intermediate component has $A_0$ original actives in the first shore and $B_0$ in the second, the second cut is at $(A_0+1,K+B_0+1)$, with both positions in the corresponding open arcs of the first; this is the ordered diameter word with both advancing coordinates, also at a cyclic wrap. Its oriented span is $K+B_0-A_0$, again 9 or 11.

If the spans are equal, the intermediate component is balanced. If the spans flip, its original shore sizes differ by two, and the **common short interval is exactly its smaller shore block**. Explicitly $K=9,B_0=A_0+2$ gives the common short vertices $1,\ldots,A_0$; $K=11,A_0=B_0+2$ gives $12,\ldots,11+B_0$. There is no other intersection component, since in the first case the second short arc goes from $K+B_0+1$ through the wrap to $A_0+1$, while in the second it goes forward from $A_0+1$ to $K+B_0+1$. These are the literal 8-open short arcs.

Here there are 16 actives, of which seven are on the short shore and nine on the long shore. If $\beta=2$, (2) gives $u=b_{\rm def}=i=0$. The two original nonbare paths have total order 14 after removing the one bare, and each is odd with one more long than short active: a true path contributes at most one to the imbalance and the total is two. Therefore an intermediate path of imbalance two is impossible. A balanced intermediate component must be the bare.

If $\beta=1$, the long component has 12 original vertices, split $5,7$ after removing two bares. It needs $u=1$ with retained $P_{11}$ of shores $5,6$ and its single hidden vertex on the long shore; $u=0$ would be balanced. By (2) then $b_{\rm def}=i=0$. A balanced intermediate component is again a bare. If the spans flip, the intermediate component must instead be the actual long component, with common short interval precisely its small block of five original actives, all retained. Its original short-coordinate advances are all single-step runs (the only repeated advance comes from the hidden **long** mate). Each smaller-row side occurs at a genuine interface with an adjacent opposite-coordinate advance, since the actual component has a long retained alternating path. Each interface is marked because $b_{\rm def}=0$. Thus no side of this common short block has length $\kappa$, by §2; this contradicts the actual anchoring side.

It remains to exclude an intermediate bare for either value of $\beta$. Its two shores each have one actual active, so we can exchange shores to take the first cut at $(0,9)$ and the second at $(2,11)$. Their common short interval is $3,\ldots,8$. The cross-cut chord from 2 to 9 has span seven in the first closed short arc and contains the actual $\kappa$ side, hence equals $\lambda_{10}=d$. The bare endpoints are actual positions 1 and 10. The two near cut sites at 2 and 9 are strictly on the same side of the true diameter joining 1 to 10, by the cyclic order $1,2,9,10$. Each has its original unit arm to the opposite bare end, and near length $m$ or $\ell$ by (1). Formula (3) gives strictly less than $d$. This rules out the two-occupied-jump alternative.

## 4. Three components: one occupied jump

The reference cut has its short shore at open indices $1,\ldots,8$, and closes at indices 0 and 9. At least one of the actual span-seven exit intervals $[0,7]$ and $[2,9]$ contains a $\kappa$ side, so at least one true short exit has length $d$ by §1. Both are forced if there are two distinct $\kappa$ sides, or if one is not at an extreme of the short open list. The cut being unique, their targets are actual actives.

If $\beta=2$, the original paths have total order 16 and both are odd long-heavy, after the one bare is removed (again the original active imbalance is two). All flags are actual, since $b_{\rm def}=0$ by (2). Therefore each true terminal leaf of either odd path is on the long side. At an occupied end touching the bare the real next crossed leg applies. At a nonbare end, if it has two short actives it has a genuine fourth path vertex and an actual true first switch from its long terminal leaf. If it has only one short active it is a true short-centered $P_3$, using the actual next-vacancy leg. Each case in §2 contradicts the required actual $d$ exit.

If $\beta=1$, the long component has 14 original vertices, with short/long counts $6,8$ after removing two bares. It must be a retained $P_{13}$ with one genuine hidden long leaf (without it the shore counts are balanced). Thus $b_{\rm def}=0$ and all genuine original flags are present. If a required $d$ exit faces a bare, §2 excludes it. Otherwise it is an actual exit into this long component, whose true terminal leaves are long (the retained path is odd and its retained long shore is bigger). It has a next short active inside the path. When the adjacent pivot has no hidden mate the real first switch links the terminal leaf to that site, giving (3). When its pivot does have the original hidden long mate, the actual first switch uses that hidden mate, not the retained extreme, and the final original-leaf comparison of §2 applies. In either case the real exit is below $d$, a contradiction. This finishes $h=3$.

All rank uses involve original sites, except the expressly identified angular comparison $X_0$ in §2, which serves only as a strict upper comparison. The theorem does not assume a rank-two census for the 20-site polygon. $\square$

**Reproduction.** Run sha256sum -c 3225.sha256 and python3 -IB verify.py | diff -u replay.txt -. The rational, interval, and population checks supplement the analytic geometric comparisons.

## Immutable references

[gap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[smalloutside]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[matching21]: https://github.com/blakestone-x/math/blob/044fa782bb1d6124ef6746adcaf8400321a9e48d/Erdos-132-convex-lattice/matching-cut-polygon-21-vacancy-orders25-and26-3214/theorem.md
