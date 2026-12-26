# Sharp Hessian smoothing and convex approximation

Independent review, 26 December 2026. This covers the optional sharpening at lines 137–165 of the transfinite supplement, the updated Convex/coercive.tex (SHA-256 b1212109c5a5f300c3d6e34f10dfffc95925c9f0af4d10c93f9d15c11d8a9573) and Convex/consequences.tex (SHA-256 7376ccea29ad1ef59d236f07652186710c23d23a8e7ab3fc1891e794d762b9c6). I also independently derived the conjugate-domain equivalence before reading the TeX argument. The final section gives additional implications for uniformly approximating metric projections.

**Verdict.** All reviewed mathematical claims pass. The averaging argument gains exactly the missing coefficient without a hidden multiplicative loss. The shift by the quadratic has the right sign and factor. The global theorem uses a lower Hessian bound in operator order at each point. Positivity in each single direction alone would not support the converse. No uniform lower bound over the whole space is asserted.

## The regularity threshold and Moreau envelope

For \(f(x)=\|x^+\|_2\) the scalar profile \(r\mapsto\sqrt{s^2+r^2}-s\) is nondecreasing and convex on \([0,\infty)\). The inequalities \(r-s\le\sqrt{s^2+r^2}-s\le r\) prove the claimed comparison. The coordinatewise derivative of \((t^+)^2\) has Lipschitz constant two, so summing the scalar Taylor estimates yields a full Fréchet error at most \(\|h\|^2\). The gradient formula follows from the outer square root. The derivative of the radial gradient map \(y\mapsto y/\sqrt{s^2+\|y\|^2}\) has eigenvalues \((s^2+\|y\|^2)^{-1/2}\) tangentially and \(s^2(s^2+\|y\|^2)^{-3/2}\) radially. Both are bounded by \(1/s\). The positive part is nonexpansive. The positive unit-sphere flatness proof only needs monotonicity of the candidate forced by the global upper bound and its odd second-order estimate. It applies here with the sphere value \(\sqrt{s^2+R^2}-s\). Zero attains this deficit. The obstruction also answers the preceding unnumbered question on p. 4 of Azagra [arXiv:1201.4760v6](https://arxiv.org/abs/1201.4760) asking for global \(C^2\) approximation on separable Hilbert space for inputs bounded on bounded sets.

For \(F\) convex and Lipschitz with constant \(L\), the minimizer \(p_x\) in the envelope is unique. Coercivity follows from a linear lower bound, and the quadratic midpoint gap forces minimizing sequences to be Cauchy. Comparing at \(p_x+t'(z-p_x)\) and letting \(t'\downarrow0\) gives the stated subgradient. The supporting affine lower bound after minimizing the added quadratic has slope \((x-p_x)/t\) and touches the envelope at \(x\). Reuse of \(p_x\) gives the uniform opposite remainder \(\|h\|^2/(2t)\). By monotonicity,
\[
 \|(\nabla F_t(x)-x/(2t))-(\nabla F_t(y)-y/(2t))\|^2
 =t^{-2}\big(\|x-y\|^2/4-\langle x-y,p_x-p_y\rangle+
             \|p_x-p_y\|^2\big)\le\|x-y\|^2/(4t^2).
\]
This verifies both the centering and the shifted Lipschitz constant. The value bound is the minimum of \(-Lr+r^2/(2t)\). There is no difficulty for \(L=0\).

## Local smoothing with leading constant one

**Lines 47–95.** The enlargements of \(P_{j+1}\) by compactness are legal after \(P_j\) is chosen. Include an additional vector from a fixed complete orthonormal sequence at each step. The finite-dimensional closed radius \(r\) ball lies inside the domain even for an arbitrarily small input margin. The strong convergence of the projections makes the weights locally finite: once \(\|Q_j x\|<\sqrt A/2\), the same tail norm is \(<\sqrt A\) for all later indices in a common neighborhood. Both weight derivatives have the correct signs and factors. The \(j=0\) convention means that all upper products involving \(\rho,\rho'\) vanish.

**Lines 96–137.** Orthogonality gives
\[
 (b_{j-1}-b_j)^2\le (a_{j-1}-a_j)(c_{j-1}-c_j)
\]
for \(j\ge1\). Thus the piecewise constant derivative of the interpolation has \(L^2\) norm at most one, and its primitive agrees at every endpoint by telescoping. Hardy's bound is the integral of \(t^{-1/2}\) from zero to one via Minkowski. The estimates of both displayed integrals follow immediately by Cauchy–Schwarz, using \(\int_A^B ds/s=M\). At a zero-length step \(c\) can still jump. The discrete term with \(\rho(a_{j-1})\delta_j c\) correctly includes it. In the other term one obtains simultaneously
\[
 a_j|\delta_j\rho|\le C/M,\qquad
 a_j|\delta_j\rho|\le w_j+e_j,\quad
 e_j=\frac C{M^2}\int_{(a_j,a_{j-1})\cap[A,B]}ds/s .
\]
The first uses nonnegativity and \(a_j\le a_{j-1}\) and holds also when \(a_j=0\). The second follows by integrating \(s|\rho'|\). Summing \(e_j\) costs at most \(C/M\). Adding the two other summable errors, from \(2a_j|\delta_j(\rho'b^2)|\) and the discrete \(c\) term, proves the pointwise estimate with \(\min(w_j,C/M)c_j\) and total error \(C/M\). The unweighted estimates are obtained inside the integrals and do not require division by an endpoint possibly equal to zero.

**Lines 139–165.** In an even convolution the restriction of the input to \(P_l H\) has gradient Lipschitz constant at most one and convolution preserves that constant. Choosing a sufficiently small radius below \(R-r\) gives the desired two errors irrespective of the finite dimension. At the projected point
\[
 \|Q_l\nabla u(P_lx)\|\le\tau+\|(P_l-P_{l-1})x\|
                  =\tau+\sqrt{a_{l-1}-a_l}.
\]
For the omitted first-order Taylor term the average of \(\sqrt{a_l(a_{l-1}-a_l)}\) over the \(J\) indices is at most \(a_j/\sqrt J\), by telescoping the second factor in Cauchy–Schwarz. This gives the exact coefficient \(1/2+J^{-1/2}\) and the remaining error \(\tau(1+r)\). The derivative costs the displacement \(\sqrt{a_l}\), omitted gradient as above, and convolution error \(\tau\). The Hessian estimate follows by pulling back via \(P_l\) twice. The quantities \(d_j\) are nonnegative, at most \(c_j\), and satisfy
\[
 \sum_{j\ge0}d_j=J^{-1}\sum_{k=1}^J\sum_{j=0}^{k-1}c_j
                 \le (J+1)/2\le J.
\]
This uses \(c_j\to0\), including for directions supported entirely outside the earliest projections.

**Lines 166–181.** With \(m_j=\min(w_j,C/M)\), the Hessian sum on a unit diagonal is bounded by
\[
 \sum_j w_j(1-c_j+d_j)+(1+2J^{-1/2})\sum_j m_j c_j
         +C(M^{-1/2}+\tau(1+r)/A).
\]
The term with differentiated weights and first derivatives uses only the first weight variation estimates and \(\sum_j w_j=1\), with \(Du\) subtracted. The coefficient on the second sum follows from \(2(1/2+J^{-1/2})\). Its excess over one costs at most \(2J^{-1/2}\). The key pointwise algebra is
\[
      w_jd_j-(w_j-m_j)c_j\le m_jd_j .
\]
Hence the total excess is at most \(CJ/M\). No factor is lost in passing to operator norm on Hilbert space. The gradient estimate uses \(a_j\le\sqrt B\sqrt{a_j}\) on contributing steps. Choosing \(J\), then \(M\), then \(B\) with \(A=B e^{-M}\), then \(\tau\), achieves all tolerances. The constant one cannot be uniformly improved by the scalar quadratic on a unit coordinate segment and the first-derivative comparison.

**Lines 183–217.** The cited transfinite step only needs a base constant at least one. Its proof works at equality. Orthogonal blocks summing strongly to the identity reduce the fixed-direction Hardy estimates to countably many increments. At the smaller subspaces invariance kills the omitted Taylor term exactly, making the averaging unnecessary. The block-diagonal Hessian series is continuous as a bilinear form in operator norm by the common Lipschitz constant of its coefficients. Its finite truncations need not converge in that norm. The proof requires only restricted uniform convergence on compacta in finite-dimensional slices, and continuity of the full forms, verified in the separate transfinite audit. The references in the current Whitney PDF match Section 8, Lemma 11 and Theorem 6.

## From shifted smoothing to the equivalence

**Lines 219–257.** Apply the sharp lemma to \(2tF_t-\|x\|^2/2\). Dividing the output by \(2t\) and restoring \(\|x\|^2/(4t)\) gives
\[
       -\sigma I\le D^2V\le(1/t+\sigma)I
\]
and the required value and derivative accuracy by reducing the input tolerance to \(2t\sigma\). The restored quadratic supplies \(I/(2t)\) in the Hessian. For the radial partition each change of the norm occurs only at radius at least one. The Hessian of the norm there is bounded by one, so both partition derivative bounds are uniform. The shells have finite overlap, and each support is strictly inside the selected ball. Differentiate the finite local sum with the common value and derivative of \(F_t\) subtracted in terms involving derivatives of weights. There is no differentiation of \(DF_t\). If the overlap is \(N\) and the first two derivative bounds are \(C\), a choice \(c_0(1+3NC)\le1/2\) suffices. Thus \(D^2V\ge-w I/2\). The radial and tangential eigenvalues of \(D^2W\) are \(w\) and \(\lambda(1+\|x\|^2)^{-1/2}\), respectively. Adding \(W\) leaves a positive operator lower bound. The value inequalities follow from \(0<W\le\lambda(1+\|x\|)\) and \(\lambda<\min(a/2,b)\).

**Lines 259–273.** A lower bound by an affine function with slope \(p\) plus \(c\|x\|\) gives finiteness of \(f^*\) on the ball of radius \(c\) at \(p\). In the reverse direction the closed sublevels of \(f^*\) cover a closed ball of positive radius inside its domain. Baire gives a nonempty relatively open piece in one sublevel, which contains a smaller genuine ball. Taking the supremum of its affine lower bounds gives item 2 on the whole of \(U\). The argument also works for the zero space with the trivial constant input. Given item 4, subtract the supporting affine function at \(x_0\) and take a small ball on which the residual dominates \(c_1\|x-x_0\|^2\). For points farther than radius \(r\) inside \(U\), apply convexity on the segment at distance \(r\) to obtain a lower bound \(c_1r\|x-x_0\|\). On the small ball decrease the intercept by \(c_1r^2\). A further fixed intercept shift translates the norm to the origin. This direction would fail with mere injectivity of a positive Hessian having eigenvalues tending to zero. The stated hypothesis rules this out.

**Lines 275–298.** After subtracting \(\ell\), zero is an affine minorant. Comparison at any single point of \(U\) supplies a finite upper bound for the supremum of slopes of norm at most \(n\) at every point in \(H\). More explicitly \(F_n(x)\le f(y)+n\|x-y\|\). Supporting functionals exist by Hahn–Banach and have locally uniform bounds by testing both signs on a fixed-radius ball around every nearby point. Thus eventual local equality of \(F_n\) and \(f\) follows without any boundedness on arbitrary bounded subsets. The upper estimate for \(G_n\) is actually \(G_n\le f-c\theta_n\|x\|/2\) on \(U\). The lower estimate and local convergence are valid.

**Lines 300–336.** The smooth maximum is a smooth convex function by the one-variable convolution of the positive part. It is nondecreasing in each argument, shift equivariant, exact for gaps at least \(\delta_n\), at least the maximum by Jensen, and at most the maximum plus \(\delta_n\). The Hessian is the convex combination of the two Hessians plus a positive semidefinite form, so positivity in operator order persists at every finite step. Since \(\sum_{n\ge1}\delta_n=\epsilon/64\), the upper estimate leaves a margin \(15\epsilon/64\) below \(f\) and \(b_\infty=5\epsilon/16\). The lower estimate gives \(f-5\epsilon/16\) for the limit. Taking \(\theta_n=4^{-n}\) works, since \((b_\infty-b_i)/2=4\delta_i\) and eventually \(4^{-i}f(x)<2\delta_i\) at each fixed point. The local strict gap then excludes every sufficiently late candidate on one neighborhood. The limit is locally a finite stage, with the required curvature. For clarity one could specify \(\theta_n=4^{-n}\) already at line 288, since unrestricted convergence to zero would not itself justify line 315. The current proof makes this choice explicitly later, so it is logically sound. Taking the fine analytic tolerance below half the pointwise minimum curvature and \(\epsilon/8\) gives both conclusions. The curvature function is continuous because the infimum on the unit sphere is 1-Lipschitz in the operator argument. The zero-dimensional case can simply be handled by constants.

**Corollaries.** The theorem applies to \(f+\delta\|\cdot\|\) for every continuous convex \(f\) on any open convex \(U\), since \(f\) has an affine support at a point. Thus one obtains
\[
        f+\delta\|x\|-\epsilon\le g\le f+\delta\|x\|
\]
with \(D^2g(x)\gg0\), real analytic for separable \(H\). The weaker two-sided estimate asked about follows immediately. For globally \(L\)-Lipschitz input on the whole space, convexity and the upper growth give \(\operatorname{Lip}(g)\le L+\delta\) by testing arbitrarily long rays. For the positive-part counterexample any upper bound of the form \(f+o(\|x\|)\) at infinity would still force coordinate monotonicity along negative axes. Such an approximation with a sublinear two-sided error is impossible, so linear growth is the correct threshold.

Azagra [arXiv:1201.4760, Proposition 1](https://arxiv.org/abs/1201.4760) treats the finite-dimensional criterion for global approximation by strongly convex functions. In [arXiv:1910.12520, Definitions 1 and 3 and Theorem 4](https://arxiv.org/abs/1910.12520), he distinguishes essential coercivity from directional coercivity in infinite dimension. The latter is much weaker. For example \(x\mapsto\sqrt{1+\sum_i 2^{-i}x_i^2}\) on \(\ell_2\) has a strictly positive Hessian on each nonzero direction and is real analytic, yet it admits no affine lower bound plus \(c\|x\|\), as seen on \(\pm te_i\). The present criterion properly uses the stronger operator lower bound at the touching point.

## Additional consequence. Analytic proximal maps with the exact Lipschitz constant

The sharp lemma appears to give a stronger statement than approximation of scalar values. Here is a separate derivation, available for review. I have not carried out a full priority audit for this extension.

**Claim.** Let \(H\) be a separable real Hilbert space and \(h:H\to(-\infty,+\infty]\) proper lower semicontinuous convex with \(V=\operatorname{int}\operatorname{dom}h\ne\varnothing\). For every \(\epsilon>0\) there is a proper lower semicontinuous convex \(k\) with exactly the same domain, real analytic on \(V\), with \(D^2 k\gg0\) there, and
\[
   h(p)\le k(p)\le h(p)+\epsilon\sqrt{1+\|p\|^2},\qquad
   \sup_{x\in H}\|\operatorname{prox}_k(x)-\operatorname{prox}_h(x)\|\le\epsilon.
\]
The map \(\operatorname{prox}_k:H\to V\) is a real-analytic diffeomorphism. As a proximal map it is firmly nonexpansive. This includes unbounded convex sets as well as bounded bodies. In particular for a nonempty closed convex set \(K\) with nonempty interior, the metric projection \(P_K\) is a uniform limit of firmly nonexpansive real-analytic gradient diffeomorphisms of \(H\) onto \(\operatorname{int} K\). In arbitrary Hilbert density the same proof gives \(C^2\) potentials on \(V\) and \(C^1\) diffeomorphisms.

**Step 1. Fine approximation with two Hessian inequalities.** Put
\[
 q(p)=\tfrac12\|p\|^2,\qquad F=(h+q)^*,\qquad P=\operatorname{prox}_h.
\]
A supporting affine function for \(h\) at an interior point follows by local boundedness of the lower semicontinuous convex function there. Hence \(h+q-\langle x,\cdot\rangle\) has a unique minimizer by strong convexity, lower semicontinuity and completeness, as in the Moreau proof. This is \(P(x)\). One obtains \(\nabla F=P\), either by the two test-point inequalities for the conjugate or by \(F=q-h_1\) with \(h_1\) the parameter-one envelope. The monotonicity estimate gives \(\operatorname{Lip}(P-I/2)\le1/2\) and \(\operatorname{Lip}P\le1\).

Given a continuous \(w>0\) bounded below positively on each ball, the sharp lemma and the radial partition in the manuscript, applied to \(F-\|x\|^2/4\), followed by fine analytic approximation, give \(\widehat F\) real analytic on \(H\) with
\[
 |\widehat F-F|+\|D\widehat F-DF\|\le w,\qquad
             -w I\le D^2\widehat F\le(1+w) I .
\]
Indeed use shell errors at most a sufficiently small fixed multiple of the infimum of \(w\) on the corresponding ball. Use both signs of the Hessian estimate after subtracting and restoring the quadratic, and use the derivative-of-weight cancellation at both orders. Reserve half the tolerance for fine analytic approximation. Without the final analytic approximation this works in arbitrary density.

**Step 2. Convexity with decaying excess above one.** Write \(\langle x\rangle=(1+\|x\|^2)^{1/2}\). Since \(F^*=h+q\) by Fenchel–Moreau, the domain-interior condition gives \(F\ge \ell+2a\|x\|\) for an affine \(\ell\) and \(a>0\). Put
\[
 b(x)=\ell(x)+a\langle x\rangle-a-2,\quad D=F-b,\quad
             \mu(x)=a\langle x\rangle^{-3}.
\]
Thus \(D\ge2+a\|x\|\), \(\mu I\le D^2 b\le aI\), and \(D\) has derivative Lipschitz constant at most \(1+a\). Descent by \(-\nabla D/(1+a)\), using \(D\ge0\), gives \(\|\nabla D\|^2\le2(1+a)D\).

Choose \(0<\tau<1/4\) and use Step 1 with
\[
       w=\frac{\tau\min(1,\mu)}{16(1+D)^3}.
\]
It is admissible since \(F,b\) are bounded on bounded balls. Define \(\widehat D=\widehat F-b\) and
\[
        G=\widehat F+\frac{\tau}{(1+\widehat D)^2},\qquad
        t=\frac{2\tau}{(1+\widehat D)^3}.
\]
Here \(\widehat D>1\) and \(1+\widehat D\) lies between \((1+D)/2\) and \(2(1+D)\). By the chain rule
\[
 D^2G=(1-t)D^2\widehat F+tD^2 b+
             6\tau(1+\widehat D)^{-4}\nabla\widehat D\otimes\nabla\widehat D .
\]
The coefficient \(0<t<1\) satisfies \(t\ge \tau/(4(1+D)^3)\), so the Hessian is bounded below by \(\tau\mu I/(8(1+D)^3)\). Since \(\|\nabla\widehat D\|^2\le C(1+D)\), one also obtains
\[
      D^2G(x)\le(1+C\tau(1+D(x))^{-3}) I,\qquad
      |G-F|+\|\nabla G-P\|\le C\tau .
\]
All constants here and below can depend on the original function and the fixed affine bound, uniformly for \(0<\tau<1/4\). The decaying excess in the first inequality is the reason for introducing the bounded correction as a function of the gap \(D\).

**Step 3. Passing to the inverse gradient.** The uniform value error yields
\[
                   h+q-C\tau\le G^*\le h+q+C\tau .
\]
The map \(T=\nabla G\) is injective by strict convexity, and has open range in \(\operatorname{dom}G^*\) by invertibility of the Hessian and the inverse function theorem. Conversely \(p\in V\) has a neighborhood where \(G^*\) is bounded above by lower semicontinuity, convexity and Baire's theorem. For clarity, take a closed ball centered at \(p\) inside the domain. Some sublevel contains a ball centered at \(z\) in this closed ball. Average this sublevel ball with \(2p-z\), which belongs to the domain, to get the bound near \(p\). Thus \(G(x)-\langle p,x\rangle\) is coercive and attains its unique minimum by reflexivity and weak lower semicontinuity. Therefore \(T(H)=V\). The inverse is real analytic by the inverse function theorem and is \(\nabla G^*\) by differentiation of \(G^*(p)=\langle p,T^{-1}p\rangle-G(T^{-1}p)\).

For \(p=T(x)\), \(\|p\|\le C(1+\|x\|)\le C'(1+D(x))\). Inverting the Hessian bound thus gives
\[
        D^2G^*(p)\ge (1-C_1\tau\langle p\rangle^{-3})I
                   \qquad (p\in V).
\]
Choose \(C_2>\max(C_1,C)\), with \(C\) also covering the value error in Step 3. Put
\[
        \beta(p)=C_2\tau\langle p\rangle,\qquad k=G^*+\beta-q .
\]
Then \(D^2 k\ge (C_2-C_1)\tau\langle p\rangle^{-3} I\) on \(V\). The function is lower semicontinuous on the whole space and convex inside \(V\). It is convex everywhere because its values at finite boundary points are limits along segments from any interior point. The latter follows for \(G^*\) by convexity and lower semicontinuity and is preserved by adding continuous functions. Apply the convex inequality to interior perturbations of any two finite endpoints and take radial limits. This gives \(0\le k-h\le (C+C_2)\tau\langle p\rangle\) on the common domain.

**Step 4. Proximal maps.** The minimizer \(p\) of \(k+q-\langle x,\cdot\rangle=G^*+\beta-\langle x,\cdot\rangle\) satisfies \(x-\nabla\beta(p)\in\partial G^*(p)\), hence
\[
            p=T(x-\nabla\beta(p))\in V.
\]
Conversely each \(p\in V\) occurs at \(x=\nabla G^*(p)+\nabla\beta(p)\). The latter map has derivative bounded below by \(I\) on \(V\), and is the analytic inverse of \(\operatorname{prox}_k\). In particular the inverse function theorem applies in both directions. Since \(P\) is 1-Lipschitz and \(\|\nabla\beta\|\le C_2\tau\), the equation for \(p\) gives
\[
         \|p-P(x)\|\le \sup_H\|T-P\| + C_2\tau\le (C+C_2)\tau .
\]
Choose \(\tau\) small enough. Firm nonexpansiveness follows from convexity of \(k\). The potential of the diffeomorphism is \((k+q)^*\), analytic by substitution of the optimizer. Applying the result with \(h\) the indicator of \(K\) proves the projection assertion. This is stronger than a mere \(1+\delta\) Lipschitz approximation of the projection. The stated error for the regularizer itself allows linear growth at infinity.

For a bounded open convex \(V\), take \(h\) to be the lower semicontinuous extension of any continuous convex input on \(V\), first setting it to infinity outside \(V\) and closing the epigraph. This extension is proper since an affine lower support exists, and its domain has exactly \(V\) as interior. The estimate on \(k-h\) is then uniform. Moreover \(\|\nabla k\|\to\infty\) on approach to any finite boundary point from \(V\). Otherwise \(p_i\to p\in\partial V\) with bounded gradients would yield a bounded sequence \(x_i=p_i+\nabla k(p_i)\) and a weakly convergent subsequence. Since \(p_i=\operatorname{prox}_k x_i\), monotonicity of \(\partial k\) gives \(x-p\in\partial k(p)\) by strong-weak closedness, contradicting \(\operatorname{ran}\operatorname{prox}_k=V\). The same steepness conclusion holds for unbounded \(V\).

## Audit of the dual construction and its simplification

Both constructions work. The second one is shorter and applies directly to a pair of proper closed convex conjugates \(h,h^*\) on \(H\) with \(U=\operatorname{int}\operatorname{dom}h\) and \(V=\operatorname{int}\operatorname{dom}h^*\) nonempty. Here and below interiors are in the norm topology. I give the details and the two-sided sharpness consequence.

**Original barrier construction.** If \(F=f^*-q/M\) with \(M>L>0\) and \(f\) convex with \(L\)-Lipschitz derivative, \(F\) is \((1/L-1/M)\)-strongly convex. The elementary proof is given below. In this case the reserved quadratic \(\sum w_j\lambda_j q(\cdot-u_0)\) may be subtracted before smoothing \(F\), provided \(\sum w_j\lambda_j<1/L-1/M\). On a bounded \(U\) take \(M=L\) and \(\lambda_j=0\). For the series of barriers start at \(j\) large enough that \(4^j\operatorname{dist}(u_0,H\setminus U)\ge1\). Otherwise finitely many initial terms may fail to be nondecreasing along every ray from \(u_0\). Omitting them or just bounding their derivatives below by the slopes at the initial point resolves this. Each approximation to the positive part plus \(\lambda_j q(\cdot-u_0)\) is eligible for the theorem by the quadratic lower bound or boundedness of the domain. The clipped sum is locally finite since \(\lambda_j\to0\), differs from the reserved quadratic by at most \(1.25\sum w_j\), and is steep by the same two test points as below. If \(U=H\) there is no barrier to add.

**Simplification.** Given small \(\sigma>0\) take \(0<\sigma<1/20\) and choose \(A\) with \(h-\sigma\le A\le h\) on \(U\), \(D^2 A\gg0\), using the main theorem and the interior of the conjugate domain. Indeed a closed sublevel of \(h^*\) contains a ball by Baire, giving a lower bound for \(h\) by an affine function plus \(c\|\cdot\|\). Continuity of \(h\) at interior points follows by the usual Baire argument. For \(U\ne H\) write \(d(u)=\operatorname{dist}(u,H\setminus U)\). It is concave on \(U\) since convex combinations of inscribed balls contain the balls with the corresponding convex combinations of radii. Thus \(b_j=(1-4^j d)_+\) is continuous convex, with values in \([0,1]\), and \(h+b_j\) satisfies the same lower bound. Choose \(C^2\) convex functions \(A_j\) with
\[
 h+b_j-1/20\le A_j\le h+b_j,\qquad D^2 A_j\gg0 .
\]
Let \(M\) be the smooth maximum of width \(1/20\) used in the manuscript, and set
\[
 V_j=M(A,A_j-1/4),\qquad
              B=(1-\sigma)A+\sigma\sum_{j\ge1}2^{-j}V_j .
\]
Where \(b_j=0\) the second candidate is smaller than \(A\) by at least \(1/4-\sigma\), so \(V_j=A\). This holds locally eventually at each point, and \(B=A+\sigma\sum 2^{-j}(V_j-A)\) is locally a finite sum. The convex combination gives \(D^2 B\ge(1-\sigma)D^2 A\gg0\). Also \(A\le B\le h+0.8\sigma\), by the width and the \(-1/4\) shift. Taking \(U=H\) needs only \(B=A\).

**Boundary slopes.** Fix \(u_0\in U\), \(z\in\partial U\), \(d_0=d(u_0)\), \(r=\|z-u_0\|\). On \(\gamma(t)=u_0+t(z-u_0)\) for \(0\le t<1\), one has
\[
          (1-t)d_0\le d(\gamma(t))\le(1-t)r .
\]
The lower bound follows by taking a limit from \(U\) at \(z\), the upper by \(z\notin U\). For large \(j\) take
\[
       t_j=1-4^{-j}/d_0,\qquad s_j=1-4^{-j}/(8r).
\]
Then \(0<t_j<s_j<1\), \(b_j(\gamma(t_j))=0\), \(b_j(\gamma(s_j))\ge7/8\). It follows that
\[
 V_j(\gamma(s_j))-V_j(\gamma(t_j))
 \ge h(\gamma(s_j))-h(\gamma(t_j))+7/8-1/20-1/4 .
\]
Use a subgradient at \(u_0\) to bound the slope of every secant of \(h\circ\gamma\) on \([0,1)\) below by a finite constant. The decrease between these two test points is consequently \(O_z(4^{-j})\). The last display is at least \(1/2\) for all sufficiently large \(j\). Convexity gives
\[
          (V_j\circ\gamma)'(s_j)\ge \tfrac12 d_0 4^j.
\]
The other terms have a common finite derivative lower bound on the ray because \(V_j=A\) near \(u_0\) for all but finitely many \(j\). The derivative of \(B\circ\gamma\) at \(s_j\) thus tends to \(+\infty\) by the factor \(\sigma 2^{-j}\), and the derivative is monotone. This proves the desired steepness on every such segment, with no need for uniformity in \(z\). For the original barrier series, the small quadratic is at most \(1/10\) on this fixed segment for large \(j\). The clipped value at \(t_j\) is then zero, and at \(s_j\) at least \(7/8-1/20-1/5>1/2\), giving the same result.

For separable \(H\) use fine analytic approximation with error in all three jets less than \(\min(\sigma,\frac12\inf_{\|v\|=1}D^2B(x)[v,v])\) at each point. The continuous tolerance is positive. The resulting function, denoted \(g\), retains convexity, the operator lower bound and the diverging radial derivatives because along a fixed segment the derivative error is at most \(\sigma r\). At arbitrary density use \(g=B\). The zero-dimensional case is immediate separately.

**Closure and ranges.** Extend by \(+\infty\) outside \(U\) and close the epigraph. Its closure is proper because of the uniform additive comparison with \(h\). For a closed convex function with nonempty interior domain, radial limits from the interior recover every finite boundary value by convexity and lower semicontinuity. Thus \(h\) is the closed extension of \(h|_U\). Monotonicity of epigraph closure gives \(h-2\sigma\le\bar g\le h+2\sigma\) everywhere, preserving effective domains. The same comparison holds for the conjugates with signs reversed. No boundary point has a subgradient of \(\bar g\), since such a functional would bound the slopes from above on a segment to that endpoint. In fact the gradient norm diverges on approach to every finite boundary point. Otherwise a sequence of bounded gradients would have a weakly convergent subsequence, giving a boundary subgradient by strong-weak closedness.

The map \(\nabla g\) is injective by positive curvature on segments and has open image in \(\operatorname{dom}\bar g^*\) by local invertibility. For \(v\in V\), \(\bar g^*\) is bounded above on a neighborhood of \(v\) by the centered Baire argument in Step 3 above. This gives coercivity of \(\bar g-\langle v,\cdot\rangle\) on \(H\). The minimum exists by weak lower semicontinuity and reflexivity, and lies in \(U\) by the boundary argument. It is unique, and gives \(\nabla g(u)=v\). Thus \(\nabla g:U\to V\) is a diffeomorphism. Its inverse is the gradient of \(\bar g^*\) on \(V\), obtained by substitution of the optimizer. This also gives the same operator positivity for \(D^2\bar g^*\) there. All statements about analyticity in the separable case follow by the analytic inverse function theorem.

**Near-optimal and exact derivative Lipschitz bounds.** Let \(L>0\), and let \(f:H\to\mathbb R\) be differentiable convex with \(\operatorname{Lip}(\nabla f)\le L\). The smoothness estimate at \(x\) gives
\[
 f^*(u)\ge \langle u,x\rangle-f(x)+\|u-\nabla f(x)\|^2/(2L)
\]
by maximizing a quadratic in the displacement. Taking the supremum in \(x\) gives equality since the additional term is nonnegative. Hence \(F_L=f^*-q/L\) is a supremum of affine functions and is proper lower semicontinuous convex. For \(M>L\) write \(F_M=f^*-q/M=F_L+(1/L-1/M)q\). If \(U=\operatorname{int}\operatorname{dom}f^*\) is nonempty, \(F_M\) has interior domain and its strongly convex lower bound makes \(F_M^*\) finite everywhere. Apply the preceding result to \(h=F_M\) and use \(G=(\bar g+q/M)^*\). The uniform approximation holds on the full effective domain after closing the epigraph, so \(G\) is uniformly close to \(f\). The added quadratic yields strong convexity, giving existence and uniqueness of every optimizer by the direct method. There are no boundary subgradients, and the gradient \(\nabla G\) is the inverse of \(\nabla g+I/M\) on \(U\). Thus \(\nabla G:H\to U\) is a diffeomorphism, \(0\ll D^2G(x)\ll M I\) pointwise, and \(\operatorname{Lip}(\nabla G)\le M=L+\delta\). At \(M=L\) the same proof applies if \(\operatorname{dom}F_L^*\) has nonempty interior. In particular this holds when \(f\) is Lipschitz because \(\operatorname{dom}F_L\) is bounded and \(F_L\) has an affine support.

There is an exact criterion at \(M=L\). Put \(J=Lq-f\). Completing the square gives \(J(x)=(F_L\square(q/L))(Lx)\), hence
\[
                 J^*(p)=F_L^*(p/L)+q(p)/L.
\]
The conjugate formula follows by interchanging two suprema. Thus the two interiors required for \(F_L\) are exactly the interiors of \(\operatorname{dom}f^*\) and \(\operatorname{dom}J^*\). They are also necessary for uniform approximation by \(G\) with both gaps \(0\ll D^2G(x)\ll LI\), by applying the one-point curvature test to \(G,Lq-G\). The necessity concerns these strict operator gaps. For a generic input even a non-strict upper bound \(D^2G\le LI\) can fail at the endpoint. Let \(A(x)=\|x^+\|_2\) on \(\ell_2\), \(A_1=A\square q\), and set
\[
                         f=L(q-A_1).
\]
This function has gradient \(L\operatorname{prox}_A\), hence is convex with \(L\)-Lipschitz gradient and grows quadratically up to a linear error. Its conjugate is finite everywhere. Any \(C^2\) uniform approximation \(G\) with \(D^2G\le LI\) would make \(q-G/L\) a convex \(C^2\) uniform approximation of \(A_1\), hence an approximation within finite error of \(A\). This contradicts the main obstruction. Consequently the arbitrary \(\delta>0\) in the general result reflects a real limitation.

**General proximal approximation.** For arbitrary proper closed convex \(h\), \(r,s>0\), let \(h_r=h\square\iota_{rB}\) where \(rB\) is the closed norm ball and the indicator uses zero and \(+\infty\). The infimum is attained whenever finite by weak compactness of the ball, and the same argument along converging sequences gives lower semicontinuity. An affine lower support for \(h\) exists by strict separation of its closed epigraph from a point directly below a finite graph point. The vertical coefficient of the separator is nonzero by evaluating at that graph point. This gives a finite affine lower bound for \(h_r\) after decreasing its intercept. The domain of \(h_r\) contains an open ball. Thus \(h_r+s\|\cdot\|\) has nonempty interior domain on both sides. Apply the steep approximation theorem with global closed-extension error \(e\).

For \(\lambda>0\) write \(P=\operatorname{prox}_{\lambda h}\). Joint minimization over \(y\) and the decomposition \(y=z+b\), \(\|b\|\le r\), shows that \(\operatorname{prox}_{\lambda h_r}(x)=P(x-b)+b\) for some \(\|b\|\le r\). The difference from \(P(x)\) has norm at most \(r\) because \(I-P\) is nonexpansive. Adding \(s\|\cdot\|\) changes a proximal point by at most \(\lambda s\), by the subgradient sum rule and nonexpansiveness of the old proximal map. A uniform value error \(e\) changes proximal points by at most \(\sqrt{2\lambda e}\): add the two strong convexity inequalities for the objectives at their respective minimizers and use the value error twice. The triangle inequality gives
\[
    \sup_{x\in H}\|\operatorname{prox}_{\lambda\bar g}(x)
                    -\operatorname{prox}_{\lambda h}(x)\|
          \le r+\lambda s+\sqrt{2\lambda e}.
\]
This holds for all \(\lambda>0\) with the same approximating potential. It gives a uniform approximation on each bounded parameter interval. Every approximating proximal map is a diffeomorphism onto the interior of its enlarged domain, since adding a positive quadratic preserves steepness and makes all linear perturbations coercive.

The fixed-domain proximal result above also follows from this simplified barrier proof whenever \(\operatorname{int}\operatorname{dom}h\ne\emptyset\), by omitting the enlargement and using \(h+s\langle\cdot\rangle\). Taking the uniform error below \(s/2\) gives a majorant of \(h\) with error at most \(2s\langle\cdot\rangle\), and the gradient-range diffeomorphism for every parameter. This short derivation and the independent direct perturbation proof are consistent.

## Revision checks

The updated coercive.tex at d774c89f and consequences.tex at 8636124a pass as well. The zero-dimensional case and advance choice of \(\theta_n=4^{-n}\) are now explicit. In the added strict-convexity example, the positive summable weights lie in \(\ell_2\). The defining series converges uniformly on bounded sets, its gradient series converges uniformly everywhere and the derivative Lipschitz constants are summable. Along each negative coordinate ray the corresponding weighted summand grows by at most \(w_i t\) by its scalar Lipschitz bound. Adding the linear functional \(\langle w,\cdot\rangle\) cancels this upper slope, enforcing monotonicity by convexity. On the positive cone the same linear functional is nonnegative, and the maximal-element argument applies. Every nonconstant ray changes a coordinate with positive weight and hence forces divergence in that coordinate. This supplies the strict directionally coercive obstruction as claimed.
