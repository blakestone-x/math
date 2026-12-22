# Distinct-root breakout overlap is negligible at the first correction scale

**Theorem.** Use either branching-selection law of [4311](../4311-finite-height-boundary-barrier/theorem.md), with coordinates normalized to initial maximum zero. Write \(L=\log_2N\), \(w_j=2^{x_j}\le1\), \(W=\sum_jw_j\), and suppose \(0<m_0\le W/L^2\le M_0\) and the weighted initial site fraction in the sine-bulk interval of [4338](../4338-real-isolated-log-reward/log-integrability.md) is at least \(c_0>0\). Let \(K=3\log_2 L+O(1)\) be integer, \(T\le b L^2\). Let \(I\) consist of all distinct initial root labels with an actual selected descendant reaching \(K\) by time \(T\) (including first entrances and re-entrances). At any \(t\le T\) let \(A_t\) be the total selected mass and \(B_t\) its mass in labels outside \(I\), both measured using either raw weight \(2^x\) or the original-frame clipped sine weight \(g\) of [4338](../4338-real-isolated-log-reward/theorem.md). Then, with natural logarithms,
\[
 E\!\left[1_{\{|I|\ge2\}}\sup_{t\le T}
        \log\frac{A_t+e^{-L}W}{B_t+e^{-L}W}\right]
 =O(L^{-2}\log L)=o(L^{-1}).
\]
All constants are uniform on the specified starts. No hit lower probability is needed. The conclusion also holds for an arbitrary path-dependent entrance level always at least \(K-C\) for fixed \(C\), while retaining the original clipped test.

## Proof

Embed all actual selected genealogies in the independent unrestricted initial-root trees. Their additive masses \(M_j(t)\) are nonnegative martingales with means \(w_j\), by the shared first-moment law; \(M(t)=\sum_jM_j(t)\) has mean \(W\). A selected root hit implies the unrestricted martingale of that root exceeds \(2^K\) at some time. Write \(F_j=\{\sup_tM_j(t)\ge2^K\}\). These events are independent, and the nonnegative martingale maximal inequality gives \(p_j=P(F_j)\le w_j2^{-K}\). Thus for every positive integer \(r\),
\[
 P(|I|\ge r)\le \sum_{|J|=r}\prod_{j\in J}p_j
 \le (W2^{-K})^r/r!.
\]
In particular \(q_2=O(L^{-2})\) bounds the probability of two or more distinct hits, and \(q_3=O(L^{-3})\) bounds three or more. The same estimates with \(2^C W2^{-K}\) hold for the stated path-dependent threshold.

Fix a pair \(J\). Delete the two initial roots in \(J\), and run the independent unselected trees of every other label killed at the narrow lower wall \(-a_-\), \(a_-=\lfloor L-B_*\log_2 L\rfloor\), or the upper wall \(K+1\). Use the tilted sine of this narrow strip. Exactly the independent-root lower-tail argument of [4338](../4338-real-isolated-log-reward/log-integrability.md) applies: deleting two weights at most one still leaves initial sine projection at least \(cW\); the summed second-moment bound remains \(CW(1+2^{K+1}/L^2)\); the fixed-time Chernoff bound followed by a union over \(T+1\) times gives failure probability \(CL^2e^{-c'L}\) for attaining \(c''W\) throughout the block. On the upper and lower strip the original sine dominates at least half the narrow sine, as proved there, and raw dominates the original sine.

On the event that \(M(t)<N2^{-a_-}\) for all \(t\le T\), fewer than \(N\) unrestricted particles are at or above the narrow lower wall at every time. Consequently every path in each narrow killed forest is genuinely retained by selection, by induction on generations. The exceptional probability is at most \(W/(N2^{-a_-})=O(L^{2-B_*})\). This safe event need not be independent of the pair hits. On \(|I|=2\), the narrow forest for \(J=I\) is a subset of the background labels. The lower-tail failure of this fixed pair-deleted forest is independent of \(F_j,F_k\), since it uses only other initial roots. Summing over all pairs,
\[
 P(|I|\ge2,\inf_{t\le T} B_t<cW)
 \le q_2CL^2e^{-c'L}+O(L^{2-B_*})+q_3.
\]
Take \(B_*>5\). This bound is \(O(L^{-3})\); the lower mass test may be either raw or clipped.

Put \(Z=\sup_{t\le T}M(t)/W\). Since \(P(Z>z)\le1/z\), for an arbitrary event \(E\) of probability \(p\) and any fixed \(d>0\),
\[
 E[1_E\log(1+dZ)]=\int_0^\infty P(E,\ dZ>e^u-1)\,du=O_d(p(1+|\log p|)).
\]
Split the integral at \(\log(1+d/p)\), with the zero-probability case interpreted as zero. The selected mass never exceeds unrestricted mass, for raw or clipped weight. On the good denominator event the regularized logarithm is bounded by \(\log(1+Z/c)\), while on any event it is bounded by \(L+\log(1+Z)\) (using denominator at least \(e^{-L}W\)). Integrate the first bound on the overlap event of probability at most \(q_2\) and the second on the bad denominator event of probability \(O(L^{-3})\). Their sum is \(O(L^{-2}\log L)\).

## Consequence and limitations

In a fixed diffusive window, replacing the logarithmic reward of all hitting labels by the analogous single first-winning-root reward costs \(o(1/L)\) in unconditioned expected supremum, since the two ratios agree when exactly one label hits and the single-label ratio lies between zero and the all-hit ratio. This also applies at random retrospective times contained in the window. The definition of the non-hitting background is retrospective, not a filtration-adapted process.

This removes one overlap error at the scale relevant to the fine-speed problem. It does not establish mobile thresholds over many windows, a stationary return law, same-family recurrence, next-order no-hit drift or integrability outside reciprocal-compact bulk starts. The full finite-moment stationary speed correction remains open. The argument is an internal independent derivation and audit of the 4338 estimates, not an external novelty or review claim. Related continuous-model breakout methods: [Maillard, 2016](https://arxiv.org/abs/1304.0562); leading discrete slowdown: [Mallein](https://arxiv.org/abs/1503.03762).
