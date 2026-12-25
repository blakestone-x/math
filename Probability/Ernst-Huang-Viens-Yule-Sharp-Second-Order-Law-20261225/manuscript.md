# Sharp second-order distributional convergence of Yule's Gaussian random-walk correlations

Internally reviewed mathematical manuscript; December 25, 2026. Both independent mathematical reviews passed on the exact original candidate (17,335 bytes, SHA-256 ed26278aa013f1f57c38a7f32f42c6650ae051560ef794a99c1c9c25532f2afb). Review receipts: Ernst-Huang-Viens-Yule-Sharp-Second-Order-Director-Independent-Cold-Audit-20261225.md and Ernst-Huang-Viens-Yule-Sharp-Second-Order-Signed-Density-Independent-Recovery4-Cold-Audit-20261225.md. This revision changes only reviewed status, source wording and bibliography. No human referee acceptance or established external priority is claimed.

## 1. Statement and source

Ernst, Huang and Viens [1], published §5.3, Theorem 5.5, proved that the Wasserstein distance between Yule's nonsense correlation for independent Gaussian random walks and its Brownian limit is O(1/n). Their discussion suggests sharpness of the 1/n order; the future-work section of arXiv:2103.06176v3, physical page 29, also proposes a 1/n total variation rate. Here we prove that the actual distributional scale is **1/n²**, in both distances. More strongly we obtain a signed-measure expansion in total variation for the entire correlation matrix of every fixed number of independent walks. Thus a 1/n upper-bound interpretation of the total variation proposal holds with room to spare, whereas 1/n is not the sharp distributional scale. We do not interpret the original conjecture as an unambiguous matching lower-bound assertion.

The distributional result does not contradict the recent nondegenerate limit at scale n for the natural Brownian grid coupling in Ernst, Viens and Yan [2], Theorem 1.1. A fixed natural coupling is not an optimal coupling for Wasserstein distance.

Let d≥2 be fixed. Let S_i in R^d be the sum of i independent standard d-dimensional normal increments, and let W be a standard d-dimensional Brownian motion on [0,1]. Define

\[
 G_n=n^{-2}\sum_{i=1}^n(S_i-\bar S)(S_i-\bar S)^T,\quad
 G=\int_0^1(W(t)-\bar W)(W(t)-\bar W)^T\,dt.
\]

For a matrix A with positive diagonal, write C(A)=diag(A)^{-1/2}A diag(A)^{-1/2}. This is the sample or continuous correlation matrix when A is respectively G_n or G. For n≥2 the diagonal is almost surely positive. The original scalar correlations are θ_n=C(G_n)_{12} and θ=C(G)_{12}. The extra scalar normalization in G_n cancels from correlations.

**Theorem 1.** On the real vector space Sym_d there is an integrable real signed density g_d such that
\[
 n^2(\mathcal L(G_n)-\mathcal L(G))\longrightarrow g_d(x)\,dx
\]
in the norm of signed total variation. Define the signed measure ν_d=C_*(g_d(x)\,dx), using any measurable definition of C outside its natural domain. Then
\[
 n^2(\mathcal L(C(G_n))-\mathcal L(C(G)))\longrightarrow \nu_d
\]
in the same norm. For each fixed pair of distinct coordinates, the corresponding scalar pushforward ν is nonzero and satisfies \(\int z^2\,d\nu(z)>0\). Consequently
\[
 \lim_{n\to\infty}n^2 d_{\rm TV}(\theta_n,\theta)
 =\tfrac12\|\nu\|_{\rm var}\in(0,\infty),\qquad
 \lim_{n\to\infty}n^2 W_1(\theta_n,\theta)
 =\|\nu\|_{\rm Lip^*}\in(0,\infty).
\]
The analogous positive finite limits hold for the entire correlation matrix with Frobenius distance in W_1. Here d_TV is the supremum over measurable events and the signed variation norm is twice d_TV for the difference of two probabilities. The Lipschitz dual norm is the supremum of the absolute integral over real 1-Lipschitz functions.

