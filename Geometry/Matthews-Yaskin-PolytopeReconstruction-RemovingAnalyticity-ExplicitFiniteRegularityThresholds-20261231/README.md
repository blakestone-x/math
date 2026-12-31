# Removing analyticity from polytope section and slab reconstruction

**Theorem.** In every dimension n ≥ 3, let two convex polytopes of nonempty interior have at most m vertices apiece. Let h be a positive-width reference whose envelope lies strictly inside both. The following regularities suffice for reconstruction:

| Data | Sufficient differentiability |
|---|---|
| Supporting hyperplane section volumes | C^(m−2) |
| Centered slab volumes | C^(m−1) |
| Full centered slab surface areas | C^(2m−n−1) |

For slab data, the polytopes must be origin-symmetric and h even. In particular every C∞ reference works; analytic reference functions are not needed. The finite differentiability bounds are sufficient, not claimed optimal.

The new proof replaces global analytic continuation by a local Taylor-order obstruction at a vertex-crossing direction. A compact tangent-space argument ensures the generic crossing exists without analyticity. The polynomial degree of the simplex coefficient determines the differentiability threshold.

[Proof PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

Companion analytic theorem: [immutable commit e09c50c7](https://github.com/blakestone-x/math/commit/e09c50c7). Spherical-reference precedents of Yaskin and Yaskin–Yaskina, and planar Matthews hedgehog reconstruction, are credited.
