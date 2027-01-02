# A single transition and strictly decreasing negative deficit for Santaló’s hyperbolic mean-curvature problem

## 1. Main statements

For a nonempty compact convex set \(K\subset\mathbb H^3\) of sectional curvature \(-1\), write \(S(K)\) for surface area and \(M(K)\) for total mean curvature with the trace convention, extended to nonsmooth and degenerate convex sets by outer-parallel limits. Put
\[
 \mathscr D(K)=M(K)^2-16\pi S(K)-4S(K)^2,\qquad
 d(S)=\min_{K:\,S(K)=S}\mathscr D(K),\quad S>0 .
 \tag{1}
\]
At any fixed positive area, minimizing \(\mathscr D\) is equivalent to minimizing M. The geodesic sphere gives \(d(S)\le0\).

The exact historical question is formulated in Fang Hong, *On Santaló’s Problem*, arXiv:2606.01771v5 (22 November 2026), https://arxiv.org/html/2606.01771v5. His Proposition 1.1 classifies minimizers only if they are either degenerate or \(C^2\) strictly convex. His Proposition 2.1 supplies an important exact outer-parallel invariant \(\mathscr D(K_t)=\mathscr D(K)\), and Theorem 1.2 exhibits a strict negative deficit in an intermediate area interval. Our companion small-area theorem establishes the sharp geodesic-ball inequality and equality case for **all** compact convex sets with sufficiently small S.

Here the new ingredient is a rigidity theorem for uniformly convex \(C^{1,1}\) minimizers, even if their principal curvature branches are not continuous. A high-frequency second-variation test forces the positive principal branch almost everywhere and avoids assuming the smooth branch-connectedness argument in the source.

**Theorem A (uniformly convex \(C^{1,1}\) minimizers).** Suppose K has positive area, its boundary is \(C^{1,1}\), and its hyperbolic principal curvatures are bounded above and bounded below by a positive constant almost everywhere. If K minimizes total mean curvature at its prescribed area among all compact hyperbolically convex sets, then K is a geodesic ball.

In particular, if a positive-distance outer parallel body of any compact convex set is a global fixed-area minimizer, it is a geodesic ball.

**Theorem B (global phase and strict profile).** There is a single number \(S_c\) satisfying
\[
 0<S_c<\widehat S=\frac{8\pi(\pi^2-8)}{16-\pi^2}
 \tag{2}
\]
such that:
1. \(d\) is continuous on \((0,\infty)\).
2. \(d(S)=0\) for \(0<S\le S_c\), and \(d(S)<0\) for \(S>S_c\).
3. For every \(0<S<S_c\), the unique minimizers are geodesic balls, up to hyperbolic isometry.
4. The function d is strictly decreasing on \([S_c,\infty)\). In particular it has no plateau at a negative value.

The present theorem describes the exact qualitative phase structure, not the numerical value of \(S_c\) or the minimizer shape for \(S>S_c\). Uniqueness at \(S=S_c\) is not asserted. In (2) the strict upper bound follows from Hong's explicit drum at area \(\widehat S\), not from a new drum calculation.

## 2. Exact support-coordinate variation at \(C^{1,1}\) regularity

We first explain the regularity in which variations will be taken. In a fixed Beltrami–Klein chart the geodesically convex set is an ordinary Euclidean convex set compactly contained in the unit ball. Suppose its boundary is \(C^{1,1}\) and its hyperbolic principal curvatures lie in \([a,b]\) almost everywhere for some \(0<a\le b<\infty\).

In a compact Klein chart the Euclidean and hyperbolic metrics are uniformly comparable. The Euclidean and hyperbolic second fundamental forms, viewed on the tangent plane in these coordinates, are positive scalar multiples of one another, with scalar and inverse scalar bounded on the compact chart. For instance the calculation in the companion support-coordinate formula, or the same calculation before choosing Gauss coordinates, gives
\[
 II_{\mathbb H}=\frac{II_{\rm Eucl}}{\sqrt{1-|x|^2}\sqrt{1-(x\cdot u)^2}}
\]
when the Euclidean outer normal is u. This identity follows by using the Lorentz normal \((x\cdot u,u)/\sqrt{1-(x\cdot u)^2}\) and differentiating with respect to boundary coordinates. It extends almost everywhere to \(C^{1,1}\) boundaries. Therefore the Euclidean curvature has strictly positive lower and finite upper bounds almost everywhere as well.

