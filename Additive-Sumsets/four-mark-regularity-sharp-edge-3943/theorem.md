# Sharp right edge of the regularity gap for four-mark monomial curves

December 19, 2026 UTC. For each integer \(b\), choose \(0<p<q<b\) uniformly subject to \(\gcd(p,q,b)=1\). Set \(A=\{0,p,q,b\}\), let \(\sigma(A)\) denote the sumset regularity with nonempty middle interval, and let \(\mathrm{reg}(A)\) denote Castelnuovo–Mumford regularity of the coordinate ring of the projective monomial curve. Put \(G_b=(\sigma-\mathrm{reg})/\sqrt b\).

**Theorem.** The limiting law \(G\) of \(G_b\) has right endpoint \(g_*=1/(3\sqrt3)\). Its upper edge satisfies
\[
 \mathbb P(G>g_*-\epsilon)\sim \frac{36\sqrt3}{\pi}\epsilon^4
 \qquad(\epsilon\downarrow0).
\]
The same asymptotic holds at finite degree with \(G_b\) in place of \(G\) for any \(\epsilon=\epsilon_b\to0\) with \(\epsilon_b\ge b^{-\gamma}\), for some fixed \(\gamma>0\). No best exponent is asserted.

For every input,
\[
 \sigma-\mathrm{reg}\le
 \max\{0,\lceil\sqrt b/(3\sqrt3)+2/b\rceil-2\}.
\]
In particular \(\max_{p,q}G_b\to g_*\) along all integer degrees: positive limiting mass at every fixed distance from the endpoint forces a witness for all sufficiently large degrees. The moving-window result also gives \(\max_{p,q}G_b>g_*-b^{-\gamma}\) eventually. The explicit extremizing subsequence below is from prior work.

## Deterministic inputs and the Haar chart

