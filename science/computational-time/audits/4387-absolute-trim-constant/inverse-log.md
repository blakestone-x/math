Let \(L=\log_2N,\ l=\log_2 L,\ a=l/L,\ \kappa=\pi^2/2\), broad fixed log pad \(P=A_0l\) with \(A_0\) from §8 and \(A_0>10\) if needed, broad frame \(h_P(W)=\log_2W-L-P,\ \theta_P=\pi/(L+2P)\), normalized broad sine \(J=G_P\). Narrow frame \(h_n(W)=\log_2[C_0 W/(NL²)],\ \theta_n=\pi/(L+\alpha l)\), α>2 fixed, normalized \(G_n\). Write \(D_n,M_n,Q_n\) for genuine candidate old projection Jensen gap, candidate-own-center motion, and moving trim log correction, as earlier. Define \(\epsilon=\pi(\alpha-2)a\), static \(w=W2^{-F}\), tip counts \(\mathcal P\), and \(V_n=w(G_n/\epsilon-1)\).


This note proves bounded and uniformly integrable inverse-log moments from the broad projection estimates of 4373, using the killed-forest controls of 4379. Independent internal audit passed.

## 1. Improve unweighted inverse tail by variable upper wall and conditional Chebyshev

The §8 bootstrap gives stationary \(P(J<s)\le C(s+a)\) for s>0 and \(J\ge ca\) deterministically; it gives raw broad projection \(S_T/S_0\ge c_b=e^{-\kappa b}/2\) except an event of probability O(a) at every deterministic fixed diffusive block \(T=\lfloor bL^2\rfloor\). Choose b>3 fixed, needed only to simplify the early-time variance split below. By layer cake,
\[
 E J^{-2}\le C/a,\quad E J^{-1}\le C\ln L
\]
under the old §8 tail. For first inequality integrate \(2s^{-3}P(J<s)\) from ca to 1: \(P(J<s)\le C(s+a)\) yields \(O(1/a)\). All constants fixed in N.

For each deterministic threshold \(t\in[a,\delta_0]\) with δ0 fixed sufficiently small, start stationary at old W, and use fixed lower killed boundary \(b_0=\lfloor\log_2W-L-P\rfloor\) and upper boundary
\[
 H=\left\lceil\log_2W+\log_2(1/t)+\tfrac12 l\right\rceil .
\]
Strip width \(D=H-b_0=L+O(l)\) uniformly in t, since \(\log_2(1/t)\le l+O(1)\). The full unselected forest raw mass martingale bounds probability any label ever reaches H before T by \(W2^{-H}\le t L^{-1/2}\). For the actual selected terminal raw mass \(W_T\), on no upper hit it is bounded above by the terminal raw mass Y of the fixed killed forest plus low-ancestry overcount E_T. As usual charge each selected ancestor at or below b0, with at most N per generation and expected unselected future raw mass equal to its current weight. Conditional on initial cloud,
\[
 E[E_T/W\mid C_0]\le (T+1)N2^{b_0}/W\le C L^{2-A_0}.
\]
The exact clipped principal sine of this varying strip differs in normalized initial weight mean from J by at most \(C l/L=C a\): lower wall differs by <1, upper width differs from broad symmetric width by O(l), initial x≤log W lies strictly below both upper walls, sine angles close O(l/L) on the overlapping strip, and the low outside tail weighs at most \(C2^{-P}\). As \(J\ge ca\), the clipped initial projection is at most CJ. For fixed T∼bL² the killed SSRW survival is bounded by a constant times its principal sine, uniformly over all initial positions (outside-zero and parity-correct). Thus \(E[Y/W\mid C_0]\le C_b J\).

The fixed-strip killed variance bound of compact smoothing §3 applies at this diffusive T, uniformly over D=L+O(l) and all initial states:
\[
 \operatorname{Var}(Y/W\mid C_0)\le C_b(2^H/W)L^{-2}\ln L
 \le {C_b\ln L\over tL^{3/2}} .
\]
Indeed the original proof reveals independent parents, with expected remaining additive mass at x=H−d bounded by \(2^x C \min(1,(d+1)/\sqrt{r+1})\) for r≤L², and \(2^x C\lambda^r(d+1)/L\) for r≥L². At early parent time ≤L², remainder r≥(b−1)L²−1≥L², so the exact half-line Green bound 2d and \(\lambda^r\asymp_b1\) yield variance ≤C W2^H/L². At later parent time the Dirichlet kernel upper yields expected parent count ≤\(C W2^{-x}\lambda^{t_{\rm parent}}d/L²\); summation over the remaining r≤L² has harmonic factor ln L and for r≥L² spectral/geometric tail bounded. Thus the same bound is valid though T this time is fixed diffusive rather than \(cL²\ln L\). The ceiling contributes at most factor 2 to \(2^H/W\le 2L^{1/2}/t\).

