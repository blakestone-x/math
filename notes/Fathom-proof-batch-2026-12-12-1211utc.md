# Fathom proof batch 1211 (2026-12-12 UTC)

[Pooling short rich distances improves the power-law bound](../Erdos-132-convex-lattice/effective-pooled-power-1211/theorem.md).
The sufficient threshold to force more than K rare distances is now 2^5990000 K^56000, strengthening both the constant and the K exponent of batch 1209. The rate improves to order at least n^(1/56000). This pools K short rich lengths and uses a quantitative classical crossing estimate, with the audited transverse-anchor proof as its main input. The separately optimized two-distance bound from batch 1201 is still smaller.

Independent review checked the simple-graph arc sampling, rich-line deletion and crossing counts, the pooled grid and sparse-anchor estimates, the linear layer constant, and the final averaging. The exact arithmetic replay is included. This is not a Lean verification or a solution for all finite sizes.
