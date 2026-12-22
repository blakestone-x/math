# Actual leading complex projection reproductions cancel under the rare-state measure

The exact complex entropy integral of the previous note can be applied at **leading** order to a regularized complex eigenprojection in the actual selected stationary system. The result establishes separate vanishing of its leading reproduction and trim corrections. It is not the finer projection-rate estimate needed for speed beyond leading order.

Put \(s_0=\ln2\) and let \(v_N^{\rm int}\) denote speed in integer-coordinate units. Fix deterministic \(\theta=\theta_N\) with \(\theta L\to\pi\). In a current linear logarithmic mass reference \(h(W)=\log_2[(4\pi^2/3)W/(NL^2)]\) define complex normalized sums
\[
 z=\sum p_i e^{i\theta(X_i-h(W))},\qquad
 V=\frac1W\sum_{\rm candidates}2^X e^{i\theta(X-h(W))},\qquad
 U=\frac1W\sum_{\rm candidates}2^X .
\]
Use R as the actual selected raw ratio \(W'/W\), \(z_U=V/U\), and \(z_T=\sum_{\rm selected,next}2^X e^{i\theta(X-h(W))}/W'\), i.e. all complex vectors in the old angle frame for the present step. Choose a fixed smooth radial function \(\varphi:\mathbb C\to\mathbb R\) on the closed disk slightly larger than unit radius, with bounded first and second derivatives, that equals \(\ln|z|\) when \(|z|\ge a\), for a fixed \(0<a<1/4\). It can be taken constant near zero and smoothly interpolated across the remaining annulus. Define realized corrections
\[
 \mathcal R_N=\ln U+\varphi(z_U)-\varphi(z)-\ln\cos\theta,\qquad
 \mathcal T_N=\ln(U/R)+\varphi(z_U)-\varphi(z_T).
\]
Their exact stationary equation is
\[
 s_0 v_N^{\rm int}=\ln\cos\theta+E\mathcal R_N-E\mathcal T_N .
\tag{1}
\]
Indeed their difference plus \(\ln\cos\theta\) equals \(\ln R+\varphi(z_T)-\varphi(z)\); \(\varphi\) is radial, so its second term is the stationary same-shape observable at the next time irrespective of the angle origin.

**Theorem.** Under the proved stationary rare measure and local profile laws,
\[
 L^2 E\mathcal R_N\longrightarrow0,\qquad
 L^2 E\mathcal T_N\longrightarrow0 .
\tag{2}
\]
Thus the leading slowdown in (1) arises entirely from the eigenvalue \(\cos\theta\), with neither mean residual contributing at the \(L^{-2}\) scale. No \(L^{-3}\) bound or fine logarithmic speed shift follows merely from this argument.

## Reproduction residual outside bounded rare states

Let \(V_2=\sum p_i^2\). The conditional exact mean of (U,V) is \((1,\cos\theta\,z)\) since the critical tilted first-moment jump law is symmetric, and its conditional total coordinate variance is at most \(CV_2\) by independence and bounded families. On the compact domain \(1/2\le u\le4,\ |v|\le u\), the smooth function
\[
 F(u,v)=\ln u+\varphi(v/u)
\]
has bounded second derivatives (v is two-dimensional real). Taylor around the conditional mean then gives
\[
 |E[\mathcal R_N\mid{\rm cloud}]-
      [\varphi(\cos\theta\,z)-\varphi(z)-\ln\cos\theta]|\le C V_2.
\tag{3}
\]
The domain is convex and lies within u bounded away from zero, so the multivariate Taylor bound is legitimate. The deterministic bracket in (3) is zero when \(|z|\ge2a\) and \(\theta\) is small; otherwise its absolute value is \(O(\theta^2)\) by smoothness. Ordinary stationary sine profile in the linear reference gives \(z\to i c\) in probability, \(c=\pi/4\). Hence the bracket contributes \(o(L^{-2})\) to expectation globally, without any scaled bound on the probability of a small complex projection. (Its deterministic magnitude already contains \(L^{-2}\).)

Also the entire stationary rare Jensen measure is tight in bounded \(W_{\rm rel}\) ranges and \(J_N\ge c_0 V_2\). Thus the iterated limsup of \(L^2E[V_2 1_{W_{\rm rel}>M}]\) is zero as M→∞. By (3) the mean reproduction residual outside these ranges is negligible at the leading scale.

