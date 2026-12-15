# The fourth-smallest side at five components of a weak 20-site cut polygon (3230)

Let $S$ have $n=25$ or $26$ distinct planar points. Normalize the largest three lengths to $D>1>d$, and let $m,\ell,\tau,\kappa$ denote its first four actual lengths in increasing order. A distance is rare if at most $n$ original unordered pairs attain it. Let $A$ consist of the original diameter endpoints, let $C$ consist of endpoints of original unit pairs between diameter isolates (cuts), and use $H=A\cup C$ in its original strict polygon order.

**Theorem.** Suppose $m\ge\sqrt{D^2-1/4}-\sqrt3/2$, $|H|=20$, a real cut and a real vacant jump occur, and there are exactly five edge-bearing diameter components, at least one with retained path order eight or more. Retention suppresses only strictly intermediate original fan leaves in the description. If some original active–active polygon side is $\kappa$, then $S$ has two distinct rare lengths.

## 1. Original cuts and mark restrictions

Assume failure. Use the rank-four strip and population conclusions of [3225 §1][rankfour]: that section's exact comparisons are proved for arbitrary $h\ge3$ through (2), without requiring the three- or six-component closure. They give an actual matching, exactly one cut at each occupied jump, short/long sizes 8/10 with the actual $\kappa$ sides all in the short open arcs, and all four actual arms present. Each interior-$\kappa$ containing interval of span $k$ in the closed short arc has rank $k+3$ as long as both cut endpoints are not included. The short and long spans are $d$ and the actual cut reflects its two pairs of terminal neighbors. There are exactly twelve original lengths, $h+q\le7$, no selected seam, and $\delta=1-d^2<p=D^2-1$; the exact original ledger bounds are
\[
   c=2q,\quad |A|=20-2q,\quad j\le h-q,\quad
   \beta+u+b_{\rm def}+i\le h-1,\quad |A|\ge R+2h+\beta+u-3.       \tag{1}
\]
Here $\beta$ counts original multiedge trees, $u$ original hidden leaves, $j$ original ordinary doubles, $b_{\rm def}$ real missing active flags, and $i$ pins. For $h=5,q=2$, (1) would force $|A|=16$, $R=8,\beta=1,u=0$, a true $P_8$ and four bare edges, and so nine sites in each open shore from eight actives plus one disjoint cut endpoint. This is not an 8/10 split. Thus **there is exactly one cut and one occupied jump**.

The fourteen-or-more retained sites include three induced diameter edges from the long path and one from each of four other original components. The exchanged-head comparison [3207 §2][vacancy] gives $p/D^2\le\sin^2(\pi/14)<.067$. In particular $D<21/20$. The local analytic bounds of [3225 §2][rankfour] are valid with these hypotheses: the bound above supplies the six-induced-edge estimate used there, (1) leaves a genuine marked switch among the long path's $R-3\ge5$ true switch positions, and all local terminal sides/arms have exactly the same roles. For precision, at a real marked switch with actual fan sides $x,y$,
\[
     p=2xyv,\qquad v=\cos(\arcsin(x/(2D))+\arcsin(y/(2D)))>.97.     \tag{2}
\]
Indeed $x/y$ or $y/x$ is at most $37/5$ by the first three rich gaps [1319][gap]; sine addition and $p/D^2<.067$ first give $v>.95$. Since a true terminal cut pair has $p\le2\ell^2$, the ratio at that switch is then less than four, bootstrapping to $v>.97$. If a real switch used $\kappa$, this would give $p>\kappa\ell$ (use $2v>\ell/m$), contradicted by Ptolemy at a genuine vacancy whose long side is at most $\ell$. Thus no marked switch uses $\kappa$. Also, if any genuine switch uses $\tau$, every vacancy has its short base $\kappa$: otherwise that vacancy gives $p\le\tau\ell$, whereas the real mark gives $p>\tau\ell$.

