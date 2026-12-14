# A strict selected shared seam in three diameter components at twenty-one sites

**Theorem.** Let 21 distinct planar points realize exactly ten positive distances. Normalize the largest two to $D_0>1$ and one. Suppose there are exactly three nontrivial diameter components, and the minimum distance satisfies
$$ m<\sqrt{D_0^2-\tfrac14}-\tfrac{\sqrt3}{2}. $$
If distinct $L,R$ satisfy $UL=UR=D_0$ and a diameter-isolate $Y$ satisfies $YL=YR=1$, then two different distances occur on at most 21 unordered pairs.

The theorem concerns actual sites and actual ten positive ranks, without padding, pruning or a cut restriction. It is not an exclusion of either one or two components or an unrestricted twenty-one-site theorem. The geometric costs below come from the all-configuration arguments in [2426], whose final eleven-rank computation is not used.

## 1. Scale and path witnesses

Suppose fewer than two lengths are rare. By [2199] the diameter is a forest and the third largest length satisfies $d_0^2>1-p_0$ for $p_0=D_0^2-1$. All nine shorter lengths are rich. Their successive ratios, also going up to $D_0$, are at most two, with the first at most $\sqrt{2+\sqrt3}<1.932$, by [1319]. Put $q=UY$, $x_0=LR$. By [2695], $q>1/18$, the seam is the near unit-circle intersection, and its elementary contraction applies. We have $x_0<1$: a diameter in a different component crosses both spokes, so the other component's two chosen endpoints and $L,R$ form a strict quadrilateral with opposite sides that diameter and $LR$. The sum of the two diagonals strictly exceeds $D_0+x_0$ and is at most two. This argument applies to the two mates of any pivot.

At least one diameter component is a nonstar that is not a bare path on four vertices. Indeed three stars are excluded by [2183], one bare four-vertex path with two stars by [2180], and two or three bare four-vertex paths with the possible remaining star by [2172]. An edge counts as a star. These applications use the whole original graph and do not require no cuts.

As explained in [2426, §1], in a projective half-turn the diameter directions occur in the rolling order. Opposite extremal points of the active polygon advance monotonically, and at a diametral direction the two extremizers are unique. All diameters incident to a pivot form one consecutive interval, and each nontrivial component is a block of successive single-end advances. There are three jumps between blocks. Each costs an angle at least $2\arctan\sqrt{p_0}$, since the sum of the two oriented diameter vectors is a sum of two cross-component legs of length at most one. For any path $A-B-C-E$ of three diameter edges, the two consecutive fans span nonoverlapping angular intervals at the common central direction; the arc costs in angle units are at least $AC/D_0$ and $BE/D_0$. Ptolemy gives $AC\cdot BE\ge D_0(D_0-1)$ (the outer diameters cross, and $AE\le1$), so
$$6\arctan\sqrt{p_0}+2\sqrt{1-1/D_0}\le\pi.$$
This implies $p_0<.2046$: at that cutoff use $\sqrt{p_0}>.4523$, $D_0>1.0975$, $\sqrt{1-1/D_0}>.298$, and the seventh-degree alternating arctangent lower bound; these give
$$6(.4523-.4523^3/3+.4523^5/5-.4523^7/7)+.596>22/7.$$
Since $p_0=2q\sqrt{1-x_0^2/4}+q^2$ and $2(.866)/9+1/81>.2046$, it follows that $q<1/9$.

**Scale all lengths by $1/q$.** Then
$$ M=1/q\in(9,18),\quad D=D_0/q,\quad X=x_0/q,\quad
 f=\sqrt{M^2-X^2/4},\ H=f+1,\ P=2f+1=D^2-M^2,$$
