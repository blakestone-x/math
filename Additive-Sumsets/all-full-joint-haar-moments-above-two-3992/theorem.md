# Joint Haar moments strictly above two for seven or more marks

**Theorem.** For each fixed $d\ge5$ (at least seven marks), the limiting model with ordered uniform weights and an independent Haar lattice satisfies $\Pr(G>N)\ll_d N^{-2-c_d}$ for some $c_d>0$. Thus averaging over all near collisions still gives finite second moment and a nonempty interval above two. The exact cutoff remains unknown for d>=5; the conditional and joint six-mark cutoff is exactly 2 by 3912/3916/3929. No arithmetic moment convergence assertion.

Inputs: the [protected-pivot chart proof of joint moments below two](../all-fixed-mark-haar-moments-below-two-3987/theorem.md), and the [separated-weight high-count shell proof](../fixed-weight-haar-moments-above-two-3991/theorem.md). We establish (i) an integrable-in-a-power angular weight coefficient giving a localized bad-weight tail at exponent two, and (ii) polynomial separated-window constants. Combining yields the result.

## 1. The terminal angular determinant costs a power strictly smaller than one

Take any fixed chart (i,t), sign split, protected pivots, and finite removal/triple sequence from 3987. Put n=d−1, r=d−2, p=n/r<2. As there, W denotes the supported-space direct sum, of dimension r, and U the span of the r selected coordinate forms. The selected strip count in a shortest-dual shell R is bounded by
\[
 C \min(R^d,R^{d/n}K_0 A_0\kappa^{-1} B),
\quad K_0=\prod_J\max(1,c_J^{-r/n}),
\]
where A_0 is the product of r distinct flag-coordinate absolute reciprocals to power r/n, \(\kappa=\|P_{U^\perp}\nu\|\), and the conditional shape tail P(B>x|W_{\rm marks},ν,u)<<x^-p is uniform, by 3987. The full selected row-volume has fixed lower bound because the retained four columns include a robust pair. After passage from the spherical ν to standard Gaussian g by independent restriction of radius to [1,2], the first r flag coordinates x are independent standard normals in W. Conditional on x, \(P_{U^\perp}g\) is a deterministic shift of a 2D centered Gaussian with covariance axes \(\sigma_1\ge\sigma_2>0\), the singular values of \(P_{U^\perp}|_{W^\perp}\). Their product \(\Delta\) equals \(|\det(P_U|_W)|\) by complementary orthogonal minors, and is bounded below by a dimensional constant times the product of the two terminal pair column minors, using the row-Jacobian identity in 3987. The determinant bound includes size-two supports, whose supported-space exact determinant ratio was 1.

For any shift and 1<s<2, the probability that the shifted projected Gaussian lies in a radius h ball is ≤C min(1,h/σ₁) min(1,h/σ₂), by its independent coordinates in a principal-axis frame (the shift costs nothing in marginal density upper bounds). Integrating negative moments over h≤σ₂, σ₂<h≤σ₁, h>σ₁ proves
\[
 \mathbb E[\|P_{U^\perp}g\|^{-s}\mid x]\ll_s
 \sigma_1^{-1}\sigma_2^{1-s}\le \Delta^{-s/2}.
\]
Indeed σ₁≥σ₂ and s/2≤1 imply the last comparison. Choose fixed p<s<2. Markov conditionally on x followed by independent flag weak tail now yields
\[
 P_\nu(K_0 A_0\kappa^{-1}>T\mid W_{\rm marks})
 \ll_{d,s}\min(1,T^{-p}\log^{r-1}(2T)\Delta^{-p/2}\prod_J\max(1,c_J^{-1})),\quad T\ge2.
\]
In detail, Gaussian radial annulus costs fixed constants; drop its restriction only after replacing each spherical flag coordinate by its Gaussian counterpart. Conditional Markov gives expectation of min(1,C(K_0 A_0/(T\sqrt\Delta))^s) under x. The flag product (replace each factor by at least 1) has weak tail \(O(t^{-p}\log^{r-1}(2t))\) by convolution of r exponential-tailed logarithms, and truncated integration at \(t=T\sqrt\Delta/K_0\) gives \(O(t^{-p}\log^{r-1}(2t))\) since s>p. If t≤2 use a constant and the same untruncated surrogate after enlarging constants. Here Δ≤1, K_0≥1, so logarithm can be bounded by log(2T). This uses no independent assumption between directions of the product and the last norm; it only conditions on the independent Gaussian x. Feed this tail into the uniform conditional shape bound via one further layer-cake: for each fixed weight and chart,
\[
 P_\nu(\text{angular factor}\cdot B>T\mid W_{\rm marks})
 \ll \min(1,T^{-p}\log^r(2T)K(W_{\rm marks})),
\quad K=\Delta^{-p/2}\prod_J\max(1,c_J^{-1}),
\]
again constants for T<2. The final angular and Haar shape measure here is after primitive unfolding, not a claim about conditional distribution of shortest dual. The inequality follows also from \(P(B>T/A|ν)\le C\min(1,(A/T)^p)\), integration using the untruncated bound up to T, and K>=1.