By [Chaudhary–Khandelwal, Theorem A, Theorem 4.1, Corollary 4.4 and Theorem 4.5](https://arxiv.org/html/2610.24121v1), non-Cohen–Macaulay curves have \(\sigma=\mathrm{reg}\); for ACM curves the defect \(E\) gives \(\sigma-\mathrm{reg}=\lceil(E+2)/b\rceil-2\). Independently of the chart calculation below, reflect if needed to make their \(w_1\ge w_2\). Their (4.6) and determinant formula give \(E\le mXY\), \(b\ge XY+m(X+Y)\) with \(m=w_2,X=l_1-w_1,Y=l_2-w_1\); if \(m=0\), \(E=0\). The AM–GM inequality gives \(E/b^{3/2}\le \max_{0\le P\le1}\sqrt P(1-P)/2=g_*\), with \(P=XY/b\). Their already-published family \((I,J,K)=(n,n+1,n+2)\) for odd \(n\) gives \(E=IJK\) and \(b=3n^2+6n+2\), proving the sharp limsup.

Use the fixed-degree Haar limit from [3830](../four-mark-cohen-macaulay-density-3830/theorem.md) and [3931](../four-mark-regularity-comparison-frequencies-3931/theorem.md): almost every unimodular lattice has a unique signed basis \((a,-w),(-c,d)\) with \(0<w,c<\min(a,d)\) and \(ad-wc=1\). Independent ordered weights \((x,y)\) have density \(2\) on \(0<x<y<1\). Define
\[
 r=w/a,\quad s=c/d,\quad \alpha=x-ry,\quad \beta=1-y-s(1-x).
\]
The two inequalities \(\alpha,\beta>0\) give the ACM region up to null walls. The limiting gap is zero outside it and, inside it, is the positive part of the minimum of
\[
 A_1=yw-xc,\qquad A_2=(1-x)c-(1-y)w.
\]
Indeed the defect comes from the two outer corners of the residue L-shape; the reverse straddle is impossible because \(x/y<(1-x)/(1-y)\). Fixed-degree weak convergence gives the law of \(G_b\) by the strict-chart continuity argument in 3931 (the bounded ceiling error disappears). Positive thresholds have no atom: for a fixed lattice the two forms have the same nonzero gradient in slack coordinates, as computed next.

## Optimization and localization

Put \(X=a-c,\ Y=d-w,\ \delta=w-c,\ P=XY,\ u=\frac12\log(X/Y)\). Then \(1=P+(X+Y)c+Y\delta\). At \(\alpha=\beta=0\), the weights are \(x_*=w(d-c),\,y_*=a(d-c)\). Moving to arbitrary slacks decreases *each* form by
\[
 L_1\alpha+L_2\beta,\qquad
 L_1=\frac{c-sw}{1-rs}>0,\quad L_2=\frac{w-rc}{1-rs}>0 .
\]
At zero slacks the two values are \(wX(Y+\delta)\) and \(cY(X-\delta)\). Their difference is \(\delta(P+wX+cY)\). With \(Q=Y\delta\) for \(\delta\ge0\) and \(Q=X|\delta|\) otherwise, the optimized minimum is
\[
 D_0=(P-Q)\min(w,c)=\frac{P(1-P)-Q+Q^2}{X+Y}.
\]
In the positive-gap region this is at most \(P\min(w,c)=h(P)/\cosh u-PQ/(X+Y)\), where \(h(P)=\sqrt P(1-P)/2\). As the gap approaches \(g_*\), the unique maximum of \(h\) forces \(P\to1/3\) and \(\cosh u\to1\); the displayed loss then forces \(Q\to0\), hence \(\delta\to0\). The determinant recovers \(w,c\to1/\sqrt3\) and the slack coefficients tend to the positive \(2/(3\sqrt3)\), so both slacks go to zero. This is global localization, including the closure in the weight slacks. The corner has \(X=Y=w=c=1/\sqrt3\), \((x,y)=(1/3,2/3)\). It lies strictly inside the lattice chart, weight triangle and positive straddle; only the two ACM walls meet there. Positive slacks approach it within the strict ACM region.

## Leading volume

With \(p_0=P-1/3\), Taylor expansion on the two signs of \(\delta\) gives
\[
 g_*-G=\frac{3\sqrt3}{8}p_0^2+\frac1{6\sqrt3}u^2
 +\frac12|\delta|+\frac{2}{3\sqrt3}(\alpha+\beta)
 +o(p_0^2+u^2+|\delta|+\alpha+\beta).
\]
The quadratic terms follow from \(h(P)/\cosh u\); \(Q/(X+Y)=(1/2+o(1))|\delta|\). The determinant hypersurface measure is \(da\,dw\,dc\,dd\,\delta_0(ad-wc-1)/\zeta(2)\), with \(\delta_0\) the Dirac delta. The linear change to \((X,Y,\delta,c)\) has absolute Jacobian one; eliminating \(c\) contributes \(1/(X+Y)\). The change from \((X,Y)\) to \((P,u)\) has absolute Jacobian one. The two weights therefore multiply the density by \(2/(1-rs)\) when expressed in the slacks. At the corner the resulting density is \(4\sqrt3/(3\zeta(2))\).

The product of the quadratic coefficients is \(1/16\), so the two-dimensional quadratic radial area element at level \(z\) is \(4\pi\,dz\). The remaining simplex at level \(\epsilon-z\) has volume \(2(\epsilon-z)^3/[6(1/2)(2/(3\sqrt3))^2]\); two accounts for both signs of the cusp. Integration gives \(9\pi\epsilon^4/2\), before weighting by the chart density. The rescaling by \(\sqrt\epsilon\) in the two quadratic coordinates and by \(\epsilon\) in the other three coordinates is confined to a fixed bounded box by localization and the positive leading form. The rescaled indicator converges off the null boundary of the leading body. Dominated convergence gives the claimed constant and positive mass at every distance from the edge.

## Moving thresholds at finite degree

Every arithmetic ACM sample has the weak-slack basis from Chaudhary–Khandelwal's Theorem 4.1: in integer units \((a,d,w,c)=(l_2,l_1,w_1,w_2)\), by using the low-mark coordinate first. Its determinant is \(b\), and the two relations give the weak slacks by dividing \(v\) by \(l_2\) and \(k_1\) by \(l_1\), respectively. Normalize the lattice coordinates by \(\sqrt b\). If either notch parameter vanishes, \(E=0\); otherwise this is the signed chart above. The corner formula, also valid for weak slacks by Proposition 4.2 and Corollary 4.4, gives the same real defect \(D=E/b^{3/2}\) in the positive-straddle region. Conversely, for arithmetic lattices on the strict ACM chart the L-shape reductions certify ACM and the same formula. The ceiling gives \(D-2/\sqrt b\le G_b\le D\) for \(b\ge3\). Therefore upper and lower sandwiches use, respectively, the two *closed* slack half-spaces with unshifted threshold, and the two *open* half-spaces with threshold increased by \(2/\sqrt b\). This does not discard possible arithmetic atoms on the walls.

Use a fixed compact chart neighborhood of the corner containing both near-edge sets in its interior. Smooth their indicators from above and below by taking ordinary \(\eta\)-neighborhoods or \(\eta\)-erosions in the five coordinates, then convolution at a smaller constant multiple of \(\eta\). Use compact support in the chart and descend as in [3934](../four-mark-regularity-effective-frequencies-3934/theorem.md). The functions have order-\(m\) derivative bound \(O(\eta^{-m})\) for the finite \(m\) in the uniform \(O(b^{-3/8})\) smooth-test estimate there. Smooth cutoffs can be made one on the full neighborhood of the near-edge sets. The atlas is injective even on the arithmetic samples, as proved in 3934. Each smoothing collar has Haar mass \(O(\eta\epsilon^3)\) if \(\eta=o(\epsilon)\): the coordinate box has two widths \(O(\sqrt\epsilon)\) and three widths \(O(\epsilon)\); for the two wall collars replace one slack width by \(O(\eta)\). For the defect-level collar use Lipschitz continuity and integrate first in \(\beta\), where the defect is affine with slope \(-L_2\) bounded away from zero. These arguments include the cusp, where the minimum remains Lipschitz. They apply as well to thresholds shifted by \(O(b^{-1/2})=o(\epsilon)\). Conditioning on sorted weights changes the bounds only by the factor and \(O(1/b)\) relative denominator error from 3934.

Choose \(\eta=b^{-\kappa}\), \(0<\gamma<\kappa<1/2\), \(m\kappa+4\gamma<3/8\). Then for \(\epsilon\ge b^{-\gamma}\) both the collar and the smooth-test error are \(o(\epsilon^4)\), and the \(2/\sqrt b\) shift does not change the asymptotic equivalent. This proves the finite-degree edge claim.

The deterministic inputs and extremizing family are credited above. A targeted literature check on December 19, 2026 found the underlying deterministic regularity comparisons, but no matching fourth-power edge law; no priority or external refereeing is asserted.
