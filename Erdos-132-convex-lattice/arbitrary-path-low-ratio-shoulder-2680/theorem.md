# Third-rank rarity in the low-ratio shoulder with one bare edge (2680)

Let \(n\) distinct planar sites determine largest three distances \(D>1>d\), least distance \(m\), and unordered multiplicities \(\mu\). Apart from isolates, let their diameter graph consist of one \(K_2\) and \(k-1\) actual paths of at least three vertices, with \(k\ge3\). Use the original diameter word and unit marks. Assume no cuts, pins or selected seams, every original switch marked, and exactly two marked legs and one selected ordinary side at every jump. Let \(a_3\) count the three-vertex paths and \(L\) count multiedge terminal leaves supporting at least two singles. Put \(p=D^2-1,\delta=1-d^2,\sigma=D-1\).

**Theorem.** Assume
\[
                   \delta<p,\qquad D+d\le2,\qquad
                   \delta/m+m<\sqrt3 .
\]
Then \(\mu(d)\le n-L-(k-1-a_3)\); the diameter is also rare. If \(k\ge4\) the last premise may be weakened to \(\delta/m+m\le\sqrt3\). There is no cap on path sizes, number of sites or distance palette. This is the no-cut/no-pin/no-seam all-\((2,1)\) shoulder, not the high-ratio branch or unrestricted #132. The separate high-deficit classification at \(\delta\ge p\) is not needed here.

## 1. Scale, active flanks and support cap

The diameter word and half-period convention are those of [1964][word]. One diameter from each of three components gives \(D\le2/\sqrt3<7/6\) by the projective gap and exchanged-head bound. Thus
\[
 d^2>2/3,\quad D^2<2d^2<1+d^2,\quad 0<\sigma<1/6,\quad
 \delta\ge(2-\sigma)\sigma .
\]
The active hull is strict, its sides below one, and its two-step chords at most one by the different-component diameter crossing tests. All isolates lie in the intersection \(K\) of active unit disks. Its positive arcs and double junctions, seam-height, outside-side, acute comparisons and geometric unit witnesses are exactly the local inputs [2594 §§1–4][local], [2640 §1][bare] and [2672 §1][pure]. These have the original, not rescaled, levels \(D,1,d\). The witness at a seam is its inward virtual junction, at a \(P_3\) pivot the unit step toward a leaf, and at bare endpoints the unit step toward the opposite bare endpoint. No large-sum active fallback proof is imported.

For any isolate at distance \(z\) to an active center, \(m\le z\le1\). Concavity of \(z(\sqrt3-z)\), the original ratio condition and \(\delta<\sqrt3-1\) imply \(z+\delta/z<\sqrt3\), with \(\le\) instead if the ratio equality is permitted. Consequently its two distinct \(d\)-targets both unit to that center would have separation strictly above one, or at least one with equality permitted, by the two-circle chord formula. We use this cap for two isolates (always mutually at most \(d\)), for an active target and a single if that target is not its support, or for two active targets explicitly within one (strictly below one in the nonstrict-ratio uses).

A true slot \(U\to Y\) has \(Y\) an immediate active hull neighbor and pays one \(XY=d\) with \(XU=1\). The two-circle intersection in the strict inner half-plane gives capacity one. The single/double assignments of [2594 §3, cases 1–2][local] say singles use their own support; a double uses a support's slot pointing away from its other support. A double in that slot forces no singles at \(U\) by strict opposite monotonicity to the other neighbor. There are no suppressed actives, inserted strips, or seam sites. The active flank rule of the same source assigns a pair bordering high diametral partners at both ends to an unused mark, impossible here. Otherwise it reads \(XU=1\), \(Y\) the hull neighbor of \(U\) opposite this mark in the high-block order, and puts \(Y,U,V,X\) in strict cyclic order or reversal for any mate \(V\) of \(U\). In particular
\[
                     YV+1>D+d,\qquad YV>d ,
\]
so this pair uses the actual \(U\to Y\) slot, even with \(D+d\le2\).

## 2. Two switch-geometry exclusions

The positive half-turns of successive oriented diameter vectors in an alternating path are those from the actual word, as in [2652 §1][five]. Since two-step chords are not original marks or diameters, they are at most \(d\). Each half-turn is therefore at most
\[
                   H=\arcsin((2-D)/(2D))<\pi/6 ,
\]
using \(d\le2-D\). With two successive half-turns \(u,v\), the marked three-step chord has square \(D^2(1-Q(u,v))\), where
\[
                     Q(u,v)=8\sin u\sin v\cos(u+v).
\]
In particular \(Q=p/D^2=1-D^{-2}<2\sigma\) at an actual marked switch. The formula follows by rotating the three signed unit vectors: with \(\gamma=u+v,\eta=u-v\), their sum rotates to \(2\cos\gamma-e^{i\eta}\), with square \(1-4\cos\gamma(\cos\eta-\cos\gamma)=1-Q\).