On projection-concentration success \(S_T/S_0\ge c_b\), event \(J_T\le t\) implies \((W_T/W)/J\ge c_b/t\) by \(S_T/S_0=(W_T/W)J_T/J\). If no upper hit either, then \(Y/(WJ)\ge c_b/(2t)\) or \(E_T/(WJ)\ge c_b/(2t)\). Take δ0 small enough that \(c_b/(2t)\ge2 C_b\) when \(t\le\delta_0\). Conditional Chebyshev yields
\[
 \Pr(Y/(WJ)\ge c_b/(2t)\mid C_0)\le
 C_b t^2 \operatorname{Var}(Y/W\mid C_0)/J^2.
\]
Integrating and applying \(EJ^{-2}\le C/a=C L/l\) bounds this probability by \(C tL^{-1/2}\), since \((\ln L)/l=\ln2\). Conditional Markov for E_T integrated gives \(C t L^{2-A_0} E J^{-1}=o(t L^{-1/2})\). Combining no need for event independence, and stationarity of terminal J_T, proves the stronger actual uniform tail
\[
 P(J\le t)\le C(a+tL^{-1/2}),\qquad a\le t\le\delta_0 .
 \tag{4}
\]
The earlier uniform fixed-frame sine difference gives \(|G_n-J|\le C_\alpha a\). Consequently for \(s\ge c_\alpha a\) through a fixed small δ1, apply (4) at \(t=s+(C_\alpha+1)a\), obtaining \(P(G_n\le s)\le C_\alpha(a+sL^{-1/2})\). The same type of tail holds for J below a threshold a by monotonicity. Both random variables have deterministic positive lower floors of order a (perhaps different constants). Integrate \(\int s^{-2}P(G\le s)\,ds\) from that floor to δ1: the a term gives O(1), the \(sL^{-1/2}\) term gives O(L^-1/2 ln L)=o(1), and the rest above fixed δ1 contributes O(1). This proves (1). In particular the negative moving trim bound §2 equation (4) of positive log-projection note, \(Q_-≤C\theta N2^{h(W)}/(WG)\), gives \(E(Q_n)_-\le C L^{-3}E(1/G_n)=O(L^{-3})\).


## 4. Stronger inverse-log UI by variable small diffusive lookback

In fact, for every fixed integer \(m\ge0\), both \(G_n^{-1}(1+\log(1/G_n))^m\) and \(J^{-1}(1+\log(1/J))^m\) are uniformly integrable, and their stationary means converge to the ordinary deterministic projection's value \((4/\pi)(1+\log(4/\pi))^m\). This improves bounded inverse first moment and makes negative fine-trim distance tails negligible even at \(L^{-3}\), though not positive-cutoff tails involving \(r\log r\).

Here is a direct variable-lookback proof. Set a fixed power \(0<\rho<1/2\), for example \(1/4\). For each t∈[a,δ0] use \(b=t^\rho\) and \(T=\lfloor bL²\rfloor\), upper and lower killed boundaries exactly as §1. The §8 raw broad projection concentration proof is uniform at these horizons in the following strengthened form:
\[
 \Pr(S_T/S_0<e^{-\kappa b}/2)\le C b a .
\]
Indeed the sum of one-step conditional absolute drift means and trim expectations is bounded by \(C T(a/L²)\le C b a\), candidate martingale variance by the same, frame martingale variance by \(C b a/P²\); Markov and Chebyshev at a fixed nonzero log threshold give the bound with constants independent of b≤1. The deterministic \(T\ln\cos\theta_P=-\kappa b+O(b a+L^{-2})\) is uniformly an o(1) perturbation, so the log threshold \(\ln2\) remains fixed. No prior fixed-time raw convergence uniformity is invoked here.