For an arbitrary fixed covariance matrix Σ (possibly singular), the Gram and correlation laws of Gaussian walks with covariance Σ obey the same signed-measure convergence after the corresponding measurable pushforwards, provided the marginal variances of the coordinates whose correlations are taken are positive. Positivity of the limiting constant is asserted only for the independent standard coordinates; for example fully correlated coordinates can have constant correlations.

We give explicit Fourier transforms of the limiting signed densities.

## 2. Spectral reduction and trace cancellation

Let Z_k, k≥1, be independent standard d-dimensional normal vectors. Then
\[
 G_n\buildrel d\over=\sum_{k\ge1}\lambda_{kn} Z_kZ_k^T,\quad
 G\buildrel d\over=\sum_{k\ge1}\lambda_k Z_kZ_k^T,
\]
where
\[
 \lambda_{kn}=\begin{cases}
 [4n^2\sin^2(\pi k/(2n))]^{-1},&1\le k<n,\\
 0,& k\ge n,
 \end{cases}\qquad
 \lambda_k=(\pi k)^{-2}.
\]
For the discrete representation, the centered path in one coordinate lies on the sum-zero subspace of R^n. Its differences are precisely the independent increments from the second to the nth. The linear map between these differences and the centered path is invertible, and hence the centered path density on that subspace is proportional to the exponential of minus half the sum of the squared successive differences. Its precision is the path Laplacian restricted to that subspace. The cosine eigenvectors cos(πk(i−1/2)/n) diagonalize it with eigenvalues 4 sin²(πk/(2n)); multiplying the Gram eigenvalues by n^{-2} proves the assertion. For the Brownian process, the orthonormal functions √2 cos(πkt), k≥1, span the mean-zero subspace of L²[0,1]. The corresponding Brownian coefficients, by stochastic Fubini, are
\[
 -\frac{\sqrt2}{\pi k}\int_0^1\sin(\pi ks)\,dW(s).
\]
They are independent normals with variances λ_k, so Parseval gives the result. The infinite positive semidefinite Gram sum converges almost surely and in L¹ because its expected trace is finite.

Write Δ_k=λ_{kn}−λ_k. The trace identity is
\[
 \sum_{k\ge1}\lambda_{kn}=(1-n^{-2})/6,\quad
 \sum_{k\ge1}\lambda_k=1/6,\quad \sum_{k\ge1}\Delta_k=-1/(6n^2). \tag{1}
\]
Indeed, the discrete covariance K_{ij}=min(i,j) has trace n(n+1)/2 and sum of entries n(n+1)(2n+1)/6. Orthogonal projection onto the sum-zero subspace subtracts 1/n times that sum from the trace. Divide by n². For the continuum, the centered Brownian trace expectation is 1/2−1/3=1/6.

For k<n, Δ_k>0 and Δ_k≤C/n² since csc² x−x^{-2} extends continuously at zero and is bounded on [0,π/2]. For each fixed k,
\[
 n^2\Delta_k\to 1/12.
\]
Moreover λ_{kn}≤1/(4k²) by sin x≥2x/π on [0,π/2]. For k≥n, Δ_k=−λ_k. Consequently, uniformly for t in [0,1] with λ_k(t)=λ_k+tΔ_k,
\[
 \sum_k|\Delta_k|=O(n^{-1}),\qquad
 \sum_k|\Delta_k|\lambda_k(t)=O(n^{-2}),\quad
 n^2\sum_{k\ge n}|\Delta_k|\lambda_k(t)=O(n^{-1}). \tag{2}
\]
For the first bound use n−1 head terms O(n^{-2}) plus the k^{-2} tail; for the others multiply by O(k^{-2}) and sum. Equation (1), rather than an absolute bound on all Δ_k, is the crucial cancellation.

## 3. Fourier derivative bounds and weighted inversion

Use a Hilbert-Schmidt orthonormal basis of Sym_d, of dimension m=d(d+1)/2, to identify it with R^m; the characteristic function uses the pairing tr(Hx). For the interpolation Gram matrix G(t)=Σ_k λ_k(t)Z_kZ_k^T, its characteristic function is
\[
 \phi_t(H)=\prod_k\det(I-2i\lambda_k(t)H)^{-1/2}.
\]
The choice of each factor is the Gaussian characteristic function, equivalently the exponential of minus half the sum of principal scalar logarithms over the real eigenvalues of H. Each argument has real part 1. These logarithms converge in sum locally uniformly since the weights are summable.

