# Sharp exponential base and improved path-length bounds for self-contracted curves and convex gradient methods

**Research note, January 1, 2027.** The recent sharp solid-angle theorem of Danylo Radchenko makes the previously predicted exponential upper base two unconditional for self-contracted length. We improve the dimension factors and generality of its application. We derive a finite-sequence length inequality by Gaussian integration by parts, with no differentiability or continuity assumptions on the curve. This converts the previously established lacunary-helix lower bound into the growth classification exp(Θ(d)), and improves a standard dimension-only convex optimization path bound. Exponential-order self-contracted length bounds and a base-two lower construction were publicly disclosed by Sébastien Bubeck and collaborators in July 2026; see the attribution discussion below. The present work does not claim a first proof of exponential growth for the one-sided class. We give a self-contained reconstruction of the needed sharp cone-angle inequality, with attribution to Radchenko, and a separate classical fallback via Rogers–Shephard. For the one-sided and convex-gradient classes we establish the exact asymptotic exponential base two, combining the sharp recent angle theorem and the prior one-coordinate wrinkle lower construction (explicitly credited and reconstructed below). The finite-dimensional exact \(2^d\) conjecture, and the sharp base for the stronger two-sided increasing-chord class, are not asserted.

## 1. Statements

A finite ordered list \(x_0,\ldots,x_N\in\mathbb R^d\) is **self-contracted** when
\[
 |x_k-x_j|\le |x_k-x_i|\qquad(0\le i\le j\le k\le N).
\]
Its reversal is self-expanded, i.e. \(|x_j-x_i|\le |x_k-x_i|\) for \(i\le j\le k\). An arbitrary map of an ordered interval is self-contracted or self-expanded if all ordered finite lists of its values satisfy the corresponding property. The length of such a map is the supremum of the polygonal lengths over finite ordered samples, whether or not it is continuous.

**Theorem 1.** Every finite self-contracted (or self-expanded) list in \(\mathbb R^d\) satisfies
\[
 \boxed{\ \sum_{i=1}^N |x_i-x_{i-1}|
 \le 2^{d+1}d\,|x_N-x_0|.\ }\tag{1}
\]
More generally, every self-contracted or self-expanded map on a closed real interval satisfies the same inequality for its full length and endpoint distance. For a continuous map the stronger coefficient is \(2^d\sqrt{\pi d/2}\), also valid when diameter or the radius of a containing ball replaces endpoint distance. The exact continuous coefficient proved below is \(2^d\sqrt{\pi/2}\,\mathbb E|G_d|\) for a standard \(d\)-dimensional Gaussian. Every bounded such map on an arbitrary interval is rectifiable, with length at most \(2^{d+1}d\) times the diameter. For the latter statement endpoint values need not exist in the domain.

There is also a proof using only classical Moreau decomposition and Rogers–Shephard difference-body inequality, yielding the weaker explicit constant
\[
 2d\binom{2d}{d}.\tag{2}
\]
This independent fallback already gives singly exponential growth and does not require the recent sharp solid-angle input.

For increasing-chord curves, defined by \(|x_D-x_A|\ge |x_C-x_B|\) for any four ordered points \(A,B,C,D\) (allowing equal parameter times), both time orientations are self-contracted. For the usual definition with strict parameter inequalities, the repeated-time inequalities follow by continuity, the case considered in the original question. Let \(M_d\) be the supremal length divided by endpoint distance over nonconstant continuous increasing-chord curves in \(\mathbb R^d\). The companion lacunary-helix theorem [H] shows \(M_d\ge2^{\lfloor(d-1)/2\rfloor}\), so
\[
 2^{\lfloor(d-1)/2\rfloor}\le M_d\le 2^d\sqrt{\pi d/2},\qquad
 M_d=\exp(\Theta(d)).\tag{3}
\]
In particular the dimension growth class is singly exponential, not merely nonpolynomial or bounded by \(\exp(O(d\log d))\). The same class holds for the supremal ratio for all self-contracted continuous curves or all self-contracted finite lists, but that one-sided growth order was already publicly disclosed by Bubeck and collaborators in July 2026 [B]. The lower bound for finite lists follows by dense partitions of the smooth helix. The point of the new one-sided estimate is its sharper exponential base, not the previously reported order.

For the central unit-ball formulation in [B], let \(S_d\) be the supremal length of self-contracted curves contained in the unit ball. Equation (8) below gives \(S_d\le 2^{d+1}d\) without continuity, since the support of every sampled hull is at most one. For continuous curves the stronger Section 2.1 bound gives \(S_d\le 2^d\sqrt{\pi d/2}\). In particular \(\limsup_{d\to\infty} S_d^{1/d}\le2\). The July 2026 report [B] attributes base-two lower constructions to Tomas Merchan Rodriguez and Fedja Nazarov, subsequently rediscovered by Mark Sellke and GPT-5.6. The complete linked public lower proof transcript [B-L] was subsequently retrieved through a rendered browser; it uses periodic single-coordinate wrinkles to obtain a base-two asymptotic lower even for continuous curves and \(C^1\) convex gradient paths. Section 5 gives an attributed reconstruction, with an explicit smoothing-margin proof and the strengthened [G] realization into globally strongly convex \(C^{1,1}\) functions. This yields \(\lim_{d\to\infty}S_d^{1/d}=2\) even for the subclass of such gradient paths. The same asymptotic base holds for the normalized initial-to-minimizer ratio of gradient descent or flow, with unrestricted condition number, and for descent paths contained in the unit ball as well. We do not prove the stronger finite-dimensional conjecture \(S_d\le2^d\), explicitly asked in [B]. Our exact proved upper bound differs from this by at most the factor \(\sqrt{\pi d/2}\) for continuous curves and \(2d\) without continuity.

