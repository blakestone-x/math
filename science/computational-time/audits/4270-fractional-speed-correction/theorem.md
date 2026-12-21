# Exact fractional correction to the branching-selection speed

## Theorem

Let \(v_N\) be the speed of the discrete-generation \(N\)-particle branching-selection walk described in [4267](../4267-exact-critical-bessel-speed/theorem.md). Parents independently produce finite nonempty displacement families, with finite mean size, possibly dependent siblings, and a positive boundary tilt \(\theta\) in an open exponential neighborhood. Assume the best child's negative displacement has a finite second moment. Write \(v\) for the boundary speed, \(Y=\theta(v-X)\) for the marked jump, \(B=\sum_i e^{-Y_i}\) for the weighted family size, \(Q\) for the normalized exponential mark law, \(D=QY^2/2>0\), and \(F(t)=Q(\log B>t)\). In the centered boundary coordinates \(QY=0\). If \(F\) is eventually positive and regularly varying of index \(-p\) with \(2<p<3\), then
\[
 \theta(v-v_N)=\frac{D\pi^2}{(\log N)^2}
       +(I_p+o(1))\,F(\log N),\qquad
 I_p=2\int_0^1 s^{-p}\sin^2(\pi s)\,ds .
\]
For \(F(t)\sim c t^{-p}\), the exact next term is \(c I_p(\log N)^{-p}\). The integral is finite for \(p<3\) and strictly greater than one. The classical leading coefficient remains unchanged, but the correction is larger than the ordinary \(\log\log N/(\log N)^3\) scale. Neither \(p=3\) nor a still finer order is covered here.

The two bounds use the nonlinear and deterministic strip methods of 4267, but they must retain the entire leading width to substantially better than its relative error at scale \(F(\log N)\). A fixed fractional shortening of the width does not suffice. The upper bound uses a nearly full strip and a boundary correction in physical distance rather than a fixed smooth potential on a shorter strip.

## 1. Lower bound on the deficit

Put \(L=\log N\). Fix \(\delta>0\), \(0<\eta<1\) and \(\epsilon>0\). Take \(w=L+10\log L\), \(M=C\log L\) with \(Q(|Y|>M)=o(L^{-10})\), \(P=2M+2\), \(W=w+2P\), \(s(x)=(x+P)/W\), and \(\tau=W^2F(W)\). Write \(V(s)=(1-\eta)/(s+\delta)^p\). Let \(\lambda_\tau\) and \(g_\tau\) be the lowest Dirichlet eigenvalue and the positive \(L^2\)-normalized eigenfunction for \(-D\partial_s^2+\tau V\) on \([0,1]\).

