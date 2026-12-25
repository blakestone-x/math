# Arbitrary marginals with vanishing predictive density ratios and nonnormal normalized sums

Candidate research manuscript, December 25, 2026. Independent audit and priority outstanding.

## 1. Source, prior, and strengthened theorem

L. Pratelli and P. Rigo, Classical central limit theorem via conditional expectations, Statistics & Probability Letters 234 (2026), 110689, DOI 10.1016/j.spl.2026.110689, final PDF https://cris.unibo.it/bitstream/11585/1044374/2/1-s2.0-S0167715226000532-main.pdf , ask on printed p.2 whether vanishing one-step predictive means imply the CLT for pairwise independent identically distributed centered real variables of finite nonzero variance, and in Remark 10, p.5, whether convergence of predictive laws to a deterministic measure is sufficient under their stated variance and integrability conditions. Our companion sign-counterexample manuscript answers both negatively, even for arbitrary fixed finite independence order and uniform predictive bias at the critical n^-1/2 rate. We show that these phenomena persist for *every* non-point-mass marginal distribution of finite second moment, even for vectors, with an explicit uniform predictive density ratio bound.

Basic nonnormal CLT counterexamples with arbitrary finite variance margins are prior: in particular Martin Raič, A completion of counterexamples to the classical central limit theorem for triplewise independent and identically distributed random variables, Statistics & Probability Letters 226 (2025), 110508, DOI 10.1016/j.spl.2025.110508, arXiv:2504.04620, proves arbitrary nondegenerate finite-variance marginals for triplewise independence (with convergence to a nonnormal law and scope for higher independence). In fact Raič (the arXiv PDF at https://arxiv.org/pdf/2504.04620v1, §1 Proposition 1.3, Theorem 1.4, §2 equations (2.1)–(2.2), Theorem 2.1 and Remark 2.2; the typeset version uses the sequential numbering Proposition 3 and equations (3)–(4)) already contain the real-valued two-component channel and the Gaussian-convolution limit/non-normality mechanism, building on Avanzi et al. and Boglioni Beaulieu–Lafaye de Micheaux–Ouimet. The mixture and independent Gaussian noise arguments below are those prior ingredients, reconstructed in vector form. The distinct predictive contribution is the posterior contraction of the new sign counterexample's uniform predictive bias through the actual observed filtration, yielding an entire density-ratio bound. The original Pratelli–Rigo paper explicitly discusses earlier finite-independence counterexamples and their failure of its predictive mean assumption. Our distinct addition is the simultaneous arbitrary-margin construction with uniform control of predictive means and entire predictive density ratios, plus any fixed finite independence order. We make no priority claim for ordinary arbitrary-margin CLT failure.

**Theorem.** Let d≥1 and let F be a probability law on R^d, not concentrated at one point, with finite second moment. Let m=∫x dF, Σ=Cov(F). For every integer k≥2 and C>0 there exists a sequence X_i∈R^d, each with law F, such that:

1. Every subcollection of at most k distinct variables is mutually independent.
2. Let A_n=σ(X_1,…,X_n) and α_n=Law(X_{n+1}|A_n), with A_0 trivial. There is a version of the conditional measures for which α_n≪F almost surely and, simultaneously at all n≥0,
\[
\left\|\frac{d\alpha_n}{dF}-1\right\|_{L^\infty(F)}\le \frac C{\sqrt{n+1}} .
\]
In particular total variation in supremum-event convention is at most C/(2√(n+1)), and for every F-integrable scalar or vector function f the conditional mean differs from ∫f dF by at most C∫||f||dF/√(n+1). Thus mean and second moment predictions converge at that rate, and the bound implies weak convergence to the fixed law almost surely.
3. Cov(∑_{i≤n}X_i)=nΣ exactly. Along a deterministic subsequence N_j, the centered sum divided by √N_j converges in law to a non-Gaussian vector aY+G, where a∈R^d is nonzero, Y is a mean-zero variance-one nonnormal real law, and G is an independent centered Gaussian vector of covariance Σ−aa^T. This covariance is positive semidefinite; the full limit covariance is Σ.

Thus the classical multivariate CLT with covariance Σ fails. In d=1 after centering and dividing by standard deviation this refutes both source statements for each possible finite nonzero variance marginal. No stationarity or full-sequence convergence is asserted.

## 2. Sign input and construction of the marginal channel

We use the following theorem in the companion sign manuscript (same research program), Pratelli-Rigo-Both-Predictive-CLT-Questions-Fixed-Order-Independence-Sharp-Predictive-Rate-Counterexample-Prior-Corrected-v2-Review-20261225.md, SHA256 87c06d89be7b29373aa3898ea7fc6a907b5ee076c840095bb2540d48e9177100 (attribution-only update to credit Raič from the independently audited sign theorem). For every k≥2 and c>0 there are fair signs ε_i taking ±1, exactly k-wise independent, with deterministic endpoints N_j→∞ such that
\[
|\mathbb E(\epsilon_{n+1}\mid \epsilon_1,\ldots,\epsilon_n)|\le c/\sqrt{n+1}\quad\text{a.s.},
\qquad
\frac{\sum_{i=1}^{N_j}\epsilon_i}{\sqrt{N_j}}\Rightarrow Y.
\]
Here Y has mean zero, variance one and a non-Gaussian law with bounded positive smooth weight relative to the standard Gaussian. The companion proof uses independent rapidly increasing blocks of fair signs with positive bounded cosine weights on their standardized block sums, solving exact finite moment covariance equations to realize k-wise independence while retaining uniform predictive bias. This companion result is a dependency; it is not claimed anew here.

Choose a linear functional ℓ:R^d→R such that U=ℓ(X−m), X∼F, is not almost surely constant; such a coordinate functional exists since F is not a point mass (equivalently Σ≠0). Let h(x)=[tanh(ℓ(x−m))−∫tanh(ℓ(y−m))dF(y)]/2. Then |h|≤1 and ∫h dF=0. Fix η∈(0,1), for example η=1/2. Define the two probability laws
\[
dF_s(x)=(1+s\eta h(x))\,dF(x),\quad s\in\{-1,1\},\qquad
a=\eta\int(x-m)h(x)\,dF(x).
\]
The densities are bounded between 1−η and 1+η, so both laws have finite second moment, and their mean vectors are m+s a. Also a is nonzero: with U' an independent copy of U, 
\[
\ell(a)=\frac\eta2\operatorname{Cov}(U,\tanh U)
=\frac\eta4\mathbb E[(U-U')(\tanh U-\tanh U')]>0 .
\]
The random product is nonnegative by strict monotonicity and positive when U≠U', an event of positive probability. It is integrable since tanh bounded and U integrable.

First draw the full sign sequence with the companion law using c=C/η (or smaller). Conditional on that sequence draw X_i independently with respective laws F_{ε_i}. Existence follows from countable product kernels, or by independent uniform random variables sampling the fixed probability measures on the standard Borel space R^d. Each X_i has unconditional law (F_++F_-)/2=F. For any d'≤k distinct indices and Borel sets B_i, conditional independence gives joint probability E∏ F_{ε_i}(B_i). The selected signs are independent fair signs, hence this factors as ∏F(B_i). This proves exact k-wise independence and, since k≥2, covariance additivity.

## 3. Predictive density ratio on the actual observed filtration

Write E_n=σ(ε_1,…,ε_n) and b_{n+1}=E(ε_{n+1}|E_n). Conditional on the past signs E_n, the observations X_1,…,X_n are sampled using only those signs and independent channel randomness, so they are conditionally independent of ε_{n+1} given E_n. Explicitly, for any bounded A_n-measurable test function g(X_1,…,X_n), its conditional expectation given the complete sign sequence is a function of ε_1,…,ε_n alone; integrating against ε_{n+1} and then conditioning on E_n proves the claimed conditional independence identity. Therefore
\[
\mathbb E(\epsilon_{n+1}\mid A_n)=
\mathbb E[b_{n+1}\mid A_n]=:\widehat b_{n+1},
\qquad |\widehat b_{n+1}|\le c/\sqrt{n+1}.
\]
Here tower conditioning is through E_n∨A_n followed by A_n, not an assumption that A_n is included in E_n. Conditional law of the next X_{n+1} given full signs and observed past is F_{ε_{n+1}} by independent channel sampling. Hence for every Borel B,
\[
\alpha_n(B)=\int_B [1+\eta h(x)\widehat b_{n+1}]\,dF(x).
\]
This defines a probability-valued kernel simultaneously for all B, since h is bounded and centered, and is a regular conditional version by the tower property just proved. The sign bound holds simultaneously in n by a countable intersection; choosing corresponding bounded versions of conditional expectations yields the same for the density ratios, with rate η c≤C. No density of F relative to Lebesgue measure is needed (F can be discrete, mixed or singular). The total variation bound follows from half the integral of the absolute centered density difference; the prediction bound for all F-integrable f follows by integrating its norm. No additional moment assumption is needed for f(x)=x or f(x)=x x^T because E||X||² finite.

## 4. Conditional noise limit and nonnormality

Set R_i=X_i−m−a ε_i and let v_s=Cov_{F_s}(X), a positive semidefinite matrix. Conditional on all signs, the R_i are independent centered vectors distributed according to one of two fixed laws with covariance v_{ε_i} and finite second moment. Since equal mixture of F_± is F, total covariance gives
\[
\tfrac12(v_++v_-)=\Sigma-aa^T=:V\ge0.
\]
Moreover n^-1∑_{i≤n}v_{ε_i} = V + (v_+−v_-)(∑_{i≤n}ε_i)/(2n) tends in L² entrywise to V, because pairwise independence gives variance n for the sign sum. This guarantees conditional averaged covariance convergence in probability; no uniform-in-n almost-sure assertion is needed.

For completeness the conditional Lindeberg quantity for any ξ>0,
\[
\frac1n\sum_{i\le n}\mathbb E[\|R_i\|^2\,1_{\{\|R_i\|>\xi\sqrt n\}}\mid (\epsilon_\ell)_{\ell\ge1}],
\]
is bounded by the maximum of its two one-coordinate tails under the fixed centered laws F_s shifted by m+s a, and tends to zero deterministically by finite second moments. We verify the stronger asymptotic independence of noise and sign limit directly with characteristic functions. For fixed t∈R^d define φ_s(u)=E[e^{i u^T R_i}|ε_i=s]. With only finite second moment, Taylor expansion under expectation yields
\[
\phi_s(t/\sqrt n)=1-\frac1{2n}t^T v_s t+o(n^{-1}),
\]
uniform over the two signs. Indeed the centered linear term is zero, and the second-order remainder is o(|t^TR_i|²/n) pointwise with a fixed multiple of that quantity dominating, allowing dominated convergence. For n large these characteristic values lie in the disc of radius 1/2 around one, where the principal logarithm equals z−1+O(|z−1|²), so multiplication of the independent conditional factors yields
\[
\Psi_n(t):=\mathbb E[\exp(i t^T\textstyle\sum_{i\le n}R_i/\sqrt n)\mid(\epsilon_\ell)_{\ell\ge1}]
=\exp[-\tfrac12t^T(n^{-1}\textstyle\sum_{i\le n}v_{\epsilon_i})t+o(1)].
\]
The error is uniform in the complete sign sequence since only two factor types occur. It follows that Ψ_n(t)→exp(−t^T V t/2) in probability and in L¹ (boundedness |Ψ_n|≤1). This includes degenerate V; a centered Gaussian with covariance V still exists as a linear image of a standard Gaussian.

Write Z_n=∑_{i≤n}ε_i/√n. Along the deterministic endpoints N_j from the companion sign theorem, Z_{N_j}⇒Y. For any real u and t∈R^d,
\[
\mathbb E e^{iu Z_{N_j}+i t^T\sum_{i\le N_j}R_i/\sqrt{N_j}}
=\mathbb E[e^{iu Z_{N_j}}\Psi_{N_j}(t)]
\longrightarrow \mathbb E e^{iuY}\,\exp(-t^T Vt/2).
\]
Thus the joint convergence to (Y,G) with independent components follows from the characteristic-function continuity theorem. Since the centered observation sum is aZ_n + ∑R_i/√n, it converges along endpoints to aY+G.

This law is not Gaussian. Choose t with t^T a≠0; if the projection t^T(aY+G) were Gaussian, its mean and variance (finite by construction) would be 0 and t^TΣt. Independence gives its characteristic function at real z as φ_Y(z t^Ta) exp(−z² t^T Vt/2). Comparing to a Gaussian of variance t^TΣt and dividing by the nowhere-zero Gaussian factor would force φ_Y(z t^Ta)=exp(−z²(t^Ta)²/2) for all z, i.e. Y standard Gaussian, a contradiction. Thus no Gaussian full-sequence limit can hold. This argument does not require Σ invertible.

## 5. Source consequences and a stationarity contrast

For d=1 with arbitrary finite positive variance, center and normalize F by its standard deviation so mean zero and variance one. Then each X_i has that law, pairwise independence gives Var(sum)=n, square variables uniformly integrable since marginal law is fixed, predictive conditional mean tends to zero in every finite L^p and almost surely by the uniform bound, and predictive conditional laws converge to deterministic F even in total variation. Thus all source constraints (3),(4),(8),(9) hold simultaneously for each such fixed marginal, and the nonnormal subsequential law proves failure of the ordinary CLT. For any C>0 the density ratio bound can be made that small without setting η or sign tilt to zero, so the limit remains genuinely nonnormal. Source positive theorem with little-o predictive means is not contradicted.

The nonstationarity is essential for the second source question with deterministic predictive limit: here is an elementary contrast, not claimed as new. If a strictly stationary sequence has E[f(X_{n+1})|A_n]→∫f dF in probability for every bounded continuous f with F a deterministic distribution, then it must be iid F. To see this, boundedness upgrades convergence to L¹. For fixed m≥1 and n≥m, the conditional expectation given only the last m observations X_{n-m+1},…,X_n is a conditional expectation of that given A_n. Its L¹ distance from ∫f dF is no greater than the full-past expectation's distance. By stationarity the last-m expression has the same law as E[f(X_{m+1})|A_m], whose distance must therefore be zero. The unconditional law is F by taking expectations and using stationarity (and bounded test functions); then the fixed-past equality for all bounded continuous f determines the fixed conditional probability measure (take a countable convergence-determining class), and each next observation is independent of its previous observations. This yields iid. Our constructions do not assume stationary and do not evade this restriction by changing the observed filtration.

## 6. Matching little-o positive statement

For comparison, the critical exponent is sharp for every such marginal in this density-ratio formulation. Suppose instead every X_i has law F of finite second moment and the actual conditional density ratios satisfy deterministic essential-supremum bounds δ_n=o(n^-1/2) (for all sufficiently large n). Then a classical CLT for the centered sums follows, with covariance Σ, even without finite-order independence. This is a direct martingale specialization of the source's positive result in dimension one, not a separate novelty claim.

Write D_i=E(X_i−m|A_{i−1}). The bound gives ||D_i||≤δ_{i−1}∫||x−m||dF eventually; summing a fixed initial prefix and using ∑_{i≤n}i^-1/2≤2√n proves ∑D_i/√n→0 in probability (the initial finitely many D_i are integrable). The centered martingale increments M_i=X_i−m−D_i have conditional covariance E[(X_i−m)(X_i−m)^T|A_{i−1}]−D_iD_i^T. The conditional second moment differs from Σ in norm by at most δ_{i−1}∫||x−m||²dF for all sufficiently large i, and D_i→0 uniformly for those i. Thus their averaged predictable covariance converges to Σ in probability, with initial finite terms negligible. For each ξ>0 and all sufficiently large i, ||D_i|| bounded by a fixed constant, and the conditional law of X_i is dominated by 2F. Consequently for n large the conditional expectation of ||M_i||² 1_{||M_i||>ξ√n} is at most a fixed multiple of ∫_{||x−m||>ξ√n/2}(||x−m||²+1)dF, uniformly in those i; it tends to zero by finite second moment. The finitely many early increments give negligible contribution divided by n in probability since conditional second moments are a.s. finite. The conditional Lindeberg condition follows. The scalar martingale CLT for each direction, Cramér–Wold and Slutsky then give a centered Gaussian vector with covariance Σ. This shows that arbitrarily small O(n^-1/2) uniform density control cannot be substituted for o(n^-1/2), exactly matching the constructed obstruction.

## 7. Priority and scope

Primary source Pratelli–Rigo DOI10.1016/j.spl.2026.110689 and exact final PDF above. The arbitrary-margin finite-independence CLT counterexample of Raič DOI10.1016/j.spl.2025.110508 / arXiv:2504.04620 is credited, specifically the mixture mechanism and Gaussian convolution in §2 Theorem 2.1/Remark 2.2 of the directly checked arXiv PDF (and its quantile mixture existence Prop.1.3 and arbitrary-margin Thm.1.4; alternate article numbering for the mixture appears as Proposition 3 and equations (3)–(4)); earlier work includes Janson 1988, Pruss 1998, Bradley–Pruss 2009, Avanzi et al. 2021 (DOI10.1016/j.jmaa.2021.124982) and standard conditional sampling and characteristic-function arguments. The companion sign theorem of the research program is an essential dependency; the new candidate is the arbitrary vector margin lifting retaining exact fixed-order independence, uniform entire predictive density-ratio convergence at arbitrarily small critical constant, and explicit independent Gaussian convolution obstruction. No claim of stationary examples or whole-sequence nonnormal convergence, no peer review or formal verification. Indexed December 25, 2026 source/prior search distinguishes ordinary finite-independence counterexamples from the added predictive constraints. On December 25, 2026 an independent worker checked the direct WRS title/summary query 'Pratelli Rigo arbitrary marginal predictive CLT' (zero works), and full-text query 'Pratelli Rigo arbitrary marginal predictive density' (zero pages among 12,635 PDF versions). Priority remains provisional.
