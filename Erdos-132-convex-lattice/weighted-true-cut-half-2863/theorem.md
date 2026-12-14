# An active pivot and its inward mate occupy two slots on a cut arc

**Theorem 2863.** Let $S$ be 21 distinct planar sites with exactly two diameter components containing edges. Call a positive distance *rare* if at most 21 unordered pairs realize it. Normalize the two greatest realized distances to $D>1$ and one. A diameter endpoint is **active**; a **cut** is a unit pair $U,V$ of diameter-isolates. A **selected pivot** is an active site $Z$ with two different diameter mates $L,R$ such that a diameter-isolate $Y$ is unit from both.

Suppose there are not two different rare distances. For **each actual cut** and **each open half-plane** bounded by its line, let $a$ be the number of actives there and $s$ the number of those actives that are selected pivots. Then
$$
                 \boxed{\quad a+s\le7.\quad}                         \tag{1}
$$
If $a+s=7$, **each** of $U$ and $V$ has a unit neighbor among those $a$ actives. Thus a missing contact at either end gives $a+s\le6$. Summing the two sides bounds the total number of actives plus selected pivots by $14$, less one for each side with a missing contact. These two contacts, when both occur at weight seven, use different actives.

The weights here do not count other cut endpoints, ordinary-jump doubles not arising from a selected pivot, or other diameter-isolates. All multiplicities and ranks are measured in the original set, even when taking a sublist. This is a restriction with a genuine cut, not an exclusion of all cuts or a solution of the unrestricted order-21 case.

**Method.** The earlier [2454][arc] counts actives and cut endpoints on a convex arc. Here each selected pivot is expanded to a pair: its own position and the position of the inward isolate, which is not assumed to be on the convex hull. We use a different reading order at the two ends of a chord. The ranks then obey a one-bit extension rule on sufficiently full arcs. Rigid distance comparisons and exact cubic Gram identities exclude the profiles with pairs. We retain possible endpoint ties with the cut itself. See [sources and replay](sources.md).

## 1. The original geometry

Assume failure as in the theorem. Write the actual lengths in increasing order as
$$
                  m=\lambda_1<\cdots<\lambda_8=d<\lambda_9=1<\lambda_{10}=D .
$$
These ten ranks, the sole short label $m$ at most $w=\sqrt{D^2-1/4}-\sqrt3/2$, and the selected-seam formulas below follow from [2795][seams], [2803][span] and their original order-21 reductions. We use the scale argument of [2812, §1][scale] before its final no-pin restrictions. In detail:
* The original diameter graph is a forest, at least one component is not a star, every nondiameter label occurs on at least 22 pairs, $1/13<m<w<1/5$, and $16/15<D<7/6$.
* There is a selected seam in the original set (not necessarily on the side being studied). For every selected pivot $Z$, its two defining mates $L,R$ have a common span $\ell=LR<1$ and the inward isolate has $ZY=m$. In particular
$$
        D-1<m,\qquad D^2-1=m^2+2fm,\qquad f=\sqrt{1-\ell^2/4}>\sqrt3/2 .
                                                                    \tag{2}
$$
* The supports of $Y$ are precisely $L,R$, by the supported mixed matching and two-partner bound [2797][mixed]. No cut endpoint can be at the minimum from an active, and $Y$ is at the minimum from no different active. The two members of such a pair $Z,Y$ will be called outer and inner, respectively. An active has at most one such inner member. Active minimum pairs are true degree-one siblings by [2787][siblings]. By the rich-minimum inequality [1319][ratio], $\lambda_2^2\le (2+\sqrt3)m^2$.

Fix $U=(0,0),V=(1,0)$, and reflect if needed to study the upper open half-plane. Every other site is in the unit disks about both, with abscissa strictly between 0 and 1. Two nonendpoints in the same closed half have mutual distance strictly below one: taking the one of greater absolute height $(x,y)$, the squared distance is below $\max(x,1-x)^2+y^2\le1$. Thus all actives are on open halves, opposite their diameter mates. Each inward isolate $Y$ is on the same side as $Z$, opposite $L,R$. These are the cut geometry facts of [1960][cut].

Every third site is strictly closer to $Y$ than to $Z$. Indeed use coordinates with $L,R=(\pm b,0)$, $b=\ell/2$, $Y=(0,f)$ and $Z=(0,f+m)$. A third site $(x,y)$ at height $y\ge h=f+m/2$ is farther than one from the farther mate, hence at distance $D$. It is at most one from the nearer mate, since the other intersection of the two diameter circles is too far from $Y$. Averaging the two squared distances gives $x^2\le m^2/4$, but their difference gives $4b|x|\ge D^2-1=2hm$, impossible since $h>b$.