Put R_{kt}=(I−2iλ_k(t)H)^{-1}; its operator norm is at most one. Differentiating the logarithm of the product in t gives
\[
 D_{nt}(H):=\partial_t\log\phi_t(H)
 =i\operatorname{tr}(H)\sum_k\Delta_k
   -2\sum_k\Delta_k\lambda_k(t)\operatorname{tr}(H^2R_{kt}). \tag{3}
\]
This follows from the derivative \(i\Delta_k\operatorname{tr}(HR_{kt})\) and the resolvent identity \(R_{kt}=I+2i\lambda_k(t)HR_{kt}\). The differentiations can first be taken for finite products and then passed locally uniformly to the sums, using summability of the weights and of |Δ_k| for fixed n. No eigenvalue differentiability assumption is required: the matrix log-determinant derivative is the trace of the inverse times the matrix derivative.

For every fixed multi-index α, differentiation of the resolvent with respect to an orthonormal basis direction E yields \(2i\lambda_k(t)R_{kt}ER_{kt}\). Repeated derivatives are finite sums of ordered products of resolvents and directions, bounded by a constant times \(\lambda_k(t)^{|\alpha|}\). Combining with Leibniz for the factor H², (1) and (2) imply
\[
 \left|\partial_H^\alpha D_{nt}(H)\right|
 \le C_{d,\alpha} n^{-2}(1+\|H\|)^2. \tag{4}
\]
The constants are independent of n and t. Likewise, all positive-order H derivatives of log φ_t are bounded uniformly in H,n,t: the first derivative is a sum of terms weighted by λ_k(t), and each further derivative introduces an additional factor λ_k(t), with all resolvents of norm at most one. It follows that
\[
 |\partial^\alpha_H\phi_t(H)|\le C_{d,\alpha}|\phi_t(H)|. \tag{5}
\]
For any fixed integer K and n>K the first K interpolating eigenvalues are at least λ_k>0. Each such Gaussian factor has absolute value bounded by \(C_{d,K}(1+\|H\|)^{-1/2}\): choose an eigenvalue of H of magnitude at least \(\|H\|/\sqrt d\) and bound all other eigenvalue factors by one. Hence
\[
 |\phi_t(H)|\le C_{d,K}(1+\|H\|)^{-K/2}. \tag{6}
\]
This holds uniformly over t. All estimates apply equally at t=0,1.

Choose an integer ℓ>m/2 and K>2m+8. By (3)–(6), integration of \(\partial_t\phi_t=\phi_tD_{nt}\) gives
\[
 |\partial_H^\alpha(\phi_1-\phi_0)(H)|
 \le C n^{-2}(1+\|H\|)^{2-K/2},\quad |\alpha|\le\ell. \tag{7}
\]
Both endpoint characteristic functions are integrable for n>K by (6), and thus the Gram laws have continuous densities f_n,f. Plancherel, including the standard identity between Fourier weak derivatives and multiplication by coordinates, gives
\[
 \int (1+\|x\|^2)^\ell |f_n(x)-f(x)|^2 dx
 \le C\sum_{|\alpha|\le\ell}\|\partial_H^\alpha(\phi_1-\phi_0)\|_2^2.
\]
Cauchy-Schwarz, using integrability of (1+||x||²)^{-ℓ}, therefore implies ||f_n−f||_1=O(n^{-2}). This already establishes the upper rate for Gram and every measurable pushforward.

## 4. Exact signed-density limit

