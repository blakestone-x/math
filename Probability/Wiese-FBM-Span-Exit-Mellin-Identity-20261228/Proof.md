# Exact interval-exit/first-span identity for every self-similar process; all-H fBM and a correction to Wiese's Eq. (106)

Independently internally audited mathematical result. No priority guarantee or accepted erratum.

## Precise primary source

K. J. Wiese, *First passage in an interval for fractional Brownian motion*, Physical Review E 99, 032106 (2019), DOI 10.1103/PhysRevE.99.032106, arXiv:1807.08807v2 (19 February 2019), https://arxiv.org/pdf/1807.08807. Section II.C defines span as running maximum minus running minimum (Eqs.32–34) and the first time T_1 it reaches one. Section IV.I, printed p11, Eqs.104–106, conjectures extension to all orders/all H of a density relation between T_1 and the integrated interval exit-time density; Eq.107 then predicts
\[
 E T_1^n = (1+n/H)\int_0^1 E T_{\mathrm{exit}}(x)^n\,dx .
\]
The direct p11 screenshot confirms that the operator printed in Eq.106 is (1+(t/H)∂_t) on the integrated exit density. The source Eq.23 defines P_exit(x,t) as the exit-time density (not survival or accumulated exit). We prove that Eq.107 is exactly true, for every admissible H without expansion and even every real moment exponent above a sharp negative threshold. Eq.106 as printed is false; the correct operator is instead (1−1/H)−(t/H)∂_t. The present argument also gives an exact distributional product formula and is not a perturbative calculation. We do not call this an accepted journal erratum.

The source's previous Eq.36 already derives a Brownian span density from its boundary flux and scaling; Eqs.104–106 replicate the proposed differential operator. We credit that earlier calculation and Brownian span literature, including Feller (1951) and Daniels (1941), as explicitly cited by the source. The mechanism here is an elementary integrated-survival identity, not a novel theory of spans or small deviations. Standard Gaussian tools below are credited: terminal Gaussian bridge projection; Borell–TIS; fBM small ball exponential bound (or provide the elementary innovation argument). Conventional source-specific exact searches for Eq106/107, span/exit-time relation and correction, and domain-restricted recently indexed AI-proof/preprint search did not yield a direct later resolution, but priority remains provisional. Live exact repository search 1807.08807 in blakestone-x/math was empty before this work. The closely related 2020 reflected fBM and 2024 Siegmund duality papers concern different wall laws; no reliance on reflection is needed here.

## 1. Universal law

Let X be a real continuous process on [0,∞), X_0=0, H-selfsimilar in finite-dimensional law for H>0. Define
\[
 R_t=\max_{0\le s\le t}X_s-\min_{0\le s\le t}X_s,\quad
 \tau=\inf\{t:R_t\ge1\},\qquad
 T(x)=\inf\{t:x+X_t\notin(0,1)\}.
\]
Assume P(R_1>0)=1; R_1 finite by continuity. For independent uniform U on (0,1), let T_U=T(U). Then τ is finite and positive a.s., and
\[
 \tau\overset d= R_1^{-1/H},\qquad
 T_U\overset d= V^{1/H}\tau',
\]
where V is another uniform variable independent of τ', and τ' has the law of τ. This is a distributional identity, not an assertion that the actual pathwise ratio T_U/τ on the same trajectory is independent of τ.

Proof. For a fixed continuous trajectory, let M_t and m_t be its running maximum and minimum. Since X_0=0, m_t≤0≤M_t. The starting positions x surviving strictly through time t are precisely those in the interval (−m_t,1−M_t), intersected with (0,1). Its length is (1−R_t)_+, regardless of the endpoint convention, as U is continuous. Consequently
\[
 \Pr(T_U>t)=E(1-R_t)_+=E(1-t^HR_1)_+ .
\]
The second equality follows from selfsimilarity and continuity via finite rational samples. Similarly continuity and monotonicity of R give
\[
 \Pr(\tau>t)=\Pr(R_t<1)=\Pr(R_1^{-1/H}>t),\quad t>0 .
\]
The assumed finite positive R_1 implies finite positive τ. Conditioning on an independent uniform V and τ' now gives
\[
 \Pr(V^{1/H}\tau'>t)=E(1-(t/\tau')^H)_+=E(1-t^HR_1)_+ .
\]
This proves the distribution identity. No stationarity of increments, Markov property, independence between past and future, reversibility, Gaussianity, or spatial reflection is used.