For the one actual cut, put its true indices at 0 and 9 on the short closed shore, and note that either original span-seven interval $[0,7]$ or $[2,9]$ containing a $\kappa$ side is a real $d$ exit. At least one is forced. Both are forced unless the **only original $\kappa$ side** is at one extreme of the open short shore. An exit is from the indicated original cut endpoint to the next target past its true unit arm, not a virtual site.

## 2. Exit bounds in the first-two marked regime

We give a uniform test for the case where not every vacancy has a $\kappa$ side. In that case Ptolemy at such a vacancy gives $p\le\tau\ell$, and §1 implies all genuine marked switches use $m,\ell$ only. For any true terminal let $AB=D$ with $A$ long and $B$ short, $U$ the near cut source, $V$ its real mate, $a=UA$ and $b=VB$. The genuine strip gives $a,b\in\{m,\ell\}$, $UB=VA=1$, and [3225 §1][rankfour]'s local formulas
\[
       p-\delta=a^2b^2,\quad
       p=2ab\cos(\arcsin(a/2)-\arcsin(b/2)),\quad
       \delta=2ab\cos(\arcsin(a/2)+\arcsin(b/2)).                  \tag{3}
\]
For the same given two sides the cut expression for $p$ strictly exceeds the mark expression: the cut angle difference is at most $|a-b|/\sqrt3<(a+b)/(3\sqrt3)$, strictly less than the corresponding switch angle sum. Both functions can be ordered by the types $m,m;\ m,\ell;\ \ell,\ell$, since the first is increasing in each side and the second is for sides below one (differentiate using the two angles below $\pi/6$). Thus the actual cut type is strictly below any marked type, and (2) gives
\[
       \ell/m<100/97,\qquad m/D<.184,\qquad \tau<2\ell,\quad
       \kappa<2\tau<4\ell .                                     \tag{4}
\]
The middle estimate follows from $p\ge2m^2$ in (3) and $p/D^2<.067$. The last two follow from the consecutive rich-gap bound [1319][gap].

Let $X$ be the true next short-side active beyond $B$ from its cut arm, and $z=BX$. The true cut source $U$ and $X$ are on the same strict side of the diameter $AB$, by the original cyclic order of the cut, short terminal and its next short site (or reverse). Put
\[
        r_a=(p+a^2)/(2Da),\quad r=(D^2+z^2-AX^2)/(2Dz).
\]
In coordinates $A=(0,0),B=(D,0)$ with the two targets on the positive side, squared subtraction gives
\[
 UX^2=AX^2-p-2az\bigl(\sqrt{1-r_a^2}\sqrt{1-r^2}-r_a r\bigr).
                                                                    \tag{5}
\]
Since $p\le2ab$ we have $r_a\le (b+a/2)/D\le 3\ell/(2D)$. Thus if $AX\le1$ and $r^2+r_a^2<1$, then $UX<d$.

Here are original-role upper bounds for $r$ when $A$ is a terminal leaf or a bare end, so $AX\le1$.
* For a bare end, $X$ is across the adjacent vacancy. Put the short base endpoints at $(0,0),(z,0)$. Its true opposite diameter mate of $X$ is within one of $B$ and at most $\ell$ from $A$. Squared subtraction puts its first coordinate at most $(z^2-p)/(2z)$, hence $r\le z/(2D)+\ell/D$. Neither actual crossed leg is assumed marked.
* If the next short target is in $A,B$'s original component, it shares an actual true diameter mate $P$ with $B$. The opposite long fan from $A$ to $P$ has at most $u+1$ original low sides and each is at most $\ell$. Projection of $BX$ onto $BP$ is $z/(2D)$ after normalizing, since $PB=PX=D$. Changing that direction to $BA$ costs at most $AP/D$. Thus $r\le z/(2D)+(u+1)\ell/D$.
* If a nonbare component has just the single short vertex $B$, it is an original star; its next short target is across the next actual vacancy, and the genuine opposite terminal mate there is a true long mate $A'$ of $B$. The ordinary-base projection bound with $A'$ in place of $A$, followed by a direction change of at most $AA'/D$, gives $r\le z/(2D)+(u+2)\ell/D$. This applies with or without the relevant actual crossed leg.

