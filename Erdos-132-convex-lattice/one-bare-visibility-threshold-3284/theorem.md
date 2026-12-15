# The one-bare middle band up to the original visibility threshold

Let \(S\) be \(n\) distinct planar sites with three largest distances \(D>1>d\), put \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\), and assume the original weak minimum \(m\ge m_0=\sqrt{D^2-1/4}-\sqrt3/2\). Suppose that the original diameter graph is a forest with \(h\ge4\) nontrivial components, exactly one single-edge component, and an original retained path of order \(R\ge8\). Let \(c\) be the number of actual cut endpoints, with cuts meaning unit pairs of diameter isolates.

**Theorem.** If \(19p/20<\delta<p-2\sigma^2\) and \(n\le R+5h-2+c\), two distances are rare. The argument applies with or without actual cuts. Together with [3282][base] and [3283][prior] this takes the indicated original one-bare middle family up to the strict visibility condition \(D+d>2\). The upper region \(p-2\sigma^2\le\delta<p\) is not covered.

Suppose failure. Use the original equality (not a count on retained sites) from [3282 §1][base]: unit surplus is one, there are no hidden leaves, pins, selected seams or missing marks or arms, \(g=q\), and one actual ordinary double at each vacant jump. This uses \(\delta>2p/3\) and genuine original [1960][ledger] and [3202][vacancy] bookkeeping only. Six induced diameter edges give \(D\le\sec(\pi/12)<29/28\). Thus \(p<57/784,\ d^2>1-p,\ D^2<2d^2<1+d^2\), and \(D+d>2\) is exactly the strict upper condition in this scale range. The unchanged ordinary strip/column scan, outside order, and active fallback use precisely these scale conditions and original filled witnesses, as in [3282 §§2–3][base] and [2678 §§1–2][cols]. In particular we do not import the older global bound outside its band.

## Singleton strip

Write \(\gamma_0=(2-\sigma)/(2+\sigma)\), so \(p-2\sigma^2=\gamma_0p\). If both crossed active legs in an occupied singleton strip tie at \(d\), the exact marked-arm identity of [3282 §2][base] gives
\[
 \delta/(p+\delta)>1/2-(p+\delta)/18
 \ge 1/2-(1+\gamma_0)p/18=1/2-2\sigma/9
 >1/2-\sigma/4=\gamma_0/(1+\gamma_0).
\]
This contradicts \(\delta<\gamma_0p\). Thus the literal original strip count \(c-q\) persists; other occupied strip combinatorics are unchanged.

## Terminal mates and two special estimates

Use the exact marked-flank geometry of [3283][prior]. An original terminal nonstar pivot or bare endpoint \(U\) has a single true terminal diameter mate \(V\) with \(VP=VQ=1\), where \(P,Q\) are the immediate genuine polygon neighbors of \(U\) (actives or true cut endpoints). At the nonstar, the inward flag is an actual switch and the outward flag is a marked vacant leg or filled arm; at a bare end both directions are actual jumps. In fact \(PQ<1\) in these common-mate cases. At a nonstar, one neighbor \(P\) is the inward same-tree seam neighbor, different from the two facing terminal ends \(U,V\) at the outward jump. With an active \(Q\) across that jump an intercomponent unit would have to be an actual leg of that very jump, whose ends in the first tree are \(U,V\), not \(P\). With a cut \(Q\) an actual unit would be a filled arm of that same jump, with the same exclusion. At a bare end the neighbors come from different jumps. The two other components of those jumps are distinct and nonadjacent in the cyclic component order since \(h\ge4\); if both neighbors are active they cannot form a unit leg, and if one is cut it cannot have an arm to an active in the other jump's outside component. If both are cut, a unit between them would be a cut joining different jumps, impossible. The statement uses original marks and arms, including [1960][ledger] and [2678 §1][cols]; it is not asserted for arbitrary opposite neighbor points. At a true unhidden star pivot the two actual unit witnesses are distinct leaves and reversed in ray order, as in [3283][prior].

### One single at a nonstar/bare cannot tie both flanks

If an actual single \(X\) has \(XP=XQ=d\), write \(L=XV\in[m_0,d]\) (the genuine single has no second support). Use coordinates \(X=(0,0)\), \(V=(L,0)\), \(U=(-a,r)\), with
\[
 a=(p-L^2)/(2L),\quad r=\sqrt{1-a^2},\quad
 P,Q=(L-v,\ \pm\sqrt{1-v^2}),\quad v=(\delta+L^2)/(2L)>0,
\]
reflecting so \(U\) lies above the axis. From \(PQ<1\) we get \(v>c_0=\sqrt3/2\). As \(L^2-\sqrt3 L+\delta>0\), while its convex quadratic is negative throughout \([1/20,1]\) by the two endpoint bounds \(\delta<57/784\), this forces \(L<1/20\). Also \(v<a+L\) since \(\delta<p\), and weak minimum gives \(a\le c_0\) from \(p=m_0(m_0+\sqrt3)\). Hence \(a>c_0-L>4/5\). Put \(s_1=c_0-a\ge0\), \(H=r-1/2\). Integrating \(a/\sqrt{1-a^2}\) from \(a\) to \(c_0\) gives \(4s_1/3\le H\le\sqrt3s_1\).