## 2. Charging a single step to a Gaussian support increment

Reverse a self-contracted list if necessary, so the following proof assumes self-expansion. Write \(K_i=\operatorname{conv}\{x_0,\dots,x_i\}\) and
\[
 H_i=\int_{S^{d-1}} h_{K_i}(u)\,d\sigma(u),
\]
where \(h_K(u)=\sup_{x\in K}u\cdot x\) and \(\sigma\) is probability surface measure (the equally weighted measure on the two unit directions if \(d=1\)). The average support is translation invariant. Put \(\ell_i=|x_i-x_{i-1}|\); skip a step if \(\ell_i=0\).

For a positive step fix \(v=(x_i-x_{i-1})/\ell_i\) and set \(a_j=x_i-x_j\), \(0\le j<i\). For \(j\le k<i\), self-expansion gives
\[
 |a_j-a_k|=|x_k-x_j|\le |x_i-x_j|=|a_j|.
\]
Squaring yields \(2a_j\cdot a_k\ge |a_k|^2\ge0\). Therefore the closed convex cone \(C\) generated by the \(a_j\)'s satisfies \(C\subset C^*\), where
\[
 C^*=\{z:z\cdot w\ge0\text{ for every }w\in C\}.
\]
(In finite dimensions the finitely generated cone is closed, but taking its closure would give the same conclusion.) Taking \(k=i-1\) in the inequality gives, for every \(j<i\),
\[
 v\cdot a_j\ge\ell_i/2.\tag{4}
\]
In particular all \(a_j\) are nonzero even if the original list has repeated points. It also follows directly that \(C^*\) has nonempty interior: \(v\) satisfies its finitely many defining inequalities strictly.

Let
\[
 g(z)=\big(\min_{j<i}z\cdot a_j\big)_+
      =\max(0,\min_{j<i}z\cdot a_j).
\]
The identity
\[
 g(u)=h_{K_i}(u)-h_{K_{i-1}}(u)
\]
is immediate from \(K_i=\operatorname{conv}(K_{i-1}\cup\{x_i\})\). The function \(g\) is nonnegative, Lipschitz, and positively homogeneous of degree one. Its zero-or-positive locus underlying the minimum is \(C^*\); in the interior of \(C^*\) it is strictly positive. By (4), wherever positive and differentiable along \(v\), its directional derivative is at least \(\ell_i/2\): indeed for \(t>0\) the minimum of the translated linear forms grows by at least \(t\ell_i/2\). The map \(t\mapsto g(z+tv)\) is nondecreasing everywhere, including where \(g=0\), so the derivative is nonnegative a.e. globally. The boundary of this full-dimensional polyhedral cone has Gaussian measure zero.

For a standard Gaussian \(G\) in \(\mathbb R^d\), one-dimensional Gaussian integration by parts in the \(v\)-coordinate, using the other coordinates as parameters, gives
\[
 \mathbb E[(G\cdot v)g(G)]
   =\mathbb E[\partial_v g(G)]
   \ge \frac{\ell_i}{2}\Pr(G\in C^*).\tag{5}
\]
The identity applies to the Lipschitz function \(g\), since on each line it is absolutely continuous with bounded derivative and at most linear growth, giving a zero Gaussian boundary term. If \(G=RU\) with \(U\) uniform on the sphere and \(R=|G|\) independent, then homogeneity and \(\mathbb E[R^2]=d\) give
\[
 \mathbb E[(G\cdot v)g(G)]
  =d\int (u\cdot v)g(u)\,d\sigma(u)
  \le d\int g(u)\,d\sigma(u)
  =d(H_i-H_{i-1}).\tag{6}
\]
This uses only \(u\cdot v\le1\) and \(g\ge0\). Thus, writing \(\omega(A)=\Pr(G\in A)\) for normalized cone solid angle, we have the step inequality
\[
 \ell_i\le \frac{2d}{\omega(C^*)}(H_i-H_{i-1}).\tag{7}
\]

The exact geometric input now is the following.

**Cone-angle theorem (Radchenko [R], Corollary on page 1).** Any closed convex cone \(A\subset\mathbb R^d\) satisfying \(A^*\subset A\) has \(\omega(A)\ge2^{-d}\). No pointedness or strict convexity assumption is required. We reproduce the inequality, not its equality characterization, in Section 3 below.

The bipolar theorem gives \((C^*)^*=C\subset C^*\), so the result applies to \(A=C^*\). Substituting in (7) and telescoping proves the stronger mean-support inequality
\[
 \sum_i \ell_i\le 2^{d+1}d (H_N-H_0)=2^{d+1}d H_N.\tag{8}
\]
Here \(H_0=0\) by spherical symmetry. Self-expansion implies \(|x_i-x_0|\le R_0:=|x_N-x_0|\) for all \(i\); after subtracting \(x_0\) this puts \(K_N\) in the radius-\(R_0\) ball centered at zero. Its mean support is at most \(R_0\), proving (1). Reversal preserves the unoriented length and endpoint distance. All sampled lists preserve the original order property. For a closed interval one can always include both endpoints, since adding sampled points cannot decrease polygonal length; taking the supremum gives the claimed continuous or discontinuous map result. For a bounded map on an arbitrary interval, each sampled list has endpoint distance at most the diameter, which proves rectifiability directly.

