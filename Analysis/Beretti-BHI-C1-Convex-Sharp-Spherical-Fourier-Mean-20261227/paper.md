# Sharp perimeter constant in the pointwise spherical Fourier mean: all C¹ convex bodies, ball equality, and a nonconvex obstruction
Private mathematical candidate, 27 December 2026. Independent audits and provisional prior checks required. No public edits.

## Source question and prior distinctions

Thomas Beretti, *The Fourier transform of planar convex bodies and discrepancy over intervals of rotations*, arXiv:2408.15412v3, 1 July 2025, Adv. Math. 503 (2026), 111220, DOI10.1016/j.aim.2026.111220. Direct https://arxiv.org/pdf/2408.15412, §3 Lemma 3.9 §3, after Lemma 3.9, establishes a planar spherical bound whose constant depends on portions of the perimeter and notes immediately afterwards that analogous decay in arbitrary dimensions and further classes was proved by Brandolini–Hofmann–Iosevich; it raises the possible role of perimeter in a best constant. Here we prove an exact universal sharp constant in every dimension for the full C¹ convex class, including flat parts and zero curvature, and determine equality of the asymptotic upper bound. We do not close the arbitrary nonsmooth convex-body case. We also show that a uniform bound by a dimension-dependent multiple of perimeter cannot hold across all bounded smooth open sets without convexity, thus differentiating two possible scopes of the source's broader comment. The source does not state a formal universally quantified nonconvex conjecture, and we do not claim to refute a formal theorem.

Principal prior: Luca Brandolini, Steve Hofmann, Alex Iosevich, *Sharp rate of average decay of the Fourier transform of a bounded set*, arXiv:math/0303188, GAFA 13 (2003) 671–680. Direct https://arxiv.org/pdf/math/0303188, Theorems 1.1–1.2, proves \(O_K(R^{-d-1})\) in spherical square average for arbitrary convex bodies and bounded sets with C^{1,1/2} boundary. Their proof uses the secant property, singular-direction angular integration by parts, and nonsingular-direction finite differences over rotated graph charts, §1–2 Eq2.1–2.8. We explicitly use and refine these mechanisms: exact tangent-plane limit on singular caps rather than only a bound, and continuous normal plus convex BV estimates to obtain a little-o nonsingular contribution. No claim of first spherical decay exponent, first secant method, or first asymptotic via stationary phase. Recent arXiv:2611.04426 *Sharp decay of the spherical averages of the Fourier transform of open sets* improves the nonconvex regularity threshold to C^{1,1/4}; it is concerned with whether an individual-set rate holds, not an exact universal perimeter factor. Our annular obstruction is compatible with all these results. Classical radial Bessel transform of the ball and Minkowski area-measure uniqueness are also used as prior.

Beretti–Gennaioli arXiv:2407.13347v2 Theorem1.2 and Cor1.3–1.4 establish exact integrated high-frequency energy for BV. The project's Dec25 global directional spectral measure theorem (public commit c0c8bfcff30abe8c96eb98b5f464b5849b88bda3) and our separate phase-space companion refine such radial integration. None of these integrated identities alone controls a pointwise spherical limsup. The present proof addresses that genuinely separate question.

## 1. Statement

Use the convention \(\widehat f(\xi)=\int e^{-2\pi i x\cdot\xi}f(x)\,dx\), and use unnormalized spherical surface measure dσ on S^{d−1}. Let d≥2, K a convex body with nonempty interior and C¹ boundary, and P(K)=H^{d−1}(∂K). Put
\[
 E_K(R)=\int_{S^{d-1}}|\widehat{1_K}(R\omega)|^2\,d\sigma(\omega).
\]
**Theorem 1.**
\[
 \limsup_{R\to\infty} R^{d+1}E_K(R)\ \le\ \frac{P(K)}{\pi^2}. \tag{1}
\]
Equality holds if and only if K is a Euclidean ball (up to translation). Convexity and C¹ suffice; curvature existence, strict convexity and positive Gaussian curvature are not assumed. The ball gives the best possible numerical coefficient.

