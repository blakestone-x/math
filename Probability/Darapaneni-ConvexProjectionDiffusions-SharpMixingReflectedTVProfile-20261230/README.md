# Exact mixing profile and absence of cutoff for convex projection diffusions

[Manuscript (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)

For the fixed compact convex projection diffusion of Darapaneni, we remove the logarithmic factor in its low-temperature mixing upper bound, identify its entire scaled total-variation distance-to-equilibrium profile with reflected Brownian motion, obtain the exact limit of every rescaled mixing threshold, and prove absence of cutoff for every fixed nonpoint compact convex set.

A uniform temperature-independent Harnack warm start supplies the no-log bound. Canonical reversible kernel compactness identifies the TV reflection profile. Quantitative reversible smoothing then transfers the source's existing W2 reflection estimate into a TV estimate of order (T log(1/T))^(1/4) uniformly on compact positive scaled-time intervals. This does **not** improve the source strong/Wasserstein rate or settle its optimality question.

The theorem applies in every relative affine dimension; in lower dimensions the ambient transition law cannot converge in TV to the singular reflected law, so the theorem gives tangential TV and the full distance-to-stationarity profile using the independent normal OU factor.

Primary: Narayana Darapaneni [arXiv:2610.35145v1](https://arxiv.org/abs/2610.35145v1), Theorem 5.1(b), Lemma 5.4, Corollary 5.12 and §7 Question 1. The source reflected W2 limit, its W2 rate, the stationary intrinsic volume formula and Poincaré estimate are explicitly credited. Classical Harnack coupling has the standard Wang reference. These are source-specific exact enhancements, not a new generic Harnack inequality. No moving/nonconvex or optimal strong-rate claim.

Two independent cold mathematical audits passed both the base and quantitative companion. Direct prior screening clear provisionally; no Lean or external expert approval claim.