A Euclidean convex \(C^{1,1}\) graph with those curvature bounds has locally its graph Hessian bounded between two strictly positive scalar matrices almost everywhere (after choosing the sign so the graph is convex). Integrating the Hessian on segments, or mollifying on smaller coordinate patches and taking the limit, shows that its gradient is strongly monotone and Lipschitz. Consequently the Euclidean unit normal map is locally bi-Lipschitz. It is globally one-to-one: a nontrivial common supporting face would contain a line segment in the boundary, contradicting local strong convexity of a graph. The normal map is onto \(S^2\) because a supporting point exists in every direction. Thus the inverse normal map is locally Lipschitz in every chart. The Euclidean support function h is \(C^{1,1}\), and the matrix
\[
 Q=\nabla^2h+hI
\]
has positive lower and finite upper bounds almost everywhere, since it is the differential of the inverse Gauss map in tangent coordinates and its eigenvalues are the reciprocal Euclidean principal curvatures. This also follows directly by differentiating \(x=h u+\nabla h\) at differentiability points. Its first derivative is Lipschitz globally by compactness.

Conversely, a \(C^{1,1}\) support function with \(a_0 I\le Q\le b_0 I\) almost everywhere allows arbitrary smooth two-sided support perturbations \(h+t f\) for sufficiently small \(|t|\). Indeed the corresponding matrix is \(Q+t(\nabla^2 f+fI)>0\) almost everywhere; the spherical homogeneous extension then has positive semidefinite distributional Hessian and is convex. It remains compactly inside the Klein ball by uniform support convergence. The perturbed body has a \(C^{1,1}\) uniformly convex boundary by the same graph/normal-map equivalence, or by the explicit inverse Gauss map above.

For such supports we use the exact formulas (8) of the companion *Santaló's hyperbolic mean-curvature problem: exact small-area minimizers for arbitrary convex bodies*. Namely, with \(w=\nabla h\), \(s=1-h^2-|w|^2\), \(b_1=1-h^2\),
\[
 \begin{split}
 S(h)&=\int_{S^2}\frac{\sqrt{b_1}}{s^{3/2}}\det Q\,du,\\
 M(h)&=\int_{S^2}\frac{\operatorname{tr}Q-b_1^{-1}w^T\operatorname{cof}(Q)w}{s}\,du.
 \end{split}
 \tag{3}
\]
The derivation by Lorentz first and second fundamental forms is valid almost everywhere in the present bi-Lipschitz Gauss parametrization, by the area formula. Equivalently (3) follows by smooth support approximation with uniform bounds, as follows.

Convolve h with a smooth nonnegative approximate identity on the rotation group. The resulting smooth supports \(h_j\) have the same uniform lower and upper bounds on their curvature matrices \(Q_j\), since the spherical Hessian and metric are rotation equivariant. They converge in \(C^1\) to h and in \(W^{2,p}\) for each finite p; after passing to a subsequence \(Q_j\to Q\) almost everywhere. These are the standard approximate identity properties, applicable because \(h\in W^{2,\infty}\) and rotation acts continuously on \(W^{2,p}\). Their bodies stay in a fixed compact Klein chart. Hence (3) converges by dominated convergence and the geometric quantities agree by continuity of hyperbolic quermassintegrals in the Hausdorff topology, as recorded in Hong §3.1 (a direct incident-subspace continuity argument is also given in §5 below).

For each fixed smooth f and all sufficiently small |t|, formula (3) applies to \(h+t f\) and \(h_j+t f\), with uniform positive denominators and bounded Q. In particular both M and S are twice differentiable along these perturbations, and their first and second derivatives at 0 for \(h_j+t f\) converge to those for \(h+t f\). To see this directly, (3) is a pointwise smooth expression in \(h,w,Q\) on the uniform bounded domain with denominators bounded away from zero. Its first/second derivatives in direction \((f,\nabla f,\nabla^2f+fI)\) are uniformly bounded for fixed f, and converge almost everywhere. The same argument gives \(C^2\) dependence on any finite collection of fixed smooth support perturbations. No derivative of Q is taken. This legitimizes all the smooth first and second variation formulas below by passing to the limit, provided their right sides are rewritten without derivatives of Q.

## 3. Constrained second variation and positive curvature branch

