# Independent review of the expansion to all orders, 26 December 2026

I checked allorders.tex against the geometric orbit, transit, first parameter correction and outgoing time results in the main manuscript. The proof supports the stated expansion to every fixed finite order, with constants locally uniform for positive \(f\) at each fixed interior model. I found no missing logarithmic term or uniformity gap. The argument gives an asymptotic expansion. It does not address convergence of the infinite series, exponentially small errors or bounds uniform as the model approaches a parameter boundary.

## Invariant and orbit estimates

* The weighted change of a term \(P_q\) first occurs at weight \(q+1\) and equals \(h(\partial_x+2\alpha x\partial_h)P_q\). All defects vanish on \(h=0\). In the variables \(x,h-\alpha x^2\) division by \(h\) followed by integration in \(x\) has no singular denominator. The normalization \(J(0,h)=h\) fixes the integration constant even in even weight. The cubic part is \(-\alpha xh+(\alpha^2-\beta)x^3\), in agreement with the earlier rational invariant.
* For the backward map the scaled second absolute row sum is \(w^{-1}+jh w'/w^2\) with \(w=w(x_j)\). Here \(w^{-1}=1-2/j+O(\log j/j^2)\) and \(jh w'/w^2=2/j+O(\log j/j^2)\). The first sum is \(j/(j+1)\) plus this second sum divided by \(j+1\). The incoming cancellation is the one in the transit proof. The unperturbed products over arbitrary intervals are therefore bounded. On balls of radius \(\epsilon/J^2\) for a prescribed terminal index \(J\), the derivative bound \(K\) before a first crossing changes each sum by \(O(K\epsilon(i+1)/J^2)\) at step \(i\). Its cumulative effect is \(O(K\epsilon)\) in the exponent. Choosing the threshold first, then the radius, closes the bootstrap jointly for all points of the ball. It preserves the sign of \(x_i\) and the orders \(i^{-1},i^{-2}\) uniformly for large \(i\le J\). Finite initial segments are harmless on compact parameter intervals. In particular the possibly degenerate initial active value \(s_0=d\) can be handled by taking the first few incoming steps before using a two-coordinate neighborhood.
* In a differentiated product \(h_i w(x_i+h_i)\) or \(h_i/w(x_i)\) the lower-order terms contain \(k\ge1\) differentiated argument factors. Their order is at most \(i^{2q-2-k}\), also when the \(h_i\) factor is undifferentiated. The \(q\)-th derivatives in one factor are in the first-variation matrix. Summing the forcing gives the claimed \(j^{2q-2}\) in scaled coordinates. Composition with a defect of weight \(D+2\) then costs at most two powers of \(j\) per derivative, including for the backward step where the defect is evaluated at \(j+1\).
* Uniform convergence of the ambient derivative limits on the outgoing graph only needs the original \(C^1\) regularity to obtain their first tangential derivatives. The sign change of the first scaled variation makes both components positive after the first backward step of a unit \(h\)-variation. The product of minimum row sums is positive and \(J_x<0,\ J_h\to1\) at the relevant end. Thus the denominator \(b_{(0,1)}\) is strictly positive and locally bounded away from zero. Differentiating the quotient for \(g'\) and the tangential derivative identities repeatedly is valid by choosing enough ambient orders beforehand. The forward holomorphic argument for the energy also works on a sufficiently small disk about each positive common limit. The scaled first coordinate stays in the disk by convexity, the other by summability of the increments. The two positive energy derivatives give both the increasing \(f\)-parameterization and the transverse outgoing parameter with positive \(h\)-derivative.

## Uniform matching, summation and inversion

The orders \(P=4K+6,\ D=4P+8\) leave slack for \(P+1\) derivatives in the transverse variable and \(K\) in \(f\). For a coefficient of degree \(l\) with \(b\) parameter derivatives, summing the defect tail costs \(O(j^{-D-1+2l+2b})\). Multiplication by \(t^{l-a}\) after \(a\) transverse derivatives costs at most a further \(O(j^{-2l+2a})\) on the indicated interval for \(l\ge a\). The ordinary Taylor remainder there is \(O(j^{-2P-2+2a})\). This gives the claimed matching estimate for total order \(a+b\). The estimates use derivatives at starting points in shrinking balls. They never require a noncritical perturbed orbit to approach the critical point forever.

The inverse \(H_E\) exists analytically near the origin. Scaling by \(\eta\) on \(X^2+Y=1,\ Y\ge0\) keeps \(Y+\alpha X^2\) bounded away from zero. The step length after scaling is \(O(\eta)\), so the moving segment preserves this lower bound, including near \(Y=0\). The differentiated clock expansions then follow by holding \(\eta\) fixed and differentiating in \(X,Y\) in a neighborhood before rescaling. Relative to the ideal endpoint, the discrepancy is \(J-A(t)\) times a smooth factor, multiplied in the integral by an average of size \(O(j^2)\). Its derivatives each cost at most two powers. This proves the step error estimate with the correct loss of two powers. At \(E=0\) the primitive is \(\tau(x)+O(x)\) after choosing the constant on the positive side. The errors at backward offsets are summable with any prescribed number of \(f\)-derivatives. This gives smoothness of \(\tau_{\rm out}\) without differentiating a merely pointwise limit of approximate times. Strict positivity of its derivative follows from the normalized time proof after the fixed scaling \(x\mapsto 2\alpha x\).

At the actual endpoints the two small displacements are positive and of order \(n^{-2}\) uniformly on compact \(f\)-intervals. Taking \(c<1/2\) small enough for both endpoint estimates works for the entire compact interval. In the middle segment monotonicity bounds \(x\), and the inverse branch for \(h\) stays local at the next step by the update. Thus the sum of defects \(O(n^{-D-1})\) precludes the stated first failure. The positive outgoing derivative of \(A_+\) is bounded below locally uniformly, so the matched \(\xi\) differs from a smooth function of \(\delta\) by \(O(n^{-2P-2})\). This error also suffices for both fixed outer endpoints. Replacing the energy in each final step integral costs \(O(n^2 n^{-2P-2})\). Summing, or estimating the central steps directly, gives \(O(n^{1-2P})\) in total.

For the incoming step sum the indices are \(l,\ldots,r-1\), and for the final segment the backward indices are \(l+1,\ldots,r\). In each sum the Taylor remainders cost \(O(\delta^K+\xi^K)\) because \(-2P+2K<-1\). For degree \(q<K\), the omitted series beyond the matching index contributes \(O(n^{-2q} n^{1-2P+2q})\). The floor in \(r\) therefore cannot introduce an additional phase dependence at any retained order. Mixed parameter derivatives of the coefficient sums are available by the same estimates with the total order bounded by \(K\).

## Possible logarithms

The only singular integration is on a fixed symmetric interval contained between the outer endpoints, which stay uniformly separated from zero for fixed large \(l\). The normalization of the invariant and the clock is identical on the two sides. All odd-weight terms of the clock integrand, including the term of weight \(-1\), are odd in \(x\) and vanish exactly on this interval. The outer pieces admit regular Taylor expansions even when the two outer endpoints have different magnitudes. For even weight \(j\), each term of the Laurent expansion at infinity has exponent \(j-2k\), never \(-1\). Multiplication of its integrated endpoint term by \(E^{(j+1)/2}\) leaves an integer power \(E^k\). The constant of integration contributes only the half power \(E^{(j+1)/2}\). The Laurent series converges beyond a fixed radius, so this reasoning also controls the error at any finite order. The absolutely summable endpoint estimates above exclude extra logarithms from truncating those series or matching the invariant.

Only the half powers of \(A_-(\delta)\) yield odd powers of \(B^{-1}\), so the odd coefficients are independent of \(f\). Uniqueness of coefficients along the sequence at each fixed \(f\) permits increasing \(K\) to obtain arbitrary smoothness. Shifting \(f\) to \(mf\) leaves the same \(B\) at index \(n-1\), giving the stated periodicities. Inversion works on compact intervals of \(\theta=B-n\) because the inverse leading solution ranges in a compact subset of the positive axis and the derivative is bounded below there. A uniform estimate on the residual suffices by applying the mean value theorem to the truncated smooth equation. No derivative bound on the residual itself is needed. The shift of the inverse coefficients is \(f_j(\theta+1)=f_j(\theta)/m\), and the first correction has sign \(f_1=-c_1/\tau'_{\rm out}(f_0)=c_1 f_0'\).

## Independent check of the first nontrivial order

For a low-order check, put \(a=\alpha,\ b=\beta,\ v=w'''(0)/6,\ Q=E+a x^2\). I computed the next weights by direct substitution and symbolic expansion. The quartic invariant term is
\[
 \tfrac32(a^2-b)x^2h+(-a^3+\tfrac32 ab-v/4)x^4 .
\]
The cubic and quartic terms in the inverse \(H_E(x)\) are
\[
 H_3=aEx+b x^3,\qquad
 H_4=\tfrac12(-a^2+3b)Ex^2+(-a^3/2+ab+v/4)x^4 .
\]
Setting the next integral term to zero gives
\[
 QG_0=-H_4G_{-2}-H_3G_{-1}-QH_3\partial_xG_{-2}
       -\tfrac12 Q^2\partial_xG_{-1}-\tfrac16 Q^3\partial_x^2G_{-2}.
\]
In the case \(m=2,d=1\) this gives \(H_4(x,0)=x^4/128\) and \(G_0(x,0)=-1/8\), agreeing with the graph and time polynomials in the independent transit certificate. For general parameters the nonconstant part of \(G_0(x,1)\) is a linear combination of \((1+a x^2)^{-j}\), \(j=1,2,3\). Integrating these with respective integrals \(\pi/\sqrt a\) times \(1,1/2,3/8\) gives
\[
 \gamma_0=\frac{\pi}{\sqrt a}
 \frac{-a^4+36a^2 b+9av-45 b^2}{24a^3}.
\]
Thus if \(A_-(\delta)=e\delta+e_2\delta^2+O(\delta^3)\), the first correction computed this way is
\[
 c_1=\frac{\pi^2}{a}\left(
 \frac{-a^4+36a^2b+9av-45b^2}{24a^3}-\frac{e_2}{2e^2}\right).
\]
This check is independent of the inversion in the manuscript and is not needed for existence of the expansion.
