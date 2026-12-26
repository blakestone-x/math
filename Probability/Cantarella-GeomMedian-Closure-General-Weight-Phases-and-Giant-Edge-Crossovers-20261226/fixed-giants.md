# A complete total-variation phase diagram for any fixed number of sublinear giant edges in geometric-median closure

**Review status:** Independently internally mathematically audited; original frozen source SHA256 `2386abc7a3be39696749331b7d180fce5c711cbadb1d1c02514c97ccc6030c53`. No external peer review or settled priority.

26 December 2026. Companion to the exact original geometric-median closure results and single-giant crossover (18,666B SHA63c6bfac2f60577abf04dd9d278d76592124080ba4d66cb67ea52cd3a8524690), with its independently checked matched-mean bridge argument. Primary Cantarella–Chapman–Reiter–Shonkwiler, arXiv1806.00079, J. Phys. A 51 (2018) 434002, source Conj22 §6. This gives simultaneous giant-geometry Gibbs tilt and conditional quadratic-likelihood crossover for arbitrary fixed number of distinguished sublinear edges. It is the same source program, not an extra named-problem count. Original chart and Fourier LLT arguments credited to preceding audited manuscripts. Prior priority remains provisional; no external acceptance or finite-n equality.

## 1. The exact classification

Fix d≥2 and integer k≥1. Take m unit edges and k distinguished edges of lengths w_{mi}>0, 1≤i≤k, with max_i w_{mi}/m→0. Let P_m be original common-shift geometric-median closure subprobability and Q_m the normalized induced Euclidean edge-vector Riemannian volume as in source. Put
\[
 b_{m,ij}=w_{mi}w_{mj}/m,\quad B_m=\max_{i<j}b_{m,ij}\ (B_m=0\text{ if } k=1),\qquad H_m=\sum_iw_{mi}^2/m^{3/2},
\]
and σ_d²=d²/[2(d−1)³(d+2)].

Acceptance P_m(M_m)→1 without further conditions. Define P_m^*=P_m/P_m(M_m). If max(B_m,H_m)→∞, then dTV(P_m^*,Q_m)→1. Along any sequence with b_{m,ij}→b_{ij}<∞ for all pairs and H_m→h<∞, let E_1,...,E_k be independent uniform sphere directions and Z be an independent standard normal. Define
\[
 G_b(E)=\frac{\exp(-d\sum_{i<j}b_{ij}E_i\cdot E_j)}
 {\mathbb E\exp(-d\sum_{i<j}b_{ij}E_i\cdot E_j)} .
\]
Then the exact limit is
\[
 1-\mathbb E\min\{1,G_b(E)\exp(h\sigma_d Z-h^2\sigma_d^2/2)\}.\tag{1}
\]
In particular for arbitrary arrays the unbiased criterion is exactly B_m→0 and H_m→0, and asymptotic complete separation holds exactly when max(B_m,H_m)→∞. These statements allow arbitrary subsequences and arbitrary divergent/oscillatory distinguished edge lengths, including weights tending zero.

This recovers the single-giant m^(3/4) crossover, and introduces a genuinely different interaction scale: any pair whose length product is of order m creates a nontrivial Gibbs weight of their relative angle; length product ≫m forces complete separation, even if all individual giant lengths are o(m^(3/4)). For example two equal giants of size λ√m have finite nontrivial b=λ² and h=0, whereas two of size m^.6 have h→0 but b→∞ and TV→1. One giant of size m^.7 and another of size m^.2 remains unbiased (both B,H→0). No claim for k growing, linear-size distinguished edges, corrected median, or growing d.

## 2. Conditional reference bridges and uniform estimates