For all real p>−H with finite Eτ^p (or equality of extended nonnegative moments),
\[
 E T_U^p = \frac{H}{H+p} E\tau^p .
\]
This follows by independent factoring, since E V^{p/H}=H/(H+p). For p≤−H the left moment is infinite (τ' finite positive). For any complex p with Re p>−H and Eτ^{Re p}<∞ the same formula holds absolutely. In particular the conjectured Eq.107 holds for every positive integer n with finite moment, and is just the positive-real part of a sharper Mellin identity.

## 2. Exact density relation, with correct sign and constant

For arbitrary law of τ in the preceding theorem, T_U has a density
\[
 g(t)=H t^{H-1} E[\tau^{-H}{\bf1}_{\{\tau>t\}}],\quad t>0 .
\]
Indeed condition on τ'=s and differentiate the conditional density of V^{1/H}s, which is H t^{H−1}s^{−H} on (0,s); Tonelli covers any measurable test function. Thus in the sense of distributions on (0,∞),
\[
 \mathcal L(\tau)=\left(1-\frac1H\right)g(t)\,dt-\frac{t}{H}Dg
                 = g(t)\,dt-\frac1H D(tg(t)).
\]
To verify, set w(t)=E[τ^{−H}1_{τ>t}], a locally bounded monotone tail with distributional derivative Dw=−t^{−H}\mathcal L(τ)(dt). The product rule with smooth t^{H−1} proves the measure identity. This handles even a selfsimilar process whose first-span law has atoms. In fBM we prove below that it has a density f, yielding
\[
 f(t)=\left(1-\frac1H\right)g(t)-\frac tH g'(t)
\quad\text{for a.e. } t>0 .
\]
When the right-hand side uses the integrated starting-position exit-time density, it is the corrected Wiese Eq.106. Even without its pointwise density regularity, the integral of exit-time laws over x is exactly the law with density g by Fubini and the preceding product calculation. No interchange of an uncontrolled derivative and x integration is needed.

The literal printed Eq.106 would give f=g+(t/H)g'. It cannot hold for fBM: as shown next, tg(t) tends to zero at both endpoints (at zero g=O(t^{H−1}), at infinity exponential). Integrating the printed right side gives 1−1/H, not 1, even negative for H∈(0,1). The corrected formula instead gives unit mass. The source's Eq.107 with plus sign on the moment factor is exactly consistent with the corrected relation, not with the printed differential operator. This is a narrow algebraic source correction, not an assertion that its simulation data or all perturbation formulas fail.

## 3. fBM: absolute continuity, moments, small-time prefactor

Let X be nondegenerate standard fBM, 0<H<1 (variance t^{2H}; any positive overall space scaling is allowed). For every fixed t_0>0, its endpoint decomposition on [0,t_0] is X_s=G_s+h(s)Z, with Z=X_{t_0} a nondegenerate Gaussian independent of the continuous Gaussian bridge G, and
\[
 h(s)=\frac{s^{2H}+t_0^{2H}-(t_0-s)^{2H}}{2t_0^{2H}}.
\]
It strictly increases from 0 to 1. Conditional on G, the span as a function of z is
\[
 r(z)=\max_{s,u\in[0,t_0]}\{G_s-G_u+(h(s)-h(u))z\}.
\]
It is finite continuous convex and coercive since r(z)≥|z| (G is zero at both endpoints). It has no constant interval of positive length: a constant interval with positive value has, at an interior point, an active pair s,u with positive span, hence s≠u and nonzero slope; its affine function would exceed the constant on one side, contradiction. A zero constant interval is also impossible because r(z)≥|z|. Thus it has a unique minimizer z_0; convexity gives strict monotonicity on each side. Away from z_0 its inverse on either side is locally Lipschitz: for z≥z_0+δ the forward secants are bounded beneath by the positive secant [r(z_0+δ)−r(z_0)]/δ; left side analogous. Countably many δ→0 cover both monotone sides. Consequently for any Lebesgue null set N, r^{-1}(N) is null on each side and at most one point at the minimum. Conditional Gaussian density then gives absolute continuity of R_{t_0}. No derivative of random argmax functions required. Nonzero span follows from X_{t_0} nondegenerate. Since τ has the law R_1^{-1/H}, a smooth transform away from zero, it is absolutely continuous on (0,∞). Hence g is locally absolutely continuous and the previous formula holds a.e.

The range has Gaussian upper tail by R_1≤2 sup|X_s| and Borell–TIS, giving P(R_1≥r)≤C exp(−c r²) for r sufficiently large. At the opposite scale the innovation bound yields P(R_1≤ε)≤C exp(−c ε^{-1/H}). By selfsimilarity this event is P(R_{ε^{-1/H}}≤1). The latter forces all integer samples up to that time to stay in [−1,1]. The Mandelbrot–Van Ness representation of fBM gives at each next integer sample a latest unit Brownian innovation independent of all prior underlying Brownian noise, with fixed positive variance. Whatever its preceding conditional mean, probability to lie in [−1,1] is at most q<1. Iteration gives exponential decay in physical time. Thus R_1 has all positive and negative real moments; so does τ. More explicitly τ's lower tail is ≤C exp(−c t^{−2H}) for small t; its upper tail ≤C exp(−ct) for large t. All real p>−H are therefore finite for T_U and all p≤−H are infinite. The same argument supplies the boundary terms needed to integrate the differential identity: w(t)=E[τ^{−H};τ>t]≤t^{−H}P(τ>t) for large t, and w(t)≤Eτ^{−H}=E R_1 for small t. Hence tg(t)→0 at both endpoints.

Finally T_U has an exact small-time leading asymptotic not requiring perturbation:
\[
 \Pr(T_U\le t)=E\min(1,t^H R_1)
   \sim (E R_1)t^H,\qquad
 g(t)\sim H (E R_1)t^{H-1}\quad(t\downarrow0).
\]
Indeed the missing part of ER_1 in the density is E[R_1;R_1≥t^{-H}], bounded by C exp(−c t^{-2H}) after weakening c. A corresponding bound for the CDF follows immediately. This is for an independent uniform starting position, not a fixed interior x. At H=1/2 with variance t the standard Brownian mean exit averaged over starting positions is 1/6; the formula gives E τ=1/2. The source variance 2t rescales these to 1/12 and 1/4 respectively, consistent with its Eq108 and Brownian Eq107. No claim of an explicit general-H mean span constant or pure-power pointwise spatial wall density.

Conclusion: Eq107 holds exactly for fBM at every H∈(0,1), with a universal selfsimilar distribution mechanism and precise correction to Eq106. The result is independent of the separate reflected fBM duality proof. Publication and novelty status require independent review.