More locally, put \(S_K(\psi)=\int_{\partial K}\psi(n(x))\,d\sigma_K(x)\), the surface-area measure of K against angular test ψ, with outer unit normal n. Write \(S_K^-(\psi)=S_K(\psi(-\cdot))\). For a smooth nonnegative test ψ supported in a sufficiently small spherical cap, one has
\[
 \limsup_R R^{d+1}\int\psi(\omega)|\widehat{1_K}(R\omega)|^2d\sigma(\omega)
 \le\frac1{4\pi^2}\left(\sqrt{S_K(\psi)}
                      +\sqrt{S_K^-(\psi)}\right)^2. \tag{2}
\]
No pointwise limit is asserted in general, even for the ball.

**Theorem 2 (nonconvex obstruction).** For every d≥2 and every M>0 there exists a bounded open set E with smooth boundary, a finite union of concentric annuli, such that
\[
 \limsup_R R^{d+1} E_E(R)> M\,P(E).
\]
Each individual E has the BHI decay rate, but there is no uniform dimensional perimeter-only coefficient over all smooth bounded open sets. These examples may be disconnected; the statement of obstruction makes no claim of connectedness. The open-set formulation is consistent with BHI's explicitly stated Theorem1.2; if a source uses "domain" only for connected sets, this last obstruction must not be advertised as a connected-domain counterexample.

## 2. Divergence and angular decomposition

By the divergence theorem on C¹ K,
\[
 \widehat{1_K}(R\omega)
 =-\frac{1}{2\pi iR}F_R(\omega),\qquad
 F_R(\omega)=\int_{\partial K} e^{-2\pi iR\omega\cdot x}
                           (\omega\cdot n(x))\,d\sigma_K(x). \tag{3}
\]
Fix a nonnegative smooth ψ with support in a cap about e of sufficiently small angular aperture, say less than 1/20. Choose smooth χ_+ on the sphere, equal to one on a neighborhood of the support of ψ, supported in a cap about e of aperture less than 1/10. Let χ_-(n)=χ_+(-n); the supports are disjoint. Allow χ+ between zero and one. Define
\[
 F_{\pm,R}(\omega)=\int_{\partial K}
       e^{-2\pi iR\omega\cdot x}\chi_\pm(n(x))
                  (\omega\cdot n(x))\,d\sigma_K(x).
\]
The residual has amplitude cutoff \(1-\chi_+(n)-\chi_-(n)\). For ω on supp ψ every point in the residual support has normal bounded a positive angular distance away from both ω and -ω. Section 3 proves that this residual has \(L^2(\psi d\sigma)\) norm \(o(R^{-(d-1)/2})\). Section 4 proves the exact limits
\[
 R^{d-1}\int\psi|F_{+,R}|^2d\sigma\to S_K(\psi),\qquad
 R^{d-1}\int\psi|F_{-,R}|^2d\sigma\to S_K^-(\psi). \tag{4}
\]
Together these establish (2) by the L² triangle inequality and the normalization (3). They also justify that, if the mixed term of the two cap integrals vanishes on this scale, the exact local limit for R^{d+1}E is \([S_K(\psi)+S_K^-(\psi)]/(4\pi^2)\).

## 3. Off-normal contribution is little-o for C¹ convex surfaces

This is the BHI nonsingular finite-difference argument with the crucial strengthening from their bounded-gradient estimate to a uniformly continuous normal.

Consider any continuous cutoff of the normal that is smooth as a function of the normal vector, multiplied by a smooth spatial cutoff, whose joint support with an angular cutoff is separated from both stationary normal directions by a fixed positive angle. Cover this compact set of pairs (x,ω) by finitely many small product neighborhoods (spatial patches where the normal is close to n0, angular patches close to ω0). One can choose finite smooth angular partitions first, then finite smooth spatial partitions on their residual supports, using the positive separation and compactness. Normal cutoffs evaluated at n(x) remain continuous and BV in the local graph coordinates. We prove little-o on each patch and then combine finitely many by triangle inequality.

Fix a pair n0,ω0 that is not parallel/antiparallel. Let H=span(n0,ω0), a two-plane. Write nearby ω in coordinates
\[
 \omega=A(\tau)e_\theta+\tau,\quad
 \tau\in H^\perp,\quad A(\tau)=\sqrt{1-|\tau|^2},
\]
where e_θ is a unit vector in H near ω0, θ an angle in a fixed small interval. Let p_θ∈H perpendicular to e_θ with orientation chosen so n0·p_θ>0. For small neighborhoods, n(x)·p_θ≥c>0 uniformly in x and θ. Reduce angular patch if needed so |τ|≤1/2. Spherical Jacobian is bounded uniformly in these local coordinates (d=2 has no τ variable).

