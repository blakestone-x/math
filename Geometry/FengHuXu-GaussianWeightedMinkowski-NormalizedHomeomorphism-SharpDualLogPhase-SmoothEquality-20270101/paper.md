# Normalized weighted Minkowski problems: unique solutions and a sharp Gaussian logarithmic dual phase

## 1. Problem, statements, and inputs

Huang–Xi–Zhao, *The Minkowski problem in Gaussian probability space*, Adv. Math. 385 (2021), 107769, introduced the Gaussian surface-area problem. Feng–Hu–Xu, *On the \(L_p\) Gaussian Minkowski problem*, J. Differential Equations 363 (2023), 350–390, DOI 10.1016/j.jde.2023.03.026, arXiv:2211.10956v1, Theorem 1.1, proves existence of normalized even solutions at Gaussian volume 1/2 for arbitrary even measures not concentrated on a great subsphere when p≤0. In particular the logarithmic endpoint p=0 is included, without uniqueness. Their introduction expressly distinguishes existence and uniqueness and their discussion following Theorem 1.3 notes the nonuniqueness of the unnormalized problem in general. This paper resolves the normalized uniqueness question at p=0 and extends it to all p≥0 and every prescribed volume, conditional on the new volume logarithmic Brunn–Minkowski theorem. The actual general unnormalized Minkowski problem and the negative-p normalized problem are not claimed solved.

Let \(\mathcal K_e^n\) be the origin-symmetric full-dimensional compact convex bodies in \(\mathbb R^n\), n≥2. Write \(h_K\) for support function. For a positive finite measure on \(\mathbb R^n\) with even density w that is positive continuous away from 0, define
\[
\mu_w(K)=\int_K w(x)\,dx,\qquad
S_{p,w}(K,\omega)=\int_{\partial K:\nu_K(x)\in\omega}
 h_K(\nu_K(x))^{1-p}w(x)\,d\mathcal H^{n-1}(x).
\tag{1}
\]
Here the outer normal exists surface-almost everywhere; \(p\ge0\). These finite positive even measures are not concentrated on a proper linear subspace, as proved below. We normalize w to total mass one whenever convenient, which does not affect normalized curvature measures.

**Theorem A (global normalized weighted uniqueness and well-posedness).** Assume the volume logarithmic Brunn–Minkowski inequality in dimension n. Either of the following weight classes satisfies the theorem:
1. \(w=c e^{-V(x)}\) is a positive integrable even density with V finite convex, unique minimum at 0, and all its positive-volume sublevels strictly convex.
2. \(w=c\|x\|_B^{q-n}\exp(-\|x\|_B^\beta)\), for a strictly convex origin-symmetric norm ball B, \(0<q\le n\), and \(\beta>0\).

For every p≥0, every prescribed \(v\in(0,\mu_w(\mathbb R^n))\), and every nonzero finite even Borel measure \(\eta\) on \(S^{n-1}\) whose support spans \(\mathbb R^n\), there is exactly one \(K\in\mathcal K_e^n\) such that
\[
\mu_w(K)=v,\qquad S_{p,w}(K,\cdot)=c_K\eta,\qquad c_K>0.
\tag{2}
\]
Equivalently the map
\[
K\longmapsto\left(\mu_w(K),\,\frac{S_{p,w}(K,\cdot)}{S_{p,w}(K,S^{n-1})}\right)
\tag{3}
\]
is a homeomorphism from \(\mathcal K_e^n\) in Hausdorff distance onto the product of \((0,\mu_w(\mathbb R^n))\) and the even spanning probability measures on the sphere in the weak topology. The unique solution in (2) is also the unique minimizer of
\[
J_{p,\eta}(K)=\begin{cases}
  \int (h_K^p-1)/p\,d\eta,&p>0,\\
  \int\log h_K\,d\eta,&p=0
\end{cases}
\tag{4}
\]
subject to \(\mu_w(K)\ge v\). No regularity assumption on the spherical datum is required.

In particular choose B the Euclidean unit ball, \(\beta=2\), with a scale change in the exponent to use \(w_q(x)=c_n |x|^{q-n}e^{-|x|^2/2}\). Then (1) is the \(L_p\) Gaussian dual curvature measure, by the radial change of variables, and at \(q=n\) is exactly the \(L_p\) Gaussian surface-area measure. Theorem A covers all p≥0, \(0<q\le n\), all prescribed weighted masses and arbitrary even spanning finite data. The q=n p≥1 strictly normalized uniqueness could already be deduced from the classical Ehrhard inequality; no priority is asserted for that subrange. The normalized logarithmic endpoint and p<1 weighted uniqueness are the emphasized historical scope.

