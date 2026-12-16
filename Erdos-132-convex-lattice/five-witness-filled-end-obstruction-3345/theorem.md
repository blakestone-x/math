# A filled-end incompatibility at five witnesses

**Local lemma.** Let $1<D<263/250$, $p=D^2-1$, $0<\delta<p$ and $d=\sqrt{1-\delta}$. Suppose six distinct planar points satisfy
$$
AB=BC=CE=D,\quad AV=BX=XV=1,\quad CV=d,\quad
0<BV\le d,\quad BE,EV,AE\le1.
$$
Here concatenation denotes Euclidean distance. Suppose the sector from $BV$ to $BE$ at $B$ has angle in $(0,\pi)$ and contains the rays $BA,BC,BX$ (allowing its boundary). Then $XE<d$.

Place $B=(0,0)$, $V=(r,0)$, $r>0$, reflecting if necessary so the sector turns counterclockwise. Let $z=BE$, and $\theta_X,\theta_C,\theta_E$ be the angles of the respective rays measured from $BV$. Squared distances and the cosine rule in $BCE$ give
$$
\cos\theta_X=r/2,\qquad
\cos\theta_C=(r^2+p+\delta)/(2Dr),\qquad
\phi:=\theta_E-\theta_C=\arccos(z/(2D)).
$$
For the last sign the ray $BC$ is inside the sector, and $BC=CE=D$. Thus $0\le\theta_C<\pi/2$, $0<\cos\phi\le1/2$, and $\sin\phi>.86$. Throughout, decimals denote exact rationals.

The first coordinates of $A,X$ are $r/2+p/(2r),r/2$. Write their nonnegative second coordinates as $Y,Y_0$, with $Y_0=\sqrt{1-r^2/4}>0$. Subtracting squares gives
$$
A-X=\frac{p}{2r}(1,K),\qquad K=\frac{r-p/(2r)}{Y+Y_0}.
$$
If $r^2\ge p/2$, then $Y\ge Y_0\ge\sqrt3/2$ and $0\le K\le r/\sqrt3$. The stated cosine of $\theta_C$ is convex in $r$ on $[\sqrt{p/2},d]$. Its value at the left endpoint is below $(5/2)\sqrt{p/(2D^2)}$ and at the right equals $D/(2d)$. Both are below $.56$, using $p/D^2<.097$, $p<.107$, and $d^2>.893$. Hence $\sin\theta_C>.828$. The cosine addition formula gives $\cos\theta_E<.56/2-.828(.86)=-.43208$. For $r\le.73$, $K\le.73/\sqrt3<.43208$. For $r>.73$, the already obtuse angle and $EV\le1$ imply $r^2+z^2<1$, so $z<.685$. Then $\cos\phi<.3425$, $\sin\phi>.939$, and $\cos\theta_E<.56(.3425)-.828(.939)=-.585692<-1/\sqrt3$. Thus in either subcase $\cos\theta_E+K\sin\theta_E<0$.

If $r^2<p/2$, then $K<0$ and the same conclusion holds for $\theta_E\ge\pi/2$ (the sector has angle below $\pi$). Otherwise $\cos\theta_C>\sin\phi>.86$, so $r<(125/86)p/D$, giving $r^2/p<(125/86)^2(.097)<.21$. Now $r-p/(2r)<-1.38r$ and $Y+Y_0\le D+1<2.052$, hence $K<-1.38r/2.052$. Since $\theta_X\le\theta_E<\pi/2$, $\cos\theta_E\le r/2$ and $\sin\theta_E>.86$. The sum is again negative, by $1/2-1.38(.86)/2.052<0$.

Thus $E\cdot(A-X)<0$, and $AE^2-XE^2=p-2E\cdot(A-X)>p$. Using $AE\le1$ gives $XE^2<1-p<d^2$ as required.

## Upper-middle debit at a true end