The associated boundary patch is a graph along p_θ over p_θ^\perp, in the form
\[
 x=u e_\theta+y+f_\theta(u,y)p_\theta,\qquad y\in H^\perp .
\]
It lies on the upper boundary of the orthogonal projection of K along p_θ, since its normal has positive p_θ-component. Convexity implies f_θ concave on that convex projected domain. The graph is locally C¹ because of the uniformly transverse normal. On the compact support of the spatial cutoff and θ interval its graph projection lies a uniform positive distance inside the projected domain: transversality gives local graph neighborhoods, and compactness plus continuity of the orthogonal projected convex bodies gives this uniform margin. Equivalently, one can work with a smaller fixed spatial patch inside a graph chart valid uniformly for all θ in a sufficiently small closed interval. The graphs on a collar of the support have uniformly bounded slopes and inverse chart Lipschitz constants, since supporting inequalities at two cap points with normals positively transverse bound secant slope in those coordinates.

We need the following uniform amplitude facts. For a convex or concave locally Lipschitz graph, its gradient is BV on compact interior subdomains. In the uniform projection coordinates here this BV bound is uniform in θ. For example, the convex/concave height is bounded by the fixed diameter on its projected domain, and on any compact subset a fixed distance from the boundary the gradient is uniformly bounded by the bound on the height divided by that distance. Mollify in the projected interior; convexity gives positive-semidefinite Hessian for either f or -f, so total Hessian variation on the relevant compact subset is controlled by its trace integrated against a cutoff with derivative uniformly bounded using the uniform margin. Integration by parts bounds the latter by the uniform gradient and cutoff-volume. Passing to limits gives the claimed BV bound. Graph normal and Jacobian, particularly the vector \(n\,d\sigma_K=(p_\theta-(\partial_u f)e_\theta-\nabla_y f)\,du\,dy\) with the correct orientation, are smooth functions of the bounded gradient. The cutoffs evaluated on the graph (spatial smooth and normal smooth functions) thus give amplitudes \(b_\theta(u,y)\) with uniformly bounded BV norms after extension by zero outside a common compact support. No jump is created at the projected chart boundary because the spatial cutoff is supported a uniform margin inside it. Furthermore these amplitudes have a common continuity modulus: n is uniformly continuous on compact C¹ boundary, transverse graph inverse maps are uniformly Lipschitz on the relevant neighborhoods, and all functional compositions are uniformly continuous on the bounded range. Outside the support the cutoffs vanish continuously; uniform modulus persists across it. Thus
\[
 \|\Delta_h b_\theta\|_1\le C|h|,\qquad
 \|\Delta_h b_\theta\|_\infty=o(1)\quad(h\to0),
\]
uniformly in θ for translation in the u-coordinate. Consequently
\[
 \|\Delta_h b_\theta\|_2=o(|h|^{1/2}). \tag{5}
\]
These estimates are exactly the enhancement of BHI Eq2.7–2.8 supplied by a continuous normal. They do not require the derivative of the normal to be bounded or continuous.

Because ω·p_θ=0, the phase on the graph is particularly simple:
\[
 \omega\cdot x=A(\tau)u+\tau\cdot y.
\]
The amplitude of (3) is linear in ω (normal-dot-frequency); split it into d components, each a b_θ as above times a bounded angular scalar, and use the triangle inequality. For such a component write
\[
 I_R(\theta,\tau)=\iint e^{-2\pi iR(A(\tau)u+\tau\cdot y)}
                                 b_\theta(u,y)\,du\,dy.
\]
Take h=1/(4R). Discrete integration by parts in u replaces b by either signed Δ_h b, at the price of the multiplier \((e^{\pm2\pi iR A(\tau)h}-1)^{-1}\), uniformly bounded because A is bounded below by √3/2 and Rh=1/4. This choice of h uses the 2π Fourier convention. Minkowski in u, and Plancherel in y for each fixed u, give
\[
 \begin{split}
 \|I_R(\theta,\cdot)\|_{L^2(\tau\ {\rm patch})}
 &\le C\int \left(\int_{\tau\ {\rm patch}}
          |\mathcal F_y(\Delta_h b_\theta(u,\cdot))(R\tau)|^2\,d\tau
                  \right)^{1/2}\,du\\
 &\le C R^{-(d-2)/2}\int \|\Delta_h b_\theta(u,\cdot)\|_{L^2(dy)}\,du\\
 &\le C'R^{-(d-2)/2}\|\Delta_h b_\theta\|_{L^2(du\,dy)}
 =o(R^{-(d-1)/2}).
 \end{split}
\]
The u integration is over a fixed interval because of support; Cauchy–Schwarz gives its last norm bound. For d=2 the y variable is absent and the same argument is simply the L¹ difference bound on the fixed interval via Cauchy–Schwarz. Uniformity permits integration in θ. This proves the required residual estimate in any dimension on the finite collection of patches. It rigorously avoids using smooth integration by parts on a C¹ surface.