If only one true $d$ exit is forced, there is a sole $\kappa$ side at the opposite boundary, so $z\le\tau$. Then $u\le2$ from (1) and the original active population for a single cut, and all these bounds give $r<5\ell/D$. If both exits are forced and the occupied jump touches a bare we can already exclude its exit by the bare bound $r<.86$, $r_a<.45$ (the latter follows from §1's small cut sides and six-edge estimate as in [3225 §2][rankfour]). If it does not touch a bare, $\beta\ge2$, and $18=|A|\ge R+10+\beta+u-3$ gives $u\le1$. Then even with $z\le\kappa$ the two terminal leaf or star bounds still give $r<5\ell/D$. In each of the first-two-mark cases,
\[
                    r^2+r_a^2<(25+9/4)(100\cdot.184/97)^2<1.
\]
Thus such a genuine $d$ exit cannot have terminal leaf $A$.

It remains a true **pivot** $A$ in this first-two-mark regime. The real next short site $X$ is then its other actual mate, and from $UB=1$, $AB=AX=D$ the desired $UX=d$ would require
\[
        \delta_{\rm exit}=2az\cos(\arcsin r_a+\arcsin(z/(2D)))=\delta .
                                                                    \tag{6}
\]
If $z\ge\tau$, (4) gives both angles below $\pi/8$, since $r_a<.285$ and $z/(2D)<.38$. Thus $\delta_{\rm exit}>\tau\ell\ge p>\delta$, impossible. For $z\le\ell$, the following direct switch-tier comparison handles both genuine marked types. The function (6) increases in $z$ on this range and at $z=b$ its angle is strictly greater than the cut angle in (3):
\[
 \arcsin r_a-\arcsin(a/2)\ \ge\ \frac{(D-1)(D+1-a^2)}{2Da}
 \ >\ \frac{(D-1)b}{\sqrt3D}
 \ \ge\ \arcsin(b/2)-\arcsin(b/(2D)).
\]
Thus a genuine equality needs $z>b$, so $z=\ell,b=m$. If any marked type is mixed, the cut pair is $m,m$ and $p=2m^2$. With $\alpha=\arcsin(m/(2D))$, $\eta=\arcsin(\ell/(2D))$ and $\rho=\arcsin r_m$, one has $\rho-\alpha\ge p/(2Dm)$ and $\sin(\alpha+\eta)>(9/10)m/D$. Subtracting (6) from (2) by the sine integral yields $p-\delta_{\rm exit}>(9/10)p m\ell/D^2>m^4=p-\delta$. Otherwise the marked type is $\ell,\ell$ (a marked $m,m$ is excluded by $p\ge2m^2$). Write $y=\ell^2$, $\gamma=\arcsin(\ell/(2D))$; then $p=2y-y^2/D^2>y$. The expression in (6) increases in $a$ up to $a=\ell$, since $r_a$ decreases on that range. There $r_\ell=\sin3\gamma$ and hence $p-\delta_{\rm exit}\ge2y(\cos2\gamma-\cos4\gamma)=y^2(3-y/D^2)/D^2>y^2\ge p-\delta$. This also excludes (6).

We have therefore excluded the entire first-two-mark regime whenever a vacancy lacks a $\kappa$ side. This is an actual original exit argument, not an order change or a subset count.

## 3. All four vacancies have a fourth-smallest base

It remains that every genuine vacancy has its short base $\kappa$. There are four distinct such bases. Both actual short exits of this one cut are therefore $d$: in the index notation of §1, the intervals $[0,7]$ and $[2,9]$ each contain a true $\kappa$ side. The mark need not be of first-two type in this section.

Neither component at the occupied jump can be a bare edge. Indeed its short exit crosses the neighboring vacancy; the genuine opposite-base projection in §2 gives $r\le z/(2D)+\ell/D<.86$ without assuming the crossed leg is marked. The original terminal source still has $r_a<.45$ by the actual cut strip and six-edge estimate [3225 §2][rankfour]. Since $AX\le1$ across the vacancy, (5) contradicts the exit. Thus $\beta\ge2$. By the active-count bound in (1), $\beta+u\le3$.

If $\beta=2$, the occupied jump is between the two multiedge components. All three intervening components on the physical path of four vacancies are bare edges, each putting just one original active on the short arc. Therefore the four actual $\kappa$ bases occur consecutively on that short arc. If $\beta=3$, then $u=0$ and the original forest is a true $P_8$, two true $P_3$ paths and two bare edges: the three nonbare orders sum to 14. The two $P_3$ pivots are on the short shore, because each contributes one to the original excess of long over short actives, while the $P_8$ and bares are balanced. If the occupied cut is between $P_8$ and one $P_3$, the three intermediate components are the two bares and the other short-centered $P_3$, all with exactly one short-shore active. Again the four $\kappa$ bases are consecutive.

The only other placement with $\beta=3$ puts the occupied jump between the two original short-centered $P_3$ components. Each true short exit is then from near one long extreme $A$ to the vertex $X$ beyond the sole short pivot $B$ across its adjacent vacancy, with other true long mate $A'$. A present crossed leg $A'X=1$ is enough to prohibit the exit. In fact put $BA$ horizontal and the cut source $U$ and $X$ above it, with $BA'$ at angle $-\phi$ by the strict original cyclic order. Here $\phi<\pi/8$, since the long fan side $AA'$ is at most $\ell$. By Ptolemy at that actual vacancy $p\le z\ell$, with $z=BX$, so the actual unit leg to $A'$ gives $\arg(BX)=\theta_0-\phi$ where $\theta_0=\arccos((p+z^2)/(2Dz))>\pi/4$. This does not assume the other crossed leg present. The arm source has $\arg(BU)<\pi/8$, since $AU\le\ell<\sin(\pi/8)$ and $BU=1$. Rotating $X$ in the radius-$z$ circle to angle $\theta_0$ strictly increases its distance to $U$ and puts it at unit from $A$. Formula (5) with the two unit distances gives strictly less than $d$ for this virtual point (the two inward cosines are below $.45$ and $.68$ respectively), so the actual exit is impossible. Consequently the two actual exits demand two different missing crossed legs, one at each other jump of these two $P_3$ components. But $\beta=3$ in (1) leaves $b_{\rm def}\le1$. This rules out that placement.

It remains only to rule out the genuine three consecutive $\kappa$ sides obtained in the preceding placements; we prove this now with an explicit circular extension.

## 4. A three-side maximal-rank run cannot occur

Write the original closed short arc as $P_0,P_1,\ldots,P_9$, with its cut endpoints $P_0,P_9$. Suppose it has three consecutive interior sides of length $\kappa$. Their four sites have equal consecutive sides and equal span-two chords $\lambda_5$, since every such two-step interval contains a rank-four side. Strict convexity fixes the same nonzero turning angle in one direction. These four sites therefore form a section of a circular chain with common angular half-step $\alpha>0$.

Here is a literal extension throughout this short arc. If the already regular chain is $P_L,\ldots,P_R$ with $t=R-L\ge3$, and still contains the four initial sites, extend at the left using the two true anchors $P_{R-2},P_{R-1}$. The desired actual chords from $P_{L-1}$ to those anchors have spans $t-1,t$, and both intervals contain a genuine interior $\kappa$ side. They do not include both cut endpoints, even when $P_{L-1}$ is the cut end, since the anchors precede $P_R$. Their prescribed original ranks are $\lambda_{t+2},\lambda_{t+3}$. The corresponding circular chords of steps $t-1,t$ are already present in the regular chain on intervals containing a genuine $\kappa$ side. The extrapolated one-step circular site therefore has the prescribed two distances, as does the actual site $P_{L-1}$. They are on the same strict side of the line of the two anchors by convexity, and so agree by the two-circle intersection.

For the circular-side assertion there is no angular wrap: the already regular chain has $2t\alpha<2\pi$ by true convex order on a circle, and $\sin(t\alpha)>\sin((t-1)\alpha)$ by the strict ranks in its one-endpoint or interior chain. This yields $\alpha<\pi/(2t-1)$, so $(t+1)\alpha<\pi$. Thus the extrapolated site really sits before the anchor indices in the same directed circular traversal, as required. To extend at the right use $P_{L+1},P_{L+2}$ and reverse the argument. The two anchor choices always include the appropriate intervals containing an initial $\kappa$ side, including in the first extension step. Repeat through both original cut endpoints. All chord identities used in an extension have step span at most eight and do not use the whole cut as a ranked interval.

We now have a regular circular portion of ten original sites with radius $r$, and $\lambda_{k+3}=2r\sin(k\alpha)$ for $1\le k\le8$. The span-eight unit (rank 11) and the actual unit cut (span nine) give $\sin(8\alpha)=\sin(9\alpha)$ with one traversal, so $\alpha=\pi/17$. Thus these are consecutive original sites of a regular 17-gon.

Use the true opposite-side diameter pivot guaranteed in [2444 §1][arc] by a nonstar original component: a true $P_4$ has an opposite internal vertex with two diameter mates on this short side, and the genuine diameter/cut comparisons guarantee two consecutive mates within the open arc. Write these as $P_t,P_{t+1}$ with $1\le t\le7$ and the actual pivot as $Q$. The virtual regular site at index $t+9$ modulo 17 has common distance one to these mates, is opposite their short midpoint, and lies at radius $r$. The actual $Q$ is on their strict inward side by convex order. Its two true distances are $D>1$, so its coordinate on the inward perpendicular bisector is farther out than the virtual site, at radial distance $s>r$. This is the exact two-circle branch from the two original mates; the virtual site itself need not be in $S$.

For another regular-chain point with its virtual distance $\lambda_{j+3}$, the actual squared distance to $Q$ is
\[
                     (s-r)^2+(s/r)\lambda_{j+3}^2 .
\]
As in [2444 §3][arc], the left list $P_0,\ldots,P_{t-1}$ has steps $8-t,\ldots,7$ to the virtual site; the right list $P_9,\ldots,P_{t+2}$ has steps $t,\ldots,7$. At least one contains both 6 and 7. Other chain points have distance strictly below $D$ to $Q$ (its diameter circle intersects the chain circle at the two genuine mates), hence at most unit. Their distances for $j=6,7$ strictly ascend and strictly exceed $\lambda_9,\lambda_{10}$ respectively, so must be exactly $\lambda_{10},\lambda_{11}$. The squared increments from the radial formula strictly increase with $j$. But the two required rank increments are
\[
 \lambda_{j+4}^2-\lambda_{j+3}^2
        =4r^2\sin\alpha\sin((2j+1)\alpha)\quad(j=6,7).
\]
They strictly decrease, since $\sin(13\pi/17)=\sin(4\pi/17)>\sin(2\pi/17)=\sin(15\pi/17)$. This contradiction rules out the three-side run.

The real comparisons above exhaust all one-cut placements. No point introduced for a circle or radial comparison was used to increase an original multiplicity. The diameter and some smaller length are rare, as asserted. $\square$

**Reproduction.** Run sha256sum -c 3230.sha256 and python3 -IB verify.py | diff -u replay.txt -. The checker supplements the analytic argument by validating the actual cyclic intervals, population splits, and the rank arithmetic of the regular-chain extension.

## Immutable references

[gap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[rankfour]: https://github.com/blakestone-x/math/blob/8070c77bc6f32b0a86eaaf33c98392d6814f0a0e/Erdos-132-convex-lattice/fourth-smallest-side-cut-polygon-20-three-and-six-components-3225/theorem.md