## Reproduction residual on the full leading rare measure

As shown in the actual selected terminal Palm enrichment (linear center motion note), the compact-start exact terminal-tip conditional law has packet \(\widehat P_i\), tip mass A and background dust mass B; its old-frame complex numerator normalized by the terminal tip is asymptotic to \(-A+i cB\), with \(c=\pi/4\). This follows from the same-label weighted TV bracket, ordinary sine cosine/sine tests, and the whole winning-root packet at terminal high K. Under fresh families its untrimmed complex numerator tends to \(-\widetilde A+i cB\); dust marked fluctuations vanish, and bounded packet multipliers transfer via the weighted packet norm. Thus in the full rare measure (by the good-start Jensen-budget saturation), conditional on A,B,P and fresh marks,
\[
 z\to\frac{-A+i cB}{A+B},\quad
 z_U\to\frac{-\widetilde A+i cB}{\widetilde A+B},\quad
 U\to\frac{\widetilde A+B}{A+B}.
\]
Both limiting normalized complex moduli are bounded below by \(\min(1,c)/\sqrt2>1/2\); the chosen regularization is therefore inactive in this limit. Since \(\mathcal R_N\) is a uniformly bounded realized test, its restriction to bounded \(W_{\rm rel}\le M\) is dominated by \(C_MJ_N\), so the enriched full rare measure yields
\[
 L^2E[\mathcal R_N1_{\{W_{\rm rel}\le M\}}]\to
 c_i\int_0^\infty E\left[
  1_{\{A+B\le M\}}
   (\ln|-\widetilde A+i cB|-\ln|-A+i cB|)
                         \right]\,dB .
\tag{4}
\]
The mass boundary M has no atoms in the limiting rare measure. In (4), conditional marked expectation is understood first. Its integrand is bounded in conditional absolute expectation by \(C\mathcal J(P,B)\) **after** taking the signed conditional expectation (a Taylor bound about the mean mark sum, as in the complex entropy identity). The integral is therefore convergent on letting M→∞ by the exact entropy normalization, and vanishes by the complex entropy identity with \(\phi=\pi\). Together with (3) for complementary states, this proves the first statement of (2).

## Trim residual at leading scale

Pointwise \(|\mathcal T_N|\le C r\), where \(r=(U-R)\) is actual discarded critical mass relative to old W: both real ratios are bounded below, and \(|z_U-z_T|\le C r\), so use the global Lipschitz bound for \(\varphi\). Thus \(L^2\mathcal T_N\) is UI by critical raw trim UI. It suffices to show convergence in probability to zero. In ordinary stationary typical states, \(z\to i c\), \(U,R\to1\), actual untrimmed and post complex projections tend to the same \(i c\), and \(L^2r\) is tight. The discarded weighted complex numerator relative to W is \(r(1+o_P(1))\) as a complex number: proper local trim profile puts its weighted position at bounded distance from the old mass center in probability, so its phase \(\theta(X-h(W))\to0\) in weighted probability. More explicitly, restrict high discard coordinates with the proper local cutoff and use geometric negative weighted tails and the denominator \(L^2r\) bounded away from zero in probability (the limiting Y has positive lower support). Uniformly bounded complex phase factors then give the stated approximation. On typical states the radial regularization is inactive for both normalized vectors. Their raw complex log modulus difference is then
\[
 \mathcal T_N
   =\ln|V|-\ln|V-r(1+o_P(1))|
   =\operatorname{Re}\!\left[\frac{r(1+o_P(1))}{V}\right]+O_P(r^2)
\]
by expansion away from zero; \(V\to i c\), so the real part divided by r tends to zero. Thus \(L^2\mathcal T_N\to0\) in probability, and UI gives the second part of (2).

This proof makes the leading rare reproduction cancellation applicable to the actual process (not just a limiting packet integral), and avoids small-complex-projection singularities by a fixed radial regularization. Getting the next rate would require, among other issues, a first-order angle expansion of the ordinary sine cloud and a quantitative error rate for the rare complex renewal contribution; neither is supplied by (2). In particular a rate of \(\phi-\pi\) cannot be substituted into the exact analytic angular identity without uniform next-order control of the actual Palm approximation.


Independent cold audit verified the exact stationary radial identity, compact Taylor domain, rare Fourier enrichment and both mean residual limits.