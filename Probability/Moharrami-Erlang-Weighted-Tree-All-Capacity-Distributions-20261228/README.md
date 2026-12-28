# The Erlang Weighted Tree for all capacity laws, including infinite mean

An extension of [Moharrami–Subramanian–Liu–Sundaresan, The Erlang Weighted Tree](https://arxiv.org/abs/2002.03993), Questions 3 and 4, beyond finite mean. **He’s [December 24 finite-mean solutions](https://worldresearchstate.com/research/papers/WRS-P012243/v/1/) and earlier internal bounded-capacity giant theorem are mandatory prior/dependencies, not claimed here as new.**

- [All-capacity theorem](All-Capacity-Survival-and-Giant.md): every proper capacity distribution, exact cutoff spectral survival threshold, unique positive fixed point, bounded-capacity survival convergence, local weak limit and exact giant/second component fractions. The Hardy criterion allows infinite-mean laws to be subcritical, critical or supercritical.
- [All-law annealed mean growth](All-Law-Mean-Growth.md): spectral growth rate and Perron-prefactor criterion, exact per-generation first moment finiteness for regularly varying capacities, Hardy essential spectrum and explicit non-Perron critical/supercritical family. No full random population-martingale/Yaglom or higher-generation-moment claim.
- [Formal lane audit](Audit-Formal.md) · [Geometry audit](Audit-Geometry.md).

Both independent mathematical/source audits passed; external review and historical priority remain provisional. The original source clips finite capacities at n−1. General all-capacity giant transfer explicitly relies on the previously established bounded-capacity theorem, not importing infinite-mean results without proof.

[55 actual finite/analytic-core Lean declarations](EWTFactors-Lean/README.md): uniform strict binomial survival gap, gamma linearization, exact dyadic path exponents and critical bound, Poisson harmonic-tail summable identity and limit. Fresh root module and standalone importer passed 110 standard-or-fewer reports, no warnings/errors/admissions. Full stochastic fixed-point, giant and spectral theorems remain audited prose.