Define
\[
 D_\infty(H)= -\frac{i}{6}\operatorname{tr}(H)
 -\frac16\sum_{k\ge1}\lambda_k
 \operatorname{tr}\!\left[H^2(I-2i\lambda_kH)^{-1}\right].\tag{8}
\]
Equation (3), (1), and the fixed-k expansion of Δ_k imply that \(n^2D_{nt}\to D_\infty\) locally uniformly in H, together with its H derivatives up to ℓ (indeed to every fixed order), uniformly in t. To justify passage through the sum, for k<n use n²Δ_k bounded and λ_k(t)≤C/k², with bounded H on compacts; the same bound holds for differentiated terms by the resolvent estimates. For the removed tail use the last estimate in (2). For each fixed k, λ_k(t)→λ_k uniformly in t. Dominated convergence completes the argument.

Write φ=φ_0, independent of n. Uniformly for t in [0,1], φ_t→φ locally together with the derivatives up to ℓ. This follows directly by summability and (2), or by integrating the bounds on ∂_t φ_t. Consequently
\[
 n^2(\phi_1-\phi_0)\to\phi D_\infty
\]
locally with H derivatives up to ℓ. Bound (7) provides an integrable square majorant for all these derivatives, so convergence holds in each corresponding L² norm. Put
\[
 g_d=\mathcal F^{-1}(\phi D_\infty),\tag{9}
\]
where the inverse transform on Sym_d uses the characteristic-function convention above. The same weighted Plancherel and Cauchy-Schwarz inequalities now prove
\[
 \|n^2(f_n-f)-g_d\|_{L^1}\longrightarrow 0.\tag{10}
\]
In particular g_d is real and integrable (as an L¹ limit of real functions), with integral zero. It vanishes almost everywhere outside the set where the Gram laws are supported and all diagonals are positive, since the scaled differences do so. Thus the arbitrary definition of the correlation map elsewhere has no effect. Signed measure total variation contracts under any measurable mapping, proving the asserted convergence of joint and scalar correlations. For a fixed covariance Σ=AA^T the corresponding Gaussian Gram laws are the pushforwards by x↦AxA^T, then by C; no dimension or nonsingularity of A is needed. We do not claim a nonzero limit in such degenerate pushforwards.

The normalized Lipschitz dual norm on differences of probabilities on a compact metric space is W_1 by the Kantorovich-Rubinstein theorem. The signed measures here have mass zero and are supported on the compact set of positive semidefinite matrices with diagonal one, or the interval [−1,1] for a pair. Every 1-Lipschitz test can be shifted to vanish at a fixed point and is then bounded by the diameter. Consequently the Lipschitz dual norm is continuous under total variation convergence of these mass-zero signed measures. The exact scaled limits in both distances follow from (10), once positivity is established.

## 5. Strict positivity of the pair limit

Consider two independent coordinates. For any sequence of positive summable weights and independent real standard normals X_i, define \(m_i=E[\lambda_i X_i^2/\sum_k\lambda_kX_k^2]\). Use m_{i,n} for the discrete spectrum, with zero for i≥n. Condition on the magnitudes of two independent Gaussian sequences. Their signs are independent symmetric signs. The correlation is the inner product of the two normalized weighted sequences, with conditional second moment the sum of the squared products of their coordinates. Indeed the inner product converges absolutely by Cauchy-Schwarz, is bounded in magnitude by one, and sign cross terms vanish for finite partial sums. Passing to the limit and averaging magnitudes gives
\[
 E\theta^2=\sum_i m_i^2,\quad E\theta_n^2=\sum_i m_{i,n}^2. \tag{11}
\]
The integral identity 1/x=∫_0^∞exp(−ux)du and the elementary Gaussian transform give, by Tonelli,
\[
 m_i=\int_0^\infty\frac{\lambda_i}{1+2u\lambda_i}F(u)\,du,\quad
 F(u)=\prod_{k\ge1}(1+2u\lambda_k)^{-1/2},\tag{12}
\]
and the analogous discrete identity with F_n. All products converge at each finite u. Set h(x)=log(1+2ux) for u>0. For the head k<n, λ_{kn}≥λ_k≥λ_{n−1}; since h' is decreasing,
\[
 h(\lambda_{kn})-h(\lambda_k)\le h'(\lambda_{n-1})\Delta_k.
\]
For the tail k≥n, both endpoints 0 and λ_k lie below λ_{n−1}; the same inequality holds, because the difference is negative and the average derivative is at least h'(λ_{n−1}). Summing and applying (1) gives
\[
 \sum_k[h(\lambda_{kn})-h(\lambda_k)]
 \le -h'(\lambda_{n-1})/(6n^2)<0.
\]
Thus F_n(u)>F(u) for all u>0. Since x/(1+2ux) increases with x, (12) implies m_{i,n}≥m_i for all i<n.

