# Kirchhoff indices of weighted cyclic voltage covers without simple-pole assumptions

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

Exact Kirchhoff-index formulas for connected cyclic covers of an arbitrary finite connected weighted multigraph with integer voltages. The index is a cubic polynomial in the covering order plus an exponentially decaying error, for fixed primitive voltage data. The leading coefficient is expressed through a weighted harmonic least-squares energy. The regularized magnetic resolvent gives all coefficients and exact Chebyshev formulas including repeated poles. Nonprimitive data reduce to primitive data for connected lifts.

An explicit one-vertex three-loop example with voltages 1,2,3 and conductances 3,6,1 has an actual double off-unit pole, so simple-root formulas do not apply.

Primary source [Mednykh–Mednykh–Tamura, arXiv:2612.43232v1](https://arxiv.org/abs/2612.43232); classical cyclic-voltage spanning tree work, circulant Kirchhoff formulas, effective masses and harmonic energy are prior. Two independent audits passed. Run `node checker.js` for exact finite-field diagnostics. No multidimensional cover theorem, varying-base uniformity, or external acceptance claim.