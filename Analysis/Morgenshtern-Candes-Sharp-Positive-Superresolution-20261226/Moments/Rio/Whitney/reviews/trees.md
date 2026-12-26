# Independent extension argument for full scalar Whitney fields

26 December 2026. This proof was developed before seeing the proposed manuscript proof. It uses a quadratic penalty on each small midpoint step and a stopping probability proportional to the squared step. The stopping rule controls large displacements of the entire tree, including any chosen continuations. This allows a different reference polynomial at every node without a dimension-dependent selection estimate. The construction is nonlinear.

## Statement

Write \(m=\lceil p\rceil-1,\ 2<p<\infty,\ \alpha=p-m,\ \Gamma_p=\Gamma(p+1),\ B=\sqrt{p(p+d)}\). Let \(E\subset\mathbb R^d\) be nonempty and closed, and \(P_a\) real polynomials of degree at most \(m\), indexed by \(a\in E\). Assume
\[
 \|D^j(P_a-P_b)(a)\|\le |a-b|^{p-j}/\Gamma(p-j+1),\qquad 0\le j\le m.
\]
All norms on derivatives are full multilinear Euclidean operator norms. There is \(g\in C^{m,\alpha}\) in the homogeneous sense, \(J^m_a g=P_a\) on \(E\), with
\[
 [g]_p\le C^p B^{p-2}/\Gamma_p .
\]
The base \(C\) is absolute. No bound on the lower derivatives at infinity is asserted. Discrete examples with constant jets already require at least \(c^p B^{p-2}/\Gamma_p\).

## Polynomial comparison and auxiliary scale

For \(0\le j\le m\) the Taylor formula at \(a\) gives
\[
 \|D^j(P_a-P_b)(z)\|
 \le \frac{2^{\lceil p\rceil}}{\Gamma(p-j+1)}
          (|a-b|+|z-a|)^{p-j}.                                  \tag{1}
\]
Indeed the generalized binomial coefficients through order \(m-j\) are nonnegative and bounded individually by those for \(\lceil p-j\rceil\). For \(j\le4\) the denominator can be replaced by \(\Gamma_p\) at an additional cost at most \(p^4\le C^p\). Derivatives above degree \(m\) vanish. In particular the polynomial coefficients are continuous on \(E\).

Fix \(t>0\) and use \(W_a(y)=(t^2+|y-a|^2)^{p/2}\), \(\rho(y)=\operatorname{dist}(y,E)\). Write \(S(y)=t+\rho(y)\). For positive absolute constants \(A,D\), first taking \(A\) large and then \(D\) sufficiently large compared with \(A\), put
\[
 L(y)=\sup_{a\in E}\big(P_a(y)-A^p W_a(y)/\Gamma_p\big),\qquad
 U(y)=\inf_{a\in E}\big(P_a(y)+A^p W_a(y)/\Gamma_p\big).
\]
By (1) applied to both indices and the triangle inequality, \(L\le U\). All optimizing anchors satisfy \(t+|y-a|\le C S(y)\). To check this let \(b\) be nearest to \(y\). Then \(|P_a(y)-P_b(y)|\le C_0^p W_a(y)/\Gamma_p\) since \(|a-b|\le2|a-y|\). Comparing with \(b\) gives \(W_a(y)\le2W_b(y)\) for an optimizer when \(A\ge2C_0\), and proves coercivity and attainment by continuity. In particular \(0\le U-L\le2A^p S(y)^p/\Gamma_p\).