**Theorem B (sharp logarithmic Gaussian dual phase).** For every n≥2 and \(q>n\), there exist two distinct origin-symmetric boxes of the same weighted mass for \(w_q(x)=c_n |x|^{q-n}e^{-|x|^2/2}\) having identical logarithmic (\(p=0\)) Gaussian dual curvature measures. The common measure is supported on the coordinate directions, with equal positive masses on all 2n directions. This negative assertion is unconditional. Thus at p=0 the threshold q=n is sharp for universal normalized uniqueness for positive dual exponent q, conditional only on the positive direction of Theorem A. Both counterexamples can be strengthened to smooth strictly positive prescribed measures and smooth uniformly convex solutions of identical unnormalized curvature data and weighted mass, as proved in Section 8. For q>n and p>0 we also obtain nonunique solutions for a nonempty interval of exponents near zero, by the same argument with a sum-of-powers constraint, with explicit threshold given in Section 6; no full q>n, p>0 phase is asserted.

The sole deep geometric input is
\[
\big|[h_K^{1-\theta}h_L^\theta]\big|
\ge |K|^{1-\theta}|L|^\theta
\quad (K,L\in\mathcal K_e^n,\ 0<\theta<1),
\tag{LBM}
\]
where \([h]\) denotes the Wulff body with positive continuous prescribed support data h. This is exactly the theorem stated in OpenAI family 091, *The logarithmic Brunn–Minkowski conjecture*, September 23, 2026, Theorem 1.1, and the stated formal theorem OAI.LogBrunnMinkowski.main in the official Lean scope note. Primary manuscript at pinned commit:
https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-logarithmic-Brunn-Minkowski-conjecture-September-23-2026/paper.pdf ; formal scope https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/docs/091.md . No independent proof or formal replay of (LBM) is claimed.

Saroglou, *More on logarithmic sums of convex bodies*, Mathematika (2016), arXiv:1409.4346, Theorem 3.1, already transfers (LBM) to even log-concave measures; the inequality itself is not a novelty claim. Our strict equality argument uses only (LBM), not its equality classification. The radial strictness mechanism extends the homogeneous and nonhomogeneous weighted dual transfers previously developed in our Xiong–Yang companion, itself explicitly crediting Xiong–Yang arXiv:2608.01912v1 Lemma 3.3 and other named antecedents. The Gaussian dual problem and existence in various regimes were introduced and developed in the work cited in Section 7.

## 2. Strict weighted log-Brunn–Minkowski

For either weight class, we prove
\[
 \mu_w(K_\theta)\ge\mu_w(K)^{1-\theta}\mu_w(L)^\theta,\qquad
 K_\theta=[h_K^{1-\theta}h_L^\theta],
\tag{5}
\]
and equality in the interior occurs precisely when K=L.