**Terminal shortcut.** At an incoming jump write the consecutive cells
\[
                  (Y,R),(P_1,P_2),(P_3,P_2),(P_3,P_4).
\]
Set \(W=P_1,V=P_2\). The two full cross legs and the left isosceles trapezoid give \(x=WY\), \(a=(x+VR)/(2D)<D/2\), as in the direct square calculation of [2672 §2][pure]. Put \(b=VP_4\). The marked switch \(WP_4=1\) gives \(a'=(b^2+p)/(2Db)=\sin(2u+v)\): use \(b=2D\sin v\), \(p/D^2=Q(u,v)\), and \(2\sin u\cos(u+v)+\sin v=\sin(2u+v)\). The actual row order puts \(Y,P_4\) on the same side of \(WV\). With \(W=(0,0), V=(D,0)\), the coordinates are \(Y=(xa,x\sqrt{1-a^2})\) and \(P_4=(D-ba',b\sqrt{1-a'^2})\) in that half-plane. Thus
\[
  YP_4^2=1-p-2xb\{\sqrt{1-a^2}\sqrt{1-a'^2}-aa'\}.
  \tag{1}
\]
No full right-hand trapezoid is required, just \(WP_4=1\).

We show \(2u+v<t_0=\arccos(D/2)\). Indeed \(v_0=t_0-2H\ge61\sigma/56>0\): rewrite it as
\(2[\arcsin(1/2)-\arcsin(1/2-\sigma/D)]
-[\arcsin(1/2+\sigma/2)-\arcsin(1/2)]\)
and use slopes at least one and at most \(5/4\) on the indicated intervals, so \(v_0\ge12\sigma/7-5\sigma/8\). If \(t_0>3H\) the desired inequality is immediate. Otherwise along a fixed \(t=2u+v\ge t_0\), the function \(Q(u,t-2u)\) is strictly concave on its feasible interval:
\[
 \frac{d^2Q}{du^2}=-16\cos v\cos t
       -16\{\cos u\cos(u+2v)+3\sin u\sin(u+2v)\}<0 .
\]
Here both angle sums are below \(\pi/2\). The minimum is at \(u=H\): the other endpoint \(v=H\) has its smaller argument \((t-H)/2\ge t-2H\), and \(Q\) is symmetric and strictly increasing in either argument on \([0,H]\) when the other is positive. Thus \(Q\ge Q(H,v_0)\). Now \(\sin H\ge5/14\), \(\cos(H+v_0)=\cos(t_0-H)\ge(\sqrt{171}+5\sqrt3)/28>3/4\), and \(\sin v_0\ge21v_0/22\) by concavity of sine on \([0,\pi/6]\) and \(\pi<22/7\). Hence \(Q\ge2745\sigma/1232>2\sigma\), impossible. We have \(a'^2<1-D^2/4\) and \(a^2+a'^2<1\). The bracket in (1) is strictly positive, so \(YP_4<d\).

**Five steps.** In any six consecutive sites of an actual path all three three-step chords are marked. The four half-turns must alternate \(u,v,u,v\): two consecutive switch equalities \(Q(u,v)=Q(v,w)\) force \(u=w\) by symmetry and strict increase, and similarly for the other pair. Put \(c=\cos(u+v)\) and \(\eta=u-v\). The rotated alternating five-vector sum is \((4c^2-1)-2c e^{i\eta}\), whose square is \(1-Q(4c^2-1)\) by \(Q=4c(\cos\eta-c)\). The actual five-step length has square \(1-p(4c^2-2)\). If \(u+v\ge\pi/6\), at fixed sum the minimum \(Q\) is at maximal imbalance (one argument \(H\)); this follows by writing \(\sin u\sin v=(\cos(u-v)-\cos(u+v))/2\). By monotonicity the minimum is at least \(Q(H,\pi/6-H)\) when the feasible range is nonempty. Since \(\pi/6-H\ge6\sigma/7\), \(\sin H\ge5/14\), the same sine bound and \(\cos(\pi/6)>6/7\) give \(Q\ge1080\sigma/539>2\sigma\), contradiction. Therefore \(u+v<\pi/6\), so the five-step square is strictly less than \(1-p\le d^2\).

## 3. Active and mixed columns

For an exterior hull neighbor \(Y\) of a path pivot \(U\), the strict diagonal sum in §1 would make \(Y\) unit to both of its actual mates. Distinct components have at most one common jump as an unordered pair, and its two leg marks use two different endpoints on each shore, so this is impossible. At a terminal leaf \(P_1\) its external unit mark can charge only the sibling-side slot \(P_1\to P_3\), also its sole ordinary-double slot. Its possible internal unit switch to \(P_4\) could otherwise nominate \(YP_4\), just ruled out. At a longer path's terminal pivot \(P_2\) its only inside-neighbor active candidate is the same \(YP_4\) via the other full leg, and outside candidates have already failed. The reversed terminal order uses the same words, exchanging endpoints across the half-period if needed. At an interior pivot \(P_j\), both neighbors are in its row \(P_{j\pm2}\), and its possible unit marks are only \(P_{j\pm3}\). Any nomination is either a diameter (one-step target) or a five-step chord, both excluded at \(d\). At each bare endpoint the two candidate bare shortcuts are strictly below \(d\), by the two-full-trapezoid square subtraction [2672 §2][pure]: it needs \(D<\sqrt2,\delta\le p\) and no other component-smallness bound. Only leaf active assignments remain.

The \(P_3\) pivot columns cost at most \(e_U\), their number of singles. Recheck the weighted comparisons [2672 §3][pure] at \(k=3\): its two exterior hull neighbors \(P,Q\) are in distinct components, so \(PQ\le1\); each actual mate sees its same-jump neighbor at unit and the other low. For a single tying both, put it at \((1,0)\) with pivot 0 and neighbor heights \(a,-b\), \(a,b>0\), and spans \(z_1,z_2\). Weight the two dot-product bounds by \(b,a\) and use \(V_x\le D\), once for each mate with the actual extra \(\delta\) on its low side. Then \(M=(b z_1^2+a z_2^2)/(a+b)\ge(D+1)(3/2-D)>13/18\). But \(a+b\le1\); on the correct lens branch the smaller height gives squared span \(\le5/3-2\sqrt{5/12}<2/5\) and carries at least half the weight, so \(M<7/10\). For a double tying \(P\) and unit to \(Q\), choose the actual mate low to \(P\); the corresponding weighted bound is \(b(z_1^2-(D+1-\delta))+a(z_2^2-(D+1))\ge0\), impossible since \(D+1-\delta>d^2\) and \(z_i\le d\). Thus neither active nor double charges occur there.

At a longer terminal pivot its two original neighbors are unit to its actual terminal leaf mate by the full exterior leg and the actual internal switch. They are mutually below one: the internal neighbor is not an end of that jump. The support cap prohibits one single tying both. The same cap works at bare endpoints: their neighbors are in distinct components, so within one, and at \(k\ge4\) are in nonadjacent blocks and strictly below one. No \(D+d>2\) reasoning is used here. Let \(v_P\) and \(v_B\) count actual mixed double assignments at longer terminal pivots and bare endpoints respectively, choosing one valid charge for any multiply nominated pair. All other columns cost at most \(1+e_U\), with one saving at every leaf with \(e_U\ge2\) (and the empty-list leaf has only one possible slot). The resulting total active and mixed cost is
\[
                           t+e-(2k-a_3)-L+v_P+v_B . \tag{2}
\]

## 4. Supported-only expenses and repayment

A singles tie needs at least one bad bracket by short-arc clipping; an ordinary bad bracket needs the opposite-shore support, a seam bad bracket requires actual support at that seam's pivot, and a selected bracket is good. An ordinary double tie also requires support on the opposite shore. These are [2594 §4][local]'s local comparisons with the witnesses of §1, not its global numerical range or its older common-support bound.

Two singles cannot both use bad seam brackets. This would require actual adjacent pivots at \((0,0),(D,0)\), and their other two mates on the same strict side by crossing their outboard diameters. Write the single rays with inward angles \(e,h\) measured toward that side from their respective pivot-to-pivot segment directions. To check the signs directly for the first, let \(y\) be the distance from its pivot to the opposite outer mate. The projected outer mate is at \((y^2/(2D), y\sqrt{1-y^2/(4D^2)})\). The single's low distance to that mate gives
\[
       2y\sqrt{1-y^2/(4D^2)}\sin e \ge
         \delta+y^2(1-\cos e/D).
\]
Hence \(\sin e\ge\sqrt{\delta\sigma/D}>(5/4)\sigma\), since \(\delta\ge(2-\sigma)\sigma\) and \((2-\sigma)/(1+\sigma)>11/7>25/16\). The disk about the opposite pivot gives \(\cos e\ge D/2\). The other angle has the same constraints. Let \(\sin\ell=(5/4)\sigma\), \(\omega=\arccos(D/2)\). On \([\ell,\omega]^2\) the excess of their pair square over \(1-p\) is the separately strictly convex expression
\[
       2\{(D-\cos e)(D-\cos h)-\sin e\sin h\}.
\]
All four corner values are negative: \(D-\cos\ell<7\sigma/6\) by rationalizing and \(\sigma<1/6\), \(\sin\omega>4/5\), \(D-\cos\omega=D/2<7/12\), and the upper diagonal is \(D^2-2<0\). In particular at the lower diagonal \(7/6<5/4\), and at the mixed corners \((7/6)(7/12)<(5/4)(4/5)\). Thus the pair lies strictly below \(d\). This supplies the adjacent-pivot exclusion without the large-sum assumption.

The remaining one-selected-side counting is the local count of [2640 §3][bare], [2672 §4][pure], with the support cap of §1. If just one seam bracket is bad, its pivot is the other support, whose bad ordinary bracket puts the first support at the matched terminal leaf of that jump. Two bad ordinary brackets force a shared jump unless both supports are the bare endpoints: other pairs of jumps share at most one terminal center and unordered component pairs do not repeat. Same-support singles cannot tie because neither of their brackets can be bad. Thus a matched path single pair can only be paid from its actual unselected-side support; a cross-component single pair would need both opposite brackets unselected, impossible. The unselected pivot's only useful extreme has potential partners the matched single and selected double with a common support, hence at most one tie. At an unselected leaf the matched pivot cannot tie its single: its selected bracket is good, and its other bracket (seam at the next interior pivot, or a fork's other ordinary bracket) has no applicable opposite support. Thus that leaf can only tie the one selected double, at most once. There are two such nominal expenses per ordinary jump and one path expense at either bare jump. Bare singles nominate at most two expenses across both jumps: one extreme per missing bracket, deduplicated for a singleton, every possible unpaid partner having the opposite bare support. Only the two bare jumps share two terminal centers; the opposite-shore conditions on two cross-jump doubles need two distinct shared centers, and only one double was selected at each. Thus double–double contacts add at most one.

Each of the \(v_P\) actual restored path-pivot mixed double charges recovers a distinct nominal path expense. In the above path entry the double is on selected ordinary \(R,P_2\), its outside target is \(P_4\), and the opposite unselected path leaf is \(P_1\). The actual target \(P_4\) is unit to \(P_1\) by the original switch. A single at \(P_1\) is below one from \(P_4\) because the single has only \(P_1\) as support. The support cap at \(P_1\) prohibits the charged double from also tying a \(P_1\) single. This removes that leaf's only potential expense. Every corresponding leaf occurs at only one jump; two mixed charges by the same double from distinct longer terminal pivots would repay two distinct opposite path leaves, not the same expense.

The \(v_B\) restored bare mixed charge count is repaid separately by [2672 §4][pure]'s pooled argument: with split selected sides a charge empties that endpoint's candidate single list, losing one missing-bracket expense. With both selected sides at one bare endpoint, a charged double's actual outside target is unit to the other bare endpoint by the full leg at the opposite jump; the cap forbids that double tying a single there. Only the remaining doubles can contribute there, each once, so at most \(2-v_B\) bare-single expenses. These are different charges from the opposite path-leaf repayment. Altogether supported-only pairs cost at most \(2k+1-v_P-v_B\).

There are \(t\) actives, \(e\) singles and \(k\) distinct ordinary doubles, so \(n=t+e+k\). Summing with (2) yields the asserted \(n-L-(k-1-a_3)\). The diameter forest is rare. All comparisons use the original scales and true slots; neither a five-site F1 palette exclusion nor a minimum or closure theorem for longer paths was imported.

The exact source hashes are in `sources.sha256`; verify the two packet leaves with **sha256sum -c 2680.sha256**. This argument is analytic without an executable search or a claimed equality construction.

[word]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[local]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[bare]: https://github.com/blakestone-x/math/blob/aec7c6510c9f11794b65b5e963c9415347e423dd/Erdos-132-convex-lattice/saturated-no-cut-one-edge-third-rank-2640/theorem.md
[five]: https://github.com/blakestone-x/math/blob/c0958f9e3d5179860253ec4c22f862150682cdf8/Erdos-132-convex-lattice/five-site-interior-zero-seam-multiedge-paths-2652/theorem.md
[pure]: https://github.com/blakestone-x/math/blob/7bda4a2ebe292763bb625b18d3de2240b859cac0/Erdos-132-convex-lattice/low-ratio-p3-one-edge-shoulder-2672/theorem.md
