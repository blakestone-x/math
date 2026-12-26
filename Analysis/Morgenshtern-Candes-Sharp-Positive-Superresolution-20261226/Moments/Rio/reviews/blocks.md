# The homogeneous transport comparison, independent derivation

Let \(1\le p<\infty\), \(m=\lceil p\rceil-1\), \(\alpha=p-m\), and let \(\mu,\nu\) be probabilities with finite \(p\)-th moments on \(\mathbb R^d\), \(d\ge1\). Assume their mixed moments through order \(m\) agree. Let \(Z_p\) be the dual seminorm tested against real \(C^m\) functions with the \(\alpha\)-Hölder seminorm of \(D^m\) at most one, in Fréchet operator norm. The following is an independent proof route for both bounds on the proposed universal ratio:
\[
 c\,p(1+d/p)^{(1/2-1/p)_+}
 \ \le\ \sup_{\mu\ne\nu}\frac{W_p(\mu,\nu)}{Z_p(\mu,\nu)^{1/p}}
 \ \le\ C\,p(1+d/p)^{(1/2-1/p)_+}.
\]
All constants below are absolute. The upper argument for \(p\ge2\) uses two derivatives of dimension-free regularity before local convolution. Both the cutoff and the function to be interpolated need that regularity.

## Lower bounds

On the Euclidean unit ball, \(Z_p\le 2/m!\) for any pair with the stated moment matching, for \(m\ge1\). Indeed subtract the Taylor polynomial at zero through degree \(m\). The integral remainder is bounded at \(x\) by
\[
 \frac{|x|^p}{(m-1)!}\int_0^1(1-t)^{m-1}t^\alpha\,dt
 \le |x|^p/m!.
\]
For \(m=0\) subtract a constant. Thus a transport cost bounded below on the ball gives a ratio at least \(c p\), since \((m!)^{1/p}\gtrsim p\). For instance \(m\ge p/2\) when \(p\ge2\), \(m/p\ge 1-1/p\), and \(p^{1/p}\le e^{1/e}\).

**All dimensions.** The case \(p=1\) uses two point masses. For \(p>1\), take \(m+1\) Chebyshev extrema on \([-1,0]\), and let \(\lambda_i\) interpolate at \(1\). The weights alternate, and their absolute sum is \(T_m(3)\le6^m\). Then
\[
 \frac{2}{1+T_m(3)}\left(\delta_1-\sum_i\lambda_i\delta_{x_i}\right)
\]
is a difference of probabilities matching moments through \(m\). The endpoint mass must move at least one. Its \(p\)-th root is at least \(1/6\), since \(m\le p\). Embed on one coordinate axis. This already covers \(d<\lceil p\rceil\) and all \(1\le p\le2\).

**High dimensions, \(p>2\).** Use blocks of \(q=\lceil p\rceil\) coordinates. A maximal \(1/5\)-separated set in the unit ball of \(\mathbb R^q\) has at least \(5^q\) elements by the covering volume bound. There are \(\binom{q+m}{m}<4^q\) moment coordinates. A nonzero signed linear dependence of the evaluation vectors, including the constant row, therefore gives probabilities \(\mu_0,\nu_0\) on disjoint subsets, matching moments through \(m\) with *every* crossing distance at least \(1/5\).

Take \(b=\lfloor d/q\rfloor\ge1\) independent blocks and zero remaining coordinates. The product probabilities have matching mixed moments by factorization. Every transport pair has distance at least \(\sqrt b/5\). Replacing the laws one block at a time gives \(Z_p\le 2b/m!\): each fixed-coordinate slice of an admissible test remains admissible on that block. Consequently the ratio is at least \(cp\, b^{1/2-1/p}\). Here \(b\gtrsim1+d/p\). A tensor product of one-dimensional witnesses alone would lose this order because the isolated mass can be exponentially small. Block support separation avoids averaging that mass away.

## Upper bound through order two

Use Kantorovich duality with bounded continuous \(f,g\) satisfying \(f(x)-g(y)\le|x-y|^p\) and objective \(\mu(f)-\nu(g)\). Such functions suffice for the nonnegative continuous cost on Euclidean space, either by the usual duality or by first truncating the cost and taking a tight subsequence of the plans. The goal is to insert \(f\le h\le g\) with controlled seminorm. The case \(p=1\) is Kantorovich–Rubinstein.

