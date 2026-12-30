# Sharp Wasserstein inverse stability for elliptic diffusion marginals

[Read the manuscript](manuscript.pdf) (6 pages).

This answers a quantitative version of the Wasserstein robustness question in [Yu–Li, arXiv:2612.19814v1, §5](https://arxiv.org/abs/2612.19814v1). For smooth uniformly elliptic autonomous diffusions on a flat torus, assume the reference time-marginal spatial second jets have full rank. A uniform discrepancy ε in Wasserstein-1 distance between marginal trajectories then controls covariance in sup norm by O(ε^(s/(s+k))) and drift by O(ε^((s−1)/(s+k))), where the covariance is bounded in C^s, the drift in C^(s−1), s≥8, k=3 on the circle and k=d+3 in dimension d≥2.

Both powers are sharp in every dimension: explicit localized perturbations attain the corresponding obstruction with the same fixed informative initial law. In dimension one, a periodic flux primitive and constant-flux recovery give an additional derivative of stability. The estimates also apply to approximate grid-time marginals with an extra time-mesh error of order sqrt(Δ).

This is deterministic, reference-conditioned inverse stability, not a sample complexity theorem, a numerical reconstruction scheme, or identification from bare finite snapshots. The existing compact generic rank theorem is credited explicitly and not republished here.

See [verification](VERIFICATION.md).
