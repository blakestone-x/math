# Check of the scalar estimates after the conditional Gaussian step · 27 December 2026

I checked the stated rates and the passages between local approximations and extension. The conditional Gaussian argument has an additional [line review](variance-audit.md). The two-scale refinement was written by the author of that review and checked separately by the author of the preceding construction and in this integration review.

## Finite sets

At the maximum over the list of vectors the gradients of the objective with respect to that list vanish. The second derivative of the optimized function uses the negative Gibbs variance at fixed list and **one** mixed derivative with the response as test. The contribution of the response is nonnegative and at most \(A/3\). For the third derivative the terms involving the second derivative of the response sum to zero by differentiating the stationarity condition. Gaussian translation must occur before substituting stationarity. This gives the centered conditional moments in the mixed derivatives. The variance is nonnegative, so the Gaussian tail split costs only a factor \(\sqrt{1+\log T}\) on top of its mean, plus a bounded error. In the outer supremum the third derivative is evaluated on \(k_*=AB_*^{-1}h\). The identity \(\langle B_*k_*,k_*\rangle=A\langle h,k_*\rangle\) pays for the large negative curvature, leaving a third derivative bound of order \(A\sqrt{AT\ell(T)}\).

Let \(D=4+6\alpha+\alpha^2\), \(T=1+\log N\), \(L=1+\log T\), \(R=T^{2/D}L^{-\alpha/D}\). The powers in \(A= A_0 R^\alpha\), \(\Lambda=\sqrt T/R\), \(\Sigma=\sqrt{ATL}\) give the same order for \(A\Sigma^\alpha\) and \(\Lambda^{2+\alpha}/A\). In the first expression the power of \(L\) is
\[
 \alpha/2-(1+\alpha/2)\alpha^2/D=2\alpha(1+\alpha)/D.
\]
In the second it is \(\alpha(2+2\alpha)/D\). This corrects an earlier intermediate draft which used \(\alpha(2+\alpha)/D\) for the iterated logarithm. That expression is the increment of the power of \(T\) over \(\alpha/2\). The specialization at \(\alpha=1\) is \(17/22,4/11\). The separate interpolation for the undifferentiated and differentiated weights is essential. Using the maximum of the two suprema and the maximum of the two derivative bounds could give a different cost.

## Compact sets

Set \(\beta=(11+\sqrt{217})/32\), \(a=(2\beta-1)/3\). Then \(16\beta^2-11\beta-3/2=0\). Equivalently \(\beta=3/2-a(5/2+3/(4\beta))\) and \(\gamma=1/2-3a/4=a(5/2+3/(4\beta))/2\). In particular \(1/2<\beta<1\), \(0<a<\beta\). A fixed pair of differing jets gives \(\delta(t)\ge c t\) near zero, so the assumed little-oh bound implies \(tT^a\to0\). Homogeneity of the clipped distance factor gives \(\delta(s)\le\delta(cs)\le c\delta(s)\) for \(c\ge1\). These facts permit use of the supremum over the scales up to \(tT^a\) and the unique inversion defining \(R\). The upper bound \(L(R)\le\sqrt{A'}\) follows from \(L(R)\le R\).

If \(L(R)>1\), divide the supremum bound evaluated at \(Rt\) by \(D\). This gives \(L(R) T_c^\beta \ell(T_c)^\gamma\le T^\beta\ell(T)^\gamma\). At \(T_c\ge\sqrt T\) this gives the needed estimate immediately. Otherwise \(L(R)\le T^{a/2}\le T^{\beta/2}\) suffices. At \(L(R)=1\) just use \(T_c\le T\). Thus no regular variation assumption on the covering number is hidden here.

The penalty uses an average on logarithmic scales, so its order-\(j\) derivative on a region of radius \(R\) costs at most a constant times \(R^{3-j}L(R)\) through order three. The choice \(A=A_0RL(R)\) absorbs the Hessian and the lower-bound error \(C d_i^4L(d_i)^2/A\) for \(d_i\le(M+21)R\). The exponential weight bound then controls all moments uniformly since \(d_i\ge1\), \(L(d_i)\le d_i\) and the union of both nets has size at most \(e^T\).

Coarse sites are within \(4+R/32\) at the needed inputs. The event controlling projected Gaussian displacements gives \(3(4+R/32)+2R<16R\), including \(R=1\). The sum of the weighted derivative terms is bounded by \(C(A\Sigma+\Lambda^3/A)\) since \(\Lambda\le\Sigma\), and \(\Lambda^2\) is bounded by \(\Lambda A\) or \(\Lambda^3/A\) according to which of \(\Lambda,A\) is larger. The cost \(\Lambda^3/A\) is bounded by \(CT^{3/2}(A')^{-4}L(R)^{3-3/(2\beta)}\). The exponent on \(L(R)\) is positive, so substitution of \(\sqrt{A'}\) gives precisely \(T^\beta\ell(T)^\gamma\). Multiplication by the final finer cutoff retains the bound since the highest cutoff derivative costs only \(\sqrt T\) and multiplies the bounded value discrepancy.

The symbolic checks in the script cover the balances of powers. They do not verify this infinite-scale proof or establish optimality.