For \(1<p\le2\) put \(A=2^{p-1}\) and
\[
 F(z)=\sup_x(f(x)-A|x-z|^p),\qquad
 G(z)=\inf_y(g(y)+A|z-y|^p).
\]
Then \(f\le F\le G\le g\). Write
\[
 J_\lambda h(x,y)=(1-\lambda)h(x)+\lambda h(y)-h((1-\lambda)x+\lambda y).
\]
There is a universal \(K\) with \(J_\lambda F\ge-K\lambda(1-\lambda)|x-y|^p\), \(J_\lambda G\le K\lambda(1-\lambda)|x-y|^p\). Indeed \(D|\cdot|^p\) has uniformly bounded Hölder constant of order \(p-1\). For a quick proof order \(|x|\le |y|\). When \(|x|\le2|x-y|\), use the triangle inequality on the gradients. Otherwise on the segment the Hessian norm is at most \(p|x-y|^{p-2}\). Taylor expansion at the barycenter gives the stated Jensen bound on each cone, since \(\lambda^{p-1}+(1-\lambda)^{p-1}\le2\). The needed one-sided bounds are preserved respectively by suprema and infima.

Let \(h\) be the pointwise infimum of all functions above \(F\) with \(J_\lambda h\le K\lambda(1-\lambda)|x-y|^p\) for all \(x,y,\lambda\). The class contains \(G\), and its infimum has the same upper defect bound. The lower defect bound also holds. For fixed \(v,\lambda\), the function of \(z\)
\[
 (1-\lambda)h(z-\lambda v)+\lambda h(z+(1-\lambda)v)
                 + K\lambda(1-\lambda)|v|^p
\]
dominates \(F(z)\) by the lower defect bound on \(F\), and belongs to the defining class by translation and convex combination. It dominates \(h(z)\) by minimality.

This works for every \(0<\lambda<1\), avoiding a divergent dyadic factor as \(p\downarrow1\). Since \(h\) is bounded, the two-sided defect bound with \(y=x+u,\ |u|=1\) implies continuity. Smooth it by convolution. For the smooth versions \(h_\epsilon\), sending \(\lambda\downarrow0\) gives
\[
 |h_\epsilon(y)-h_\epsilon(x)-Dh_\epsilon(x)(y-x)|\le K|x-y|^p .
\]
Compare the affine expansions at \(x,y\) at both \(z=y\) and \(z=y+|x-y|u\) for a unit vector \(u\). Subtraction gives \(\|Dh_\epsilon(x)-Dh_\epsilon(y)\|\le(2+2^p)K |x-y|^{p-1}\). Pass to the limit in the integrals by bounded convergence. This proves a universal bound for \(1<p\le2\). At \(p=2\) take the exact quadratic \(K=A=2\). The Taylor estimate then implies \(\|D^2h_\epsilon\|_{\rm op}\le4\), recovering \(W_2^2\le4Z_2\) directly.

## Independent upper argument for \(p>2\)

Keep the bounded dual pair and cones, now taking \(A=8^p\). Set \(R=(G-F)^{1/p}\) and \(h_0=(F+G)/2\). Suprema and infima are attained by coercivity. For an optimizing pair \(x,y\) at \(z\), write \(T=(|x-z|^p+|y-z|^p)^{1/p}\). Then
\[
 R(z)^p\ge (A-2^{p-1})T^p\ge (A/2)T^p .
\]
Test the same pair at \(z+w\), use Minkowski, and use monotonicity of the increment of the power function:
\[
 R(z+w)^p
 \le R(z)^p+A\big[(T+2^{1/p}|w|)^p-T^p\big]
 \le 2(R(z)+8|w|)^p-R(z)^p\le(R(z)+16|w|)^p.
\]
The last step is convexity. Thus \(R\) is 16-Lipschitz. On any set where \(R\le40s\), \(h_0\) is \(C^p s^{p-1}\)-Lipschitz on pairs at distance \(\le2s\): compare cone values using the active points in turn, whose distances at their own point are at most \(2^{1/p}R/8\).

A crucial buffer holds whenever \(|z-x|\le R(x)/64\):
\[
 f(x)\le h_0(z)\le g(x).
\]
Indeed \(R(z)\ge3R(x)/4\), while \(F(z)\ge f(x)-A|z-x|^p\) and \(G(z)\le g(x)+A|z-x|^p\). The half-gap \(R(z)^p/2\) absorbs this error. At \(R(x)=0\) one has \(h_0(x)=f(x)=g(x)\).

