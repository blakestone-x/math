# Four-mark positive regularity gap: exact density and both edge laws

December 19, 2026 UTC. Independently internally audited. Here (G) is the limit of the difference between sumset regularity and coordinate-ring regularity, divided by the square root of the degree, for uniform primitive ordered four-mark sets at every integer degree.

Use [3943](https://github.com/blakestone-x/math/blob/b31243c1b9440df13a3b11451d5741d1531d279b/Additive-Sumsets/four-mark-regularity-sharp-edge-3943/theorem.md) chart and its notation, with square-root normalized determinant. Null walls have no effect. For fixed \(a,w,c,d\), let \(P=XY\), \(Q=Y\delta\) for \(\delta\ge0\) and \(X|\delta|\) otherwise; \(D_0=(P-Q)\min(w,c)\). The conditional region \(G>z\) for \(z\ge0\) is exactly the slack simplex \(\alpha,\beta>0,L_1\alpha+L_2\beta<D_0-z\). When \(D_0\le z\) it is empty. To see the nonempty simplex is *not* truncated by the sorted weight triangle: the zero-slack corner is strictly inside that triangle (for \(r,s\in(0,1)\) it has \(y_*=(1-s)/(1-rs)\), \(x_*=ry_*\)). Following the line segment from this corner to any point in the proposed simplex cannot hit \(x=0\) (since \(\alpha=-ry<0\) there, except at 0), \(y=1\) (similarly \(\beta=-s(1-x)<0\) except at 1), or \(x=y\): on this diagonal \(A_1=(w-c)x,A_2=(c-w)(1-x)\) have minimum \(\le0\), whereas the simplex keeps its minimum strictly positive, including both endpoints of the diagonal. The only contact seams of the strict lattice chart are irrelevant here.

Since \(L_1=acY,\ L_2=dwX,\ 1-rs=1/(ad)\), the conditional survival probability is \((D_0-z)_+^2/(wcP)\). Set \((D_0)_+=0\) when necessary. Hence the limiting distribution is absolutely continuous on \((0,g_*)\), with density
\[
 f(z)=\int\frac{2(D_0-z)_+}{wcP}\,d\mu(L).
\]
It is strictly decreasing and strictly positive there, convex (not asserted strictly convex), and continuous up to both endpoints when defined by right or left limits. Total positive mass is \(1-9/\pi^2\) by 3931, so \(G\) has atom \(9/\pi^2\) at zero. Its actual finite-degree equality atom has different limit, as in 3931.

In the \(\delta\ge0\) half put \(t=X/Y\), so \(X=\sqrt{Pt}\), \(Y=\sqrt{P/t}\). The positive region is exactly \(0<P<1,\,0<Q<\min(P,1-P),\,0<t<\infty\); \(\delta=Q/Y\), \(c=(1-P-Q)/(X+Y)\), \(w=(1-P+tQ)/(X+Y)\). Nonzero chart inequalities follow from \(c>0\) and \(\delta<X\), and the converse similarly. Reflection exchanges the two signs, swapping \(a,d\), \(w,c\), \(X,Y\) and replacing weights by \(1-y,1-x\); thus double the half, with \(\delta=0\) null. Haar measure is \(dP\,du\,d\delta/[\zeta(2)(X+Y)]\), and \(du\,d\delta=dt\,dQ/(2tY)\) at fixed \(P\). With \(A=(P-Q)(1-P-Q)\) this yields the exact formula
\[
 f(z)=\frac2{\zeta(2)}
 \int_0^1\int_0^{\min(P,1-P)}\int_0^\infty
 \frac{[A\sqrt{t/P}-z(1+t)]_+}{tP(1-P-Q)(1-P+tQ)}\,dt\,dQ\,dP .
\]
At \(z>0\) the inner interval in \(\sqrt t\) is bounded by the positive roots of \(zv^2-(A/\sqrt P)v+z=0\), and is empty when the discriminant is nonpositive. The inner integral is rational in \(v\), so this is also a two-dimensional integral with elementary integrand.

At \(z=0\), Tonelli and \(\int_0^\infty t^{-1/2}/(B+Qt)\,dt=\pi/\sqrt{BQ}\) give
\[
 f(0+)=\frac{2\pi}{\zeta(2)}\int_0^1\frac{2P\sqrt m-(2/3)m^{3/2}}{P^{3/2}\sqrt{1-P}}\,dP,
 \qquad m=\min(P,1-P).
\]
The integral is \((8-4\sqrt2)/3+(20/3-4\sqrt2)=(28-16\sqrt2)/3\), by splitting at \(1/2\). Thus \(f(0+)= (112-64\sqrt2)/\pi\), and \(\mathbb P(0<G\le\epsilon)\sim ((112-64\sqrt2)/\pi)\epsilon\). The finiteness justifies dominated convergence for the whole density formula and its continuity; strict decrease follows because each \(z_2<g_*\) has positive tail. In addition \(f'(0+)=-\infty\): by monotone convergence the magnitude of the right difference quotient grows to \(2\int_{\{D_0>0\}}(wcP)^{-1}\,d\mu\), which diverges even on fixed positive compact \(P,Q\) windows by \(dt/t\) near \(0\) after the above change; \(t\)-large also diverges. At the upper edge rescaled leading volume with one slack integrated on the level sets similarly gives \(f(g_*-\epsilon)\sim(144\sqrt3/\pi)\epsilon^3\); this also follows directly from the survival asymptotic of 3943 by the monotone density theorem (difference quotients on \(\lambda \epsilon\), then \(\lambda\to1\)). All assertions concern the limiting distribution, no local finite-degree positive-gap asymptotic near zero.

Novelty check: targeted searches on December 19 found the Chaudhary–Khandelwal deterministic inputs but not a corresponding positive gap density or lower-edge constant; no priority claim. No external review.