Use a hidden-free original diameter forest with the three largest distances $D>1>d$, original weak minimum $\sqrt{D^2-1/4}-\sqrt3/2$, upper band $p-2(D-1)^2\le\delta<p$, and the five-witness scale. In the actual active and unit words of [3338][scale], take a true end with initial path vertices $A,B,C,E$. Suppose its jump is vacant of cut sites, has a genuinely bare opposite diameter $UV$ (with $U$ on $A$'s shore), and an ordinary double $X$ supported at the pivot $B$ and $V$. Suppose neither $A$ nor $B$ has a supported-single source. These two standard columns cannot both pay a $d$-pair after the separate direct or combined switch charges.

Indeed the reversed true cells $(C,B),(A,B),(U,V)$ and the upper vacant mixed-word exclusion at the scale in [3338][scale] leave XZ as the only ordinary fallback at the leaf, with $CV=d$ and the genuine passed unit $AV=1$ ([2081 scan][scan], §3, and [3344][end]). There is no cut exit; the considered double is supported at $B$, not $A$. At $B$ the only ordinary source is $X$; its port at $B$ leads to the true first inward same-row flank $E$ and would pay by $XE=d$ as in [3344][end]. The strict active-side comparison gives $0<BV<1$, hence $BV\le d$. The three pairs $BE,EV,AE$ are nondiameters. The convex active polygon gives the actual sector at $B$ between $BV$ and $BE$. If $X$ is outside the active polygon, the true unit–diameter crossing of [3285][local] inserts it across the opposite shore $AU$, leaving that sector unchanged (the scale inputs are checked in [3338][scale]). Thus the local lemma applies. No population conclusion from 3338 or 3344 is imported.

Without singles or cuts at the end, a double selecting the leaf instead leaves its pivot idle: the pivot has no terminal fallback of its own. This also holds if no double selects either end vertex. Hence in this setting a true end with a bare opposite diameter supplies an idle standard column among its leaf and pivot, whichever of those two vertices is selected. Credits for opposite ends count distinct columns when the path has order at least four.

## Application to one four-surplus class at W=17

Let a set of 21 points have the lengths and weak minimum above. Suppose its original diameter graph is a five-vertex path and five bare components, with the six remaining sites all ordinary doubles (no singles, cuts, pins or hidden leaves). In the upper middle band two lengths are rare.

The diameter is rare by the forest. If the unit is rich, choose an actual edge per component, giving six induced diameters and $D\le\sec(\pi/12)<26/25$ by the head-exchange argument of [3334][scale6]. The one-double-per-vacancy rule of [3202][cap], §3, gives one double at every jump. The original ledger of [3331][bill] gives at most four separate charges ($M\le4$), with no occupied strip. Of the 15 active bases, the true strict internal center is idle. The two end pairs of columns are disjoint from it and from each other, so the preceding argument yields at least two more idle bases. No second debit in a standard column can occur without a single, by [3331][bill]. The pure DD forest gives at most five internal pairs. Therefore $\mu(d)\le4+(15-3)+5=21$. No other outside population, hidden status or forest shape at $W=17$ is covered by this application. It does not resolve unrestricted Erdős #132.

Run `node verify.js` for exact constant checks; the geometry is established analytically above.

[scale]: https://github.com/blakestone-x/math/blob/54043d73ab1158009435935d4cb18350e8aab82f/Erdos-132-convex-lattice/five-witness-seven-path-all-deficits-through-19-3338/theorem.md
[end]: https://github.com/blakestone-x/math/blob/915cf9ccd60c06b245441aad52be7994f14d37ea/Erdos-132-convex-lattice/complete-four-surplus-w18-3344/theorem.md
[scan]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/high-deficit-arbitrary-diameter-forests-2081/scan.md
[local]: https://github.com/blakestone-x/math/blob/a892bfb0cf3c724c46ca3aa8e731637e12d7f6a3/Erdos-132-convex-lattice/one-bare-no-cut-idle-interior-3285/theorem.md
[scale6]: https://github.com/blakestone-x/math/blob/50720722317823010609f976d346a72c611def88/Erdos-132-convex-lattice/complete-four-surplus-w19-3334/theorem.md
[cap]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[bill]: https://github.com/blakestone-x/math/blob/38ccdf57c4bec74904e4d2364b6ea0d802ce8c1d/Erdos-132-convex-lattice/order-free-four-surplus-weak-minimum-3331/theorem.md