Use \(\delta_h^2 f(y)=(f(y+h)+f(y-h))/2-f(y)\). For \(0<|h|\le t/(4p)\), define
\[
 c(y,h)=\inf_{a\in E}\left[-\delta_h^2 P_a(y)
                       +\frac{D^p |h|^2}{t^2\Gamma_p}W_a(y)\right].
\]
The same anchor bound holds for this optimization. Indeed
\[
 |\delta_h^2(P_a-P_b)(y)|\le C_1^p |h|^2 W_a(y)/(t^2\Gamma_p)
\]
for nearest \(b\), by (1) with \(j=2\) on the segment. Again take \(D\ge2C_1\). Moreover
\[
 L(y)\le \tfrac12(L(y+h)+L(y-h))+c(y,h).                           \tag{2}
\]
To see this let \(e\) attain \(L(y)\). The left side less the average is at most
\(-\delta_h^2 P_e(y)+(A^p/\Gamma_p)\delta_h^2 W_e(y)\).
For every \(a\) the difference between the polynomial second differences for \(e,a\) is bounded by \(C^p|h|^2 W_a(y)/(t^2\Gamma_p)\), since \(t+|e-y|\le C S(y)\le C(t+|a-y|)\). The \(W_e\) term fits the same estimate with another absolute base by its Hessian bound \(\|D^2 W_e(z)\|\le p^2(t^2+|z-e|^2)^{(p-2)/2}\). Choosing \(D\) large proves (2). For nearest \(b\) one also has
\[
 c(y,h)\le -\delta_h^2 P_b(y)+D^p |h|^2 S(y)^p/(t^2\Gamma_p).       \tag{3}
\]

## Midpoint trees

At a node \(y\) one may stop with charge \(U(y)\) or choose the above \(h\), set \(\theta=8p^2|h|^2/t^2\le1/2\), and evaluate
\[
 \theta U(y)+(1-\theta)
      \left[c(y,h)+\tfrac12(\text{child values at } y+h,y-h)\right].
\]
Here the half-sum of the two child values is meant. Take \(F_t\) to be the infimum of these values over all finite trees, with depth zero allowed. By (2) and induction \(L\le F_t\le U\). For every allowed \(h\), attaching nearly minimizing trees at the two children gives
\[
 -\delta_h^2 F_t(y)
 \le c(y,h)+\frac{\theta}{1-\theta}(U(y)-F_t(y)).                    \tag{4}
\]
Thus for any fixed numerical \(C_2\) and anchor \(a\in E\) with \(|y-a|\le C_2t\), (3), (4) and (1) give
\[
 -\delta_h^2(F_t-P_a)(y)\le C^p |h|^2 t^{p-2}/\Gamma_p .
\]
Dependence of \(C\) on a chosen absolute \(C_2\), say \(C_2=20\), is harmless.

The upper second difference is subtler. Fix any tree evaluated at \(y\), choosing actual minimizing anchors for each \(U\) and \(c\) at each vertex. Reuse all these choices and all steps when translating the root by \(v\). Denote the resulting value by \(J(y+v)\). Since the costs are infima, \(F_t(y+v)\le J(y+v)\), with \(J(y)\) as close to \(F_t(y)\) as desired by the initial tree choice.

Write \(z\) for displacement relative to the root at a node and \(w\) for its reach probability, the product of \((1-\theta)/2\) along the path. Endpoint charges occur at every stopping node with weight \(w\), and at each internal node with weight \(w\theta\). Call these weights \(b\). Internal midpoint charges have weights \(w(1-\theta)\). The following estimate is uniform over finite trees:
\[
 \sum_{\rm endpoint} b\Psi(z)+
 \sum_{\rm internal}w\theta\Psi(z)\le 3,\qquad
             \Psi(z)=(1+|z|^2/t^2)^{p/2}.                        \tag{5}
\]
In fact \(\|D^2\Psi\|\le p^2\Psi/t^2\) and \(\|D\log\Psi\|\le p/(2t)\). On the allowed step segment \(\Psi\le e^{1/8}\Psi(z)\), so \(\delta_h^2\Psi(z)\le(\theta/8)\Psi(z)\). Thus the total weighted value over the two children is at most \(w(1-7\theta/8)\Psi(z)\). Telescoping proves \(\sum_{\rm leaf}w\Psi+(7/8)\sum_{\rm internal}w\theta\Psi\le1\), giving (5). This estimate avoids uncontrolled moments from trees of large depth.

