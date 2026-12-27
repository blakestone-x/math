# Exact macroscopic heat Gramian Galerkin spectral law

**Status:** Two independent internal mathematical/source audits passed. Not peer reviewed, historically priority settled or fully Lean-formalized.

The [proof](paper.md) proves an exact limiting empirical spectrum for Dirichlet spectral compressions on arbitrary bounded open domains and bounded measurable observation weights. For indicator observation on a set of volume fraction q, the proportion of macroscopic eigenvalues faithful to the full operator within any fixed relative tolerance tends to q. Quantile ratios tend to 1 on the positive branch below q and to 0 above q, with no claim at the transition itself. More general weights have an exact phase threshold and varying-horizon law.

This completes a different asymptotic comparison from the earlier finite-index lower bound in this packet. Earlier Laptev–Safarov Szegő theory, Grubišić–Lazar pollution criteria, and source numerical observations are explicitly credited; the exact relative comparison is distinct. The published later full body was access-restricted, and historical priority remains provisional.

[Audit A](audit-a.md), [Audit B](audit-b.md). Source section and internal manuscript references normalized, no proof change. No arbitrary non-spectral discretization, exact exponential tail rate, or physical claim.
