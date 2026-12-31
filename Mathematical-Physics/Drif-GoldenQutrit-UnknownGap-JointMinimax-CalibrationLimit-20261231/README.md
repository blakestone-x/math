# The calibration limit of arithmetic protection in passive quantum sensing

[Paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Source and proof checks](VERIFICATION.md)

This answers the joint amplitude–unknown middle-level estimation question in Wael Drif's [Arithmetic protection in passive quantum sensing](https://arxiv.org/abs/2612.48553), Appendix F, at the level of sharp uniform minimax orders.

For a total sensor budget N, unknown middle-level uncertainty |ε| ≤ W and nuisance-noise bound δ² + τ² ≤ B₀, write q = 1/[N min(N, 1/(W²+B₀))] and k = min(W², 1/N).

The simultaneous optimal mean squared errors for an amplitude range |θ| ≤ A are

- Physical amplitude: Θ(min(A²,q) + A²k).
- Middle level: Θ(k).
- Protected phase coordinate ψ = θ(1 + ε/√5): Θ(min(A²,q)).

In particular, on a fixed nonzero amplitude interval, the full quadratic metrological gain demands prior middle-level accuracy O(1/N), rather than the O(1/√N) tolerance when the level is known.

The proof holds for arbitrary entangled input states and classical-adaptive fresh shots with a hard sensor budget. Its new lower bound uses a compensated parameter path and a centered product-environment gauge; the source's calibration and sensing procedures give matching upper bounds.

This is a mathematical result in the specified passive Gaussian-noise model, not a hardware or experimental claim.