Subtract \(P_a(y+v)\) throughout the tree. At endpoint charges subtract \(P_a(y+z+v)\). At internal charges add \(\delta_h^2P_a(y+z+v)\). These changes telescope exactly to the subtraction at the root, since
\(\theta P_a+(1-\theta)(-\delta_h^2 P_a+\tfrac12(P_{a,+}+P_{a,-}))=P_a\).
Each selected anchor \(e\) at a node satisfies \(t+|y+z-e|\le C(t+|z|)\) by \(|y-a|\le C_2t\). For \(|v|\le t/2\), the Hessian of a corrected endpoint charge is bounded by
\[
 C^p t^{p-2}\Psi(z)/\Gamma_p ,
\]
using (1) on \(P_e-P_a\) and the Hessian estimate for \(W_e\). The corresponding bound for a corrected internal charge is
\[
 C^p (|h|^2/t^2)t^{p-2}\Psi(z)/\Gamma_p .
\]
Indeed the polynomial term has the form \(\delta_h^2(P_a-P_e)\), so its Hessian is bounded by \(|h|^2\) times a fourth derivative bound along the segment, zero for \(m<4\). The \(W_e\) term already has the factor \(|h|^2/t^2\). Summing by (5) gives \(\|D^2(J-P_a)(y+v)\|\le C^p t^{p-2}/\Gamma_p\). Evaluating at opposite translates and sending the error at the root to zero gives the upper second difference.

We therefore have for \(|y-a|\le 20t\),
\[
 |(F_t-P_a)(y)|\le C^p t^p/\Gamma_p,\qquad
 |\delta_h^2(F_t-P_a)(y)|\le C^p|h|^2t^{p-2}/\Gamma_p
                           \quad (|h|\le t/(4p)).                  \tag{6}
\]
The value bound follows from \(L,U\) using \(a\) itself. These estimates imply continuity and a local \(C^{1,1}\) estimate on the indicated open ball. On small subballs add and subtract suitable quadratic functions to get locally bounded midpoint convex or concave functions, hence continuous functions. Convolving there gives smooth functions with Hessian bound \(C^p t^{p-2}/\Gamma_p\). A first derivative bound \(C^p t^{p-1}/\Gamma_p\) follows on the ball of radius \(10t\) by a step of length \(t\), using the value bound. One may pass to the limit or use these smooth estimates inside the final convolution. The same argument with enlarged constants on other bounded balls proves continuity everywhere. No selection of a measurable near-optimal tree is needed.

## Reproducing the reference polynomials and combining scales

Use a smooth probability kernel \(K\) supported in the unit ball with \(L^1\) norm of each mixed derivative along \(j\) fixed unit directions at most \((CB)^j\) for \(j\le m+1\). The polynomial kernel in cutoff.tex, rescaled to half the ball and convolved with a smooth probability on the remaining half, has these properties. For \(K_s(x)=s^{-d}K(x/s)\), take distinct \(\lambda_i\in[1/2,1]\) for \(0\le i\le m\), namely the affine images of the Chebyshev extrema on \([-1,1]\). Let \(c_i\) be their interpolation weights at zero. They annihilate powers \(1,\ldots,m\), sum to one, and \(\sum|c_i|=|T_m(-3)|\le6^m\) by alternation. The signed kernel
\[
 Q_t=\sum_i c_i K_{\lambda_i t}
\]
has mass one and reproduces every polynomial through \(m\) by convolution. Its mixed directional derivatives have \(L^1\) norms bounded by \(C^p (B/t)^j\), including \(j=0\), for \(0\le j\le m+1\).

