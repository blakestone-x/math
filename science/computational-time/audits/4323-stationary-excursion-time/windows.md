# Joint maxima over fixed diffusive windows

Work under the stationary initial law of either lattice model. Use \(L=\log_2N\), \(W=W_0\), \(\kappa=\pi^2/2\), and integer front displacement \(F_t\) with \(F_0=0\). Fix a deterministic finite time grid \(0=b_0<b_1<\cdots<b_m\), and let \(M_{N,j}\) denote the maximum front displacement in the closed time window from \(\lfloor b_{j-1}L^2\rfloor\) to \(\lfloor b_jL^2\rfloor\).

**Theorem.** For every choice of real thresholds \(y_j\),
\[
\begin{split}
 \lim_{N\to\infty}\Pr\big(M_{N,j}-\log_2 W\le y_j\text{ for all }j\big)
 =\int_0^1
 \exp\!\left[-\frac{C_i}{2}
 \sum_{j=1}^m(e^{-\kappa b_{j-1}}-e^{-\kappa b_j})
       2^{-y_j-1+\{\theta+y_j\}}\right]d\theta .
\end{split}
\]
Thus the limiting window maxima are conditionally independent given a shared uniform phase \(\theta\). They need not be independent after that phase is averaged. This is a statement for fixed deterministic windows, not for stopping times, successive recenterings at record events, or actual regenerative intervals.

## Proof

Put \(k_j=\lfloor\log_2 W+y_j\rfloor+1\) and \(s_j=\lfloor b_{j-1}L^2\rfloor\). Avoiding a hit of the absolute threshold \(k_j\) in window \(j\) is equivalent to its maximum constraint. At its start the position satisfies
\[
 F_{s_j}=\log_2 W-\log_2 W_{s_j}+\log_2R_{s_j}=O_{\mathbb P}(1).
\]
The last equality follows from [two-sided stationary mass tightness](../4321-stationary-maximum-and-mass/mass-and-phase.md) and the [deterministic mass-ratio limit](../4320-stationary-sine-profile/theorem.md), with \(R_0=1\). Thus the re-centered threshold \(k_j-F_{s_j}=2\log_2 L+O_{\mathbb P}(1)\) is positive with probability tending to one and belongs to a deterministic growing interval with upper endpoint \(o(L)\). Its intensity in the start cloud is exactly
\[
 W_{s_j}2^{F_{s_j}-k_j}=R_{s_j}W2^{-k_j}.
\]
These intensities are tight since \(W2^{-k_j}\le2^{-y_j}\) and \(R_{s_j}\) converges in probability. The stationary shape at the start follows from stationarity of the relative chain.

By the Markov property at \(s_j\) and the uniform [one-window formula](theorem.md) applied conditionally on the start history, the conditional probability of avoiding threshold \(k_j\) throughout window \(j\) differs by \(o_{\mathbb P}(1)\) from
\[
 q_{N,j}=\exp\!\left[-\frac{C_i}{2}(e^{-\kappa b_{j-1}}-e^{-\kappa b_j})W2^{-k_j}\right].
\]
One first restricts to a fixed bounded-intensity event and then lets its bound increase, since the intensity is tight. The exponent uses \(R_{s_j}\to e^{-\kappa b_{j-1}}\), and the one-window duration divided by \(L^2\) tends to \(b_j-b_{j-1}\). The vanishing probability of an already-exceeded threshold at the window start is covered by \(F_{s_j}=O_{\mathbb P}(1)\). Both the actual conditional probability and \(q_{N,j}\) lie in \([0,1]\), so the errors tend to zero also in \(L^1\).

Now condition successively backwards through the grid. The indicators that earlier maxima stayed below their thresholds are measurable at the start of the last window, and all \(q_{N,j}\) are measurable at time zero. Each tower step permits replacing the conditional avoidance probability by \(q_{N,j}\), with an \(L^1\) error that cannot increase upon multiplying by bounded indicators or taking another conditional expectation. Hence the joint avoidance probability differs by \(o(1)\) from \(\mathbb E\prod_j q_{N,j}\). No assumption of independence of the actual selected histories is used.

Finally \(W2^{-k_j}=2^{-y_j-1+\{\log_2W+y_j\}}\). The phase \(\log_2W\bmod1\) converges to uniform as in [the all-time excursion theorem](../4322-stationary-excursion-law/theorem.md). The finitely many threshold discontinuities have zero probability under the limiting uniform phase. Taking expectations proves the displayed integral. Each fixed-phase product is the joint CDF of independent lattice-shifted window maxima, which proves the conditional-independence interpretation of the limit.
