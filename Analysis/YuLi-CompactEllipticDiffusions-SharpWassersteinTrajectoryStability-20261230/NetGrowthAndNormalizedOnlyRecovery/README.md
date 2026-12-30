# Net growth recovery from normalized marginals, without observing masses

[Read the manuscript](manuscript.pdf) (8 pages).

Yu–Li [arXiv:2612.19814v1, §5, Eq. 14](https://arxiv.org/abs/2612.19814v1) explicitly anticipates recovering unknown autonomous net growth when total masses are observed. This paper proves generic joint identification in the compact smooth elliptic setting and goes further: normalized probability marginals **alone** identify drift and covariance exactly, and identify net growth up to its unavoidable additive scalar. An informative initial density class is open and dense in L1 for any prescribed m ≥ D+d positive times, with D the spatial second-jet dimension. This is a rank/compatibility witness, not an identification theorem from bare finite snapshots.

We also prove sharp conditional observation-error estimates. For uniformly bounded C^s covariance, C^(s−1) drift, C^(s−2) growth (integer s≥8), the powers are respectively s/(s+d+3), (s−1)/(s+d+3), (s−2)/(s+d+3) in every dimension. The finite-measure version uses bounded-Lipschitz discrepancy; the normalized-only version uses W1, with growth measured modulo its scalar gauge. Explicit local perturbations attain all three lower obstructions. A temporal compact-kernel projection removes the unknown normalization factor without observing masses or differentiating noisy data.

This is deterministic conditional stability, not a statistical sample-size result or a numerical estimation algorithm. Only deterministic autonomous net growth is identified; not individual microscopic birth/death rates. The earlier compact conservative rank and sharp conservative inverse stability papers, and Zhang–Li–Zhou's unbalanced modeling work, are credited. See [verification](VERIFICATION.md).
