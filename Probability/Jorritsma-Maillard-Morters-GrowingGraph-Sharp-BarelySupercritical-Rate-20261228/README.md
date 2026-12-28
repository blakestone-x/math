# Growing random graphs: sharp barely-supercritical exponential rate

The [Jorritsma–Maillard–Mörters preprint (December 2025)](https://arxiv.org/abs/2512.18937) predicts a giant component with a precise infinite-order (BKT-type) scaling just above the critical window. For fixed γ∈[0,1/2), β_c=(1−2γ)/4, κ_n=√(4β_c(β_n−β_c))→0 and liminf κ_n log n>π, we prove

\[\kappa_n\log(n/|\mathscr{L}_n|)\xrightarrow{\mathbb P}\pi/2.\]

In particular if κ_n²(log n)²→A>π², then log |L_n|/log n→1−π/(2√A). This obtains the **entire exponential-rate part of Conjecture 2.6** for simultaneous moving parameters, including A→∞, not merely the fixed-β sequential prior. It also establishes the strict above-window susceptibility divergence in Remark 2.11, in probability and expectation. The conjecture's positive multiplicative constant, critical boundary and uniqueness on the scale remain open.

The technique combines log-age Toeplitz spectral asymptotics, weighted multitype branching experiments with controlled typewise depletion, independent oldest-bin sprinkling, and a complementary path-resolvent upper bound. Source fixed-parameter infinite-order law and classical branching/sprinkling/minmax methods credited. [Polynomial exponent proof](Giant-Exponent.md) · [Sharp simultaneous logarithmic rate](Sharp-Simultaneous-BKT-Rate.md) · [Geometry exponent audit](Audit-Geometry-Exponent.md) · [Geometry sharp-rate audit](Audit-Geometry-SharpRate.md) · [Hyper audit of both](Audit-Hypercube.md). Dual independent internal mathematical/source audits; direct WRS and conventional exact searches found no matching later result, priority provisional. No external peer review or Lean verification for full stochastic proof.

**Stronger susceptibility rate:** with χ_n=n⁻¹Σ_C|C|², the same upper/lower bounds give κ_n log(n/χ_n)→π in probability, all strict above-window moving parameters. [One-page proof](Susceptibility-Sharp-Rate.md). No multiplicative or expectation-rate claim, no uniqueness needed; two independent internal reviews.