At this possibly shorter time, initial clipped sine still ≤C J uniformly. For every starting x inside a strip width D=L+O(l), the killed survival at T is at most \(C b^{-1/2}\sin[\pi(x-b_0)/D]\), using the half-line survival bound at whichever boundary is closer:
\[
 \Pr_x(\tau>T)\le C\min\{1,\min(x-b_0,H-x)/\sqrt T\}
 \le C b^{-1/2}\sin[\pi(x-b_0)/D].
\]
Here T≥ca^\rho L²→∞ and D≍L. Thus conditional mean \(E[Y/(WJ)|C_0]\le C b^{-1/2}\). With b=t^\rho this is much less than \(c_b/(4t)\) for t≤δ0 sufficiently small, since \(c_b=e^{-\kappa b}/2\ge e^{-\kappa}/2\) and \(tb^{-1/2}=t^{1-\rho/2}\to0\). The conditional Chebyshev step therefore remains valid.

We require a variable-time variance bound. Split parent times at T/2. In the early half, remaining horizon ≥T/2−1 so the upper halfline survival from a high parent with gap d is ≤\(C(d+1)/\sqrt T\); use parent-level squared-martingale increments and integrated expected visits in the upper-killed full forest ≤\(2d W2^{-x}\) to bound this part by \(C W2^H/T\). In the late half, for all parent times ≥T/2 and all starting s, the upper-halfline reflected walk kernel finishing at gap d is bounded by \(C(d+1)/T\) (by binomial adjacent-parity difference estimates and the reflected kernel, uniformly in starting position; also ordinary kernel bound for d≥√T). Thus expected parent count at x=H−d is ≤\(C W 2^{-x}(d+1)/T\). Future weighted expectation factor is at most \(C2^x\min(1,(d+1)/\sqrt{r+1})\) with remaining r, and summing squared factors over r≤T gives \(C(d+1)^2\ln L\). The parent-family bounded mark variance and \(\sum_{d\ge1}2^{-d}(d+1)^3<\infty\) yield
\[
 \operatorname{Var}(Y/W|C_0)\le C (2^H/W)\ln L/T
          \le {C \ln L\over t b L^{3/2}} .
\]
This direct half-line estimate uses no b-dependent spectral constants, so is uniform at \(b=t^\rho\). The low ancestry expectation remains ≤\(C L^{2-A_0}\), independent of b. Upper hit ≤tL^-1/2 as before. Conditional Chebyshev and old \(EJ^{-2}\le CL/l\) now give
\[
 \Pr(J\le t)\le C b a + C t b^{-1}L^{-1/2}
                 + C t L^{2-A_0}EJ^{-1}
 \le C a t^\rho + C L^{-1/2} t^{1-\rho}
 \quad(a\le t\le\delta_0).
\]
At t below a apply monotonicity at a. For narrow G_n transfer by \(|G_n-J|\le C a\): take t=s+(C+1)a, so t≍s for s≥c_\alpha a, yielding the same bound with constants adapted to α. Both have deterministic floor c a, hence for \(s\in[c a,\delta_1]\),
\[
 \Pr(G\le s)\le C a s^\rho+C L^{-1/2}s^{1-\rho}.
\]
For \(G^{-1}(1+\log(1/G))^m\), the derivative in layer-cake integration is bounded by \(C_m s^{-2}(1+\log(1/s))^m\) in absolute value. Integrating from c a to fixed δ1 gives contribution from the low-tail bound at most
\[
 C_m a^\rho(1+l)^m + C_m L^{-1/2} a^{-\rho}(1+l)^m=o(1),
\]
and the boundary jump term at δ1 tends to zero as well. Thus all near-zero inverse-log weighted moments below fixed small δ1 vanish in expectation asymptotically, and above δ1 tests are bounded. Since ordinary \(G_n,J\to\pi/4\) in probability, the stated UI/mean convergence follows.

Consequently the negative *normalized discarded position* contribution to \(L^3 Q_n\) is dominated by an inverse-G uniformly integrable family (weighted left negative moment below mass center ≤C/L² deterministically from N2^{h_n}/W=C_0/L² and \(\sup_{z\ge0} z2^{-z}<\infty\)). This controls negative-tail exceptional contributions. The positive moment may involve discarded coordinates up to \(h_n+2l+O(1)\); available \(L²r/G_n\) UI does not alone control its product with this additional distance. The companion [trim theorem](theorem.md) proves the required weighted-distance UI separately.