**Classical fallback.** Take \(A=C^*\) so \(A^*\subset A\) and let \(B\) be the Euclidean unit ball. Moreau decomposition writes each \(z\in B\) as \(z=p-q\), \(p\in A\), \(q\in A^*\), \(p\perp q\). Since \(A^*\subset A\), both \(p,q\) lie in \(D=A\cap B\): their norms are at most \(|z|\). Thus \(B\subset D-D\). The classical Rogers–Shephard inequality gives
\[
 |B|\le |D-D|\le \binom{2d}{d}|D|;
\]
polar coordinates identify \(|D|/|B|=\omega(A)\). Hence (7) also yields (2) without any recent theorem. The two proofs separately establish exponential growth, even if the stronger constant were set aside.

## 2.1. Sharper continuous-curve bound

For continuous self-contracted or self-expanded curves the angular argument can charge each infinitesimal step more efficiently, giving
\[
 \operatorname{length}(\gamma)\le 2^d \sqrt{\pi/2}\,\mathbb E|G|\, H_{\mathrm{final}}
 \le 2^d\sqrt{\pi d/2}\,H_{\mathrm{final}},\tag{8a}
\]
where the mean support of the final convex hull is again translation invariant. In particular it is at most any containing-ball radius.

Indeed reverse the curve if necessary so that it is self-expanded. By Theorem 1's finite-list bound already proved, a continuous curve on a compact interval is rectifiable. Parametrize by arc length on \([0,L]\): this is the ordinary continuous rectifiable-curve reparametrization, removing constant stretches, with 1-Lipschitz velocity bound and the same length and order. Equivalently, any such Lipschitz parametrization suffices, since total length is the integral of the a.e. speed. Consider a time \(t\in(0,L)\) of differentiability with nonzero speed, and let \(v=\gamma'(t)/|\gamma'(t)|\). The closed convex cone \(C_t\) of past-point-to-current displacement vectors satisfies \(C_t\subset C_t^*\) by the same squared-distance comparison as in the discrete proof (first for finite nonnegative combinations, then by closure). Moreover \(v\in C_t\), by taking the normalized chords from times tending to \(t\) from the left. Set \(A=C_t^*\). It follows that \(A^*=C_t\subset A\), \(v\in A\), and \(A\subset\{u:u\cdot v\ge0\}\).

In Gaussian coordinates \(G=Z+Tv\) with \(Z\in v^\perp\) standard Gaussian therein and \(T\) an independent standard one-dimensional Gaussian, fix \(Z=z\). The section \(\{s:z+sv\in A\}\) is either empty or a closed upper ray \([a(z),\infty)\) with \(a(z)\ge0\): the lower bound follows from \(A\subset\{u:u\cdot v\ge0\}\), ray closure and upward stability follow from convex cone closure and \(v\in A\). A standard normal conditioned to lie above \(a\ge0\) has mean at least its mean conditioned to lie above zero, namely \(\sqrt{2/\pi}\); this follows by removing only values smaller than those retained from the positive-half-line conditional law. Integrating over \(z\) therefore gives
\[
 \mathbb E[(G\cdot v){\bf 1}_{A}(G)]
 \ge\sqrt{2/\pi}\,\omega(A).
\]
The independence of Gaussian radius and direction, the cone property, and the sharp cone-angle theorem imply
\[
 \int_{A\cap S^{d-1}}u\cdot v\,d\sigma(u)
 =\frac{\mathbb E[(G\cdot v){\bf1}_A(G)]}{\mathbb E|G|}
 \ge\frac{\sqrt{2/\pi}\,2^{-d}}{\mathbb E|G|}.\tag{8b}
\]
This even applies if the original past-motion cone is not full dimensional, since its dual is superdual.