Write e=(e_1,...,e_k) for distinguished closed directions and μ=σ^{⊗k} for independent uniform directions. Define s(e)=Σw_i e_i, a=||s||/m, e_0=s/||s|| when s≠0, and arbitrary e_0 when s=0. Uniformly over e, a≤Σw_i/m=o(1). The m unit directions v have sum −s. Introduce mean-matched von Mises–Fisher density p_{a,e_0}(v)∝exp(−κ(a)e_0·v), and mean-matched ray density q_{a,e_0}=J(x_0,v) with x_0=ξ(a)e_0; at a=0 these are both uniform and independent of e_0. As derived in the single-giant proof,
\[
 κ(a)=da+O(a³),\quad ξ(a)=da/(d-1)+O(a³),\quad E_pv=E_qv=-ae_0.
\]
Let B_p(e),B_q(e) be their exact coarea bridges of m directions to sum −s. Because the vMF product likelihood is constant on the fiber, B_p equals uniform small-edge bridge. All normalizers and estimates of the single-giant proof are uniform in e for the present arrays: rotational invariance eliminates e_0, and any sequence 0≤a_m≤Σw_i/m→0 obeys the same uniform triangular-array Fourier LLT. Concretely the normalizers p_{r}(−s) for sums of m independent r=p,q satisfy
\[
 \sup_e |m^{d/2}p_r(-s)-(d/(2\pi))^{d/2}|\to0.
\]
Half-block centered-sum density sup bounds O(m^(-d/2)) and whole normalizer lower give uniform bounded conditional marginal density relative to independent half-block product. Thus centered empirical sums of any bounded test b_a are O_P(√m||b_a||∞), uniformly over e. This follows by transferring half-block Chebyshev and adding; no false equality of conditional and independent means. Exact fiber disintegration follows two-block coarea, since critical block values lie on finitely many spheres null under the opposite continuous sum density, as in the preceding proof. For the quadratic test
\[
 h_{e_0}(v)=-\frac{d²}{2(d-1)²}[(e_0\cdot v)^2-1/d],
\]
its centered conditional CLT holds under both B_p and B_q, variance σ_d², uniformly along a→0. The mixed Fourier proof uses uncorrelatedness with v at limiting uniform, uniformly smooth amplitudes e^{iθ h/√m}, small-frequency shifted variance bound, strict compact annulus gap, and stationary-phase high-frequency decay. These are exactly the single-giant proof estimates, applying to q as well since both smooth density families converge in derivative norms to uniform and share mean.

## 3. Original median closure is close to the independent-giants ray bridge