Define \(G_t=F_t*Q_t\). For \(|x-a|\le 5t\),
\[
 \|D^j(G_t-P_a)(x)\|\le
    C^p B^{(j-2)_+}t^{p-j}/\Gamma_p,\qquad 0\le j\le m+1.           \tag{7}
\]
Indeed apply the estimates following (6) to \(F_t-P_a\), placing at most two derivatives on that difference and the remainder on the reproducing kernel. One may first mollify \(F_t-P_a\), then pass to the limit. This gives the claimed bound in the full operator norm since the estimate is simultaneous for every choice of unit directions.

Off \(E\) use the smooth cutoffs from the Rio manuscript on \(\{\rho\ge t\}\) with width \(t/1000\), \(t\) dyadic, and \(w_t=H_t-H_{2t}\). They sum to one there, have at most three active scales at each point with \(.99t\le\rho(x)\le2t\), and satisfy \(\|D^j w_t\|\le C^p B^{(j-2)_+}t^{-j}\). The sum is locally finite off \(E\). Put \(g=\sum_t w_tG_t\) there and prescribe \(g(a)=P_a(a)\) on \(E\). At \(x\notin E\), choose any nearest \(a\). Differentiating \(\sum_t w_t(G_t-P_a)\) with the fixed reference polynomial and using (7) gives
\[
 \|D^j(g-P_a)(x)\|\le
 C^p B^{(j-2)_+}\rho(x)^{p-j}/\Gamma_p,\qquad 0\le j\le m+1.        \tag{8}
\]
The product rule uses \((i-2)_++(j-i-2)_+\le(j-2)_+\). For \(j\le m\) this remains true with arbitrary \(a\in E\) and \(\rho(x)\) replaced by \(|x-a|\). Compare nearest and arbitrary anchors by (1), noting that the gamma ratio \(\Gamma(p+1)/\Gamma(p-j+1)\le p^j\le C^p B^{(j-2)_+}\).

Define the candidate \(j\)th derivatives on \(E\) as \(D^jP_x(x)\), \(0\le j\le m\). The resulting fields \(J_j\) obey
\[
 \|J_j(y)-D^jP_a(y)\|\le
 C^p B^{(j-2)_+}|y-a|^{p-j}/\Gamma_p,\qquad a\in E,\ y\in\mathbb R^d
\]
by (8) and the hypotheses. This gives continuity at \(E\) and differentiability of \(J_j\) there with derivative \(J_{j+1}\) for \(j<m\), as \(p-j>1\). If \(r=|x-y|\ge\rho(x)/2\), compare \(J_m(x),J_m(y)\) with the constant \(D^mP_a\) for nearest \(a\) to \(x\). Otherwise the segment stays at comparable distance from \(E\). The differences in order \(m\) are controlled by the same comparison and by integrating (8) with \(j=m+1\) along that segment. The two bounds are \(C^p/\Gamma_p\) times \(B^{m-2}\rho(x)^\alpha\) and \(B^{m-1}\rho(x)^{\alpha-1}r\). Interpolating with weights \(1-\alpha,\alpha\) proves the claim.

## Sharpness

For \(h=\lceil p\rceil\), \(d\ge h\), let \(n=\lfloor d/h\rfloor\). The manuscript's unit-ball packing and product argument gives finite moment-matched laws with support separation \(s=\sqrt n/5\) or larger and \(Z_p\le 2n/m!\). Prescribe constant polynomials \(s^p/\Gamma_p\) on one support and zero on the other. All hypotheses hold. Every extension then has seminorm at least
\[
 \frac{s^p m!}{2n\Gamma_p}\ \ge\ c^p B^{p-2}/\Gamma_p
\]
by \(n\ge d/(2h)\) and \(m!\ge(cp)^p\). For \(d<h\), prescribe the two constant jets zero and \(1/\Gamma_p\) at two points distance one. Taylor subtraction gives a lower bound \(1/\Gamma(1+\alpha)\), sufficient since \(B\le Cp\) and \(\Gamma_p\ge(cp)^p\). Thus any missing constants at most exponential in \(p\) cannot change the stated joint order after taking roots.