For i=1, the expansion n²Δ_1→1/12 proves Δ_1≥c/n² eventually. On u∈[0,1], the derivative of x/(1+2ux) with respect to x is bounded below by a positive absolute constant on the bounded range of λ_{1n} and λ_1. Also F(u)≥F(1)>0 on this interval. Integrating (12) over this interval and using the nonnegative difference on its complement gives
\[
 m_{1,n}-m_1\ge c'/n^2.
\]
For i>3 the denominator in m_i dominates \(\lambda_3(X_1^2+X_2^2+X_3^2)\), independent of X_i. The inverse first moment of this three-degree chi-square is finite, so m_i≤Cλ_i. It follows that \(\sum_{i\ge n}m_i^2=O(n^{-3})\). Combining with (11) and m_1>0 yields, for all sufficiently large n,
\[
 E\theta_n^2-E\theta^2
 \ge 2m_1(m_{1,n}-m_1)-\sum_{i\ge n}m_i^2\ge c''n^{-2}. \tag{13}
\]
Signed convergence in total variation shows that this scaled bias has a limit, namely ∫z² dν(z), and (13) makes it strictly positive. Since z² is bounded by one and is 2-Lipschitz on [−1,1], the signed variation and Lipschitz dual norms are both strictly positive. The same conclusion for the matrix follows by testing the square of any off-diagonal coordinate, a Lipschitz function under Frobenius distance. This completes the proof of Theorem 1.

## 6. Prior and scope

[1] P. A. Ernst, D. Huang and F. G. Viens, *Yule's nonsense correlation for Gaussian random walks*, Stochastic Processes and their Applications 162 (2023), 423–455, DOI 10.1016/j.spa.2023.04.007; arXiv:2103.06176v3, https://arxiv.org/abs/2103.06176 . The original work already establishes the limit law, explicit determinant generating functions and moments, and the O(n^{-1}) Wasserstein bound. We do not claim the spectral representation or Gaussian determinant transform themselves as new. The contribution is the trace-cancelled Fourier derivative bound in all fixed dimensions, exact signed-density asymptotic, and its positive scalar moment bias.

[2] P. A. Ernst, F. G. Viens and S. Yan, *Tests of independence for pairs of paths of non-stationary Gaussian processes*, arXiv:2510.23563v1, https://arxiv.org/abs/2510.23563 . Their Theorem 1.1 gives nondegenerate fluctuations for the specified common-path grid approximation at scale n; that is a different random variable from an optimal comparison between laws. No contradiction is implied.

[3] P. A. Ernst, L. A. Shepp and A. J. Wyner, *Yule's nonsense correlation solved!*, arXiv:1608.04120, 2017. Prior continuum law and moments.

[4] P. A. Ernst, L. C. G. Rogers and Q. Zhou, Bernoulli 31(1) (2025) 412–431; preprint *Yule's “nonsense correlation” solved: Part II*, arXiv:1909.02546. Prior moment and density methods.

Indexed primary-source and exact title, Wasserstein and total variation rate searches found [1] and the distinct natural-coupling result [2]. Independent direct World Research State title/DOI queries by another worker, including exact DOI 10.1016/j.spa.2023.04.007, Yule nonsense correlation total variation convergence rate and broad Yule nonsense correlation, yielded zero matching works. Internal exact DOI search also yielded zero. Supplemental indexed searches for prior adaptive research catalogs produced no exact hit; these are not equivalent to complete direct catalog enumeration. Priority remains provisional. The manuscript proves a distributional theorem for Gaussian increments and fixed d; it makes no claims for non-Gaussian increments, dimensions growing with n, or arbitrary natural coupling errors.
