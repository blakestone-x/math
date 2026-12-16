# The four-surplus weak-minimum diameter-forest criterion at W=18

**Theorem.** Let $S$ be a finite set of $n$ distinct planar sites with largest three distances $D>1>d$ and minimum distance at least $\sqrt{D^2-1/4}-\sqrt3/2$. Suppose the original diameter graph is a forest with $h\ge4$ nontrivial components. After suppressing strictly intermediate diameter-fan leaves, let a whole retained component be a path on $R\ge3$ vertices. If
$$
W=R+2h\ge18,\qquad n\le W+4,
$$
then two distances each occur on at most $n$ unordered pairs. There is no restriction on hidden leaves, marks, pins or cuts under these hypotheses. This is a conditional rarity theorem, not unrestricted Erdős #132.

## The only open row and its two required contacts

By [3334][four] it suffices to consider $W=18$. The original population bound of [3335][parity] permits at most two hidden leaves in any failure, and that theorem handles exactly two. [3342][one] handles one. The remaining original hidden-free row of [3335][parity] has $n=22$, $h=7$, $R=4$, six other components bare, six ordinary doubles, no singles, cuts or pins, and four absent marks. Its only empty gap is one end of the four-path, and at the other end the double selects the true terminal pivot on that path. Write the whole path as $A,B,C,E$, with the selected end at $A,B$. In the actual ordinary end jump let $U,V$ be the other bare diameter, with $U$ on the shore of $A$ and $V$ on the shore of $B$. Let $X$ be the actual double, so $XB=XV=1$.

In this row put $p=D^2-1$, $\delta=1-d^2$, and $\sigma=D-1$. By [3335][parity] we are in the upper middle band $p-2\sigma^2\le\delta<p$. Taking one actual diameter from each of the seven components gives seven induced edges. The head-exchange argument used in [3334][four] gives $D\le \sec(\pi/14)<103/100$: for the last comparison $1-(11/49)^2/2>100/103$, using $\pi<22/7$. Thus $p<.061$ and $d>.96$. All decimals below denote exact rationals.

By the original column and mark accounts of [3331][bill] and [3335][parity], there are at most four separate mark charges and at most one ordinary debit per active base. The crude idle count is two, since there are twelve bare endpoints plus two terminal pivots and at most twelve used support incidences. The six-double forest pays at most five internal pairs. Thus $\mu(d)\le4+(16-2)+5=23$ and richness requires equality in each bound. In particular a standard debit must be realized at both $A$ and $B$: $A$ is not among the counted idle candidates, and $B$ is used by the actual double. If any additional ordinary base were unused, there would be at least three idle active sites.

At $A$ there is no double support, since its only end jump selects the other shore. The literal upper-band augmented flank scan of [3306][switch] and [3297][vacant] leaves XZ as its only standard fallback: no cut or hidden leaf exists, all ordinary XYZ through a vacancy are excluded by the actual passed-leg comparison (even if its complementary leg is missing), and any direct or XYXY switch exception was paid separately. At this true end the reversed cells are $(C,B),(A,B),(U,V)$. The [2081 scan][scan], §3, XZ rule makes its paid pair $CV=d$, passing the real unit $AV=1$. At $B$ the only standard source is the double $X$: it must pay toward the opposite flank from the shared selected shore $BV$. The actual first flank inward from $B$ is its same-row neighbor $E$ in the true four-path. Equivalently $B,V$ are the two consecutive active supports of $X$; the two exterior slots lie past their unit block on its two ends, as in [3289][marked]. Thus $XE=d$. We will contradict these necessary filled-end requirements, independently of the opposite terminal leaf or the particular absent marks.

## A filled-end comparison

Take $B=(0,0)$ and $V=(r,0)$. The ordinary same-shore side satisfies $0<r<1$ by the strict active-side comparison in [3285][virtual], hence $r\le d$. Let $z=BE$; it is positive and at most one, since $BE$ is not a diameter in the true path. Also $EV\le1$, since this pair joins different diameter components.

Orient the positive half-plane toward the true wedge $VBE$ of the active polygon. $A,C$ are inside the wedge as active vertices. $X$, the genuine ordinary junction supported at $B,V$, is inside it as well (allow its boundary for this argument). Indeed the inward ordinary junction lies either in the active hull or, by the original disjoint unit–diameter crossing of [3285][virtual], across the opposite shore $AU$. In the latter case its insertion leaves the two sides incident to $B$ and their wedge unchanged. No virtual point is counted as an actual support. Let $\theta_X,\theta_C,\theta_E$ be the respective angles of the rays from $B$ measured from $BV$ in this wedge, whose width is strictly less than $\pi$. In particular
$$
\cos\theta_X=r/2,\qquad
\cos\theta_C=(r^2+p+\delta)/(2Dr),\qquad
\theta_E=\theta_C+\arccos(z/(2D)).
$$
The second relation uses $CB=D,CV=d$. For the last relation, $CB=CE=D$ and $BC$ lies inside the true wedge from $BV$ to $BE$. In particular $0<\theta_C<\pi/2$.

