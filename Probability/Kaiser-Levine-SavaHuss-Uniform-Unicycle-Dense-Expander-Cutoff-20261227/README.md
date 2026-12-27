# Uniform unicycle walks: cutoff on dense spectral expanders

**Status:** Two independent internal mathematical/source audits passed. No external peer review or priority guarantee.

The [proof](paper.md) answers the non-complete-graph cutoff question explicitly posed by Kaiser–Levine–Sava-Huss ([2026 paper](https://doi.org/10.1002/rsa.70045), [author preprint](https://arxiv.org/abs/2412.13766)) for every deterministic family of connected simple graphs with minimum degree proportional to order and a uniform absolute simple-random-walk spectral gap. The cutoff has an O(n) window at the implicit cover center given by the sum of exp(−t*pi(v)) equal to one. It gives precise subsequential position-cover laws and moments, including convergent-proportion complete multipartite Gumbel laws. Cooper–Frieze–Pegden's earlier cover-time center and ordinary UST/cover theory are credited.

The source's literal finite equality between TV distance and the cover-time tail fails on the two-vertex looped clique; independent [audit A](audit-a.md) and [audit B](audit-b.md) also reconstruct the supporting conditional-stationarity failure. The source's cutoff conclusion itself is recovered by the replacement proof. No exact TV profile, broad sparse graph claim, or accepted erratum.
