# A largest-nonunit-distance bound from short diameter windows

**Statement.** In the same 17-point diameter-forest residual as [batch 776](https://github.com/blakestone-x/math/blob/30a970ebaad53f720790a0d9c9fc2c41f41d276b/notes/Fathom-proof-batch-2026-12-09-776utc.md), assume there is a connected seven-edge diameter support. Normalize the diameter to 1, write $d$ for the largest nonunit distance, and let $k$ be the number of nontrivial diameter components. Put
$$
Q=2\arccos((1+d)/2),\qquad H=2\arccos d.
$$
Every such support satisfies $2Q+kH<\pi$. With the support word taken up to reversal and bank interchange, the strongest inequality from the disjoint-window packing below is $aQ+(k+b)H<\pi$, where $(a,b)$ is listed here. The last column is the approximate cutoff for $d$ in the single-component case; the inequality itself is exact.

| Canonical support words | $(a,b)$ | Cutoff at $k=1$ (approx.) |
|---|---:|---:|
| LLRLRR, LLRRLL | (2,0) | 0.793580 |
| LLRLLR, LLRLRL, LLRRLR | (1,1) | 0.835731 |
| LRLLRL | (0,2) | 0.866025 |
| LRLRLR, LRLRRL, LRRLLR | (3,0) | 0.875130 |

This leaves the full 17-point case open.

## Geometry

Use the [ordered endpoint banks and circular aperture](https://github.com/blakestone-x/math/blob/dc00fba38cd362c09071ed0af072618ccaed8446/Erdos-132-convex-lattice/n17-diameter-cover/forest-monochromatic-seven-edge/README.md). The seven chosen edges are $(A_i,B_i)$, with unit vectors $u_i=B_i-A_i$ ordered in a lifted semicircle. Each gap advances exactly one bank, giving a six-letter $L,R$ word without three equal letters in succession. Between chosen edges $i<j$, let $x=B_j-A_i$ and $y=B_i-A_j$. Then
$$
x+y=u_i+u_j,\qquad |x+y|=2\cos((t_j-t_i)/2),
$$
where $t_j-t_i$ is their angle span. When both banks advance, monotonicity makes the first crossing an edge of the selected staircase exactly when all $R$ steps occur before all $L$ steps; the second crossing occurs exactly when all $L$ steps occur before all $R$ steps. Any additional diameter pair on these vertices would create a cycle in the forest, so no other crossing is a diameter. Consequently a two-gap switch $LR$ or $RL$ gives exactly one unit crossed chord and an angle span at least $Q$. An interval with at least two switches has neither crossed chord unit and has angle span at least $H$.

For any packing of $a$ two-gap switch windows and $b$ windows of at least two switches, disjoint in their gap indices, the chosen support spans at least $aQ+bH$. It spans at most the total within-component aperture even if its edges are not consecutive in the full order. Add the $k$ seam/component lower bounds $H$ from the [circular aperture lemma](https://github.com/blakestone-x/math/blob/dc00fba38cd362c09071ed0af072618ccaed8446/Erdos-132-convex-lattice/n17-diameter-cover/forest-monochromatic-seven-edge/README.md#additional-exact-circular-aperture) to get $aQ+(k+b)H\le\pi$.

## Short word check and equality

The [standalone checker](verify-seven-edge-window-packing-779.cjs) enumerates 26 words, nine up to reversal and bank swap. It lists every disjoint interval packing by recursing on subsets of eligible intervals and testing gap masks. Taking the strongest weight uses $Q<H<2Q$ and $2H<3Q$ for $0<d<1$. Indeed $\cos(H/4)=\sqrt{(1+d)/2}>(1+d)/2=\cos(Q/2)$ gives $H<2Q$. For $x=H/6$ and $c=\cos x$, one has
$$
2\cos(2x)-1-\cos(3x)=(1-c)(4c^2-3)>0,
$$
which gives $Q/2>H/3$.

For the rows with $(2,0)$ or $(1,1)$, an optimal packing can leave a positive gap unused, so the inequality is strict. For $(3,0)$, equality forces each of the three two-gap windows to span $Q$. In each, triangle equality forces the middle unit edge to point along the sum of its two outer unit vectors. Thus it bisects their directions and all six gaps are $Q/2$, excluded by the [monochromatic support theorem](https://github.com/blakestone-x/math/blob/dc00fba38cd362c09071ed0af072618ccaed8446/Erdos-132-convex-lattice/n17-diameter-cover/forest-monochromatic-seven-edge/README.md).

For $(0,2)$ the word is $LRLLRL$ up to symmetry. Equality forces its two return windows each to span $H$ and to satisfy $x=y=(u_i+u_j)/2$. For a return window $LRL$ (or $RLR$ with the other crossed displacement), this gives the middle increment $u_{i+2}-u_{i+1}=(u_j-u_i)/2$. The chord directions give the same angular midpoint, and the chord lengths give middle gap $B=2\arcsin(\sin(H/2)/2)$ and equal flanking gaps $A=(H-B)/2$. Both windows therefore have the same two gap sizes. These are distinct: for $x=H/6\in(0,\pi/6)$, $\sin(3x)=\sin x(3-4\sin^2 x)>2\sin x$, so $B>H/3>A$. This is excluded by the [two-size gap theorem](https://github.com/blakestone-x/math/blob/dc00fba38cd362c09071ed0af072618ccaed8446/Erdos-132-convex-lattice/n17-diameter-cover/forest-seven-edge-four-plus-two-last704/seven-edge-gap-obstruction.md). This also shows why no equality assumptions from numerical rounding enter the bounds.
