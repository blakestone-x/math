# Exact third-order speed of actual hard-selection N-BBM

For standard Brownian motion, binary branching rate one, and immediate leftmost deletion at each birth to keep population $N$, let $L=\log N$. We prove the stationary long-run speed expansion
$$v_N=\sqrt2-\frac{\pi^2}{\sqrt2 L^2}+\frac{3\sqrt2\pi^2\log L}{L^3}+\frac{\sqrt2\pi^2(\gamma-\log(2\pi^2))}{L^3}+o(L^{-3}).$$
Here $\gamma$ is the canonical critical derivative-martingale logarithmic reward in the physical normalization. The continuous-time transfer has passed two independent internal audits; it depends explicitly on the earlier internally audited [joint all-moment discrete selection theorem](https://github.com/blakestone-x/math/blob/323d7d3fa3df27f7aa5933cafc6a9a55170cd9f8/science/computational-time/audits/4485-joint-all-exp-all-count-exact-speed/theorem.md), which has not been externally refereed.

* [Five-page review](review.pdf) and [LaTeX](review.tex)
* [Detailed proof](Detailed-proof.md)
* [Independent audit A](Independent-audit-Thin.md), [independent audit B](Independent-audit-Move.md)

The key is a fixed-mesh population-slack comparison with exponentially small **long-run** deficit, not an interchange of fluctuation and stationarity limits. No positional UI or path-space convergence is asserted. See Maillard [arXiv:1304.0562](https://arxiv.org/abs/1304.0562), §1.3, for the distinction between cubic-time fluctuation limits and eventual velocity.
