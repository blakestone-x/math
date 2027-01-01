# The boundary rank threshold for intermediate Hessian eigenfunctions

**Theorem.** Let 2 ≤ k < n. On a smooth bounded connected strictly (k−1)-convex domain, assume the boundary shape operator has rank at least k at every point (its nonzero principal curvatures need not all be positive). Then the negative k-Hessian eigenfunction is smooth up to the boundary, with uniformly positive Newton tensor.

This extends the domain class of Qiu–Yan's recent [Theorem 1.1, arXiv:2610.31445v1](https://arxiv.org/html/2610.31445v1) beyond uniform convexity. The principal new ingredients are an admissible quadratic block completion for indefinite tangential data and a normalized tensor coercivity argument: the horizontal intersection of the range of a degenerate normalized limit has dimension at least n−k, while the tangential kernel under the rank hypothesis has dimension at most n−k−1. Both the trace-zero limit and small-contact ellipticity are included. The manuscript identifies the exact substitutions in Qiu–Yan's half-space classification, boundary contact argument, Hessian convergence and higher regularity. The earlier analytic methods are credited and used, not claimed as new.

The rank-only guarantee is sharp in every intermediate order: the smooth superellipsoid Σᵢ≤ₖ xᵢ² + Σᵢ>ₖ xᵢ⁴ < 1 has rank at least k−1 but cannot have uniformly positive eigenfunction Newton tensor. For k ≤ n−2, sufficiently thin solid tori around a circle satisfy the new criterion without convexity. These statements do not imply that every rank-(k−1) point is degenerate or that smoothness alone fails.

**Application.** The preceding [near-eigen superhomogeneous stability theorem, immutable source](https://github.com/blakestone-x/math/blob/b4c659e338383d30d0c6fba41542cbf76dba3eab/Analysis/Kelvin-Wu-Hessian-Sobolev-Global-Ball-Stability-Intermediate-Orders-All-Superhomogeneous-Subcritical-Exponents-20270101/Uniformly-Convex-Near-Eigen-and-Continuous-Energy-Recovery/paper.tex) now applies on the enlarged domains, including the continuous finite Hessian-measure energy class, for a nonempty exponent interval above k+1.

Not claimed: pointwise necessity, the Monge–Ampère case, boundary log-convexity on nonconvex domains, unrestricted merely strictly (k−1)-convex domains, or all superhomogeneous exponents on nonball domains.

See the manuscript for the source-level substitutions and VERIFICATION.md for independent review and prior checks.

[Full manuscript (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md) · [Checksums](MANIFEST.sha256)