### The two endpoint orders

Form one block per active on the chosen side, including its inward member if selected. We may restrict to a subset of the blocks. For a point $P$ on this side consider the pair $(UP,VP)$. Distance to any fixed site in the opposite open half increases strictly under a coordinatewise increase in this pair with at least one coordinate increasing strictly. For example at fixed $UP$ the angle from $UV$ increases with $VP$; its sum with the opposite point's angle at $U$ is in $(0,\pi)$, giving a strictly increasing distance by the cosine law. The other partial increase follows by reversal. For simultaneous increases interpolate linearly in the two lengths: the strict triangle inequalities with 1 and the two unit upper bounds persist and the two partial derivatives are positive in this domain.

Consequently no active's endpoint pair is dominated by another one: its diameter mate on the opposite side would see a larger length. The only possible dominator of an inward member is its own outer member, since both its supports would have to be at distance $D$ from the dominator. The other intersection is impossible, as above. Both coordinates increase strictly from inner to outer. Distinct sites on one open half cannot have equal endpoint pairs.

Thus the blocks are strictly ordered from left to right by **increasing** $U$-distance and **decreasing** $V$-distance; within a two-site block both distances are greater at the outer member. To see there is no interlacing, a third point between the inner and outer in $U$-distance would have to be both below the inner and above the outer in $V$-distance. The abscissas between different blocks are strictly increasing too, by subtraction of squared endpoint distances.

### A missing rank at the opposite endpoint

Suppose $UY=m$ for an inward member. Then
$$
                                   VY<d.                              \tag{3}
$$
Use $Y$ as origin and write $U=mu$, $Z=mz$, $V=-tv$ with $u,z,v$ unit vectors and $t=VY$. For each unit support $E=L,R$, the inequality $VE\le1$ gives $(-E)\cdot v\ge t/2$. Since $-(L+R)=2fz$, this gives $z\cdot v\ge t/(2f)>t/2$. Also $c=u\cdot v\ge z\cdot v$ from $VU=1\ge VZ$. Thus $1=t^2+m^2+2tmc$ gives $t^2<1-m$.

Reflecting $u$ in the line of $v$ gives $u\cdot(-E)\ge 2c\,v\cdot(-E)-1\ge ct-1$. Hence
$$
        UE^2-t^2\ge2m(m+2tc-1)=2(1-m-t^2)>0 .
$$
At least one of $UL,UR$ is strictly below one: a second unit intersection besides $Y$ would be at distance $2f>1$ from $Y$, which is impossible for an isolate. This proves (3); the reversed assertion holds as well.

There are at most nine slots in the half by the $U$-ranks. If there were nine, both endpoint lists would be full. The nearest to $U$ must be an inner $Y$ at $m$. In $V$-distance only its own outer member can exceed it, so $VY=d$, contradicting (3). Thus at most eight slots remain.

## 2. One-sided protection and nested rank intervals

An active is strictly exposed by the tangent to a diameter disk centered at a mate, and that disk covers the entire set. For an inner $Y$ we need the following weaker fact: **one** of its unit support disks contains $U,V$ and every site in the retained blocks to its right. Another does so to the left.

To prove this, label its two active supports $L,R$ in increasing abscissa on the lower half. Applying the endpoint ordering there gives $UL<UR$ and $VL>VR$. The perpendicular bisector through $Y$ meets $UV$ in an interior point $B$. If a site $P$ in a later block misses the disk at $R$, then $PR=D$ and $PL\le1$ since it is not the outer member. Thus at its height $P$ is strictly left of the line $BY$ (the side of $U$). But $x_P>x_Y$.
* If $P$ is no higher than $Y$, it is to the right of $UY$ and therefore inside the triangle $UBY$, covered by the disk at $R$.
* If $P$ is higher, at the height of $Y$ the segment $BP$ is left of $Y$ and $VP$ right of $Y$. Thus $Y$ is inside the triangle $BVP$, impossible since the unit disk at $L$ covers the triangle and strictly exposes $Y$.

This proves the right-hand assertion and reflection proves the left-hand one.

Take three different blocks in order and a point $P,Q,R$ from each respectively. We have
$$
                                  PQ<PR .                             \tag{4}