Assume now that K satisfies the hypotheses of Theorem A and minimizes M at area \(S=S(K)>0\). Write \(H=\kappa_1+\kappa_2\), \(G=\kappa_1\kappa_2\), and let \(\kappa\) be the hyperbolic shape operator, using the positive outer-normal convention.

In the smooth case, a support perturbation \(h+t f\) at fixed Euclidean normal u has total hyperbolic velocity whose outward normal component is
\[
 F=\frac{f}{\sqrt{s}\sqrt{b_1}}
 \tag{4}
\]
and whose tangential component we denote by T. To verify (4), differentiate \(x=h u+\nabla h\) at fixed u, so \(\dot x=f u+\nabla f\); its scalar Euclidean normal component is f. Pair the differential of the hyperboloid map with the unit Lorentz normal \((h,u)/\sqrt{b_1}\). The normalization derivative is orthogonal to that normal, and the remaining term gives (4).

The smooth first variations, with trace H, are
\[
 S'(f)=\int H F\,dA,\qquad
 M'(f)=2\int(G+1)F\,dA.
 \tag{5}
\]
The first is the area variation, and the second is the usual total mean-curvature variation in curvature \(-1\) after integrating the normal Laplacian; these are exactly the formulas recorded in Hong §3.3. Tangential terms integrate to zero on a closed surface. They extend to our support variations by the approximation in §2: the curvatures, area density, and F all converge almost everywhere and are uniformly bounded. In particular \(S'(1)>0\) because \(H>0\) almost everywhere.

The fixed-area constrained minimum therefore supplies a constant \(\lambda\) with \(M'(f)=2\lambda S'(f)\) for every smooth f. Explicitly, use the family \(h+t f+z\) with constant support perturbation z. Since \(S'(1)>0\), the \(C^2\) implicit function theorem gives a unique local \(z(t)\) preserving the area, with \(z'(0)=-S'(f)/S'(1)\). Differentiation at the minimum gives the claimed proportionality with \(2\lambda=M'(1)/S'(1)\), independent of f. By (4)–(5) and the positive bounded area Jacobian in Gauss coordinates, testing arbitrary smooth f yields
\[
 P=G+1-\lambda H=0 \quad\text{almost everywhere}.
 \tag{6}
\]
Gauss–Bonnet in curvature \(-1\) gives \(\int G\,dA=4\pi+S\); at our regularity this follows also by the same approximation, since the smooth curvatures and area densities converge with uniform bounds. Integrating (6) gives
\[
 \lambda=\frac{4\pi+2S}{M}.
 \tag{7}
\]
Every fixed-area minimizer obeys \(M\le M_{\rm ball}(S)=\sqrt{16\pi S+4S^2}\), so \(\lambda>1\). Equation (6) implies
\[
 (\kappa_1-\lambda)(\kappa_2-\lambda)=\lambda^2-1>0 .
 \tag{8}
\]
In the original smooth proof of Hong the sign branch is constant by continuity. Here it need not be constant by that argument, so we use second variation to rule out the negative branch pointwise almost everywhere.

Let \(\mathcal L=M-2\lambda S\), and fix any smooth support perturbation f such that \(S'(f)=0\). The above implicit curve has \(z'(0)=0\). Since \(\mathcal L'(1)=0\), the second derivative of \(\mathcal L\) along the area-preserving curve equals the unrestricted second directional derivative along \(h+t f\), and is nonnegative by minimality. Thus
\[
 \mathcal L''(f)\ge0\quad\text{if }S'(f)=0 .
 \tag{9}
\]

We derive a second variation formula suited to the nonsmooth limit. At a smooth support (not necessarily a critical point), set \(B=\operatorname{cof}(\kappa)-\lambda I\), with \(\lambda\) held fixed. Since the shape operator satisfies the Codazzi equations in a space form, \(\operatorname{cof}\kappa=(\operatorname{tr}\kappa)I-\kappa\) is divergence free. In outward normal variation the shape operator derivative has normal part
\[
 -\nabla_{\partial K}^2F+F(I-\kappa^2).
\]
This is the standard Weingarten variation in sectional curvature \(-1\), obtained by differentiating the unit normal and the second fundamental form; a tangential variation differentiates scalar curvature quantities by their directional derivative along T. Consequently the scalar material derivative of \(P=G+1-\lambda H\) is
\[
 \dot P=-B:\nabla^2_{\partial K} F
           + F B:(I-\kappa^2)+T\cdot \nabla_{\partial K}P.
\]
Differentiating \(\mathcal L'/2=\int PF\,dA\) at the smooth support, and using \(\dot{dA}=(HF+\operatorname{div}T)dA\), yields, after integration by parts,
\[
 \frac12\mathcal L''(f)=
 \int_{\partial K}\left[
 \langle B\nabla F,\nabla F\rangle+F^2 B:(I-\kappa^2)
 +P(\dot F+H F^2-T\cdot\nabla F)\right]dA .
 \tag{10}
\]
In fact the divergence-free B changes \(-\int F B:\nabla^2 F\) into the first term, and integrating \(\int FT\cdot\nabla P\) changes it to \(-\int P T\cdot\nabla F-\int PF\operatorname{div}T\), canceling the area tangential divergence term. Here all surface gradients are in the induced metric, and dot F is the derivative at fixed material Gauss parameter of the current normal component, not an independently prescribed normal speed.

Apply the smooth formula (10) at \(h_j\) and pass to our original \(C^{1,1}\) support h. For every fixed smooth f the left side converges by §2. The right side has no derivatives of Q: the shape operator and area density are bounded continuous functions of \(h,w,Q,Q^{-1}\) in Gauss coordinates; F and \(\dot F\) follow by ordinary differentiation of (4) with respect to h and w along \((f,\nabla f)\); the total velocity and T depend only on \(h,w,f,\nabla f\); the surface gradient of F is obtained from the spherical derivative of (4) by the bounded inverse tangent differential. Thus every term is bounded for fixed f and converges almost everywhere. In the limit \(P=0\) by (6), so its last term vanishes. This proves the exact identity at h
\[
 \frac12\mathcal L''(f)
   =\int_{\partial K}\bigl[
       \langle B\nabla F,\nabla F\rangle+
       F^2 B:(I-\kappa^2)\bigr]dA .
 \tag{11}
\]
This use of smooth approximation is why no derivative of an a.e. principal curvature or a nonsmooth curvature branch is required.

### 3.1 High-frequency tests force \(B\ge0\)

On any coordinate patch of \(S^2\) choose a smooth compactly supported real function \(\psi\) and a nonzero covector \(\xi\) in the coordinate variables. Let \(\ell(u)\) be the corresponding linear coordinate function. Define
\[
 f_N(u)=\psi(u)\cos(N\ell(u))-c_N,\qquad
 c_N=\frac{S'(\psi\cos(N\ell))}{S'(1)}
\]
on the sphere, extending the supported oscillatory part by zero. Each f_N is smooth and \(S'(f_N)=0\). The constants c_N are uniformly bounded by (4)–(5), since that first variation uses f but no derivatives. The normal factor \(F_N=A f_N\) with \(A=(\sqrt{s}\sqrt{b_1})^{-1}\) is uniformly bounded. This A is Lipschitz in Gauss coordinates because h is \(C^{1,1}\), and its surface derivative is bounded by the uniform inverse Gauss differential.

Therefore the gradient term in (11), divided by \(N^2\), equals
\[
 \int_{\partial K} A^2\psi^2
       \sin^2(N\ell)\,\langle B\nabla\ell,\nabla\ell\rangle\,dA+o(1).
 \tag{12}
\]
Indeed the leading gradient is \(-N A\psi\sin(N\ell)\nabla\ell\); all other terms are uniformly bounded, and their cross products with the leading term contribute \(O(N)\). The zeroth-order term in (11) is \(O(1)\), because curvatures and F_N are uniformly bounded.

By (9), (12) has nonnegative limiting value. In the Gauss coordinate chart the coefficient multiplying \(\sin^2(N\ell)\) is integrable and supported compactly. The Riemann–Lebesgue lemma implies that \(\sin^2(N\ell)=(1-\cos(2N\ell))/2\) tends to \(1/2\) in pairing with this coefficient. Thus
\[
 \int_{\partial K} A^2\psi^2\langle B\nabla\ell,\nabla\ell\rangle\,dA\ge0.
\]
Testing arbitrary \(\psi\) and a countable dense set of covectors in each chart shows that \(\langle B\nabla\ell,\nabla\ell\rangle\ge0\) almost everywhere for every coordinate covector. Here positivity of the area Jacobian and A permits the usual localization: a locally integrable scalar with nonnegative integral against all smooth squared tests is nonnegative almost everywhere. Since the Gauss coordinate metric is positive definite with uniform bounds, the gradients of all coordinate covectors span the tangent space at almost every point. Hence \(B\ge0\) almost everywhere.

The eigenvalues of \(\operatorname{cof}\kappa\) in dimension two are \(\kappa_2,\kappa_1\). It follows that each \(\kappa_i\ge\lambda\) almost everywhere. By (8), both inequalities are strict almost everywhere and the positive branch of (8) is forced. Hence
\[
 H\ge2\lambda+2\sqrt{\lambda^2-1}\quad\text{almost everywhere}.
 \tag{13}
\]
Integrating and using (7),
\[
 \begin{split}
 M&\ge2S\left(\frac{4\pi+2S}{M}
       +\frac{\sqrt{(4\pi+2S)^2-M^2}}{M}\right)\\
 &\ge\frac{2S(4\pi+2S+4\pi)}{M},
 \end{split}
\]
where the last inequality uses \(M^2\le16\pi S+4S^2\). Therefore \(M^2\ge16\pi S+4S^2\). Since this also bounds M from above, equality holds throughout. Equality in (13) gives \(\kappa_1=\kappa_2=k=\lambda+\sqrt{\lambda^2-1}>1\) almost everywhere. The scalar k is constant.

To conclude rigidity at \(C^{1,1}\) regularity, write the hyperboloid position and unit outward normal as X and N. The almost-everywhere Weingarten identity reads \(dN=k\,dX\). Both maps are locally Lipschitz, so \(N-kX\) has zero weak differential on the connected boundary and is a constant Lorentz vector v. Its squared Lorentz norm is \(1-k^2<0\), and \(\langle X,v\rangle_{\rm Lor}=k\). Thus the boundary lies in a geodesic sphere, the intersection of the upper hyperboloid with that level hyperplane (the timelike v points to the sheet of sign compatible with the positive level). A compact full-dimensional convex set whose entire boundary is contained in a geodesic sphere equals the enclosed geodesic ball: by convexity it is contained in that ball, and if it were a proper subset, a segment within the ball from an interior point of the set to a point outside it would produce a boundary point in the interior of the ball. This is impossible. This proves the first assertion of Theorem A.

## 4. Positive-distance parallel bodies are in the required regularity class

For every nonempty compact convex K and every \(t>0\), its outer parallel body \(K_t=\{x:\operatorname{dist}(x,K)\le t\}\) has a \(C^{1,1}\) convex boundary, the standard parallel-body fact recorded in Hong §2.2. At any boundary point x let y be its nearest point in K. By the convex nearest-point property, the totally geodesic plane through y perpendicular to the segment yx supports K. The radius-t geodesic ball centered at y is contained in \(K_t\) and tangent at x. The equidistant outer surface at distance t from the supporting plane also contains \(K_t\) on its inner side and is tangent at x: the signed distance to that plane is 1-Lipschitz and nonpositive on K. These inner and outer smooth barriers have principal curvatures \(\coth t\) and \(\tanh t\), respectively. Thus, at every twice differentiability point of the \(C^{1,1}\) boundary, comparison of the tangent local graphs gives
\[
 \tanh t\le\kappa_i\le\coth t\quad(i=1,2).
 \tag{14}
\]
This applies even if K is lower-dimensional. Therefore every \(K_t\) with \(t>0\) is in the class of Theorem A, proving its second assertion.

We will also use the elementary fact that \(K_t\) being a geodesic ball forces K to be a geodesic ball (possibly a singleton). Suppose \(K_t=B_R(o)\). Since \(B_t(y)\subset B_R(o)\) for every \(y\in K\), it follows that \(R\ge t\) and \(K\subset B_{R-t}(o)\). For every \(x\in\partial B_R(o)\) there exists \(y\in K\) with \(d(x,y)\le t\). The triangle inequality gives
\[
 R=d(o,x)\le d(o,y)+d(y,x)\le R-t+t=R.
\]
Thus both inequalities are equalities, and y is the point at radius \(R-t\) along the radial geodesic from o to x. K contains all these radial points, hence their convex hull \(B_{R-t}(o)\). The reverse inclusion was already proved.

## 5. The global signed profile

We record the compactness and continuity details in (1). Standard hyperbolic quermassintegrals \(W_0=S\), \(W_1=M-2V\) are the nonnegative invariant measures of incident geodesic subspaces up to fixed factors, and are continuous on compact convex sets in the Hausdorff topology; Hong §2.3 and §3.1 use these precise facts. For clarity, the continuity may be seen directly in a fixed compact Klein chart as follows. A totally geodesic k-plane in the chart is an affine Euclidean k-plane intersecting the unit ball. Parametrize affine planes by direction E and offset \(b\in E^\perp\). The invariant measure is smooth and positive on the space of those planes. The incidence condition for K is \(b\in \pi_{E^\perp}K\). For fixed E, Hausdorff convergence of compact convex sets gives uniform convergence of the projected support functions. If b is outside the limiting projected set, it is eventually outside; if b is in its interior in \(E^\perp\), it eventually belongs to the projected sets. The latter assertion follows by uniform support convergence: an interior Euclidean ball of radius \(\epsilon\) about b lies in the limiting projection, so all approximating supports exceed \(b\cdot u+\epsilon/2\) in every direction for sufficiently large indices. The boundary of any full-dimensional convex projection has Lebesgue measure zero; a lower-dimensional projection itself has measure zero. Hence the incidence indicators converge for almost every offset in every direction. Dominated convergence applies because all sets stay in a compact containing geodesic ball, whose incident-plane measure is finite. This proves continuity of W0 and W1; ordinary volume continuity follows equivalently by Euclidean Hausdorff convex volume continuity and the bounded smooth Klein volume density on the compact chart. Thus S and M are continuous even at lower-dimensional compact convex sets.

As proved in the companion small-area theorem, \(M(K)\ge2\pi\operatorname{diam}K\) by the monotone \(W_1\) and the explicit geodesic segment tube. At fixed S, a minimizing sequence may be chosen with M bounded by the sphere value plus 1. Its diameter is uniformly bounded, and after moving a point of each K to the origin by an isometry, the sequence is contained in a fixed compact Klein ball. Blaschke selection and the just-proved continuity imply that the minimum in (1) exists, with degenerate K allowed.

We next prove continuity of d. Let \(S_j\to S>0\) and choose minimizers \(K_j\) at \(S_j\). Their M is bounded by the respective sphere values, and the diameter bound gives common compactness after isometries. Every subsequence has a further convergent subsequence with limiting area S, so
\[
 \liminf_{j\to\infty}d(S_j)\ge d(S).
 \tag{15}
\]
For the reverse inequality, fix a minimizer K at S and place the Klein origin in its relative interior. The Euclidean dilations \(aK\), for a in a sufficiently small interval about 1, remain compactly inside the Klein unit ball. Their hyperbolic area is continuous in a and strictly increasing there. Here monotonicity is the monotonicity of W0 and the nesting of these dilations. To check strictness when \(0<a<b\), the smaller dilation lies in the relative interior of the larger; choose a point x in the latter's relative interior outside the smaller. If K is full-dimensional, choose a Euclidean line through x parallel to a separating hyperplane between x and the smaller compact set; then the line avoids that set by a positive distance and meets the interior of the larger. Nearby lines have the same two properties. If K has dimension two, choose a line through x transverse to its affine plane; it intersects the latter only at x, avoids the smaller set by a positive distance, and all nearby transverse lines still intersect the relative interior of the larger. A positive-area K cannot have dimension zero or one, since its incident-line measure W0 then vanishes by the affine-plane parametrization just discussed. In either possible dimension, the open set of geodesic lines meeting the larger set but not the smaller has positive invariant measure. Thus the increase of area is strict.

It follows by the intermediate value theorem that there exist \(a_j\to1\) with \(S(a_jK)=S_j\) for all sufficiently large j. The area-preserving competitors \(a_jK\) then give
\[
 \limsup_{j\to\infty}d(S_j)\le\mathscr D(K)=d(S).
 \tag{16}
\]
Together (15)–(16) prove continuity.

Hong's Proposition 2.1 gives precisely
\[
 \mathscr D(K_t)=\mathscr D(K)\qquad(t\ge0).
 \tag{17}
\]
This also follows from \(S'(K_t)=M(K_t)\), \(M'(K_t)=8\pi+4S(K_t)\) in the normal flow. These identities hold at positive t in the parallel-body sense of that proposition; continuity extends the invariant to zero. For every \(K\) with positive area, \(S(K_t)\) is continuous, strictly increasing in t, and tends to infinity. The strict increase follows from \(M(K_t)>0\) at positive t, and divergence follows since \(K_t\) contains a geodesic radius-t ball around any fixed point of K and W0 is monotone.

Given \(0<S_1<S_2\), choose a minimizer K for \(S_1\) and then the unique positive t with \(S(K_t)=S_2\). Equations (1) and (17) give
\[
 d(S_2)\le\mathscr D(K_t)=\mathscr D(K)=d(S_1).
 \tag{18}
\]
If equality holds in (18), then \(K_t\) is a fixed-area minimizer. By Theorem A and (14) it is a geodesic ball, so K itself is a geodesic ball by the contraction argument in §4. In particular \(d(S_1)=d(S_2)=0\). This proves strict decrease whenever \(d(S_2)<0\) (and in particular strictly throughout the negative phase), and it proves that whenever \(S_1<S_2\) are both in the zero phase, **every** minimizer at \(S_1\) is a geodesic ball.

The companion small-area theorem now gives \(d(S)=0\) for all sufficiently small positive S. By (18) and the continuity of d, its zero set is an initial interval \((0,S_c]\). It has finite endpoint: Hong's Theorem 1.2 and the explicit construction in §4, equations (4.3)–(4.5), give a drum with strictly negative \(\mathscr D\) at \(\widehat S=8\pi(\pi^2-8)/(16-\pi^2)\) itself. By continuity the endpoint satisfies \(S_c<\widehat S\). Every S above the endpoint has d(S)<0. Finally for every \(S_1<S_c\), choose \(S_2\in(S_1,S_c]\) and apply the equality clause in (18) to deduce the uniqueness of the geodesic-ball minimizer at \(S_1\). This proves Theorem B.

## 6. Source and scope

Primary source: Fang Hong, *On Santaló’s Problem*, arXiv:2606.01771v5, https://arxiv.org/html/2606.01771v5. In particular §3.3 and Proposition 1.1 contain the \(C^2\) strictly convex minimizer and its positive-branch conclusion; the original proof uses connectedness of the continuous principal curvature branch. We credit this smooth result and its integrated arithmetic inequality. Our additional constrained high-frequency second variation in the \(C^{1,1}\) support setting forces the positive branch almost everywhere without branch continuity. Hong Proposition 2.1 supplies the exact parallel invariant; his §4 gives the strict negative drum at \(\widehat S\). The companion unrestricted small-area theorem is used to prove the positive initial phase. The new structural conclusion is the unique transition, strict decay of the negative deficit, and all-ball uniqueness below the transition, not an exact transition area or a classification of large-area minimizers.

The companion immutable repository pin will be inserted before publication. Current topic-wide priority gate and independent cold audits pending. No Lean verification claim.

## Final dependency and audit receipts (January 2, 2027)

Immutable companion proof: https://github.com/blakestone-x/math/blob/8f815873abec47ba48f61fe936b418883dea5151/Geometry/HongSantalo-HyperbolicTotalMeanCurvature-SmallAreaFullConvexBodyRigidity-KleinSupportCoercivity-20270102/proof.md . This supplies the exact support-coordinate identities, unrestricted small-area zero-deficit phase and segment diameter estimate used above.

The complete 27,651-byte mathematical companion was independently cold reconstructed by the research director, discovery and prior, finding no gap; their checks covered uniform Gauss-coordinate regularity and smooth approximation, constrained first and second variations with cancellation of the tangential material derivative, high-frequency tangent tests, forced positive branch and constant umbilic Lorentz rigidity, parallel inner/outer barriers and erosion, continuous minimizer profile and strict negative decrease. Direct primary Hong v5 §4 HTML lines 455–462 and 574–585 verify the strict negative drum at the exact area Ŝ; the smooth C² conditional classification and invariant are explicitly credited. The live 10:41 UTC topic-wide WRS (14,045 records) and AIRR (5,372 records) raw gate found no matching result, and a specifically repeated current query for C¹,¹ weak minimizer/positive-curvature branch and monotone signed-deficit phase found only the source C² condition and unrelated weak inverse-mean-curvature inequalities. No priority over that source is asserted. The conclusion is qualitative: no exact cutoff value and no uniqueness assertion at the critical endpoint. These are internal independent mathematical and scoped priority audits, not external peer review or formal verification.