## 2. The coefficient K has a moment above one uniformly in t

Fix the assignment of marks to labels, the two sign-star centers, and one removal sequence. For a star with no second protected pivot, the maximum-gap pivot in every remaining support gives
\[
 c_J^{-1}\ll_d (1+2/\max_{z\ {\rm remaining}}\;|w_z-w_a|).
\]
This stronger bound than that charging only the removed coordinate is the same 3987 complement minor estimate with the actual farthest partner used. The terminal inverse minor costs at most \(C(1+2/|w_b-w_a|)\), now raised only to power p/2<1 by the angular argument. For a star with two protected pivots, its strip minors and terminal pair are uniformly bounded below; it is permissible to dominate them by the same star envelope. If the star has m satellites with gap magnitudes sorted \(0<x_1\le\cdots\le x_m\le1\), and exactly one satellite remains after m−1 removals, the successive maxima before removals are at least \(x_m,x_{m-1},\dots,x_2\); terminal gap is at least \(x_1\). Therefore its contribution to K is ≤C times
\[
 x_1^{-p/2} \prod_{j=2}^{m}x_j^{-1}.
\]
Size two has m=1 and the same bound. All constants uniform in t<=2. Disjoint stars have distinct labeled variables. Drop one of two fixed endpoint satellites in a common star by splitting on the center's half-interval, so that the dropped gap is ≥1/2; dropping any such gap changes the sorted monomial envelope by at most dimensional constants (if it were smallest, all gaps are ≥1/2). Other fixed endpoint roles cause at most one satellite distance depending on its free center per star, or give the constant distance 1 between endpoints. Conditional on both centers, all free satellite gaps obey the product small-box bound (densities ≤2); then integrating the separate free center constraints gives the same joint small-box bound for all nondropped edges. Ordered weights can be bounded by finitely many assignments of original iid uniforms to free labels. This is valid on every split or chart event by dropping its occupancy constraint in the nonnegative weight bound.

Let \(m_\max\le d+1\) be a bound on satellites and pick \(\gamma>0\) with \((j-1+p/2)(1+\gamma)<j\) for all \(1\le j\le m_\max\). The small-box bound proves each product over both stars has a finite (1+γ) moment with uniform constant: sort their gaps, partition into dyadic bands \(x_j\asymp2^{-k_j}\) with \(k_1\ge\cdots\ge k_m\ge0\), account for finitely many label orderings, and use probability \(\ll 2^{-\sum k_j}\). The resulting exponent on each independent difference \(k_j-k_{j+1}\) is \((1+\gamma)(j-1+p/2)-j<0\). Thus E K^{1+γ} <<_d 1 for each fixed chart scale and sequence.

## 3. Localizing the mass of arbitrary bad weights at exponent two