$.86<D-M<1$, and the ten ranks are $\lambda_0,\ldots,\lambda_7=d_0/q,\lambda_8=M,\lambda_9=D$. Both $1$ and $X$ have actual indices $q_i,x_i\in\{0,\ldots,7\}$, possibly equal. The radial-frame coordinates are $U=(0,0)$, $Y=(1,0)$ and $L,R=(H,\pm X/2)$. For each other point $T=(a,\pm b)$ with $b\ge0$, write $r=UT,\ s=YT$, with $0<r-s\le1$ by contraction. Its ordered-by-size support contacts $\ell,g$ satisfy
$$
 a=\tfrac12(1+(r-s)(r+s)),\quad b^2=\tfrac14((r+s)^2-1)(1-(r-s)^2),\quad
 \ell^2,g^2=D^2+r^2-2Ha\mp Xb.                              \tag{1}
$$
If $g\le M$, these give $a\ge1+(r^2-1+Xb)/(2H)$ and $r\ge1$. In fact $a\le r$ would otherwise give $2Hr-r^2<2H-1$.

## 2. The cost gates

Throughout this section a cost is an angle multiplied by $D$. A chord $z$ on the radius-$D$ circle consumes cost at least $C(z)=z+z^3/(24D^2)$, by the arcsine series.

