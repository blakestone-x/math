# A stationary ordered attractive Gaussian log-gas diffusion: exact finite-size generator spectrum and dynamic polynomial fluctuations

**Status: Independently internally mathematically audited.** External expert review and novelty remain unconfirmed. Frozen pre-publication proof SHA256: `9303fdc965fcf3eba8ec61b4fcd70fc281842695d095fa8b8c3886fe0d79d0d7` (status/attribution edits below).

Internally audited companion, 26 Dec 2026. Same Allez–Bouchaud–Guionnet research program, static AWK+polynomial CLT already independently audited and public at immutable GitHub commit 0bfc9205e4a20f049d89ff085307646b79e0b2e1, directory Probability/Allez-Bouchaud-Guionnet-Attractive-Gaussian-LogGas-Static-AWK-Polynomial-CLT-20261225. Exact parent manuscript SHA256 c59173025486798670af14f978b6f0025501ff4b8da7be451ece355e72bd9e2d (19591B). The present result constructs actual reversible continuous ordered diffusion in the attractive range, rather than claiming uniqueness of the source's informal unspecified collision dynamics. Source R. Allez, J.-P. Bouchaud, A. Guionnet, *Invariant beta ensembles and the Gauss–Wigner crossover*, Phys Rev Lett109 094102 (2012), arXiv:1205.3598v2 https://arxiv.org/pdf/1205.3598v2 Eq11, printed p3 and p5 attractive-$c$ paragraph. Source Eq11 at noise σ=1,
\[
 d\lambda_i=-\tfrac12\lambda_i\,dt+\tfrac{c}{N}\sum_{j\ne i}(\lambda_i-\lambda_j)^{-1}\,dt+dB_i,
 \quad\lambda_1\le\cdots\le\lambda_N,
\]
formally extended away from collisions to negative c with unspecified collision separation pushes and conjectured AWK stationary density. The classical Lebesgue integral of the singular drift across collisions is not asserted here. Instead define precise reversible Dirichlet-form collision convention on the closed ordered chamber, which supplies an actual stationary diffusion, zero Lebesgue occupation of collision hyperplanes, and correct generator away from collisions. No uniqueness among other collision conventions or every deterministic initial state claim.

Primary prior: Masatoshi Fukushima, Yoichi Oshima, Masayoshi Takeda, *Dirichlet Forms and Symmetric Markov Processes*, second revised ed., de Gruyter 2011, regular strongly local form association and generator martingale theory (especially Chs 4–5 and 7). General weighted-form construction is standard, explicitly credited; this is its application to the integrable negative Gaussian Vandermonde plus exact spectrum and dynamic CLT. Positive high-temperature moment processes previously rigorously treated by F. Nakano, H.D. Trinh and K.D. Trinh, arXiv:2103.09980v2 (2023), https://arxiv.org/abs/2103.09980, Random Matrices Theory Appl12(3)2350005, plus positive static/martingale methods cited in parent. Current conventional direct searches “attractive Dyson Brownian motion negative beta Dirichlet form Gaussian collision”, “negative beta Dyson Brownian motion attractive particle dynamics”, “attractive Askey-Wimp-Kerov stationary dynamics Dirichlet form” identified general Dirichlet forms, different nearest-neighbor attractive diffusion, two-dimensional Keller–Segel, sticky Brownian motion and positive Dyson literature, no exact all-pair weakly attractive Gaussian stationary construction+dynamic fluctuation/spectral statement. No priority claim beyond provisional screen.

