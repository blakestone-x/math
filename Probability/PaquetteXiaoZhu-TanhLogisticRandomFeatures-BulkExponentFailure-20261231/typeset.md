# Smooth tanh and logistic random features do not preserve the input spectral power in the fractional-rank bulk

Blake Stone — mathematical research note, 31 December 2026

## Abstract

For Gaussian input covariance with eigenvalues comparable to \(i^{-\alpha}\), \(1<\alpha<2\), we establish that unshifted tanh and logistic-sigmoid random features have fractional-rank population-input Gram eigenvalues of power \(d^{-1+o_P(1)}\), rather than the input power \(d^{-\alpha}\). This applies to every fixed fraction of the Gaussian sketch width \(d\), with input dimension at least logarithmic in \(d\), both before and after centering the features. A uniform root-exponential Hermite-tail lower bound on compact preactivation variance intervals combines with the angular separation argument of the companion note and a diagonal normalization of the Hermite-tail Gram matrix. The result answers a distinct case of Paquette–Xiao–Zhu's general-activation question. Smoothness of these analytic activations is not sufficient for asymptotic bulk spectral-power preservation. We make no sharp stretched-log upper estimate, no assertion about the head, and no conclusion for \(\alpha\ge2\).

## 1. Model and result

Use the Gaussian random-feature model of the companion [C], and of Paquette–Xiao–Zhu [PXY]. Let \(d\to\infty\) be the number of independent standard Gaussian sketch columns \(w_j\in\mathbb{R}^v\), \(1\le j\le d\), with deterministic \(v=v(d)\ge c_0\log d\), \(c_0>0\). The independent Gaussian input is \(X\sim N(0,H_d)\), and the decreasing eigenvalues satisfy
\[
       c_- i^{-\alpha}\le h_i(H_d)\le c_+ i^{-\alpha},
       \qquad i=1,\ldots,v,\qquad 1<\alpha<2,
 \tag{1}
\]
for fixed positive constants \(c_\pm\). The feature matrix is the population input expectation
\[
    (K_d)_{ij}=\frac1d E_X[f(w_i^\top X)f(w_j^\top X)] .
 \tag{2}
\]
Let \(K_d^{\mathrm{c}}\) denote the corresponding centered feature covariance with the same normalization. All probabilities in the width asymptotics are over the Gaussian sketch, not input samples.

Fix any \(\kappa>0\) and take either of the smooth bounded activations
\[
              f(z)=\tanh(\kappa z),\qquad
              f(z)=\frac1{1+e^{-\kappa z}} .
 \tag{3}
\]
Here "unshifted" means no feature-dependent or fixed additive bias in the argument. Logistic is an affine transform of \(\tanh(\kappa z/2)\).

**Theorem.** For any sequence \(j_d/d\to\theta\in(0,1)\) and either \(K=K_d\) or \(K_d^{\mathrm{c}}\), there exist constants \(c,C>0\) such that, with probability tending to one,
\[
 \frac{c}{d}\exp\big[-C(\log d)^{\alpha/2}\big]
       \ \le\ \lambda_{j_d}(K)\ \le\ \frac{C}{d},
 \tag{4}
\]
where \(\lambda_j\) denotes the \(j\)-th largest eigenvalue. Consequently
\[
        \frac{\log\lambda_{j_d}(K)}{\log d}
                  \longrightarrow -1
                    \qquad\text{in probability}.
 \tag{5}
\]
In particular for every fixed real \(p\),
\(\lambda_{j_d}(K)/(d^{-\alpha}(\log d)^p)\to\infty\) in probability. Hence the input exponent \(\alpha\) is not the asymptotic fractional-rank spectral exponent for these activations in (1). All constants may depend on the covariance bounds, \(c_0,\alpha,\kappa\) and the chosen rank fraction. The estimate (4) is a lower stretched-log floor and a trace upper bound, not a matching stretched-log asymptotic. Neither the exact least-eigenvalue rate nor a head rank law is asserted.

The source [PXY, arXiv:2603.14578v2, 19 November 2026] proves the polynomial theorem, explicitly leaves general activations including tanh and sigmoid open, and discusses a numerical floor in Appendix H. Its authors also ask for ReLU/tanh spectral-preservation theorems in their 2026 summer-school notes. The theorem above is a negative bulk conclusion in precisely their Gaussian input and finite-width sketch setting. It does not dispute the proved polynomial theorem, or exclude preservation of head spectra in a smaller rank regime.

## 2. Uniform Hermite lower estimate for the analytic activations