### A local regularizer

Here \(s>0\) denotes a length scale. Fix \(\rho=s/1024\), and suppose a continuous function \(u\) is \(L\)-Lipschitz on \(B(x,s)\), \(L>0\). Define on the whole space
\[
 P(z)=\sup_{|w-z|\le\rho}\{u(w)-B|w-z|^2\},\qquad
 Q(z)=\inf_{|v-z|\le\rho}\{P(v)+2B|v-z|^2\},\qquad B=32L/\rho .
\]
The rules use the specified \(L\), independent of the local point \(x\). At each \(z\), \(Q(z)\) lies between the infimum and supremum of \(u\) on \(B(z,2\rho)\), by testing zero shifts on the relevant side. Both operations preserve the \(L\)-Lipschitz estimate locally, by comparing identical displacement vectors. In \(B(x,s/2)\), maximizing shifts for \(P\) have size at most \(L/B\) and minimizing shifts for \(Q\) at most \(L/(2B)\). Consequently in a ball of radius \(\rho/4\) around any such center \(z_0\), each variable optimization domain can be replaced by the fixed ball \(\overline B(z_0,\rho/2)\). For \(P\), the same argument works even for centers in \(B(x,3s/4)\). Hence \(P(v)+B|v|^2\) is locally convex there, and convex on the fixed balls by restriction to segments.

The function \(Q(z)-2B|z|^2\) is locally concave as an infimum of affine functions. Also
\[
 Q(z)+2B|z|^2=\inf_v\{P(v)+B|v|^2+B|v-2z|^2\}
\]
is locally convex by joint convexity on the fixed convex domain. Thus
\[
 |Q(z+w)+Q(z-w)-2Q(z)|\le4B|w|^2
\]
for \(z\in B(x,s/2)\) and sufficiently small shifts. No differentiability theorem about infimal convolutions is required.

Put \(n_0=m+1=\lceil p\rceil\) and \(M=\sqrt{p(d+p)}\). Convolve \(Q\) with the probability kernel \(K_\rho\) supported on radius \(\rho\) obtained by scaling
\(K(z)=c_{d,n_0}(1-|z|^2)_+^{n_0}\).
For \(1\le j\le n_0\), any unit \(v\) satisfies
\[
 \|\partial_v^j K\|_{L^1}\le(CM)^j .
\]
Here is a dimension-sensitive verification. Distributional derivatives up to order \(n_0\) equal interior polynomial derivatives extended by zero, since all lower derivatives vanish at the boundary. For interior \(z\), shift by complex \(t v\), \(|t|=b\). The absolute value of the polynomial base is bounded by
\[
 1-|z|^2+2b|z\cdot v|+b^2=1+2b^2-|z-b\,\operatorname{sgn}(z\cdot v)v|^2
\]
away from the null equator. Each half-ball integrates to at most the translated full-ball integral with squared radius \(1+2b^2\). Cauchy's estimate gives
\[
 \|\partial_v^j K\|_1\le2 j! b^{-j}(1+2b^2)^{n_0+d/2}.
\]
Take \(b=\sqrt{j/(n_0+d)}\) and use \(j!\le j^j\). This proves the bound with an absolute constant. The derivative of order zero has integral one.

Write \(S_s u=K_\rho*Q\), with \(L\) as specified. This output is \(C^{n_0}\) locally and stays within the range of \(u\) on \(B(z,3\rho)\). At \(x\) the first derivative has norm at most \(L\), and for \(2\le j\le n_0\)
\[
 |\partial_v^j S_su(x)|\le 4B(CM/\rho)^{j-2}.
\]
Indeed move \(j-2\) derivatives to the kernel and apply the second difference estimate to \(Q\) for the last two. Bounded continuous inputs in the application ensure continuity of the convolved derivatives from kernel \(L^1\) differentiation. If \(u\) is a constant on the relevant neighborhood, that value is preserved. The local estimate is a concrete version of the Lasry–Lions sup-inf regularization.

### Combining scales