We use the elementary one-dimensional Prékopa–Leindler transport argument. On an interval I which is either all of \(\mathbb R\) or a half-line with finite left endpoint, suppose positive continuous integrable f,g,k on I satisfy
\(k((1-\theta)s+\theta t)\ge f(s)^{1-\theta}g(t)^\theta\). Normalize f,g separately to integral one and k by the corresponding geometric mean. Their monotone transport \(T:I\to I\) is an increasing \(C^1\) diffeomorphism determined by the cumulative distributions, with g(T(s))T'(s)=f(s). Its interpolation with the identity is likewise a diffeomorphism onto I. Substitution and the arithmetic-geometric mean imply
\[
 \int_I k\ge \int_I f(s)\frac{(1-\theta)+\theta T'(s)}{T'(s)^\theta}\,ds\ge1.
\]
Equality implies \(T'(s)=1\) almost everywhere and hence everywhere by continuity. Thus \(T(s)=s+a\). On the half-line I its finite endpoint forces a=0. On either interval the original profiles then satisfy \(g(s+a)=c f(s)\) for a positive constant c.

### 2.1. Strict convex sublevels, not necessarily radial

Subtract the minimum of V into c, so V(0)=0. Integrability and convexity give compact sublevels \(C_s=\{V\le s\}\) for s>0; unbounded sublevels with interior would have infinite volume and contradict integrability. Each C_s is symmetric, contains a neighborhood of 0 because V finite continuous there, and is strictly convex by hypothesis. Unique minimum gives \(C_s\downarrow\{0\}\) as s↓0, so for every fixed K,L their small C_s lie entirely in both bodies. For completeness the shrinkage follows by compactness of C_1: a sequence x_j outside a fixed neighborhood with V(x_j)→0 has a nonzero minimizing subsequential limit, impossible.

Layer cake gives
\[
\mu_w(K)=c\int_0^\infty e^{-s}|K\cap C_s|\,ds.
\]
The profiles are positive continuous and integrable on \((0,\infty)\); continuity of truncated volume follows because the boundary of C_s has zero volume and every point with V<s is eventually included as thresholds approach s. A point with V=s must be on \(\partial C_s\): if it were interior, convexity would give a local maximum of V, forcing local constancy and then global minimum value, contrary to s>0. More concretely the segment from 0 through an interior point x with V(x)=s could be extended a little inside C_s, contradicting \(V(x)\le (1-\delta)V(y)+\delta V(0)<s\).

For \(s,t>0\), the Wulff combination of \(K\cap C_s\) and \(L\cap C_t\) lies in
\(K_\theta\cap C_{(1-\theta)s+\theta t}\). Indeed the first inclusion is monotonicity of support data, and the second follows because the geometric support mean is bounded by the arithmetic support mean of the level bodies; convexity of V gives \((1-\theta)C_s+\theta C_t\subset C_{(1-\theta)s+\theta t}\). By (LBM) this gives exactly the interpolation inequality for the profiles \(e^{-s}|K\cap C_s|\). Apply the transport argument to prove (5).

If equality, the half-line transport is identity, so the profiles are proportional. For small s both intersections are C_s, forcing the constant to be one. At the same s the pointwise inequality and equality of the profile integrals imply \(|K_\theta\cap C_s|=|K\cap C_s|=|L\cap C_s|\) for every s by continuity. Applying (LBM) again at equal levels shows that the full-dimensional contained Wulff body equals \(K_\theta\cap C_s\): nested convex bodies of equal volume are equal. To see this elementary fact, a point of the larger outside the smaller is separated by a support plane, and a cone to an interior ball yields positive difference volume.

Now choose any nonzero x∈K_\theta and \(s=V(x)>0\). It lies on \(\partial C_s\), with some supporting normal u. There is equality in
\[
h_{C_s}(u)=\langle x,u\rangle
\le h_{K\cap C_s}(u)^{1-\theta}h_{L\cap C_s}(u)^\theta
\le h_{C_s}(u).
\]
Both factors (positive and bounded above by the final term) must equal \(h_{C_s}(u)\). Strict convexity of C_s means its supporting face at u is the singleton x. Thus x belongs to both K,L. The origin is in all three bodies, so \(K_\theta\subseteq K\cap L\). The reverse inclusion follows immediately from the Wulff support inequalities. Equality of the weighted integrals and strict positivity of w force \(K=L=K_\theta\), finishing strictness.

### 2.2. The Gaussian dual and other radial singular weights

For \(w(x)=c\|x\|_B^{q-n}e^{-\|x\|_B^\beta}\), put
\(F(z)=(n-q)z+e^{\beta z}\). This is strictly increasing and strictly convex. For q<n it maps R onto R; for q=n onto (0,∞). Let I be this image interval and \(R(s)=\exp(F^{-1}(s))\), so log R(s) is strictly concave. The layer cake is
\[
 \mu_w(K)=c\int_I e^{-s}|K\cap R(s)B|\,ds.
\]
For arbitrary \(s,t\in I\), the logarithmic Wulff combination of the intersections lies in \(K_\theta\cap R(s)^{1-\theta}R(t)^\theta B\), by support monotonicity, and hence in the intersection for the interpolated parameter by concavity of log R. Thus (LBM) and the same transport argument prove (5).

Equality gives proportional shifted profiles. The q=n half-line forces zero shift. If q<n, for sufficiently negative s both shifted and unshifted radii are small enough to be contained in the bodies; profile proportionality yields
\(F^{-1}(s+a)-F^{-1}(s)=\mathrm{constant}\) on that negative half-line. Strictly concave \(F^{-1}\) has strictly decreasing increments of each fixed positive length; by reversing the interval if needed, no nonzero shift can satisfy this equality. For example compare two disjoint intervals of equal length, using strict concavity for their secant slopes. Hence a=0; the proportionality is one by the common small-radius profile. Every common-level volume equality now follows as above. The radius R(s) covers every positive radius. For nonzero x∈K_\theta take \(r=\|x\|_B\); strict convexity of B makes the supporting face at x a singleton and the same argument gives K=L. This also proves strictness at q=n for this class, without any equality theorem for (LBM).

### 2.3. Power means and concavity along Wulff paths

For p>0 put
\[
K_{t,p}=[((1-t)h_K^p+t h_L^p)^{1/p}],
\]
and for p=0 use the logarithmic combination. For each p≥0, the pointwise power mean dominates the geometric mean (equal for p=0); hence \(\log\mu_w(K_{t,p})\) strictly exceeds the chord of its endpoint logs if K≠L. This function is concave on [0,1], not merely above the endpoint chord: interpolating two intermediate Wulff bodies gives support data no larger than those of the body at the interpolated parameter, because its prescribed powers (logs when p=0) are affine in the parameter, and actual support functions lie below prescribed data. Apply (5) and monotonicity. This reasoning does not require the false premise that Wulff interpolation is a semigroup for p<1.

## 3. Variations and existence without smooth datum

We record the necessary first variation for radial coordinates, valid for any w positive continuous off 0. Let f_t be positive continuous even data on the sphere with \(f_t=h_K+t g+o(t)\) uniformly for an even continuous g; write \(K_t=[f_t]\). Suppose K contains \(rB_2^n\) and lies in \(RB_2^n\). For small |t| the perturbed bodies remain uniformly between positive concentric balls. On each radial direction u,
\[
\rho_{K_t}(u)=\min_{\langle u,z\rangle>0}\frac{f_t(z)}{\langle u,z\rangle}.
\]
All minimizers have denominator uniformly bounded below, because f_t has a uniform positive infimum and the ratio has a uniform upper bound. The radial functions vary uniformly by O(|t|). For almost every u the boundary point \(\rho_K(u)u\) has unique outer normal \(\alpha_K(u)\); surface null sets project to spherical null sets since radial projection is Lipschitz away from the fixed inner ball. At such a direction the minimizing z is unique, namely \(\alpha_K(u)\), and the minimizers for the perturbed data converge to it by compactness. The elementary envelope derivative (compare both the original and perturbed minimizers in the two variational inequalities) gives
\[
\left.\frac{d}{dt}\rho_{K_t}(u)\right|_0
=g(\alpha_K(u))/\langle u,\alpha_K(u)\rangle.
\]
Integrating polar radial volume, differentiating by dominated convergence (radii stay in a compact annulus where w is bounded continuous), gives
\[
\left.\frac{d}{dt}\mu_w(K_t)\right|_0
=\int_{S^{n-1}}g\,dS_{1,w}(K).
\tag{6}
\]
Here the boundary area Jacobian of radial projection is
\(d\mathcal H^{n-1}(x)=\rho_K(u)^{n-1}du/\langle u,\alpha_K(u)\rangle\); this follows from the radial Lipschitz parametrization and its tangent differential, valid almost everywhere, with the inward positive denominator. The map is bi-Lipschitz since K contains a fixed centered ball and is bounded. Formula (6) thus holds with no smoothness hypothesis on K or on the datum g.

We also use (6) for perturbations in two scalar directions simultaneously. If prescribed functions satisfy \(f_{t,s}=h_K+tg+s h_K+o(|t|+|s|)\) uniformly, the same comparison of minimizers shows an expansion of the radial functions at every unique normal with remainder \(o(|t|+|s|)\) along any simultaneous sequence; the denominator uniform bound makes the quotient uniformly bounded, so dominated convergence gives the corresponding two-variable first-order expansion for mass. This avoids any implicit assumption of differentiability away from the initial body.

For any K with \(\mu_w(K)\ge v>0\), each h_K(u) is bounded below by a uniform r_v>0: K lies in the slab \(|\langle x,u\rangle|\le h_K(u)\), and the masses of slabs of width tending to zero tend uniformly to zero over unit directions u. Indeed if not, a sequence of directions converges along a subsequence to u; slab indicators converge to zero off the null hyperplane u⊥, contradicting dominated convergence by integrable w. Therefore \(r_vB_2^n\subset K\).

A sublevel of J_{p,\eta} under this volume restriction also has a uniform outer radius. If \(\pm R e\in K\) with R its outer radius, then \(h_K(u)\ge R|\langle u,e\rangle|\). Because η spans and is finite, the continuous function \(e\mapsto\int |\langle u,e\rangle|\,d\eta(u)\) has a strictly positive minimum over the sphere. Consequently for suitable \(\delta,c>0\) independent of e, \(\eta\{u:|\langle u,e\rangle|\ge\delta\}\ge c\). On this set the support tends uniformly to infinity as R→∞. On the rest of the sphere the uniform inner bound gives a constant lower bound for the integrand in (4). Thus J_{p,\eta} tends uniformly to infinity as R→∞, also for the logarithm at p=0.

There are feasible balls with mass v, since the strictly positive density gives a continuous strictly increasing mass function of the ball radius from zero to total mass. A minimizing sequence for (4) is consequently bounded between common concentric balls. By Blaschke selection it has a Hausdorff-convergent subsequence with limit in \(\mathcal K_e^n\). Support functions converge uniformly and mass converges by dominated convergence off the boundary of the limit convex body (a null set). Thus the minimum exists. It occurs at mass exactly v: if the mass were greater, scaling down slightly preserves feasibility and strictly decreases the objective, because all support functions are positive and each integrand strictly increasing.

Let K be a minimizer. For any even continuous g, perturb the support data to \(h_K+t g\) for both signs of small t, and choose a unique scalar \(a_t>0\) so that \(L_t=a_t[h_K+t g]\) has mass v. Such scaling is unique by positivity of w and nonempty interior, and \(a_t\to1\) by continuity. In fact \(a_t=1+O(|t|)\): prescribed data lie between \((1-C|t|)h_K\) and \((1+C|t|)h_K\), so the corresponding bodies do too by Wulff monotonicity; mass monotonicity sandwiches \(a_t\). The simultaneous expansion (6) applied to \(a_t(h_K+t g)\) now yields
\[
a_t=1-t\,\frac{\int g\,dS_{1,w}(K)}{\int h_K\,dS_{1,w}(K)}+o(t).
\]
The denominator is positive. The actual support of L_t is bounded above by the perturbed prescribed data, so its minimized J lies between \(J(K)\) and the integral of the increasing cost applied to \(a_t(h_K+t g)\). The upper integral agrees with \(J(K)\) at t=0 and is differentiable there. Since these bounds hold for both signs of t, its derivative is zero. Therefore
\[
\int h_K^{p-1}g\,d\eta
=\left(\int h_K^p\,d\eta\right)
 \frac{\int g\,dS_{1,w}(K)}{\int h_K\,dS_{1,w}(K)}.
\tag{7}
\]
At p=0 interpret \(h_K^{p-1}=h_K^{-1}\) and \(h_K^p=1\). All measures involved are even, so testing even continuous g is sufficient to identify them: symmetrize any continuous test. Equation (7) gives \(S_{p,w}(K)=c_K\eta\) with \(c_K=\int h_K\,dS_{1,w}(K)/\int h_K^p\,d\eta>0\), proving existence.

Conversely for every K, \(S_{p,w}(K)\) spans. Otherwise for some unit e it vanishes off e⊥. Since the weight \(h_K^{1-p}w\) is strictly positive on the boundary, this implies \(\int|\langle e,\nu_K(x)\rangle|d\mathcal H^{n-1}(x)=0\), whereas the Cauchy projection formula gives twice the positive (n−1)-volume of its orthogonal projection. Thus the stated spanning condition is necessary as well.

## 4. Full uniqueness and homeomorphism

Suppose K solves (2) and L is any different feasible body of mass at least v. By strictness in Section 2 the concave function \(G(t)=\log\mu_w(K_{t,p})\) has \(G(t)>G(0)\) for interior t (the other endpoint is at least as high). Its right derivative at zero is therefore strictly positive. The path has support-data derivative \(g=(h_L^p-h_K^p)/(p h_K^{p-1})\) for p>0, \(g=h_K(\log h_L-\log h_K)\) for p=0, so (6) and (2) give
\[
G'(0)=\frac{c_K}{v}\big(J_{p,\eta}(L)-J_{p,\eta}(K)\big)>0.
\]
Hence K is the unique global minimizer of the cost. In particular two solutions with the same normalized data are impossible; this argument does not assume the unknown proportionality constants in (2) are equal. It also demonstrates the exact normalized uniqueness mechanism, rather than mere uniqueness of one variationally selected solution.

For continuity of the forward map (3), Hausdorff convergence to a body containing the origin in its interior implies uniform convergence of radial and support functions and uniform upper/lower radius bounds. At almost every u, the radial normal of the limiting body is unique, and the nearby radial normals converge to it whenever defined, by compactness and the supporting-plane inequality. Intersect the full-measure normal sets for a countable convergent sequence and its limit. In radial variables (1) reads
\[
\int \psi\,dS_{p,w}(K)
=\int_{S^{n-1}}\psi(\alpha_K(u))h_K(\alpha_K(u))^{-p}
 \rho_K(u)^n w(\rho_K(u)u)\,du .
\tag{8}
\]
This follows from the Jacobian in (6) and \(h_K(\alpha_K(u))=\rho_K(u)\langle u,\alpha_K(u)\rangle\). Formula (8) gives weak convergence by dominated convergence on the common annulus and the positive support lower bound. Mass continuity has already been shown; the total curvature masses are positive, proving forward continuity.

For continuity of the inverse, normalize all η to probability. Let \(v_j\to v\) in the open mass interval, and \(\eta_j\to\eta\) weakly with η spanning. The strip lower radius bound is uniform using any fixed positive lower bound on v_j. Also
\(\int|\langle e,u\rangle|d\eta_j\) converges uniformly in e to the corresponding η integral, by compactness of the unit sphere and uniform Lipschitz dependence on e; hence the outer-radius coercivity constant is uniform. Compare each minimizer to a ball of mass v_j, whose radii remain uniformly bounded. This uniformly bounds the costs and thus the outer radii. Every subsequential Hausdorff limit solves the limiting normalized equation by (8) and mass convergence, and by uniqueness must equal the unique K solving it. This proves full convergence, hence continuity of the inverse. Both spaces are metrizable with the stated topologies. The same argument gives joint solution continuity in p on finite parameter intervals including zero, by the continuous convention \((h^p-1)/p\to\log h\) on compact positive support ranges. This proves (3).

## 5. The Gaussian dual phase: every q>n fails logarithmic normalized uniqueness

Set \(\alpha=q-n>0\), and consider boxes \(K(a)=\prod_{i=1}^n[-a_i,a_i]\) for positive half-widths a_i. Fix a small r>0 and first impose \(\prod a_i=r^n\). The weighted mass is positive and continuous. If a sequence of such boxes has unbounded half-widths, then some half-width tends to zero along a subsequence by the fixed product. Its mass is bounded by that of the corresponding thin slab, tending to zero. Thus a global maximum occurs at an interior positive vector a (a maximizing sequence cannot degenerate since the centered cube has positive mass).

The cube is not a maximum for r sufficiently small. To prove this, vary two coordinates by \(a_1=r e^t,a_2=r e^{-t}\) and fix the rest at r, preserving the product. With Q=[−1,1]^n, write
\[
R_t(x)=e^{2t}x_1^2+e^{-2t}x_2^2+\sum_{i\ge3}x_i^2,\quad
g(t)=\int_Q R_t(x)^{\alpha/2}\,dx.
\]
The exact mass along the path is
\[
 c_n r^q\int_Q R_t(x)^{\alpha/2}e^{-r^2R_t(x)/2}\,dx.
\]
At t=0 let \(R=|x|^2,\ A=x_1^2+x_2^2,\ D=x_1^2-x_2^2\). Differentiating twice gives
\[
g''(0)=\int_Q \left(2\alpha A R^{\alpha/2-1}+
          \alpha(\alpha-2)D^2R^{\alpha/2-2}\right)dx>0.
\tag{9}
\]
Indeed \(D^2\le A^2\le AR\). For \(\alpha\ge2\) the first term alone is positive a.e., and for \(0<\alpha<2\) the sum is bounded below by \(\alpha^2 A R^{\alpha/2-1}\), positive on a positive-measure set. The derivative is justified even at x=0: on a bounded t interval \(R_t\asymp |x|^2\), its first and second derivatives are O(|x|²), hence both differentiated power terms are O(|x|^\alpha), integrable, and likewise after multiplying the smooth Gaussian factor uniformly for 0<r≤1. Dominated convergence shows the second derivative of the weighted integral divided by \(c_n r^q\) tends to g''(0)>0 as r↓0. It has first derivative zero by exchange symmetry. Thus the cube is not a maximum. Every global maximizer is noncubic.

At an interior maximum under the smooth fixed-product constraint, apply Lagrange multipliers in log half-widths. Differentiation under the ordinary box face integrals (or direct Fubini) gives
\[
\frac{\partial}{\partial\log a_i}\mu_{w_q}(K(a))
  =S_{0,w_q}(K(a),\{e_i,-e_i\}).
\]
The constraint is \(\sum_i\log a_i=n\log r\), so all these pair masses are equal, and each individual sign mass is half of it by symmetry. They are strictly positive. Permuting two unequal half-widths yields a distinct box of identical weighted mass by radial symmetry and the identical full logarithmic curvature measure, uniform on the signed coordinate directions. This proves Theorem B, including equality of the unnormalized measures at the same mass. The specific measure may be atomic, which is allowed by the historical problem. The q>n counterexample is independent of any logarithmic Brunn–Minkowski theorem.

## 6. An additional explicit open interval of nonunique positive powers for every q>n

For a fixed p>0, impose instead \(\sum_i a_i^p=n r^p\). The closed half-width simplex is compact; degenerate boxes have zero weighted mass, so any maximizer has positive half-widths. Use the two-axis deformation above multiplied in all coordinates by
\[
b(t)=\left(\frac{n}{n-2+2\cosh(pt)}\right)^{1/p};
\qquad b(0)=1,\ b'(0)=0,\ b''(0)=-2p/n.
\]
This preserves the constraint. For the homogeneous mass (Gaussian factor omitted), the deformation gives factor \(b(t)^q g(t)\); its second derivative at zero is \(g''(0)-(2pq/n)g(0)\). Hence for the explicit positive threshold
\[
 p_*(q,n)=\frac{n\,g''(0)}{2q g(0)}>0
\]
with (9), every \(0<p<p_*\) gives a strictly positive second derivative. The small-r Gaussian perturbation preserves this sign by the same differentiation domination, since b(t) is smooth and bounded on compact t intervals. The cube is therefore not a maximizer. At a noncubic maximizer, Lagrange multipliers with variables a_i^p imply all \(S_{p,w_q}(K,\{e_i,-e_i\})\) are equal: \(\partial_{a_i^p}\mu= a_i^{1-p}\partial_{a_i}\mu/p\), exactly the pair curvature mass divided by p. Permuting unequal half-widths again preserves the entire measure and volume. This proves the additional positive-p failure range. Neither p_* optimality nor the full p>0 phase for q>n is claimed.

## 7. Related prior and precise scope

- Yibin Feng, Shengnan Hu, Lei Xu, *On the \(L_p\) Gaussian Minkowski problem*, arXiv:2211.10956v1, Theorem 1.1, p. 4, https://arxiv.org/pdf/2211.10956 ; actual JDE 363 (2023) 350–390. This is the historical normalized logarithmic existence theorem completed here by strict weighted uniqueness. Their unnormalized p>n smooth result and p≥1 large-volume uniqueness are prior, not replaced here.
- Yong Huang, Dongmeng Xi, Yiming Zhao, *The Minkowski problem in Gaussian probability space*, Adv. Math. 385 (2021), 107769, original problem and normalized existence, with unnormalized large-volume uniqueness via Ehrhard.
- Christos Saroglou, *More on logarithmic sums of convex bodies*, Mathematika (2016), arXiv:1409.4346, Theorem 3.1: nonstrict measure transfer.
- Ge Xiong, Kai-Wen Yang, *The uniqueness and non-uniqueness of solutions to the even dual Minkowski problem*, arXiv:2608.01912v1, https://arxiv.org/abs/2608.01912 : homogeneous q<n positive planar and q>n negative all-dimensional results, Lemma 3.3 logarithmic transfer. The nonhomogeneous Gaussian fixed-volume phase here is distinct, with a direct box construction.
- Xiaojuan Chen, Shengyu Tang, Sinan Wang, *\(L_p\) Brunn–Minkowski inequality for weighted dual quermassintegrals*, arXiv:2607.00567v1, nonhomogeneous radial positive-p inequalities; the logarithmic strict transfer of our earlier companion is explicitly extended here to fixed-volume normalized measure uniqueness, and q=n also covered.
- The recent Gaussian dual Minkowski literature includes *The even \(L_p\) Gaussian dual Minkowski problem*, arXiv:2412.13651 (normalized existence for positive p,q), and Fan–Ju–Liu, *Existence and uniqueness of solutions to the even \(L_p\) Gaussian dual Minkowski problem*, JDE 464 (2026), DOI 10.1016/j.jde.2026.114191, Theorem 1 (smooth existence for p≥0, q>0 and restricted isotropic uniqueness; not arbitrary fixed-volume normalized uniqueness). See also *Existence of solutions to the Gaussian dual Minkowski problem*, JDE 416 (2025), 268–298, DOI 10.1016/j.jde.2024.09.050, Section 4, which notes the two-radius unnormalized nonuniqueness for q>0. These are directly relevant existence and regularity antecedents.
- Directly used classical tools: Blaschke selection, Wulff monotonicity, polar/radial area formula, least regular first variation (reconstructed here), one-dimensional Prékopa–Leindler monotone transport, and compactness of spanning spherical data.

The new statements are conditional strict weighted logBM consequences in the specified classes, a complete homeomorphism theorem for normalized data, and an unconditional explicit sharp logarithmic Gaussian dual nonuniqueness phase at q>n. The source problem is the normalized one; the unnormalized problem at p<1 and the negative-p problem are not claimed resolved.

## 8. Smooth positive-data nonuniqueness at fixed weighted mass

This is an unconditional strengthening of the q>n counterexamples in Sections 5–6 above. It uses the elementary box maximization, compact existence and variation arguments above, but not its conditional strict log-Brunn–Minkowski inequality. All data below can be taken smooth and strictly positive, and all solutions smooth and uniformly convex.

Fix n≥2, q>n and either p=0 or \(0<p<p_*(q,n)\), where
\[
p_*(q,n)=\frac{n\,g''(0)}{2qg(0)}>0,\quad
g(t)=\int_{[-1,1]^n}(e^{2t}x_1^2+e^{-2t}x_2^2+\sum_{i\ge3}x_i^2)^{(q-n)/2}dx
\]
is the explicit positive threshold from Section 6. Let \(w_q=c_n |x|^{q-n}e^{-|x|^2/2}\). For r>0 sufficiently small, maximize the weighted mass of the origin-symmetric coordinate boxes \(\prod[-a_i,a_i]\) over \(\prod a_i=r^n\) when p=0, or \(\sum a_i^p=n r^p\) when p>0. The parent proof shows that the maximum v is positive, attained at interior half-widths, and no cube is a maximizer. The cube exclusion is from the exact positive second derivative of the mass at the cube under the indicated constraints. Fix such r and v.

Let \(\eta_0=(2n)^{-1}\sum_{i=1}^n(\delta_{e_i}+\delta_{-e_i})\) be the even uniform coordinate-atom probability. On arbitrary origin-symmetric convex K, the variational objective of Theorem A is
\[
J_{p,\eta_0}(K)=
\begin{cases}
 (1/n)\sum_i(a_i^p-1)/p,&p>0,\\
 (1/n)\sum_i\log a_i,&p=0,
\end{cases}
\quad a_i=h_K(e_i).
\]
Consider its global minimum over weighted mass at least v. We claim the minimum is attained precisely by the maximizing noncubic boxes in the preceding constrained box problem. Indeed K is contained in its coordinate bounding box \(B_K=\prod[-a_i,a_i]\). If the cost of K were strictly below the fixed box-constraint cost, then the box half-width product or p-sum would be strictly smaller than the prescribed value. Homothetically enlarge the box to achieve that prescribed value. Its weighted mass would become strictly larger than \(\mu_{w_q}(B_K)\ge v\) by positivity of w away from zero, contradicting the definition of v as the maximum at fixed constraint. Thus every feasible cost is at least the box-constraint cost, and maximizing boxes attain it. If equality in cost holds, \(B_K\) meets the box constraint and thus has mass at most v, whereas K has mass at least v. Equality forces \(K=B_K\) by positivity of the density and convex-body containment. It follows that every minimizer for this atomic datum is a noncubic maximizing coordinate box. In particular no minimizer is invariant under every permutation of the coordinate axes.

Choose smooth strictly positive probability densities \(\eta_j\) on the sphere converging weakly to \(\eta_0\), invariant under every signed permutation of the coordinate axes. For a concrete choice, convolve each coordinate atom with the spherical heat kernel at time tending to zero and average; the heat kernel is strictly positive, smooth, rotation equivariant and is an approximate identity. Alternatively use identical small smooth zonal bumps about each atom plus a positive uniform component tending to zero. These data are even and spanning.

For each j, the elementary compact constrained minimization proof for \(J_{p,\eta_j}\) at weighted volume at least v gives an origin-symmetric minimizer K_j with mass exactly v. That proof used only positivity, continuity off the origin and integrability of the physical density and spanning data, so applies also for q>n and is unconditional. The two-sided support variation proof gives
\[
 S_{p,w_q}(K_j,\cdot)=c_j\eta_j,\qquad c_j>0.
\]
All such minimizers, uniformly in j large, lie between two fixed centered balls. The inner bound follows from fixed positive mass and uniform slab mass decay. The outer bound follows from the uniform spanning coercivity, because \(\eta_j\to\eta_0\), and comparing the costs to any fixed maximizing box at mass v. Thus every subsequential choice of minimizers has a Hausdorff-convergent subsequence. Any limit K is a minimizer for the atomic datum: the mass and the support costs converge, and for every fixed feasible comparison L,
\[
 J_{p,\eta_j}(K_j)\le J_{p,\eta_j}(L).
\]
Pass to the limit using uniform support convergence on the common annulus and weak convergence of measures. Hence all limits are noncubic maximizing boxes.

There cannot be arbitrarily large j for which some minimizer is invariant under all coordinate permutations. Such a sequence would have a convergent subsequence of invariant bodies, with invariant limit. But an invariant coordinate box has equal half-widths, contradicting the established noncubic characterization of all limit minimizers. Therefore for every sufficiently large j, choose a minimizer K_j and a coordinate permutation P with \(P K_j\ne K_j\). By invariance of w_q and η_j, P K_j is another minimizer, has precisely the same weighted mass v, and its curvature measure is the pushforward of that of K_j. Since η_j is invariant, it has exactly the same curvature measure \(c_j\eta_j\), with the identical constant. Both bodies are origin-symmetric. This produces distinct solutions for a smooth strictly positive even datum; the equality holds for their complete unnormalized measures at the same prescribed weighted mass, not just for their normalization.

### Smoothness of the two bodies

Here is a direct reduction to an actual published regularity theorem so that no separate Gaussian-dual regularity conjecture is needed. Let \(\gamma\) be standard Gaussian density, and suppose K is any one of the just-constructed weak solutions, with \(S_{p,w_q}(K)=c_j f_j(u)du\), smooth \(f_j>0\). On its boundary the ratio \(w_q/\gamma=|x|^{q-n}\) is bounded above and below by positive constants because K lies between two fixed centered balls. Therefore its ordinary Gaussian \(L_p\) surface-area measure \(S_{p,\gamma}(K)\) has a density bounded above and below by positive constants against spherical area: this follows immediately by comparing both boundary measures before normal pushforward. Feng–Hu–Xu, *On the \(L_p\) Gaussian Minkowski problem*, arXiv:2211.10956v1, Theorem 3.1(i), actual pp. 15–17, https://arxiv.org/pdf/2211.10956 , applies to any \(K\in\mathcal K_o^n\) with bounded positive \(L_p\) Gaussian density. It yields \(C^1\) strictly convex boundary and \(C^1\) support function away from zero. In particular the point with outer normal u is unique and equal to \(x(u)=h_K(u)u+\nabla_S h_K(u)\), continuous on the sphere.

Now the ordinary Gaussian \(L_p\) surface-area density is exactly \(c_j f_j(u)|x(u)|^{n-q}\), a positive continuous function. Apply their Theorem 3.1(ii) to obtain \(h_K\in C^{1,\gamma}\) for every \(0<\gamma<1\). This density is then \(C^\gamma\), since x(u) stays in a compact annulus and f_j is smooth. Apply Theorem 3.1(iii) to obtain \(h_K\in C^{2,\gamma}\). The Monge–Ampère equation
\[
\det(\nabla_S^2 h_K+h_K I)=\frac{c_j f_j(u)}{h_K(u)^{1-p}w_q(x(u))}
\]
holds in the classical sense by the regularity and the weak surface measure identity. The right side is strictly positive continuous, so the positive semidefinite curvature matrix \(\nabla^2_S h_K+h_K I\) has determinant bounded below away from zero; its entries bounded on the sphere imply it is uniformly positive definite. The now uniformly elliptic smooth equation bootstraps by the standard differentiated Schauder theory to \(C^\infty\) (use sphere charts and the smooth positive factors, first the \(C^{2,\gamma}\) bounds and then regularity for the linearized equation). Thus K and its permuted partner are smooth uniformly convex hypersurfaces.

This completes the sharp failure of universal normalized logarithmic Gaussian dual uniqueness for every q>n even for smooth positive data and smooth uniformly convex solutions. The same refinement applies to the explicitly established positive-p interval \(0<p<p_*(q,n)\). These counterexamples do not rely on the positive q≤n conditional theorem. Prior literature already observes the trivial two-radius centered-ball nonuniqueness without fixed mass for q>0; our examples are different, preserve the mass exactly, and are distinct in fixed coordinates (the paired shapes are related by a permutation symmetry of the prescribed datum, but are distinct bodies as solutions of the same equation). In particular their equality is not the removed scaling freedom. The p=0 fixed-volume threshold is the main scope.