$$
Indeed, replace $Q$ by its outer member $Q'$ if necessary; this only increases $PQ$. The four points $U,P,Q',R$ are in that strict convex order. To see the order directly, $P$ is exposed with respect to $U,V,Q',R$ by the right-hand disk just proved or by its diameter disk. So it is above $UQ'$ at its abscissa: otherwise it belongs to the triangle $UVQ'$. Likewise $Q'$ is above $UR$ by active exposure. Also $R$ is strictly farthest of the three from $U$, and $U$ is leftmost. Thus $UQ'$ and $PR$ are diagonals. Their strict sum inequality gives
$$
                 UQ'+PR>UR+PQ',\qquad UR>UQ',
$$
proving (4). The same argument works with $R=V$ instead of a final block: $UR\ge UQ'$ suffices and $V$ is rightmost. Extension to the left follows by reversing the picture. For the fixed point $U$ itself, (4) into later blocks is just the radial order; the very last extension to $UV$ may **tie** and will not be charged. The same convention applies at $V$.

### Slot convention

First use $U$ and the chosen $k$ open slots, **not** $V$. Start at index 0 for $U$. The left-endpoint reading $L_i$ lists the sites of each block outer first, inner second. The right-endpoint reading $R_i$ reverses just the two-site blocks. For $i<j$ in different blocks let $r(i,j)$ be the actual rank of $L_iR_j$.

Every one-slot extension of such an interval increases its rank strictly. Across blocks this is (4) or its reversal; within a block this is the strict outer-versus-inner comparison. One can shrink to a one-step interval across two blocks by choosing a boundary between them, and extend to $[0,k]$. We will use just two cases:
* $k=7$ and $U$ has no unit contact in the chosen blocks, so $r(0,k)\le8$;
* $k=8$ with $r(0,k)\le9$, allowing a unit contact.

Thus
$$
        r(i,j)=j-i+\epsilon(i,j),\qquad \epsilon(i,j)\in\{0,1\},       \tag{5}
$$
and the bits are nondecreasing under interval extension. The two sites **within** one block have rank one separately; no bit is used there. The reading convention compares different choices at the two ends, not distances in a fictitious sorted configuration.

All these assertions hold on deleting entire blocks: the endpoint order is inherited, the original witness disks still work, and the rank comparisons hold even between formerly nonneighboring blocks. Slot indices are recounted but actual labels do not change. If $k=8$ and there is a two-site block and also a singleton at the last end, delete the last singleton. It was the unique farthest block from $U$; the seven remaining slots are strict there and still have a two-site block. If the first block is a singleton use the mirror argument from $V$. Thus for $k=8$ with pairs it remains only to consider words beginning and ending with a pair.

## 3. Exact rank profiles with paired blocks

The finite proof below uses [verify.py](verify.py), with exact integers throughout, and the [replay](replay.txt). We describe all reductions.

1. Enumerate the compositions of $k$ into ones and twos as just specified. Assign the bits (5) in increasing interval length, requiring each bit to dominate the already assigned immediate subintervals from different blocks. An adjacent interval between an active and a different block's inner site, or an active and $U$, cannot have rank one by [2797][mixed]. The within-block rank is fixed to one.
2. Apply rigid transport below to these $k+1$ sites. Then restore $V$. The distances to $V$ in left-endpoint reading on the $k$ slots must be strictly decreasing, with values from ranks 1 through 9. Try every such choice. An active cannot meet $V$ at rank one. Impose (3) and its mirror for inner sites and require $PQ<PV$ for $P,Q$ from successive or separated blocks in this order, by (4). The additional entry $UV$ has rank nine **without** an inequality against the largest listed ranks. Apply rigid transport again.
3. For every remaining matrix, a linear combination of exact cubic Gram minors contradicts $m>0$.

**Rigid transport.** The only orientation signs required are for three sites from distinct blocks in order, including either end singleton when present, with middle site active. They have negative determinant in the upper-half coordinates: the middle site must be strictly above the segment between the others by active exposure, as it cannot be in their convex hull with $U,V$. Its abscissa is intermediate.

For each ordered pair mapped to an ordered pair of equal length, a prescribed orientation sign fixes an isometry of the plane. We need not assume this isometry preserves the whole set. Starting with these two correspondences, force a further correspondence when the distances to three already mapped noncollinear sites agree, or when those to two mapped sites agree and the known side signs select the same intersection under that isometry. These are the usual three-center uniqueness and two-circle intersection tests. A forced correspondence must respect **every** previously mapped distance and every known orientation with two previously mapped sites. A disagreement rules out the matrix, since the specified isometry taking the initial pair to its image always exists. Only a subset of possible consequences is needed.

**Gram obstruction.** Write $z_i=\lambda_i^2$ and $z_0=0$. For the symmetric rank matrix $M$ with diagonal zero, the matrix
$$
 G_{ij}=z_{M_{0i}}+z_{M_{0j}}-z_{M_{ij}},\qquad i,j>0
