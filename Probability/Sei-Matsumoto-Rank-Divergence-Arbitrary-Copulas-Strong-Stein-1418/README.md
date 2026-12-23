# Rank likelihoods for arbitrary copulas

**Status:** candidate theorem with two independent mathematical cold audits passed on the exact manuscript. No external peer review, Lean verification or definitive research-priority claim.

For arbitrary copulas μ and ν in any fixed dimension, the normalized realized rank likelihood ratio converges almost surely to the minimum relative entropy over all atomless-marginal measures whose copula is μ. This includes singular copulas, vanishing densities and infinite divergence. The minimum is attained when finite; the normalized expected rank divergence converges as well, and the realized ratio converges in L¹ at finite rate. Rank-only binary hypothesis testing has this exact Stein exponent and a finite-rate strong converse.

The exact regular-density theorem is due to Sei–Matsumoto (2019/2020), whose discussion asks to weaken the boundedness assumption. The planar variational rate and LDP are due to Borga–Das–Mukherjee–Winkler (2024). Uniform-reference planar rate equality and mean entropy-deficit precedents are explicitly credited in the prior-art note. This packet concerns the all-measure extension, not priority for those known results.

- [Paper PDF](paper.pdf) / [LaTeX](paper.tex)
- [Independent mathematical audit](audit-1.md) / [Independent complementary audit](audit-2.md)
- [Prior work and scope](prior-art.md)
- `sha256sum -c SHA256SUMS` verifies exact payloads.
