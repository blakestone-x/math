# Marked continuum percolation overlap: sharp tails, exact dimension, and microscopic localization

For independent critical triangular-site configurations, each conditioned to connect the same p≥2 interior marks, this companion proves three results:

- For 2≤ℓ≤19, write s=5ℓ/48. The continuum overlap measure has matching local mass tails exp(−Θ(t^{2/s})), with no power slack, and L^k mass growth comparable to k^{s/2}.
- On its nonzero mass the continuum measure is almost surely exact dimensional with dimension 2−s. Every positive-mass open restriction has relative support in D of Hausdorff dimension 2−s; compact support parts away from the marks have upper box dimension at most 2−s.
- For ℓ≥20, the entire lattice overlap (even in the full plane) is microscopically localized near the marks in probability, and its unnormalized total count has uniformly bounded exponential moments.

The proof combines order-uniform marked MST forest bounds, rank-block packing, a grid-and-mark-corridor lower bound, and exact fixed-scale arm ratios. For dimension it uses second moment energies and dyadic box-hit bounds. The summable regime uses unrestricted forest displacement summation plus a separate nearest-mark pointwise estimate.

## Prior and scope
The continuum existence/moments/conformal covariance parent is immutable commit da350f9ec5d234fd0fc1a682fa011164ad95fe8c, folder `Probability/Kelvin-Asselah-Schapira-Triangular-Critical-Site-Percolation-Intersection-Tail-Exponent-5-43-Nineteen-Copies-20270101/Marked-Conditioned-Continuum-Overlap-Measure-Conformal-Covariance`. Discrete rooted uniform estimate and annular rank/grid predecessors are also pinned in the paper. Camia 2203.08167v3 supplies marked probabilities and exact two-point scaling; Garban–Pete–Schramm, Camia–Conijn–Kiss, Kiss and Kiss–Manolescu–Sidoravicius are explicitly credited.

The tail exponent 2/s>1 is a power-exponential (super-exponential) exponent, not an exact rate constant. The statements are for separately marked conditioned independent configurations, not arbitrary intersections of continuum cluster measures. No microscopic IIC process-law claim, no positive mass almost surely on every patch, no boundary-closure dimension claim, no result for nontriangular percolation claimed.