For \(s=8^i,\ i\in\mathbb Z\), regularize the cutoff
\[
 u_s(z)=\min(1,\max(0,R(z)/s-3/2))
\]
by the preceding rule with \(L=16/s\), obtaining \(\chi_s=S_su_s\). Then \(0\le\chi_s\le1\), \(\chi_s=0\) when \(R\le s\), and \(\chi_s=1\) when \(R\ge3s\), by the range property and the Lipschitz constant of \(R\). Thus \(\lambda_s=\chi_s-\chi_{8s}\) is nonnegative and supported where \(s\le R\le24s\); these functions sum to one on \(R>0\), with at most a fixed number of nonzero terms even locally.

Use \(h_s=S_sh_0\) with \(L=C^p s^{p-1}\) for a sufficiently large fixed \(C\). At any point \(x\) in the support of \(\lambda_s\), this \(L\) is valid on \(B(x,s)\) by the cone estimate above. Define
\[
 h(x)=\sum_s\lambda_s(x)h_s(x)\quad(R(x)>0),\qquad
 h(x)=h_0(x)\quad(R(x)=0).
\]
Each active value is within the range of \(h_0\) on \(B(x,3s/1024)\), so \(f\le h\le g\) by the buffer. Differentiation at \(R>0\) yields
\[
 \|D^j h(x)\|_{\rm op}
 \le C^p M^{(j-2)_+}R(x)^{p-j},\qquad 1\le j\le n_0.
\]
For clarity, subtract the **constant** \(h_0(x)\) from every \(h_s\) before taking derivatives at \(x\). Then each zeroth-order value is bounded by \(C^p s^p\). For higher orders, the regularization bounds give \(C^p s^{p-j}M^{(j-2)_+}\) on the function and \(C^p s^{-j}M^{(j-2)_+}\) on the cutoff. The product rule works since \((a-2)_++(b-2)_+\le(a+b-2)_+\). Only scales comparable to \(R(x)\) occur. One may first take repeated derivatives along a unit vector and then use real polarization with cost \(j^j/j!\le e^j\). All costs are absorbed by \(C^p\). Regularizing only the functions and skipping the dimension-free second derivative control on the cutoffs would lose a factor of order \(d\) in this step.

### Contact set and fractional exponents

At \(R(x_0)=0\), the equality \(h_0(x_0)=f(x_0)=g(x_0)\) gives
\(|h_0(z)-h_0(x_0)|\le A|z-x_0|^p\) directly from the two cones. Using \(s\le R(x)\le16|x-x_0|\) in the range property yields \(|h(x)-h(x_0)|\le C^p |x-x_0|^p\). Thus \(Dh=0\) at contacts. Iterating the derivative size estimates through \(j=m\) gives continuous derivatives there, all zero. Indeed at the step producing \(D^j\), the previous derivative vanishes with exponent \(p-j+1>1\). This also works for nonisolated contacts.

For \(t=|x-y|\ge R(x)/32\), both radii are at most \(48t\); the size bound for \(D^m\) gives the desired Hölder estimate. Otherwise \(R\) stays within a factor of two of \(R(x)\) along the segment. Bound the difference of \(D^m\) by the smaller of
\[
 C^p M^{m-2} R(x)^\alpha,\qquad
 C^p M^{m-1}R(x)^{\alpha-1}t .
\]
Taking the weighted geometric mean with weights \(1-\alpha,\alpha\) gives \(C^p M^{p-2}t^\alpha\), including integral \(p\) where \(\alpha=1\). This proves
\[
 W_p^p\le C^p [p(d+p)]^{(p-2)/2} Z_p
\]
by inserting \(h\) in every bounded dual pair. Taking the \(p\)-th root yields the claimed upper since \(M=p\sqrt{1+d/p}\) and \(p^{2/p}\) is bounded above and below by absolute constants.

## A stronger line lower bound and an incorrect universal constant in a preprint

