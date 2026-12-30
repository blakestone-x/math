# Replica-exchange acceptance across bead-number scales and unequal path discretizations

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

For Gibbs ring polymers in fixed dimension with a continuous bounded-below potential and an integrable classical weight, conventional unrescaled exchange has an exact bead-number transition. If P is the bead count and δ = log(β′/β) the inverse-temperature log ratio, then:

- For √P δ → h, mean acceptance tends to 2Φ(−√d |h|/2), under the actual Gibbs potential weight.
- For √P |δ| → ∞, the paper gives exact relative decay, including the Gaussian overlap prefactor and midpoint potential partition ratio.

For fluctuation-rescaled exchange, the acceptance converges to a continuous strictly positive Brownian-loop overlap uniformly over compact inverse-temperature intervals. An unequal-bead exchange is obtained by swapping centroids and all corresponding standardized Fourier coordinates shared by the two discretizations, leaving unmatched coordinates in their original slot. Its Metropolis ratio is exact and potential-only. Mean equilibrium acceptance is positive uniformly over every pair of counts, and as both counts grow the same continuum overlap holds with no count-ratio restriction.

The source is [Mohr–Sharma–Rossi, arXiv:2612.27670v1](https://arxiv.org/abs/2612.27670v1), whose same-bead fluctuation rescaling is prior and whose conclusion proposes unequal bead budgets. Peng–Cao–Zhou–Voth's 2014 path-integral coarse-graining exchange (common harmonic bead count with varying potential contraction) and Predescu et al.'s classical incomplete-beta acceptance law are credited. The mathematical results concern stationary configurational acceptance only; no mixing, runtime, or implementation claims are made.