Let \(Z\sim N(0,1)\), \(0<a_-\le a\le a_+<\infty\), \(g_a(z)=\tanh(a z)\), and use the probabilists' Hermite polynomials \(\mathrm{He}_k\) normalized so that \(E[\mathrm{He}_k(Z)^2]=k!\). Define its normalized coefficients
\[
                  c_k(a)=E[g_a(Z)\mathrm{He}_k(Z)]/\sqrt{k!}.
\]
We will show that for constants \(c_1,C_1>0\) depending only on the compact interval for \(a\), for every integer \(L\ge2\),
\[
               \sum_{k\ge L}|c_k(a)|^2
                          \ge c_1 e^{-C_1\sqrt L}.
 \tag{6}
\]
No novelty is claimed for the root-exponential Hermite scale of tanh. We give a direct uniform lower bound to fix normalization, avoid using a nonuniform asymptotic, and handle the parity gap.

For \(k\ge1\), Gaussian integration by parts gives
\[
                 c_k(a)=\frac{E[g_a^{(k)}(Z)]}{\sqrt{k!}} .
 \tag{7}
\]
Indeed \(\mathrm{He}_k(z)\varphi(z)=(-1)^k\varphi^{(k)}(z)\) for the standard Gaussian density. All derivatives of \(g_a\) of each fixed order are bounded on the real axis: the derivatives are polynomials in \(\tanh(a z)\) times powers of \(a\), by \(g_a'=a(1-g_a^2)\). Thus all Gaussian boundary terms vanish when integrating by parts \(k\) times.

With Fourier transform convention \(\widehat h(\omega)=\int_{\mathbb{R}} h(z)e^{-i\omega z}\,dz\), its first derivative has the explicit transform
\[
 \widehat{g_a'}(\omega)
      =\widehat{a\,\operatorname{sech}^2(a\,\cdot)}(\omega)
      =\frac{\pi\omega/a}{\sinh(\pi\omega/(2a))},
 \tag{8}
\]
including its continuous value \(2\) at zero. For completeness, make the change \(y=az\) and then \(t=e^{2y}\). Writing \(\xi=\omega/(2a)\) gives
\[
 \widehat{g_a'}(\omega)
   =2\int_0^\infty\frac{t^{-i\xi}}{(1+t)^2}\,dt
   =2\Gamma(1-i\xi)\Gamma(1+i\xi)
   =\frac{2\pi\xi}{\sinh(\pi\xi)}.
\]
The beta integral is convergent since the real parts of the gamma arguments are one. The last identity follows from the gamma functional equation and the reflection formula, and continuity at zero.

The transform in (8), multiplied by any fixed polynomial in \(\omega\), is integrable. Fourier inversion and differentiation under the integral therefore give
\[
 E[g_a^{(k)}(Z)]
    =\frac1{2\pi}\int_{\mathbb{R}}
        (i\omega)^{k-1}
         \frac{\pi\omega/a}{\sinh(\pi\omega/(2a))}
                      e^{-\omega^2/2}\,d\omega .
 \tag{9}
\]
The expectation integral is justified by Fubini since the absolute Fourier integrand of the derivative is integrable, and \(E e^{i\omega Z}=e^{-\omega^2/2}\). When \(k\) is even the integrand is odd and the coefficient vanishes, also by parity of tanh. When \(k\) is odd, \((i\omega)^{k-1}=(-1)^{(k-1)/2}\omega^{k-1}\) on both halves of the real axis and the remaining integrand is nonnegative and even. Thus the absolute value of (7) is
\[
 |c_k(a)|=\frac1{a\sqrt{k!}}
          \int_0^\infty
          \frac{\omega^k}{\sinh(\pi\omega/(2a))}
                        e^{-\omega^2/2}\,d\omega
       \qquad(k\text{ odd},\ k\ge1).
 \tag{10}
\]
In particular there is no cancellation on its nonzero parity subsequence.

For odd \(k\ge1\), restrict the integral in (10) to \([\sqrt{k},\sqrt{k}+1]\). On that interval
\[
           \omega^k e^{-\omega^2/2}
                         \ge e^{-1}(k/e)^{k/2}.
\]
To see this, the log of the left side has derivative zero at \(\sqrt k\), and its second derivative is \(-k/\omega^2-1\ge-2\) on the interval. Moreover \(1/\sinh(z)\ge 2e^{-z}\) for \(z>0\), so
\[
 \frac1{\sinh(\pi\omega/(2a))}
            \ge 2\exp\!\left[-\frac{\pi}{2a_-}(\sqrt k+1)\right],
           \qquad a_-\le a\le a_+ .
\]
By the upper Stirling bound \(\sqrt{k!}\le C k^{1/4}(k/e)^{k/2}\) and \(1/a\ge1/a_+\), it follows that
\[
      |c_k(a)|\ge c k^{-1/4}e^{-C\sqrt k}
                     \quad\text{for every positive odd }k,
 \tag{11}
\]
uniformly in \(a\) in the chosen compact interval. For every \(L\ge2\), the smallest odd \(k\ge L\) has \(k\le L+1\). Its squared coefficient lower bounds the full squared Hermite tail; the polynomial prefactor can be absorbed into \(e^{-C_1\sqrt L}\), proving (6).

For the activations (3) at any preactivation variance \(s>0\), expand \(f(\sqrt{s}z)\) in these normalized Hermites with coefficients \(a_k(s)\). If \(s\) lies in a compact subinterval \([s_-,s_+]\) of \((0,\infty)\), the tanh parameter \(\kappa\sqrt s\) lies in a compact subinterval as above. For logistic use
\[
               (1+e^{-\kappa\sqrt s z})^{-1}
                   =\tfrac12+\tfrac12\tanh(\kappa\sqrt s z/2).
\]
For all degrees \(k\ge1\), its coefficients are one half of those of the stated tanh. Thus (6) implies for both choices of activation, uniformly over this compact variance interval,
\[
                 \tau_L(s):=\sum_{k\ge L}|a_k(s)|^2
                       \ge c e^{-C\sqrt L},\qquad L\ge2 .
 \tag{12}
\]

## 3. Relative Hermite-tail Gram bound at logarithmic angular separation

As in [C, §§2–3], rotate into the input eigenbasis and put
\[
 u_j=H_d^{1/2}w_j,\quad s_j=\|u_j\|^2,\quad
 e_j=u_j/\sqrt{s_j},\quad \rho_{ij}=\langle e_i,e_j\rangle.
\]
All \(s_j>0\) almost surely. The Mehler formula for the joint standard Gaussian pair \(e_i^\top Z,e_j^\top Z\) yields the convergent series
\[
          (K_d)_{ij}
            = d^{-1}\sum_{k\ge0}
                       a_k(s_i)a_k(s_j)\rho_{ij}^k.
 \tag{13}
\]
Absolute convergence follows by Cauchy–Schwarz because both activation variances have finite Gaussian \(L^2\) energy, and \(|\rho_{ij}|\le1\). Every restriction of the series to a set of degrees is a positive semidefinite Gram matrix (the Gram of those orthogonal Gaussian chaos components). Centering only discards degree zero, so all positive-degree tails are also components of \(K_d^{\mathrm{c}}\).

Fix \(\theta<\theta_1<1\). The independent column norm and angular argument from [C, §3, Eq. (11)–(12)], which does not depend on the activation, shows the following. For fixed constants \(0<s_-<s_+<\infty\), \(c_a>0\) chosen using \(\theta_1\) and (1), on an event of probability tending to one, the set
\[
       \mathcal{I}=\{j:s_j\in[s_-,s_+]\}
\]
has cardinality at least \(\theta_1d\), and every distinct \(i,j\in\mathcal{I}\) obeys
\[
          |\rho_{ij}|\le 1-c_a r^{1-\alpha},\qquad
                 r=\min(v,\lceil\log d\rceil)\asymp\log d .
 \tag{14}
\]
For clarity, its proof uses the uniform trace bound and first-coordinate Gaussian lower bound to select a compact norm interval of arbitrarily high probability. The count of selected indices concentrates by column independence. Given \(u_i\), project the first \(r\) coordinates of the independent \(u_j\) onto the orthogonal complement of the first-\(r\) projection of \(u_i\); the conditional covariance on that complement is at least \(c_-r^{-\alpha}I_{r-1}\). If \(s_j\le s_+\) and \(1-|\rho_{ij}|<c_a r^{1-\alpha}\), the projected squared norm is at most \(2s_+c_a r^{1-\alpha}\) by the least-squares residual identity \(s_j(1-\rho_{ij}^2)\). Its conditional probability is bounded by the corresponding chi-square lower tail, which is at most \(e^{-Lr}\) with arbitrarily large fixed \(L\) for sufficiently small \(c_a\). Since \(r\gtrsim\log d\), an ordered-pair union bound gives (14). This argument does not condition the independent column on being selected; it bounds the intersection of the bad-angle event with the bounded-norm event directly.

Let
\[
                  L_d=\left\lceil
                    4c_a^{-1}r^{\alpha-1}\log d\right\rceil
                     \asymp(\log d)^\alpha .
\]
For selected distinct columns, (14) gives \(|\rho_{ij}|^{L_d}\le d^{-4}\).
Let \(T_d\) be the principal block on \(\mathcal{I}\) of the Hermite-tail Gram matrix of degrees \(k\ge L_d\). By (13) its diagonal entries are \(d^{-1}\tau_{L_d}(s_i)>0\). Define the positive diagonal matrix \(D=\operatorname{diag}(\sqrt{\tau_{L_d}(s_i)}:i\in\mathcal{I})\) and its relative Gram matrix
\[
                         B=dD^{-1}T_d D^{-1}.
\]
This has each diagonal entry one. For a distinct pair, use the coefficient Cauchy–Schwarz inequality to get
\[
  |B_{ij}|
  \le |\rho_{ij}|^{L_d}
       \frac{\sum_{k\ge L_d}|a_k(s_i)a_k(s_j)|}
                   {\sqrt{\tau_{L_d}(s_i)\tau_{L_d}(s_j)}}
  \le |\rho_{ij}|^{L_d}\le d^{-4}.
 \tag{15}
\]
Every row's off-diagonal sum is at most \(d^{-3}\). Thus Gershgorin gives \(B\succeq(1-d^{-3})I\); by reversing the diagonal congruence,
\[
        T_d\succeq \frac{1-d^{-3}}d\,D^2
              \succeq \frac{c}{d}e^{-C\sqrt{L_d}}I ,
 \tag{16}
\]
using (12) on the selected variance interval. This **relative** normalization is useful for a potentially tiny Hermite tail: it controls the off-diagonal size compared to the diagonal, not merely in an absolute scale that could exceed the tail itself.

The remaining Hermite chaos components are positive semidefinite. Therefore either full principal Gram block (raw or centered) has least eigenvalue at least the last expression in (16). Interlacing and \(|\mathcal{I}|\ge\theta_1d\ge j_d\) for large \(d\) give
\[
      \lambda_{j_d}(K)\ge d^{-1}c e^{-C\sqrt{L_d}}
             \ge d^{-1}c e^{-C'(\log d)^{\alpha/2}}
\]
on the event in (14). This is the lower bound of (4). The deterministic upper bound \(\operatorname{tr}K_d=d^{-1}\sum_j E_X f(w_j^\top X)^2\le1\) follows from \(|f|\le1\), and centering only subtracts a positive rank-one matrix. Hence \(\lambda_{j_d}(K)\le1/j_d\le C/d\). Both estimates give (4). Because \(\alpha<2\), \((\log d)^{\alpha/2}=o(\log d)\), so (5) follows. The ratio to any \(d^{-\alpha}(\log d)^p\) diverges in probability by the lower bound: its logarithm is bounded below by
\((\alpha-1)\log d-C(\log d)^{\alpha/2}-p\log\log d+O(1)\), which tends to \(+\infty\).

## 4. Source, antecedents, and scope

[PXY] Elliot Paquette, Ke Liang Xiao and Yizhe Zhu, *Power-Law Spectrum of the Random Feature Model*, arXiv:2603.14578v2 (19 November 2026), https://arxiv.org/abs/2603.14578v2 . Actual §2.1, Open Question 1 and Appendix H (general activations and the observed high-Hermite numerical floor), and the author's 2026 summer-school notes, https://elliotpaquette.github.io/summer-school-2026-notes/modules/01-power-law-covariance.html (which explicitly pose a ReLU/tanh spectral-preservation extension), are direct antecedents. Their polynomial theorem is unaffected.

[C] Blake Stone, *The logarithmic bulk spectral law of nonpolynomial random features under power-law Gaussian covariance*, 31 December 2026. Its Gaussian norm selection, logarithmic-dimensional angular separation and high-degree cutoff are direct prerequisites. The earlier theorem assumes a power-law Hermite energy tail of homogeneous activations, so does not cover the smooth nonhomogeneous f in (3).

John P. Boyd, *Asymptotic coefficients of Hermite function series*, Journal of Computational Physics 54, 382–410 (1984), DOI 10.1016/0021-9991(84)90124-4, https://doi.org/10.1016/0021-9991(84)90124-4 . Classical Hermite coefficient asymptotics are an antecedent for the root-exponential scale. Abhishek Panigrahi, Abhishek Shetty and Navin Goyal, *Effect of Activation Functions on the Training of Overparametrized Neural Nets*, ICLR 2020, https://openreview.net/pdf?id=rkgfdeBYvH, Appendix I uses a tanh derivative Hermite coefficient lower estimate and Hadamard-power Gram lower bounds to study a different neural training kernel. MathOverflow questions 331188 and 342097 ask specifically about tanh Hermite coefficients; the latter also has a 12 December 2026 public Lean-accepted candidate in the Left to Solve register, https://lefttosolve.com/p/mo-342097 . The root-exponential coefficient scale and its use in kernel lower bounds are not claimed as first discoveries. The compact-variance Fourier calculation in §2 is included to supply an elementary normalized bound with no reliance on an unspecified asymptotic.

Targeted primary, current and historical searches identified the source, the above classical coefficient work and related lower bounds for differently scaled neural kernels, but no exact fractional-rank power \(-1\) theorem for the anisotropic Gaussian feature population model (1)–(3). The contribution is that concrete conclusion and its scope \(1<\alpha<2\). No result is asserted here about the complementary range \(\alpha\ge2\), a matching stretched-log upper estimate, data-sample Gram matrices, feature-dependent biases, or trained neural-network scaling laws.
