# Sharp rare-bottleneck asymptotics for finite continuous-time multiple-cover times

The earlier Gaussian bottleneck theorem gives an exponentially accurate mean when one occupation target uniquely maximizes quota/stationary mass. This companion identifies the **exact exponential rate, sharp prefactor, and conditional residual law**, for an arbitrary fixed irreducible finite CTMC and fixed target subset with a unique dominant bottleneck.

- Each rival's deficit probability has asymptotic form A_v n^(-1/2) exp(-n I_v), with explicit trace-rate formula I_v = (√(a_w α_v) − √(a_v β_v))².
- Distinct rivals with the same minimal exponent have exponentially smaller simultaneous-deficit probability. The leading constants sum, and the conditional last-rival weights are proportional to their prefactors.
- Conditional on a positive residual, the remaining operational time converges with every positive absolute moment to a mixture of phase-type killing times, explicitly determined by rates and quotas.
- In the uniformly accelerated physical model, the mean beyond the exact marginal value has a sharp positive c^(-3/2) exp(-c I*) correction.

Source [Holmes–Peres arXiv:2612.04666v1](https://arxiv.org/html/2612.04666v1) provides monotonicity and the excursion-based last-target event. This analysis uses classical trace/Poisson thinning and compound-Poisson Bessel densities, with Pedler, Buchak–Sakhno, Kovchegov–Meredith–Nir and Pemmasani credited; it does not claim those mechanisms or the prior Gaussian phase as new.

[Earlier Gaussian/high-speed phase, immutable revision](https://github.com/blakestone-x/math/tree/f64dbdd342db08cc25c5f88dc3361aed1b589e21/Probability/Kelvin-Holmes-Peres-High-Speed-Multiple-Cover-Gaussian-Bottleneck-Exponential-Mean-20261231).

Scope: fixed finite generator, fixed positive quotas, unique leading bottleneck; no discrete/triangular-laziness, moving-tie or growing-chain claim. Independently checked internally, not external peer review.

The six-page typeset proof is in paper.pdf.
