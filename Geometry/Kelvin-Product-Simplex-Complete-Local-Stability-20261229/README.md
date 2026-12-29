# Complete local stability classification for regular simplex products

**Status:** two independent cold proof audits of the full Hessian and local classification, separate audits of cube/frustum results, targeted primary prior gate. Provisional priority; not external peer review.

For a regular common-edge orthogonal product of simplices of dimensions m_i, choose a smallest factor j. A precise scalar H_j = sum_{i != j} m_i(m_i+1)/(m_i+1+(m_j+1)(m_j+2)) determines local volume optimality at fixed total true edge length. Strict local maximum iff H_j<1. Positive H_j−1 gives a genuine convex improving deformation; the equality cases are the 5-cube (quartic) and product of three tetrahedra (cubic), both unstable. The complete signed labeled Hessian inertia is obtained; realizability of every higher mode is not asserted.

For combinatorial cubes, strict local optimality in dimensions 2–4, local instability for dimension ≥5, and global suboptimality for dimension ≥4. Every simplex product containing an interval factor in dimension ≥4 has explicit globally better realization. No global d3 cube or unrestricted Melzak result claimed.

[Proof](manuscript.md) · [PDF](manuscript.pdf) · [LaTeX](manuscript.tex)

Run `python verify.py`: 3,393 factor lists, 175,150 exact subset comparisons, both exact rational global examples and higher-order coefficients. Independent exact checks included 1,037,698 comparisons, seven full rational Hessians and 468 tensor fields. The analytic classification is not deduction from enumeration. PDF ReportLab/Matplotlib and standalone Pandoc LaTeX (not compiled here).
