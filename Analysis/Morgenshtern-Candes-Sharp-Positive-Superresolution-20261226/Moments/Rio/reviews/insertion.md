# Comparison of transport and homogeneous smooth probability metrics

Independent statement review and derivation, 26 December 2026

## Conclusion

For \(1\le p<\infty\), \(d\ge1\), set \(m=\lceil p\rceil-1\), \(\alpha=p-m\). Give symmetric derivative tensors the multilinear operator norm. For probabilities with finite \(p\)-moments and equal mixed moments of degrees \(0,\ldots,m\), define
\[
 \zeta_p(\mu,\nu)=
   \sup_{[D^m f]_{\alpha}\le1}\left|\int f\,d(\mu-\nu)\right|,
 \qquad
 [D^m f]_\alpha=\sup_{x\ne y}
 \frac{\|D^m f(x)-D^m f(y)\|_{\rm op}}{|x-y|^\alpha}.
\]
Here \(D^0 f=f\). Taylor subtraction makes this finite. I independently obtain the claimed sharp orders of the best constants
\[
 \boxed{\quad
   \sup_{\mu\ne\nu}\frac{W_p(\mu,\nu)}{\zeta_p(\mu,\nu)^{1/p}}
   \asymp p(1+d/p)^{(1/2-1/p)_+} .
 \quad}
\]
Every implicit constant below is numerical unless otherwise stated. In particular, a symbol \(C^p\) always has an absolute base. No claim of priority is made.

The upper bound is an insertion result between the two functions in Kantorovich duality. The feature that preserves the dimension exponent is a local \(C^{1,1}\) construction before smoothing, both for the inserted function and for the scale cutoffs. Smoothing the cutoffs directly from bounded indicators would lose two powers of the kernel derivative scale.

## Dual reduction

It suffices to consider bounded continuous \(u,v\) on \(\mathbb R^d\) with \(u(x)-v(y)\le|x-y|^p\) for all \(x,y\). The supremum of \(\mu u-\nu v\) is \(W_p^p\) by Kantorovich duality. Equivalently first use the bounded cost \(\min(|x-y|^p,M)\), and let \(M\uparrow\infty\). The infima converge by weak compactness of couplings and testing any weak subsequential limit against each fixed truncated cost.

For an arbitrarily small \(\epsilon>0\) put
\[
 a(z)=\sup_x[u(x)-\epsilon-2^p|z-x|^p],\qquad
 b(z)=\inf_y[v(y)+2^p|z-y|^p],\qquad
 \rho(z)=(b(z)-a(z))^{1/p}.
\]
Both functions are bounded. They have attaining points, since the penalties tend to infinity. For a simultaneous pair \(x,y\) of attaining points the triangle inequality gives
\[
 \rho(z)^p\ge\epsilon+2^{p-1}(|z-x|^p+|z-y|^p).
 \tag{1}
\]
In fact this lower estimate holds for the expression minimized over pairs before taking the infimum. In particular \(\rho\ge\epsilon^{1/p}\). It suffices to insert a bounded \(g\) between \(u-\epsilon\) and \(v\) with the desired bound on its seminorm, then let \(\epsilon\) decrease to zero.

## Orders from one through two

At \(p=1\) use Kantorovich–Rubinstein duality. For \(1<p\le2\), the function \(z\mapsto |z|^p\) has \((p-1)\)-Hölder gradient with a numerical constant. Indeed if \(|x-y|\ge\max(|x|,|y|)/2\) use the gradient magnitudes. Otherwise integrate the Hessian along the segment, where the norm is bounded by \(C\max(|x|,|y|)^{p-2}\). Taylor expansion at \((1-t)x+ty\) gives for \(0\le t\le1\)
\[
       |(1-t)f(x)+tf(y)-f((1-t)x+ty)|
                    \le C t(1-t)|x-y|^p
 \tag{2}
\]
for \(f=2^p|\cdot|^p\) and its translates. Lower bounds on the expression survive suprema and upper bounds survive infima. Thus \(a\) satisfies the lower half of (2) and \(b\) the upper half.