**Additional prior attribution:** Dunkl Hermite polynomial theory in the negative multiplicity integrability range (see [arXiv:1609.02166](https://arxiv.org/abs/1609.02166), κ>−1/N) already supplies related algebraic Hermite spectral structure. We do not claim a first graded polynomial algebra. The distinct claim concerns the actual weighted ordered reversible diffusion, its generator domain, and stationary empirical OU functional limit.

## 1. Results and notation

Fix N≥2, \(-1<c<0\). Let \(C_N=\{x\in\mathbb R^N:x_1\le\cdots\le x_N\}\), \(C_N^\circ\) strict inequalities. Let full exchangeable probability \(\mu_{N,c}(dx)=Z_{N,c}^{-1}w_c(x)dx\), 
\[
 w_c(x)=e^{-\frac12\sum_i x_i^2}\prod_{i<j}|x_i-x_j|^{2c/N},
\]
and \(\nu_{N,c}=N!\,\mu_{N,c}|_{C_N}\) ordered probability. Parent establishes normalization iff c>−1, all polynomial moments finite, holomorphic unnormalized integrals for Re c>−1, exact mixed moment recursions. Write collision set \(\partial C_N\) equal-coordinate union; measure zero.

**Theorem A (actual stationary diffusion and spectrum).** The closure of
\[
 \mathcal E_0(f,g)=\tfrac12\int_{C_N}\nabla f\cdot\nabla g\,d\nu_{N,c},\qquad
 \mathcal D_0=\{f|_{C_N}:f\in C_c^\infty(\mathbb R^N)\}
 \tag{1}
\]
is a regular strongly local conservative symmetric Dirichlet form on \(L^2(C_N,\nu_{N,c})\); gradients on interior defined by smooth restrictions. There exists its associated continuous Markov diffusion at least for quasi-every initial point, and in particular with initial \(\nu_{N,c}\). It is stationary and reversible then, has infinite lifetime, paths in \(C_N\), and spends zero Lebesgue time on collision set a.s. On the interior its local generator is
\[
 \mathcal L f=\tfrac12\Delta f-\tfrac12\sum_i x_i\partial_i f+
 \tfrac{c}{N}\sum_{i<j}\frac{\partial_i f-\partial_j f}{x_i-x_j}.
 \tag{2}
\]
Thus it gives a precise realization of the source attractive eigenvalue evolution away from collisions, with singular collisions treated by the form closure, not by evaluating drift at collision.

Every symmetric polynomial, restricted to \(C_N\), belongs to the self-adjoint generator domain, and (2) holds in L² with the pair quotient simplified polynomially. The nonnegative operator \(-\mathcal L\) has complete pure point spectrum k/2, k=0,1,2,..., each with multiplicity equal to the number of integer partitions of k into at most N parts. The 0 eigenspace constants, spectral gap exactly1/2, in particular 
\[
 {\rm Var}_{\nu_{N,c}} f\le 2\mathcal E(f,f)=\int|\nabla f|^2d\nu_{N,c}
\]
on the form domain (gradient understood as closure weak derivative). Equality for centered linear statistic sum of all coordinates. Stationary L² correlations decay at least \(e^{-t/2}\). This spectral assertion is for the ordered reflecting-form convention, not necessarily unsorted labelled positions with another domain or arbitrary collision mechanism.

**Theorem B (stationary process limits).** For fixed c∈(−1,0), define empirical moments \(S_{N,k}(t)=N^{-1}\sum_i X_i(t)^k\) of the stationary diffusion and \(Z_{N,k}=\sqrt N(S_{N,k}-m_k(c))\), with \(m_k\) AWK moments from parent. For every finite d and finite T, the vector \(Z_{N,1},...,Z_{N,d}\) converges in C([0,T],R^d) to stationary multivariate Gaussian OU \(Z(t)\) with
\[
 d Z_k=\left[-\tfrac k2 Z_k+\tfrac{k(k-1)}2 Z_{k-2}
 +kc\sum_{p=0}^{k-2}m_p(c)Z_{k-2-p}\right]dt+dM_k,\quad k=1,\ldots,d,
 \tag{3}
\]
where \(Z_0=0\) and absent negative indices/sums at k=1 are zero. \(M\) is Brownian vector independent of initial centered Gaussian, with covariance
\[
 \langle M_k,M_l\rangle_t=kl\,m_{k+l-2}(c)t.
 \tag{4}
\]
Initial covariance \(C_{k,l}(c)\) is explicitly given by parent static recurrence (4). Equivalently let A be the triangular matrix of the drift in (3), D matrix \(D_{kl}=klm_{k+l-2}\); then C is unique solution \(AC+CA^\top+D=0\), and lag cross-covariance \(E[Z(t) Z(0)^\top]=e^{tA} C\). Every fixed polynomial observable therefore has joint continuous-time Gaussian fluctuations, not merely one-time CLT. Empirical moment processes converge uniformly in probability on [0,T] to m_k, and empirical measures uniformly in probability in weak and any fixed finite-order Wasserstein metric to AWK density \(\rho_c(x)=[\sqrt{2\pi}\Gamma(1+c)|D_{-c}(ix)|^2]^{-1}\) (D parabolic cylinder).

The same path CLT statements hold if \(c_N\in(-1,0)\), \(c_N\to c_*\in[-1,0]\), replacing center by \(m_k(c_N)\) and limiting coefficients by their polynomial extensions at c_*. At c_*=-1, empirical measures collapse uniformly in probability to δ_0 (not a finite N normalized density at c=-1); limiting fluctuation process has only first moment coordinate nonzero, standard stationary OU \(dZ_1=-Z_1dt/2+dB\), all k≥2 zero. No joint limit for unscaled microscopic particle trajectories, arbitrary nonstationary starts or nonpolynomial fluctuation fields.

## 2. Ordered chamber closability, regularity, existence and conservativeness

Parent static integrability implies w_c positive finite a.e. and locally integrable, ν finite Radon with full topological support on \(C_N\); each relatively open neighborhood intersects interior positive Lebesgue measure. For c<0, \(w_c^{-1}=e^{|x|²/2}\prod_{i<j}|x_i-x_j|^{-2c/N}\) is locally bounded when defined as zero on collision set; consequently inverse density locally integrable on interior and even to boundary. This permits elementary closability. If f_n∈D0→0 in L²(ν) and gradients ∇f_n Cauchy in L²(ν) with limit G, on every compact subset K of interior Cauchy–Schwarz with ν density and its reciprocal shows f_n→0 in ordinary L¹(K) and ∇f_n→G in L¹(K). Hence distributionally G=0 on interior. Since ν has no mass on boundary, G=0 in L²(ν), proving closability. The same reasoning identifies every form-domain gradient with its interior distributional weak derivative.

D0 dense in continuous compactly supported functions on closed chamber in sup norm: extend a continuous compactly supported function to a continuous compactly supported function on ambient R^N by Tietze extension followed by cutoff equal1 on support, then approximate by smooth compact functions uniformly. Indeed on chamber outside support original function zero, multiplying arbitrary extension by cutoff preserves agreement. Thus D0 dense in L²(ν). Closure is regular because D0 consists of continuous compactly supported functions and is its form core by definition. Markov property follows the gradient contraction under smooth approximations to the unit truncation \(f\mapsto(0\vee f)\wedge1\) with derivatives bounded1 and mapping0 to0, then closability/weak lower semicontinuity; standard criterion for closure of Markovian pre-form. Strong locality: form gradients are weak derivatives on interior; if f constant on a relative neighborhood of support of g then ∇f=0 there and ∇g=0 outside support (including a.e. level-set locality for weak derivatives), so energy cross term0. Boundary ν-null. No killing term.

Choose smooth ambient cutoffs χ_R equal1 on radius≤R, zero beyond2R and gradient≤C/R, restrict to chamber. They converge to1 in L² probability measure; gradients converge to0 in L² since ν finite. Thus 1 belongs to closed form domain with energy0. Associated symmetric sub-Markov semigroup fixes1 (indeed by energy zero, 1 in generator kernel), so conservative. By standard regular strongly local Dirichlet form representation (Fukushima–Oshima–Takeda) there is an associated continuous Hunt diffusion with these transition operators, starting outside an exceptional polar set; under initial ν the exceptional set has probability zero. Conservativeness guarantees infinite lifetime for stationary start, symmetry plus T_t1=1 gives ν invariant \(\int T_t f\,d\nu=\int f\,d\nu\), and symmetry gives reversibility. Stationary Fubini:
\[
 E_\nu\int_0^T {\bf1}_{\partial C_N}(X_s)ds=T\nu(\partial C_N)=0.
\]
Thus collision occupation time zero a.s. for all finite T simultaneously (use countable integer horizons). It does not say collisions never occur or that singular coordinate drift is a classical time integral.

For an ambient smooth test supported away from boundary, direct local IBP gives (2); gradients and all coefficients smooth there. More precisely compactly supported interior smooth f lies in generator domain by ordinary IBP against D0 and continuity to form domain. Hence stopped in each relatively compact strict-interior open set the process solves local martingale problem for (2); using coordinate tests with cutoff and their products, diffusion covariance identity there is identity matrix, so coordinate evolution away from collision follows Eq11 with ordinary Brownian martingale terms and ordinary smooth drift on each such stopped interval. Globally our definition is the form diffusion on closed chamber, no assertion of particular coordinate SDE at collision. This avoids pretending its singular gradient is L¹ at attractive collision.

## 3. Exact generator domain for symmetric polynomials by analytic continuation

Let f symmetric polynomial on ambient R^N. Then each \(\partial_i f-\partial_j f\) vanishes on hyperplane x_i=x_j by transposition symmetry, so divisible by x_i−x_j as polynomial. Thus (2) is polynomial of degree at most degree f, with all terms except \(-\frac12\sum x_i\partial_i f\) lowering degree by2. It is symmetric.

To prove in form domain, f χ_R→f in L²(ν) and gradients in L²(ν), by parent all polynomial moments, cutoff gradient bound, and tail dominated convergence. Next for h∈D0 (arbitrary smooth compact ambient extension, not necessarily symmetric), prove
\[
 \tfrac12\int_{C_N}\nabla f\cdot\nabla h\, w_c dx
 =-\int_{C_N} h\,\mathcal L_c f\,w_c dx.                \tag{5}
\]
For real c>N/2, each Vandermonde factor power>1; w_c on interior extends by zero off chamber to a C¹ function, since boundary product includes a vanishing factor with vanishing first derivative, and other factors locally bounded with derivatives continuous for positive power>1. At a corner with multiple vanishing factors the same product property holds. Integrate each \(\partial_i\) of \(h\partial_i f w_c\) in full R^N after this zero extension, compact support h, no boundary term. Differentiate log density on interior and sum, pair quotient cancellation gives polynomial exactly (2). This establishes (5) in that positive range. For each N, both unnormalized integrals are holomorphic in complex c with Re c>−1 by parent §2 domination: h and derivatives compact bounded, f polynomial, canceled L_c f polynomial with parameter coefficients affine in c. Restriction to ordered region only helps integrability. Hence identity theorem extends equality to all real c>−1, in particular negative. No partition-division at complex zeros nor ill-defined individual inverse-gap integrals. Divide by positive real ordered normalization to get identity in E. Because L_c f polynomial in L²(ν) and core h dense in form domain, (5) extends to all g there, proving f in operator domain with that generator. This is the key singular-collision domain argument. All products of symmetric polynomials also in domain.

## 4. Complete exact finite-dimensional spectrum

Let V_k be restrictions of symmetric polynomials of total degree≤k; V_{-1}={0}, W_k=V_k⊖V_{k-1} in L²(ν). Each finite dimensional V_k invariant under L by (2). For f∈W_k, self-adjointness and invariant V_{k-1} imply Lf orthogonal to V_{k-1}; i.e. Lf∈W_k. Its leading homogeneous part of degree k is exactly −k f_k/2 by Euler identity, since Laplacian and pair terms lower degree by2. Therefore \((\mathcal L+k/2)f\in V_{k-1}\cap W_k=\{0\}\). Thus W_k consists entirely of eigenfunctions with eigenvalue −k/2. Each degree layer has dimension equal to the number of partitions k into ≤N parts: monomial symmetric functions indexed by partitions form basis of homogeneous symmetric polynomials; no nonzero polynomial can vanish a.e. on open strict chamber, so restrictions preserve independence. V_0 constants.

For completeness, density of symmetric polynomials in ordered L² is proved without a moment-determinacy shortcut for arbitrary weights. Full μ has \(\int e^{a|x|}d\mu<\infty\) for all finite a, by same Gaussian domination as parent collision proof. If F∈L²(μ) orthogonal to all ordinary polynomial monomials, signed (or complex) measure Fμ has finite exponential moments of all linear directions by Cauchy–Schwarz. Its Fourier-Laplace transform is entire in z∈C^N (dominated by e^{a|x|}), all derivatives at zero vanish, so identically zero, hence Fμ zero by Fourier uniqueness and F=0. Thus ordinary polynomials dense. For ordered h∈L²(ν), extend symmetrically to full R^N by sorting argument (norm preserved by exchangeability). Approximate by ordinary polynomials, average over permutations to symmetrize each (orthogonal projection contraction), then restrict. This proves density of ∪V_k in ordered L². Hence orthonormal bases of W_k together form complete Hilbert basis of eigenvectors. Since L self-adjoint, its nonnegative negative has just these eigenvalues and no residual continuous spectrum (diagonal operator on complete eigenbasis; k/2→∞, finite multiplicities). Spectral gap1/2 and Poincaré follow spectral expansion; f=sum coordinates verifies equality and nonzero variance (center-of-mass Gaussian, or density full support).

In particular semigroup has exact L² exponential contraction on mean-zero subspace. This also establishes ergodicity for stationary law (no nonconstant invariant L² functions). This degree-spectrum argument is standard algebraic spectral analysis once polynomial domains are justified; the negative-c domain/collision construction is essential. It does not assert this same spectrum for nonsymmetric labelled process on all R^N. No uniqueness of invariant measures singular to ν or exceptional initial states.

## 5. Moment martingales and limiting stationary OU

For each k≥1, the symmetric polynomial \(S_k=N^{-1}\sum_i x_i^k\) belongs to generator domain, as do pairwise products. Dynkin martingale (generator-domain formula for associated stationary Markov diffusion) gives continuous square-integrable martingale \(M_{N,k}^{S}=S_k(t)-S_k(0)-\int_0^t L S_k(s)ds\). Square integrability from stationarity and polynomial moments. Carré du champ or product-generator identity gives
\[
 \langle M_{N,k}^{S}, M_{N,l}^{S}\rangle_t
 =\int_0^t \nabla S_k\cdot\nabla S_l(X_s)ds
 =\frac{kl}{N}\int_0^t S_{k+l-2}(s)ds .
 \tag{6}
\]
For clarity product identity proof: polynomial fg also in domain, compare semimartingale product rule for f(X),g(X) with L(fg) martingale; finite variation difference is quadratic covariation =\(\int(L(fg)-fLg-gLf)ds\), since continuous local martingale of finite variation zero. Formula (2) gives cross gradient term algebraically. Localization if needed; stationary moments ensure true martingale bounds. No coordinate semimartingale across collisions invoked.

Evaluating canceled pair quotient in (2) gives exactly (convention absent terms k=1 zero)
\[
 L S_k=-\tfrac k2 S_k+
 \tfrac{k(k-1)}2(1-c/N)S_{k-2}
 +\tfrac{ck}2\sum_{p=0}^{k-2}S_p S_{k-2-p}.             \tag{7}
\]
Here pair sum over i<j =half ordered sum and subtract diagonal N(k−1)S_{k−2}, so coefficient of 1/N correction correct. m_k from parent solves k times its recurrence with right sign, giving drift zero when replacing S by m and dropping 1/N. Set \(Z_{N,k}=\sqrt N(S_k-m_k(c)),\,Z_{N,0}=0\), and \(M_{N,k}=\sqrt N M^S_{N,k}\). Expanding (7), obtain
\[
 Z_{N,k}(t)=Z_{N,k}(0)+M_{N,k}(t)+\int_0^t
 \left[(A Z_N(s))_k+\mathcal R_{N,k}(s)\right]ds,
\]
where A is (3), and
\[
 \mathcal R_{N,k}=
 \tfrac{ck}{2\sqrt N}\sum_{p=0}^{k-2}Z_{N,p}Z_{N,k-2-p}
 -\tfrac{ck(k-1)}{2\sqrt N}S_{k-2}.
\]
The linear coefficient arises since the two symmetric product sums coincide; A lower triangular with diagonal −k/2. Parent static moment bounds and stationarity imply for every finite d, T
\[
 E\sup_{t\le T}\left|\int_0^t\mathcal R_{N,k}(s)ds\right|\le C/\sqrt N
\]
by Cauchy–Schwarz for product terms. Likewise for bracket (6) scaled by N, parent \(E|S_j-m_j|\le C/\sqrt N\) gives uniform-in-t L¹ bracket convergence to \(kl m_{k+l-2} t\). This includes c_N varying in a compact interval [-1,0] with c_N>−1, replacing limiting bracket moments by m(c_*), since parent centered recurrences polynomial and uniformly bounded. In all cases D matrix positive semidefinite by moments/limit of positive brackets; no nonsingularity assumption. 

The continuous-martingale FCLT yields convergence of M_N to Brownian vector with covariance D, jointly with the static initial vector to an independent Brownian driver. Here is a precise justification of independence, not merely marginal Brownian convergence: include initial vector in the filtration and use tightness of (Z_N(0),M_N), with martingale tightness from deterministic bracket convergence. All fixed bracket powers needed for UI bounded by stationary polynomial moment estimates. E.g. \(E\langle M_{N,k}\rangle_T^2\le C_T\) by Jensen and moment bounds, so \(E\sup|M_{N,k}|^4\le C\) by BDG. Bracket UI similarly. For each convergent subsequence, pass the martingale and product-minus-bracket identities against bounded continuous functions of initial vector and finitely many past values, using continuous-path limit and UI. Monotone class then gives Brownian martingale with deterministic covariance in filtration enlarged by initial vector; multivariate Lévy characterization (or projected scalar exponential martingales) gives independent increments independent of that initial vector, including possibly degenerate D. This proves desired joint convergence using only standard martingale FCLT and tightness, no hidden initial independence at finite N.

Parent static exact centered CLT gives initial vector limit Gaussian covariance C; for varying c_N→c_* the same centered recursion (7) of parent has polynomial coefficients bounded all along and by induction converges to Wick recurrence at c_*, so same conclusion (even at c*=-1 with degenerate covariance). The matrix A_N→A, and vanishing integrated remainders give convergence of the integral equation in continuous topology by continuous dependence/Gronwall for linear systems on a fixed finite interval. E.g. solution map from initial, continuous martingale driving path and integrated remainder is \(z(t)=z(0)+m(t)+r(t)+\int_0^t A z(s)ds\), globally Lipschitz on compact time horizon for fixed bounded A. Hence exact OU limit (3)-(4).

Since each finite N process is stationary, limit finite-dimensional laws stationary. Linear OU drift A stable (negative diagonal triangular), covariance C solves Lyapunov equation and unique stationary covariance \(C=\int_0^\infty e^{tA}D e^{tA^\top}dt\); lag covariance as stated. Parent C recursion agrees by stationarity, not an independent inconsistent covariance choice. For c_*=-1, m_0=1 and all positive m_k=0 by parent recurrence. D then only D_11=1. A row k≥3 couples coefficient \(k(k-1)/2-k=k(k-3)/2\) to Z_{k-2}, so for k=3 that coefficient zero, enabling first-moment OU coordinate independent of others; k=2 drift −Z2 no lower active. For all k≥2, stable triangular subsystem with zero drive and no input from Z1, hence stationary limit identically0. Correct collapsed-limit interpretation does not claim finite N measure at c=-1.

## 6. Uniform stationary empirical convergence

From process tightness of each fixed normalized Z_{N,k}, \(\sup_{t\le T}|S_{N,k}(t)-m_k(c_N)|\to0\) in probability. For any subsequence choose further subsequence with almost sure uniform convergence simultaneously for each nonnegative integer k by diagonal selection (probability convergence plus countability). On this event, if empirical measures failed uniform weak convergence, choose times t_N with distance bounded below in a metric for weak convergence. Uniform second moments bound tightness and uniform higher even moments supply uniform integrability of each power for this time sequence. Every weak subsequential limit must therefore have all moments m_k(c_*). Parent AWK moment determinacy for c_*>−1; at c*=-1 second moment0 implies δ_0. Contradiction. For fixed real p≥1, same higher even moments give uniform integrability of |x|^p under chosen time sequence, so weak limit plus moment convergence implies W_p convergence. This argument proves uniform convergence in probability for each finite p by subsequence criterion. For 0<p<1 if desired bounded metric moment convergence follows similarly, but ordinary Wasserstein claim uses p≥1.

This proves actual equilibrium process existence and stationary AWK identification for a rigorously specified natural attractive form, exact finite ordered-spectrum/Poincaré and all polynomial dynamic fluctuations. Prior static proof credited, positive Dyson moment-process prior credited, no unsupported equivalence to every collision-push convention, discontinuous or sticky alternatives, or pathwise uniqueness claim. Ordered process constructed for stationary/quasi-every initial points, not all initial states, no finite-N c=-1 dynamics or beyond-critical collapse theorem, no first-priority claim or experimental assertion.

The algebraic negative-multiplicity Dunkl Hermite spectral structure is prior; the specific stationary ordered diffusion and dynamic limit are the scope of this packet.