## 4. Exact same-cap energy by tangent-plane scaling

We prove the first limit of (4); the second is its opposite-normal analogue. On the support of χ_+(n), the surface normals are close to e. Convexity yields the secant property for any x,y both in this support: if v=y−x, then n(x)·v≤0 and n(y)·v≥0 by supporting inequalities; since both normals make small angle with e, \(|v\cdot e|\le c_0|P_{e^\perp}v|\) for a small c0. Hence chords make uniformly small angle with e^\perp. The boundary points are all on the upper graph \(X(p)=p+f(p)e\) above the projection plane e^\perp; its normal is transverse, f is C¹ on a neighborhood of the compact projected support, and slopes are uniformly bounded there. Put \(J(p)=\sqrt{1+|\nabla f(p)|^2}\), so dσ_K=J dp.

Squaring the integral gives a double boundary integral with kernel
\[
 L_R(x,y)=\int_{S^{d-1}}\psi(\omega)(\omega\cdot n(x))(\omega\cdot n(y))
                         e^{2\pi iR\omega\cdot(y-x)}\,d\sigma(\omega).
\]
For x,y in cap support and ω in supp ψ, the tangential projection of y−x on \(\omega^\perp\) has norm at least c|y−x| by the secant property. Smooth angular integration by parts therefore gives, for each integer N,
\[
 |L_R(x,y)|\le C_N(1+R|x-y|)^{-N}. \tag{6}
\]
All angular derivatives fall only on smooth angular functions and fixed-in-ω unit normal factors, uniformly bounded; the constant is independent of x,y,R. This is precisely the BHI singular-direction kernel, now retained to compute its limit.

In graph coordinates, multiply the squared integral by R^{d−1}, then substitute q=p+v/R for the y projection. The integrand contains χ_+(n(X(p)))χ_+(n(X(q))), J(p)J(q), and L_R(X(p),X(q)). Extend support cutoff by zero in coordinates outside the graph-support neighborhood. Equation (6) bounds it by \(C(1+|v|)^{-N}\) on a bounded set of p, since |X(p)−X(q)|≥|p−q|. Take N>d−1. This is integrable and independent of R. For each p with nonzero cutoff, differentiability of the C¹ graph gives
\[
 R(X(p+v/R)-X(p))\to v+(\nabla f(p)\cdot v)e
\]
and n,J converge to their values at p. At zero cutoff p the integrand is identically zero. Dominated convergence yields the tangent-plane integral (at fixed p)
\[
 \chi_+(n)^2 J(p)\int_{T_x\partial K}
       \int_{S^{d-1}}\psi(\omega)(\omega\cdot n)^2
                       e^{2\pi i\omega\cdot w}\,d\sigma(\omega)\,dw,
\]
where one of the graph Jacobians converts dv to tangent-plane Lebesgue dw, and the remaining J(p)dp is dσ_K(x). The integrated kernel in w decays rapidly by the same angular property. Evaluate it by using \(\zeta=P_{n^\perp}\omega\) on the cap containing e and n. This is a one-to-one smooth parametrization on the positive hemisphere relative to n; dσ= dζ/(\omega·n), and the projected support is compactly inside that hemisphere. Fourier inversion on the tangent plane gives its value at ζ=0, namely \(\psi(n)(n\cdot n)^2/(n\cdot n)=\psi(n)\). If n is outside supp ψ the value is simply zero. Therefore the limit is
\[
 \int_{\partial K}\chi_+(n(x))^2\psi(n(x))\,d\sigma_K(x)=S_K(\psi)
\]
by χ_+=1 on supp ψ. For χ_- the relevant sphere branch relative to n is the negative hemisphere, whose Jacobian uses |\omega·n| and gives \(\psi(-n)\). This proves (4) exactly. Degenerate stationary points, flat patches, and non-strictly convex bodies cause no difficulty because the diagonal blowup uses only the tangent plane, not curvature or uniqueness of the maximizing point of a given normal.