Let B be the uniform-direction weighted-zero-sum bridge on the entire k+m-edge polygon, with exact linear-sum coarea normalization p_all(0). Its disintegration over e has giant marginal density p_{unif}(−s)/p_all(0) relative to μ, and conditional B_p(e). Define reference P'_m=μ(de)B_q(e)(dv). Because p_q(−s)>0 uniformly at normalized scale, this reference is well defined for large m. Multiplying the exact conditional ray likelihood by the inverse giant marginal gives
\[
 \frac{dP'_m}{dB}=\frac{p_{all}(0)}{p_q(-s)}\prod_{j=1}^m q_{a,e_0}(v_j).
\]
The original inverse chart, exact for arbitrary positive weights with regular noncollinear directions, then gives
\[
 f=\frac{dP_m}{dP'_m}
 =p_q(-s)\int_{|x|<1}\det H(x,e,v)
 \prod_{i=1}^kJ(x,e_i)
 \prod_{j=1}^m\frac{J(x,v_j)}{q_{a,e_0}(v_j)}\,dx,
 \quad E_{P'}f\le1.
\]
Here H=Σ_all(w_i/r_i)(I-v_iv_i^T), with w_i=1 for small edges and r_i the original ray radius. There is no density penalty from giant orientations in this expression: the exact bridge marginal cancels.

Restrict x=x_0+t/√m, ||t||≤R fixed. As in the audited single-giant proof the score E_q ∇logJ=0, its leading −(d−1)v cancels exactly under Σv=mE_qv, residual score O(a) has centered sum O_P(√m a), Hessian mean tends −(d−1)² I/d, and cubic Taylor remainder vanishes. These estimates are uniform in e. Thus small-edge likelihood product tends exp(−(d−1)²||t||²/(2d)) uniformly compact t in P' probability. Giant product J→1 because k fixed and ||x||→0 uniformly. Their contribution to H/m tends zero since Σw_i/m→0. Small empirical matrix concentration gives H/m→(d−1)I/d uniformly compact t in probability. Combined with p_q(−s) LLT, the local density f^R tends deterministic
\[
 L_R=(d/(2\pi))^{d/2}((d-1)/d)^d\int_{||t||\le R}e^{-(d-1)^2||t||²/(2d)}dt\uparrow1.
\]
Nonnegative mass saturation f≥f^R and E f≤1 yield E min(1,f)→1, E f→1 and E|f−1|→0. Hence acceptance→1 and TV(P_m^*,P'_m)→0 for every array in the theorem. This is a local integral and mass argument; no global moderate-deviation estimate or uncontrolled tail.

## 4. Actual uniform-volume law is close to a Gibbs mixture of vMF bridges

The induced weighted edge-volume Q has density J_w/E_B J_w relative to B, where J_w²=detΣ_all(I-v_iv_i^T). Uniform half-block covariance concentration conditional on e and k fixed give J_w/m^{d/2}→((d−1)/d)^{d/2} in B probability and L¹, so TV(Q,B)→0. Notice no comparability condition on giant weights needed, since this coarea Jacobian is unweighted in directions for the actual edge-vector metric.

Let M_0(κ)=∫exp(−κe_0·v)dσ(v), ψ=log M_0, and I(a)=κ(a)a−ψ(κ(a)), where ψ'(κ)=a. Then exact tilted sum density
\[
 p_{unif}(-s)=e^{-mI(a)}p_p(-s).
\]
Indeed on the whole fiber the product p/uniform ratio equals exp(mI(a)); coarea preserves it. Uniform LLT makes p_p(−s)=(d/(2πm))^{d/2}(1+o(1)) with relative error uniform over e. Thus giant marginal density relative μ is uniformly relative 1+o(1) to
\[
 G_m(e)=\frac{e^{-mI(||s(e)||/m)}}{\int e^{-mI(||s(e')||/m)}dμ(e')}.
\]
No restriction on size of normalization: dividing uniformly relative factors preserves relative closeness. Consequently TV(Q,Q'_m)→0 for Q'_m=G_m(e) μ(de)B_p(e)(dv).

Analytic spherical mgf and inverse function give I(a)=d a²/2+O(a⁴), and I'(a)=κ(a)=da+O(a³). Hence the function J(u)=I(√u), u≥0 small, has derivative d/2+O(u), uniformly including 0. Let u0=Σw_i²/m² (independent of e). Then by the mean value theorem,
\[
 m[I(||s||/m)-I(\sqrt{u_0})]
 =d\sum_{i<j} b_{m,ij}e_i\cdot e_j +O((\sum_iw_i/m)^2\sum_{i<j}b_{m,ij}),
\]
uniformly in e, even when b diverge. The bracket notation means J(||s||²/m²)−J(u0); both arguments nonnegative and ≤(Σw_i/m)². This removes the possibly huge purely diagonal energy, which cancels in G_m.

## 5. Divergent pair-product scale

If B_m→∞, extract any subsequence and further one with normalized pair products b_{m,ij}/B_m→β_{ij}∈[0,1], some β=1. The previous energy difference divided by B_m converges uniformly on product sphere to F(e)=dΣβ_{ij}e_i·e_j. This real analytic function is nonconstant: independent sphere directions give Var F=d Σβ²>0 because distinct unordered pair dot products are orthogonal even when sharing one index, and individual variance 1/d. The product of spheres for d≥2 is a connected real analytic manifold with smooth volume. A nonconstant real analytic function has each level set measure zero: in analytic charts use the first nonzero derivative locally and induction on dimension/Fubini (or the standard real analytic zero-set theorem). Thus μ{F=min F}=0. For every η>0 the set A_η={F≤min F+η} has positive measure by continuity and nonempty open sublevel, while its measure→0 as η↓0. Uniform energy convergence implies under G_m the complement of A_η has probability→0: compare numerator energy on F≥min F+η with denominator at F<min F+η/4, taking uniform error <η/8; ratio bounded by μ(A_{η/4})^{-1}exp(−B_m η/2). Consequently TV(G_m μ,μ)→1. As P' giant marginal μ and Q' giant marginal G_m μ, full TV→1. Compact extraction shows true along any sequence B_m→∞, not just coefficient-convergent ones.

## 6. Finite pair products and the conditional Gaussian experiment

If B_m bounded, then uniformly in e
\[
 \ell_m(e)=\sqrt m a²=||s(e)||²/m^{3/2}=H_m+O(B_m/\sqrt m).
\]
Along finite pair coefficient limits, uniform energy expansion shows G_m→G_b uniformly, positive and uniformly bounded above and below. Now if H_m→∞, conditional separation by the quadratic discriminator from single-giant theorem holds uniformly in e: under B_q its empirical h expectation exceeds that under B_p by a²(σ_d²+o(1)); fluctuations O_P(m^-1/2) uniform, and √m a²→∞ uniformly. Testing midpoint of the two product means (measurably depending on e) distinguishes P' and Q' with probability→1. This works on any bounded-B_m subsequence. Together with §5 and compact extraction this proves separation whenever max(B_m,H_m)→∞, even if neither individual scale diverges along the full sequence.

If H_m→h finite, use likelihood λ_a(v)=log(q/p)(v)=a²h_{e_0}(v)+O(a³), uniformly. Under p, E_pλ=−a⁴(σ_d²+o(1))/2; under q, E_qλ=+a⁴(σ_d²+o(1))/2 because E_qλ−E_pλ=E_p[λ(e^λ−1)]=a⁴(σ_d²+o(1)). Both follow from normalization and Taylor with uniform remainder. Under B_q, the centered remainder sum O_P(√m a³)=o_P(1), so log conditional dB_p/dB_q=−Σλ+log[p_q(−s)/p_p(−s)] converges to N(−h²σ_d²/2,h²σ_d²), using mixed conditional CLT under q and uniform LLT ratio. This convergence is uniform along e because a→0 and ℓ_m(e)→h uniformly, and the conditional law is rotation independent (including a=0, where log ratio exactly zero). Thus under P' the pair (e, log conditional LR) converges to independent E∼μ and the displayed normal: for a bounded continuous product test, uniform conditional expectation convergence follows sequential compactness of admissible a, then integrate in e. Tightness and product tests give joint weak convergence. Since G_m→G_b uniformly, the bounded continuous overlap min(1,G_m(e)exp(log conditional LR)) gives exactly (1). This uses bounded overlap, not uniform integrability of likelihood ratios.

For finite b,h, the limit overlap is strictly positive since G_b>0 and the exponential Gaussian strictly positive. It equals 1 iff the product likelihood is one a.s.: mean is one by normalization and independence, and min≤1 with mean1 forces equality. If h>0, independent nonconstant lognormal precludes equality. If h=0, equality iff G_b constant, equivalently every b_{ij}=0 by the variance argument in §5. Therefore TV limit zero exactly all b=0 and h=0. General subsequential compactness of the finitely many parameters in [0,∞] proves precise iff statements: if max scales fail to diverge, bounded subsequence gives strict positive overlap; if TV→0 but some scale fails to vanish, a divergent subsequence gives TV1 or a bounded nonzero profile yields positive TV. Conversely vanishing scales give (1)=0. This completes the full fixed-k sublinear distinguished-edge classification.

## Scope and attribution

All proofs use the original common-shift geometric median and actual induced Euclidean edge-vector metric. Earlier one-giant crossover is recovered exactly. Pair Gibbs tilt represents a different source of bias than conditional quadratic shift, and both are simultaneously characterized. No extension claimed for increasing k, w_i comparable to m, no arbitrary diffuse small-length arrays in this particular theorem, no corrected sampler beyond earlier results, no finite-n equality or external expert verification. Conventional prior checks from source/single-giant program credited; exact stronger priority remains provisional.