The first coordinate of $A$ is $r/2+p/(2r)$ by $AB=D,AV=1$; that of $X$ is $r/2$. With their positive ordinates $Y,Y_0$, put
$$
A-X=\frac p{2r}(1,K),\qquad K=\frac{r-p/(2r)}{Y+Y_0},\qquad
Y_0=\sqrt{1-r^2/4}.
$$
This identity follows by subtracting squared ordinates. We prove
$$
\cos\theta_E+K\sin\theta_E<0. \tag{1}
$$

If $r^2\ge p/2$, then $K\ge0$ and $Y\ge Y_0\ge\sqrt3/2$, so $K\le r/\sqrt3$. The cosine formula for $\theta_C$ is convex as a function of $r$ on $[\sqrt{p/2},d]$. At its lower end the value is less than $(5/2)\sqrt{p/2}<.54$; at the upper end it is $D/(2d)<.54$. Consequently $\cos\theta_C<.54$, $\sin\theta_C>.84$, while $\cos(\theta_E-\theta_C)\le1/2$ and $\sin(\theta_E-\theta_C)>.86$. Hence $\cos\theta_E<.27-.84\cdot.86<-.45$. For $r\le3/4$, this proves (1) since $(3/4)/\sqrt3<.45$. For $r>3/4$, the obtuse angle and $EV\le1$ give $r^2+z^2<1$ and $z<2/3$. Thus $\cos(\theta_E-\theta_C)<1/3$ and $\sin(\theta_E-\theta_C)>.94$, and $\cos\theta_E<.18-.84\cdot.94<-.60$. This proves (1) by $K\le1/\sqrt3<.60$.

If $r^2<p/2$, then $K<0$ and (1) follows for $\theta_E\ge\pi/2$. If $\theta_E<\pi/2$, we have $\cos\theta_C>\sin(\theta_E-\theta_C)>.86$. Its formula then implies $r<(125/86)p$ since $r^2+p+\delta<(5/2)p$ and $D>1$. With $p<.061$ we obtain $r^2<p/6$. Therefore $r-p/(2r)<-2r$, and $K<-2r/(D+1)$. As $\theta_X\le\theta_E<\pi/2$ by the wedge, we have $\cos\theta_E\le r/2$ and $\sin\theta_E\ge\sqrt3/2>.86$. Thus (1) follows again, since $1/2-1.72/2.03<0$.

It follows that $E\cdot(A-X)<0$. Subtract squared distances using $|A|^2-|X|^2=p$:
$$
AE^2-XE^2=p-2E\cdot(A-X)>p.
$$
But $AE\le1$, since it is not an edge of the diameter path. Thus $XE^2<1-p<1-\delta=d^2$, contrary to the required debit $XE=d$. This eliminates the last hidden-free row at $W=18$ and proves the criterion.

[four]: https://github.com/blakestone-x/math/blob/50720722317823010609f976d346a72c611def88/Erdos-132-convex-lattice/complete-four-surplus-w19-3334/theorem.md
[parity]: https://github.com/blakestone-x/math/blob/b53caf39aaa1614afb60befaba0bfb44aa505592/Erdos-132-convex-lattice/four-surplus-w18-endpoint-parity-3335/theorem.md
[one]: https://github.com/blakestone-x/math/blob/dd0f504a672452dd3527965d84f852c4bf385dc2/Erdos-132-convex-lattice/complete-one-hidden-w18-3342/theorem.md
[bill]: https://github.com/blakestone-x/math/blob/38ccdf57c4bec74904e4d2364b6ea0d802ce8c1d/Erdos-132-convex-lattice/order-free-four-surplus-weak-minimum-3331/theorem.md
[switch]: https://github.com/blakestone-x/math/blob/818113bb49443cb7db46a6206d34c7f66371a22e/Erdos-132-convex-lattice/upper-one-original-switch-3306/theorem.md
[vacant]: https://github.com/blakestone-x/math/blob/d263eb833810a0e4854989ad37f4347cc06fc3b2/Erdos-132-convex-lattice/upper-middle-missing-vacant-legs-3297/theorem.md
[scan]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/high-deficit-arbitrary-diameter-forests-2081/scan.md
[virtual]: https://github.com/blakestone-x/math/blob/a892bfb0cf3c724c46ca3aa8e731637e12d7f6a3/Erdos-132-convex-lattice/one-bare-no-cut-idle-interior-3285/theorem.md
[marked]: https://github.com/blakestone-x/math/blob/537a6219cc02e31de4636a6fc7a5fa639e7c4975/Erdos-132-convex-lattice/fully-marked-arbitrary-bare-upper-3289/theorem.md