Take \(g\) the pointwise supremum of all functions below \(b\) satisfying the lower half of (2). This family contains \(a\), so \(a\le g\le b\). Its supremum also satisfies that lower half. For every \(h,t\) the function
\[
 (1-t)g(z-th)+t g(z+(1-t)h)-Ct(1-t)|h|^p
\]
satisfies the lower half and is below \(b(z)\) by the upper inequality for \(b\). Hence it is below \(g(z)\). This is the upper half for \(g\). A bounded \(g\) satisfying both halves is globally Lipschitz with some finite constant, by taking a unit segment in the direction of each short increment and \(t\) equal to its length. Smooth convolution preserves (2), and the convolutions converge uniformly to \(g\). For any such smooth convolution \(f\), let \(t\downarrow0\) in (2) to obtain \(|f(y)-f(x)-Df(x)(y-x)|\le C|y-x|^p\). Compare the two affine Taylor polynomials at \(x,y\), first at \(y\) and then at \(y+|y-x|w\), \(|w|=1\). This proves \([Df]_{p-1}\le C'\) uniformly even as \(p\downarrow1\). Test with the smooth convolutions and pass to the limit. Using weighted inequalities for all \(t\), rather than just a midpoint inequality, avoids any blowup at one.

## Orders above two

Write \(S=\sqrt{p(d+p)}\). The target seminorm is at most \(C^p S^{p-2}\), equivalent up to an absolute base to \(C^p p^p(1+d/p)^{p/2-1}\) since \(p^2\le 3^p\).

### A local scale and two derivatives at dimension-free cost

First, \(\rho\) is Lipschitz with numerical constant, for example 8. For fixed \(x,y\) put
\[
 F(z)=v(y)-u(x)+\epsilon+2^p(|z-x|^p+|z-y|^p).
\]
By (1) for this expression, \(|z-x|,|z-y|\le 2^{-1+1/p}F(z)^{1/p}\). Thus \(|\nabla F^{1/p}|\le8\) and the infimum has the same Lipschitz bound. Boundedness of \(a,b\) also bounds \(\rho\) above.

Fix \(h>0\) and a center \(x\) with \(h/4\le\rho(x)\le 25h\). On the ball of radius \(2h\) about \(x\), \(a\) has Lipschitz bound \(L=C_0^p h^{p-1}\) and \(a(z)+A|z|^2\) is convex with \(A=C_0^p h^{p-2}\). In fact each point of the ball has an active site within \(41h\) by (1). Restrict the supremum to all sites within \(44h\) of the center. Each of the resulting functions has these bounds throughout the ball, by differentiation of its power penalty. This argument uses no absolute bound on the dual data.

Put \(\Delta=(h/64)^p,\ M=C_1^p h^{p-2}\), choosing \(C_1\) so large that
\[
                 M\ge2A,\qquad L/M\le h/100,\qquad L^2/(4M)\le\Delta/2.
\]
Define the bounded function on the whole space
\[
        F_h(z)=\Delta+\inf_{|w-z|\le h/2}
                       \{a(w)+M|z-w|^2\}.
\]
The same local estimates show
\[
                   a(x)+\Delta/2\le F_h(x)\le a(x)+\Delta .
 \tag{3}
\]
The minimizer displacement is at most \(L/M\), by comparison to \(w=z\). Near \(x\), say on \(B(x,h/10)\), the infimum may equivalently run over the fixed convex ball \(\overline B(x,h/4)\). Then \(F_h-M|\cdot|^2\) is concave by the infimum of affine functions. Also \(F_h+M|\cdot|^2\) is convex by partial minimization of a jointly convex function. For the latter, use convexity of \(a(w)+A|w|^2\) and positive semidefiniteness of the block form
\[
             2M|z|^2-2M z\cdot w+(M-A)|w|^2 .
\]
Thus \(F_h\) is locally \(C^{1,1}\) with Hessian norm at most \(2M\). One may equivalently use mollification of the two quadratic inequalities to obtain these distributional derivative bounds. Its local gradient is bounded by \(C^p h^{p-1}\), for example by the gradient magnitude of an active quadratic. These estimates are needed only on the displayed range of scales.

The scale cutoffs also need two dimension-free derivatives. Let \(b_h(z)\) be \(\rho(z)/h-1\) clipped to \([0,1]\). For a fixed large numerical \(K\) set
\[
 R_h(y)=\inf_w[b_h(w)+K h^{-2}|y-w|^2],\qquad
 Q_h(z)=\sup_y[R_h(y)-2K h^{-2}|z-y|^2].
\]
These take values in \([0,1]\) and have Lipschitz bound \(8/h\) by translation. The function \(R_h-K h^{-2}|\cdot|^2\) is concave. Applying the preceding quadratic argument to \(-R_h\) gives \(\|D^2 Q_h\|_{\rm op}\le4Kh^{-2}\) almost everywhere and \(Q_h\in C^{1,1}\). Both optimizing displacements are at most \(h/\sqrt K\). With \(\sqrt K\ge128\), \(Q_h\) equals zero when \(\rho\le3h/4\) and one when \(\rho\ge 9h/4\). These numerical margins will be used after convolution.

### Smoothing kernel

For \(n=\lceil p\rceil+2\) let \(P\) be the probability density proportional to \((1-|z|^2)_+^n\). Its support is the unit ball. For \(0\le j\le\lceil p\rceil\) and unit vectors \(v_i\) we have
\[
        \|\partial_{v_1}\cdots\partial_{v_j}P\|_1\le (CS)^j .
 \tag{4}
\]
Here is a direct calculation. First take all directions to be the first axis. Leibniz expansion of the derivative before normalization gives terms indexed by \(0\le i\le\lfloor j/2\rfloor\), whose absolute values are
\[
 \frac{j!}{i!(j-2i)!}\frac{n!}{(n-j+i)!}
     (2|z_1|)^{j-2i}(1-|z|^2)_+^{n-j+i}.
\]
Integration by the beta integral and division by the normalizer give a total at most
\[
 \frac{\Gamma(1+n+d/2)}{\Gamma(1+n+d/2-j/2)}
 \sum_i\frac{j!\,2^{j-2i}}{i!(j-2i)!}
                   \frac{\Gamma((j-2i+1)/2)}{\sqrt\pi}.
\]
By recurrence and \(\Gamma(t+1/2)\le\sqrt t\,\Gamma(t)\) the ratio is at most \((1+n+d/2)^{j/2}\). The remaining gamma factor with the power of two is the absolute moment of a centered Gaussian of variance two and is bounded by \((C\sqrt j)^{j-2i}\). Using \(j!/(j-2i)!\le j^{2i}\) and summing \(j^i/i!\) proves (4) for repeated directions. Rotation and the polarization identity cost at most \(j^j/j!\le e^j\) for mixed directions. This proves (4) including its dimension dependence.

Use \(P_h\) for this density rescaled to the ball of radius \(\tau h\), with fixed \(\tau=1/4096\). Put
\[
       A_h=Q_h*P_h,\qquad G_h=F_h*P_h,\qquad
       w_h=A_h-A_{8h},\qquad
       g=\sum_{h\in8^{\mathbb Z}}w_h G_h .
\]
There are only finitely many potentially nonzero \(w_h\), because \(\rho\) is bounded and bounded away from zero. The cutoffs \(A_h\) are zero when \(\rho\le h/2\), one when \(\rho\ge3h\). Thus \(w_h\ge0,\ \sum_h w_h=1\), and at a point in the support of \(w_h\) we have \(h/2\le\rho\le24h\). The number of such scales at any point is bounded by a numerical constant.

If \(x\in\operatorname{supp}w_h\) and \(|z-x|\le \tau h\), then \(h/4\le\rho(z)\le25h\). By (3), \(a(z)+\Delta/2\le F_h(z)\le b(z)-\Delta/2\), since \(\rho(z)^p\ge(h/4)^p\). Moreover \(a(z)\ge u(x)-\epsilon-(2\tau h)^p\), \(b(z)\le v(x)+(2\tau h)^p\). Since \((2\tau h)^p\le\Delta/2\), we have
\[
           u(x)-\epsilon\le G_h(x)\le v(x)
\]
on the support of each weight. The convex blend inserts the desired function.

### High derivatives

For positive \(j\le m+1\), differentiate up to twice before convolution and put any remaining derivatives on \(P_h\). The local bounds and (4) give, at every \(x\in\operatorname{supp}w_h\),
\[
 \|D^jG_h(x)\|_{\rm op}\le C^p h^{p-j} S^{(j-2)_+},\qquad
 \|D^jw_h(x)\|_{\rm op}\le C^p h^{-j} S^{(j-2)_+}.
\]
All local estimates hold on a neighborhood of the smoothing support. Also \(|G_h(x)-a(x)|\le C^p h^p\) there by (3) and the Lipschitz bound on \(a\). This last subtraction is important. In the derivative of the blend, when all \(j\) derivatives hit \(w_h\), replace \(G_h(x)\) by \(G_h(x)-a(x)\) by \(\sum_h D^j w_h(x)=0\). This algebraic subtraction takes place after differentiation. No derivative of \(a\) is involved. The product rule and
\((i-2)_++(j-i-2)_+\le(j-2)_+\) give
\[
                 \|D^j g(x)\|_{\rm op}
                      \le C^p\rho(x)^{p-j}S^{(j-2)_+}.
\]
Take \(j=m,m+1\), with \(m\ge2\). At distance \(t=|x-y|\le \rho(x)/16\), all scales on the segment are comparable to \(\rho(x)\). Bound the difference of \(m\)-th derivatives by the lesser of \(C^p\rho(x)^\alpha S^{m-2}\) and \(C^p t \rho(x)^{\alpha-1}S^{m-1}\). The weighted geometric mean with weights \(1-\alpha,\alpha\) is \(C^p S^{p-2}t^\alpha\). At larger distances use \(\rho(x),\rho(y)\le24t\) and the order-\(m\) bound at both endpoints. Hence \([D^m g]_\alpha\le C^p S^{p-2}\). Integer \(p\) uses \(\alpha=1\) and needs no limiting argument. This completes the upper bound.

## Matching lower bounds

Subtracting the degree-\(m\) Taylor polynomial at zero of an admissible test bounds its absolute remainder by \(\Gamma(1+\alpha)|x|^p/\Gamma(1+p)\). This follows by the integral remainder applied to \(D^m f-D^m f(0)\) along the radial segment, with the direct Hölder estimate if \(m=0\).

On a line use \(m+1\) interpolation nodes at the Chebyshev extrema on \([-1,0]\). For \(m=0\) use zero alone. If \(\lambda_i\) are the Lagrange weights at one, \(\sum|\lambda_i|=T_m(3)\le6^m\) by alternation. The signed measure \(\delta_1-\sum_i\lambda_i\delta_{x_i}\) kills every polynomial of degree at most \(m\). Its normalized positive and negative parts have \(\zeta_p^{1/p}\le C/p\) by Taylor subtraction, while their \(W_p\) is bounded below by a numerical constant from the atom at one. This works in every dimension by embedding, and already suffices for \(p\le2\) or \(d\le32p\).

For \(p>2\) and \(d>32p\) take \(N=16\lceil p\rceil\). On \(\{-1,1\}^N\) let \(P_0\) be uniform and use Carathéodory to find a probability \(P_1\) on at most \(\sum_{i\le m}\binom Ni\) vertices matching the moments through \(m\). Include the constant row, and use that only squarefree monomials are needed on the cube. A Hamming ball of radius \(N/16\) has at most \((16e)^{N/16}\) vertices by the binomial sum bound. Since \(m\le N/16\), the union of such balls about the support of \(P_1\) occupies less than half the cube. Thus \(W_2(P_0,P_1)\ge c\sqrt N\). Taylor subtraction gives \(\zeta_p(P_0,P_1)\le(C\sqrt N/p)^p\).

Take products of \(q=\lfloor d/N\rfloor\) copies of each law and pad by zero coordinates. The product moments still match. Every coupling has squared Euclidean cost at least the sum of the \(q\) optimal block costs, so \(W_p\ge W_2\ge c\sqrt{qN}\). Replacing one block at a time in the integral of a test proves \(\zeta_p\le q(C\sqrt N/p)^p\), because each coordinate restriction has the same or smaller derivative seminorm. The ratio is at least \(cp\,q^{1/2-1/p}\) as claimed.

## Further implications and norm conventions

The insertion upper bound applies unchanged to the geodesic Euclidean cost on a flat torus, by lifting bounded periodic potentials and retaining periodicity in every step. Use the homogeneous operator seminorm of the lifted periodic test. The lower examples can be placed in a small Euclidean patch, where pairwise costs are unchanged, and restriction of periodic tests proves the same lower estimate. No moment conditions are needed in the torus upper bound. The compact examples on that patch still have Euclidean mixed moments matched. The homogeneous operator bound also implies an upper bound for the larger test class defined by separate Hölder constraints on each coordinate partial. The same lower bound in that larger class would require a distinct argument. The equivalence costs between the two seminorms depend on dimension and order.

The same scale construction gives extension of scalar data \(|h(x)-h(y)|\le |x-y|^p\) from closed Euclidean subsets, with the inserted function having its jets of positive order through \(m\) zero there. In the construction take both envelopes over that subset with \(u=v=h\). For compact sets use \(\epsilon>0\) and pass to a local limit. For flatness note \(a(z)\ge h(x)-\epsilon-2^p|z-x|^p\), \(b(z)\le h(x)+2^p|z-x|^p\) for \(x\) in the set. The smoothed blend stays within \(C^p\rho(z)^p\) of \(a(z)\) and \(\rho(z)^p\le\epsilon+2^{p+1}|z-x|^p\). Local compactness follows from this bound and the derivative estimates. At low orders use the insertion between \(a,b\) itself. For only one point use the constant extension. Exhaust general sets by compact subsets. This result concerns flat prescribed jets. It gives no bound for general higher-order Whitney fields. The lower example with separated supports can be modified to yield scalar flat separator lower bounds by first discarding the vertices too close to the cubature measure using symmetrization or a code construction. A direct code version is as follows. Take \(N\) even with \(N\ge 16\lceil p\rceil\) and a binary linear subspace of dimension \(N/2\) whose orthogonal complement has minimum Hamming weight above \(N/16\). A uniformly random such subspace works with positive probability by the binomial volume bound. Another coset is at Hamming distance at least \(N/16\) from this subspace by the same volume bound. The uniform sign-vector laws on the two cosets agree on monomials through \(m\), by orthogonality of the corresponding characters. Their products on \(q\) blocks have supports separated by \(c\sqrt{qN}\), and their smooth discrepancy obeys the same upper bound as before. Prescribing two constant values differing by the \(p\)-th power of the separation forces every extension to have seminorm at least the claimed order to power \(p\). For small dimensions the constant-in-\(d\) order also follows from a flat jet of value zero at zero and value one at a unit vector by the Taylor bound.

## Literature assessment

The separately filed exact line report details Rio's original comparison, Bobkov's extension and the exact quadratic prior.
* S. G. Bobkov and M. Ledoux, [Fourier analytic bounds for Zolotarev distances, and applications to empirical measures](https://doi.org/10.1007/978-3-032-06057-0_9), [author text](https://www-users.cse.umn.edu/~bobko001/preprints/Fourier.for.Zolotarev-type.distance.5.pdf), introduce (1.2) on p. 2 and motivate their work by a possible higher-dimensional extension on p. 3. Definition 2.1 uses partial-derivative seminorms up to factors depending on \((p,d)\). Their Proposition 3.1 covers \(0<p\le1\). The comparison here applies in the upper-bound direction under their partial-derivative convention. Their periodic discrepancy and empirical estimates should be distinguished from a sharp operator-norm comparison constant. See also S. G. Bobkov and F. Götze, [A quantitative Cramér–Wold theorem for Zolotarev distances](https://arxiv.org/abs/2506.17745), for a different higher-dimensional comparison via one-dimensional marginals.
* K. Bołbotowski and G. Bouchitté, [Sharp inequalities between Zolotarev and Wasserstein distances](https://arxiv.org/abs/2511.00232), Theorems 3.1 and 4.1, settle \(p=2\) sharply and give a reverse estimate under a common mean. Their [Kantorovich–Rubinstein duality theory for the Hessian](https://arxiv.org/abs/2412.00516) and K. Bołbotowski's [Bi-martingale optimal transport and its applications](https://arxiv.org/abs/2510.27451) develop relevant second-order duality. I found no direct implication in higher orders.
* V. Kryštof, [Generalized versions of Ilmanen lemma](https://doi.org/10.14712/1213-7243.2015.245), *Comment. Math. Univ. Carolin.* 59 (2018), 223–231, Theorem 3.1, Corollary 3.2 and Theorem 2.6, gives the order-\(1+\alpha\) insertion in the weighted Jensen form used above. Thus the dimension-free order for \(1<p<2\) is accessible from existing insertion theory and Kantorovich duality. This is no sharp constant argument. See also P. Bernard, [Lasry–Lions regularization and a lemma of Ilmanen](https://arxiv.org/abs/1001.3129), A. Fathi and M. Zavidovique, [Ilmanen's lemma on insertion of \(C^{1,1}\) functions](https://arxiv.org/abs/1007.3463), and H. Attouch and D. Azé, [Approximation and regularization of arbitrary functions in Hilbert spaces by the Lasry–Lions method](https://www.numdam.org/item/AIHPC_1993__10_3_289_0/). Quadratic regularization and sup/inf insertion are classical. The relevant quantitative issue here is preserving two dimension-free derivatives in both pieces throughout the higher-order blending.
* M. Johanis, [On Whitney-type extension theorems for smooth mappings between Banach spaces](https://arxiv.org/abs/2507.09384), Lemma 12, Theorem 13 and Corollaries 14–15, proves a finite-dimensional separator obstruction and nonextension in infinite dimensions for second and higher regularity. The fixed-modulus finite bound in Lemma 12 is weaker than the sharp scalar two-set construction above, and treats a particular geometric configuration. J. C. Wells, *Differentiable functions on Banach spaces with Lipschitz derivatives*, J. Differential Geometry 8 (1973), 135–152, is an earlier source on the infinite-dimensional obstruction cited there. Compare M. Johanis, V. Kryštof and L. Zajíček, [On Whitney-type extension theorems on Banach spaces](https://arxiv.org/abs/2305.19995), and D. Azagra and C. Mudarra, *\(C^{1,\omega}\) extension formulas for 1-jets on Hilbert spaces*, Adv. Math. 389 (2021), 107928, on the positive first-derivative regime. A. Chang, [The Whitney extension theorem in high dimensions](https://arxiv.org/abs/1508.01779), considers dimension bounds for a different full-jet extension problem. The same smoothness word can describe different derivative norms, domain classes and linearity requirements.
* I searched arXiv and Crossref for smooth or ideal probability metrics, minimal distances, higher-order transport, Hessian duality, Zolotarev norms, negative Sobolev and Besov norms, smooth test discrepancies, Whitney extension, semiconvex insertion and smooth separators. Gaussian-smoothed Wasserstein distance, quantitative Cramér–Wold bounds and ordinary comparisons with distributional negative norms do not by themselves give the same homogeneous upper bound. I did not locate a prior theorem with this joint \(p,d\) dependence or a conflicting example. Index coverage and full-text access are incomplete. This is an overlap assessment only.