Write \(K(t)=\operatorname{conv}\gamma([0,t])\) and \(H(t)=\int h_{K(t)}\,d\sigma\). Because \(\gamma\) is 1-Lipschitz, new points over a time increment \(h>0\) are within \(h\) of the old hull, so each support increment is nonnegative and at most \(h\). Thus \(H\) is Lipschitz. For \(u\in A\), the present point \(\gamma(t)\) attains the old support \(h_{K(t)}(u)\) by the definition of the dual cone. Hence
\[
 \liminf_{h\downarrow0}
 \frac{h_{K(t+h)}(u)-h_{K(t)}(u)}{h}\ge u\cdot\gamma'(t)
 \quad(u\in A).
\]
For other directions the quotients are nonnegative. Fatou's lemma, followed by (8b), gives at every such time where \(H'\) exists
\[
 H'(t)\ge |\gamma'(t)|\,\frac{\sqrt{2/\pi}\,2^{-d}}{\mathbb E|G|}.
\]
The same inequality holds wherever the speed vanishes and \(H'\) exists, by monotonicity. Integrating it over the interval, using \(H(0)=0\), proves (8a), including the stated containing-ball radius bound. The last inequality in (8a) uses \(\mathbb E|G|\le(\mathbb E|G|^2)^{1/2}=\sqrt d\). The endpoint and diameter formulations now follow by the same ball containment or compact-subinterval supremum as the finite-list proof.

## 3. Independent reconstruction of the sharp cone-angle inequality

For completeness we reconstruct just the inequality from [R], retaining explicit credit to that preprint. This section makes the numerical constant in (1) self-contained modulo standard projection and integration facts.

Let \(A\) be closed convex with \(A^*\subset A\). It is full-dimensional: if \(W=\operatorname{span} A\ne\mathbb R^d\), then any nonzero vector of \(W^\perp\) belongs to \(A^*\subset A\subset W\), contradiction. In particular \(\omega(A)>0\), and its boundary is Gaussian-null. For \(-1<c\le0\) define
\[
 Q_c(x,y)=\tfrac12(|x|^2+|y|^2)+c\,x\cdot y,\qquad
 Z(c)=\int_{A\times A}e^{-Q_c(x,y)}\,dx\,dy.
\]
Let \(Z_1(c)\) be the same integral over the positive half-line in each coordinate of \(\mathbb R^2\). We show
\[
 c\longmapsto Z(c)/Z_1(c)^d\quad\text{is nondecreasing}.\tag{9}
\]
Write \(\mathbb E_c\) for expectation under the normalized density defining \(Z(c)\). Differentiation under the Gaussian integral gives \(-(\log Z)'=\mathbb E_c[x\cdot y]\). Putting \(a=tb>0\) in the two-dimensional half-line integral and setting \(D(t)=1+2ct+t^2>0\),
\[
 Z_1(c)=\int_0^\infty \frac{dt}{D(t)},\quad
 -Z_1'(c)=\int_0^\infty\frac{2t}{D(t)^2}\,dt.
\]
It is enough to show that
\[
 \int_0^\infty\frac{\mathbb E_c[x\cdot y]}{D(t)}\,dt
 \le \int_0^\infty\frac{2d\,t}{D(t)^2}\,dt.\tag{10}
\]

Let \(P_A\) be the metric projection onto \(A\). For \(x,y\in A\) and \(t>0\), define \(m=x-P_A(x-ty)\). The classical projection facts imply homogeneity for positive scalars and differentiability \(\nabla(|P_A(z)|^2/2)=P_A(z)\). To see the latter, maximize \(z\cdot p-|p|^2/2\) over \(p\in A\); the unique maximizing point is the continuous mapping \(P_A(z)\), and the maximum equals \(|P_A(z)|^2/2\) by Moreau orthogonality. Apply the chain rule to \(\gamma(t)=(x-ty)/\sqrt{D(t)}\). Since
\[
 \gamma'(t)=-[(t+c)x+(1+ct)y]/D(t)^{3/2},
\]
integrating the derivative of \(|P_A(\gamma(t))|^2\) from \(0\) to infinity (the endpoint projections are \(x\) and \(P_A(-y)\)) gives
\[
 \int_0^\infty \frac{x\cdot y}{D(t)}\,dt +|P_A(-y)|^2
 =\int_0^\infty \frac{2[(t+c)x+(1+ct)y]\cdot m}{D(t)^2}\,dt.\tag{11}
\]
For clarity, this follows by subtracting the projection derivative formula from the integral with \(x\) instead of \(m\). That integral equals \(|x|^2+\int_0^\infty (x\cdot y)/D(t)\,dt\), using \(2(t+c)/D^2=-(1/D)'\) and \(2(1+ct)/D^2=1/D+(t/D)'\). All integrals in (11) converge absolutely under \(\mathbb E_c\): \(|m|\le2|x|+t|y|\), the tail integrands are at worst a quadratic polynomial in \(x,y\) times \(O(t^{-2})\), and \(D\) is positive with \(c>-1\).

By dropping the nonnegative projection term and taking expectations in (11), (10) reduces to proving for each \(t>0\)
\[
 \mathbb E_c\{[(t+c)x+(1+ct)y]\cdot m\}\le dt.\tag{12}
\]
Use the change of variables \(z=x-ty\) and its fixed-\(z\) Moreau decomposition \(z=p-q\), \(p=P_A(z)\in A\), \(q\in A^*\subset A\). Then \(x=p+m,\ y=(q+m)/t\) and the Jacobian factor is \(t^{-d}\): first change from \((x,y)\) to \((z,x)\) linearly, then translate \(x\) by \(p(z)\) on each fixed-\(z\) fiber. The admissible domain in \(m\) is \(F_z=(A-p)\cap(A-q)\), a closed convex set containing zero (indeed containing \(A\)). Put
\[
 W_z(m)=\exp(-Q_c(p+m,(q+m)/t)).
\]
The gradient in \(m\) satisfies
\[
 -t\nabla W_z(m)=[(t+c)x+(1+ct)y]W_z(m).
\]
In polar coordinates \(m=ru\), each \(F_z\)-ray is an interval \([0,\rho(u)]\), with \(0\le \rho\le\infty\), because \(F_z\) is closed convex and contains the origin. Consequently the unnormalized integral of the deficit in (12) on this fiber is
\[
\begin{split}
 \int_{F_z} \big(dt-[(t+c)x+(1+ct)y]\cdot m\big) W_z(m)\,dm
 &=t\int_{F_z}\big(dW_z+m\cdot\nabla W_z\big)\,dm\\
 &=t\int_{S^{d-1}}\int_0^{\rho(u)}\frac{d}{dr}
       [r^dW_z(ru)]\,dr\,dS(u)\ge0.
\end{split}\tag{13}
\]
The final boundary term is nonnegative for finite radii, zero for radius zero or infinity; at infinity the fixed-fiber positive quadratic causes Gaussian decay. All signed integrals are absolutely integrable, first on each fiber and then in the full variables by the same Gaussian decay and polynomial bounds for \(m\). Thus integrating (13) in \(z\) and normalizing proves (12), then (10) and (9).

Finally take independent standard normal \(G,H\) and set \(c=-\cos\theta\), \(0<\theta\le\pi/2\). The Gaussian joint density of \((G,G\cos\theta+H\sin\theta)\) is proportional to \(\exp(-Q_c(x,y)/\sin^2\theta)\). After scaling both vectors by \(\sin\theta\) (cones are unchanged), the ratio of the probability that both vectors are in \(A\) to the corresponding probability in the positive orthant is exactly \(Z(c)/Z_1(c)^d\). In dimension one the orthant-pair probability is \((\pi-\theta)/(2\pi)\), either by planar rotation symmetry of two independent normals or by intersection of two half-planes with angle \(\pi-\theta\). Monotonicity (9) therefore implies
\[
 \frac{\omega(A)^2}{(1/4)^d}
 \ge \frac{\omega(A)}{(1/2)^d},
\]
by taking \(\theta=\pi/2\) on the left and \(\theta\downarrow0\) on the right. The convergence at zero follows from almost sure convergence of the second vector to the first and the Gaussian-null boundary of \(A\). Since \(\omega(A)>0\), rearrangement yields \(\omega(A)\ge2^{-d}\). This concludes the attributed proof of the cone-angle input. The argument needs neither the sharper general two-cone formulation nor the equality statement of [R].

## 4. Convex gradient flow and descent

Let \(f:\mathbb R^d\to\mathbb R\) be differentiable convex. Every differentiable gradient flow \(x'(t)=-\nabla f(x(t))\) is self-contracted: for \(t\le s\), monotonicity of \(f(x(t))\) along the flow and the supporting-gradient inequality give
\[
 \frac12\frac{d}{dt}|x(t)-x(s)|^2
 =-\nabla f(x(t))\cdot(x(t)-x(s))
 \le f(x(s))-f(x(t))\le0.
\]
This fact is classical. Therefore for any finite interval the dimension-only bound (1) holds. If a minimizer exists, the analogous derivative with \(x^*\) replacing \(x(s)\) shows all points lie in the initial-distance ball around any minimizer. The path has finite length by Theorem 1, hence converges to some \(x_\infty\); by continuity of the gradient and the equation, its limit is a minimizer for a global differentiable flow. Indeed if \(\nabla f(x_\infty)\ne0\), its scalar product with its own limiting unit direction stays positively bounded along the tail, contradicting convergence by integrating the negative component velocity. Passing the finite endpoint estimate to the limit gives
\[
 {\rm length}(x)\le 2^d\sqrt{\pi d/2}\,|x_\infty-x(0)|.
\]

Similarly suppose \(\nabla f\) is \(L\)-Lipschitz and gradient descent uses steps \(x_{k+1}=x_k-\eta_k\nabla f(x_k)\), \(0<\eta_k\le1/L\). This is the usual self-contractedness range [GBR, Lemma 14]; here is the short direct proof, also allowing varying steps. Write \(g_k=\nabla f(x_k)\). Descent and the supporting-gradient inequality imply for all \(j\ge k+1\)
\[
 f(x_j)\le f(x_{k+1})\le f(x_k)-\eta_k\|g_k\|^2/2,\qquad
 g_k\cdot(x_k-x_j)\ge f(x_k)-f(x_j).
\]
Expanding \(|x_{k+1}-x_j|^2\) then gives \(|x_{k+1}-x_j|\le|x_k-x_j|\). Iterating the comparison proves self-contractedness. Thus every finite prefix satisfies (1); if a minimizer exists, the same calculation with \(x_j=x^*\) proves boundedness and finite total length. In particular there is a limit \(x_\infty\), and passage to the limit gives the same endpoint bound. We do not require this limit to be a minimizer for arbitrarily summable steps. For fixed positive step, convergence implies \(g_k\to0\), so convexity does give a minimizing limit. This covers the standard constant-step case in [GBR]. In both cases a direct stronger normalization is available: all points lie in the ball centered at any minimizer \(x^*\) of radius \(|x_0-x^*|\). Since the mean-support potentials in (8) and (8a) are translation invariant, we can center that ball at zero when applying them to the reversed list or continuous path. Taking the infimum over minimizers and passing to the infinite-path limit gives total length at most \(2^{d+1}d\,\operatorname{dist}(x_0,\operatorname{argmin} f)\) for discrete descent and \(2^d\sqrt{\pi d/2}\,\operatorname{dist}(x_0,\operatorname{argmin} f)\) for continuous flow, with their respective constants, not an extra factor of two.

For strongly convex globally smooth objectives the minimizer is unique and the endpoint ratio is exactly the usual normalized path ratio. The separate realization companion [G] constructs strongly convex \(C^{1,1}\) objectives with gradient flow paths realizing the increasing-chord helix, and corresponding descent paths at arbitrarily small valid steps with the same dimension-only exponential lower order. Consequently the worst unrestricted-condition-number gradient flow and constant valid-step gradient descent length ratios have growth \(\exp(\Theta(d))\) as well (the lower bounds hold even for strongly convex objectives); this is not a first-growth-order claim in view of [B]. The upper estimates of this section are completely independent of that companion. The companion also gives analytic approximate realizations. Neither the upper nor this growth classification specifies how the lower examples' condition numbers behave as functions of \(d\); no corresponding bound for fixed condition number is claimed.

## 5. Prior base-two wrinkle lower construction and strong-convexity upgrade

We record the prior single-coordinate periodic wrinkle construction [B-L] for the one-sided class, and justify explicitly the smoothing needed to apply our stronger gradient realization [G]. The base-two lower result was previously obtained by Merchan Rodriguez and Nazarov as reported by Bubeck; the specific wrinkle mechanism is directly credited to [B-L]. Neither the base-two lower mechanism nor the use of the \(\mathrm C^1\) Durand-Cartagena–Lemenant theorem is claimed as new.

### 5.1. Periodic strict forward profile

Fix integer \(m\ge2\). Put
\[
 a_j=\sqrt{\frac{2m-2j-1}{2j+1}},\quad 0\le j<m.
\]
Let \(\psi\) be a continuous \(2m\)-periodic piecewise-linear profile with successive unit-interval slopes \(p_0,\dots,p_{2m-1}=(a_0,\dots,a_{m-1},-a_0,\dots,-a_{m-1})\); it exists since the slopes sum to zero. The \(a_j\) decrease and satisfy \(a_j a_{m-1-j}=1\). For every differentiability time \(s\) and \(h>0\),
\[
 h+\psi'(s)(\psi(s+h)-\psi(s))\ge0.\tag{14}
\]
To see this, it is enough to start in a positive slope interval, by half-period sign reversal. If \(p_i=a_i\), the remaining part of the current interval contributes nonnegative slack. Starting at its right end, consider subsequent full intervals. Their contributions to the left side are \(1+a_i p_j\). In an ensuing cycle they are positive along the remaining positive slopes, then strictly negative on the first \(k=m-1-i\) negative slopes, then nonnegative on the remaining negative slopes and the positive slopes up to the starting phase. The minimum partial cumulative slack from the right end of the starting interval is therefore either zero or the value after this negative group, since each complete period adds \(2m>0\) (the total vertical displacement vanishes). That value is
\[
 2k+a_i\sum_{j<k}(1/a_j-a_j)=a_i D_k,\qquad
 D_k=2k a_k-\sum_{j<k}(a_j-1/a_j).
\]
Between successive breakpoints the slack is linear, so it suffices to prove \(D_k\ge0\) for \(0\le k\le m-1\). We have \(D_0=D_{m-1}=0\), the last equality by pairing reciprocal slopes. For \(k<m-1\), set \(x=2k+1\), \(b=2m-x-1\). Then
\[
 D_{k+1}-D_k=(x+1)\sqrt{\frac{b-1}{x+2}}-b\sqrt{\frac{x}{b+1}}.
\]
Both quantities being compared are nonnegative, so the sign of their difference is the sign of the difference of squares. Multiplication by \((x+2)(b+1)>0\) reduces that sign to
\[
 (x+1)^2(b^2-1)-b^2 x(x+2)=b^2-(x+1)^2.
\]
As \(k\) increases, \(b\) decreases and \(x+1\) increases. The increments of \(D_k\) are first nonnegative, then nonpositive. Together with the two zero endpoints, this proves \(D_k\ge0\), and hence (14).

Scale the profile vertically by a factor \(0<\lambda<1\). Its new slopes \(p_j^\lambda\) satisfy the strict version of (14) with lower bound \(\mu h=(1-\lambda^2)h\). Adjacent slope products are always \(\ge-\lambda^2\): at sign changes the product is exactly \(-\lambda^2\), and otherwise it is nonnegative. To smooth the profile, convolve it periodically with a nonnegative smooth approximate identity supported on \([-\delta,\delta]\), with \(\delta<1/16\); call the result \(\psi_\delta\), and let \(M=\max_j|p_j^\lambda|\). For \(0<h<1/2\), the union of intervals supplying its derivative at \(s\) and its chord from \(s\) to \(s+h\) lies in \([s-\delta,s+h+\delta]\), which meets at most one breakpoint. Its derivative and its chord divided by \(h\) each lie in the convex hull of those (at most two) adjacent old slopes, so their product is \(\ge-\lambda^2\). For \(h\ge1/2\), write \(\psi_\delta'(s)\) as the average of the old derivatives at \(u\in[s-\delta,s+\delta]\). Each satisfies the old strict inequality with the chord from \(u\) to \(u+h\); replacing that old chord by the smoothed chord from \(s\) to \(s+h\) changes each by at most \(4M\delta\). Thus the new slack is at least \(\mu h-4M^2\delta\ge \mu h/2\) if \(\delta\) is chosen sufficiently small depending on the fixed \(m,\lambda\). This proves a uniform strict margin for every positive chord length after smoothing.

After rescaling the period to one (rescaling the amplitude by the same factor to preserve slopes), write \(\varphi\) for the smooth profile. Its mean graph length per period \(\mathcal L=\int_0^1\sqrt{1+\varphi'(s)^2}\,ds\) can be made arbitrarily close to two from below, or at least \(2-\epsilon\) for every \(\epsilon>0\). In detail, as smoothing is removed, bounded slopes converge in \(L^1\) and the Lipschitz integrand converges; as \(\lambda\uparrow1\) for fixed \(m\), the mean tends to
\[
 \frac1m\sum_{j=0}^{m-1}\sqrt{1+a_j^2}
 =\frac1m\sum_{j=0}^{m-1}((j+1/2)/m)^{-1/2}\longrightarrow
 \int_0^1 x^{-1/2}dx=2.
\]
The improper midpoint Riemann convergence follows by restricting first to \([\eta,1]\) and bounding the omitted sum by a constant times \(\sqrt\eta+1/\sqrt m\). There is some \(\kappa>0\) depending on the chosen smooth \(\varphi\) for which
\[
 h+\varphi'(s)(\varphi(s+h)-\varphi(s))\ge\kappa h
 \qquad(s\in\mathbb R,\ h>0).\tag{15}
\]

### 5.2. One new coordinate and repeated stretch

Take a smooth regular constant-speed curve \(\gamma:[0,1]\to\mathbb R^r\) of speed \(L>0\) with the strict forward-tangent property
\[
 \gamma'(s)\cdot(\gamma(t)-\gamma(s))>0\quad(s<t).
\]
For any large integer \(\omega\), set
\[
 \widetilde\gamma(t)=\left(\gamma(t),
       \frac{L}{\omega}(\varphi(\omega t)-\varphi(0))\right).
\]
The new endpoints add zero coordinate at times zero and one, and the entire new coordinate is uniformly \(O(L/\omega)\). The new curve is regular and smooth, and its length is exactly \(L\mathcal L\) by integration over \(\omega\) full periods. We verify the strict forward property. For \(h=t-s>0\) sufficiently small, the old tangent dot is \(L^2 h+O(h^2)\) uniformly in \(s\). The new-coordinate contribution is at least \((\kappa-1)L^2 h\) by (15), with starting parameter \(\omega s\) and chord \(\omega h\). The total is therefore positive for all sufficiently small \(h\), uniformly in \(\omega\). For \(h\) bounded below by that fixed small threshold, the old dot has a strictly positive minimum by compactness, whereas the added-coordinate term is bounded in absolute value by \(2L^2\|\varphi'\|_\infty\|\varphi\|_\infty/\omega\). Choosing \(\omega\) large makes the total strictly positive for these larger \(h\) as well. Smooth orientation-preserving arc-length normalization returns constant speed without changing the strict property, the trace or endpoints.

Start with a straight segment of length arbitrarily close to two, centered strictly inside the unit ball of \(\mathbb R\). Iterate the operation \(d-1\) times, using sufficiently small new-coordinate amplitudes to keep the entire trace strictly within the unit ball (at each of the finitely many stages there is a positive margin; choose amplitudes with summable squared costs smaller than the original margin). Each step multiplies length by at least \(2-\epsilon\), where \(\epsilon>0\) may be chosen arbitrarily small. The final endpoint distance is exactly the initial straight-segment length. All curves are smooth regular and strictly self-contracted, since for fixed later point the derivative of squared distance to it is negative by the forward property. In particular both the unit-ball length and the normalized endpoint-to-endpoint length ratio have lower exponential base arbitrarily close to two.

### 5.3. Strongly convex and analytic gradient objectives

The prior transcript [B-L] uses the classical Durand-Cartagena–Lemenant realization into a convex \(C^1\) objective. Our strengthened companion [G, Theorem 2] applies to these smooth strictly forward curves, after their constant-speed normalization, and realizes them exactly as a negative-gradient trajectory of a globally strongly convex function with globally Lipschitz gradient, its limiting endpoint the unique minimizer. Thus the same length, containing-unit-ball margin, and endpoint ratios hold in that stronger class. The lower mechanism itself has been fully credited and reconstructed above; the added feature is this stronger exact regularity and convexity of the objective.

For fixed positive stepsizes, sufficiently small constant steps give Euler iterates converging to the flow uniformly on any chosen finite time prefix, with convergence of its polygonal length as proved in [G, Section 6.1]. Choose a prefix containing arbitrarily nearly the total length. Because the exact flow has compact trace strictly inside the unit ball, this prefix of the iterates stays inside the unit ball for sufficiently small steps. The remaining tail stays there too: choose the prefix endpoint sufficiently close to the unique minimizer (itself strictly inside the ball), and use the Fejér monotonicity inequality from Section 4 to confine the subsequent iterates to a small ball around that minimizer contained in the unit ball. This establishes the same exponential lower base for strongly convex globally smooth constant-step descent paths restricted to the unit ball and also for initial-distance normalized lengths. Gaussian smoothing of the objectives as in [G, Section 6.2] gives real-analytic strongly convex approximate examples with essentially the same finite-prefix length and endpoint ratio; the same margin and tail-ball argument ensures unit-ball containment also in that approximation.

Combining this attributed construction and the strengthened realization with Sections 1–4 gives precise asymptotic exponential base two for both self-contracted and self-expanded continuous curves, arbitrary finite ordered lists (by sampling the continuous examples), and the stated classes of convex gradient flow and sufficiently small valid constant-step descent. This is a statement about \(d\)-th-root rates, not an exact formula for finite-dimensional maxima. In particular no fixed-condition-number lower bound follows.

## 6. Source and scope

Mean-width charging of separated support regions is already a classical technique in rectifiability, in particular [DDDL, Section 3, Eq. (3.6)]. We do not claim the first geometric proof of rectifiability, the self-contractedness of gradient methods, the classical mean-width potential, or the cone solid-angle theorem. The public July 2026 report [B] attributes earlier exponential upper estimates to Omer Angel, Tomas Merchan Rodriguez, Fedja Nazarov, and Bubeck (base four), improved by Merchan Rodriguez and Nazarov to about 2.29 and later reproduced by GPT-5.6 with base about 2.31. The exact finite-dimensional base-two upper is a conjecture there. The actual full July GPT-5.6 upper transcript [B-U] already reduces the continuous path bound to acute-cone solid angle: its displayed Eq. (6) gives an upper of \(\frac{d(d+1)}2(\frac{d+1}{d-1})^{d-1}p_d^{-1}\) for the unit-ball length in dimensions \(d>1\), with \(p_d\) the relevant minimum dual-cone solid angle. It expressly anticipates upper base two if \(p_d=2^{-d}\). The December Radchenko theorem [R] immediately completes that prior conditional upper argument; neither this reduction nor the predicted base is claimed to originate here. Our contribution strengthens the explicit polynomial factors to \(2d\) for arbitrary ordered lists and \(\sqrt{\pi d/2}\) for continuous curves, with stronger endpoint/containing-ball/minimizer normalization and a direct Gaussian step proof. The quantitative contribution here is the Gaussian directional-integration identity (5)–(7), which directly converts an acute cone into a step bound with a linear dimensional factor rather than estimating the radius of an inscribed spherical cap. The recent right-angle spherical Blaschke–Lebesgue result [R] yields the sharper coefficient. Its full inequality needed here has been reproduced explicitly. The separate classical fallback gives singly exponential order independently.

[DL] Adrian Dumitrescu and Zsolt Lángi, arXiv:2509.01580v1, Section 5 Question 1, https://arxiv.org/html/2509.01580v1. The open question there specifically asks whether the length bound for increasing-chord curves grows at most polynomially with dimension.

[H] Companion lacunary-helix construction, immutable source https://github.com/blakestone-x/math/blob/db3be27c50234e2e1914ca9b2dc1144528b5ed77/Geometry/BinmoreLarmanMcMullen-DumitrescuLangi-IncreasingChords-ExponentialDimensionLowerBound-NegativePolynomialQuestion-20270101/paper.pdf. This establishes the negative answer and explicit exponential lower examples; the present note provides a matching exponential-order upper class.

[G] Companion strongly convex smooth realization and explicit exponential gradient paths, January 1, 2027, https://github.com/blakestone-x/math/blob/f7b097c67d11ed85925be9b459673276e98b6523/Optimization/GuptaBalakrishnanRamdas-DurandLemenant-ConvexGradientPathLength-ExponentialDimensionLowerBound-StronglyConvexRealization-20270101/paper.pdf.

[B] Sébastien Bubeck, public account of a gradient-flow length benchmark, July 10, 2026, https://x.com/SebastienBubeck/status/2075596982622835006 ; indexed full-text mirror https://bittide.aicompass.dev/article/87ccef35-516c-4c89-ac23-8b1535c11401. The linked primary proof transcripts were subsequently directly read in a rendered browser, as listed below.

[B-L] GPT-5.6 public July 2026 one-shot lower proof, linked by Bubeck, https://chatgpt.com/s/t_6a50cb2a29488191b643ecb2426df87d. The exact periodic one-coordinate wrinkle lower construction and its use of prior Durand-Cartagena–Lemenant convex gradient realization were directly checked. Section 5 reconstructs the geometry and supplies the smoothing margin and stronger globally strongly convex smooth realization via [G].

[B-U] GPT-5.6 public July 2026 upper proof, linked by Bubeck, https://chatgpt.com/share/6a50764e-3eec-83ea-97e6-3d1f30c07b64. The exact Eq. (6) continuous mean-width and acute-cone angle bound, previously conditional upper base-two implication, and available cone estimate approximately 2.3162119399 were directly checked. This antecedent is central to the scope distinction.

[R] Danylo Radchenko, *The solid angle of a self-dual cone*, Hexagon:2612.02091v1 (December 14, 2026), p. 1 Corollary, pp. 1–3 proof of the quantitative inequality. https://hexagonmath.org/pdf/2612.02091v1. This is the recent mathematical input credited in full; Section 3 independently reconstructs the needed inequality only.

[HPS] Abigail Hall, Andriy Prymak, Chanatip Sujsuntinukul, *Exponential bounds for the spherical Blaschke–Lebesgue problem*, arXiv:2606.30960v2 (August 11, 2026), Section 6.1, https://arxiv.org/html/2606.30960v2. Earlier exponential solid-angle estimates in the self-dual case.

[DDDL] Aris Daniilidis, Guy David, Estibalitz Durand-Cartagena, Antoine Lemenant, *Rectifiability of self-contracted curves in the Euclidean space and applications*, J. Geom. Anal. 25 (2015), 1211–1239. https://www.arisdaniilidis.at/SCC.pdf. The classical theorem treats bounded self-contracted curves without assuming continuity; its proof already telescopes mean width.

[GBR] Chirag Gupta, Sivaraman Balakrishnan, Aaditya Ramdas, *Path Length Bounds for Gradient Descent and Flow*, JMLR 22 (2021), 1–63. https://jmlr.org/papers/v22/19-979.html. Their classical dimension-only bound for convexity is \(2^{4d\log d}\); their known self-contractedness comparison is Lemma 14. This note obtains an explicit \(2^{d+1}d\) bound for the full one-sided class. The exponential order itself was already publicly disclosed [B].

[Rogers–Shephard] C. A. Rogers and G. C. Shephard, *The difference body of a convex body*, Arch. Math. 8 (1957), 220–233.

[Moreau] J.-J. Moreau, *Décomposition orthogonale d'un espace hilbertien selon deux cônes mutuellement polaires*, C. R. Acad. Sci. Paris 255 (1962), 238–240.

## Verification and priority receipt

The actual Radchenko version-1 PDF (pp. 1–3) and contribution record dated December 14, 2026 were directly checked. Three independent cold proof passes and a separate root reconstruction verified the self-expanded acute cone and step direction, Gaussian integration by parts and radial homogeneity, mean-support telescope, Rogers–Shephard fallback, complete attributed projection-integral derivation of the sharp cone-angle inequality, and arbitrary-valid-step gradient descent application. The Bubeck July 2026 indexed full-text report was checked and explicitly credited. Its original X link was not accessible through the web search interface, but both linked public ChatGPT proof transcripts were subsequently directly retrieved in a rendered cloud browser by a separate reviewer. The precise older one-sided lower and conditional acute-cone upper were verified and credited. The current result is a stronger dimension-factor and arbitrary-list upper, with exact base two for the stronger globally strongly convex smooth gradient class via the attributed older geometric lower and [G], and the two-sided growth class via [H]. The exact finite-dimensional \(2^d\) bound is not proved.

A further live registry scan at 21:16 UTC covered WRS (14,045 records) and AIRR (5,282 records), including self-contracted/self-expanded, increasing-chord, path-length, Radchenko, Gaussian Stein, cone-angle and Blaschke–Lebesgue aliases. No matching sharp length upper bound was found in that scoped scan; related spherical-convexity and illumination results are separate. This is not an exhaustive priority guarantee.

The exact source-tree screen at immutable f7b097c67d11ed85925be9b459673276e98b6523 (21:20 UTC) found no competing NewSolidAngleTheorem / ExponentialDimensionUpperLength paths. The revised continuous bound (8a) and periodic-profile reconstruction, smoothing, unit-ball normalization and strong-convexity/analytic upgrades were independently checked by the root reviewer and a separate cold reviewer. The exact directly retrieved July upper and lower transcripts are credited above; no novelty is claimed for their mathematical content or the predicted asymptotic upper base.

