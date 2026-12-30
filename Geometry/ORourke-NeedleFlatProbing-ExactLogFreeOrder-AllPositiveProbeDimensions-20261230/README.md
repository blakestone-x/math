# Log-free optimal flat probing of convex bodies

For a convex body of volume V inside the unit cube of dimension d, the number of affine k-flat probes needed to guarantee an intersection is exactly of order V^(-(d-k)/d), for every 1≤k<d.

The deterministic construction uses coordinate orientations and anisotropic grids. Long-axis projection makes highly anisotropic ellipsoid profiles cheaper, permitting a summable dyadic shape catalogue without logarithmic loss. In dimension three, the optimal needle count is Θ(V^(-2/3)).

All-parallel probes instead require at least Ω(1/V). Deterministic adaptivity cannot improve the worst-case optimum. The result answers the sharp asymptotic-order version of O'Rourke's 2013 needle-probing question, not the exact finite minimum or the Danzer point-hitting problem.

- [Manuscript PDF](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Verification record](VERIFICATION.md)