As \(\tau\to0\), the Poincaré inequality and sine trial give \(\lambda_\tau\to D\pi^2\) and the Dirichlet spectral gap gives \(H^1\) convergence of \(g_\tau\) to \(g_0(s)=\sqrt{2}\sin(\pi s)\). The embedding into continuous functions in one dimension and the ODE then give uniform \(C^2\) convergence and a uniform \(C^3\) bound (use the differentiated ODE and fixed \(V,V'\)). In particular endpoint slopes are bounded away from zero in magnitude and \(g_\tau\) is uniformly comparable to distance from the boundary. Testing with \(g_0\), and using the unperturbed energy of \(g_\tau\) at least \(D\pi^2\), shows
\[
 \int V g_\tau^2\le
 (\lambda_\tau-D\pi^2)/\tau\le\int Vg_0^2.
\]
Thus the middle expression tends to \(\int Vg_0^2\).

Set \(a=(\lambda_\tau-\epsilon\tau)/W^2\), \(u(s)=g_\tau(s)+A(\log W/W)s(1-s)\) for a sufficiently large fixed constant \(A\), and take \(f(x)=e^{-x}u(s(x))/u(s(0))\) on \([0,w]\), 1 on the left and 0 on the right. On the accessed pad \([-M-1,w+M+1]\), its smooth exponential continuation is decreasing: the logarithmic derivative is \(-1+u'(s(x))/(Wu(s(x)))<0\) by the uniform linear boundary scale and \(P\ge 2M+2\). Thus \(0\le f\le1\), clipping only decreases it relative to the extension over all accessed padded positions, and globally \(f(x)\le C'(W/P)e^{-x}\).

For \(x\in[0,w]\), use
\[
 \mathcal T f(x)=\mathbb E[1-\prod_i(1-f(x+Y_i-a))].
\]
Split families at \(\log B=x+\delta W\). The large-family contribution after multiplication by \(e^x u(s(0))\) is at most \(u(s(0))e^{-\delta W}F(x+\delta W)\) by the probability bound \(\Pr(B>e^b)\le e^{-b}F(b)\). For the remaining families use the sum bound; the scaled contribution from \(|Y|>M\) is \(O(Q(|Y|>M))\) by the global exponential envelope. After using the padded extension and the exponential mark law, the remaining scaled expression is at most
\[
 e^a Q[u(s(x)+(Y-a)/W);\ \log B\le x+\delta W,\ |Y|\le M].
\]
The lost mass \(q_x=F(x+\delta W)\) is \(O(F(W))\) and is at least \(F(W)V(s(x))\) uniformly for all sufficiently large \(W\). Indeed \(F(bW)/F(W)\to b^{-p}\) uniformly on compact positive \(b\)-intervals by monotonicity and a finite grid of fixed multipliers. Here \(b=s(x)+\delta-O(\log W/W)\) stays in such an interval. Lost first and second absolute moments of \(Y\) are \(O(F(W)\log^j W)\), \(j=1,2\), by splitting at a sufficiently large multiple of \(\log W\) and using the marked exponential neighborhood on the remainder.

The mean-zero mark and a Taylor expansion to order two now give the scaled upper bound
\[
 u(s)+W^{-2}[(\lambda_\tau-\epsilon\tau-\tau V(s))u(s)+D u''(s)]
       +O(\log W/W^3).
\]
In detail \(a=O(W^{-2})\), the mean shift and rejected first moment contribute \(O(W^{-3}+F(W)\log W/W)\), the second moment tends to \(2D\) with error \(O(W^{-2}+F(W)\log^2 W)\), and the third moment is uniformly bounded. The bracket equals \(-\epsilon\tau g_\tau+A(\log W/W)[(\lambda_\tau-\epsilon\tau-\tau V)s(1-s)-2D]\). The coefficient multiplying \(A\) is uniformly negative near both endpoints. There choose fixed \(A\) large to absorb the absolute Taylor error, whose constant is independent of fixed \(A\) once \(A\log W/W\le1\). Away from these endpoint neighborhoods, \(\tau\gg\log W/W\) and \(g_\tau\) has a uniform positive lower bound, so the negative first term absorbs the error. This proves \(\mathcal T f\le f\) on the strip and trivially on its left. On the right \(\mathcal T f\le C'(W/P)e^{a-x}\).

The integrated product functional of [4267](../4267-exact-critical-bessel-speed/theorem.md), in the frame moving at \(\theta v-a\), has positive expected drift at most \(O(N(W/P)e^{-w})=o(F(L))\). The product telescopes conditionally on independent parental families, and selection can only decrease the functional. The functional bounds the maximum from above and differs from it by at most \(w\). Thus the fixed-\(N\) mean speed limit gives \(\theta(v-v_N)\ge a-o(F(L))\). Since \(W=L+O(\log L)\), one has \(W^{-2}-L^{-2}=o(F(L))\) and \(F(W)/F(L)\to1\). Using the eigenvalue variation, let \(\epsilon,\eta,\delta\downarrow0\) to obtain the liminf \(I_p\) after dividing by \(F(L)\); monotone convergence applies to the singular integral.

## 2. Upper bound on the deficit

## Variable caps on a near-full strip
Fix \(\eta,\epsilon>0\), \(0<\beta<3-p\), and \(h=L^{-5}\). Write \(I_r=2\int_0^1 t^{-r}\sin^2(\pi t)dt\). Choose \(r>p\) sufficiently close to \(p\) that \(r<3\) and \(r-p<\beta(r-2)\). Take \(w=h\lfloor(L-L^\beta)/h\rfloor\), \(R=L-w\sim L^\beta\), \(M=C\log L\) with \(Q(|Y|>M)=o(L^{-10})\), and interior lattice nodes \(x_i=ih\in(0,w)\). Keep only families \(\log B\le T_i=L-x_i-2M-100\log L\) at source \(i\), and marks \(|Y|\le M\). As in [4267](../4267-exact-critical-bessel-speed/theorem.md) the virtual origin proposes drift \(-a\), so the actual centered jump \(-Y\) yields rounded-down virtual relative jump \(Z=h\lfloor(a-Y)/h\rfloor\). For target \(x_j\) use the common comparison law with family cutoff \(T_j-M-1\); any capable source has \(|x_i-x_j|\le M+1\) and hence its actual cap is at least this. Conversely actual per-parent offspring at \(j\) is bounded by \(U_j=\lceil e^{L-x_j-99\log L}\rceil\).

Use physical coordinate \(t=w-x_j\) and potential \(V(t)=(1+\eta)F(L)[L/(R+t)]^r\). The comparison cutoff is \(R+t-3M-100\log L-1\), so uniformly its lost \(Q\)-mass \(q_j\le V(t)\) for large \(L\): \(R\gg\log L\), all cutoff arguments diverge uniformly, and the \(|Y|>M\) filter contributes \(o(L^{-10})\). For the required uniform tail bound, choose a geometric grid multiplier \(b>1\) close enough to 1, and use \(F(u/b)/F(u)\le b^{(p+r)/2}\) for all sufficiently large \(u\). Iteration and monotonicity give \(F(u)/F(L)\le b^{(p+r)/2}(L/u)^{(p+r)/2}\) for \(R-O(\log L)\le u\le L\). Taking \(b\) close to 1 leaves room in the factor \(1+\eta\), including the shift of \(O(\log L)\) at cutoff and the individual mark filter. Lost absolute \(Y\)-moments of order \(j=1,2\) are \(O(V(t)\log^j L)\) by splitting at a sufficiently large multiple of \(\log L\) and the exponential mark bound; \(V(t)\gtrsim F(L)\).

## Dirichlet ground mode with uniform endpoint scale
Let \(\lambda\) be the lowest eigenvalue of \(-D\,d^2/dt^2+V\) on \([0,w]\), and normalize the positive eigenfunction \(g\) by \(g'(0)=1/L\); slopes at both endpoints are nonzero by ODE uniqueness. Poincaré and the sine trial give
\[
 D\pi^2/w^2\le\lambda\le D\pi^2/w^2+
 (1+\eta)F(L)(L/w)^r I_r.
\]
Indeed \(V(t)\le (1+\eta)F(L)L^r t^{-r}\) and the sine's normalized squared weight is \(2/w\). Define \(B_0=F(L)L^r R^{2-r}=o(1)\) by our choice of \(r\). This gives \(\int_0^w tV(t)\,dt=O(B_0)\) and \(\int_0^w V(t)\,dt=O(B_0/R)\). In particular \(\lambda=O(L^{-2})\), and \(k=\sqrt{\lambda/D}\) satisfies \(kw=\pi+o(1)\).

Let \(d(t)=\min(t,w-t)\). Uniformly on \([0,w]\), \(g(t)\asymp d(t)/L\), \(|g'(t)|\le C/L\), and \(|g''(t)|\le C(V+L^{-2})d(t)/L\). To see this, the Volterra equation with initial value zero gives, on \(t>0\),
\[
 |g(t)|/t\le 1/L + D^{-1}\int_0^t y (V(y)+\lambda)(|g(y)|/y)\,dy.
\]
The integral of \(y(V+\lambda)\) is uniformly bounded (the \(V\) term is \(O(B_0)\)); Gronwall gives \(|g(t)|\le Ct/L\). Duhamel for \(g''+k^2g=D^{-1}Vg\) yields
\[
 g(t)=\sin(kt)/(kL) + D^{-1}\int_0^t \sin(k(t-y)) V(y)g(y)/k\,dy .
\]
The difference in derivative from \(\cos(kt)/L\) is \(O(B_0/L)=o(1/L)\), and the difference in value is \(o(1)\). Hence the slopes are uniformly of the expected sign and magnitude on fixed positive-fraction neighborhoods of the endpoints, while on the interior \(g\) is bounded below uniformly. The second derivative bound follows from its ODE. The third derivative is bounded by \(C(V+L^{-2})/L\), since \(|V'|g\le C V t/[L(R+t)]\), and the same bounds (with \(d\) replaced by distance to the nearer endpoint outside) hold on exterior layers of width \(M+1\) by extending the same smooth ODE. More explicitly, the ODE coefficient on each exterior layer is \(O(B_0/R^2+L^{-2})=o(M^{-2})\); the initial slope at the adjacent endpoint is \(O(L^{-1})\), so Volterra bounds there yield \(|g'|=O(1/L)\), \(|g(t)|\le C\operatorname{dist}(t,\partial)/L\).

## Endpoint-corrected profile
Set \(a=\lambda+\epsilon F(L)\). Fix small \(\kappa>0\), and take a smooth cutoff \(0\le\chi\le1\) equal to 1 on \(d(t)\le\kappa L/2\), vanishing on \(d(t)\ge\kappa L\), with \(|\chi'|\le C_\kappa/L\); extend it by 1 on exterior layers. Define the Dirichlet correction \(u(0)=u(w)=0\),
\[
 u''(t)=A\,(\log L/L)(V(t)+L^{-2})\chi(t)
\]
for a large fixed constant \(A\). Then \(u\le0\), because it is convex. The Dirichlet Green kernel is bounded above by \(d(y)\), so
\[
 \|u\|_\infty\le C A(\log L/L)(B_0+\kappa^2),\qquad
 \|u'\|_\infty\le C A(\log L/L)(B_0/R+\kappa/L)=o(1/L).
\]
Here the latter bound follows equally from integrating \(u''\) and the fact \(u'\) vanishes somewhere; the former uses \(\int d\,V\le\int t\,V=O(B_0)\) and the localized constant term's integral \(O(\kappa^2)\). Set \(\phi=g+u\), so \(\phi\asymp d/L\) and \(0<\phi\le g\) on the interior. Continue \(u\) by its second derivative rule on exterior layers; the \(o(1/L)\) slope bound remains valid there as the exterior layer adds \(O(A M\log L (B_0/R^2+L^{-2})/L)=o(1/L)\). Thus \(\phi\) is nonpositive on the accessed exterior layers. We have \(|\phi'|\le C/L\), and \(|\phi'''|\le C(V+L^{-2})/L\) uniformly there and in the interval, with constants independent of eventual fixed \(A\) for sufficiently large \(L\), by \(R\gg\log L\) and the bounds on \(V',\chi'\). Over a shift of size \(M+1\), \(V\) stays within a \(1+o(1)\) factor of its target value.

Assign unnormalized lattice occupancies \(e^{-x_i}\phi(w-x_i)\). At target, as in 4267, the comparison forward convolution divided by \(e^{-x_j}\) is bounded below by \(\int e^Z\phi(t+Z)\,\mu_j(dZ)\), where \(\mu_j\) is the expected comparison offspring counting measure: source is \(x_j-Z\), hence its \(t\) is \(t+Z\). Clipping exterior values to zero only increases it. Under \(e^Z\mu_j\), mass is \(1+a-q_j+O(h+a^2+a q_j)\), mean moment \(O(a+V\log L+h)\), second moment \(2D+O(V\log^2 L+a+h)\), third absolute moment bounded, by \(Z=a-Y+O(h)\), \(QY=0\), the exponential tilt identity and the lost moment bounds. Taylor gives
\[
 \int e^Z\phi(t+Z)\,\mu_j(dZ)\ \ge\
 \phi+(a-V)\phi+D\phi'' - C_0(\log L/L)(V+L^{-2}).
\]
For clarity: the mean error uses \(|\phi'|\le C/L\). The second moment error multiplied by \(|g''|\) is controlled by \(V d\log L=O((B_0/R)\log L)=o(1)\), or by \(a+h=O(L^{-2})\) for the other terms. Multiplication by \(|u''|\) gives \(o((\log L/L)(V+L^{-2}))\) for fixed \(A\), since \(\sup V\log^2L=o(1)\). Third-order error uses the local third-derivative estimate with bounded tilted absolute third moment. The mass error is \(O(h+a^2+aV)=o((\log L/L)(V+L^{-2}))\). Thus \(C_0\) can be independent of fixed \(A\) once \(L\) is sufficiently large.

By the ODE, \((a-V)\phi+D\phi''=\epsilon F(L)g +(a-V)u+D u''\). Since \(u\le0\), the second term is at least \(-a\|u\|_\infty\), bounded by \(C A(\log L/L^3)(B_0+\kappa^2)\). Choose \(\kappa\) sufficiently small so this is at most \((D/4)A\log L/L^3\) for all large \(L\). Where \(d\le\kappa L/2\), \(D u''= DA(\log L/L)(V+L^{-2})\), so sufficiently large fixed \(A\) absorbs Taylor error and the correction cost, retaining the full \(\epsilon F(L)g\) margin there. On the compact remaining interior \(t\ge\kappa L/2\), \(g\gtrsim1\), \(V=O_\kappa(F(L))\), and all possibly negative error is \(O_A(\log L/L^3)=o(F(L))\); \(D u''\ge0\). Thus the forward comparison is at least \((1+(\epsilon/2)F(L))\phi(t)\) uniformly.

## From the strip to speed
Use the same integer floor profile, independent parental contributions, and matched-only fallback of 4267. In detail, the normalization sum is \(O(h^{-1})\), so occupancy \(n_j\gtrsim N e^{-x_j}h^2/L-1\), and \(N e^{-w}=e^R\) is superpolynomial in \(L\). Hence \(n_j/U_j\ge L^{80}\) and every \(n_j\) is superpolynomial. Replacing source laws by the common comparison first makes the floor loss at most \(\mathbb EJ\) per target, so the relative surplus remains at least a constant times \(\epsilon F(L)\). Bernstein/Chernoff gives bin-failure probability at most \(\exp(-C_\epsilon F(L)^2 n_j/U_j)\), uniformly; union over polynomially many bins is \(o(N^{-m})\) for all fixed \(m>0\). Rank dominated reset via matched parents and their original best jumps incurs \(o(F(L))\) expected per-step loss by Cauchy–Schwarz and the negative-best-jump second moment, exactly as in 4267. Thus \(\theta(v-v_N)\le a+o(F(L))\).

Finally \(w=L-O(L^\beta)\) with \(\beta<3-p\) implies \(D\pi^2/w^2=D\pi^2/L^2+o(F(L))\). Insert the Rayleigh upper bound. With \(\beta\) fixed, send \(\epsilon,\eta\downarrow0\) and \(r\downarrow p\), so \(I_r\to I_p\) by dominated convergence. This proves the claimed limsup.

## Verification and literature

Two independent internal reconstructions checked the respective speed inequalities, including growing-width Volterra estimates, sign of exterior clipping, the local weighted Taylor remainder, and the matched-parent restart. The mass expansion includes the \(a q_j\) product. The proof is analytical and uses no simulation. We credit [Bérard–Gouéré](https://arxiv.org/abs/0811.2782) for the rank-coupling framework and [Mallein](https://arxiv.org/abs/1503.03762) for the classical Gaussian-spine leading law under a marked tail condition. [Maillard's continuous-time selection work](https://arxiv.org/abs/1304.0562) is a separate setting and result. The targeted December 21, 2026 search did not identify the fractional family-mass coefficient above; no publication priority or external peer review is asserted.