## 5. Global sharp bound and rigidity

Take a finite smooth nonnegative angular partition of unity by small caps. Apply (2) to each weight, then use \((\sqrt A+\sqrt B)^2\le2(A+B)\). Summing yields (1) since both S_K and its reflection have mass P(K).

For a ball of radius r, the radial transform is
\[
 \widehat{1_{B_r}}(R\omega)=r^{d/2} R^{-d/2}J_{d/2}(2\pi r R).
\]
The standard fixed-order Bessel asymptotic (e.g. DLMF10.17) implies
\[
 R^{(d+1)/2}\widehat{1_{B_r}}(R\omega)
 =\frac{r^{(d-1)/2}}{\pi}
      \cos(2\pi rR-(d+1)\pi/4)+O_r(R^{-1}).
\]
Thus the limsup in (1) equals \(\sigma(S^{d-1})r^{d-1}/\pi^2=P(B_r)/\pi^2\). Translation affects only phase, not magnitude. The normalized quantity has oscillations, not necessarily a limit.

We show all equality cases, even without positive curvature. First suppose S_K differs from its reflection as finite Borel measures. By testing smooth functions and partitioning into small caps one can find a smooth nonnegative ψ≤1 supported in one small angular cap with S_K(ψ)≠S_K^-(ψ). Write 1=ψ+(1−ψ) and partition the latter into small cap weights. For the ψ contribution the inequality \((\sqrt A+\sqrt B)^2<2(A+B)\) is strict, a fixed positive gap; for all other terms use the ordinary bound. Hence the global limsup is strictly less than P(K)/π². Equality therefore requires S_K=S_K^-. But S_{−K} is the reflected area measure, and by classical Minkowski uniqueness for full-dimensional convex bodies (same area measure implies translates), K is centrally symmetric up to translation. Translate its symmetry center to zero.

Now let K=-K be such a centered body and suppose it is not a ball. Its support function h on the sphere is Lipschitz and nonconstant. Consequently there is a direction ω0 where it is differentiable and its spherical gradient is nonzero: if the weak gradient vanished a.e., local chart Sobolev theory on the connected sphere would force a Lipschitz function to be constant. The homogeneous support function is then differentiable at ω0 in R^d, so the supporting face in this direction is a singleton {p}; this follows, for example, from the subdifferential of a support function being its exposed face. Its gradient is \(p=h(\omega_0)\omega_0+\nabla_S h(\omega_0)\), hence p is not parallel to ω0. The opposite supporting face is {-p} by central symmetry.

Choose an angular patch U about ω0 sufficiently small that any boundary points x with normal near U and y with normal near -U are close to p and -p respectively, and \(P_{\omega^\perp}(x-y)\) has norm bounded below by a positive constant for every ω in U. The first condition follows from compactness and the uniqueness of the two support points: otherwise a sequence of normal directions converging to ω0 and corresponding support points away from p has a convergent subsequence contradicting uniqueness. The second follows from 2p being nonparallel to ω0 and continuity; choose the widened cap cutoff supports in these neighborhoods. Pick smooth ψ≥0 supported in U, not identically zero, less than or equal to one. Its two cap integrals then have negligible mixed product:
\[
 R^{d-1}\int\psi F_{+,R}\overline{F_{-,R}}\,d\sigma\longrightarrow0 .
\]
Indeed after expanding as a double boundary integral its angular phase is now uniformly nonstationary for every x,y in the opposed caps, so the same repeated angular integration by parts as in (6) gives O_N(R^{-N}) uniformly, and the boundary area finite suffices. Thus the actual limit for the ψ contribution after normalization by R^{d+1} is \([S_K(\psi)+S_K^-(\psi)]/(4\pi^2)\), not merely the factor-two larger upper bound. This is a strictly positive deficit from the global sharp bound: continuous outer unit normal of a C¹ convex body maps onto the sphere (every supporting direction has a supporting point whose unique normal equals that direction); the inverse of any nonempty open set of directions is a nonempty relatively open boundary patch, of positive surface measure. Since ψ is positive on such an open set, S_K(ψ)>0. Partition 1−ψ as before and obtain strict inequality for every centered symmetric nonball. Hence all equality cases of (1) in the C¹ class are exactly balls.

