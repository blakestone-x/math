# Exact latent-partition recovery from arbitrarily spaced observations

This note addresses the discrete-sampling question raised in the conclusion of Bayraktar, Iafrate and Pina, [arXiv:2612.46226v1](https://arxiv.org/abs/2612.46226v1), for their deterministic block interaction model with isotropic Brownian noise and exact full-state observations.

* The population law of two positive-time observations determines the partition at every fixed lag, even when matrix-exponential aliasing prevents identification of the drift.
* A long-block increment spectral estimator needs neither the number nor the sizes of the groups. Under the stated exponential stability bound, it achieves exact recovery with probability at least 1−ε from n+1 block observations when n≥128[d log 9+log(4/ε)] and the block lag τ, a multiple of the available mesh, is at least 102400 M³d/μ.
* The resulting horizon is O((d+log(1/ε))(Δ+M³d/μ)). This is a sufficient bound, not an optimality result.

The method is an alternative to, not a discretization theorem for, the source's continuous-time fused likelihood. Classical cointegration eigenanalysis, matrix-logarithm aliasing and the source's block decomposition are credited. Recent Norlyk–Veraart [arXiv:2608.04700v1](https://arxiv.org/abs/2608.04700v1) provides discrete-observation community recovery for a different stochastic block OU model under high-frequency infill.

The manuscript contains the full analytic proof and explicit confidence constants. No numerical experiment or external validation is claimed.