For any measurable weight subset F, integrate the preceding conditional tail and Hölder to obtain \(\mathbb E[K 1_F]\ll \Pr(F)^{\gamma/(1+\gamma)}\). Then primitive unfolding \(O(R^{-d})\) and the cap force R≳N^{1/d}, while the shape-angular threshold is \(T=N/R^{d/n}\). The same power sum as 3947/3987 yields, for each fixed chart,
\[
 \Pr(G_{\rm chart}>N,\;W_{\rm marks}\in F)
 \ll N^{-2}\log^r(2N)\Pr(F)^{\gamma/(1+\gamma)} .
\]
Bounded R has deterministically bounded chart count, and when threshold T is small use \(\Pr(F)\le E[K1_F]\) and the same power surrogate. Finite label choices cost constants. For the whole law, let \(\omega\) be minimum adjacent weight gap and omit \(\omega<N^{-4}\), of probability O(N^-4), using bounded marginal gap densities. Otherwise only O(log N) charts are available because \(t\gtrsim_d\omega\). A union at threshold N/O(log N), applying the chart bound with \(F=\{\omega<N^{-\beta}\}\), gives
\[
 \Pr(G>N,\omega<N^{-\beta})\ll N^{-4}+N^{-2-\beta\gamma/(1+\gamma)}\log^{r+3}(2N).
\]
This is an actual small-weight power gain at the same exponent-two baseline, not the earlier Cauchy split at a weaker exponent.

## 4. Polynomial separated-window constants and combination

The high-count shell proof giving conditional \(N^{-2-\kappa_d}\) on separated windows has only polynomial loss in \(\omega=\) minimum adjacent gap, uniformly in all chart scales present. Detail: \(t\gtrsim\omega\), t≤2, and every column minor \(|\det(A_j,A_k)|\gtrsim_d \omega^2\) by the exact normalized formula in 3956. Every d-row coordinate isomorphism on E then has absolute determinant \(\gtrsim_d\omega^2\) by complementary Plücker and the upper bound on column norm. Its operator norm≤1, so its least singular value is \(\gtrsim_d\omega^2\). Completing any smaller row set to d rows and restricting the adjoint to its first coordinates yields the same lower bound for its nonzero singular values; all row norms remain bounded. The shallow support map B onto k outside rows after projection to ν^⊥ has \(\sigma_{\min}\gtrsim_d\omega^2 \rho\), Jacobian upper \(O_d(\rho)\), because restriction of U to ν^⊥ has singular values 1,..,1,ρ. Thus the chosen inward ellipsoid has volume \(\gtrsim_d m^n\omega^{2k}\rho^{k-1}\) and minimum semiaxis \(\gtrsim_d m\omega^2\rho\). The conditional dual Siegel bound acquires only \(\omega^{-2k}\), and the required small-angle event is enlarged to \(\rho\lesssim_d\omega^{-2} M/m\); Hölder's gain costs another \(\omega^{-2\theta}\). Even when the enlarged threshold exceeds 1 its power surrogate remains a valid upper bound. The min of the two support bounds can be multiplied by common \(\omega^{-2n}\), preserving the original angular-exponent argument. In the steep rank-two argument the k-row map onto the smaller outside support has least singular value \(\gtrsim_d\omega^2\delta\), so the probability bound for the forced angle event costs only an extra \(\omega^{-2}\) when using its linear bound (regardless of higher codimension). The triple event is independent of weight coefficients. For the baseline shell bound one may use Section 1 directly: each relevant complementary minor is bounded below by a dimensional constant times omega squared and Delta by a constant times omega to the fourth power, giving K=O_d(omega^(-2r-2p)). This supplies polynomial constants without a separate separated-window assumption. Lattice radius, row-relative thick strip counts, and large-count threshold start are dimensionally uniform from 3880 and independent of \(\omega\); null angular sets are harmless. Therefore for some finite A_d and κ_d>0 the conditional bound per chart is \(O_d(\omega^{-A_d} N^{-2-\kappa_d})\), with κ_d unchanged if we select it strictly smaller than the primitive shell power gains as in the separated proof. None of these polynomial costs depend on uncertainty about support shapes.

On good \(\omega\ge N^{-\beta}\), the union across O(log N) chart scales and polynomial constant yield \(O_d(N^{-2-\kappa_d+A_d\beta}\log^{3+\kappa_d}(2N))\). Choose \(\beta>0\) with \(A_d\beta<\kappa_d/2\) and \(\beta<1\). Combine with localized bad-weight estimate, and absorb logarithms into half of the smaller positive gain. This proves the theorem. Primary influences are Rogers' independent-tuple mean and primitive-vector unfolding, 3987 and its earlier 3973 anisotropic Gaussian estimate, 3956's normalized minor formula and polynomial separated constants, and the separated high-count shell theorem. The anisotropic conditioning and the polynomial good/bad-weight split were cold-audited independently. No claim of priority or external peer review is made.