This argument deliberately does not assert unique ball among nonsmooth convex bodies, where open sets of normal directions need not carry positive surface-area mass.

## 6. Smooth nonconvex obstruction by coherent concentric boundary shells

Let m≥1 and take 2m radii \(r_j=r_*+jc\), j=1,…,2m, with c=1/(4m), \(r_*=\sqrt2\). All lie in [1,2], separated and positive; r_*/c is irrational. Put
\[
 E=\bigcup_{k=1}^{m}
       \{x:r_{2k-1}<|x|<r_{2k}\}.
\]
This bounded open set has smooth spherical boundary components, with
\[
 P(E)=\sigma(S^{d-1})\sum_{j=1}^{2m} r_j^{d-1}.
\]
Its Fourier transform is the alternating signed sum of ball transforms, positive sign for even j and negative sign for odd j. Consequently, uniformly in ω as R→∞ for fixed finite m,
\[
 R^{(d+1)/2}\widehat{1_E}(R\omega)
 =\frac1\pi\sum_{j=1}^{2m}(-1)^j r_j^{(d-1)/2}
          \cos(2\pi Rr_j-(d+1)\pi/4)+O_{m,d}(R^{-1}).
\]
Choose \(R_n=(n+\tfrac12)/c\). Then \(2\pi R_n r_j=2\pi R_n r_*+j\pi\) modulo 2π, so all signed cosine factors equal \(\cos(2\pi(n+\tfrac12)r_*/c-(d+1)\pi/4)\). Irrationality yields an infinite subsequence tending to cosine one by elementary density of irrational rotations. Therefore
\[
 \limsup_R R^{d+1}E_E(R)=
 \frac{\sigma(S^{d-1})}{\pi^2}
       \left(\sum_{j=1}^{2m}r_j^{(d-1)/2}\right)^2 .
\]
The upper direction is just triangle inequality on the finite leading cosine sum. Dividing by perimeter gives a ratio at least \(2m/(\pi^2\,2^{d-1})\) since all radii belong to [1,2]. This tends to infinity with m. Each fixed open set is smooth, with no limiting roughness of its own; the failure is uniform perimeter dependence across the nonconvex class. It does not conflict with an individual-set constant in BHI or newer regularity results.

## 7. Priority and audit checklist

- Direct current primary source arXiv2408.15412v3 Lemma3.9 p8 confirmed, and direct BHI math/0303188 Thm1.1–1.2, detailed secant and finite-difference proof confirmed. The exact BHI order is not our contribution; the proof here explicitly uses BHI's mechanism and adds exact singular-cap asymptotics plus C¹-convex little-o refinement.
- Direct source author Beretti's other BV paper and Dec25 internal directional global spectral measure are credited as different radial-integral results. Anisotropic exact phase-space companion is separate; no duplicate global theorem counted.
- Conventional searches with spherical average, sharp perimeter exact constant, smooth convex Fourier energy, shell interference and exact source ID returned the original source, prior BHI and recent 2611.04426 regularity improvement, not the stated C¹ sharp coefficient or equality theorem. Existing conventional stationary phase literature covers positive-curvature amplitudes; no claim to invent that special case. Current project exact 2408.15412 and title variants had no matches when starting. Priority provisional, not settled by a negative search. Further specialist gate and exact current repo check requested before release.
- Review critical points: uniform rotated graph chart, gradient BV and continuity modulus; d=2 transverse-dimension zero; choice h=1/(4R) correct with 2π Fourier; same-cap tangent scaling, kernel nonstationarity and projection Jacobian; strict global equality from asymmetric area measures or off-diagonal nonparallel support chord, C¹ normal mass positivity; shell Bessel phases and disconnected-open-set scope.