$$
is twice the Gram matrix of the actual points translated by $-U$. Thus every $3\times3$ minor, including those with different row and column sets, vanishes. Only $z_1,\ldots,z_9$ are used. The checker expands these determinants in the 165 degree-three monomials, with $z_1^3$ last. Integer row elimination, dividing out only nonzero common factors, gives a nonzero multiple of that last monomial alone in the row span. This would require $m^6=0$. The test is over the rationals, not a rank test modulo a prime.

| $k$ | words | profiles | after transport | extensions | after transport | Gram exclusions |
|---:|---:|---:|---:|---:|---:|---:|
| 7 | 20 | 716 | 33 | 298 | 30 | 30 |
| 8 | 5 | 2431 | 87 | 22 | 12 | 12 |

## 4. The all-active case

Here the $k$ open slots are the full active list on this side. Write $P_0=U,P_1,\ldots,P_k$ for this chain. The same bit enumeration and the first transport check give the following. The two alternatives in each row exhaust the transport survivors.

| $k$ | profiles | survivors | $P_1P_2=P_2P_3=m,\ P_1P_3=\lambda_2$ | every span $j$ has rank $j+1$ |
|---:|---:|---:|---:|---:|
| 7 | 429 | 4 | 3 | 1 |
| 8 | 1430 | 4 | 3 | 1 |

The first alternative is impossible. By [2787][siblings] the three sites are leaves at the same diameter mate, since the middle one has only one mate. Their two equal consecutive chords give
$$
               (P_1P_3/m)^2=4-m^2/D^2>4-1/25>2+\sqrt3 ,
$$
contrary to the rich-minimum bound.

In the last alternative the successive sides are all $\lambda_2$ and successive two-step chords are all $\lambda_3$. All active sites and both cut endpoints are strictly exposed, so the chain makes equal positive exterior turns $\delta$ in one direction. It therefore lies at step $\delta$ on a circle of radius $R$ (equivalently, the direct isometry advancing the first edge is a rotation and advances every edge). The sum of its $k-1$ internal turns is less than $\pi$: on closing by $V,U$, the sum of the exterior turns at the open sites is the sum of the interior angles at $U,V$, both acute by the abscissas. The strict increase of chord lengths through span $k$ gives
$$
         \sin(k\delta/2)>\sin((k-1)\delta/2),\qquad
         t:=\delta/2<\pi/(2k-1)\le\pi/13.
$$

A nonstar tree contains a three-edge path. Its internal vertices are on opposite sides of the cut. Hence some opposite active $W$ has two diameter mates in the open chain. It is not the circle center, since $WU\le1<D$. Its diameter circle cuts the chain circle in those two mates. They must be consecutive: if not, $U$ and an intervening point lie on the two different arcs determined by them, and one arc lies strictly outside the diameter disk. Write $s_0>0$ for the distance from $W$ to the chain center. On the perpendicular bisector, $W$ is opposite the short-arc midpoint across the center: a neighboring chain point one step beyond the two mates would otherwise be farther from $W$. Such a point exists, possibly $U$. Its distance from $W$ is strictly less than $D$, hence at most one. Comparison gives
$$
 \begin{aligned}
 D^2-1&\le 2Rs_0(\cos t-\cos 3t)=2(s_0/R)\cos t\,\lambda_2^2,\\
 D^2&=(s_0+R\cos t)^2+R^2\sin^2t,\qquad \lambda_2=2R\sin t .
 \end{aligned}
$$
Set $c=22/91>\sin t$. Using $D<1+m$ and $m<\lambda_2<2m$ gives
$$
 \begin{aligned}
 D^2-1
 &\le 4D\sin t\cos t\,\lambda_2-2\cos^2t\,\lambda_2^2\\
 &<2m\big[4c(1+m)-2(1-c^2)m\big]<m(1.73+m).
 \end{aligned}
$$
The bracket is positive and the last comparison after division by $m$ is affine, checked at $1/13,1/5$ in the verifier. This contradicts (2).

We have excluded eight slots even with a unit tie, and seven when one endpoint has no unit contact with an active on that side (choose that endpoint as $U$). The only nonactives counted are inner members, which cannot have a cut partner. With seven slots there are at least four blocks, so unit contacts with the two endpoints must use the outermost active at opposite ends of the order. This proves (1) with its equality restriction. $\square$

[cut]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[seams]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/c39a548468f5773eab56f8f055c77ee0c0f45465/Erdos-132-convex-lattice/rich-minimum-nonstar-cut-arc-rank-bound-2454/theorem.md