The original ray \(UX\) is strictly inside the polygon angle, so the positive-ordinate neighbor satisfies \(\sqrt{1-v^2}>r(v-L)/a\). With \(v>c_0\) this implies \(r<(1/2)a/(c_0-L)\), whence \(H<(L-s_1)/(2(c_0-L))\) and \(s_1<L/3\). Now vary \(v\) from \(c_0\) to \(v_*\), where the positive-ordinate neighbor first meets the ray \(UX\). Its circle ordinate decreases strictly and the line ordinate increases; at \(v=a+L\) the former is below \(r\), so \(v_*\le a+L\) and the actual \(v\) is strictly inside the interval. The squared distance to \(U\),
\[
 (v-L-a)^2+(\sqrt{1-v^2}-r)^2,
\]
is strictly convex as a function of \(v\). At \(v=c_0\) it is at most \((L-s_1)^2+3s_1^2\le L^2-(2/3)Ls_1\). The exact relation \((L-m_0)(L+m_0+2c_0)=2Ls_1\) and \((L+m_0)/(L+m_0+2c_0)<1/3\) bound this squared distance by \(m_0^2\), including \(s_1=0\). At \(v_*\) the neighbor is between \(U\) and \(X\) in the same ray, so its distance to \(U\) is \(1-\sqrt{1+L^2-2Lv_*}\le1-\sqrt{1-p}<m_0\): the last inequality uses \(2m_0<2-\sqrt3\). Strict convexity now contradicts the actual minimum on the pair from \(U\). No sign claim about an imaginary seam junction is needed.

### One double or exit at a nonstar/bare cannot use the special column

In the notation of [3283][prior] for this pair, the true unit source \(X\) has \(XP=1,XQ=d,VP=VQ=1,UX=1,UV=D\). Let \(L=XV\in[m_0,1]\), put \(X=(0,0),V=(L,0)\), and write \(u=(L-p/L)/2,\ z=(L-\delta/L)/2\) for the abscissas of \(U,Q\). The abscissa of \(P\) is \(L/2\), and \(u<z<L/2\). The actual two rays \(UX,UV\) are strictly inside the true wedge, so \(u<0\); reflect so the ordinate \(r\) of \(U\) is nonnegative. The upper neighbor is above \(UV\), hence has positive ordinate. The lower neighbor is below \(UX\); it has negative ordinate immediately unless it is \(Q\) with \(u<z<0\). There
\[
 |z/u|=(\delta-L^2)/(p-L^2)
 <1-\frac{2\sigma^2}{p-m_0^2}
 =1-\frac{2\sigma^2}{\sqrt3m_0}
 \le1-\sigma<d ,
\]
since \(m_0\le2\sigma/\sqrt3\) follows by evaluating \(m_0(m_0+\sqrt3)=p\). Thus its positive ordinate \(\sqrt{d^2-z^2}\) is larger than \(r|z/u|\), the line's ordinate, so is not its actual ordinate. The two neighbors are on opposite vertical halves. As \(|L-\delta/L|\le\sqrt3\), using \(\delta<p\) and \(L\ge m_0\), their separation is at least
\(\sqrt{1-L^2/4}+\sqrt{d^2-(L-\delta/L)^2/4}>\sqrt3/2+\sqrt{1-57/784-3/4}>1\), a contradiction. The reasoning does not divide by the ordinate \(r\), so also covers the collinear case.

## Star pivot

Keep the reversed exact witness order of [3283][prior]. For a positive signed complementary gain at a span \(z\le d\), the sine gain is at most \(\sigma(z-c_*/z)/(2D)\), where \(c_*=(D+1)(1-D\delta/p)>0\) since \(D\gamma_0<1\). For \(z\ge\sqrt\delta\) the original positive arcsine multiplier is at most \(K=(1-1/(4d^2))^{-1/2}\), giving an angle gain at most \(K\sigma d/(2D)\). For \(z<\sqrt\delta\), the larger sine \((z+\delta/z)/2\) is below \(183/200\): by convexity compare \((z+p/z)/2\) at \(m_0\) and one, and use \(m_0<p/\sqrt3<48/1000,\sqrt3/2<867/1000\). Its arcsine multiplier is \(<5/2\), and \((5/2)z<(5/2)\sqrt p<d\), so the same angular upper bound holds. The alternate unit flank in an attempted double or exit gives a negative term. Therefore the two gains sum to at most \(K\sigma d/D\), whereas by the reversed actual mate order they sum to the mate angle \(\phi\ge m_0/D\). The same rational estimate as [3283][prior] gives \(Kd\le(2/\sqrt3)(1-\delta/4)\) for \(\delta<1/10\), and \(m_0/\sigma\ge(2/\sqrt3)(1-\sigma/6)\). Since \(\delta>19p/20\), this is impossible.

## Conclusion

All special columns keep their one-unit saving, with ordinary columns unchanged. Use the identical disjoint sizes and Hopf–Pannowitz diameter bound for pairs within \(F\) from [3283][prior]. The strip, exterior column, and within-\(F\) counts give \(\mu(d)-n\le n-R-5h+2-c\le0\), contradiction. No statement about the remaining near-\(p\) interface, other bare counts, shorter paths, or the full conjecture follows.

[base]: https://github.com/blakestone-x/math/blob/04ee6b38f79589e605b91c6020a2273564886fe5/Erdos-132-convex-lattice/one-bare-middle-deficit-3282/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/58d3ddcbf70e2b144b799a0eb07d67e2fb8b2ac9/Erdos-132-convex-lattice/one-bare-exact-marked-terminals-3283/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[cols]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