Take distinct \(x_i=t u_i\), \(0\le i\le m\), with fixed distinct \(u_i\in[0,1]\), \(0<t<1\). Extrapolate at 1 from these points. Let
\[
 \sigma=B(\delta_1-\textstyle\sum_i\lambda_i\delta_{x_i}),\quad
 B=2/(1+\textstyle\sum_i|\lambda_i|),
\]
so \(\sigma\) is a difference of probabilities annihilating through \(m\). Always \(W_p^p\ge B(1-t)^p\). Taylor subtraction at zero gives, for \(p>1\),
\[
 Z_p\le B\,\frac{\Gamma(\alpha+1)}{\Gamma(p+1)}
 \left(1+\textstyle\sum_i|\lambda_i|\,t^p\right).
\]
The coefficient is the beta integral in the first display. For each fixed \(p\), the interpolation weights are \(O_{p,u}(t^{-m})\). Sending \(t\downarrow0\) proves the lower constant \((\Gamma(p+1)/\Gamma(\alpha+1))^{1/p}\) on the line. There is no required uniformity of the limit as \(\alpha\downarrow0\). At integer \(p=k\), interpolation even gives exactly
\[
 Z_k=\frac{B}{k!}\prod_i(1-x_i).
\]
Use ordinary interpolation remainder for smooth tests, and mollification for the Lipschitz endpoint derivative. Equality follows by testing \(x^k/k!\). This identity also applies under the classical convention of \(k\) derivatives with bounded \(k\)-th derivative.

A concrete check is useful because a recent estimate might appear to rule out linear growth. [Chatterjee, Maguluri and Mukherjee, arXiv:2601.12197v1](https://arxiv.org/abs/2601.12197v1), Lemma 1 (2.3), claims
\[
 d_{W,k}^k \le 2^{2k-2} k\,d_{\mathrm{Zol},k}
\]
for probability laws on the line under the normalization (2.1). I checked (2.3) visually on page 4. Appendix C takes the constant from (C.1), citing Belili–Heinich. The displayed estimate as written fails already for \(k=10\). Take \(x_i=i/1000\), \(i=0,\ldots,9\). Then
\[
 \frac{W_{10}^{10}}{Z_{10}}\ \ge\ 10!(99/100)^{10}
 \ \ge\ 0.9\cdot10! \ >\ 10\cdot 2^{18}.
\]
All nodes and weights can be taken rational, supported in \([0,1]\). The moment matching is exact. This refutes only the stated universal comparison constant under that normalization. I have not checked the original French source's conventions or the paper's specialized queueing claims. The order in the sample application for a fixed integer \(k\) could use Rio's valid \(k\)-dependent bound.

## Literature comparison and limits

* E. Rio, [Upper bounds for minimal distances in the central limit theorem](https://www.numdam.org/item/10.1214/08-AIHP187.pdf), 2009. Definition 3.1 and Theorem 3.1 treat every real \(p>1\) on the line. Proposition 3.1 and Remark 3.1 give \(W_p\le\pi e^{-1/2}p Z_p^{1/p}\) for integers \(p\ge4\). Rio explicitly corrects the constants of his 1998 announcement in the introduction. The line upper order at integer \(p\) is established.
* K. Bołbotowski and G. Bouchitté, [Sharp inequalities between Zolotarev and Wasserstein distances in \(\mathcal P_2(\mathbb R^d)\)](https://arxiv.org/abs/2511.00232), Theorem 3.1 gives \(W_2^2\le4Z_2\) sharply in arbitrary dimension, with strict inequality for unequal laws. Their proof uses a three-point coupling and martingale constraints. Their introduction describes the limitation of most earlier orders to the line. [Bołbotowski, arXiv:2510.27451](https://arxiv.org/abs/2510.27451) also gives a quadratic transport interpretation.
* [E. Mariucci and M. Reiß, arXiv:1710.02715](https://arxiv.org/abs/1710.02715), Definition 2 and Theorem 3, cites Rio's one-dimensional bound for all \(p\ge1\) using bounded tests. The inserted tests in the upper proof here are bounded because they lie between bounded dual functions.
* [Aimar, Nowak and Tomassi, arXiv:2612.26728](https://arxiv.org/abs/2612.26728) treat a different multiscale distance, with a line Zolotarev comparison of order strictly between 0 and 1. This does not supply the proposed all-order upper bound.
* Sup-inf smoothing is an established tool. Compare J.-M. Lasry and P.-L. Lions, *A remark on regularization in Hilbert spaces*, Israel J. Math. 55 (1986), 257–266, and [Azagra and Ferrera, arXiv:1401.5053](https://arxiv.org/abs/1401.5053). The local verification above is included to show the precise support, shift and dimension costs.

I searched title and abstract variants on arXiv and Crossref, including Rio, Zolotarev, Wasserstein, ideal metrics and transport. I did not find the full multivariate comparison at orders above two. That search does not establish priority. This is an independent argument, pending separate mathematical review.