**Ordinary jumps.** Let $u,v$ be the two ordinary sides between the facing diameters, and $k,k'$ the two crossed legs, at a jump. The sides are low ($<M$): their endpoints are consecutive in the active polygon and on the same side of a diameter of the third component, so apply the quadrilateral strict diagonal-sum inequality just used at the seam. The legs are at most $M$. Ptolemy gives $uv\ge D^2-kk'\ge P$. The square of the difference of the two oriented diameter vectors is $u^2+v^2+2D^2-k^2-(k')^2\ge4P$. If $k=k'=M$, then $uv=P$ and that vector difference has length $u+v$: align one side horizontally, so the swapped distance data for the two endpoints of the other side give equal heights on the same side and abscissa difference $P/u$. If a leg is below $M$, the vector difference has square at least $4D^2-(M+\lambda_7)^2=4P+(M-\lambda_7)(3M+\lambda_7)$, since $u^2+v^2\ge2uv\ge2D^2-2kk'$. Thus each jump costs at least the cheaper of the last chord's cost and $C(u+v)$ over all low rank pairs with product $P$, but at least $C(2\sqrt P)$ in any case. Subtract the three jump floor costs from $\pi D$, and also bound the available internal cost by $\pi D-6D\arctan(\sqrt P/M)$.

**A path belt.** For a three-edge diameter path $A-B-C-E$ put $u=AC,v=BE$, both low by the same shared-mate test, and
$$ \alpha=2\arcsin(u/(2D)),\qquad \beta=2\arcsin(v/(2D)). $$
In the rolling order the directions of $B-A,B-C,E-C$ turn the same way by $\alpha,\beta$, respectively. The angle between $C-A$ and $E-B$ is therefore $\pi-(\alpha+\beta)/2$. Expanding $E-A$ with the central vector $B-C$ gives
$$
 AE^2=D^2-2uv\cos((\alpha+\beta)/2),\qquad uv\ge D(D-M)=PD/(D+M).
$$
The first equation is tested against a rank at most $M$, and the path costs at least $C(u)+C(v)$. The cosine in the checker uses cosine addition with $\sin(\alpha/2)=u/(2D)$, $\sin(\beta/2)=v/(2D)$. The two disjoint path turns cost at least $2\sqrt{PD/(D+M)}$ even without choosing their ranks.

If $U$ belongs to a star, choose the path inside a nonstar that is not a bare four-vertex path, and also charge $C(X)$ in the disjoint star. Otherwise one of $L,R$ has another mate. Indeed all mates of $U$ lie on the short arc between $L,R$ by the unit disk at $Y$. An intermediate mate cannot have a further diametral edge: its endpoint would have to be in each of the disjoint exterior flanks to cross both spokes, or an endpoint at a spoke mate would make a cycle. If both extreme mates were leaves, the component would be a star. Reflect to take $LT=D$ and use $R-U-L-T$. Its path chord labels are precisely $X$ and $r=UT<M$. In this case $T=(a,-b)$ with $b>0$ because it is at distance $D$ from upper endpoint $L$ while its distance to $R$ is at most $M$. With $z=r/D$, $e=z^2/2$ and $k=z\sqrt{1-z^2/4}$, the intersection identity $L\cdot T=r^2/2$ gives the additional record tests
$$ a=eH+kX/2,\quad b=kH-eX/2,\quad s^2=r^2+1-2a,\qquad TR^2=D^2-2Xb. $$
The last length is checked against a rank at most $M$. Only one possible record for the shoulder is required, not consistency with all other chart choices.

**Extra advance.** A component with $t$ original diameter edges has $t-1$ advances between successive internal diameters. A nonstar other than the bare three-edge path has at least three. The star alternative chooses the path in such a component; in the other alternative this component is either the seam component or a different one. When both tagged path turn intervals are adjacent advances in the original rolling order, there is an additional advance outside those two intervals and outside the seam-star charge, if present. Then charge $C(\lambda_0)$. Otherwise at least one of $u,v$ admits a split into two smaller low chords $z_1,z_2$ on the same short fan arc, given by
$$ z_1\sqrt{1-(z_2/(2D))^2}+z_2\sqrt{1-(z_1/(2D))^2}. $$
The test allows equal summands and relaxes the two alternatives to independent interval possibilities.

## 3. A necessary pair of two-entry flanks

Choose a diameter from each of the two components other than that of $U$. Their endpoints lie one on each of the two open active-polygon flanks from $U$ toward $L$ and from $U$ toward $R$, strictly on the corresponding sides of $UY$. This follows by the two crossings with the spokes, as in [2426, §3]. The two outside diameters cross each other, so their endpoint pairing reverses the two orders read starting at $U$.

For successive $V,W$ in one flank, the diagonal-sum inequalities in the cyclic quadrilaterals $U,V,W,W'$ and $V,W,Q,V'$ (for $Q=L,R$ and the chosen opposite mates $V',W'$) give
$$ UW-UV>D-M>.86,\qquad QV-QW>D-M>.86.$$
Equation (1), using the triangle bound $r+(\ell+g)/2\ge D$ at each endpoint, then gives $a_W-a_V>.86$. Both $\ell,g$ decrease by more than $.86$. Also $s_W>s_V$: using $a_W\le r_W$, $a_V\ge1+(r_V^2-1+Xb_V)/(2H)$ and $r_W>r_V+.86$ yields
$$ s_W^2-s_V^2>
 (r_V+.86)^2-r_V^2-2(r_V+.86)+2+(r_V^2-1)/H
 \ge(H-1)(1/H-.14^2)>0, $$
where $1<H\le19$. The same-sign distance between each pair along one flank is a rank at most $M$. Its records have $\ell<g\le M$, and strictly increasing radial rank indices. It suffices to find *some* opposite-sign pair at $D$ in which one entry admits a predecessor and the other a successor. The actual reversed pairing supplies one, whereas full simultaneous compatibility is not required for this necessary test.

## 4. Enumeration and exact replay

Let $e_i=\min\{j:\lambda_i-\lambda_j\le1\}$. The word conditions, record indices $e_i\le j<i$, and two-circle capacity per record are those in [2695]. Here 19 actual sites other than $U,Y$ require at least ten record cells. Use the same $A$ upper and $C$ lower recursion, now starting $C_0=\cdots=C_6=0,\ C_7=9-1.11,\ C_8=9,\ C_9=9+.86$. For the new lower seed, $D_0-1<q$, $p_0<.2046$, and $d_0^2>1-p_0$ give $(1-d_0)/q<(D_0+1)/(1+d_0)<2.098/1.891<1.11$: indeed $D_0<1.098$ and $d_0>.891$ by squaring. Again $C_j/9$ lower bounds the original $\lambda_j q$ for $j\le8$ only; at the first descent the only extra propagated value is safe since the first rank of the $D$ row is at least $D-1$ in the scaled units. The high-rank capacity of [2695] is unchanged: with both original radial labels at least $.8D_0$, the smaller gap lower bound is $.4-q^2/(3.2D_0^2)>.39$ in units of $q$, and the doubled bound $\sqrt{39}/8-q/(1.6D_0)>.70$ still gives sum greater than one. For $t=e_9$, the ranks $t,\ldots,8$ originally exceed $1-.14q$ and are at least $.8D_0$ since $q\le1/9$ and $D_0<1.1$. These ranks can never pair among themselves (span below $.14q$); remove such records from incoming and crossing counts. The ordered small-radius pair bound of [2695] is unchanged. This coarse test leaves 492 words out of 11,934.

Start from the normalized envelope intervals, restricting $M\in[9,18]$, $D\in[9,19]$, and set the proposed actual rank $q_i$ equal to one. For each word take all possible $q_i,x_i$ in $0,\ldots,7$. The interval contractor intersects outward with rank order, ratios, word inequalities, the metric formulas, $D-M\in[.86,1]$, and $\lambda_7^2\ge M^2-P$. The bound $p_0<.2046$ allows $\sqrt P/M<.453$. For angles use the seventh-degree lower arctangent polynomial as in §1. The cost tests of §2 are computed by interval lower bounds and an upper budget using $\pi<22/7$; the test that a proposed path has a smaller-chord split is a direct interval overlap over the pair of actual low-rank indices. Either the disjoint star charge plus possible path, or the nonstar path and a possible shoulder record, must survive.

For ordinary records use (1) to require $\ell$ a rank at most $M$ and $g$ a rank at most $D$, excluding a second simultaneous $D$ contact by the diameter bound. If $r=M$, a $D$ contact would make a subunit shared-mate chord actually unit, impossible by the quadrilateral argument in §1. If $g$ cannot equal $D$, use the necessary $r\ge1,\ a\ge1,\ g\le M$. When testing a flank record tighten $a,b$ by the full (1) bound. Allow record weight two only when $2b$ can be an actual rank. All mates of $U$ lie on the short arc between $L,R$, so their number is at most $\min\{2(9-e_9),x_i+2\}$, counting their distinct distances to $L$ up to $X$, including zero. The high-label prefix record bound is evaluated with the interval weights and the small-prefix ordered pair bound as above, discarding $D$ as a possible support contact when $2Xr<P$. For the dynamic flank test use same-sign distances along each list and the opposite-sign diameter $(a-a')^2+(b+b')^2=D^2$ across; the same record across may only be used if doubled.

The [checker](verify.js) uses outward intervals on the $2^{-16}$ grid, with exact safe integer tests, BigInt fallback for products, and corrective integer floor/ceiling and square-root tests. Sums and products of the finite coarse envelope use exact integer grid units; halving lower endpoints rounds down. Final monotone endpoints are restored after metric contraction, and rank overlap is tested by scanning all candidates. Every unresolved box is bisected in the widest independent rank coordinate; width at most one unit or depth 100 is reported open rather than removed. The 25 deterministic output shards use consecutive groups of 20 coarse words, with a shorter last shard. The full [replay](replay.txt) has zero open nodes across 6,736 roots and 994,309 splits, with maximum depth 34. No final eleven-label result is used as a dependency.

Run `node verify.js | diff -u replay.txt -` with Node 20 or later and no packages. An individual shard can be reproduced as `node verify.js 2` (replace 2 by a number from 0 to 24).

[1319]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2172]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/three-components-two-hinges-2172/theorem.md
[2180]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md
[2183]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[2426]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eleven-length-three-components-selected-seam-2426/theorem.md
[2426, §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eleven-length-three-components-selected-seam-2426/theorem.md#1-change-of-scale
[2426, §3]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eleven-length-three-components-selected-seam-2426/theorem.md#3-a-necessary-ordered-pair-of-flank-chains
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
